import { describe, expect, test } from "bun:test"
import { Graph } from "../src/core/Graph.ts"
import { monsterModule } from "../src/modules/monster/monsterModule.ts"

async function buildMonsters(): Promise<Array<Record<string, any>>> {
    const graph = new Graph()
    graph.defineModule({ name: "Monster", deps: [], outputs: true, build: ctx => monsterModule(ctx) })
    const artifacts = await graph.build({}, undefined, ["Monster"])
    return artifacts.get("Monster") as Array<Record<string, any>>
}

describe("Monster 公会 Boss 单位", () => {
    test("GuildBossInfo.ID（运行时 Boss 单位）包含在导出白名单", async () => {
        const monsters = await buildMonsters()
        const byId = new Map(monsters.map(item => [item.id, item]))
        for (const id of [8502701, 8505701, 8509701, 8512701]) expect(byId.has(id)).toBe(true)
        expect(byId.get(8502701)?.source).toContain("guildBoss")
    })
})

describe("Monster DNASeason 裂隙单位", () => {
    test("RiftFloor 的 Boss 与普通/精英刷怪组单位包含在导出白名单", async () => {
        const monsters = await buildMonsters()
        const byId = new Map(monsters.map(item => [item.id, item]))
        // BossUnitId 直接引用单位；其余为 MonsterSpawn 刷怪组内单位。
        for (const id of [8513851, 8514851, 8522851, 6001017, 6013011]) expect(byId.has(id)).toBe(true)
        expect(byId.get(8513851)?.source).toContain("riftBoss")
        expect(byId.get(6001017)?.source).toEqual(["riftElite"])
        expect(byId.get(6001001)?.source).toContain("riftNormal")
    })

    test("每个怪物都带白名单来源，图鉴单位标记 gallery", async () => {
        const monsters = await buildMonsters()
        expect(monsters.every(item => Array.isArray(item.source) && item.source.length > 0)).toBe(true)
        const gallery = monsters.find(item => item.id === 115)
        expect(gallery?.source).toEqual(["gallery"])
    })
})

describe("Monster 季节变体属性", () => {
    test("SeasonBattleRoleId 仅导出与基础不同的字段", async () => {
        const monsters = await buildMonsters()
        const byId = new Map(monsters.map(item => [item.id, item]))
        // 7009001：基础 def 200/es 136/hp 163，季节行 700900101 为 def 300/es 1177/hp 719，atk/tn 相同。
        const zhiren = byId.get(7009001)
        expect(zhiren?.s).toEqual({ def: 300, es: 1177, hp: 719 })
        expect(zhiren?.s).not.toHaveProperty("atk")
        expect(zhiren?.s).not.toHaveProperty("tn")
    })

    test("季节属性与基础完全相同的怪物不输出 s", async () => {
        const monsters = await buildMonsters()
        for (const item of monsters) {
            if (item.s !== undefined) expect(Object.keys(item.s).length).toBeGreaterThan(0)
        }
    })

    test("无 SeasonBattleRoleId 的怪物不输出 s", async () => {
        const monsters = await buildMonsters()
        const gallery = monsters.find(item => item.id === 115)
        expect(gallery).not.toHaveProperty("s")
    })
})
