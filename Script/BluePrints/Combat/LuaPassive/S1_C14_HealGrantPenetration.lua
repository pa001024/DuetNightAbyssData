local M = {}
local DEBUG = true
local TAG = "[S1_C14]"
local DEFAULT_BUFF_ID = 9014
local DEFAULT_TIME = 8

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

local function GetVar(self, Name, Default)
  local Value
  if self then
    Value = self[Name]
    if nil == Value then
      local Vars = self.Vars
      Value = Vars and Vars[Name]
    end
  end
  if nil == Value then
    return Default
  end
  local Num = tonumber(Value)
  if nil == Num then
    return Default
  end
  return Num
end

local function GetHealValue(Heal)
  if not Heal then
    return -1
  end
  local Ok, Ret = pcall(function()
    return Heal:GetFinalValue()
  end)
  if Ok and type(Ret) == "number" then
    return Ret
  end
  return -1
end

function M:Heal(Character, Heal, Source, Target)
  if not Heal then
    LogOnce(self, "noheal", "① 治疗结构为空，跳过")
    return
  end
  local Owner = self and self.PassiveOwner or Character
  if not Owner then
    LogOnce(self, "noowner", "② 取不到施疗者，跳过")
    return
  end
  if not Target or not UE4.UCharacterFunctionLibrary.IsEffectSourceValid(Target) then
    LogThrottle(self, "notarget", 2, "③ 治疗目标为空或已失效，跳过")
    return
  end
  local HealValue = GetHealValue(Heal)
  if 0 == HealValue then
    LogThrottle(self, "zeroheal", 2, "④ 本次治疗量为 0，跳过")
    return
  end
  local BuffId = math.floor(GetVar(self, "BuffId", DEFAULT_BUFF_ID))
  if BuffId <= 0 then
    LogOnce(self, "nobuff", "⑤ BuffId = %s（<= 0），跳过", tostring(BuffId))
    return
  end
  local Time = GetVar(self, "Time", DEFAULT_TIME)
  if Time <= 0 then
    LogOnce(self, "notime", "⑤ 持续时间 = %s（<= 0），跳过", tostring(Time))
    return
  end
  local Ret = UE4.UBattleFunctionLibrary.AddBuffToTarget(Owner, Target, BuffId, Time, 0, self, 1, self.OwnerSkill)
  local Count = 0
  if Ret then
    local Ok, Num = pcall(function()
      return Ret:Num()
    end)
    if Ok and type(Num) == "number" then
      Count = Num
    end
  end
  LogThrottle(self, "ok", 1, "★ 命中：治疗量=%s → 目标挂全属性穿透 BuffId=%d 持续=%.1f 秒（返回 %d 条）", HealValue < 0 and "未知" or string.format("%.0f", HealValue), BuffId, Time, Count)
end

return M
