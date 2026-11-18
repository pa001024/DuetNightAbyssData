/** DNASeason module - 赛季总览、难度、委托、任务、增益与赛季经济。 */

import type { ModuleContext } from "../../core/Graph.ts"
import type { VNodeTree } from "../../i18n/vnode.ts"
import type { Row } from "./dnaSeasonShared.ts"
import {
    entriesById,
    entriesByNumericKey,
    iconName,
    isRow,
    numberList,
    numberRecord,
    numberValue,
    objectRows,
    objectTable,
    pairMap,
    put,
    tableValue,
    textNode,
    toNumber,
    zipValues,
} from "./dnaSeasonShared.ts"

function questPhases(ctx: ModuleContext, questMain: Row | undefined): VNodeTree[] {
    if (!questMain || !isRow(questMain.PhaseCoreQuest)) return []
    const phaseTable = objectTable(ctx, "CommonQuestPhase")
    const phaseQuestIds = objectTable(ctx, "QuestPhaseId2QuestId")
    const details = objectTable(ctx, "CommonQuestDetail")
    const phaseIds = Object.keys(questMain.PhaseCoreQuest)
        .map(Number)
        .filter(Number.isInteger)
        .sort((a, b) => a - b)
    return phaseIds.map(phaseId => {
        const phase = phaseTable[String(phaseId)]
        const questIdList = numberList(phaseQuestIds[String(phaseId)])
        const quests: VNodeTree[] = []
        for (const questId of questIdList) {
            const detail = details[String(questId)]
            if (!isRow(detail)) continue
            const quest: Record<string, VNodeTree> = { id: questId }
            put(quest, "desc", detail.StarterQuestDes ? textNode(detail.StarterQuestDes) : undefined)
            put(quest, "target", toNumber(detail.Target))
            const targetIds = numberList(detail.TargetId)
            if (targetIds.length > 0) quest.targetIds = targetIds
            const rewardIds = numberList(detail.QuestReward)
            if (rewardIds.length > 0) quest.rewardIds = rewardIds
            put(quest, "jumpUiId", toNumber(detail.JumpUIId))
            quests.push(quest)
        }
        const out: Record<string, VNodeTree> = { phaseId }
        put(out, "index", isRow(phase) ? toNumber(phase.Index) : undefined)
        put(out, "coreQuestId", toNumber(questMain.PhaseCoreQuest[String(phaseId)]))
        if (quests.length > 0) out.quests = quests
        return out
    })
}

function seasons(ctx: ModuleContext): VNodeTree[] {
    const questMainById = new Map(
        objectRows(tableValue(ctx, "DNASeasonQuestMain")).map(row => [numberValue(row.DNASeasonID), row] as const)
    )
    const commissionRows = objectRows(tableValue(ctx, "DNASeasonCommissions")).sort((a, b) => numberValue(a.Sort) - numberValue(b.Sort))
    const seasonRows = objectRows(tableValue(ctx, "DNASeasonMain")).sort((a, b) => numberValue(a.DNASeasonId) - numberValue(b.DNASeasonId))
    return seasonRows.map(main => {
        const id = numberValue(main.DNASeasonId)
        const questMain = questMainById.get(id)
        const eventId = isRow(questMain) ? toNumber(questMain.RelatedEventId) : undefined
        const out: Record<string, VNodeTree> = { id }
        put(out, "startTime", toNumber(main.StartTime))
        put(out, "endTime", toNumber(main.EndTime))
        put(out, "phaseCount", toNumber(main.PhaseCount))
        const phaseDuration = numberList(main.PhaseDuration)
        if (phaseDuration.length > 0) out.phaseDuration = phaseDuration
        // 活动名称/描述/规则/时间由 Event.json 按同一 ID 输出，这里只保留关联 ID。
        put(out, "eventId", eventId)
        if (isRow(questMain)) {
            put(out, "image", questMain.ImagePath ? iconName(questMain.ImagePath) : undefined)
            const phases = questPhases(ctx, questMain)
            if (phases.length > 0) out.questPhases = phases
        }
        const commissions: VNodeTree[] = []
        for (const commission of commissionRows) {
            // 副本数据只保留引用，名称/描述/类型/内容由 Dungeon.json 按 dungeonId 输出。
            const commissionOut: Record<string, VNodeTree> = { dungeonId: numberValue(commission.DungeonId) }
            put(commissionOut, "ruleId", toNumber(commission.CommissionsRuleId))
            put(commissionOut, "sort", toNumber(commission.Sort))
            put(commissionOut, "image", commission.TabImagePath ? iconName(commission.TabImagePath) : undefined)
            commissions.push(commissionOut)
        }
        if (commissions.length > 0) out.commissions = commissions
        return out
    })
}

