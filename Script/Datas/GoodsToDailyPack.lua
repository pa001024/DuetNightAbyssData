local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("GoodsToDailyPack", {
  ["com.hero.dna.Pay_DailyCharaShards_faluxi"] = 9010,
  ["com.hero.dna.Pay_DailyCharaShards_fuluola"] = 9007,
  ["com.hero.dna.Pay_DailyCharaShards_fushu"] = 9001,
  ["com.hero.dna.Pay_DailyCharaShards_kajia"] = 9012,
  ["com.hero.dna.Pay_DailyCharaShards_kamila"] = 9006,
  ["com.hero.dna.Pay_DailyCharaShards_kezhou"] = 9002,
  ["com.hero.dna.Pay_DailyCharaShards_lise_sp"] = 9011,
  ["com.hero.dna.Pay_DailyCharaShards_suyi"] = 9005,
  ["com.hero.dna.Pay_DailyCharaShards_xiertan"] = 9008,
  ["com.hero.dna.Pay_DailyCharaShards_yiwei"] = 9009,
  ["com.hero.dna.Pay_DailyCharaShards_yuming"] = 9004,
  ["com.hero.dna.Pay_DailyCharaShards_zhiliu"] = 9003
})
