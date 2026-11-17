local ElementOwnerUtils = require("Utils.ElementOwnerUtils")
local M = {}
local DEBUG = true
local TAG = "[S1_C08]"
local NEED_ELEMENT = "Thunder"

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
  if not Character or not Damage then
    LogThrottle(self, "noarg", 2, "① InitDamage 参数缺失 Character=%s Damage=%s，退出", tostring(nil ~= Character), tostring(nil ~= Damage))
    return
  end
  LogElement(self)
  if not ElementOwnerUtils.IsElementOwner(self, "Thunder") then
    return
  end
  local bSkill = Damage:HaveDamageTag("Skill")
  LogThrottle(self, "tag", 1, "③ 技能伤害判定 HaveDamageTag(Skill) = %s", tostring(bSkill))
  if not bSkill then
    return
  end
  if self.bRepeating then
    return
  end
  local Prob = GetVar(self, "RepeatProb", 0.5)
  if nil == Prob or Prob <= 0 then
    LogThrottle(self, "prob", 1, "④ RepeatProb 配置异常（= %s，需 > 0），退出", tostring(Prob))
    return
  end
  local Roll = math.random()
  if Prob < Roll then
    LogThrottle(self, "roll", 1, "⑤ 概率未命中 roll=%.3f > RepeatProb=%.2f（不重复）", Roll, Prob)
    return
  end
  local RepeatTime = GetVar(self, "RepeatTime", 0)
  if RepeatTime and RepeatTime > 0 then
    local Now = os.time()
    if RepeatTime > Now - (self.LastRepeatTime or 0) then
      LogThrottle(self, "time", 1, "⑥ 被时间节流挡住（RepeatTime=%.1f 秒，距上次 %d 秒）", RepeatTime, Now - (self.LastRepeatTime or 0))
      return
    end
    self.LastRepeatTime = Now
  end
  local Owner = self.PassiveOwner
  if not Owner or not IsAuthority(Owner) then
    LogThrottle(self, "auth", 1, "⑦ 非权威端（IsAuthority=%s），退出", tostring(nil ~= Owner and IsAuthority(Owner)))
    return
  end
  local Battle = UE4.UBattleFunctionLibrary.Battle(Owner)
  if not Battle then
    LogThrottle(self, "battle", 1, "⑧ 取不到 Battle 对象，退出")
    return
  end
  local MaxRepeat = math.floor(GetVar(self, "MaxRepeat", 1) or 1)
  self.bRepeating = true
  local Applied = 0
  for _ = 1, MaxRepeat do
    local NewDamage = Battle:GenDamageByDamage(Damage)
    if not NewDamage then
      LogThrottle(self, "gen", 1, "⑨ GenDamageByDamage 返回空，中断重复")
      break
    end
    Battle:ApplyDamage(NewDamage)
    Applied = Applied + 1
  end
  self.bRepeating = false
  LogThrottle(self, "ok", 1, "★ 生效：雷属性技能伤害重复 x%d（roll=%.3f ≤ %.2f）", Applied, Roll, Prob)
end

return M
