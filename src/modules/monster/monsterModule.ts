/** Monster module - 图鉴怪物及战斗属性。 */

import type { ModuleContext } from "../../core/Graph.ts"
import { T, type VNodeTree } from "../../i18n/vnode.ts"

function table(ctx: ModuleContext, name: string): Record<string, any> {
    const value = ctx.dm.getTable(name)
    return value && typeof value === "object" ? (value as Record<string, any>) : {}
}

function row(ctx: ModuleContext, name: string, id: unknown): Record<string, any> | undefined {
    const rows = table(ctx, name)
    if (Array.isArray(rows)) {
        const index = Number(id) - 1
        return Number.isInteger(index) && index >= 0 ? (rows[index] as Record<string, any> | undefined) : undefined
    }
    return rows[String(id)] ?? rows[id as number]
}

function list(value: unknown): unknown[] {
    if (Array.isArray(value)) return value
    if (!value || typeof value !== "object") return value === undefined || value === null || value === "" ? [] : [value]
    return Object.entries(value as Record<string, unknown>)
        .filter(([key]) => /^\d+$/.test(key))
        .sort(([a], [b]) => Number(a) - Number(b))
        .map(([, item]) => item)
}

type MonsterSource = string
type MonsterSources = Map<number, Set<MonsterSource>>

/** 加入白名单并记录来源规则；同一单位可被多条规则命中。 */
function addUnit(valid: Set<number>, sources: MonsterSources, value: unknown, source: MonsterSource): void {
    const n = Number(value)
    if (!Number.isFinite(n) || !n) return
    valid.add(n)
    const hit = sources.get(n)
    if (hit) hit.add(source)
    else sources.set(n, new Set([source]))
}

function addNumbers(valid: Set<number>, sources: MonsterSources, value: unknown, source: MonsterSource): void {
    for (const item of list(value)) addUnit(valid, sources, item, source)
}

/** MonsterSpawn 刷怪组 → 单位；组内通过 MonsterSpawnInfos 或 RelationSpawn 引用。 */
function addSpawnUnits(
    valid: Set<number>,
    sources: MonsterSources,
    monsterSpawns: Record<string, any>,
    relations: Record<string, any>,
    value: unknown,
    source: MonsterSource
): void {
    for (const spawnId of list(value)) {
        const spawn = monsterSpawns[String(spawnId)] ?? monsterSpawns[spawnId as number]
        if (!spawn) continue
        for (const info of list(spawn.MonsterSpawnInfos))
            if (info && typeof info === "object") addUnit(valid, sources, (info as any).UnitId, source)
        const relation = relations[String(spawn.RelationId)] ?? relations[spawn.RelationId as number]
        if (relation) addUnit(valid, sources, (relation as any).UnitId, source)
    }
}

function addSpawnSources(ctx: ModuleContext, valid: Set<number>, sources: MonsterSources, dungeon: Record<string, any>): void {
    const monsterSpawns = table(ctx, "MonsterSpawn")
    const relations = table(ctx, "RelationSpawn")
    const sourceNames = [
        "DefencePro",
        "Defence",
        "DefenceMove",
        "Survival",
        "SurvivalMini",
        "SurvivalMiniPro",
        "SurvivalPro",
        "IronSurvival",
        "Excavation",
        "ExtermPro",
        "Exterminate",
        "SabotagePro",
    ]
    const byDungeon = new Map<number, Record<string, any>>()
    for (const name of sourceNames) {
        for (const item of Object.values(table(ctx, name))) {
            if (item && typeof item === "object" && Number((item as any).DungeonId))
                byDungeon.set(Number((item as any).DungeonId), item as Record<string, any>)
        }
    }
    for (const [dungeonIdText, dungeonInfo] of Object.entries(dungeon)) {
        const dungeonId = Number(dungeonIdText)
        if (!Number.isFinite(dungeonId) || dungeonId <= 20000 || !dungeonInfo || typeof dungeonInfo !== "object") continue
        const source = byDungeon.get(dungeonId)
        if (!source) continue
        const waves: unknown[] = []
        const append = (value: unknown, split = false) => {
            const values = list(value)
            if (values.length === 0) return
            if (Array.isArray(value) && values.every(item => Array.isArray(item))) waves.push(...values)
            else if (split) for (const item of values) waves.push([item])
            else waves.push(values)
        }
        append(source.WaveSpawnRule, true)
        for (const key of [
            "MonsterFirstSpawnId",
            "MonsterSpawnId",
            "MonsterSpawnIds",
            "StrongLoopSpawnId",
            "OnInitSpawnRule",
            "NormalSpawnRule",
            "EliteSpawnRule",
            "SpMonsterSpawnId",
        ])
            append(source[key])
        for (const item of list(source.SpMonster)) if (item && typeof item === "object") append((item as any).SpMonsterSpawnId)
        for (const item of list(source.Excavation)) if (item && typeof item === "object") append((item as any).MonsterSpawnId)
        for (const wave of waves) {
            for (const spawnId of list(wave)) {
                const spawn = monsterSpawns[String(spawnId)] ?? monsterSpawns[spawnId as number]
                if (!spawn) continue
                for (const info of list(spawn.MonsterSpawnInfos))
                    if (info && typeof info === "object") addNumbers(valid, sources, (info as any).UnitId, "dungeonSpawn")
                const relation = relations[String(spawn.RelationId)] ?? relations[spawn.RelationId as number]
                if (relation) addNumbers(valid, sources, relation.UnitId, "dungeonSpawn")
            }
        }
    }
}