function tiers(ctx: ModuleContext): VNodeTree[] {
    return objectRows(tableValue(ctx, "DNASeasonTier"))
        .sort((a, b) => numberValue(a.TierId) - numberValue(b.TierId))
        .map(tier => {
            const out: Record<string, VNodeTree> = { id: numberValue(tier.TierId) }
            put(out, "tierLevel", toNumber(tier.TierLevel))
            put(out, "name", textNode(tier.Name))
            put(out, "nameTier", typeof tier.NameTier === "string" ? tier.NameTier : undefined)
            put(out, "tips", tier.Tips ? textNode(tier.Tips) : undefined)
            put(out, "monsterLevel", toNumber(tier.MonsterLevel))
            put(out, "unlockCondition", toNumber(tier.UnlockCondition))
            put(out, "unlockText", tier.UnlockConditionText ? textNode(tier.UnlockConditionText) : undefined)
            const dropBonus = zipValues(tier.DropBonusId, tier.DropBonusRate).map(item => ({ id: item.id, rate: item.value }))
            if (dropBonus.length > 0) out.dropBonus = dropBonus
            return out
        })
}

function buffTypes(ctx: ModuleContext): VNodeTree[] {
    const table = objectTable(ctx, "DNASeasonQuestBuffType")
    return Object.entries(table)
        .filter(([, value]) => isRow(value))
        .sort(([a], [b]) => (a < b ? -1 : a > b ? 1 : 0))
        .map(([id, value]) => {
            const row = value as Row
            const out: Record<string, VNodeTree> = { id }
            put(out, "desc", row.BuffDes ? textNode(row.BuffDes) : undefined)
            put(out, "icon", row.Icon ? iconName(row.Icon) : undefined)
            put(out, "smallIcon", row.SIcon ? iconName(row.SIcon) : undefined)
            return out
        })
}

function buffLevels(ctx: ModuleContext): VNodeTree[] {
    return objectRows(tableValue(ctx, "DNASeasonQuestBuffUpdate"))
        .sort((a, b) => numberValue(a.DNASeasonBuffUpdateId) - numberValue(b.DNASeasonBuffUpdateId))
        .map(row => {
            const out: Record<string, VNodeTree> = { id: numberValue(row.DNASeasonBuffUpdateId) }
            put(out, "seasonId", toNumber(row.DNASeasonId))
            put(out, "type", typeof row.DNASeasonBuffType === "string" ? row.DNASeasonBuffType : undefined)
            put(out, "level", toNumber(row.DNASeasonBuffLevel))
            const cost = pairMap(row.ResourceId, row.ResourceNum)
            if (Object.keys(cost).length > 0) out.cost = cost
            put(out, "dropBonusId", toNumber(row.DNASeasonDropBonusId))
            put(out, "dropBonusRate", toNumber(row.DNASeasonDropBonusRate))
            return out
        })
}

function dropBonuses(ctx: ModuleContext): VNodeTree[] {
    return objectRows(tableValue(ctx, "DNASeasonDropBonus"))
        .sort((a, b) => numberValue(a.DropBonusId) - numberValue(b.DropBonusId))
        .map(row => {
            const out: Record<string, VNodeTree> = { id: numberValue(row.DropBonusId) }
            put(out, "type", typeof row.DropBonusType === "string" ? row.DropBonusType : undefined)
            const params = numberList(row.DropBonusParam)
            if (params.length > 0) out.params = params
            return out
        })
}

/** 赛季资源只保留 ID 引用；本玩法专属字段合并进 Resource.json。 */
function resources(ctx: ModuleContext): number[] {
    return entriesById(tableValue(ctx, "DNASeasonResource")).map(([id]) => id)
}

function resourceTabs(ctx: ModuleContext): VNodeTree[] {
    return objectRows(tableValue(ctx, "DNASeasonResourceTab"))
        .sort((a, b) => numberValue(a.ResourceTabId) - numberValue(b.ResourceTabId))
        .map(row => {
            const out: Record<string, VNodeTree> = { id: numberValue(row.ResourceTabId) }
            put(out, "name", textNode(row.Name))
            const list = numberList(row.ResourceList)
            if (list.length > 0) out.resources = list
            return out
        })
}

