local ElementOwnerUtils = require("Utils.ElementOwnerUtils")
local M = {}
local DEFAULT_BUFF_ID = 9007
local DEFAULT_BUFF_TIME = -1
local DEBUG = true
local TAG = "[S1_C05]"
local NEED_ELEMENT = "Water"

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
    LogOnce(self, "elem", "③ 角色元素 = %s（需要 %s）→ %s", tostring(Elem), NEED_ELEMENT, tostring(Elem == NEED_ELEMENT))
  else
    LogThrottle(self, "elemnil", 2, "③ 角色元素读取失败（Attribute 为空，需要 %s）", NEED_ELEMENT)
  end
end

local function GetVar(self, Name, Default)
  local Val = self[Name]
  if nil == Val then
    return Default
  end
  return Val
end

local function GetArrayNum(Arr)
  if not Arr then
    return 0
  end
  local Ok, N = pcall(function()
    return Arr:Num()
  end)
  if Ok and type(N) == "number" then
    return N
  end
  Ok, N = pcall(function()
    return Arr:Length()
  end)
  if Ok and type(N) == "number" then
    return N
  end
  return 0
end

function M:OnCreateSummon(Character, Summon)
  if not Summon then
    LogThrottle(self, "nosummon", 2, "① OnCreateSummon 的 Summon 为空，退出")
    return
  end
  if not UE4.UCharacterFunctionLibrary.IsEffectSourceValid(Summon) then
    LogThrottle(self, "invalid", 2, "② 召唤物无效（IsEffectSourceValid = false），退出")
    return
  end
  LogElement(self)
  if not ElementOwnerUtils.IsElementOwner(self, "Water") then
    return
  end
  local BuffId = math.floor(GetVar(self, "IgnoreDefBuffId", DEFAULT_BUFF_ID) or DEFAULT_BUFF_ID)
  if BuffId <= 0 then
    LogThrottle(self, "badid", 2, "④ 配置异常 IgnoreDefBuffId = %s（需 > 0），退出", tostring(BuffId))
    return
  end
  local Time = GetVar(self, "BuffTime", DEFAULT_BUFF_TIME)
  if type(Time) ~= "number" then
    Time = DEFAULT_BUFF_TIME
  end
  local Owner = self.PassiveOwner
  local Ok, Buffs = pcall(function()
    return UE4.UBattleFunctionLibrary.AddBuffToTarget(Owner, Summon, BuffId, Time, 0, self, 1, self.OwnerSkill)
  end)
  local TimeText = Time < 0 and "永久" or string.format("%.1f 秒", Time)
  if Ok then
    LogThrottle(self, "ok", 1, "★ 已给召唤物挂无视防御 BuffId=%d（持续=%s，返回 %d 条）", BuffId, TimeText, GetArrayNum(Buffs))
  else
    LogThrottle(self, "fail", 1, "⑤ AddBuffToTarget 调用失败 BuffId=%d：%s", BuffId, tostring(Buffs))
  end
end

return M
