import { describe, expect, test } from "bun:test"
import type { ModuleContext } from "../src/core/Graph.ts"
import { renderTree } from "../src/i18n/vnode.ts"
import { getTextMap, LANGS } from "../src/i18n/TextMap.ts"
import { getLuaDataManager } from "../src/lua/LuaDataManager.ts"
import { canonicalAttr } from "../src/modules/dnaSeason/attrCanonical.ts"
import { equipModule } from "../src/modules/dnaSeason/equipModule.ts"
import { progressModule } from "../src/modules/dnaSeason/progressModule.ts"
import { riftModule } from "../src/modules/dnaSeason/riftModule.ts"
import { seasonModule } from "../src/modules/dnaSeason/seasonModule.ts"
import { skillModule } from "../src/modules/skill/skillModule.ts"

function ctx(): ModuleContext {
    return { dm: getLuaDataManager(), log: () => {} } as unknown as ModuleContext
}

/** DNASeasonEquip 依赖 Skill 产物；同一进程内复用构建结果。 */
let equipTreePromise: Promise<Record<string, any>> | undefined
function equipTree(): Promise<Record<string, any>> {
    if (!equipTreePromise) {
        const base = ctx()
        const skill = skillModule(base)
        const full = {
            ...base,
            getArtifact: (name: string) => (name === "Skill" ? skill : undefined),
        } as unknown as ModuleContext
        equipTreePromise = equipModule(full) as Promise<Record<string, any>>
    }
    return equipTreePromise
}

/** 收集 vnode 树中所有 attr / attrConfigKey 值。 */
function attrNames(value: unknown): string[] {
    const result: string[] = []
    const walk = (node: unknown) => {
        if (Array.isArray(node)) {
            for (const item of node) walk(item)
            return
        }
        if (!node || typeof node !== "object") return
        const row = node as Record<string, unknown>
        if (typeof row.attr === "string") result.push(row.attr)
        if (typeof row.attrConfigKey === "string") result.push(row.attrConfigKey)
        for (const [key, item] of Object.entries(row)) {
            if (key !== "attr" && key !== "attrConfigKey") walk(item)
        }
    }
    walk(value)
    return result
}

/** 渲染后树的字段路径序列（用于跨语言结构比对）。 */
function fieldPaths(value: unknown, prefix = ""): string[] {
    if (Array.isArray(value)) return value.flatMap((item, index) => fieldPaths(item, `${prefix}[${index}]`))
    if (!value || typeof value !== "object") return [prefix]
    return Object.entries(value as Record<string, unknown>).flatMap(([key, item]) => fieldPaths(item, `${prefix}.${key}`))
}

/** 引擎原始属性名；导出中不允许再出现。 */
const RAW_ATTR_NAME =
    /^(ATK(_[A-Z][a-z]+)?|DEF|MaxHp|MaxES|MaxSp|Skill(Intensity|Efficiency|Sustain|Range)|StrongValue|EnmityValue|HyperTriggerRate|HpRecoverValue(ModifierRate)?|SpRecoverValue|WalkSpeedModifier|(Water|Fire|Wind|Thunder|Light|Dark)DamageRate|(Weapon(ATK|CRI|CRD)ModifierRate|TriggerProbModifierRate)_[CU](Melee|Ranged)|DamageRate(_[A-Za-z0-9_]+)?|DamagedRate_NoTag_Individual|BonusDamage(_(Water|Fire|Wind|Thunder|Light|Dark))?)$/