function validMonsterIds(ctx: ModuleContext): { valid: Set<number>; sources: MonsterSources } {
    const valid = new Set<number>()
    const sources: MonsterSources = new Map()
    const gallery = table(ctx, "GalleryRule")
    for (const id of Object.keys(gallery)) addUnit(valid, sources, id, "gallery")
    const dungeon = table(ctx, "Dungeon")
    for (const [idText, info] of Object.entries(dungeon)) {
        const id = Number(idText)
        if (!Number.isFinite(id) || id <= 20000 || !info || typeof info !== "object") continue
        addNumbers(valid, sources, (info as any).DungeonMonsters, "dungeon")
        const overrides = (info as any).BPOverrideVars
        if (overrides && typeof overrides === "object")
            for (const key of ["BossID", "Elite1", "Elite2"]) addNumbers(valid, sources, overrides[key], "dungeonOverride")
        addNumbers(valid, sources, (info as any).DungeonInitGuideUnitId, "dungeonGuide")
    }
    const weaponVerify = table(ctx, "WeaponVerify")
    for (const info of Object.values(weaponVerify))
        if (info && typeof info === "object") addNumbers(valid, sources, (info as any).DungeonMonsters, "weaponVerify")

    const solo = table(ctx, "SoloTreasure")
    const randomCreators = table(ctx, "RandomCreator")
    for (const info of Object.values(solo)) {
        if (!info || typeof info !== "object") continue
        for (const randomId of list((info as any).RainyRandomId)) {
            const creator = randomCreators[String(randomId)] ?? randomCreators[randomId as number]
            if (!creator || typeof creator !== "object") continue
            for (const randomInfo of list((creator as any).RandomInfos))
                if (randomInfo && typeof randomInfo === "object") addUnit(valid, sources, (randomInfo as any).UnitId, "soloTreasure")
        }
    }
    const soloGameplay = table(ctx, "SoloTreasureGamePlay")
    const monsterSpawns = table(ctx, "MonsterSpawn")
    const relations = table(ctx, "RelationSpawn")
    for (const info of Object.values(soloGameplay)) {
        if (!info || typeof info !== "object") continue
        for (let i = 1; i <= 4; i++) addNumbers(valid, sources, (info as any)[`Monster${i}`], "soloGameplay")
        addSpawnUnits(valid, sources, monsterSpawns, relations, (info as any).MonsterSpawn, "soloGameplay")
    }
    for (const info of Object.values(table(ctx, "AbyssDungeon")))
        if (info && typeof info === "object") addNumbers(valid, sources, (info as any).DungeonMonsters, "abyssDungeon")
    for (const info of list(table(ctx, "AsyncCombat")))
        if (info && typeof info === "object") addNumbers(valid, sources, (info as any).BossUnitID, "asyncCombat")
    for (const info of list(table(ctx, "HardBossMain")))
        if (info && typeof info === "object") addNumbers(valid, sources, (info as any).MonsterId, "hardBoss")
    // 公会 Boss 运行时单位：实战 Creator.UnitId 即设为 GuildBossInfo.ID（见 BP_GuildBossComponent.OnCreateGuildBoss），
    // Dungeon 2900x 的 m 指向它；静态 Dungeon 表无此来源，需直读。
    for (const info of list(table(ctx, "GuildBossInfo")))
        if (info && typeof info === "object") addNumbers(valid, sources, (info as any).ID, "guildBoss")
    // DNASeasonRift 每层直接配置 Boss 单位和普通/精英 MonsterSpawn 刷怪组；
    // 这些单位不一定出现在 Dungeon.DungeonMonsters，需单独纳入。
    for (const info of Object.values(table(ctx, "RiftFloor"))) {
        if (!info || typeof info !== "object") continue
        addNumbers(valid, sources, (info as any).BossUnitId, "riftBoss")
        addSpawnUnits(valid, sources, monsterSpawns, relations, (info as any).NormalMonsterSpawn, "riftNormal")
        addSpawnUnits(valid, sources, monsterSpawns, relations, (info as any).EliteMonsterSpawn, "riftElite")
    }
    addSpawnSources(ctx, valid, sources, dungeon)
    return { valid, sources }
}

