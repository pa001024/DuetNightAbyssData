local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("TempleEventLevel", {
  [80401] = {TempleId = 80401, TempleTypeId = 1080012},
  [80402] = {
    PreDungeon = 80401,
    TempleId = 80402,
    TempleTypeId = 1080012,
    UnlockDate = LocalTimeProxy(1767646800)
  },
  [80403] = {
    PreDungeon = 80402,
    TempleId = 80403,
    TempleTypeId = 1080012,
    UnlockDate = LocalTimeProxy(1767733200)
  },
  [80404] = {
    IsHardMode = true,
    PreDungeon = 80403,
    TempleId = 80404,
    TempleTypeId = 1080012,
    UnlockDate = LocalTimeProxy(1767819600)
  },
  [80801] = {TempleId = 80801, TempleTypeId = 1080011},
  [80802] = {
    PreDungeon = 80801,
    TempleId = 80802,
    TempleTypeId = 1080011,
    UnlockDate = LocalTimeProxy(1767646800)
  },
  [80803] = {
    PreDungeon = 80802,
    TempleId = 80803,
    TempleTypeId = 1080011,
    UnlockDate = LocalTimeProxy(1767733200)
  },
  [80804] = {
    IsHardMode = true,
    PreDungeon = 80803,
    TempleId = 80804,
    TempleTypeId = 1080011,
    UnlockDate = LocalTimeProxy(1767819600)
  },
  [81201] = {TempleId = 81201, TempleTypeId = 1080013},
  [81202] = {
    PreDungeon = 81201,
    TempleId = 81202,
    TempleTypeId = 1080013,
    UnlockDate = LocalTimeProxy(1767646800)
  },
  [81203] = {
    PreDungeon = 81202,
    TempleId = 81203,
    TempleTypeId = 1080013,
    UnlockDate = LocalTimeProxy(1767733200)
  },
  [81204] = {
    IsHardMode = true,
    PreDungeon = 81203,
    TempleId = 81204,
    TempleTypeId = 1080013,
    UnlockDate = LocalTimeProxy(1767819600)
  },
  [8040101] = {TempleId = 8040101, TempleTypeId = 1080022},
  [8040201] = {
    PreDungeon = 8040101,
    TempleId = 8040201,
    TempleTypeId = 1080022,
    UnlockDate = LocalTimeProxy(1798768800)
  },
  [8040301] = {
    PreDungeon = 8040201,
    TempleId = 8040301,
    TempleTypeId = 1080022,
    UnlockDate = LocalTimeProxy(1798855200)
  },
  [8040401] = {
    IsHardMode = true,
    PreDungeon = 8040301,
    TempleId = 8040401,
    TempleTypeId = 1080022,
    UnlockDate = LocalTimeProxy(1798941600)
  },
  [8080101] = {TempleId = 8080101, TempleTypeId = 1080021},
  [8080201] = {
    PreDungeon = 8080101,
    TempleId = 8080201,
    TempleTypeId = 1080021,
    UnlockDate = LocalTimeProxy(1798768800)
  },
  [8080301] = {
    PreDungeon = 8080201,
    TempleId = 8080301,
    TempleTypeId = 1080021,
    UnlockDate = LocalTimeProxy(1798855200)
  },
  [8080401] = {
    IsHardMode = true,
    PreDungeon = 8080301,
    TempleId = 8080401,
    TempleTypeId = 1080021,
    UnlockDate = LocalTimeProxy(1798941600)
  },
  [8120101] = {TempleId = 8120101, TempleTypeId = 1080023},
  [8120201] = {
    PreDungeon = 8120101,
    TempleId = 8120201,
    TempleTypeId = 1080023,
    UnlockDate = LocalTimeProxy(1798768800)
  },
  [8120301] = {
    PreDungeon = 8120201,
    TempleId = 8120301,
    TempleTypeId = 1080023,
    UnlockDate = LocalTimeProxy(1798855200)
  },
  [8120401] = {
    IsHardMode = true,
    PreDungeon = 8120301,
    TempleId = 8120401,
    TempleTypeId = 1080023,
    UnlockDate = LocalTimeProxy(1798941600)
  }
})