describe("DNASeason 赛季总览", () => {
    test("赛季、难度、委托、任务、增益与经济规模", () => {
        const tree = seasonModule(ctx()) as unknown as Record<string, any>
        expect(tree.seasons).toHaveLength(1)
        const season = tree.seasons[0]
        expect(season.id).toBe(1)
        expect(season.eventId).toBe(102006)
        expect(season.event).toBeUndefined()
        expect(season.commissions).toHaveLength(4)
        expect(season.questPhases).toHaveLength(5)
        expect(season.questPhases.flatMap((phase: any) => phase.quests)).toHaveLength(52)
        expect(season.questPhases[0].coreQuestId).toBe(1020060101)
        expect(tree.tiers).toHaveLength(16)
        expect(tree.tiers[2].unlockCondition).toBe(29002)
        expect(tree.buffTypes).toHaveLength(4)
        expect(tree.buffLevels).toHaveLength(16)
        expect(tree.dropBonuses).toHaveLength(4)
        expect(tree.resources).toHaveLength(46)
        expect(tree.resources[0]).toBe(5001)
        expect(tree.resourceTabs).toHaveLength(3)
        expect(tree.bagTabs).toHaveLength(4)
        expect(tree.stashTabs).toHaveLength(10)
        expect(tree.commissionTiers).toHaveLength(10)
        expect(tree.nestBosses).toHaveLength(6)
        expect(tree.equipConstants).toHaveLength(3)
    })

    test("赛季委托关联副本名称，嵌套 Boss 关联钥匙", () => {
        const tree = seasonModule(ctx()) as unknown as Record<string, any>
        const season = tree.seasons[0]
        expect(season.commissions[0].dungeonId).toBe(24101)
        expect(season.commissions[0].ruleId).toBe(1)
        expect(season.commissions[0].content).toBeUndefined()
        expect(season.commissions[0].name).toBeUndefined()
        expect(season.commissions[0].desc).toBeUndefined()
        expect(tree.nestBosses[0].name).toBeUndefined()
        expect(tree.nestBosses[0]).toMatchObject({ dungeonId: 28101, keyId: 5001, seasonDifficulty: 1001 })
        expect(tree.globalConstants.DNASeasonTempBagMaxslot).toBe(300)
    })
})

