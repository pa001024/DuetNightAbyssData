local ClientBranch = "1.8"
local DevServerList = {
  [101] = {
    area = "China",
    branch = "trunk",
    hostnum = 101,
    ip = "10.18.200.76",
    name = "(trunk)开发服",
    port = 6035
  },
  [102] = {
    area = "China",
    branch = "1.8",
    hostnum = 102,
    ip = "10.18.200.76",
    name = "(1.8)分支服",
    port = 10000
  },
  [103] = {
    area = "China",
    branch = "2.0",
    hostnum = 103,
    ip = "10.18.200.76",
    name = "(2.0)分支服",
    port = 10100
  },
  [108] = {
    area = "China",
    branch = "1.8",
    hostnum = 108,
    ip = "10.18.200.76",
    name = "(1.8)视频录制服",
    port = 10200
  },
  [201] = {
    area = "China",
    branch = "2.0",
    hostnum = 201,
    ip = "47.111.169.7",
    name = "(2.0)跑测服上",
    port = 24000
  },
  [202] = {
    area = "China",
    branch = "2.0",
    hostnum = 202,
    ip = "47.111.169.7",
    name = "(2.0)跑测服下",
    port = 24100
  },
  [204] = {
    area = "China",
    branch = "1.8",
    hostnum = 204,
    ip = "47.111.169.7",
    name = "(1.8)跑测服(包体)上",
    port = 24200
  },
  [205] = {
    area = "China",
    branch = "1.8",
    hostnum = 205,
    ip = "47.111.169.7",
    name = "(1.8)跑测服(包体)下",
    port = 24300
  },
  [206] = {
    area = "China",
    branch = "1.8",
    hostnum = 206,
    ip = "47.111.169.7",
    name = "(1.8)跑测服(编辑器)上",
    port = 25700
  },
  [207] = {
    area = "China",
    branch = "1.8",
    hostnum = 207,
    ip = "47.111.169.7",
    name = "(1.8)跑测服(编辑器)下",
    port = 25800
  },
  [208] = {
    area = "China",
    branch = "1.8",
    hostnum = 208,
    ip = "47.111.169.7",
    name = "(1.8)跑测服(公会战可改时间)",
    port = 25900
  },
  [303] = {
    area = "China",
    branch = "1.8",
    hostnum = 303,
    ip = "10.18.200.76",
    name = "(1.8)分支2服（QA用）",
    port = 10300
  },
  [306] = {
    area = "China",
    branch = "trunk",
    hostnum = 306,
    ip = "10.18.200.76",
    name = "(trunk)QA服",
    port = 10400
  },
  [314] = {
    area = "China",
    branch = "trunk",
    hostnum = 314,
    ip = "10.18.200.76",
    name = "(trunk)单元测试服",
    port = 10500
  },
  [318] = {
    area = "China",
    branch = "1.8",
    hostnum = 318,
    ip = "10.18.200.76",
    name = "(1.8)自动化测试服",
    port = 10600
  },
  [319] = {
    area = "China",
    branch = "trunk",
    hostnum = 319,
    ip = "10.18.200.76",
    name = "(trunk)自动化测试2服",
    port = 10700
  },
  [396] = {
    area = "China",
    hostnum = 396,
    ip = "127.0.0.1",
    name = "本地私服3",
    port = 18003
  },
  [397] = {
    area = "China",
    hostnum = 397,
    ip = "127.0.0.1",
    name = "本地私服2",
    port = 18002
  },
  [398] = {
    area = "China",
    hostnum = 398,
    ip = "127.0.0.1",
    name = "协议工具服",
    port = 18001
  },
  [399] = {
    area = "China",
    hostnum = 399,
    ip = "127.0.0.1",
    name = "本地私服1",
    port = 18000
  },
  [401] = {
    area = "China",
    branch = "trunk",
    hostnum = 401,
    ip = "47.111.169.7",
    name = "(trunk)阿里云主干测试服1",
    port = 24400
  },
  [403] = {
    area = "Asian",
    branch = "trunk",
    hostnum = 403,
    ip = "47.111.169.7",
    name = "(trunk)海外主干测试服",
    port = 24500
  },
  [501] = {
    area = "China",
    branch = "1.8",
    hostnum = 501,
    ip = "47.111.169.7",
    name = "(1.8)OBT分支测试国服501",
    port = 24600
  },
  [502] = {
    area = "Asian",
    branch = "1.8",
    hostnum = 502,
    ip = "47.111.169.7",
    name = "(1.8)OBT分支测试外服502",
    port = 24700
  },
  [5001] = {
    area = "China",
    branch = "1.8",
    hostnum = 5001,
    ip = "47.111.169.7",
    name = "(1.8)官方提审服",
    port = 24800
  },
  [5002] = {
    area = "China",
    branch = "1.8",
    hostnum = 5002,
    ip = "47.111.169.7",
    name = "(1.8)B站提审服",
    port = 24900
  },
  [5003] = {
    area = "America",
    branch = "1.8",
    hostnum = 5003,
    ip = "43.130.78.193",
    name = "(1.8)海外提审服",
    port = 25000
  },
  [7001] = {
    area = "China",
    branch = "1.8",
    hostnum = 7001,
    ip = "120.55.186.129",
    name = "(1.8)国内给力服",
    port = 8000
  },
  [7002] = {
    area = "China",
    branch = "1.7geili",
    hostnum = 7002,
    ip = "114.55.140.245",
    name = "(1.7geili)国内给力服",
    port = 8000
  },
  [8001] = {
    area = "Asian",
    branch = "1.8",
    hostnum = 8001,
    ip = "43.156.48.165",
    name = "(1.8)海外给力服",
    port = 8000
  },
  [8002] = {
    area = "Asian",
    branch = "1.7geili",
    hostnum = 8002,
    ip = "101.33.109.100",
    name = "(1.7geili)海外给力服",
    port = 8000
  },
  [70001] = {
    area = "China",
    branch = "1.8",
    hostnum = 70001,
    ip = "47.111.169.7",
    name = "(1.8)先遣测试服",
    port = 25100
  },
  [70002] = {
    area = "Asian",
    branch = "1.8",
    hostnum = 70002,
    ip = "101.32.100.102",
    name = "(1.8)Asia",
    port = 25200
  },
  [70003] = {
    area = "America",
    branch = "1.8",
    hostnum = 70003,
    ip = "43.130.78.193",
    name = "(1.8)America",
    port = 25300
  },
  [80001] = {
    area = "China",
    branch = "1.8",
    hostnum = 80001,
    ip = "47.111.169.7",
    name = "(1.8)先遣测试服",
    port = 25400
  },
  [80002] = {
    area = "Asian",
    branch = "1.8",
    hostnum = 80002,
    ip = "101.32.100.102",
    name = "(1.8)Asia",
    port = 25500
  },
  [80003] = {
    area = "America",
    branch = "1.8",
    hostnum = 80003,
    ip = "43.130.78.193",
    name = "(1.8)America",
    port = 25600
  }
}
for Hostnum, Info in pairs(DevServerList) do
  if Info.branch and not Info.branch:find(ClientBranch, 1, true) then
    DevServerList[Hostnum] = nil
  end
end
return DevServerList
