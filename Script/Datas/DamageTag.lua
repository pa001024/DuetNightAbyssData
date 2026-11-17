local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("DamageTag", {
  Attack = {DamageTag = "Attack"},
  BaihengSkill01HpConsume = {
    DamageTag = "BaihengSkill01HpConsume"
  },
  Blood = {DamageTag = "Blood"},
  BonusDamage = {
    DamageTag = "BonusDamage"
  },
  Burst = {DamageTag = "Burst"},
  Catch = {DamageTag = "Catch"},
  Cyclone = {DamageTag = "Cyclone"},
  Dodge = {DamageTag = "Dodge"},
  DongGuoWysSkill01 = {
    DamageTag = "DongGuoWysSkill01"
  },
  Dot = {DamageTag = "Dot"},
  Explode = {DamageTag = "Explode"},
  Fade = {DamageTag = "Fade"},
  FallAttack = {DamageTag = "FallAttack"},
  Falu_Skill02 = {
    DamageTag = "Falu_Skill02"
  },
  Falu_Skill1 = {
    DamageTag = "Falu_Skill1"
  },
  FeinaColorBlue = {
    DamageTag = "FeinaColorBlue"
  },
  FeinaColorGreen = {
    DamageTag = "FeinaColorGreen"
  },
  FeinaColorRed = {
    DamageTag = "FeinaColorRed"
  },
  HaierUltra = {DamageTag = "HaierUltra"},
  HeavyAttack = {
    DamageTag = "HeavyAttack"
  },
  Hot = {DamageTag = "Hot"},
  HyperTrigger = {
    DamageTag = "HyperTrigger"
  },
  IceOrb = {DamageTag = "IceOrb"},
  KajiaPaotai = {
    DamageTag = "KajiaPaotai"
  },
  KamiCrack = {DamageTag = "KamiCrack"},
  KamiPassive = {
    DamageTag = "KamiPassive"
  },
  KezhouShadowSword = {
    DamageTag = "KezhouShadowSword"
  },
  LandMine = {DamageTag = "LandMine"},
  LandiGrade6 = {
    DamageTag = "LandiGrade6"
  },
  MagicMissile = {
    DamageTag = "MagicMissile"
  },
  MajoDodge = {DamageTag = "MajoDodge"},
  Melee = {DamageTag = "Melee"},
  MeleeWord = {DamageTag = "MeleeWord"},
  Mod = {DamageTag = "Mod"},
  NifuDark = {DamageTag = "NifuDark"},
  NifuLight = {DamageTag = "NifuLight"},
  NifuSpLight = {
    DamageTag = "NifuSpLight"
  },
  NoCombo = {DamageTag = "NoCombo"},
  PhantomAvoid = {
    DamageTag = "PhantomAvoid"
  },
  Poison = {DamageTag = "Poison"},
  Prop42001Ray = {
    DamageTag = "Prop42001Ray"
  },
  Prop42002Ray = {
    DamageTag = "Prop42002Ray"
  },
  QiuxianSpSkill1 = {
    DamageTag = "QiuxianSpSkill1"
  },
  RaidLink = {DamageTag = "RaidLink"},
  Ranged = {DamageTag = "Ranged"},
  Ranged20502 = {
    DamageTag = "Ranged20502"
  },
  Ray = {DamageTag = "Ray"},
  Reflect = {DamageTag = "Reflect"},
  RouB101 = {DamageTag = "RouB101"},
  RouB102 = {DamageTag = "RouB102"},
  RouB103 = {DamageTag = "RouB103"},
  RouB104 = {DamageTag = "RouB104"},
  RouB105 = {DamageTag = "RouB105"},
  RouB105Group4 = {
    DamageTag = "RouB105Group4"
  },
  RouB106 = {DamageTag = "RouB106"},
  RouB107106 = {DamageTag = "RouB107106"},
  RouT103 = {DamageTag = "RouT103"},
  SPliseGun01 = {
    DamageTag = "SPliseGun01"
  },
  SPliseGun02 = {
    DamageTag = "SPliseGun02"
  },
  SPlisePower = {
    DamageTag = "SPlisePower"
  },
  Saiqi = {DamageTag = "Saiqi"},
  SaiqiSkill01 = {
    DamageTag = "SaiqiSkill01"
  },
  Shotgun20406 = {
    DamageTag = "Shotgun20406"
  },
  Shred = {DamageTag = "Shred"},
  ShuimuSummonAttack = {
    DamageTag = "ShuimuSummonAttack"
  },
  Skill = {DamageTag = "Skill"},
  Skill1 = {DamageTag = "Skill1"},
  Skill2 = {DamageTag = "Skill2"},
  SlideAttack = {
    DamageTag = "SlideAttack"
  },
  SpiritualFire = {
    DamageTag = "SpiritualFire"
  },
  Summon = {DamageTag = "Summon"},
  Support = {DamageTag = "Support"},
  SuyiGrade6 = {DamageTag = "SuyiGrade6"},
  SuyiSkill02Creature = {
    DamageTag = "SuyiSkill02Creature"
  },
  SuyiWeapon = {DamageTag = "SuyiWeapon"},
  ThunderLaser = {
    DamageTag = "ThunderLaser"
  },
  TuosiCombo = {DamageTag = "TuosiCombo"},
  TuosiFinish = {
    DamageTag = "TuosiFinish"
  },
  Ultra = {DamageTag = "Ultra"},
  UnlockChest = {
    DamageTag = "UnlockChest"
  },
  WVEventNotTrigger = {
    DamageTag = "WVEventNotTrigger"
  },
  Weapon = {DamageTag = "Weapon"},
  WeaponVerify15 = {
    DamageTag = "WeaponVerify15"
  },
  WeeklyPaoTai = {
    DamageTag = "WeeklyPaoTai"
  },
  WeitaWater = {DamageTag = "WeitaWater"},
  XibiSkill01 = {
    DamageTag = "XibiSkill01"
  },
  XibiSkill01SP = {
    DamageTag = "XibiSkill01SP"
  },
  XierGrade6Laser = {
    DamageTag = "XierGrade6Laser"
  },
  XierSkill1Laser = {
    DamageTag = "XierSkill1Laser"
  },
  XierSkill2 = {DamageTag = "XierSkill2"},
  YeerGrade1 = {DamageTag = "YeerGrade1"},
  YeerSkill2Bomb = {
    DamageTag = "YeerSkill2Bomb"
  },
  YumingExtra = {
    DamageTag = "YumingExtra"
  },
  Zhangyu = {DamageTag = "Zhangyu"},
  Zhouben_5000003 = {
    DamageTag = "Zhouben_5000003"
  },
  ZhujueDark = {DamageTag = "ZhujueDark"},
  ZhujueDarkPassive = {
    DamageTag = "ZhujueDarkPassive"
  }
})