describe("DNASeasonEquip 装备与词缀", () => {
    test("装备目录规模", async () => {
        const tree = await equipTree()
        expect(tree.slots).toHaveLength(11)
        expect(tree.rarities).toHaveLength(6)
        expect(tree.powerTiers).toHaveLength(266)
        expect(tree.namePrefixes).toHaveLength(11)
        expect(tree.baseNames).toHaveLength(33)
        expect(tree.uniqueEquips).toHaveLength(32)
        expect(tree.uniqueEquips.every((equip: any) => equip.id >= 100000)).toBe(true)
        expect(tree.uniqueEquips.some((equip: any) => equip.icon?.startsWith("T_Season_"))).toBe(true)
        expect(tree.generateGroups).toHaveLength(10)
        expect(tree.crafts).toHaveLength(7)
        expect(tree.breakdowns).toHaveLength(6)
        expect(tree.affixPools).toHaveLength(6)
        expect(tree.affixLevels).toHaveLength(50)
        expect(tree.affixes).toHaveLength(212)
        expect(tree.inlays).toHaveLength(30)
        expect(tree.craftTypes["1"]).toBe("Masterwork")
        expect(tree.slotTypes["1"]).toBe("Head")
    })

    test("打造类型带官方标题与机制说明（TextMap 原文，六语言同源）", async () => {
        const tree = await equipTree()
        const textmap = getTextMap()
        const rendered = (id: number, field: "title" | "desc", lang = "cn") =>
            renderTree(tree.crafts.find((craft: any) => craft.id === id)[field], lang, textmap)
        const titles = [1, 2, 3, 4, 5, 6, 7].map(id => rendered(id, "title"))
        expect(titles).toEqual(["精锻", "精锻", "淬炼", "附魔", "镶嵌", "镶嵌", "拆取"])
        const descs = [1, 2, 3, 4, 5, 6, 7].map(id => rendered(id, "desc"))
        expect(descs).toEqual([
            "精锻会提升物品的词缀数值",
            "最终精锻：随机强化一个已有词缀",
            "淬炼可为装备新增一条词缀",
            "附魔会用新的词缀替换一条已有的词缀",
            "可为放入的装备添加镶孔、镶嵌宝石、拆取镶嵌的宝石",
            "可为放入的装备添加镶孔、镶嵌宝石、拆取镶嵌的宝石",
            "可为放入的装备添加镶孔、镶嵌宝石、拆取镶嵌的宝石",
        ])
        expect(rendered(6, "title", "en")).toBe("Socket")
        expect(rendered(4, "desc", "fr")).toBe("L’enchantement remplace un affixe existant par un nouvel affixe")
        for (const craft of tree.crafts) {
            expect(craft.title.__t).toBe("t")
            expect(craft.desc.__t).toBe("t")
        }
    }, 30_000)

    test("词缀计划、池与互斥", async () => {
        const tree = await equipTree()
        const affix1001 = tree.affixes.find((affix: any) => affix.id === 1001)
        expect(affix1001).toMatchObject({ plan: 2, pool: 201, minValue: 0.3057, maxValue: 0.8746, totalValueLevel: 500 })
        expect(affix1001.addAttrs[0]).toMatchObject({ attr: "攻击", addType: "Rate" })
        expect(affix1001.addAttrs[0].attrConfigKey).toBeUndefined()
        expect(affix1001.addAttrs[0].name).toBeUndefined()
        const affix1006 = tree.affixes.find((affix: any) => affix.id === 1006)
        expect(affix1006.exclusionAffixIds).toEqual([1007, 1008, 1009, 1010, 1011])
        const affix2001 = tree.affixes.find((affix: any) => affix.id === 2001)
        expect(affix2001).toMatchObject({ plan: 4 })
        expect(affix2001.passiveEffectId).toBeUndefined()
        expect(affix2001.desc.__t).toBe("lt")
    })

    test("强度 1/50 的计划 RollLevel 与回收档覆盖", async () => {
        const tree = await equipTree()
        expect(tree.affixLevels[0].power).toBe(1)
        expect(tree.affixLevels[0].plans).toEqual([
            { planId: 1, minRollLevel: 1, maxRollLevel: 1 },
            { planId: 2, minRollLevel: 1, maxRollLevel: 10 },
            { planId: 3, minRollLevel: 1, maxRollLevel: 1 },
            { planId: 4, minRollLevel: 1, maxRollLevel: 1 },
        ])
        const power50 = tree.affixLevels[49]
        expect(power50.power).toBe(50)
        expect(power50.plans.find((plan: any) => plan.planId === 2)).toEqual({
            planId: 2,
            minRollLevel: 491,
            maxRollLevel: 500,
        })
        expect(tree.breakdowns[0].rarity).toBe(1)
        expect(tree.breakdowns[0].tierIds).toHaveLength(266)
        expect(tree.breakdowns[0]).toMatchObject({ itemIds: [7000102], itemCounts: [1], priceId: 7000101, price: 20 })
    })

    test("镶嵌词缀按槽位映射并关联分解配置", async () => {
        const tree = await equipTree()
        expect(tree.inlays[0]).toMatchObject({
            id: 7001101,
            affixIdsBySlot: { "3101": [1, 3], "3102": [2, 4], "3103": [5, 6, 7] },
            breakdown: { itemIds: [7001001], itemCounts: [1], priceId: 7000101, price: 200 },
        })
        expect(tree.inlays[0].inlayType).toBeUndefined()
    })

    test("被动词缀 DescValues 在构建期按 RollLevel 1 计算", async () => {
        const tree = await equipTree()
        const affix2001 = tree.affixes.find((affix: any) => affix.id === 2001)
        const rendered = renderTree(affix2001.desc, "cn", getTextMap()) as string
        expect(rendered).toBe("螺旋飞跃后，下落攻击造成的伤害提高900.0%，持续20.0秒。")
    })

    test("词缀属性名导出为项目规范名", async () => {
        const tree = await equipTree()
        const attrOf = (id: number) => tree.affixes.find((affix: any) => affix.id === id).addAttrs[0]
        expect(attrOf(1041)).toMatchObject({ attr: "充盈威力" })
        expect(attrOf(1042)).toMatchObject({ attr: "普通近战攻击", type: "CMelee" })
        expect(attrOf(1046)).toMatchObject({ attr: "普通远程攻击", type: "CRanged" })
        expect(attrOf(1050)).toMatchObject({ attr: "同律近战攻击", type: "UMelee" })
        expect(attrOf(1054)).toMatchObject({ attr: "同律远程攻击", type: "URanged" })
        for (const id of [1041, 1042, 1046, 1050, 1054]) {
            expect(attrOf(id).attrConfigKey).toBeUndefined()
            expect(attrOf(id).name).toBeUndefined()
        }
        expect(attrNames(tree).filter(name => RAW_ATTR_NAME.test(name))).toEqual([])
    })

    test("S0 伤害率导出为赛季增伤，普通增伤不变", async () => {
        const tree = await equipTree()
        const attrOf = (id: number) => tree.affixes.find((affix: any) => affix.id === id).addAttrs[0]
        expect(attrOf(1030)).toMatchObject({ attr: "赛季增伤", rateZone: "S0DamageRate", isPercent: true })
        expect(attrOf(111)).toMatchObject({ attr: "增伤" })
        expect(attrOf(1023)).toMatchObject({ attr: "增伤" })
        for (const id of [1030, 111, 1023]) {
            expect(attrOf(id).attrConfigKey).toBeUndefined()
            expect(attrOf(id).name).toBeUndefined()
        }
    })

    test("元素折叠词条输出 element，非折叠词条不带 element", async () => {
        const tree = await equipTree()
        const attrOf = (id: number) => tree.affixes.find((affix: any) => affix.id === id).addAttrs[0]
        expect(attrOf(1024)).toMatchObject({ attr: "水属性追伤", type: "Water", element: "Water" })
        expect(attrOf(1029)).toMatchObject({ attr: "暗属性追伤", type: "Dark", element: "Dark" })
        expect(attrOf(1032)).toMatchObject({ attr: "水属性增伤", element: "Water" })
        expect(attrOf(1035)).toMatchObject({ attr: "雷属性增伤", element: "Thunder" })
        expect(attrOf(1037)).toMatchObject({ attr: "暗属性增伤", element: "Dark" })
        expect(attrOf(1041).element).toBeUndefined()
        expect(attrOf(1042).element).toBeUndefined()
    })

    test("技能替换表覆盖直接与 Buff 间接映射，只给可解析字段", async () => {
        const tree = await equipTree()
        const affixOf = (id: number) => tree.affixes.find((affix: any) => affix.id === id)
        const replacementsOf = (id: number): Record<string, any> => affixOf(id).skillReplacements

        expect(replacementsOf(180101)["180101"].id).toBe(180112)
        expect(replacementsOf(180102)["180102"].id).toBe(180123)
        expect(replacementsOf(320301)["320302"].id).toBe(320312)
        expect(replacementsOf(310201)["310201"].id).toBe(310212)
        expect(replacementsOf(2040601)["2040601"].id).toBe(2040603)
        expect(replacementsOf(2040601)["2040601"].字段.length).toBeGreaterThanOrEqual(2)
        for (const [affixId, from] of [
            [180101, "180101"],
            [180102, "180102"],
            [310201, "310201"],
            [320301, "320302"],
        ] as const) {
            expect(replacementsOf(affixId)[from].字段).toBeUndefined()
        }
        // activateSkills 原样保留；310201 本身没有 ActivateSkills（全表唯一 Buff 间接路径）
        expect(affixOf(180101).activateSkills).toEqual({ "180101": 180112 })
        expect(affixOf(310201).activateSkills).toBeUndefined()
        expect(affixOf(310201).passiveEffectId).toBeUndefined()
        expect(
            tree.affixes.filter((affix: any) => affix.skillReplacements && !affix.activateSkills).map((affix: any) => affix.id)
        ).toEqual([310201])
        // 外层键只保留数字原技能 id（SkillOwner 等非数字键在解析时被跳过）
        for (const affix of tree.affixes) {
            for (const key of Object.keys(affix.skillReplacements ?? {})) expect(key).toMatch(/^\d+$/)
        }

        const rendered = renderTree(
            {
                indirect: replacementsOf(310201),
                direct: replacementsOf(180101),
                second: replacementsOf(180102),
                cat: replacementsOf(320301),
                weapon: replacementsOf(2040601),
            },
            "cn",
            getTextMap()
        ) as Record<string, any>
        expect(rendered.indirect["310201"]).toMatchObject({ 名称: "高温清扫", 类型: "伤害" })
        expect(rendered.direct["180101"].名称).toBe("“在一个暖和的午后”")
        // 名称继承源技能（180112/180123/320312 无官方 SkillName）
        expect(rendered.second["180102"].名称).toBe("“下午茶开始了！”")
        expect(rendered.cat["320302"].名称).toBe("猫猫头出击！")
        expect(rendered.weapon["2040601"].名称).toBe("射击")
    })
})

