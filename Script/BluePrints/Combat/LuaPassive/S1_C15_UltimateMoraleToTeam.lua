local M = {}
local DEBUG = true
local TAG = "[S1_C15]"
local DEFAULT_BUFF_ID = 9015
local DEFAULT_TIME = 10
local DEFAULT_INCLUDE_SELF = 0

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

function M:AfterSkill(Character, Skill)
  if not Skill then
    LogOnce(self, "noskill", "① 技能对象为空，跳过")
    return
  end
  local SkillType = Skill:GetSkillType()
  if SkillType ~= UE.ESkillType.Skill2 then
    LogThrottle(self, "notult", 3, "② 非终结技（SkillType=%s），跳过", tostring(SkillType))
    return
  end
  local Owner = self and self.PassiveOwner or Character
  if not Owner then
    LogOnce(self, "noowner", "③ 取不到施放者，跳过")
    return
  end
  local Char = UE4.UCharacterFunctionLibrary.CastToCharacterBase(Owner)
  if not Char then
    LogOnce(self, "nocast", "③ 施放者不是 CharacterBase（无法取队伍列表），跳过")
    return
  end
  local BuffId = math.floor(GetVar(self, "BuffId", DEFAULT_BUFF_ID))
  if BuffId <= 0 then
    LogOnce(self, "nobuff", "④ BuffId = %s（<= 0），跳过", tostring(BuffId))
    return
  end
  local Time = GetVar(self, "Time", DEFAULT_TIME)
  if 0 == Time then
    LogOnce(self, "notime", "④ 持续时间 = 0（无意义），跳过")
    return
  end
  local bIncludeSelf = GetVar(self, "IncludeSelf", DEFAULT_INCLUDE_SELF) > 0
  local Teammates = Char:GetAllTeammates()
  if not Teammates then
    LogOnce(self, "noteam", "⑤ 取不到队友列表，跳过")
    return
  end
  local Total = Teammates:Num()
  LogOnce(self, "team", "⑤ 队伍共 %d 人（含自己与魅影），IncludeSelf=%s", Total, tostring(bIncludeSelf))
  local Hit, Skip = 0, 0
  for i = 1, Total do
    local Mate = Teammates:Get(i)
    if not Mate then
      Skip = Skip + 1
    elseif not bIncludeSelf and Mate == Char then
      Skip = Skip + 1
    else
      local Ret = UE4.UBattleFunctionLibrary.AddBuffToTarget(Owner, Mate, BuffId, Time, 0, self, 1, self.OwnerSkill)
      local Count = 0
      if Ret then
        local Ok, Num = pcall(function()
          return Ret:Num()
        end)
        if Ok and type(Num) == "number" then
          Count = Num
        end
      end
      if Count > 0 then
        Hit = Hit + 1
      else
        Skip = Skip + 1
      end
      Log("    ├ 队友[%d] 挂昂扬 BuffId=%d → 返回 %d 条", i, BuffId, Count)
    end
  end
  LogThrottle(self, "ok", 1, "★ 终结技后：%d 人获得昂扬（BuffId=%d %s），%d 人跳过", Hit, BuffId, Time < 0 and "永久" or string.format("持续=%.1f 秒", Time), Skip)
end

return M
