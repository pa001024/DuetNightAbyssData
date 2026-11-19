local M = {}
local DEBUG = true
local TAG = "[S1_C13]"
local DEFAULT_BUFF_ID = 9013
local DEFAULT_TIME = 5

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

function M:EnterDodging(Character, IsDodgeBack)
  local Owner = self and self.PassiveOwner or Character
  if not Owner then
    LogOnce(self, "noowner", "① 取不到角色（PassiveOwner 与事件 Character 都为空），跳过")
    return
  end
  local BuffId = math.floor(GetVar(self, "BuffId", DEFAULT_BUFF_ID))
  if BuffId <= 0 then
    LogOnce(self, "nobuff", "② BuffId = %s（<= 0），跳过", tostring(BuffId))
    return
  end
  local Time = GetVar(self, "Time", DEFAULT_TIME)
  if Time <= 0 then
    LogOnce(self, "notime", "③ 持续时间 = %s（<= 0），跳过", tostring(Time))
    return
  end
  local Ret = UE4.UBattleFunctionLibrary.AddBuffToTarget(Owner, Owner, BuffId, Time, 0, self, 1, self.OwnerSkill)
  local Count = 0
  if Ret then
    local Ok, Num = pcall(function()
      return Ret:Num()
    end)
    if Ok and type(Num) == "number" then
      Count = Num
    end
  end
  Log("④ 闪避(%s) → 挂移速 BuffId=%d 持续=%.1f 秒（返回 %d 条）", IsDodgeBack and "后撤" or "前冲", BuffId, Time, Count)
end

return M
