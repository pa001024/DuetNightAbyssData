/**
 * TextMap — 翻译索引。
 *
 * ★ 从 Lua 读取（零 out 依赖）：
 * - TextMap_ContentXX.lua（各语言分片懒加载表，按需按键读取）→ 语言优先源
 * - TextMap_I18n.lua（Script/Datas，24MB，各语言字段）→ 分片缺 key 时的主索引/兜底
 *
 * 游戏内 GText → TextUtils.Localize 按 CommonConst.SystemLanguage 读取
 * DataMgr["TextMap_" .. 语言字段]（如 TextMap_TextMapContent / TextMap_ContentEN）；
 * 导出优先取同语言分片表，分片缺 key 时回退 I18n 主索引。
 *
 * Lua 源缺失时仅使用已有的内置文本回退，不读取旧的 out JSON。
 *
 * 语言字段映射（对齐老代码）：
 *   cn→TextMapContent, en→ContentEN, jp→ContentJP, kr→ContentKR,
 *   fr→ContentFR, es→ContentES, tc→ContentTC
 */

import { getLuaDataManager } from "../lua/LuaDataManager.ts"
import type { LuaValue } from "../lua/luaToJs.ts"

export type LangCode = "cn" | "en" | "jp" | "kr" | "tc" | "fr" | "es" | "de"

export const LANGS: LangCode[] = ["cn", "en", "jp", "kr", "tc", "fr"]

export const LANG_FIELD_MAP: Record<string, string> = {
    cn: "TextMapContent",
    en: "ContentEN",
    jp: "ContentJP",
    kr: "ContentKR",
    fr: "ContentFR",
    es: "ContentES",
    tc: "ContentTC",
    de: "ContentDE",
}

/** 旧 Python 导出保留的未实装/占位文本。 */
export const TEXT_FALLBACK: Record<string, string> = {
    UI_CHAR_NAME_5402: "莉莉蔻",
    UI_CHAR_NAME_4103: "SP黎瑟",
    UI_ChapterNumber_Ex02: "第二章",
}

/** 回退字段优先顺序（对齐老代码 translate） */
const FALLBACK_FIELDS = ["TextMapContent", "ContentEN", "ContentJP", "ContentKR", "ContentFR", "ContentES", "ContentTC"]

/** 语言 → 游戏内 DataMgr.TextMap 使用的分片表（CommonConst.SystemLanguages）。 */
const LANG_TABLE_MAP: Record<string, string> = {
    cn: "TextMap_TextMapContent",
    en: "TextMap_ContentEN",
    jp: "TextMap_ContentJP",
    kr: "TextMap_ContentKR",
    fr: "TextMap_ContentFR",
    tc: "TextMap_ContentTC",
}

/** 分片表读取结果的值形态：{ TextMapContent | ContentXX: string }。 */
function localizedValue(value: LuaValue | undefined, field: string): string | undefined {
    if (!value || typeof value !== "object" || Array.isArray(value)) return undefined
    const text = (value as Record<string, LuaValue>)[field]
    return typeof text === "string" ? text : undefined
}

export type TextMapEntry = Record<string, string>

export class TextMap {
    private data = new Map<string, TextMapEntry>()
    private loaded = false
    /** 从 Lua 还是 JSON 加载（调试信息） */
    source = ""

    constructor(_baseDir?: string) {
        void _baseDir
    }

    private load(): void {
        if (this.loaded) return
        const dm = getLuaDataManager()

        // 兜底索引：TextMap_I18n.lua（只在分片表缺 key 时读取）
        const i18n = dm.getTable("TextMap_I18n") as Record<string, TextMapEntry> | undefined
        if (i18n && Object.keys(i18n).length > 0) {
            for (const [k, v] of Object.entries(i18n)) this.data.set(k, v)
            this.source = "lua"
        }

        this.loaded = true
    }

    /** 原始条目（key → 各语言字段） */
    entry(key: string): TextMapEntry | undefined {
        this.load()
        return this.data.get(key)
    }

    /**
     * 取指定语言文本。
     * - 优先该语言分片表 TextMap_ContentXX（游戏内 DataMgr.TextMap 的来源）
     * - 分片无该 key 时回退 TextMap_I18n；整体无条目再回退 cn 分片 / T_FALLBACK / 原 key
     * - 目标字段为空时按 FALLBACK_FIELDS 顺序回退
     */
    get(key: string, lang: string = "cn", tFallback?: Record<string, string>, replaceSpaceMarker = true): string {
        this.load()
        const dm = getLuaDataManager()
        const finish = (text: string): string => (replaceSpaceMarker ? text.replace(/\{空格\}/g, " ") : text)

        const tableName = LANG_TABLE_MAP[lang] ?? LANG_TABLE_MAP.cn
        const field = LANG_FIELD_MAP[lang] ?? "TextMapContent"
        const shard = localizedValue(dm.getTableItem(tableName, key), field)
        if (shard !== undefined) return finish(shard)

        const entry = this.data.get(key)
        if (entry) {
            let content = entry[field] ?? ""
            if (!content) {
                for (const f of FALLBACK_FIELDS) {
                    if (entry[f]) {
                        content = entry[f]
                        break
                    }
                }
            }
            if (content) return finish(content)
        }
        return tFallback?.[key] || TEXT_FALLBACK[key] || key
    }

    /** 是否有该 key */
    has(key: string): boolean {
        this.load()
        if (this.data.has(key)) return true
        const dm = getLuaDataManager()
        for (const [lang, tableName] of Object.entries(LANG_TABLE_MAP)) {
            if (localizedValue(dm.getTableItem(tableName, key), LANG_FIELD_MAP[lang]) !== undefined) return true
        }
        return false
    }

    get size(): number {
        this.load()
        return this.data.size
    }
}

let _instance: TextMap | null = null
export function getTextMap(_baseDir?: string): TextMap {
    if (!_instance) _instance = new TextMap()
    return _instance
}