function iconFor(ctx: ModuleContext, monster: Record<string, any>, modelToIcon: Map<number, string>): string {
    const modelId = Number(monster.ModelId)
    if (modelId && modelToIcon.has(modelId)) return modelToIcon.get(modelId)!
    const gallery = row(ctx, "GalleryRule", monster.GalleryRuleId ?? monster.UnitId)
    const path = gallery?.MonsterIcon
    if (typeof path !== "string") return ""
    const match = path.match(/T_Head_([^./']+)/)
    return match?.[1] ?? ""
}

export function monsterModule(ctx: ModuleContext): VNodeTree {
    const { valid, sources } = validMonsterIds(ctx)
    const tabs = table(ctx, "ArchiveTab")
    const tabFinal: Record<string, number> = { "Mon.Gr": 1, "Mon.Jt": 2, "Mon.Sq": 3, "Mon.Jh": 4, "Mon.Hx": 5 }
    const tabNames = new Set(
        Object.values(tabs)
            .filter(v => v && typeof v === "object")
            .map(v => String((v as any).TabPara))
    )
    const unitToModel = new Map<number, number>()
    for (const item of Object.values(table(ctx, "Monster"))) {
        if (item && typeof item === "object" && Number((item as any).UnitId) && Number((item as any).ModelId))
            unitToModel.set(Number((item as any).UnitId), Number((item as any).ModelId))
    }
    const modelToIcon = new Map<number, string>()
    for (const info of Object.values(table(ctx, "GalleryRule"))) {
        if (!info || typeof info !== "object") continue
        const preferred = Number((info as any).PreferredMonsterId)
        const model = unitToModel.get(preferred)
        const path = (info as any).MonsterIcon
        const match = typeof path === "string" ? path.match(/T_Head_([^./']+)/) : null
        if (model && match) modelToIcon.set(model, match[1])
    }
    const result: VNodeTree[] = []
    for (const item of Object.values(table(ctx, "Monster"))) {
        if (!item || typeof item !== "object") continue
        const monster = item as Record<string, any>
        const id = Number(monster.UnitId ?? 0)
        if (!id || !valid.has(id)) continue
        const battle = row(ctx, "BattleMonster", monster.BattleRoleId) ?? {}
        const tags = list(monster.GamePlayTags)
        const fact = tags.find(tag => tabNames.has(String(tag)))
        const output: Record<string, VNodeTree> = {
            id,
            n: T(monster.UnitName ?? ""),
            t: monster.BloodUIParmas?.UIStyleNodeName,
            f: tabFinal[String(fact)] ?? undefined,
            atk: battle.ATK ?? 0,
            def: battle.DEF ?? 0,
            es: battle.MaxES ?? 0,
            hp: battle.MaxHp ?? 0,
            tn: battle.TN ?? 0,
        }
        // 季节变体战斗属性：SeasonBattleRoleId 指向 BattleMonster 中的季节行，
        // 仅导出与基础 BattleRoleId 不同的字段；全部相同则省略 s。
        const seasonRoleId = Number(monster.SeasonBattleRoleId)
        if (seasonRoleId) {
            const seasonBattle = row(ctx, "BattleMonster", seasonRoleId)
            if (seasonBattle) {
                const diff: Record<string, number> = {}
                for (const [statKey, battleKey] of [
                    ["atk", "ATK"],
                    ["def", "DEF"],
                    ["es", "MaxES"],
                    ["hp", "MaxHp"],
                    ["tn", "TN"],
                ] as const) {
                    const value = seasonBattle[battleKey]
                    if (typeof value === "number" && value !== battle[battleKey]) diff[statKey] = value
                }
                if (Object.keys(diff).length > 0) output.s = diff
            }
        }
        const icon = iconFor(ctx, monster, modelToIcon)
        if (icon) output.icon = icon
        if (!output.t) delete output.t
        if (!output.f) delete output.f
        if (output.es === 0) delete output.es
        if (tags.length > 0) output.tags = tags as VNodeTree
        output.source = [...(sources.get(id) ?? [])]
        result.push(output)
    }
    return result
}
