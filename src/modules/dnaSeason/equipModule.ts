/** DNASeasonEquip module - 赛季装备、打造、分解、镶嵌与词缀目录。 */

import type { ModuleContext } from "../../core/Graph.ts"
import { compile, LTemplate, T, type VNodeTree } from "../../i18n/vnode.ts"
import { collectReplacementFields, skillDisplayName, skillEntry, skillTypeLabel } from "../shared/skillReplacement.ts"
import type { SkillArtifacts } from "../skill/skillModule.ts"
import type { Row } from "./dnaSeasonShared.ts"
import {
    attrEntryOut,
    entriesById,
    enumByValue,
    iconName,
    indexedEntries,
    isRow,
    numberList,
    numberValue,
    objectRows,
    objectTable,
    pairMap,
    put,
    stringList,
    tableValue,
    textNode,
    toNumber,
} from "./dnaSeasonShared.ts"

function slots(ctx: ModuleContext): VNodeTree[] {
    return objectRows(tableValue(ctx, "DNASeasonEquipSlot"))
        .sort((a, b) => numberValue(a.EquipSlot) - numberValue(b.EquipSlot))
        .map(row => {
            const out: Record<string, VNodeTree> = { id: numberValue(row.EquipSlot) }
            put(out, "name", textNode(row.SlotName))
            put(out, "baseAffixId", toNumber(row.BaseAffixId))
            put(out, "maxInlayCount", toNumber(row.MaxInlayCount))
            const pools = numberList(row.TemperAffixPoolId)
            if (pools.length > 0) out.temperAffixPoolIds = pools
            return out
        })
}

function rarities(ctx: ModuleContext): VNodeTree[] {
    return entriesById(tableValue(ctx, "DNASeasonEquipRarity")).map(([id, row]) => {
        const out: Record<string, VNodeTree> = { id }
        put(out, "showRarityId", toNumber(row.ShowRarityId))
        put(out, "name", textNode(row.RarityName))
        const minAffixCount = numberList(row.MinAffixCount)
        if (minAffixCount.length > 0) out.minAffixCount = minAffixCount
        out.hasUniqueAffix = row.HasUniqueAffix === true
        const craftTypes = numberList(row.CraftTypes)
        if (craftTypes.length > 0) out.craftTypes = craftTypes
        return out
    })
}

function powerTiers(ctx: ModuleContext): VNodeTree[] {
    return entriesById(tableValue(ctx, "DNASeasonEquipPowerTier")).map(([id, row]) => {
        const out: Record<string, VNodeTree> = { id }
        put(out, "minPower", toNumber(row.MinPower))
        put(out, "maxPower", toNumber(row.MaxPower))
        out.spAffixGet = row.SPAffixGet === true
        return out
    })
}

function namePrefixes(ctx: ModuleContext): VNodeTree[] {
    return entriesById(tableValue(ctx, "DNASeasonEquipName")).map(([id, row]) => {
        const out: Record<string, VNodeTree> = { id }
        put(out, "slot", toNumber(row.EquipSlot))
        put(out, "name", textNode(row.EquipName))
        return out
    })
}

function baseNames(ctx: ModuleContext): VNodeTree[] {
    return entriesById(tableValue(ctx, "DNASeasonEquipIcon")).map(([id, row]) => {
        const out: Record<string, VNodeTree> = { id }
        put(out, "slot", toNumber(row.EquipSlot))
        put(out, "name", textNode(row.EquipBaseName))
        put(out, "icon", row.EquipIcon ? iconName(row.EquipIcon) : undefined)
        return out
    })
}

/**
 * 现行赛季唯一装：1.8 前遗留行（1001–3003）沿用 Items 通用图集 `T_BreakRes_*`，
 * 其 UniqueAffixId 已在新赛季被其它槽位复用，继续导出会污染「所属唯一装」。
 * 现行行全部使用 `/Prop/Season/T_Season_*` 图集且为 6 位 id；图集缺失时按 id 段兜底。
 */
function isCurrentUniqueEquip(id: number, row: Row): boolean {
    const icon = typeof row.EquipIcon === "string" ? row.EquipIcon : ""
    if (icon) {
        return icon.includes("/Prop/Season") || icon.includes("T_Season_")
    }
    return id >= 100000
}

