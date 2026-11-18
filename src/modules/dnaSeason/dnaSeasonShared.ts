/** DNASeason 系列模块共享的表读取、数值归一和文本/图标处理。 */

import type { ModuleContext } from "../../core/Graph.ts"
import { T, type VNodeTree } from "../../i18n/vnode.ts"
import { iconName as iconNameOf, sequence } from "../shared/dataHelpers.ts"
import { canonicalAttr } from "./attrCanonical.ts"

export type Row = Record<string, any>

export function isRow(value: unknown): value is Row {
    return !!value && typeof value === "object" && !Array.isArray(value)
}

/** 读取 Lua 表（对象或数组）；缺失时返回 undefined。 */
export function tableValue(ctx: ModuleContext, name: string): unknown {
    return ctx.dm.getTable(name)
}

/** 读取对象形态的表（非数组）；数组或缺失时返回空对象。 */
export function objectTable(ctx: ModuleContext, name: string): Row {
    const value = tableValue(ctx, name)
    return isRow(value) ? (value as Row) : {}
}

/** 表内的行（对象或数组元素）。 */
export function objectRows(value: unknown): Row[] {
    if (Array.isArray(value)) return value.filter(isRow)
    if (!isRow(value)) return []
    return Object.values(value).filter(isRow)
}

/** 数字键表 → [键, 值]，按键升序；值可以是行、数组等任意形态。 */
export function entriesByNumericKey(value: unknown): Array<[number, unknown]> {
    if (Array.isArray(value)) return value.map((item, index) => [index + 1, item] as [number, unknown])
    if (!isRow(value)) return []
    return Object.entries(value)
        .map(([key, item]) => [Number(key), item] as [number, unknown])
        .filter(([id]) => Number.isInteger(id))
        .sort(([a], [b]) => a - b)
}

/** 数字键表 → [键, 行]，按键升序。数组按 1 基下标。 */
export function entriesById(value: unknown): Array<[number, Row]> {
    return entriesByNumericKey(value)
        .filter((entry): entry is [number, Row] => isRow(entry[1]))
        .map(([id, row]) => [id, row as Row] as [number, Row])
}

export function toNumber(value: unknown): number | undefined {
    const result = Number(value)
    return Number.isFinite(result) ? result : undefined
}

export function numberValue(value: unknown, fallback = 0): number {
    return toNumber(value) ?? fallback
}

export function numberList(value: unknown): number[] {
    if (value === undefined || value === null) return []
    const list = Array.isArray(value) ? value : isRow(value) ? sequence(value) : [value]
    const result: number[] = []
    for (const item of list) {
        const number = toNumber(item)
        if (number !== undefined) result.push(number)
    }
    return result
}

export function stringList(value: unknown): string[] {
    if (value === undefined || value === null) return []
    const list = Array.isArray(value) ? value : isRow(value) ? sequence(value) : [value]
    return list.filter((item): item is string => typeof item === "string" && item !== "")
}

/** 文本 key → vnode；空值返回空串。与现有模块一致：TextMap 缺 key 时由渲染层回退为原 key。 */
export function textNode(value: unknown): VNodeTree {
    return typeof value === "string" ? T(value) : ""
}

/** 资产路径 → 图标名（T_ 开头，去扩展/引号）。 */
export function iconName(value: unknown): string {
    return typeof value === "string" ? iconNameOf(value) : ""
}

/** 仅写入有意义的可选字段，避免输出 null/空串/空数组。 */
export function put(out: Record<string, VNodeTree>, key: string, value: VNodeTree | undefined): void {
    if (value === undefined || value === null || value === "") return
    if (Array.isArray(value) && value.length === 0) return
    out[key] = value
}

/** 字符串键 → 数字值（用于 DropReward 等外部键保持原样）。 */
export function numberRecord(value: unknown): Record<string, number> {
    if (!isRow(value)) return {}
    const result: Record<string, number> = {}
    for (const [key, item] of Object.entries(value)) {
        const number = toNumber(item)
        if (number !== undefined) result[key] = number
    }
    return result
}

/** 两个并行列表 → { id: value }；长度按较短者对齐。 */
export function pairMap(ids: unknown, values: unknown): Record<string, number> {
    const idList = numberList(ids)
    const valueList = numberList(values)
    const result: Record<string, number> = {}
    for (let index = 0; index < Math.min(idList.length, valueList.length); index++) result[String(idList[index])] = valueList[index]
    return result
}

/** 两个并行列表 → [{ id, value }]。 */
export function zipValues(ids: unknown, values: unknown): Array<{ id: number; value: number }> {
    const idList = numberList(ids)
    const valueList = numberList(values)
    const result: Array<{ id: number; value: number }> = []
    for (let index = 0; index < Math.min(idList.length, valueList.length); index++) {
        result.push({ id: idList[index], value: valueList[index] })
    }
    return result
}

/**
 * 带索引的配置项列表（AddAttrs 等）：
 * - Lua 数组按 1 基下标；
 * - 数字键对象按键升序；
 * - 单条配置（直接含 AttrName）按索引 0。
 */
export function indexedEntries(value: unknown): Array<[number, Row]> {
    if (Array.isArray(value)) {
        return value
            .map((row, index) => [index + 1, row] as const)
            .filter(([, row]) => isRow(row))
            .map(([index, row]) => [index, row as Row] as [number, Row])
    }
    if (!isRow(value)) return []
    const numericKeys = Object.keys(value).filter(key => /^\d+$/.test(key))
    if (numericKeys.length === 0) return "AttrName" in value ? [[0, value]] : []
    return numericKeys
        .map(Number)
        .sort((a, b) => a - b)
        .map(index => [index, value[String(index)] as Row] as [number, Row])
        .filter(([, row]) => isRow(row))
}