describe("DNASeasonProgress 阶段与天赋", () => {
    test("阶段、等级、天赋树与节点规模", () => {
        const tree = progressModule(ctx()) as unknown as Record<string, any>
        expect(tree.stages).toHaveLength(1)
        expect(tree.levels).toHaveLength(100)
        expect(tree.talentTrees).toHaveLength(3)
        expect(tree.talentMenus).toHaveLength(4)
        expect(tree.talentLevelUpCosts).toHaveLength(29)
        expect(tree.talents).toHaveLength(300)
        expect(tree.talentTypes["4"]).toBe("Advanced")
        expect(tree.levels[99]).toMatchObject({ stageId: 1, level: 100, requiredExp: 0, stageCap: true, maxExp: 1253000 })
    })

    test("多级天赋效果按 LevelGrow 与 LevelUnlock 导出", () => {
        const tree = progressModule(ctx()) as unknown as Record<string, any>
        const talent = tree.talents.find((item: any) => item.id === 100010)
        expect(talent).toMatchObject({ stageId: 1, kind: 4, maxLevel: 30 })
        expect(talent.unlockChildren).toEqual([100045])
        expect(talent.effects).toHaveLength(5)
        expect(talent.effects[0]).toMatchObject({ attr: "普通近战暴击", addType: "Value", base: 0, levelGrow: 0.05 })
        expect(talent.effects[2]).toMatchObject({ attr: "昂扬", base: 0.27, unlockLevel: 15 })
        expect(talent.effects[4]).toMatchObject({ attr: "技能效益", addType: "Rate", base: 0.55, unlockLevel: 30 })
    })

    test("天赋属性名导出为项目规范名", () => {
        const tree = progressModule(ctx()) as unknown as Record<string, any>
        const talent = tree.talents.find((item: any) => item.id === 100010)
        expect(talent.effects[0]).toMatchObject({ attr: "普通近战暴击", type: "CMelee" })
        expect(talent.effects[0].attrConfigKey).toBeUndefined()
        expect(talent.effects[0].name).toBeUndefined()
        expect(attrNames(tree).filter(name => RAW_ATTR_NAME.test(name))).toEqual([])
    })

    test("天赋元素折叠词条输出 element", () => {
        const tree = progressModule(ctx()) as unknown as Record<string, any>
        const effectOf = (id: number) => tree.talents.find((item: any) => item.id === id).effects[4]
        expect(effectOf(100210)).toMatchObject({ attr: "风属性增伤", element: "Wind" })
        expect(effectOf(100230)).toMatchObject({ attr: "火属性增伤", element: "Fire" })
        expect(effectOf(100250)).toMatchObject({ attr: "暗属性增伤", element: "Dark" })
        expect(effectOf(100280)).toMatchObject({ attr: "雷属性增伤", element: "Thunder" })
        expect(effectOf(100290)).toMatchObject({ attr: "水属性增伤", element: "Water" })
        expect(effectOf(100300)).toMatchObject({ attr: "光属性增伤", element: "Light" })
        const talent = tree.talents.find((item: any) => item.id === 100010)
        expect(talent.effects[0].element).toBeUndefined()
    })
})

