/** DNASeasonRift module - 赛季深渊（裂隙）层数、挑战、排行榜与积分规则。 */

import type { ModuleContext } from "../../core/Graph.ts"
import type { VNodeTree } from "../../i18n/vnode.ts"
import {
    entriesById,
    enumByValue,
    iconName,
    isRow,
    numberList,
    numberValue,
    objectRows,
    objectTable,
    put,
    type Row,
    stringList,
    tableValue,
    textNode,
    toNumber,
    zipValues,
} from "./dnaSeasonShared.ts"

/** CommonConst.RiftRankType → 名称与服务器 RankType（Rift<Solo|Role|Team>Rank）。 */
type RankTypes = { nameByValue: Record<string, string>; valueByName: Record<string, number> }

function rankTypes(ctx: ModuleContext): RankTypes {
    const table = ctx.dm.getCommonConst("RiftRankType")
    const nameByValue = enumByValue(table)
    const valueByName: Record<string, number> = {}
    if (isRow(table)) {
        for (const [name, value] of Object.entries(table)) valueByName[name] = numberValue(value)
    }
    return { nameByValue, valueByName }
}

/** 组序号 → 组字母，对齐客户端 string.char(64 + GroupIndex)。 */
function groupLetter(index: number | undefined): string | undefined {
    if (index === undefined || !Number.isInteger(index) || index < 1 || index > 26) return undefined
    return String.fromCharCode(64 + index)
}

/** 按 id 取表行（对象键表或 1 基数组）。 */
function rowById(ctx: ModuleContext, table: string, id: number | undefined): Row | undefined {
    if (id === undefined) return undefined
    const value = tableValue(ctx, table)
    if (Array.isArray(value)) return isRow(value[id - 1]) ? (value[id - 1] as Row) : undefined
    if (!isRow(value)) return undefined
    const row = value[String(id)]
    return isRow(row) ? row : undefined
}

/** 奖励数量数组：第 index 项（可能嵌套一层数组，取首值）。 */
function countAt(value: unknown, index: number): number | undefined {
    const list = Array.isArray(value) ? value : value === undefined || value === null ? [] : [value]
    const entry = list[index] ?? list[0]
    return toNumber(Array.isArray(entry) ? entry[0] : entry)
}

function seasons(ctx: ModuleContext): VNodeTree[] {
    return entriesById(tableValue(ctx, "RiftSeason")).map(([id, row]) => {
        const out: Record<string, VNodeTree> = { id }
        put(out, "dnaSeasonId", toNumber(row.DNASeasonId))
        put(out, "subSeasonNum", toNumber(row.DNASubSeasonNum))
        put(out, "name", row.SeasonName ? textNode(row.SeasonName) : undefined)
        put(out, "startTime", toNumber(row.StartTime))
        put(out, "endTime", toNumber(row.EndTime))
        return out
    })
}

function floors(ctx: ModuleContext): { floors: VNodeTree[]; eliteMonsterIds?: number[] } {
    const entries = entriesById(tableValue(ctx, "RiftFloor"))
    const eliteLists = entries.map(([, row]) => numberList(row.EliteMonsterSpawn))
    // 当前 500 层共用同一份精英怪池；共享时只在顶层输出一次，避免逐层重复。
    const sharedElite = eliteLists.length > 0 && eliteLists.every(list => JSON.stringify(list) === JSON.stringify(eliteLists[0]))
    const result = entries.map(([floorId, row], index) => {
        const out: Record<string, VNodeTree> = { id: floorId }
        put(out, "floor", toNumber(row.Floor))
        put(out, "floorType", toNumber(row.FloorType))
        put(out, "seasonId", toNumber(row.SeasonID))
        put(out, "monsterLevel", toNumber(row.MonsterLv))
        put(out, "completeTime", toNumber(row.CompleteTime))
        put(out, "isNodeLayer", toNumber(row.IsNodeLayer))
        out.dsEnable = row.DSEnable === true
        const dungeonIds = numberList(row.DungeonID)
        if (dungeonIds.length > 0) out.dungeonIds = dungeonIds
        const bossUnitIds = numberList(row.BossUnitId)
        if (bossUnitIds.length > 0) out.bossUnitIds = bossUnitIds
        if (!sharedElite && eliteLists[index].length > 0) out.eliteMonsterIds = eliteLists[index]
        const normalMonsterIds = numberList(row.NormalMonsterSpawn)
        if (normalMonsterIds.length > 0) out.normalMonsterIds = normalMonsterIds
        const challengeIds = numberList(row.ChallengeId)
        if (challengeIds.length > 0) out.challengeIds = challengeIds
        put(out, "passReward", toNumber(row.PassReward))
        const unlockTierIds = numberList(row.UnlockTierId)
        if (unlockTierIds.length > 0) out.unlockTierIds = unlockTierIds
        const scoreRuleIds = numberList(row.ScoreRule)
        if (scoreRuleIds.length > 0) out.scoreRuleIds = scoreRuleIds
        const jumps = zipValues(row.JumpFloor, row.JumpTime).map(item => ({ floor: item.id, time: item.value }))
        if (jumps.length > 0) out.jumps = jumps
        return out
    })
    return sharedElite ? { floors: result, eliteMonsterIds: eliteLists[0] } : { floors: result }
}

