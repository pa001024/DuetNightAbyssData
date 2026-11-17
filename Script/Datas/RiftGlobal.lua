local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("RiftGlobal", {
  RiftInitUnlockLayer = {
    ConstantName = "RiftInitUnlockLayer",
    ConstantValue = 5
  },
  RiftMaxLayer = {
    ConstantName = "RiftMaxLayer",
    ConstantValue = 250
  },
  RiftRankDeathInitialPenalty = {
    ConstantName = "RiftRankDeathInitialPenalty",
    ConstantValue = 5
  },
  RiftRankDeathPenalty = {
    ConstantName = "RiftRankDeathPenalty",
    ConstantValue = 5
  },
  RiftRankRewardTime = {
    ConstantName = "RiftRankRewardTime",
    ConstantValue = 2
  },
  RiftReviveCountdown = {
    ConstantName = "RiftReviveCountdown",
    ConstantValue = 8
  }
})