function uniqueEquips(ctx: ModuleContext): VNodeTree[] {
    return entriesById(tableValue(ctx, "DNASeasonUniqueEquip"))
        .filter(([id, row]) => isCurrentUniqueEquip(id, row))
        .map(([id, row]) => {
            const out: Record<string, VNodeTree> = { id }
            put(out, "slot", toNumber(row.EquipSlot))
            put(out, "name", textNode(row.EquipName))
            put(out, "icon", row.EquipIcon ? iconName(row.EquipIcon) : undefined)
            put(out, "affixId", toNumber(row.UniqueAffixId))
            return out
        })
}

function generateGroups(ctx: ModuleContext): VNodeTree[] {
    return objectRows(tableValue(ctx, "DNASeasonEquipGenerate"))
        .sort((a, b) => numberValue(a.DNASeasonEquipGenerateGroupId) - numberValue(b.DNASeasonEquipGenerateGroupId))
        .map(row => {
            const out: Record<string, VNodeTree> = { id: numberValue(row.DNASeasonEquipGenerateGroupId) }
            put(out, "icon", row.Icon ? iconName(row.Icon) : undefined)
            return out
        })
}

/**
 * 打造类型的官方标题 / 机制说明 TextMap 键，按 CraftId 对应。
 * 标题取各打造面板的 Text_Title，说明取 Text_Empty / Text_Desc，见：
 * - 1/2 精锻与最终精锻：WBP_Season_Bag_Craft_FinalForge_Base_C.lua:48-49,63,70
 * - 3 淬炼：WBP_Season_Bag_Craft_Temper_Base_C.lua:63-64
 * - 4 附魔：WBP_Season_Bag_Craft_Enchant_Base_C.lua:38-39
 * - 5/6/7 同属 Punch 面板（:73-74,83-87），共用 SocketDesc；5 用面板标题，
 *   6/7 用各自的镶嵌 / 拆取页签标题。
 */
const CRAFT_TEXT_KEYS: Record<number, { title: string; desc: string }> = {
    1: { title: "UI_EquipCraft_RefineTitle", desc: "UI_EquipCraft_RefineDesc" },
    2: { title: "UI_EquipCraft_RefineTitle", desc: "UI_EquipCraft_RefineFinalDesc" },
    3: { title: "UI_EquipCraft_TemperTitle", desc: "UI_EquipCraft_TemperDesc" },
    4: { title: "UI_EquipCraft_EnchantTitle", desc: "UI_EquipCraft_EnchantDesc" },
    5: { title: "UI_EquipCraft_SocketTitle", desc: "UI_EquipCraft_SocketDesc" },
    6: { title: "UI_EquipCraft_SocketTabInlay", desc: "UI_EquipCraft_SocketDesc" },
    7: { title: "UI_EquipCraft_SocketTabRemove", desc: "UI_EquipCraft_SocketDesc" },
}

function crafts(ctx: ModuleContext): VNodeTree[] {
    return objectRows(tableValue(ctx, "DNASeasonEquipCraft"))
        .sort((a, b) => numberValue(a.CraftId) - numberValue(b.CraftId))
        .map(row => {
            const out: Record<string, VNodeTree> = { id: numberValue(row.CraftId) }
            put(out, "condition", toNumber(row.Condition))
            const costItems = pairMap(row.CostItemId, row.CostItemCount)
            if (Object.keys(costItems).length > 0) out.costItems = costItems
            put(out, "costPriceId", toNumber(row.CostPriceId))
            put(out, "costPriceCount", toNumber(row.CostPriceCount))
            put(out, "maxCount", toNumber(row.MaxCount))
            put(out, "enchantGrowthFactor", toNumber(row.EnchantGrowthFactor))
            put(out, "enchantGrowthMaxCount", toNumber(row.EnchantGrowthMaxCount))
            const text = CRAFT_TEXT_KEYS[numberValue(row.CraftId)]
            if (text) {
                put(out, "title", textNode(text.title))
                put(out, "desc", textNode(text.desc))
            }
            return out
        })
}

