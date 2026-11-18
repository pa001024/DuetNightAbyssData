/** DNASeasonProgress module - 赛季阶段、等级与天赋树。 */

import type { ModuleContext } from "../../core/Graph.ts"
import type { VNodeTree } from "../../i18n/vnode.ts"
import { canonicalAttr } from "./attrCanonical.ts"
import type { Row } from "./dnaSeasonShared.ts"
import {
    effectBase,
    entriesById,
    enumByValue,
    iconName,
    indexedEntries,
    isRow,
    numberValue,
    objectRows,
    objectTable,
    pairMap,
    put,
    resolveAttrConfig,
    tableValue,
    textNode,
    toNumber,
} from "./dnaSeasonShared.ts"

function flattenSeasonRows(value: unknown): Row[] {
    if (Array.isArray(value)) return value.flatMap(flattenSeasonRows)
    if (!isRow(value)) return []
    if ("DNASeasonId" in value) return [value]
    return Object.values(value).flatMap(flattenSeasonRows)
}

/** Lua 1 基下标读取；对象形态按原键。 */
function luaIndexed(value: unknown, index: number): unknown {
    if (Array.isArray(value)) return value[index - 1]
    if (isRow(value)) return value[String(index)]
    return undefined
}

function stages(ctx: ModuleContext): VNodeTree[] {
    return flattenSeasonRows(tableValue(ctx, "TopStage"))
        .sort((a, b) => numberValue(a.DNASeasonId) - numberValue(b.DNASeasonId) || numberValue(a.TopStage) - numberValue(b.TopStage))
        .map(row => {
            const out: Record<string, VNodeTree> = { id: numberValue(row.TopStage) }
            put(out, "seasonId", toNumber(row.DNASeasonId))
            put(out, "name", row.StageName ? textNode(row.StageName) : undefined)
            put(out, "icon", row.StageIcon ? iconName(row.StageIcon) : undefined)
            put(out, "openTime", toNumber(row.StageTime))
            return out
        })
}

function levels(ctx: ModuleContext): VNodeTree[] {
    const maxLevel = numberValue(ctx.dm.getCommonConst("DNASeasonTopLevelMax"), 100)
    return flattenSeasonRows(tableValue(ctx, "TopLevel"))
        .sort(
            (a, b) =>
                numberValue(a.DNASeasonId) - numberValue(b.DNASeasonId) ||
                numberValue(a.TopStage) - numberValue(b.TopStage) ||
                numberValue(a.TopLevel) - numberValue(b.TopLevel)
        )
        .map(row => {
            const out: Record<string, VNodeTree> = {
                seasonId: numberValue(row.DNASeasonId),
                stageId: numberValue(row.TopStage),
                level: numberValue(row.TopLevel),
            }
            // 阶段满级（TopLevelMaxExp）是经验上限，不是升级所需经验；对齐 DNASeasonTopLevelData。
            const maxExp = toNumber(row.TopLevelMaxExp)
            if (maxExp !== undefined && numberValue(row.TopLevel) === maxLevel) {
                out.stageCap = true
                out.requiredExp = 0
                out.maxExp = maxExp
            } else {
                put(out, "requiredExp", maxExp)
            }
            if (isRow(row.Reward)) {
                const reward: Record<string, VNodeTree> = {}
                put(reward, "id", toNumber(row.Reward.ID))
                put(reward, "count", toNumber(row.Reward.Num))
                if (Object.keys(reward).length > 0) out.reward = reward
            }
            return out
        })
}

function talentTrees(ctx: ModuleContext): VNodeTree[] {
    return objectRows(tableValue(ctx, "TalentTree"))
        .sort((a, b) => numberValue(a.TalentTree) - numberValue(b.TalentTree))
        .map(row => {
            const out: Record<string, VNodeTree> = { id: numberValue(row.TalentTree) }
            put(out, "total", toNumber(row.TalentNumAll))
            put(out, "activeCount", toNumber(row.TalentNumOn))
            return out
        })
}