/** 公共枚举（如 DNASeasonTalentType）→ { 数值: 英文名 }。 */
export function enumByValue(value: unknown): Record<string, string> {
    if (!isRow(value)) return {}
    const result: Record<string, string> = {}
    for (const [name, item] of Object.entries(value)) {
        const number = toNumber(item)
        if (number !== undefined) result[String(number)] = name
    }
    return result
}

/**
 * 解析词缀/天赋 AddAttrs 的显示 AttrConfig。
 * 对齐 DNASeasonAffixValueUtils.ResolveDisplayAttrConfig 与 AvatarUtils.GetAttrNameFromAttrData：
 * - DamageRate/DamagedRate 优先 Individual → Tag_Zone → Zone → 基础名；
 * - 其他属性有 Type 时优先 AttrName_Type；
 * - 最后退回 AttrName 与 AttrName_Normal。
 */
export function resolveAttrConfig(entry: Row, attrConfig: Row): { key: string; config?: Row } {
    const attrName = typeof entry.AttrName === "string" ? entry.AttrName : ""
    if (!attrName) return { key: "" }
    if (attrName === "DamageRate" || attrName === "DamagedRate") {
        const tag = typeof entry.DamageTag === "string" ? entry.DamageTag : typeof entry.Tag === "string" ? entry.Tag : "NoTag"
        if (entry.IndividualRateZone !== undefined && entry.IndividualRateZone !== null) {
            const key = `${attrName}_${tag}_Individual`
            return { key, config: isRow(attrConfig[key]) ? attrConfig[key] : undefined }
        }
        const zone = typeof entry.RateZone === "string" ? entry.RateZone : "Normal"
        const qualified = `${attrName}_${tag}_${zone}`
        if (isRow(attrConfig[qualified])) return { key: qualified, config: attrConfig[qualified] }
        const zoneKey = `${attrName}_${zone}`
        if (isRow(attrConfig[zoneKey])) return { key: zoneKey, config: attrConfig[zoneKey] }
        return { key: attrName, config: isRow(attrConfig[attrName]) ? attrConfig[attrName] : undefined }
    }
    if (typeof entry.Type === "string" && entry.Type !== "") {
        const typed = `${attrName}_${entry.Type}`
        if (isRow(attrConfig[typed])) return { key: typed, config: attrConfig[typed] }
    }
    if (isRow(attrConfig[attrName])) return { key: attrName, config: attrConfig[attrName] }
    const normal = `${attrName}_Normal`
    if (isRow(attrConfig[normal])) return { key: normal, config: attrConfig[normal] }
    return { key: attrName }
}

/** 词缀/天赋 AddAttrs 单条配置的公共导出字段（属性名已规范化为 dna-builder 键）。 */
export function attrEntryOut(entry: Row, attrConfig: Row, owner: string): Record<string, VNodeTree> {
    const out: Record<string, VNodeTree> = {}
    const resolved = resolveAttrConfig(entry, attrConfig)
    const rawAttr = typeof entry.AttrName === "string" ? entry.AttrName : ""
    const canonical = rawAttr ? canonicalAttr(rawAttr, resolved.key, owner) : undefined
    put(out, "attr", canonical?.attr)
    put(out, "attrConfigKey", canonical?.attrConfigKey)
    put(out, "element", canonical?.element)
    put(out, "name", resolved.config?.Name ? textNode(resolved.config.Name) : undefined)
    put(out, "addType", typeof entry.AddType === "string" ? entry.AddType : undefined)
    put(out, "type", typeof entry.Type === "string" ? entry.Type : undefined)
    put(out, "tag", typeof entry.Tag === "string" ? entry.Tag : undefined)
    put(out, "damageTag", typeof entry.DamageTag === "string" ? entry.DamageTag : undefined)
    put(out, "rateZone", typeof entry.RateZone === "string" ? entry.RateZone : undefined)
    put(out, "elementType", typeof entry.ElementType === "string" ? entry.ElementType : undefined)
    put(out, "allowModMultiplier", typeof entry.AllowModMultiplier === "string" ? entry.AllowModMultiplier : undefined)
    if (entry.IndividualRateZone !== undefined) out.individualRateZone = numberValue(entry.IndividualRateZone)
    if (entry.AllowSkillIntensity !== undefined)
        out.allowSkillIntensity = entry.AllowSkillIntensity === true || numberValue(entry.AllowSkillIntensity) === 1
    if (entry.SupLimitRate !== undefined) out.supLimitRate = numberValue(entry.SupLimitRate)
    if (entry.SupLimitValue !== undefined) out.supLimitValue = numberValue(entry.SupLimitValue)
    if (resolved.config?.IsPercent === true) out.isPercent = true
    if (resolved.config?.NumCorrect !== undefined) out.numCorrect = numberValue(resolved.config.NumCorrect)
    return out
}

/** 属性/天赋效果值：Rate/Value + LevelGrow 的线性表达。 */
export function effectBase(entry: Row): { addType?: "Rate" | "Value"; base?: number; levelGrow?: number } {
    const levelGrow = toNumber(entry.LevelGrow)
    if (entry.Rate !== undefined) {
        return {
            addType: "Rate",
            base: toNumber(entry.Rate),
            ...(levelGrow === undefined ? {} : { levelGrow }),
        }
    }
    if (entry.Value !== undefined) {
        return {
            addType: "Value",
            base: toNumber(entry.Value),
            ...(levelGrow === undefined ? {} : { levelGrow }),
        }
    }
    return levelGrow === undefined ? {} : { levelGrow }
}