function bagTabs(ctx: ModuleContext): VNodeTree[] {
    return objectRows(tableValue(ctx, "DNASeasonBagTab"))
        .sort((a, b) => numberValue(a.BagTabId) - numberValue(b.BagTabId))
        .map(row => {
            const out: Record<string, VNodeTree> = { id: numberValue(row.BagTabId) }
            put(out, "name", textNode(row.Name))
            put(out, "maxItemNum", toNumber(row.MaxItemNum))
            put(out, "fullToast", row.FullToast ? textNode(row.FullToast) : undefined)
            return out
        })
}

function stashTabs(ctx: ModuleContext): VNodeTree[] {
    return objectRows(tableValue(ctx, "DNASeasonStashTab"))
        .sort((a, b) => numberValue(a.StashTabId) - numberValue(b.StashTabId))
        .map(row => {
            const out: Record<string, VNodeTree> = { id: numberValue(row.StashTabId) }
            put(out, "name", textNode(row.Name))
            put(out, "maxItemNum", toNumber(row.MaxItemNum))
            const unlockCost = numberRecord(row.UnlockResource)
            if (Object.keys(unlockCost).length > 0) out.unlockCost = unlockCost
            return out
        })
}

function commissionTiers(ctx: ModuleContext): VNodeTree[] {
    return entriesByNumericKey(tableValue(ctx, "CommissionsTierRule")).map(([ruleId, tiers]) => {
        const rows = objectRows(tiers).sort((a, b) => numberValue(a.TierId) - numberValue(b.TierId))
        const out: Record<string, VNodeTree> = { ruleId }
        const tierList: VNodeTree[] = rows.map(row => {
            const tier: Record<string, VNodeTree> = { tierId: numberValue(row.TierId) }
            const dropRewards = numberRecord(row.DropReward)
            if (Object.keys(dropRewards).length > 0) tier.dropRewards = dropRewards
            const dungeonRewards = numberList(row.DungeonReward)
            if (dungeonRewards.length > 0) tier.dungeonRewards = dungeonRewards
            put(tier, "dungeonRewardView", toNumber(row.DungeonRewardView))
            return tier
        })
        if (tierList.length > 0) out.tiers = tierList
        return out
    })
}

function nestBosses(ctx: ModuleContext): VNodeTree[] {
    return entriesById(tableValue(ctx, "NestBossConfig")).map(([dungeonId, row]) => {
        // 副本数据只保留引用，名称等由 Dungeon 数据按 dungeonId 提供。
        const out: Record<string, VNodeTree> = { dungeonId }
        put(out, "keyId", toNumber(row.KeyID))
        put(out, "seasonDifficulty", toNumber(row.SeasonDifficulty))
        return out
    })
}

function globalConstants(ctx: ModuleContext): Record<string, VNodeTree> {
    const table = objectTable(ctx, "DNASeasonGlobalConstant")
    const result: Record<string, VNodeTree> = {}
    for (const [key, row] of Object.entries(table)) {
        if (!isRow(row)) continue
        const numeric = toNumber(row.ConstantValue)
        if (numeric !== undefined) result[key] = numeric
        else if (typeof row.ConstantValue === "string" || typeof row.ConstantValue === "boolean") result[key] = row.ConstantValue
    }
    return result
}

function equipConstants(ctx: ModuleContext): VNodeTree[] {
    return objectRows(tableValue(ctx, "DNASeasonEquipConstant"))
        .sort((a, b) => numberValue(a.SeasonId) - numberValue(b.SeasonId))
        .map(row => {
            const out: Record<string, VNodeTree> = { seasonId: numberValue(row.SeasonId) }
            put(out, "baseAffixReduce", toNumber(row.BaseAffixReduce))
            put(out, "randomAffixReduce", toNumber(row.RandomAffixReduce))
            return out
        })
}

export function seasonModule(ctx: ModuleContext): VNodeTree {
    return {
        seasons: seasons(ctx),
        tiers: tiers(ctx),
        buffTypes: buffTypes(ctx),
        buffLevels: buffLevels(ctx),
        dropBonuses: dropBonuses(ctx),
        resources: resources(ctx),
        resourceTabs: resourceTabs(ctx),
        bagTabs: bagTabs(ctx),
        stashTabs: stashTabs(ctx),
        commissionTiers: commissionTiers(ctx),
        nestBosses: nestBosses(ctx),
        equipConstants: equipConstants(ctx),
        globalConstants: globalConstants(ctx),
    }
}
