local ElementOwnerUtils = require("Utils.ElementOwnerUtils")
local M = {}
local DEBUG = false
local TAG = "[S1_C09]"
local NEED_ELEMENT = "Light"

local function Log(fmt, ...)
  if not DEBUG then
    return
  end
  print(_G.LogTag, TAG, string.format(fmt, ...))
end

local function LogOnce(self, Key, fmt, ...)
  if not DEBUG then
    return
  end
  self._Logged = self._Logged or {}
  if self._Logged[Key] then
    return
  end
  self._Logged[Key] = true
  Log(fmt, ...)
end

local function LogThrottle(self, Key, Interval, fmt, ...)
  if not DEBUG then
    return
  end
  local Now = os.time()
  self._Throttle = self._Throttle or {}
  if Interval > Now - (self._Throttle[Key] or 0) then
    return
  end
  self._Throttle[Key] = Now
  Log(fmt, ...)
end

local function LogElement(self)
  if not DEBUG then
    return
  end
  local Elem = ElementOwnerUtils.GetOwnerElement(self.PassiveOwner)
  if nil ~= Elem then
    LogOnce(self, "elem", "② 角色元素 = %s（需要 %s）→ %s", tostring(Elem), NEED_ELEMENT, tostring(Elem == NEED_ELEMENT))
  else
    LogThrottle(self, "elemnil", 2, "② 角色元素读取失败（Attribute 为空，需要 %s）", NEED_ELEMENT)
  end
end

local CHAOS_BUFF_IDS = {
  [111] = true,
  [112] = true,
  [113] = true,
  [114] = true,
  [115] = true,
  [116] = true
}
local ELEMENT_DOT_IDS = {
  [101] = true,
  [102] = true,
  [103] = true,
  [104] = true,
  [105] = true,
  [106] = true
}
local CHAOS_ORDER = {
  111,
  112,
  113,
  114,
  115,
  116
}

local function GetVar(self, Name, Default)
  local Val = self[Name]
  if nil == Val then
    return Default
  end
  return Val
end

local function Trigger(self, Character, Target, BuffId)
  local Owner = self.PassiveOwner
  if not Owner then
    LogThrottle(self, "noowner", 1, "⑤ 取不到 PassiveOwner，退出")
    return
  end
  local UpBuffId = math.floor(GetVar(self, "SkillUpBuffId", 0) or 0)
  if UpBuffId <= 0 then
    LogThrottle(self, "upid", 1, "⑤ SkillUpBuffId 未配置（= %d），退出", UpBuffId)
    return
  end
  local MaxTrigger = math.floor(GetVar(self, "MaxTrigger", 0) or 0)
  if MaxTrigger > 0 then
    local Count = self.TriggerCount or 0
    if MaxTrigger <= Count then
      LogThrottle(self, "max", 1, "⑥ 已达触发上限 MaxTrigger=%d（已触发 %d 次），退出", MaxTrigger, Count)
      return
    end
    self.TriggerCount = Count + 1
  end
  local Time = GetVar(self, "SkillUpTime", 10)
  UE4.UBattleFunctionLibrary.AddBuffToTarget(Owner, Owner, UpBuffId, Time, 0, self.OwnerSkill, 1, self.OwnerSkill)
  LogThrottle(self, "ok", 1, "★ 生效：紊乱(%d) 触发 → 自身挂技能增伤 BuffId=%d 持续=%.1f 秒（第 %d 次）", BuffId, UpBuffId, Time, self.TriggerCount or 1)
end

local function GetBuffNum(Target, BuffId)
  if not (Target and BuffId) or BuffId <= 0 then
    return 0
  end
  local Ok, Ret = pcall(function()
    return UE4.UBattleFunctionLibrary.GetBuffNumById(Target, BuffId)
  end)
  if Ok and type(Ret) == "number" and Ret > 0 then
    return math.floor(Ret)
  end
  local Ok2, Has = pcall(function()
    local Bm = Target.BuffManager
    return Bm and Bm:HasBuff(BuffId, false) or false
  end)
  if Ok2 and Has then
    return 1
  end
  return 0
end

function M:InitDamage(Character, Damage, Source, Target)
  if not DEBUG then
    return
  end
  if not Damage then
    return
  end
  LogOnce(self, "alive", "⓪ 被动已在跑（LuaPath 加载成功）")
  local Owner = self.PassiveOwner
  if not Owner then
    return
  end
  LogElement(self)
  if not ElementOwnerUtils.IsElementOwner(self, "Light") then
    return
  end
  local UpBuffId = math.floor(GetVar(self, "SkillUpBuffId", 0) or 0)
  local Num = GetBuffNum(Owner, UpBuffId)
  local AttrOk, AttrVal = pcall(function()
    return Owner:GetAttr("DamageRate_Skill_Normal")
  end)
  LogThrottle(self, "selfup", 1, "①b 增伤自检 本次是技能伤害=%s | Buff%d 层数=%d | DamageRate_Skill_Normal=%s", tostring(Damage:HaveDamageTag("Skill")), UpBuffId, Num, AttrOk and tostring(AttrVal) or "读取失败")
  local Marks = {}
  for i = 1, #CHAOS_ORDER do
    local Id = CHAOS_ORDER[i]
    local Cnt = GetBuffNum(Target, Id)
    if Cnt > 0 then
      Marks[#Marks + 1] = string.format("%d×%d", Id, Cnt)
    end
  end
  LogThrottle(self, "mark", 1, "②b 目标紊乱印记 = %s%s", #Marks > 0 and table.concat(Marks, " ") or "无", #Marks > 0 and "" or "（111~116 全空）")
end

function M:OnAddBuffToOther(Character, Target, BuffId, BuffNum)
  if not BuffId then
    LogThrottle(self, "nobuffid", 2, "① OnAddBuffToOther 进来的 BuffId 为空，退出")
    return
  end
  LogElement(self)
  if not ElementOwnerUtils.IsElementOwner(self, "Light") then
    return
  end
  if ELEMENT_DOT_IDS[BuffId] then
    LogThrottle(self, "dot", 2, "③a 收到元素 DOT BuffId=%s Num=%s（101~106，尚未叠满出紊乱），跳过", tostring(BuffId), tostring(BuffNum))
    return
  end
  if not CHAOS_BUFF_IDS[BuffId] then
    LogThrottle(self, "other", 2, "③ 收到非紊乱 buff BuffId=%s Num=%s（白名单：111~116），跳过", tostring(BuffId), tostring(BuffNum))
    return
  end
  LogThrottle(self, "hit", 1, "④ 命中紊乱印记 BuffId=%s Num=%s（施加者=%s 目标=%s）", tostring(BuffId), tostring(BuffNum), tostring(nil ~= Character), tostring(nil ~= Target))
  Trigger(self, Character, Target, BuffId)
end

return M
