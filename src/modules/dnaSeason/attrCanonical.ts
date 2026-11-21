/** DNASeason 原始引擎属性名 → dna-builder 规范属性名；对齐 packages/data/transcend.ts 的 mapTranscendAttr。 */

/** 元素英文键（与输出 type 的元素枚举一致）→ 游戏内元素名 */
const ELEMENT_NAMES = new Map<string, string>([
    ["Fire", "火"],
    ["Water", "水"],
    ["Thunder", "雷"],
    ["Wind", "风"],
    ["Light", "光"],
    ["Dark", "暗"],
])

/** 通用属性词条（含只作展示的回复 / 移速属性） */
const BASE_ATTRS = new Map<string, string>([
    ["ATK", "攻击"],
    ["MaxHp", "生命"],
    ["MaxES", "护盾"],
    ["DEF", "防御"],
    ["MaxSp", "神智"],
    ["SkillIntensity", "技能威力"],
    ["SkillEfficiency", "技能效益"],
    ["SkillSustain", "技能耐久"],
    ["SkillRange", "技能范围"],
    ["StrongValue", "昂扬"],
    ["EnmityValue", "背水"],
    ["HyperTriggerRate", "充盈威力"],
    ["HpRecoverValue", "生命回复"],
    ["HpRecoverValueModifierRate", "生命恢复增幅"],
    ["WalkSpeedModifier", "移动速度"],
    ["SpRecoverValue", "神智回复"],
])

/** 武器细分类型（词条 attrConfigKey 后缀）→ 属性前缀 */
const WEAPON_SCOPE_PREFIX = new Map<string, string>([
    ["CMelee", "普通近战"],
    ["CRanged", "普通远程"],
    ["UMelee", "同律近战"],
    ["URanged", "同律远程"],
])

/** 武器前缀类词条 → 属性后缀 */
const WEAPON_ATTR_SUFFIX = new Map<string, string>([
    ["WeaponATKModifierRate", "攻击"],
    ["WeaponCRIModifierRate", "暴击"],
    ["WeaponCRDModifierRate", "暴伤"],
    ["TriggerProbModifierRate", "触发"],
])

/** 伤害率类词条（按 attrConfigKey）→ 属性名；未登记的组合直接失败 */
const DAMAGE_RATE_KEYS = new Map<string, string>([
    ["DamageRate_Melee_Normal", "近战增伤"],
    ["DamageRate_Ranged_Normal", "远程增伤"],
    ["DamageRate_Skill_Normal", "技能伤害"],
    ["DamageRate_Summon_Normal", "召唤物伤害"],
    ["DamageRate_Almighty", "属性穿透"],
    ["DamageRate_NoTag_S0DamageRate", "赛季增伤"],
    ["DamageRate", "增伤"],
])

/** 规范化后的属性名（attr 与 attrConfigKey 一致） */
export interface CanonicalAttr {
    attr: string
    attrConfigKey: string
    /** 追伤 / 增伤按元素拆分时保留的元素英文键（Fire/Water/Thunder/Wind/Light/Dark）。 */
    element?: string
}

/** 未登记属性：直接失败，禁止透传引擎原始名。 */
function unmapped(raw: string, configKey: string, owner: string): never {
    throw new Error(`DNASeason 属性未登记规范名: attr=${raw} attrConfigKey=${configKey}（${owner}）`)
}

/**
 * 把词缀/天赋 AddAttrs 的原始属性名规范化为 dna-builder 属性键。
 * @param raw 上游 AttrName
 * @param configKey resolveAttrConfig 解析出的原始属性配置键
 * @param owner 词条/天赋标识（`affix 1001` / `talent 100010`），用于报错定位
 * @returns attr 与 attrConfigKey 同为规范名；按元素拆分的增伤 / 追伤附 element
 */
export function canonicalAttr(raw: string, configKey: string, owner: string): CanonicalAttr {
    const key = configKey || raw
    const base = BASE_ATTRS.get(raw)
    if (base) return { attr: base, attrConfigKey: base }
    if (raw === "DamageRate") {
        const name = DAMAGE_RATE_KEYS.get(key)
        if (!name) unmapped(raw, key, owner)
        return { attr: name, attrConfigKey: name }
    }
    const suffix = WEAPON_ATTR_SUFFIX.get(raw)
    if (suffix) {
        const prefix = WEAPON_SCOPE_PREFIX.get(key.split("_")[1])
        if (!prefix) unmapped(raw, key, owner)
        const name = `${prefix}${suffix}`
        return { attr: name, attrConfigKey: name }
    }
    if (raw.startsWith("ATK_")) {
        const element = ELEMENT_NAMES.get(raw.slice(4))
        if (element) {
            const name = `${element}属性攻击`
            return { attr: name, attrConfigKey: name }
        }
    }
    if (raw.endsWith("DamageRate")) {
        const elementKey = raw.slice(0, -"DamageRate".length)
        const element = ELEMENT_NAMES.get(elementKey)
        if (element) {
            const name = `${element}属性增伤`
            return { attr: name, attrConfigKey: name, element: elementKey }
        }
    }
    if (raw === "BonusDamage" || raw.startsWith("BonusDamage_")) {
        const prefix = "BonusDamage_"
        const element = key.startsWith(prefix) ? key.slice(prefix.length) : raw.slice(prefix.length)
        const elementName = ELEMENT_NAMES.get(element)
        if (elementName) {
            const name = `${elementName}属性追伤`
            return { attr: name, attrConfigKey: name, element }
        }
        // 无元素信息（裸 BonusDamage / Type 非元素）：按角色自身元素结算
        if (raw === "BonusDamage") return { attr: "自属性追伤", attrConfigKey: "自属性追伤" }
    }
    if (raw === "DamagedRate" && key === "DamagedRate_NoTag_Individual") {
        return { attr: "减伤", attrConfigKey: "减伤" }
    }
    return unmapped(raw, key, owner)
}