function breakdowns(ctx: ModuleContext): VNodeTree[] {
    const result: VNodeTree[] = []
    for (const [rarity, byTier] of entriesById(tableValue(ctx, "DNASeasonEquipBreakdown"))) {
        // 同一稀有度内多个 TierId 当前共用一套回收配置；按内容分组，未来出现差异时仍按档输出。
        const groups = new Map<string, { itemIds: number[]; itemCounts: number[]; priceId?: number; price?: number; tierIds: number[] }>()
        for (const [tierId, row] of entriesById(byTier)) {
            const itemIds = numberList(row.ItemId)
            const itemCounts = numberList(row.ItemCount)
            const priceId = toNumber(row.PriceId)
            const price = toNumber(row.Price)
            const key = JSON.stringify([itemIds, itemCounts, priceId, price])
            const group = groups.get(key) ?? { itemIds, itemCounts, priceId, price, tierIds: [] }
            group.tierIds.push(tierId)
            groups.set(key, group)
        }
        for (const group of groups.values()) {
            const out: Record<string, VNodeTree> = { rarity }
            if (group.itemIds.length > 0) out.itemIds = group.itemIds
            if (group.itemCounts.length > 0) out.itemCounts = group.itemCounts
            put(out, "priceId", group.priceId)
            put(out, "price", group.price)
            out.tierIds = group.tierIds
            result.push(out)
        }
    }
    return result
}

function affixPools(ctx: ModuleContext): VNodeTree[] {
    return entriesById(tableValue(ctx, "DNASeasonAffixPool")).map(([id, row]) => {
        const out: Record<string, VNodeTree> = { id }
        put(out, "name", textNode(row.AffixPoolName))
        return out
    })
}

function rollLevels(value: unknown, planId: number): number | undefined {
    if (Array.isArray(value)) return toNumber(value[planId - 1])
    if (isRow(value)) return toNumber(value[String(planId)] ?? value[planId])
    return toNumber(value)
}

function affixLevels(ctx: ModuleContext): VNodeTree[] {
    return objectRows(tableValue(ctx, "DNASeasonAffixLevel"))
        .sort((a, b) => numberValue(a.Power) - numberValue(b.Power))
        .map(row => {
            const out: Record<string, VNodeTree> = { power: numberValue(row.Power) }
            const plans: VNodeTree[] = []
            for (const planId of [1, 2, 3, 4]) {
                const minRollLevel = rollLevels(row.MinValueLevel, planId)
                const maxRollLevel = rollLevels(row.MaxValueLevel, planId)
                if (minRollLevel === undefined && maxRollLevel === undefined) continue
                const plan: Record<string, VNodeTree> = { planId }
                put(plan, "minRollLevel", minRollLevel)
                put(plan, "maxRollLevel", maxRollLevel)
                plans.push(plan)
            }
            if (plans.length > 0) out.plans = plans
            return out
        })
}

/**
 * AffixDes + DescValues → 展示文本。
 * 当前带 DescValues 的赛季词缀（唯一/特殊词缀）总档数为 1，数值不随 RollLevel 变化；
 * 随等级变化的 AddSkillLevel 词缀没有 DescValues，因此这里固定按 RollLevel 1 计算。
 */
function affixDescription(ctx: ModuleContext, row: Row): VNodeTree | undefined {
    if (typeof row.AffixDes !== "string" || row.AffixDes === "") return undefined
    const values = Array.isArray(row.DescValues) ? row.DescValues : []
    if (values.length === 0) return T(row.AffixDes)
    const computed = values
        .filter((value): value is string => typeof value === "string")
        .map(value => compile(ctx.dm.calcSkillDesc(value, 1)))
    if (computed.length === 0) return T(row.AffixDes)
    return LTemplate(row.AffixDes, computed, true, true)
}

/**
 * 词条 → 可玩角色：专属词条 id 即 BattleChar.SkillList 中的技能 id。
 * 只按表键与数值列表关联；武器专属词条（BattleWeapon.WeaponSkillList）不在本索引中。
 */
function charIdsBySkill(ctx: ModuleContext): Map<number, number[]> {
    const playable = new Set(entriesById(tableValue(ctx, "Char")).map(([id]) => id))
    const battleChars = entriesById(tableValue(ctx, "BattleChar"))
    if (playable.size === 0 || battleChars.length === 0) {
        throw new Error("DNASeasonEquip: Char/BattleChar 表为空，无法建立词条角色关联")
    }
    const result = new Map<number, number[]>()
    for (const [charId, row] of battleChars) {
        if (!playable.has(charId)) continue
        for (const skillId of numberList(row.SkillList)) {
            const charIds = result.get(skillId)
            if (!charIds) result.set(skillId, [charId])
            else if (!charIds.includes(charId)) charIds.push(charId)
        }
    }
    return result
}

/** 严格数值 id：拒绝空串/非有限值（Number("") === 0）。 */
function numericId(value: unknown): number | undefined {
    if (typeof value === "number") return Number.isFinite(value) ? value : undefined
    if (typeof value !== "string" || value.trim() === "") return undefined
    const number = Number(value)
    return Number.isFinite(number) ? number : undefined
}

