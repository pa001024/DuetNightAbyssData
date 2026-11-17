local ElementOwnerUtils = require("Utils.ElementOwnerUtils")
local M = {}
local ATTR_NAME = "HyperTriggerRate"
local DEFAULT_OVERLOAD = 1.0
local DEFAULT_BONUS_COEF = 2.0
local DEBUG = false
local TAG = "[S1_C07]"
local NEED_ELEMENT = "Wind"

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
  if not ElementOwnerUtils.IsElementOwner(self, "Wind") then
    return
  end
  local bWeapon = Damage:HaveDamageTag("Weapon")
  LogThrottle(self, "tag", 1, "③ 武器伤害判定 HaveDamageTag(Weapon) = %s", tostring(bWeapon))
  if not bWeapon then
    return
  end
  local AttrName = ATTR_NAME
  local Raw = Character:GetAttr(AttrName)
  local IsNil = nil == Raw
  if IsNil then
    Raw = DEFAULT_OVERLOAD
  end
  local Base = GetVar(self, "BaseSubtract", 1.0)
  if type(Base) ~= "number" then
    Base = 1.0
  end
  local Coef = GetVar(self, "BonusCoefficient", DEFAULT_BONUS_COEF)
  if type(Coef) ~= "number" then
    Coef = DEFAULT_BONUS_COEF
  end
  local Over = Raw - Base
  local Bonus = Over * Coef
  LogThrottle(self, "attr", 1, "④ 充盈威力 %s = %s%s → 超出 %.1f%% × 系数 %.2f = 加成 %.1f%%", tostring(AttrName), tostring(Raw), IsNil and "（属性无来源，按引擎默认 1.0）" or "", Over * 100, Coef, Bonus * 100)
  if Over <= 0 then
    LogThrottle(self, "none", 1, "⑤ 充盈威力未超过基准 %.0f%%，本次不加成", Base * 100)
    return
  end
  local RateZone = GetVar(self, "RateZone", "Normal")
  Damage:AddGlobalDamageRate(1 + Bonus, RateZone, false)
  LogThrottle(self, "ok", 1, "★ 生效：风属性武器伤害 +%.1f%%（%s=%.3f，超出×系数 %.2f，倍率区 %s）", Bonus * 100, tostring(AttrName), Raw, Coef, tostring(RateZone))
end

return M