describe("属性规范化 canonicalAttr", () => {
    const elementKeys = ["Fire", "Water", "Thunder", "Wind", "Light", "Dark"] as const
    const elementCn: Record<(typeof elementKeys)[number], string> = {
        Fire: "火",
        Water: "水",
        Thunder: "雷",
        Wind: "风",
        Light: "光",
        Dark: "暗",
    }

    test("武器作用域 × 后缀映射为规范名", () => {
        const scopes = { CMelee: "普通近战", CRanged: "普通远程", UMelee: "同律近战", URanged: "同律远程" }
        const suffixes = {
            WeaponATKModifierRate: "攻击",
            WeaponCRIModifierRate: "暴击",
            WeaponCRDModifierRate: "暴伤",
            TriggerProbModifierRate: "触发",
        }
        for (const [scope, prefix] of Object.entries(scopes)) {
            for (const [raw, suffix] of Object.entries(suffixes)) {
                const attr = `${prefix}${suffix}`
                expect(canonicalAttr(raw, `${raw}_${scope}`, "affix 1001")).toEqual({ attr, attrConfigKey: attr })
            }
        }
    })

    test("基础键、元素攻击与减伤", () => {
        expect(canonicalAttr("HyperTriggerRate", "HyperTriggerRate", "affix 1041")).toEqual({
            attr: "充盈威力",
            attrConfigKey: "充盈威力",
        })
        expect(canonicalAttr("ATK_Fire", "ATK_Fire", "affix 1031")).toEqual({ attr: "火属性攻击", attrConfigKey: "火属性攻击" })
        expect(canonicalAttr("DamagedRate", "DamagedRate_NoTag_Individual", "affix 2002")).toEqual({
            attr: "减伤",
            attrConfigKey: "减伤",
        })
    })

    test("六个元素的伤害率 / 追伤按元素输出独立键并保留 element", () => {
        for (const element of elementKeys) {
            const name = `${elementCn[element]}属性增伤`
            expect(canonicalAttr(`${element}DamageRate`, `${element}DamageRate`, "affix 1032")).toEqual({
                attr: name,
                attrConfigKey: name,
                element,
            })
            const chase = `${elementCn[element]}属性追伤`
            expect(canonicalAttr(`BonusDamage_${element}`, `BonusDamage_${element}`, "affix 1024")).toEqual({
                attr: chase,
                attrConfigKey: chase,
                element,
            })
            // 裸 AttrName + Type 解析出的 attrConfigKey 同样保留元素
            expect(canonicalAttr("BonusDamage", `BonusDamage_${element}`, "affix 1024")).toEqual({
                attr: chase,
                attrConfigKey: chase,
                element,
            })
        }
        // 无元素信息时按角色自身元素结算
        expect(canonicalAttr("BonusDamage", "BonusDamage", "affix 9999")).toEqual({
            attr: "自属性追伤",
            attrConfigKey: "自属性追伤",
        })
        // resolveAttrConfig 未命中元素配置（key 无元素后缀 / Type 非元素）同样落自属性
        expect(canonicalAttr("BonusDamage", "BonusDamage_Normal", "affix 9999")).toEqual({
            attr: "自属性追伤",
            attrConfigKey: "自属性追伤",
        })
        expect(canonicalAttr("BonusDamage", "BonusDamage_Attack", "affix 9999")).toEqual({
            attr: "自属性追伤",
            attrConfigKey: "自属性追伤",
        })
        // 未登记的元素后缀仍直接失败
        expect(() => canonicalAttr("BonusDamage_Psionic", "BonusDamage_Psionic", "affix 9999")).toThrow(
            /BonusDamage_Psionic.*affix 9999/
        )
    })

    test("未知属性与未注册 DamageRate 抛错并带 affix/talent id", () => {
        expect(() => canonicalAttr("UnknownAttr", "UnknownAttr", "affix 9999")).toThrow(/UnknownAttr.*affix 9999/)
        expect(() => canonicalAttr("UnknownAttr", "UnknownAttr", "talent 999010")).toThrow(/talent 999010/)
        expect(() => canonicalAttr("WeaponATKModifierRate", "WeaponATKModifierRate_XX", "affix 9999")).toThrow(
            /WeaponATKModifierRate_XX.*affix 9999/
        )
        expect(() => canonicalAttr("DamageRate", "DamageRate_Melee_S0DamageRate", "affix 9999")).toThrow(
            /DamageRate_Melee_S0DamageRate.*affix 9999/
        )
    })

    test("原型链键按未知属性抛错", () => {
        expect(() => canonicalAttr("__proto__", "__proto__", "affix 9999")).toThrow(/__proto__.*affix 9999/)
        expect(() => canonicalAttr("constructor", "constructor", "talent 999010")).toThrow(/constructor.*talent 999010/)
    })
})

