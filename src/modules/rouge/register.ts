import type { ModulePlugin } from "../../core/plugin.ts"
import {
    rougeLikeBlessingGroupModule,
    rougeLikeBlessingModule,
    rougeLikeContractModule,
    rougeLikeTalentBranchModule,
    rougeLikeTalentModule,
    rougeLikeTreasureGroupModule,
    rougeLikeTreasureModule,
} from "./rougeSimpleModules.ts"

export const plugins: ModulePlugin[] = [
    { name: "RougeLikeTalentBranch", build: ctx => ({ RougeLikeTalentBranch: rougeLikeTalentBranchModule(ctx) }) },
    { name: "RougeLikeBlessingGroup", build: ctx => ({ RougeLikeBlessingGroup: rougeLikeBlessingGroupModule(ctx) }) },
    { name: "RougeLikeTreasureGroup", build: ctx => ({ RougeLikeTreasureGroup: rougeLikeTreasureGroupModule(ctx) }) },
    { name: "RougeLikeBlessing", deps: ["Mod"], build: ctx => ({ RougeLikeBlessing: rougeLikeBlessingModule(ctx) }) },
    { name: "RougeLikeContract", build: ctx => ({ RougeLikeContract: rougeLikeContractModule(ctx) }) },
    { name: "RougeLikeTalent", deps: ["Mod"], build: ctx => ({ RougeLikeTalent: rougeLikeTalentModule(ctx) }) },
    { name: "RougeLikeTreasure", deps: ["Mod"], build: ctx => ({ RougeLikeTreasure: rougeLikeTreasureModule(ctx) }) },
]
