import { describe, expect, setDefaultTimeout, test } from "bun:test"
import { getTextMap } from "../src/i18n/TextMap.ts"

setDefaultTimeout(30000)

describe("TextMap 分区懒加载表", () => {
    test("TextMap_TextMapContent 的字符串键可读取", () => {
        const tm = getTextMap()
        // 这些 key 只存在于 TextMap_TextMapContent.lua；此前分区查询按数字键处理导致整表取不到。
        expect(tm.has("UI_DNASEASONDUNGEON_TYPE_SURVIVAL")).toBe(true)
        expect(tm.get("UI_DNASEASONDUNGEON_TYPE_SURVIVAL", "cn")).toBe("探险/更多升华经验")
        expect(tm.get("UI_DNASEASONDUNGEON_TYPE_DEF_EXTERMINATE", "cn")).toBe("驱离/更多升华装备")
        expect(tm.get("AFDayEvent_ClaimItem", "cn")).toBe("点击领取「奇妙箱」")
    })

    test("各语言优先取游戏内 DataMgr.TextMap 的分片表", () => {
        const tm = getTextMap()
        // CN 分片与 TextMap_I18n 不同：游戏内 CN 显示新名称，其他语言分片仍是旧译名。
        expect(tm.get("UI_PlayerHead_Name_10034", "cn")).toBe("狂想工程师的肖像")
        expect(tm.get("UI_PlayerHead_Name_10034", "en")).toBe("Portrait: Katya")
        expect(tm.get("UI_PlayerHead_Name_10034", "fr")).toBe("Portrait : Katya")
    })

    test("分片缺 key 时回退 TextMap_I18n 主索引", () => {
        const tm = getTextMap()
        expect(tm.get("AnnouncementAutoTimeZone", "en")).toBe("(UTC%s)")
        expect(tm.get("Event_Title_102006", "cn")).toBe("步入梦乡")
        expect(tm.get("Event_Title_102006", "en")).toBe("Into Slumber")
    })
})