/**
 * 词条技能替换表（与 MOD `技能替换` 同形）：直接 ActivateSkills 优先，再合并
 * PassiveEffect.Vars.BuffId → Buff.ActivateSkills 的间接映射（如 310201→310212）。
 * 名称优先取新技能 SkillName，缺失时沿用原技能名；类型取技能按钮分类 SkillBtnDesc
 * （本地 Skill.类型 同源），缺失回落 weaponSkillName，消费侧不得据此做伤害分类。
 * `字段` 是目标技能自身 SkillDesc 的展示值（1 级），不是词条改写后的伤害：
 * 2040601→2040603 两者共用同一组 desc（字段与源 2040601 逐值相同），词条「子弹倍率 +120%」
 * 在 BeginNodeId=2040631 → SkillEffects[2040631] → CreateSkillCreature 链上，当前未导出。
 * 无可解析字段时只输出身份/名称，不编造数值；未启用 uasset，取消/连段时序固定为空。
 */
async function affixSkillReplacements(
    ctx: ModuleContext,
    skill: SkillArtifacts,
    affixId: number,
    row: Row
): Promise<Record<string, VNodeTree> | undefined> {
    const pairs = new Map<number, number>()
    const direct = isRow(row.ActivateSkills) ? row.ActivateSkills : {}
    for (const [fromKey, toValue] of Object.entries(direct)) {
        const from = numericId(fromKey)
        const to = numericId(toValue)
        if (from === undefined || to === undefined) continue
        pairs.set(from, to)
    }
    const passiveId = numericId(row.PassiveEffectID)
    if (passiveId !== undefined) {
        const passive = ctx.dm.getTableItem("PassiveEffect", passiveId) as Row | undefined
        const buffId = numericId(passive?.Vars?.BuffId)
        const buff = buffId === undefined ? undefined : (ctx.dm.getTableItem("Buff", buffId) as Row | undefined)
        const activated = isRow(buff?.ActivateSkills) ? buff.ActivateSkills : {}
        for (const [fromKey, toValue] of Object.entries(activated)) {
            const from = numericId(fromKey)
            const to = numericId(toValue)
            if (from === undefined || to === undefined || pairs.has(from)) continue
            pairs.set(from, to)
        }
    }
    if (pairs.size === 0) return undefined
    const out: Record<string, VNodeTree> = {}
    for (const from of [...pairs.keys()].sort((a, b) => a - b)) {
        const to = pairs.get(from) as number
        const entry = skillEntry(ctx, to)
        if (!entry) {
            ctx.log(`[DNASeasonEquip] 词条 ${affixId} 的替换技能 ${to} 不在 Skill 表，已跳过`)
            continue
        }
        const fields = collectReplacementFields(ctx, skill, from, to, entry)
        await skill.applySkillTiming(entry, fields, {
            skillNodeData: nodeId => {
                const node = ctx.dm.getTableItem("SkillNode", nodeId) as Row | undefined
                return node && typeof node === "object" ? node : undefined
            },
            animMetaForNode: async () => ({ cancel: 0, combo: 0 }),
        })
        const replacement: Record<string, VNodeTree> = {
            id: to,
            名称: entry.SkillName ? T(entry.SkillName) : skillDisplayName(from, skillEntry(ctx, from)),
        }
        const type = skillTypeLabel(entry)
        if (type !== undefined) replacement.类型 = type
        if (fields.length > 0) replacement.字段 = fields
        out[String(from)] = replacement
    }
    return Object.keys(out).length > 0 ? out : undefined
}

