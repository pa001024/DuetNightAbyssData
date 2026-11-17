local ElementOwnerUtils = require("Utils.ElementOwnerUtils")
local M = {}
local DEBUG = true
local TAG = "[S1_C06]"
local NEED_ELEMENT = "Fire"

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

local function GetVar(self, Name, Default)
  local Val = self[Name]
  if nil == Val then
    return Default
  end
  return Val
end

function M:InitDamage(Character, Damage, Source, Target)
  if not Damage then
    LogThrottle(self, "nodmg", 2, "① InitDamage 进来的 Damage 为空，退出")
    return
  end
  LogElement(self)
  if not ElementOwnerUtils.IsElementOwner(self, "Fire") then
    return
  end
  local bSkill = Damage:HaveDamageTag("Skill")
  LogThrottle(self, "tag", 1, "③ 技能伤害判定 HaveDamageTag(Skill) = %s", tostring(bSkill))
  if not bSkill then
    return
  end
  local BuffId = math.floor(GetVar(self, "WeakBuffId", 0) or 0)
  if BuffId <= 0 then
    LogThrottle(self, "buffid", 1, "④ WeakBuffId 未配置（= %d），退出", BuffId)
    return
  end
  local Prob = GetVar(self, "WeakProb", 0.5)
  if nil == Prob or Prob <= 0 then
    LogThrottle(self, "prob", 1, "⑤ WeakProb 配置异常（= %s，需 > 0），退出", tostring(Prob))
    return
  end
  local Roll = math.random()
  if Prob < Roll then
    LogThrottle(self, "roll", 1, "⑥ 概率未命中 roll=%.3f > WeakProb=%.2f（不挂火弱）", Roll, Prob)
    return
  end
  local WeakTime = GetVar(self, "WeakTime", 10)
  UE4.UBattleFunctionLibrary.AddBuffToTarget(Source, Target, BuffId, WeakTime, 0, self.OwnerSkill, 1, self.OwnerSkill)
  LogThrottle(self, "ok", 1, "★ 生效：目标挂火弱 BuffId=%d 持续=%.1f 秒（roll=%.3f ≤ %.2f）", BuffId, WeakTime, Roll, Prob)
end

return M
