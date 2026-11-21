/** DNASeason 系列模块注册：赛季总览、装备/词缀、进度/天赋、赛季深渊。 */

import type { ModulePlugin } from "../../core/plugin.ts"
import { equipModule } from "./equipModule.ts"
import { progressModule } from "./progressModule.ts"
import { riftModule } from "./riftModule.ts"
import { seasonModule } from "./seasonModule.ts"

export const plugins: ModulePlugin[] = [
    { name: "DNASeason", build: ctx => ({ DNASeason: seasonModule(ctx) }) },
    { name: "DNASeasonEquip", deps: ["Skill"], build: async ctx => ({ DNASeasonEquip: await equipModule(ctx) }) },
    { name: "DNASeasonProgress", build: ctx => ({ DNASeasonProgress: progressModule(ctx) }) },
    { name: "DNASeasonRift", build: ctx => ({ DNASeasonRift: riftModule(ctx) }) },
]