async function affixes(ctx: ModuleContext, skill: SkillArtifacts): Promise<VNodeTree[]> {
    const attrConfig = objectTable(ctx, "AttrConfig")
    const charIndex = charIdsBySkill(ctx)
    return Promise.all(
        entriesById(tableValue(ctx, "DNASeasonEquipAffix")).map(async ([id, row]) => {
            const out: Record<string, VNodeTree> = { id }
            put(out, "plan", toNumber(row.PlanId))
            put(out, "pool", toNumber(row.AffixPoolId))
            const addAttrs = indexedEntries(row.AddAttrs)
                .map(([, entry]) => attrEntryOut(entry, attrConfig, `affix ${id}`))
                .filter(item => Object.keys(item).length > 0)
            if (addAttrs.length > 0) out.addAttrs = addAttrs
            const addSkillLevel = isRow(row.AddSkillLevel) ? row.AddSkillLevel : undefined
            if (addSkillLevel) {
                const skillOut: Record<string, VNodeTree> = {}
                const skillIds = numberList(addSkillLevel.SkillID)
                if (skillIds.length > 0) skillOut.skillIds = skillIds
                const skillTypes = stringList(addSkillLevel.SkillType)
                if (skillTypes.length > 0) skillOut.skillTypes = skillTypes
                if (Object.keys(skillOut).length > 0) out.addSkillLevel = skillOut
            }
            put(out, "passiveEffectId", toNumber(row.PassiveEffectID))
            if (isRow(row.ActivateSkills)) out.activateSkills = row.ActivateSkills
            const replacements = await affixSkillReplacements(ctx, skill, id, row)
            if (replacements) out.skillReplacements = replacements
            put(out, "minValue", toNumber(row.MinValue))
            put(out, "maxValue", toNumber(row.MaxValue))
            put(out, "totalValueLevel", toNumber(row.TotalValueLevel))
            if (isRow(row.AffixUpdatePerLvFunc)) out.affixUpdatePerLvFunc = row.AffixUpdatePerLvFunc
            if (isRow(row.AncientFunc)) out.ancientFunc = row.AncientFunc
            if (isRow(row.MaxAffixUpdateFunc)) out.maxAffixUpdateFunc = row.MaxAffixUpdateFunc
            const exclusionAffixIds = numberList(row.RexclusionAffixId)
            if (exclusionAffixIds.length > 0) out.exclusionAffixIds = exclusionAffixIds
            put(out, "desc", affixDescription(ctx, row))
            put(out, "charIds", charIndex.get(id))
            return out
        })
    )
}

function inlays(ctx: ModuleContext): VNodeTree[] {
    const breakdownTable = objectTable(ctx, "DNASeasonInlayBreakdown")
    return entriesById(tableValue(ctx, "DNASeasonEquipInlay")).map(([id, row]) => {
        const out: Record<string, VNodeTree> = { id }
        put(out, "inlayType", toNumber(row.InlayType))
        const affixIdsBySlot: Record<string, number[]> = {}
        if (isRow(row.InlayAffixId)) {
            for (const [affixId, slotTypes] of Object.entries(row.InlayAffixId)) {
                const list = numberList(slotTypes)
                if (list.length > 0) affixIdsBySlot[affixId] = list
            }
        }
        if (Object.keys(affixIdsBySlot).length > 0) out.affixIdsBySlot = affixIdsBySlot
        const breakdown = breakdownTable[String(id)]
        if (isRow(breakdown)) {
            const breakdownOut: Record<string, VNodeTree> = {}
            const itemIds = numberList(breakdown.ItemId)
            const itemCounts = numberList(breakdown.ItemCount)
            if (itemIds.length > 0) breakdownOut.itemIds = itemIds
            if (itemCounts.length > 0) breakdownOut.itemCounts = itemCounts
            put(breakdownOut, "priceId", toNumber(breakdown.PriceId))
            put(breakdownOut, "price", toNumber(breakdown.Price))
            if (Object.keys(breakdownOut).length > 0) out.breakdown = breakdownOut
        }
        return out
    })
}

export async function equipModule(ctx: ModuleContext): Promise<VNodeTree> {
    const skill = ctx.getArtifact<SkillArtifacts>("Skill")
    if (!skill) throw new Error('DNASeasonEquip 需要 Skill 模块产物（register.ts deps: ["Skill"]）')
    const slotTypes = enumByValue(ctx.dm.getCommonConst("DNASeasonEquipSlotType"))
    const craftTypes = enumByValue(ctx.dm.getCommonConst("DNASeasonEquipCraftType"))
    return {
        slotTypes,
        craftTypes,
        slots: slots(ctx),
        rarities: rarities(ctx),
        powerTiers: powerTiers(ctx),
        namePrefixes: namePrefixes(ctx),
        baseNames: baseNames(ctx),
        uniqueEquips: uniqueEquips(ctx),
        generateGroups: generateGroups(ctx),
        crafts: crafts(ctx),
        breakdowns: breakdowns(ctx),
        affixPools: affixPools(ctx),
        affixLevels: affixLevels(ctx),
        affixes: await affixes(ctx, skill),
        inlays: inlays(ctx),
    }
}