describe("DNASeasonRift 赛季深渊", () => {
    test("子赛季、层数与排行榜规模", () => {
        const tree = riftModule(ctx()) as unknown as Record<string, any>
        expect(tree.seasons).toHaveLength(3)
        expect(tree.floors).toHaveLength(500)
        expect(tree.rankConfigs).toHaveLength(10)
        expect(tree.rankRewards).toHaveLength(6)
        expect(tree.rankRoles).toHaveLength(18)
        expect(tree.challenges).toHaveLength(2)
        expect(tree.monsterScores).toHaveLength(2)
        expect(Object.keys(tree.globals)).toHaveLength(6)
        expect(tree.floors[0]).toMatchObject({ id: 1001, floor: 1, floorType: 1, seasonId: 1, monsterLevel: 101 })
        expect(tree.floors[0].bossUnitIds).toEqual([8513851, 8514851, 8522851])
        expect(tree.eliteMonsterIds.length).toBeGreaterThan(0)
        expect(tree.floors[0].normalMonsterIds.length).toBeGreaterThan(0)
        expect(tree.floors[0].jumps[0]).toEqual({ floor: 10, time: 300 })
    })

    test("挑战掉落加成与排行榜奖励", () => {
        const tree = riftModule(ctx()) as unknown as Record<string, any>
        expect(tree.challenges[0]).toMatchObject({
            id: 101,
            type: 1,
            title: { __t: "t", key: "UI_Rift_SurvivalTrialTitle" },
            dropBonus: [{ id: 1, rate: 3000 }],
        })
        expect(tree.rankRewards[0]).toMatchObject({
            id: 1,
            subSeasonId: 1001,
            rankType: 1,
            rankRange: [1, 500],
            rewardType: 1,
            rewardMailId: 10091,
        })
    })

    test("榜单类型名、服务器榜单名、组字母与联机人数", () => {
        const tree = riftModule(ctx()) as unknown as Record<string, any>
        expect(tree.rankConfigs).toHaveLength(10)
        const byId = (id: number) => tree.rankConfigs.find((item: any) => item.id === id)
        expect(byId(1)).toMatchObject({ rankTypeName: "Solo", serverRankType: "RiftSoloRank" })
        expect(byId(1).groupLetter).toBeUndefined()
        expect(byId(1).teamSize).toBeUndefined()
        const roleConfigs = tree.rankConfigs.filter((item: any) => item.rankType === 2)
        expect(roleConfigs).toHaveLength(6)
        expect(roleConfigs.map((item: any) => item.groupLetter)).toEqual(["A", "B", "C", "D", "E", "F"])
        expect(roleConfigs.every((item: any) => item.serverRankType === "RiftRoleRank" && item.teamSize === undefined)).toBe(true)
        const teamConfigs = tree.rankConfigs.filter((item: any) => item.rankType === 3)
        expect(teamConfigs.map((item: any) => item.teamSize)).toEqual([2, 3, 4])
        expect(teamConfigs.every((item: any) => item.serverRankType === "RiftTeamRank" && item.groupLetter === undefined)).toBe(true)
    })

    test("角色组字母按子赛季 A–F 全覆盖", () => {
        const tree = riftModule(ctx()) as unknown as Record<string, any>
        expect(tree.rankRoles).toHaveLength(18)
        for (const subSeasonId of [1001, 1002, 1003]) {
            const letters = tree.rankRoles
                .filter((item: any) => item.subSeasonId === subSeasonId)
                .map((item: any) => item.groupLetter)
            expect(letters).toEqual(["A", "B", "C", "D", "E", "F"])
        }
    })

    test("排行奖励邮件 → 奖励 → 头框链完整", () => {
        const tree = riftModule(ctx()) as unknown as Record<string, any>
        expect(tree.rankRewards).toHaveLength(6)
        for (const reward of tree.rankRewards) {
            expect(reward.rewardTypeName).toBe("Period")
            expect(reward.rewardId).toBe(82054)
            expect(reward.mail).toEqual({
                title: { __t: "t", key: "Mail_Title_10091" },
                content: { __t: "t", key: "Mail_Content_10091" },
                timeLimitDays: 30,
                ifStar: true,
            })
        }
        expect(tree.rankRewards.map((item: any) => item.rankRange)).toEqual([
            [1, 500],
            [1, 200],
            [1, 500],
            [1, 200],
            [1, 500],
            [1, 200],
        ])
        expect(tree.rankRewards.filter((item: any) => item.rankType === 3)).toEqual([])
        const roleRewards = tree.rankRewards.filter((item: any) => item.rankType === 2)
        expect(roleRewards).toHaveLength(3)
        expect(roleRewards.every((item: any) => item.rankSubType === 1 && item.groupLetter === "A")).toBe(true)
        expect(tree.rankRewards.filter((item: any) => item.rankType === 1).every((item: any) => item.groupLetter === undefined)).toBe(true)
    })

    test("六语言排行字段结构一致且文本本地化", () => {
        const tree = riftModule(ctx()) as unknown as Record<string, any>
        const rankTree = { rankConfigs: tree.rankConfigs, rankRewards: tree.rankRewards, rankRoles: tree.rankRoles }
        const textmap = getTextMap()
        const rendered = LANGS.map(lang => renderTree(rankTree, lang, textmap) as Record<string, any>)
        const expected = fieldPaths(rendered[0])
        for (const output of rendered.slice(1)) expect(fieldPaths(output)).toEqual(expected)
        const titles = rendered.map(output => output.rankRewards[0].mail.title as string)
        expect(new Set(titles).size).toBe(LANGS.length)
        expect(titles.every(title => title.length > 0 && title !== "Mail_Title_10091" && !title.includes("%s"))).toBe(true)
        const contents = rendered.map(output => output.rankRewards[0].mail.content as string)
        expect(new Set(contents).size).toBe(LANGS.length)
    })
})