function rankConfigs(ctx: ModuleContext): VNodeTree[] {
    const types = rankTypes(ctx)
    return objectRows(tableValue(ctx, "RiftRankConfig"))
        .sort((a, b) => numberValue(a.ID) - numberValue(b.ID))
        .map(row => {
            const out: Record<string, VNodeTree> = { id: numberValue(row.ID) }
            const rankType = toNumber(row.RankType)
            const rankSubType = toNumber(row.RankSubType)
            put(out, "rankType", rankType)
            put(out, "rankSubType", rankSubType)
            put(out, "capacity", toNumber(row.Capacity))
            put(out, "viewCapacity", toNumber(row.ViewCapacity))
            const rankTypeName = rankType === undefined ? undefined : types.nameByValue[String(rankType)]
            put(out, "rankTypeName", rankTypeName)
            put(out, "serverRankType", rankTypeName ? `Rift${rankTypeName}Rank` : undefined)
            if (rankType === types.valueByName.Role) put(out, "groupLetter", groupLetter(rankSubType))
            if (rankType === types.valueByName.Team && rankSubType !== undefined) put(out, "teamSize", rankSubType + 1)
            return out
        })
}

/** 邮件节点：标题/正文/期限/收藏标记，均由 Mail 行单键解析；附带奖励 id。 */
function mailInfo(ctx: ModuleContext, mailId: number | undefined): { node: Record<string, VNodeTree>; rewardId?: number } | undefined {
    const mail = rowById(ctx, "Mail", mailId)
    if (!mail) return undefined
    const node: Record<string, VNodeTree> = {}
    put(node, "title", textNode(mail.MailTitle))
    put(node, "content", textNode(mail.MailContent))
    put(node, "timeLimitDays", toNumber(mail.MailTimeLimit))
    node.ifStar = mail.IfStar === true
    return { node, rewardId: toNumber(mail.MailReward) }
}

/** 奖励物品：Reward 的 Type/Id 按位对齐，数量取 Count 同下标。 */
function rewardItems(ctx: ModuleContext, rewardId: number | undefined): VNodeTree[] {
    const reward = rowById(ctx, "Reward", rewardId)
    if (!reward) return []
    const ids = numberList(reward.Id)
    const types = stringList(reward.Type)
    const items: VNodeTree[] = []
    for (let index = 0; index < Math.min(ids.length, types.length); index++) {
        const type = types[index]
        const id = ids[index]
        const item: Record<string, VNodeTree> = { type, id }
        put(item, "count", countAt(reward.Count, index))
        if (type === "HeadFrame") put(item, "name", textNode(rowById(ctx, "HeadFrame", id)?.Name))
        items.push(item)
    }
    return items
}