function talentMenus(ctx: ModuleContext): VNodeTree[] {
    return objectRows(tableValue(ctx, "TalentMenu"))
        .sort((a, b) => numberValue(a.TalentType) - numberValue(b.TalentType))
        .map(row => {
            const out: Record<string, VNodeTree> = { talentType: numberValue(row.TalentType) }
            const cost = pairMap(row.ResourceId, row.ResourceNum)
            if (Object.keys(cost).length > 0) out.cost = cost
            return out
        })
}

function talentLevelUpCosts(ctx: ModuleContext): VNodeTree[] {
    return entriesById(tableValue(ctx, "TalentLevelUp")).map(([level, row]) => {
        const out: Record<string, VNodeTree> = { level: numberValue(row.TalentLevel, level) }
        const cost = pairMap(row.ResourceId, row.ResourceNum)
        if (Object.keys(cost).length > 0) out.cost = cost
        return out
    })
}

function talentEffects(talentId: number, row: Row, attrConfig: Row): VNodeTree[] {
    const result: VNodeTree[] = []
    for (const [index, effect] of indexedEntries(row.AddAttrs)) {
        const out: Record<string, VNodeTree> = { index }
        const resolved = resolveAttrConfig(effect, attrConfig)
        const rawAttr = typeof effect.AttrName === "string" ? effect.AttrName : ""
        const canonical = rawAttr ? canonicalAttr(rawAttr, resolved.key, `talent ${talentId}`) : undefined
        put(out, "attr", canonical?.attr)
        put(out, "attrConfigKey", canonical?.attrConfigKey)
        put(out, "element", canonical?.element)
        put(out, "name", resolved.config?.Name ? textNode(resolved.config.Name) : undefined)
        const value = effectBase(effect)
        put(out, "addType", value.addType)
        put(out, "base", value.base)
        put(out, "levelGrow", value.levelGrow)
        const unlockLevel = index === 0 ? 1 : toNumber(luaIndexed(row.LevelUnlock, index))
        put(out, "unlockLevel", unlockLevel)
        const description = index === 0 ? row.Desc : luaIndexed(row.EEXDesc, index)
        put(out, "description", description ? textNode(description) : undefined)
        const type = typeof effect.Type === "string" ? effect.Type : undefined
        put(out, "type", type)
        put(out, "tag", typeof effect.Tag === "string" ? effect.Tag : undefined)
        put(out, "rateZone", typeof effect.RateZone === "string" ? effect.RateZone : undefined)
        if (resolved.config?.IsPercent === true) out.isPercent = true
        if (resolved.config?.NumCorrect !== undefined) out.numCorrect = numberValue(resolved.config.NumCorrect)
        result.push(out)
    }
    return result
}

function talents(ctx: ModuleContext): VNodeTree[] {
    const attrConfig = objectTable(ctx, "AttrConfig")
    return entriesById(tableValue(ctx, "TalentList")).map(([id, row]) => {
        const out: Record<string, VNodeTree> = { id }
        put(out, "stageId", toNumber(row.TalentTree))
        put(out, "kind", toNumber(row.TalentType))
        put(out, "maxLevel", toNumber(row.TalentLevelMax))
        put(out, "name", row.Name ? textNode(row.Name) : undefined)
        put(out, "desc", row.Desc ? textNode(row.Desc) : undefined)
        put(out, "icon", row.Icon ? iconName(row.Icon) : undefined)
        const position = Array.isArray(row.IconLoc) ? row.IconLoc.map(Number).filter(Number.isFinite) : []
        if (position.length > 0) out.position = position
        const unlockChildren = Array.isArray(row.UnLock) ? row.UnLock.map(Number).filter(Number.isInteger) : []
        if (unlockChildren.length > 0) out.unlockChildren = unlockChildren
        const effects = talentEffects(id, row, attrConfig)
        if (effects.length > 0) out.effects = effects
        return out
    })
}

export function progressModule(ctx: ModuleContext): VNodeTree {
    const talentTypes = enumByValue(ctx.dm.getCommonConst("DNASeasonTalentType"))
    return {
        talentTypes,
        stages: stages(ctx),
        levels: levels(ctx),
        talentTrees: talentTrees(ctx),
        talentMenus: talentMenus(ctx),
        talentLevelUpCosts: talentLevelUpCosts(ctx),
        talents: talents(ctx),
    }
}