function rankRewards(ctx: ModuleContext): VNodeTree[] {
    const types = rankTypes(ctx)
    const rewardTypeNames = enumByValue(ctx.dm.getCommonConst("RiftRankRewardType"))
    return objectRows(tableValue(ctx, "RiftRankReward"))
        .sort((a, b) => numberValue(a.ID) - numberValue(b.ID))
        .map(row => {
            const out: Record<string, VNodeTree> = { id: numberValue(row.ID) }
            const rankType = toNumber(row.RankType)
            const rewardType = toNumber(row.RewardType)
            put(out, "subSeasonId", toNumber(row.SubSeasonID))
            put(out, "rankType", rankType)
            put(out, "rankSubType", toNumber(row.RankSubType))
            const range = numberList(row.RankRange)
            if (range.length > 0) out.rankRange = range
            put(out, "rewardType", rewardType)
            put(out, "rewardMailId", toNumber(row.RewardMailID))
            put(out, "rankTypeName", rankType === undefined ? undefined : types.nameByValue[String(rankType)])
            if (rankType === types.valueByName.Role) put(out, "groupLetter", groupLetter(toNumber(row.RankSubType)))
            put(out, "rewardTypeName", rewardType === undefined ? undefined : rewardTypeNames[String(rewardType)])
            const mail = mailInfo(ctx, toNumber(row.RewardMailID))
            if (mail) {
                out.mail = mail.node
                put(out, "rewardId", mail.rewardId)
                const items = rewardItems(ctx, mail.rewardId)
                if (items.length > 0) out.items = items
            }
            return out
        })
}

function rankRoles(ctx: ModuleContext): VNodeTree[] {
    return objectRows(tableValue(ctx, "RiftRankRole"))
        .sort((a, b) => numberValue(a.ID) - numberValue(b.ID))
        .map(row => {
            const out: Record<string, VNodeTree> = { id: numberValue(row.ID) }
            const group = toNumber(row.RankRoleGroup)
            put(out, "subSeasonId", toNumber(row.SubSeasonID))
            put(out, "group", group)
            put(out, "groupLetter", groupLetter(group))
            const roleIds = numberList(row.RoleID)
            if (roleIds.length > 0) out.roleIds = roleIds
            return out
        })
}

function challenges(ctx: ModuleContext): VNodeTree[] {
    return entriesById(tableValue(ctx, "RiftChallenge")).map(([id, row]) => {
        const out: Record<string, VNodeTree> = { id }
        put(out, "type", toNumber(row.ChallengeType))
        put(out, "title", row.Title ? textNode(row.Title) : undefined)
        put(out, "detailTitle", row.DetailTitle ? textNode(row.DetailTitle) : undefined)
        put(out, "detailDesc", row.DetailDesc ? textNode(row.DetailDesc) : undefined)
        put(out, "icon", row.Icon ? iconName(row.Icon) : undefined)
        put(out, "param1", toNumber(row.Param1))
        const dropBonus = zipValues(row.DropBonusId, row.DropBonusRate).map(item => ({ id: item.id, rate: item.value }))
        if (dropBonus.length > 0) out.dropBonus = dropBonus
        return out
    })
}

function monsterScores(ctx: ModuleContext): VNodeTree[] {
    return objectRows(tableValue(ctx, "RiftMonsterScore"))
        .sort((a, b) => numberValue(a.ID) - numberValue(b.ID))
        .map(row => {
            const out: Record<string, VNodeTree> = { id: numberValue(row.ID) }
            out.enableKillScore = row.EnableKillScore === true
            put(out, "normal", toNumber(row.ScoreNormal))
            put(out, "elite", toNumber(row.ScoreElite))
            put(out, "strong", toNumber(row.ScoreStrong))
            put(out, "advanced", toNumber(row.ScoreAdvanced))
            put(out, "segmentScoreThreshold", toNumber(row.SegmentScoreThreshold))
            put(out, "totalScoreThreshold", toNumber(row.TotalScoreThreshold))
            return out
        })
}

function globals(ctx: ModuleContext): Record<string, VNodeTree> {
    const table = objectTable(ctx, "RiftGlobal")
    const result: Record<string, VNodeTree> = {}
    for (const [key, row] of Object.entries(table)) {
        if (!isRow(row)) continue
        const numeric = toNumber(row.ConstantValue)
        if (numeric !== undefined) result[key] = numeric
        else if (typeof row.ConstantValue === "string" || typeof row.ConstantValue === "boolean") result[key] = row.ConstantValue
    }
    return result
}

export function riftModule(ctx: ModuleContext): VNodeTree {
    const floorData = floors(ctx)
    return {
        seasons: seasons(ctx),
        ...(floorData.eliteMonsterIds ? { eliteMonsterIds: floorData.eliteMonsterIds } : {}),
        floors: floorData.floors,
        rankConfigs: rankConfigs(ctx),
        rankRewards: rankRewards(ctx),
        rankRoles: rankRoles(ctx),
        challenges: challenges(ctx),
        monsterScores: monsterScores(ctx),
        globals: globals(ctx),
    }
}
