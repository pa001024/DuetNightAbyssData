local T = {}
T.RT_1 = {
  Function = "SetParam",
  Param = "CanOpen",
  Value = true
}
T.RT_2 = {
  T.RT_1
}
T.RT_3 = {
  Type = "Interactive"
}
T.RT_4 = {Type = "Manual"}
T.RT_5 = {Function = "OpenUI"}
T.RT_6 = {
  T.RT_5
}
T.RT_7 = {
  Type = "InteractBreak"
}
T.RT_8 = {
  Type = "InteractDone"
}
T.RT_9 = {
  Function = "DeactiveGuide"
}
T.RT_10 = {Param = 0, Type = "Time"}
T.RT_11 = {
  Function = "CloseMechanism"
}
T.RT_12 = {
  DoorType = 0,
  Function = "SetConditionDoorState"
}
T.RT_13 = {
  ColorId = 0,
  Function = "ChangeColor"
}
T.RT_14 = {Type = "TriggerBox"}
T.RT_15 = {
  NextStateId = 104012,
  TypeNextState = T.RT_4
}
T.RT_16 = {
  NextStateId = 104013,
  TypeNextState = T.RT_4
}
T.RT_17 = {
  Function = "OpenMechanism"
}
T.RT_18 = {
  T.RT_17,
  T.RT_12,
  T.RT_13
}
T.RT_19 = {
  DoorType = 1,
  Function = "SetConditionDoorState"
}
T.RT_20 = {
  ColorId = 1,
  Function = "ChangeColor"
}
T.RT_21 = {
  NextStateId = 104011,
  TypeNextState = T.RT_4
}
T.RT_22 = {
  ColorId = 2,
  Function = "ChangeColor"
}
T.RT_23 = {
  T.RT_11,
  T.RT_22
}
T.RT_24 = {
  ActiveRange = 1500,
  Type = "DistanceActive"
}
T.RT_25 = {Param = 1, Type = "Time"}
T.RT_26 = {
  T.RT_22,
  T.RT_9
}
T.RT_27 = {
  NextStateId = 1060401,
  TypeNextState = T.RT_4
}
T.RT_28 = {
  NextStateId = 1060402,
  TypeNextState = T.RT_4
}
T.RT_29 = {
  T.RT_20
}
T.RT_30 = {
  NextStateId = 1060400,
  TypeNextState = T.RT_4
}
T.RT_31 = {
  T.RT_20,
  T.RT_9
}
T.RT_32 = {
  NextStateId = 1060801,
  TypeNextState = T.RT_4
}
T.RT_33 = {
  NextStateId = 1060802,
  TypeNextState = T.RT_4
}
T.RT_34 = {
  NextStateId = 1060800,
  TypeNextState = T.RT_4
}
T.RT_35 = {
  ColorId = 3,
  Function = "ChangeColor"
}
T.RT_36 = {
  T.RT_35
}
T.RT_37 = {
  NextStateId = 1061101,
  TypeNextState = T.RT_4
}
T.RT_38 = {
  NextStateId = 1061102,
  TypeNextState = T.RT_4
}
T.RT_39 = {
  NextStateId = 1061103,
  TypeNextState = T.RT_4
}
T.RT_40 = {
  NextStateId = 1061104,
  TypeNextState = T.RT_4
}
T.RT_41 = {
  NextStateId = 1061105,
  TypeNextState = T.RT_4
}
T.RT_42 = {
  NextStateId = 1061100,
  TypeNextState = T.RT_4
}
T.RT_43 = {Param = 2, Type = "Time"}
T.RT_44 = {
  T.RT_13
}
T.RT_45 = {
  NextStateId = 1061201,
  TypeNextState = T.RT_4
}
T.RT_46 = {
  InteractiveId = 918,
  Type = "Interactive"
}
T.RT_47 = {
  NextStateId = 1061200,
  TypeNextState = T.RT_4
}
T.RT_48 = {Param = 3, Type = "Time"}
T.RT_49 = {
  InteractiveId = 919,
  Type = "Interactive"
}
T.RT_50 = {
  T.RT_35,
  T.RT_9
}
T.RT_51 = {
  T.RT_22
}
T.RT_52 = {
  NextStateId = 1061231,
  TypeNextState = T.RT_4
}
T.RT_53 = {
  NextStateId = 1061232,
  TypeNextState = T.RT_4
}
T.RT_54 = {
  NextStateId = 1061230,
  TypeNextState = T.RT_4
}
T.RT_55 = {
  InteractiveId = 922,
  Type = "Interactive"
}
T.RT_56 = {
  T.RT_17,
  T.RT_20
}
T.RT_57 = {
  Function = "SetParam",
  Param = "OpenState",
  Value = false
}
T.RT_58 = {
  InteractiveId = 923,
  Type = "Interactive"
}
T.RT_59 = {
  InteractiveId = 924,
  Type = "Interactive"
}
T.RT_60 = {
  NextStateId = 1061251,
  TypeNextState = T.RT_4
}
T.RT_61 = {
  NextStateId = 1061301,
  TypeNextState = T.RT_4
}
T.RT_62 = {
  NextStateId = 1061302,
  TypeNextState = T.RT_4
}
T.RT_63 = {
  NextStateId = 1061300,
  TypeNextState = T.RT_4
}
T.RT_64 = {
  DeActiveRange = 5000,
  Type = "DistanceDeActive"
}
T.RT_65 = {
  ActiveRange = 4000,
  Type = "DistanceActive"
}
T.RT_66 = {
  NextStateId = 1061311,
  TypeNextState = T.RT_4
}
T.RT_67 = {
  NextStateId = 1061313,
  TypeNextState = T.RT_4
}
T.RT_68 = {
  NextStateId = 1061314,
  TypeNextState = T.RT_4
}
T.RT_69 = {
  NextStateId = 1061310,
  TypeNextState = T.RT_4
}
T.RT_70 = {
  NextStateId = 1061312,
  TypeNextState = T.RT_4
}
T.RT_71 = {
  NextStateId = 1061321,
  TypeNextState = T.RT_4
}
T.RT_72 = {
  NextStateId = 1061320,
  TypeNextState = T.RT_4
}
T.RT_73 = {
  NextStateId = 1061400,
  TypeNextState = T.RT_4
}
T.RT_74 = {
  DeActiveRange = 1600,
  Type = "DistanceDeActive"
}
T.RT_75 = {
  NextStateId = 1061601,
  TypeNextState = T.RT_74
}
T.RT_76 = {
  NextStateId = 1061900,
  TypeNextState = T.RT_4
}
T.RT_77 = {
  NextStateId = 1062002,
  TypeNextState = T.RT_4
}
T.RT_78 = {
  Function = "CombatPropActive"
}
T.RT_79 = {
  T.RT_78,
  T.RT_13
}
T.RT_80 = {
  DeActiveRange = 3000,
  Type = "DistanceDeActive"
}
T.RT_81 = {
  NextStateId = 1070102,
  TypeNextState = T.RT_4
}
T.RT_82 = {
  Function = "CombatPropDeActive"
}
T.RT_83 = {
  T.RT_82,
  T.RT_20
}
T.RT_84 = {
  ActiveRange = 3000,
  Type = "DistanceActive"
}
T.RT_85 = {
  T.RT_82,
  T.RT_22
}
T.RT_86 = {
  NextStateId = 1070160,
  TypeNextState = T.RT_4
}
T.RT_87 = {Param = 4, Type = "Time"}
T.RT_88 = {
  NextStateId = 1070200,
  TypeNextState = T.RT_4
}
T.RT_89 = {
  T.RT_82,
  T.RT_13
}
T.RT_90 = {
  T.RT_9
}
T.RT_91 = {
  NextStateId = 109010,
  TypeNextState = T.RT_4
}
T.RT_92 = {
  T.RT_17
}
T.RT_93 = {
  NextStateId = 111011,
  TypeNextState = T.RT_4
}
T.RT_94 = {
  NextStateId = 111010,
  TypeNextState = T.RT_4
}
T.RT_95 = {Type = "Hit"}
T.RT_96 = {
  T.RT_13,
  T.RT_9
}
T.RT_97 = {
  NextStateId = 111014,
  TypeNextState = T.RT_95
}
T.RT_98 = {NeedCountDown = true, Type = "CustomTime"}
T.RT_99 = {
  NextStateId = 111013,
  TypeNextState = T.RT_98
}
T.RT_100 = {
  NextStateId = 111012,
  TypeNextState = T.RT_4
}
T.RT_101 = {
  NextStateId = 111020,
  TypeNextState = T.RT_4
}
T.RT_102 = {
  Function = "ActiveGuide"
}
T.RT_103 = {
  NextStateId = 111030,
  TypeNextState = T.RT_4
}
T.RT_104 = {
  NeedCountDown = false,
  Param = 1,
  Type = "Time"
}
T.RT_105 = {
  NextStateId = 111040,
  TypeNextState = T.RT_4
}
T.RT_106 = {
  NextStateId = 111042,
  TypeNextState = T.RT_95
}
T.RT_107 = {
  NextStateId = 111041,
  TypeNextState = T.RT_98
}
T.RT_108 = {
  NextStateId = 111051,
  TypeNextState = T.RT_4
}
T.RT_109 = {
  NextStateId = 111052,
  TypeNextState = T.RT_4
}
T.RT_110 = {
  NextStateId = 111050,
  TypeNextState = T.RT_4
}
T.RT_111 = {
  T.RT_82,
  T.RT_22,
  T.RT_9
}
T.RT_112 = {
  T.RT_78,
  T.RT_20
}
T.RT_113 = {
  NextStateId = 112010,
  TypeNextState = T.RT_4
}
T.RT_114 = {
  Function = "SetParam",
  Param = "CanOpen",
  Value = false
}
T.RT_115 = {
  T.RT_82,
  T.RT_114
}
T.RT_116 = {
  NextStateId = 1120144,
  TypeNextState = T.RT_4
}
T.RT_117 = {
  T.RT_78,
  T.RT_1
}
T.RT_118 = {
  NextStateId = 1120140,
  TypeNextState = T.RT_4
}
T.RT_119 = {Function = "StopFX", Tag = "GearR1"}
T.RT_120 = {Function = "StopFX", Tag = "GearR2"}
T.RT_121 = {Function = "StopFX", Tag = "GearR3"}
T.RT_122 = {Function = "StopFX", Tag = "GearR4"}
T.RT_123 = {Function = "StopFX", Tag = "GearS"}
T.RT_124 = {
  NextStateId = 11301231,
  TypeNextState = T.RT_4
}
T.RT_125 = {
  NextStateId = 11301232,
  TypeNextState = T.RT_4
}
T.RT_126 = {
  NextStateId = 11301230,
  TypeNextState = T.RT_4
}
T.RT_127 = {
  T.RT_114
}
T.RT_128 = {
  NextStateId = 1150301,
  TypeNextState = T.RT_4
}
T.RT_129 = {
  NextStateId = 1150302,
  TypeNextState = T.RT_4
}
T.RT_130 = {
  NextStateId = 1150303,
  TypeNextState = T.RT_4
}
T.RT_131 = {
  NextStateId = 1150300,
  TypeNextState = T.RT_4
}
T.RT_132 = {
  NextStateId = 1150,
  TypeNextState = T.RT_25
}
T.RT_133 = {
  [1] = T.RT_132
}
T.RT_134 = {
  NextStateId = 1150,
  TypeNextState = T.RT_4
}
T.RT_135 = {
  NextStateId = 116011,
  TypeNextState = T.RT_4
}
T.RT_136 = {
  NextStateId = 116012,
  TypeNextState = T.RT_4
}
T.RT_137 = {
  NextStateId = 116013,
  TypeNextState = T.RT_4
}
T.RT_138 = {
  NextStateId = 116014,
  TypeNextState = T.RT_4
}
T.RT_139 = {
  NextStateId = 116015,
  TypeNextState = T.RT_4
}
T.RT_140 = {
  NextStateId = 116010,
  TypeNextState = T.RT_4
}
T.RT_141 = {
  NextStateId = 1170102,
  TypeNextState = T.RT_4
}
T.RT_142 = {
  NextStateId = 1170141,
  TypeNextState = T.RT_4
}
T.RT_143 = {
  NextStateId = 1170142,
  TypeNextState = T.RT_4
}
T.RT_144 = {
  NextStateId = 1170140,
  TypeNextState = T.RT_4
}
T.RT_145 = {
  NextStateId = 118002,
  TypeNextState = T.RT_14
}
T.RT_146 = {
  NextStateId = 118004,
  TypeNextState = T.RT_4
}
T.RT_147 = {
  NextStateId = 118005,
  TypeNextState = T.RT_4
}
T.RT_148 = {
  ColorId = 4,
  Function = "ChangeColor"
}
T.RT_149 = {
  T.RT_148
}
T.RT_150 = {
  NextStateId = 118001,
  TypeNextState = T.RT_4
}
T.RT_151 = {
  [1] = T.RT_150
}
T.RT_152 = {
  NextStateId = 118011,
  TypeNextState = T.RT_4
}
T.RT_153 = {
  NextStateId = 118026,
  TypeNextState = T.RT_4
}
T.RT_154 = {
  NextStateId = 118015,
  TypeNextState = T.RT_4
}
T.RT_155 = {
  T.RT_17,
  T.RT_148
}
T.RT_156 = {
  NextStateId = 118013,
  TypeNextState = T.RT_4
}
T.RT_157 = {
  [1] = T.RT_156,
  [2] = T.RT_154,
  [3] = T.RT_152
}
T.RT_158 = {
  NextStateId = 1180180,
  TypeNextState = T.RT_4
}
T.RT_159 = {
  Function = "CombatPropInvincible"
}
T.RT_160 = {
  T.RT_159
}
T.RT_161 = {
  Function = "CombatPropUnInvincible"
}
T.RT_162 = {
  T.RT_161
}
T.RT_163 = {
  EffectId = 900031,
  Function = "PlayFX",
  Tag = "Bomb"
}
T.RT_164 = {
  Function = "DestroySelf"
}
T.RT_165 = {
  T.RT_164
}
T.RT_166 = {
  Function = "SetCanHatred",
  IsCan = false
}
T.RT_167 = {
  NextStateId = 13,
  TypeNextState = T.RT_3
}
T.RT_168 = {
  NextStateId = 1210021,
  TypeNextState = T.RT_4
}
T.RT_169 = {Function = "GiveReward"}
T.RT_170 = {
  T.RT_169
}
T.RT_171 = {
  T.RT_82
}
T.RT_172 = {
  T.RT_78
}
T.RT_173 = {
  InteractiveId = 103,
  Type = "Interactive"
}
T.RT_174 = {
  NextStateId = 1210182,
  TypeNextState = T.RT_4
}
T.RT_175 = {Param = 5, Type = "Time"}
T.RT_176 = {
  NextStateId = 1210220,
  TypeNextState = T.RT_4
}
T.RT_177 = {
  NextStateId = 1210240,
  TypeNextState = T.RT_4
}
T.RT_178 = {
  T.RT_159,
  T.RT_9
}
T.RT_179 = {
  NextStateId = 1210251,
  TypeNextState = T.RT_4
}
T.RT_180 = {
  NextStateId = 1210254,
  TypeNextState = T.RT_4
}
T.RT_181 = {
  NextStateId = 1210250,
  TypeNextState = T.RT_4
}
T.RT_182 = {
  NextStateId = 1210283,
  TypeNextState = T.RT_4
}
T.RT_183 = {
  NextStateId = 1210286,
  TypeNextState = T.RT_4
}
T.RT_184 = {ConditionID = 327, Type = "Condition"}
T.RT_185 = {ConditionID = 329, Type = "Condition"}
T.RT_186 = {
  NextStateId = 1210350,
  TypeNextState = T.RT_4
}
T.RT_187 = {
  NextStateId = 1210370,
  TypeNextState = T.RT_4
}
T.RT_188 = {
  NextStateId = 1210391,
  TypeNextState = T.RT_4
}
T.RT_189 = {
  NextStateId = 1210390,
  TypeNextState = T.RT_4
}
T.RT_190 = {
  NextStateId = 1210401,
  TypeNextState = T.RT_4
}
T.RT_191 = {
  NextStateId = 1210432,
  TypeNextState = T.RT_4
}
T.RT_192 = {
  NextStateId = 1210430,
  TypeNextState = T.RT_4
}
T.RT_193 = {
  NextStateId = 1210470,
  TypeNextState = T.RT_4
}
T.RT_194 = {
  NextStateId = 1210521,
  TypeNextState = T.RT_4
}
T.RT_195 = {
  NextStateId = 1210522,
  TypeNextState = T.RT_4
}
T.RT_196 = {
  NextStateId = 1210520,
  TypeNextState = T.RT_4
}
T.RT_197 = {
  NextStateId = 1210570,
  TypeNextState = T.RT_4
}
T.RT_198 = {
  NextStateId = 1210582,
  TypeNextState = T.RT_4
}
T.RT_199 = {
  NextStateId = 1210583,
  TypeNextState = T.RT_4
}
T.RT_200 = {
  [1] = T.RT_199
}
T.RT_201 = {
  NextStateId = 1210611,
  TypeNextState = T.RT_4
}
T.RT_202 = {
  NextStateId = 1210612,
  TypeNextState = T.RT_4
}
T.RT_203 = {
  NextStateId = 1210610,
  TypeNextState = T.RT_4
}
T.RT_204 = {
  InteractiveId = 300,
  Type = "Interactive"
}
T.RT_205 = {
  NextStateId = 1220110,
  TypeNextState = T.RT_4
}
T.RT_206 = {
  Function = "SetCanHatred",
  IsCan = true
}
T.RT_207 = {
  NextStateId = 15,
  TypeNextState = T.RT_4
}
T.RT_208 = {
  NextStateId = 1310042,
  TypeNextState = T.RT_4
}
T.RT_209 = {
  NextStateId = 1310040,
  TypeNextState = T.RT_4
}
T.RT_210 = {
  NextStateId = 1310071,
  TypeNextState = T.RT_4
}
T.RT_211 = {
  NextStateId = 1310073,
  TypeNextState = T.RT_4
}
T.RT_212 = {
  NextStateId = 1310070,
  TypeNextState = T.RT_4
}
T.RT_213 = {
  InteractiveId = 301,
  Type = "Interactive"
}
T.RT_214 = {
  NextStateId = 1310082,
  TypeNextState = T.RT_213
}
T.RT_215 = {
  NextStateId = 1310083,
  TypeNextState = T.RT_4
}
T.RT_216 = {
  NextStateId = 1310085,
  TypeNextState = T.RT_4
}
T.RT_217 = {
  NextStateId = 1310092,
  TypeNextState = T.RT_213
}
T.RT_218 = {
  [1] = T.RT_217
}
T.RT_219 = {
  NextStateId = 1310094,
  TypeNextState = T.RT_4
}
T.RT_220 = {
  NextStateId = 1310095,
  TypeNextState = T.RT_4
}
T.RT_221 = {
  NextStateId = 1310170,
  TypeNextState = T.RT_4
}
T.RT_222 = {
  [1] = T.RT_221
}
T.RT_223 = {
  NextStateId = 1310173,
  TypeNextState = T.RT_4
}
T.RT_224 = {Param = 6, Type = "Time"}
T.RT_225 = {
  NextStateId = 1310176,
  TypeNextState = T.RT_4
}
T.RT_226 = {
  NextStateId = 1310182,
  TypeNextState = T.RT_4
}
T.RT_227 = {Param = 10, Type = "Time"}
T.RT_228 = {Function = "Rotate", IsForward = true}
T.RT_229 = {
  T.RT_228
}
T.RT_230 = {
  NextStateId = 1310217,
  TypeNextState = T.RT_4
}
T.RT_231 = {Function = "Rotate", IsForward = false}
T.RT_232 = {
  T.RT_231
}
T.RT_233 = {
  NextStateId = 1310564,
  TypeNextState = T.RT_4
}
T.RT_234 = {
  NextStateId = 1310573,
  TypeNextState = T.RT_4
}
T.RT_235 = {
  NextStateId = 1310663,
  TypeNextState = T.RT_10
}
T.RT_236 = {
  [1] = T.RT_235
}
T.RT_237 = {
  NextStateId = 1310677,
  TypeNextState = T.RT_4
}
T.RT_238 = {
  NextStateId = 1310676,
  TypeNextState = T.RT_4
}
T.RT_239 = {
  NextStateId = 1310692,
  TypeNextState = T.RT_3
}
T.RT_240 = {
  [1] = T.RT_239
}
T.RT_241 = {
  NextStateId = 1320015,
  TypeNextState = T.RT_4
}
T.RT_242 = {
  T.RT_1,
  T.RT_57
}
T.RT_243 = {
  T.RT_114,
  T.RT_9
}
T.RT_244 = {
  NextStateId = 1320011,
  TypeNextState = T.RT_4
}
T.RT_245 = {
  NextStateId = 1410011,
  TypeNextState = T.RT_4
}
T.RT_246 = {
  NextStateId = 1410010,
  TypeNextState = T.RT_4
}
T.RT_247 = {
  NextStateId = 1500110,
  TypeNextState = T.RT_4
}
T.RT_248 = {
  NextStateId = 1610051,
  TypeNextState = T.RT_4
}
T.RT_249 = {
  NextStateId = 1610052,
  TypeNextState = T.RT_4
}
T.RT_250 = {
  NextStateId = 1610050,
  TypeNextState = T.RT_4
}
T.RT_251 = {
  T.RT_17,
  T.RT_114
}
T.RT_252 = {
  Function = "SetParam",
  Param = "OpenState",
  Value = true
}
T.RT_253 = {
  T.RT_114,
  T.RT_252
}
T.RT_254 = {
  NextStateId = 1701016,
  TypeNextState = T.RT_4
}
T.RT_255 = {
  [1] = T.RT_254
}
T.RT_256 = {
  NextStateId = 1702011,
  TypeNextState = T.RT_4
}
T.RT_257 = {
  NextStateId = 1702012,
  TypeNextState = T.RT_4
}
T.RT_258 = {
  NextStateId = 1702013,
  TypeNextState = T.RT_4
}
T.RT_259 = {
  NextStateId = 1702014,
  TypeNextState = T.RT_4
}
T.RT_260 = {
  NextStateId = 1702010,
  TypeNextState = T.RT_4
}
T.RT_261 = {
  NextStateId = 1702031,
  TypeNextState = T.RT_4
}
T.RT_262 = {
  NextStateId = 1702030,
  TypeNextState = T.RT_4
}
T.RT_263 = {
  NextStateId = 1703012,
  TypeNextState = T.RT_4
}
T.RT_264 = {
  NextStateId = 1703010,
  TypeNextState = T.RT_4
}
T.RT_265 = {
  NextStateId = 1703013,
  TypeNextState = T.RT_4
}
T.RT_266 = {
  NextStateId = 1703015,
  TypeNextState = T.RT_4
}
T.RT_267 = {
  NextStateId = 1704011,
  TypeNextState = T.RT_4
}
T.RT_268 = {
  NextStateId = 1704012,
  TypeNextState = T.RT_4
}
T.RT_269 = {
  NextStateId = 1704013,
  TypeNextState = T.RT_4
}
T.RT_270 = {
  NextStateId = 1704014,
  TypeNextState = T.RT_4
}
T.RT_271 = {
  NextStateId = 1704010,
  TypeNextState = T.RT_4
}
T.RT_272 = {
  [1] = T.RT_271,
  [2] = T.RT_267,
  [3] = T.RT_269
}
T.RT_273 = {
  NextStateId = 1705040,
  TypeNextState = T.RT_4
}
T.RT_274 = {
  NextStateId = 1799013,
  TypeNextState = T.RT_95
}
T.RT_275 = {
  NextStateId = 1799010,
  TypeNextState = T.RT_4
}
T.RT_276 = {
  [1] = T.RT_275
}
T.RT_277 = {
  Function = "SetParam",
  Param = "MoveForward",
  Value = true
}
T.RT_278 = {
  Function = "SetParam",
  Param = "AllowTurn",
  Value = false
}
T.RT_279 = {
  Function = "SetParam",
  Param = "CanExit",
  Value = true
}
T.RT_280 = {
  NextStateId = 1799101,
  TypeNextState = T.RT_4
}
T.RT_281 = {
  NextStateId = 1799102,
  TypeNextState = T.RT_4
}
T.RT_282 = {
  NextStateId = 1799103,
  TypeNextState = T.RT_4
}
T.RT_283 = {
  NextStateId = 1799104,
  TypeNextState = T.RT_4
}
T.RT_284 = {
  NextStateId = 1799105,
  TypeNextState = T.RT_4
}
T.RT_285 = {
  NextStateId = 1799106,
  TypeNextState = T.RT_4
}
T.RT_286 = {
  Function = "SetParam",
  Param = "CanInteractive",
  Value = true
}
T.RT_287 = {
  NextStateId = 1799100,
  TypeNextState = T.RT_4
}
T.RT_288 = {
  Function = "SetParam",
  Param = "MoveForward",
  Value = false
}
T.RT_289 = {
  Function = "SetParam",
  Param = "AllowTurn",
  Value = true
}
T.RT_290 = {
  Function = "SetParam",
  Param = "CanExit",
  Value = false
}
T.RT_291 = {
  NextStateId = 1799131,
  TypeNextState = T.RT_4
}
T.RT_292 = {
  NextStateId = 1799132,
  TypeNextState = T.RT_4
}
T.RT_293 = {
  NextStateId = 1799130,
  TypeNextState = T.RT_4
}
T.RT_294 = {
  NextStateId = 1900011,
  TypeNextState = T.RT_4
}
T.RT_295 = {
  [1] = T.RT_294
}
T.RT_296 = {
  T.RT_114,
  T.RT_17
}
T.RT_297 = {
  EffectId = 900035,
  Function = "PlayFX",
  Tag = "Lock"
}
T.RT_298 = {
  T.RT_82,
  T.RT_297
}
T.RT_299 = {
  T.RT_78,
  T.RT_17
}
T.RT_300 = {Function = "StopFX", Tag = "Lock"}
T.RT_301 = {
  T.RT_82,
  T.RT_300
}
T.RT_302 = {
  NextStateId = 1900101,
  TypeNextState = T.RT_4
}
T.RT_303 = {
  [1] = T.RT_302
}
T.RT_304 = {
  NextStateId = 1900113,
  TypeNextState = T.RT_4
}
T.RT_305 = {
  NextStateId = 1900221,
  TypeNextState = T.RT_4
}
T.RT_306 = {
  NextStateId = 1900224,
  TypeNextState = T.RT_4
}
T.RT_307 = {
  Function = "PlayMontage",
  Mesh = "Mesh",
  MontagePath = "AnimMontage'/Game/AssetDesign/Item/MiniGame/JH_MiniGame_Montage.JH_MiniGame_Montage'",
  SectionName = "Loop"
}
T.RT_308 = {
  EffectId = 900024,
  Function = "PlayFX",
  Tag = "JHA"
}
T.RT_309 = {
  T.RT_1,
  T.RT_307,
  T.RT_308,
  T.RT_20,
  T.RT_57
}
T.RT_310 = {
  EffectId = 900023,
  Function = "PlayFX",
  NeedFinish = false,
  Tag = "Niagara"
}
T.RT_311 = {
  T.RT_310
}
T.RT_312 = {
  NextStateId = 1900220,
  TypeNextState = T.RT_4
}
T.RT_313 = {Function = "StopFX", Tag = "JHB"}
T.RT_314 = {
  EffectId = 900025,
  Function = "PlayFX",
  Tag = "JHB"
}
T.RT_315 = {Function = "StopFX", Tag = "JHA"}
T.RT_316 = {
  T.RT_17,
  T.RT_307,
  T.RT_313,
  T.RT_314,
  T.RT_315,
  T.RT_13
}
T.RT_317 = {
  NextStateId = 1900241,
  TypeNextState = T.RT_4
}
T.RT_318 = {
  [1] = T.RT_317
}
T.RT_319 = {
  NextStateId = 1900301,
  TypeNextState = T.RT_4
}
T.RT_320 = {
  NextStateId = 1900402,
  TypeNextState = T.RT_4
}
T.RT_321 = {
  NextStateId = 1900400,
  TypeNextState = T.RT_4
}
T.RT_322 = {
  InteractiveId = 109,
  Type = "Interactive"
}
T.RT_323 = {
  InteractiveId = 108,
  Type = "Interactive"
}
T.RT_324 = {
  NextStateId = 1900510,
  TypeNextState = T.RT_4
}
T.RT_325 = {
  [1] = T.RT_324
}
T.RT_326 = {
  T.RT_11
}
T.RT_327 = {
  NextStateId = 1901002,
  TypeNextState = T.RT_4
}
T.RT_328 = {
  NextStateId = 1901000,
  TypeNextState = T.RT_4
}
T.RT_329 = {
  Function = "SetParam",
  Param = "ForceStop",
  Value = true
}
T.RT_330 = {
  T.RT_329
}
T.RT_331 = {
  NextStateId = 242,
  TypeNextState = T.RT_4
}
T.RT_332 = {
  Function = "SetParam",
  Param = "ForceStop",
  Value = false
}
T.RT_333 = {Param = 0.1, Type = "Time"}
T.RT_334 = {
  Function = "SetParam",
  Param = "IsActive",
  Value = false
}
T.RT_335 = {
  T.RT_334,
  T.RT_20
}
T.RT_336 = {
  Function = "SetParam",
  Param = "IsActive",
  Value = true
}
T.RT_337 = {
  T.RT_336,
  T.RT_13
}
T.RT_338 = {
  NextStateId = 244,
  TypeNextState = T.RT_4
}
T.RT_339 = {
  Function = "SetBubbleWidget",
  Show = false
}
T.RT_340 = {
  T.RT_114,
  T.RT_339
}
T.RT_341 = {
  NextStateId = 26,
  TypeNextState = T.RT_4
}
T.RT_342 = {
  [1] = T.RT_341
}
T.RT_343 = {ConditionID = 330, Type = "Condition"}
T.RT_344 = {
  NextStateId = 26,
  TypeNextState = T.RT_343
}
T.RT_345 = {
  [1] = T.RT_344
}
T.RT_346 = {ConditionID = 333, Type = "Condition"}
T.RT_347 = {
  NextStateId = 26,
  TypeNextState = T.RT_346
}
T.RT_348 = {
  [1] = T.RT_347
}
T.RT_349 = {ConditionID = 11020302, Type = "Condition"}
T.RT_350 = {
  NextStateId = 26,
  TypeNextState = T.RT_349
}
T.RT_351 = {
  [1] = T.RT_350
}
T.RT_352 = {
  T.RT_57
}
T.RT_353 = {
  Function = "ShowToast",
  ToastText = "UI_TELEPORTPOINT_INTERACTIVE"
}
T.RT_354 = {
  InteractiveId = 909,
  StateChangeParam = true,
  Type = "Interactive"
}
T.RT_355 = {
  Function = "PlayMontage",
  Mesh = "Mesh",
  MontagePath = "AnimMontage'/Game/Asset/Scene/common/InterProps/Animation/Tele/Ani_Tele02_Montage2.Ani_Tele02_Montage2'",
  SectionName = "Idle"
}
T.RT_356 = {
  EffectId = 10199004,
  Function = "PlayFX",
  Tag = "BirdIdle"
}
T.RT_357 = {
  T.RT_355,
  T.RT_1,
  T.RT_356
}
T.RT_358 = {
  Function = "PlayMontage",
  Mesh = "Mesh",
  MontagePath = "AnimMontage'/Game/Asset/Scene/common/InterProps/Animation/Tele/Ani_Tele02_Montage2.Ani_Tele02_Montage2'",
  SectionName = "Open"
}
T.RT_359 = {Function = "StopFX", Tag = "BirdIdle"}
T.RT_360 = {
  EffectId = 10199005,
  Function = "PlayFX",
  Tag = "BirdFly"
}
T.RT_361 = {
  T.RT_358,
  T.RT_17,
  T.RT_359,
  T.RT_360
}
T.RT_362 = {
  NextStateId = 380043,
  TypeNextState = T.RT_4
}
T.RT_363 = {
  T.RT_82,
  T.RT_9
}
T.RT_364 = {
  ActiveRange = 1000,
  Type = "DistanceActive"
}
T.RT_365 = {
  T.RT_78,
  T.RT_102
}
T.RT_366 = {
  NextStateId = 3900130,
  TypeNextState = T.RT_4
}
T.RT_367 = {
  InteractiveId = 111,
  Type = "Interactive"
}
T.RT_368 = {
  EffectId = 900036,
  Function = "PlayFX",
  Tag = "Unlock"
}
T.RT_369 = {
  T.RT_82,
  T.RT_368,
  T.RT_300
}
T.RT_370 = {
  NextStateId = 3900180,
  TypeNextState = T.RT_4
}
T.RT_371 = {
  [2] = T.RT_370
}
T.RT_372 = {
  T.RT_334
}
T.RT_373 = {
  T.RT_336
}
T.RT_374 = {
  Function = "ChangeTrapSkillOpen",
  Open = false
}
T.RT_375 = {
  Function = "ChangeTrapSkillOpen",
  Open = true
}
T.RT_376 = {
  T.RT_78,
  T.RT_375
}
T.RT_377 = {
  NextStateId = 3901501,
  TypeNextState = T.RT_4
}
T.RT_378 = {
  NextStateId = 3901502,
  TypeNextState = T.RT_4
}
T.RT_379 = {
  NextStateId = 3901500,
  TypeNextState = T.RT_4
}
T.RT_380 = {
  NextStateId = 3901511,
  TypeNextState = T.RT_4
}
T.RT_381 = {
  NextStateId = 3901510,
  TypeNextState = T.RT_4
}
T.RT_382 = {
  T.RT_78,
  T.RT_374,
  T.RT_20
}
T.RT_383 = {
  NextStateId = 3901600,
  TypeNextState = T.RT_4
}
T.RT_384 = {
  T.RT_78,
  T.RT_375,
  T.RT_35,
  T.RT_9
}
T.RT_385 = {
  NeedCountDown = true,
  Param = 45,
  Type = "Time"
}
T.RT_386 = {
  NextStateId = 3901702,
  TypeNextState = T.RT_4
}
T.RT_387 = {
  NextStateId = 3901700,
  TypeNextState = T.RT_4
}
T.RT_388 = {
  NextStateId = 3901803,
  TypeNextState = T.RT_4
}
T.RT_389 = {
  [1] = T.RT_388
}
T.RT_390 = {
  T.RT_159,
  T.RT_82
}
T.RT_391 = {
  NextStateId = 3902000,
  TypeNextState = T.RT_4
}
T.RT_392 = {
  T.RT_161,
  T.RT_78
}
T.RT_393 = {
  DeActiveRange = 2000,
  Type = "DistanceDeActive"
}
T.RT_394 = {
  NextStateId = 3902301,
  TypeNextState = T.RT_4
}
T.RT_395 = {
  NextStateId = 3902302,
  TypeNextState = T.RT_4
}
T.RT_396 = {
  NextStateId = 3902303,
  TypeNextState = T.RT_4
}
T.RT_397 = {
  NextStateId = 3902300,
  TypeNextState = T.RT_4
}
T.RT_398 = {Param = 15, Type = "Time"}
T.RT_399 = {
  NextStateId = 3902400,
  TypeNextState = T.RT_4
}
T.RT_400 = {
  [1] = T.RT_399
}
T.RT_401 = {
  NextStateId = 3902501,
  TypeNextState = T.RT_4
}
T.RT_402 = {
  NextStateId = 3902502,
  TypeNextState = T.RT_4
}
T.RT_403 = {
  NextStateId = 3902500,
  TypeNextState = T.RT_4
}
T.RT_404 = {
  NextStateId = 3902701,
  TypeNextState = T.RT_4
}
T.RT_405 = {
  NextStateId = 3902702,
  TypeNextState = T.RT_4
}
T.RT_406 = {
  NextStateId = 3902703,
  TypeNextState = T.RT_4
}
T.RT_407 = {
  NextStateId = 3902700,
  TypeNextState = T.RT_4
}
T.RT_408 = {
  NextStateId = 3902704,
  TypeNextState = T.RT_4
}
T.RT_409 = {
  NextStateId = 3902705,
  TypeNextState = T.RT_4
}
T.RT_410 = {
  NextStateId = 3902706,
  TypeNextState = T.RT_4
}
T.RT_411 = {
  NextStateId = 3902707,
  TypeNextState = T.RT_4
}
T.RT_412 = {
  [1] = T.RT_411
}
T.RT_413 = {
  NextStateId = 3902710,
  TypeNextState = T.RT_227
}
T.RT_414 = {
  NextStateId = 3902727,
  TypeNextState = T.RT_4
}
T.RT_415 = {
  [1] = T.RT_414
}
T.RT_416 = {
  NextStateId = 3902720,
  TypeNextState = T.RT_25
}
T.RT_417 = {
  [1] = T.RT_416
}
T.RT_418 = {
  NextStateId = 3902750,
  TypeNextState = T.RT_4
}
T.RT_419 = {
  NextStateId = 3902757,
  TypeNextState = T.RT_4
}
T.RT_420 = {
  [1] = T.RT_419
}
T.RT_421 = {
  NextStateId = 3902792,
  TypeNextState = T.RT_4
}
T.RT_422 = {
  NextStateId = 3902790,
  TypeNextState = T.RT_4
}
T.RT_423 = {
  ActiveRange = 300,
  Type = "DistanceActive"
}
T.RT_424 = {
  NextStateId = 3902901,
  TypeNextState = T.RT_4
}
T.RT_425 = {
  NextStateId = 3902902,
  TypeNextState = T.RT_4
}
T.RT_426 = {
  NextStateId = 3902900,
  TypeNextState = T.RT_4
}
T.RT_427 = {
  NextStateId = 3903000,
  TypeNextState = T.RT_4
}
T.RT_428 = {
  [1] = T.RT_427
}
T.RT_429 = {
  NextStateId = 3903101,
  TypeNextState = T.RT_4
}
T.RT_430 = {
  NextStateId = 3903102,
  TypeNextState = T.RT_4
}
T.RT_431 = {
  [1] = T.RT_429,
  [2] = T.RT_430
}
T.RT_432 = {
  NextStateId = 3903201,
  TypeNextState = T.RT_4
}
T.RT_433 = {
  NextStateId = 3903202,
  TypeNextState = T.RT_4
}
T.RT_434 = {
  NextStateId = 3903203,
  TypeNextState = T.RT_4
}
T.RT_435 = {
  NextStateId = 3903206,
  TypeNextState = T.RT_4
}
T.RT_436 = {
  NextStateId = 3903204,
  TypeNextState = T.RT_4
}
T.RT_437 = {
  NextStateId = 3903200,
  TypeNextState = T.RT_4
}
T.RT_438 = {
  NextStateId = 3903205,
  TypeNextState = T.RT_4
}
T.RT_439 = {
  NextStateId = 3903603,
  TypeNextState = T.RT_4
}
T.RT_440 = {
  NextStateId = 3903604,
  TypeNextState = T.RT_4
}
T.RT_441 = {
  NextStateId = 3904401,
  TypeNextState = T.RT_4
}
T.RT_442 = {
  DeActiveRange = 1000,
  Type = "DistanceDeActive"
}
T.RT_443 = {
  InteractiveId = 910,
  StateChangeParam = true,
  Type = "Interactive"
}
T.RT_444 = {
  NextStateId = 4900103,
  TypeNextState = T.RT_4
}
T.RT_445 = {
  NextStateId = 4900102,
  TypeNextState = T.RT_4
}
T.RT_446 = {
  NextStateId = 4900712,
  TypeNextState = T.RT_4
}
T.RT_447 = {
  NextStateId = 4900710,
  TypeNextState = T.RT_4
}
T.RT_448 = {
  Function = "PlayMontage",
  Mesh = "Mesh",
  MontagePath = "AnimMontage'/Game/AssetDesign/Item/MiniGame/JH_MiniGame_Montage.JH_MiniGame_Montage'",
  SectionName = "End"
}
T.RT_449 = {
  T.RT_114,
  T.RT_448,
  T.RT_315,
  T.RT_22,
  T.RT_313,
  T.RT_57
}
T.RT_450 = {
  Function = "PlayMontage",
  Mesh = "Mesh",
  MontagePath = "AnimMontage'/Game/AssetDesign/Item/MiniGame/DG_MiniGame_Montage.DG_MiniGame_Montage'",
  SectionName = "Loop"
}
T.RT_451 = {
  EffectId = 900021,
  Function = "PlayFX",
  Tag = "DGA"
}
T.RT_452 = {
  EffectId = 900020,
  Function = "PlayFX",
  NeedFinish = false,
  Tag = "Niagara"
}
T.RT_453 = {
  T.RT_452
}
T.RT_454 = {
  NextStateId = 4900732,
  TypeNextState = T.RT_4
}
T.RT_455 = {Function = "StopFX", Tag = "DGB"}
T.RT_456 = {
  EffectId = 900022,
  Function = "PlayFX",
  Tag = "DGB"
}
T.RT_457 = {Function = "StopFX", Tag = "DGA"}
T.RT_458 = {
  NextStateId = 4900730,
  TypeNextState = T.RT_4
}
T.RT_459 = {
  T.RT_17,
  T.RT_307,
  T.RT_314,
  T.RT_315,
  T.RT_13
}
T.RT_460 = {
  EffectId = 900023,
  Function = "PlayFX",
  NeedFinish = false,
  Tag = "Niagara1"
}
T.RT_461 = {
  T.RT_460
}
T.RT_462 = {
  EventsNextState = T.RT_461,
  NextStateId = 4900751,
  TypeNextState = T.RT_4
}
T.RT_463 = {
  T.RT_448
}
T.RT_464 = {
  EventsNextState = T.RT_463,
  NextStateId = 4900752,
  TypeNextState = T.RT_4
}
T.RT_465 = {
  [1] = T.RT_462,
  [2] = T.RT_464
}
T.RT_466 = {
  T.RT_1,
  T.RT_307,
  T.RT_308,
  T.RT_313,
  T.RT_20,
  T.RT_57
}
T.RT_467 = {
  EffectId = 900023,
  Function = "PlayFX",
  NeedFinish = false,
  Tag = "Niagara2"
}
T.RT_468 = {
  T.RT_467
}
T.RT_469 = {
  T.RT_307,
  T.RT_455,
  T.RT_314,
  T.RT_13
}
T.RT_470 = {
  NextStateId = 4901303,
  TypeNextState = T.RT_4
}
T.RT_471 = {
  NextStateId = 4920011,
  TypeNextState = T.RT_4
}
T.RT_472 = {
  T.RT_329,
  T.RT_22,
  T.RT_9
}
T.RT_473 = {
  NextStateId = 4920010,
  TypeNextState = T.RT_4
}
T.RT_474 = {
  NextStateId = 4920012,
  TypeNextState = T.RT_4
}
T.RT_475 = {
  NextStateId = 4920014,
  TypeNextState = T.RT_4
}
T.RT_476 = {
  NextStateId = 4920015,
  TypeNextState = T.RT_4
}
T.RT_477 = {
  T.RT_159,
  T.RT_13
}
T.RT_478 = {
  T.RT_161,
  T.RT_35
}
T.RT_479 = {
  EffectId = 900033,
  Function = "PlayFX",
  Tag = "Training"
}
T.RT_480 = {
  NextStateId = 494001,
  TypeNextState = T.RT_10
}
T.RT_481 = {
  [1] = T.RT_480
}
T.RT_482 = {
  T.RT_17,
  T.RT_9
}
T.RT_483 = {
  NextStateId = 495000,
  TypeNextState = T.RT_4
}
T.RT_484 = {
  NextStateId = 495030,
  TypeNextState = T.RT_4
}
T.RT_485 = {
  NextStateId = 497014,
  TypeNextState = T.RT_4
}
T.RT_486 = {
  NextStateId = 497012,
  TypeNextState = T.RT_3
}
T.RT_487 = {
  [1] = T.RT_486,
  [2] = T.RT_485
}
T.RT_488 = {
  NextStateId = 497015,
  TypeNextState = T.RT_3
}
T.RT_489 = {
  NextStateId = 497016,
  TypeNextState = T.RT_4
}
T.RT_490 = {
  T.RT_114,
  T.RT_9,
  T.RT_22
}
T.RT_491 = {
  NextStateId = 501,
  TypeNextState = T.RT_4
}
T.RT_492 = {
  T.RT_114,
  T.RT_57,
  T.RT_22
}
T.RT_493 = {
  NextStateId = 500,
  TypeNextState = T.RT_4
}
T.RT_494 = {
  T.RT_1,
  T.RT_57,
  T.RT_20
}
T.RT_495 = {
  T.RT_17,
  T.RT_13
}
T.RT_496 = {
  NextStateId = 510,
  TypeNextState = T.RT_4
}
T.RT_497 = {Function = "StopFX", Tag = "Trap1"}
T.RT_498 = {Function = "StopFX", Tag = "Trap2"}
T.RT_499 = {
  Function = "PlayMontage",
  Mesh = "Mesh",
  MontagePath = "AnimMontage'/Game/AssetDesign/Item/MiniGame/JH_MiniGame_Montage.JH_MiniGame_Montage'",
  SectionName = "Idle"
}
T.RT_500 = {
  CallBackName = "OnStart",
  Function = "PlayMontage",
  Mesh = "Mesh",
  MontagePath = "AnimMontage'/Game/AssetDesign/Item/MiniGame/JH_MiniGame_Montage.JH_MiniGame_Montage'",
  SectionName = "Start"
}
T.RT_501 = {
  T.RT_500
}
T.RT_502 = {
  NextStateId = 581,
  TypeNextState = T.RT_4
}
T.RT_503 = {
  NextStateId = 552,
  TypeNextState = T.RT_4
}
T.RT_504 = {
  NextStateId = 582,
  TypeNextState = T.RT_4
}
T.RT_505 = {
  Function = "PlayMontage",
  Mesh = "Mesh",
  MontagePath = "AnimMontage'/Game/AssetDesign/Item/MiniGame/DG_MiniGame_Montage.DG_MiniGame_Montage'",
  SectionName = "Idle"
}
T.RT_506 = {
  CallBackName = "OnStart",
  Function = "PlayMontage",
  Mesh = "Mesh",
  MontagePath = "AnimMontage'/Game/AssetDesign/Item/MiniGame/DG_MiniGame_Montage.DG_MiniGame_Montage'",
  SectionName = "Start"
}
T.RT_507 = {
  T.RT_506
}
T.RT_508 = {
  NextStateId = 5531,
  TypeNextState = T.RT_4
}
T.RT_509 = {
  NextStateId = 5431,
  TypeNextState = T.RT_4
}
T.RT_510 = {
  NextStateId = 542,
  TypeNextState = T.RT_4
}
T.RT_511 = {
  T.RT_114,
  T.RT_9,
  T.RT_307,
  T.RT_314,
  T.RT_315,
  T.RT_13
}
T.RT_512 = {
  NextStateId = 541,
  TypeNextState = T.RT_4
}
T.RT_513 = {
  T.RT_114,
  T.RT_9,
  T.RT_450,
  T.RT_456,
  T.RT_457,
  T.RT_13
}
T.RT_514 = {
  NextStateId = 543,
  TypeNextState = T.RT_4
}
T.RT_515 = {
  [1] = T.RT_514
}
T.RT_516 = {
  EffectId = 209,
  Function = "PlayFX",
  Tag = "Niagara"
}
T.RT_517 = {
  Function = "PlayMontage",
  Mesh = "Mesh",
  MontagePath = "AnimMontage'/Game/AssetDesign/Item/MiniGame/DG_MiniGame_Montage.DG_MiniGame_Montage'",
  SectionName = "End"
}
T.RT_518 = {
  NextStateId = 591011,
  TypeNextState = T.RT_4
}
T.RT_519 = {
  NextStateId = 591012,
  TypeNextState = T.RT_4
}
T.RT_520 = {
  NextStateId = 591014,
  TypeNextState = T.RT_4
}
T.RT_521 = {
  NextStateId = 591021,
  TypeNextState = T.RT_4
}
T.RT_522 = {
  NextStateId = 591020,
  TypeNextState = T.RT_4
}
T.RT_523 = {
  NextStateId = 592011,
  TypeNextState = T.RT_4
}
T.RT_524 = {
  NextStateId = 592012,
  TypeNextState = T.RT_4
}
T.RT_525 = {
  NextStateId = 592014,
  TypeNextState = T.RT_4
}
T.RT_526 = {
  NextStateId = 595013,
  TypeNextState = T.RT_4
}
T.RT_527 = {
  NextStateId = 595014,
  TypeNextState = T.RT_4
}
T.RT_528 = {
  CallBackName = "OnStart",
  Function = "PlayMontage",
  Mesh = "Mesh",
  MontagePath = "AnimMontage'/Game/BluePrints/Item/CombatProp/LaserMontage.LaserMontage'",
  SectionName = "DeActive"
}
T.RT_529 = {
  T.RT_528
}
T.RT_530 = {
  NextStateId = 601,
  TypeNextState = T.RT_4
}
T.RT_531 = {
  NextStateId = 600,
  TypeNextState = T.RT_4
}
T.RT_532 = {
  T.RT_114,
  T.RT_9,
  T.RT_13
}
T.RT_533 = {
  Function = "CreateSpecialMonster",
  RuleId = 1
}
T.RT_534 = {
  T.RT_169,
  T.RT_533
}
T.RT_535 = {Function = "StopFX", Tag = "Bling"}
T.RT_536 = {
  T.RT_17,
  T.RT_535,
  T.RT_164
}
T.RT_537 = {
  EffectId = 900028,
  Function = "PlayFX",
  Tag = "Bomb"
}
T.RT_538 = {
  T.RT_537
}
T.RT_539 = {
  EffectId = 900029,
  Function = "PlayFX",
  Tag = "Star"
}
T.RT_540 = {
  T.RT_539,
  T.RT_535
}
T.RT_541 = {
  InteractiveId = 91510,
  Type = "Interactive"
}
T.RT_542 = {Function = "StopFX", Tag = "Star"}
T.RT_543 = {
  T.RT_17,
  T.RT_542,
  T.RT_164
}
T.RT_544 = {
  T.RT_163,
  T.RT_535
}
T.RT_545 = {
  EffectId = 900032,
  Function = "PlayFX",
  Tag = "Star"
}
T.RT_546 = {
  T.RT_545
}
T.RT_547 = {
  InteractiveId = 91505,
  Type = "Interactive"
}
T.RT_548 = {
  NextStateId = 610023,
  TypeNextState = T.RT_547
}
T.RT_549 = {
  [1] = T.RT_548
}
T.RT_550 = {
  Function = "CreateSpecialMonster",
  RuleId = 2
}
T.RT_551 = {
  T.RT_169,
  T.RT_550
}
T.RT_552 = {
  T.RT_535,
  T.RT_164
}
T.RT_553 = {
  CallBackName = "OnNotifyBegin",
  Function = "PlayMontage",
  Mesh = "Mesh",
  MontagePath = "AnimMontage'/Game/BluePrints/Item/CombatProp/LaserMontage.LaserMontage'",
  SectionName = "Rise"
}
T.RT_554 = {
  T.RT_553
}
T.RT_555 = {
  EffectId = 208,
  Function = "PlayFX",
  Tag = "Lock"
}
T.RT_556 = {
  T.RT_114,
  T.RT_555
}
T.RT_557 = {
  NextStateId = 701061,
  TypeNextState = T.RT_4
}
T.RT_558 = {
  [1] = T.RT_557
}
T.RT_559 = {
  EffectId = 209,
  Function = "PlayFX",
  Tag = "Unlock"
}
T.RT_560 = {
  T.RT_1,
  T.RT_300,
  T.RT_559,
  T.RT_102
}
T.RT_561 = {
  InteractiveId = 70000,
  Type = "Interactive"
}
T.RT_562 = {
  T.RT_1,
  T.RT_102
}
T.RT_563 = {
  EffectId = 212,
  Function = "PlayFX",
  Tag = "Start"
}
T.RT_564 = {
  Color = "6E57FFFF",
  DeadTime = true,
  Function = "ChangeFX",
  Tag = "Niagara"
}
T.RT_565 = {
  T.RT_17,
  T.RT_563,
  T.RT_564
}
T.RT_566 = {Function = "StopFX", Tag = "Niagara"}
T.RT_567 = {Function = "StopFX", Tag = "Start"}
T.RT_568 = {
  EffectId = 214,
  Function = "PlayFX",
  NotAttached = true,
  Tag = "ok"
}
T.RT_569 = {
  T.RT_566,
  T.RT_567,
  T.RT_568,
  T.RT_252
}
T.RT_570 = {
  T.RT_566
}
T.RT_571 = {
  Function = "InteractiveEffect"
}
T.RT_572 = {
  Function = "AfterInteractiveEffect"
}
T.RT_573 = {
  ColorLogoMul = 7,
  Function = "ChangeFX",
  PositionMove = 0,
  Tag = "Niagara"
}
T.RT_574 = {
  T.RT_573
}
T.RT_575 = {
  ColorLogoMul = 20,
  Function = "ChangeFX",
  PositionMove = 1,
  Tag = "Niagara"
}
T.RT_576 = {
  T.RT_575
}
T.RT_577 = {
  NextStateId = 702022,
  TypeNextState = T.RT_4
}
T.RT_578 = {
  NextStateId = 703012,
  TypeNextState = T.RT_4
}
T.RT_579 = {
  T.RT_555
}
T.RT_580 = {
  NextStateId = 704010,
  TypeNextState = T.RT_4
}
T.RT_581 = {
  T.RT_300,
  T.RT_516
}
T.RT_582 = {
  NextStateId = 704020,
  TypeNextState = T.RT_4
}
T.RT_583 = {
  NextStateId = 704031,
  TypeNextState = T.RT_4
}
T.RT_584 = {
  NextStateId = 704032,
  TypeNextState = T.RT_4
}
T.RT_585 = {
  NextStateId = 704033,
  TypeNextState = T.RT_4
}
T.RT_586 = {
  NextStateId = 704034,
  TypeNextState = T.RT_4
}
T.RT_587 = {
  NextStateId = 704030,
  TypeNextState = T.RT_4
}
T.RT_588 = {Function = "StopFX", Tag = "Die"}
T.RT_589 = {
  DeActiveRange = 300,
  Type = "DistanceDeActive"
}
T.RT_590 = {
  NextStateId = 705033,
  TypeNextState = T.RT_4
}
T.RT_591 = {
  [1] = T.RT_590
}
T.RT_592 = {
  Type = "LeaveTriggerBox"
}
T.RT_593 = {
  NextStateId = 708001,
  TypeNextState = T.RT_3
}
T.RT_594 = {
  [1] = T.RT_593
}
T.RT_595 = {
  EffectId = 231,
  Function = "PlayFX",
  Tag = "inter"
}
T.RT_596 = {
  T.RT_595
}
T.RT_597 = {Function = "StopFX", Tag = "Inter"}
T.RT_598 = {
  DeadTime = true,
  Function = "ChangeFX",
  Tag = "wyloop"
}
T.RT_599 = {
  T.RT_598
}
T.RT_600 = {Function = "StopFX", Tag = "wyloop"}
T.RT_601 = {
  EffectId = 238,
  Function = "PlayFX",
  Tag = "Start"
}
T.RT_602 = {
  T.RT_601
}
T.RT_603 = {
  NextStateId = 712014,
  TypeNextState = T.RT_4
}
T.RT_604 = {
  Function = "PlayMontage",
  Mesh = "Mesh_0",
  MontagePath = "AnimMontage'/Game/AssetDesign/Item/MiniGame/DG_MiniGame_Montage.DG_MiniGame_Montage'",
  SectionName = "Idle"
}
T.RT_605 = {
  CallBackName = "OnStart",
  Function = "PlayMontage",
  Mesh = "Mesh_0",
  MontagePath = "AnimMontage'/Game/AssetDesign/Item/MiniGame/DG_MiniGame_Montage.DG_MiniGame_Montage'",
  SectionName = "Start"
}
T.RT_606 = {
  T.RT_605
}
T.RT_607 = {
  Function = "PlayMontage",
  Mesh = "Mesh_0",
  MontagePath = "AnimMontage'/Game/AssetDesign/Item/MiniGame/DG_MiniGame_Montage.DG_MiniGame_Montage'",
  SectionName = "Loop"
}
T.RT_608 = {
  T.RT_607,
  T.RT_451,
  T.RT_20
}
T.RT_609 = {
  CallBackName = "OnStart",
  Function = "PlayMontage",
  Mesh = "Mesh_0",
  MontagePath = "AnimMontage'/Game/AssetDesign/Item/MiniGame/DG_MiniGame_Montage.DG_MiniGame_Montage'",
  SectionName = "End"
}
T.RT_610 = {
  T.RT_609,
  T.RT_457
}
T.RT_611 = {
  T.RT_457,
  T.RT_22
}
T.RT_612 = {
  EventsNextState = T.RT_554,
  NextStateId = 780080,
  TypeNextState = T.RT_4
}
T.RT_613 = {
  [1] = T.RT_612
}
T.RT_614 = {
  Function = "PlayMontage",
  Mesh = "Mesh",
  MontagePath = "AnimMontage'/Game/AssetDesign/Item/MiniGame/Dyn_Minigame_Tanceqi.Dyn_Minigame_Tanceqi'",
  SectionName = "Idle"
}
T.RT_615 = {
  T.RT_614
}
T.RT_616 = {
  NextStateId = 780100,
  TypeNextState = T.RT_4
}
T.RT_617 = {
  [1] = T.RT_616
}
T.RT_618 = {
  NextStateId = 780162,
  TypeNextState = T.RT_4
}
T.RT_619 = {
  [1] = T.RT_618
}
T.RT_620 = {
  NextStateId = 801130,
  TypeNextState = T.RT_4
}
T.RT_621 = {
  T.RT_78,
  T.RT_374
}
T.RT_622 = {
  NextStateId = 801268,
  TypeNextState = T.RT_4
}
T.RT_623 = {
  NextStateId = 801264,
  TypeNextState = T.RT_4
}
T.RT_624 = {Param = 0.75, Type = "Time"}
T.RT_625 = {
  NextStateId = 801262,
  TypeNextState = T.RT_624
}
T.RT_626 = {
  [1] = T.RT_625,
  [2] = T.RT_623
}
T.RT_627 = {
  NeedCountDown = true,
  Param = 2,
  Type = "Time"
}
T.RT_628 = {
  NextStateId = 801261,
  TypeNextState = T.RT_627
}
T.RT_629 = {
  NextStateId = 801261,
  TypeNextState = T.RT_624
}
T.RT_630 = {
  [1] = T.RT_629,
  [2] = T.RT_623
}
T.RT_631 = {
  NextStateId = 801272,
  TypeNextState = T.RT_4
}
T.RT_632 = {
  NextStateId = 801270,
  TypeNextState = T.RT_4
}
T.RT_633 = {
  NextStateId = 801282,
  TypeNextState = T.RT_4
}
T.RT_634 = {
  NextStateId = 801281,
  TypeNextState = T.RT_4
}
T.RT_635 = {
  NextStateId = 801280,
  TypeNextState = T.RT_4
}
T.RT_636 = {
  NextStateId = 801301,
  TypeNextState = T.RT_4
}
T.RT_637 = {
  NextStateId = 809021,
  TypeNextState = T.RT_4
}
T.RT_638 = {
  [1] = T.RT_637
}
T.RT_639 = {
  NextStateId = 810010,
  TypeNextState = T.RT_4
}
T.RT_640 = {
  [1] = T.RT_639
}
T.RT_641 = {ConditionID = 20021501, Type = "Condition"}
T.RT_642 = {
  NextStateId = 9020001,
  TypeNextState = T.RT_641
}
T.RT_643 = {
  [1] = T.RT_642
}
T.RT_644 = {
  NextStateId = 904,
  TypeNextState = T.RT_4
}
T.RT_645 = {
  NextStateId = 904002,
  TypeNextState = T.RT_4
}
T.RT_646 = {
  [1] = T.RT_645
}
T.RT_647 = {
  NextStateId = 904001,
  TypeNextState = T.RT_4
}
T.RT_648 = {
  NextStateId = 9043,
  TypeNextState = T.RT_4
}
T.RT_649 = {
  [1] = T.RT_648
}
T.RT_650 = {
  NextStateId = 90430,
  TypeNextState = T.RT_4
}
T.RT_651 = {
  NextStateId = 90432,
  TypeNextState = T.RT_4
}
T.RT_652 = {
  NextStateId = 90434,
  TypeNextState = T.RT_4
}
T.RT_653 = {
  NextStateId = 90436,
  TypeNextState = T.RT_4
}
T.RT_654 = {
  NextStateId = 90438,
  TypeNextState = T.RT_4
}
T.RT_655 = {
  NextStateId = 920012,
  TypeNextState = T.RT_8
}
T.RT_656 = {
  [1] = T.RT_655
}
T.RT_657 = {
  NextStateId = 950001,
  TypeNextState = T.RT_4
}
T.RT_658 = {
  [1] = T.RT_657
}
local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("MechanismState", {
  [1] = {
    EventsCurrentState = T.RT_2,
    StateEvent = {
      [1] = {
        NextStateId = 3,
        TypeNextState = T.RT_3
      },
      [2] = {
        NextStateId = 2,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1
  },
  [2] = {
    EventsCurrentState = T.RT_127,
    StateEvent = {
      [1] = {
        NextStateId = 1,
        TypeNextState = T.RT_4
      }
    },
    StateId = 2
  },
  [3] = {
    EventsCurrentState = T.RT_92,
    StateId = 3
  },
  [4] = {
    EventsCurrentState = T.RT_172,
    StateEvent = {
      [1] = {
        NextStateId = 5,
        TypeNextState = T.RT_442
      }
    },
    StateId = 4
  },
  [5] = {
    EventsCurrentState = T.RT_171,
    StateEvent = {
      [1] = {
        NextStateId = 4,
        TypeNextState = T.RT_364
      }
    },
    StateId = 5
  },
  [6] = {
    EventsCurrentState = T.RT_172,
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_529,
        NextStateId = 7,
        TypeNextState = T.RT_442
      }
    },
    StateId = 6
  },
  [7] = {
    EventsCurrentState = T.RT_171,
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_554,
        NextStateId = 6,
        TypeNextState = T.RT_364
      }
    },
    StateId = 7
  },
  [10] = {
    StateEvent = {
      [1] = {
        NextStateId = 11,
        TypeNextState = T.RT_3
      }
    },
    StateId = 10
  },
  [11] = {
    EventsCurrentState = T.RT_92,
    StateEvent = {
      [1] = {
        NextStateId = 10,
        TypeNextState = T.RT_10
      }
    },
    StateId = 11
  },
  [12] = {
    EventsCurrentState = {
      T.RT_20,
      T.RT_166
    },
    StateEvent = {
      [1] = T.RT_167
    },
    StateId = 12
  },
  [13] = {
    EventsCurrentState = {
      T.RT_17,
      T.RT_13,
      T.RT_206
    },
    StateEvent = {
      [1] = {
        NextStateId = 14,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_207
    },
    StateId = 13
  },
  [14] = {
    EventsCurrentState = {
      T.RT_11,
      T.RT_20,
      T.RT_166
    },
    StateEvent = {
      [1] = T.RT_167,
      [2] = T.RT_207
    },
    StateId = 14
  },
  [15] = {
    EventsCurrentState = T.RT_23,
    StateId = 15
  },
  [25] = {
    EventsCurrentState = T.RT_340,
    StateEvent = T.RT_342,
    StateId = 25
  },
  [26] = {
    EventsCurrentState = {
      T.RT_1,
      {
        Function = "SetBubbleWidget",
        Show = true
      }
    },
    StateEvent = {
      [1] = {
        NextStateId = 27,
        TypeNextState = T.RT_3
      }
    },
    StateId = 26
  },
  [27] = {
    EventsCurrentState = T.RT_92,
    StateEvent = {
      [1] = {
        NextStateId = 26,
        TypeNextState = T.RT_10
      }
    },
    StateId = 27
  },
  [28] = {
    EventsCurrentState = T.RT_352,
    StateEvent = {
      [1] = {
        NextStateId = 29,
        TypeNextState = T.RT_3
      }
    },
    StateId = 28
  },
  [29] = {
    EventsCurrentState = T.RT_92,
    StateEvent = {
      [1] = {
        NextStateId = 28,
        TypeNextState = T.RT_10
      }
    },
    StateId = 29
  },
  [30] = {
    StateEvent = {
      [1] = {
        EventsNextState = {
          {
            EffectId = 200,
            Function = "PlayFX",
            NeedFinish = true,
            Tag = "NiagaraA"
          }
        },
        NextStateId = 31,
        TypeNextState = T.RT_3
      }
    },
    StateId = 30
  },
  [31] = {
    EventsCurrentState = {
      T.RT_17,
      {
        EffectId = 201,
        Function = "PlayFX",
        Tag = "NiagaraB"
      }
    },
    StateId = 31
  },
  [32] = {
    StateEvent = {
      [1] = {
        EventsNextState = {
          T.RT_353
        },
        NextStateId = 33,
        TypeNextState = T.RT_3
      }
    },
    StateId = 32
  },
  [33] = {
    EventsCurrentState = T.RT_92,
    StateId = 33
  },
  [34] = {
    EventsCurrentState = T.RT_2,
    StateEvent = {
      [1] = {
        NextStateId = 35,
        TypeNextState = T.RT_354
      }
    },
    StateId = 34
  },
  [35] = {
    EventsCurrentState = T.RT_92,
    StateId = 35
  },
  [36] = {
    EventsCurrentState = T.RT_127,
    StateEvent = {
      [1] = {
        NextStateId = 34,
        TypeNextState = T.RT_227
      }
    },
    StateId = 36
  },
  [37] = {
    EventsCurrentState = T.RT_2,
    StateEvent = {
      [1] = {
        NextStateId = 39,
        TypeNextState = {
          InteractiveId = 909,
          StateChangeParam = false,
          Type = "Interactive"
        }
      }
    },
    StateId = 37
  },
  [38] = {
    EventsCurrentState = T.RT_92,
    StateId = 38
  },
  [39] = {
    EventsCurrentState = T.RT_127,
    StateEvent = {
      [1] = {
        NextStateId = 37,
        TypeNextState = T.RT_227
      }
    },
    StateId = 39
  },
  [40] = {
    StateEvent = {
      [1] = {
        NextStateId = 41,
        TypeNextState = T.RT_354
      },
      [2] = {
        NextStateId = 42,
        TypeNextState = T.RT_443
      }
    },
    StateId = 40
  },
  [41] = {
    EventsCurrentState = T.RT_92,
    StateId = 41
  },
  [42] = {
    EventsCurrentState = T.RT_92,
    StateId = 42
  },
  [43] = {
    StateEvent = {
      [1] = {
        NextStateId = 44,
        TypeNextState = T.RT_443
      }
    },
    StateId = 43
  },
  [44] = {
    EventsCurrentState = T.RT_92,
    StateId = 44
  },
  [45] = {
    EventsCurrentState = {
      T.RT_334,
      T.RT_22
    },
    StateEvent = {
      [1] = {
        NextStateId = 46,
        TypeNextState = T.RT_4
      }
    },
    StateId = 45
  },
  [46] = {
    EventsCurrentState = T.RT_337,
    StateId = 46
  },
  [52] = {
    EventsCurrentState = T.RT_352,
    StateEvent = {
      [1] = {
        NextStateId = 53,
        TypeNextState = T.RT_364
      }
    },
    StateId = 52
  },
  [53] = {
    EventsCurrentState = T.RT_92,
    StateEvent = {
      [1] = {
        NextStateId = 52,
        TypeNextState = T.RT_393
      }
    },
    StateId = 53
  },
  [54] = {
    EventsCurrentState = {
      T.RT_499
    },
    StateEvent = {
      [1] = {
        NextStateId = 55,
        TypeNextState = T.RT_364
      }
    },
    StateId = 54
  },
  [55] = {
    EventsCurrentState = {
      {
        Function = "PlayMontage",
        Mesh = "Mesh",
        MontagePath = "AnimMontage'/Game/AssetDesign/Item/MiniGame/JH_MiniGame_Montage.JH_MiniGame_Montage'",
        SectionName = "Start"
      }
    },
    StateEvent = {
      [1] = {
        NextStateId = 56,
        TypeNextState = T.RT_3
      }
    },
    StateId = 55
  },
  [56] = {
    EventsCurrentState = {
      T.RT_17,
      T.RT_448
    },
    StateEvent = {
      [1] = {
        NextStateId = 55,
        TypeNextState = T.RT_10
      }
    },
    StateId = 56
  },
  [57] = {
    EventsCurrentState = {
      {
        EffectId = 208,
        Function = "PlayFX",
        Tag = "ABC"
      }
    },
    StateEvent = {
      [1] = {
        NextStateId = 58,
        TypeNextState = T.RT_423
      }
    },
    StateId = 57
  },
  [58] = {
    EventsCurrentState = {
      {Function = "StopFX", Tag = "ABC"},
      T.RT_516
    },
    StateEvent = {
      [1] = {
        NextStateId = 59,
        TypeNextState = T.RT_3
      }
    },
    StateId = 58
  },
  [59] = {
    EventsCurrentState = T.RT_92,
    StateId = 59
  },
  [60] = {StateId = 60},
  [61] = {
    EventsCurrentState = {
      T.RT_505
    },
    StateEvent = {
      [1] = {
        NextStateId = 62,
        TypeNextState = T.RT_364
      }
    },
    StateId = 61
  },
  [62] = {
    EventsCurrentState = {
      {
        Function = "PlayMontage",
        Mesh = "Mesh",
        MontagePath = "AnimMontage'/Game/AssetDesign/Item/MiniGame/DG_MiniGame_Montage.DG_MiniGame_Montage'",
        SectionName = "Start"
      }
    },
    StateEvent = {
      [1] = {
        NextStateId = 63,
        TypeNextState = T.RT_3
      }
    },
    StateId = 62
  },
  [63] = {
    EventsCurrentState = {
      T.RT_17,
      T.RT_517
    },
    StateEvent = {
      [1] = {
        NextStateId = 62,
        TypeNextState = T.RT_10
      }
    },
    StateId = 63
  },
  [64] = {
    EventsCurrentState = T.RT_2,
    StateEvent = {
      [1] = {
        NextStateId = 65,
        TypeNextState = T.RT_3
      }
    },
    StateId = 64
  },
  [65] = {
    EventsCurrentState = {
      T.RT_17,
      T.RT_22
    },
    StateId = 65
  },
  [66] = {
    StateEvent = {
      [1] = {
        NextStateId = 67,
        TypeNextState = T.RT_4
      }
    },
    StateId = 66
  },
  [67] = {
    StateEvent = {
      [1] = {
        NextStateId = 66,
        TypeNextState = T.RT_4
      }
    },
    StateId = 67
  },
  [100] = {
    EventsCurrentState = T.RT_2,
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_6,
        NextStateId = 101,
        TypeNextState = T.RT_3
      },
      [2] = {
        NextStateId = 102,
        TypeNextState = T.RT_4
      }
    },
    StateId = 100
  },
  [101] = {
    StateEvent = {
      [1] = {
        NextStateId = 100,
        TypeNextState = T.RT_7
      },
      [2] = {
        NextStateId = 102,
        TypeNextState = T.RT_8
      }
    },
    StateId = 101
  },
  [102] = {
    EventsCurrentState = {
      T.RT_1,
      T.RT_9
    },
    StateEvent = {
      [1] = {
        NextStateId = 100,
        TypeNextState = T.RT_10
      }
    },
    StateId = 102
  },
  [238] = {
    StateEvent = {
      [1] = {
        NextStateId = 239,
        TypeNextState = T.RT_4
      }
    },
    StateId = 238
  },
  [239] = {
    EventsCurrentState = {
      T.RT_102,
      T.RT_78
    },
    StateId = 239
  },
  [240] = {
    EventsCurrentState = T.RT_299,
    StateEvent = {
      [1] = {
        NextStateId = 241,
        TypeNextState = T.RT_4
      },
      [2] = {
        NextStateId = 243,
        TypeNextState = T.RT_4
      }
    },
    StateId = 240
  },
  [241] = {
    EventsCurrentState = T.RT_330,
    StateEvent = {
      [1] = T.RT_331,
      [2] = {
        NextStateId = 240,
        TypeNextState = {
          InteractiveId = 911,
          StateChangeParam = true,
          Type = "Interactive"
        }
      }
    },
    StateId = 241
  },
  [242] = {
    EventsCurrentState = {
      T.RT_332
    },
    StateEvent = {
      [1] = {
        NextStateId = 240,
        TypeNextState = T.RT_333
      }
    },
    StateId = 242
  },
  [243] = {
    EventsCurrentState = T.RT_330,
    StateEvent = {
      [1] = T.RT_331,
      [2] = {
        NextStateId = 240,
        TypeNextState = {
          InteractiveId = 913,
          StateChangeParam = true,
          Type = "Interactive"
        }
      }
    },
    StateId = 243
  },
  [244] = {
    EventsCurrentState = T.RT_335,
    StateEvent = {
      [1] = {
        NextStateId = 245,
        TypeNextState = T.RT_4
      }
    },
    StateId = 244
  },
  [245] = {
    EventsCurrentState = T.RT_337,
    StateEvent = {
      [1] = T.RT_338
    },
    StateId = 245
  },
  [246] = {
    EventsCurrentState = T.RT_335,
    StateEvent = {
      [1] = {
        NextStateId = 245,
        TypeNextState = T.RT_333
      },
      [2] = T.RT_338
    },
    StateId = 246
  },
  [300] = {
    EventsCurrentState = {
      T.RT_1,
      {
        EffectId = 10199001,
        Function = "PlayFX",
        Tag = "Fire"
      }
    },
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_6,
        NextStateId = 301,
        TypeNextState = T.RT_3
      },
      [2] = {
        NextStateId = 302,
        TypeNextState = T.RT_4
      }
    },
    StateId = 300
  },
  [301] = {
    StateEvent = {
      [1] = {
        NextStateId = 300,
        TypeNextState = T.RT_7
      },
      [2] = {
        NextStateId = 302,
        TypeNextState = T.RT_8
      }
    },
    StateId = 301
  },
  [302] = {
    EventsCurrentState = {
      T.RT_252,
      T.RT_9,
      {Function = "StopFX", Tag = "Fire"}
    },
    StateId = 302
  },
  [500] = {
    EventsCurrentState = T.RT_490,
    StateEvent = {
      [1] = {
        NextStateId = 502,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_491
    },
    StateId = 500
  },
  [501] = {
    EventsCurrentState = T.RT_492,
    StateEvent = {
      [1] = {
        NextStateId = 502,
        TypeNextState = T.RT_24
      },
      [2] = T.RT_493
    },
    StateId = 501
  },
  [502] = {
    EventsCurrentState = T.RT_494,
    StateEvent = {
      [1] = {
        NextStateId = 503,
        TypeNextState = T.RT_3
      },
      [2] = T.RT_493
    },
    StateId = 502
  },
  [503] = {
    EventsCurrentState = T.RT_495,
    StateEvent = {
      [1] = {
        NextStateId = 502,
        TypeNextState = T.RT_7
      },
      [2] = {
        NextStateId = 504,
        TypeNextState = T.RT_8
      }
    },
    StateId = 503
  },
  [504] = {
    EventsCurrentState = T.RT_490,
    StateEvent = {
      [1] = T.RT_491,
      [2] = T.RT_493
    },
    StateId = 504
  },
  [510] = {
    EventsCurrentState = T.RT_490,
    StateEvent = {
      [1] = {
        NextStateId = 512,
        TypeNextState = T.RT_4
      }
    },
    StateId = 510
  },
  [511] = {
    EventsCurrentState = T.RT_492,
    StateEvent = {
      [1] = {
        NextStateId = 512,
        TypeNextState = T.RT_24
      },
      [2] = T.RT_496
    },
    StateId = 511
  },
  [512] = {
    EventsCurrentState = T.RT_494,
    StateEvent = {
      [1] = {
        NextStateId = 513,
        TypeNextState = T.RT_3
      },
      [2] = T.RT_496
    },
    StateId = 512
  },
  [513] = {
    EventsCurrentState = T.RT_495,
    StateEvent = {
      [1] = {
        NextStateId = 512,
        TypeNextState = T.RT_7
      },
      [2] = {
        NextStateId = 514,
        TypeNextState = T.RT_8
      }
    },
    StateId = 513
  },
  [514] = {
    EventsCurrentState = T.RT_490,
    StateEvent = {
      [1] = {
        NextStateId = 511,
        TypeNextState = T.RT_224
      }
    },
    StateId = 514
  },
  [515] = {
    EventsCurrentState = T.RT_490,
    StateEvent = {
      [1] = {
        NextStateId = 511,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_496
    },
    StateId = 515
  },
  [541] = {
    EventsCurrentState = {
      T.RT_114,
      T.RT_57,
      T.RT_499,
      T.RT_313,
      T.RT_22
    },
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_501,
        NextStateId = 551,
        TypeNextState = T.RT_364
      },
      [2] = T.RT_502
    },
    StateId = 541
  },
  [542] = {
    EventsCurrentState = T.RT_127,
    StateEvent = {
      [1] = T.RT_503,
      [2] = T.RT_504
    },
    StateId = 542
  },
  [543] = {
    EventsCurrentState = {
      T.RT_114,
      T.RT_57,
      T.RT_505,
      T.RT_455,
      T.RT_22
    },
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_507,
        NextStateId = 553,
        TypeNextState = T.RT_24
      },
      [2] = {
        NextStateId = 583,
        TypeNextState = T.RT_4
      }
    },
    StateId = 543
  },
  [551] = {
    EventsCurrentState = {
      T.RT_1,
      T.RT_57,
      T.RT_307,
      T.RT_315,
      T.RT_308,
      T.RT_20
    },
    StateEvent = {
      [1] = {
        NextStateId = 561,
        TypeNextState = T.RT_3
      },
      [2] = T.RT_502
    },
    StateId = 551
  },
  [552] = {
    EventsCurrentState = T.RT_242,
    StateEvent = {
      [1] = {
        NextStateId = 562,
        TypeNextState = T.RT_3
      },
      [2] = T.RT_504
    },
    StateId = 552
  },
  [553] = {
    EventsCurrentState = {
      T.RT_1,
      T.RT_57,
      T.RT_450,
      T.RT_457,
      T.RT_451,
      T.RT_20
    },
    StateEvent = {
      [1] = {
        NextStateId = 563,
        TypeNextState = T.RT_3
      }
    },
    StateId = 553
  },
  [561] = {
    EventsCurrentState = T.RT_56,
    StateEvent = {
      [1] = {
        NextStateId = 551,
        TypeNextState = T.RT_7
      },
      [2] = {
        EventsNextState = T.RT_311,
        NextStateId = 571,
        TypeNextState = T.RT_8
      }
    },
    StateId = 561
  },
  [562] = {
    EventsCurrentState = T.RT_92,
    StateEvent = {
      [1] = {
        NextStateId = 552,
        TypeNextState = T.RT_7
      },
      [2] = {
        NextStateId = 572,
        TypeNextState = T.RT_8
      },
      [3] = T.RT_510
    },
    StateId = 562
  },
  [563] = {
    EventsCurrentState = T.RT_56,
    StateEvent = {
      [1] = {
        NextStateId = 553,
        TypeNextState = T.RT_7
      },
      [2] = {
        EventsNextState = T.RT_453,
        NextStateId = 573,
        TypeNextState = T.RT_8
      }
    },
    StateId = 563
  },
  [571] = {
    EventsCurrentState = T.RT_511,
    StateEvent = {
      [1] = T.RT_512,
      [2] = T.RT_502
    },
    StateId = 571
  },
  [572] = {
    EventsCurrentState = T.RT_243,
    StateEvent = {
      [1] = T.RT_510,
      [2] = T.RT_504,
      [3] = T.RT_503
    },
    StateId = 572
  },
  [573] = {
    EventsCurrentState = T.RT_513,
    StateEvent = T.RT_515,
    StateId = 573
  },
  [581] = {
    EventsCurrentState = {
      T.RT_114,
      T.RT_9,
      T.RT_448,
      T.RT_315,
      T.RT_313,
      T.RT_22
    },
    StateEvent = {
      [1] = T.RT_512
    },
    StateId = 581
  },
  [582] = {
    EventsCurrentState = T.RT_243,
    StateEvent = {
      [1] = T.RT_510,
      [2] = T.RT_503
    },
    StateId = 582
  },
  [583] = {
    EventsCurrentState = {
      T.RT_517,
      T.RT_9,
      T.RT_457,
      T.RT_455,
      T.RT_22
    },
    StateEvent = T.RT_515,
    StateId = 583
  },
  [600] = {
    EventsCurrentState = T.RT_490,
    StateEvent = {
      [1] = {
        NextStateId = 602,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_530
    },
    StateId = 600
  },
  [601] = {
    EventsCurrentState = T.RT_492,
    StateEvent = {
      [1] = {
        NextStateId = 602,
        TypeNextState = T.RT_24
      },
      [2] = T.RT_531
    },
    StateId = 601
  },
  [602] = {
    EventsCurrentState = T.RT_494,
    StateEvent = {
      [1] = {
        NextStateId = 603,
        TypeNextState = T.RT_3
      },
      [2] = T.RT_531
    },
    StateId = 602
  },
  [603] = {
    EventsCurrentState = T.RT_56,
    StateEvent = {
      [1] = {
        NextStateId = 602,
        TypeNextState = T.RT_7
      },
      [2] = {
        NextStateId = 604,
        TypeNextState = T.RT_8
      }
    },
    StateId = 603
  },
  [604] = {
    EventsCurrentState = T.RT_532,
    StateEvent = {
      [1] = T.RT_530,
      [2] = T.RT_531
    },
    StateId = 604
  },
  [900] = {
    EventsCurrentState = T.RT_171,
    StateEvent = {
      [1] = {
        NextStateId = 901,
        TypeNextState = T.RT_4
      }
    },
    StateId = 900
  },
  [901] = {
    EventsCurrentState = T.RT_172,
    StateEvent = {
      [1] = {
        NextStateId = 900,
        TypeNextState = T.RT_4
      }
    },
    StateId = 901
  },
  [902] = {
    StateEvent = {
      [1] = {
        NextStateId = 903,
        TypeNextState = T.RT_4
      }
    },
    StateId = 902
  },
  [903] = {
    StateEvent = {
      [1] = T.RT_644
    },
    StateId = 903
  },
  [904] = {
    EventsCurrentState = T.RT_326,
    StateEvent = {
      [1] = {
        NextStateId = 905,
        TypeNextState = T.RT_14
      },
      [2] = {
        NextStateId = 907,
        TypeNextState = T.RT_4
      }
    },
    StateId = 904
  },
  [905] = {
    EventsCurrentState = T.RT_92,
    StateEvent = {
      [1] = {
        NextStateId = 904,
        TypeNextState = T.RT_14
      },
      [2] = {
        NextStateId = 906,
        TypeNextState = T.RT_4
      }
    },
    StateId = 905
  },
  [906] = {
    EventsCurrentState = T.RT_326,
    StateEvent = {
      [1] = {
        NextStateId = 907,
        TypeNextState = T.RT_14
      },
      [2] = {
        NextStateId = 905,
        TypeNextState = T.RT_4
      }
    },
    StateId = 906
  },
  [907] = {
    EventsCurrentState = T.RT_92,
    StateEvent = {
      [1] = {
        NextStateId = 906,
        TypeNextState = T.RT_14
      },
      [2] = T.RT_644
    },
    StateId = 907
  },
  [908] = {
    EventsCurrentState = {
      T.RT_11,
      T.RT_19
    },
    StateEvent = {
      [1] = {
        NextStateId = 909,
        TypeNextState = T.RT_4
      }
    },
    StateId = 908
  },
  [909] = {
    EventsCurrentState = {
      T.RT_17,
      T.RT_12
    },
    StateEvent = {
      [1] = {
        NextStateId = 908,
        TypeNextState = T.RT_4
      }
    },
    StateId = 909
  },
  [1150] = {
    StateEvent = {
      [1] = {
        NextStateId = 1151,
        TypeNextState = T.RT_4
      },
      [2] = {
        NextStateId = 1152,
        TypeNextState = T.RT_4
      },
      [3] = {
        NextStateId = 1153,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1150
  },
  [1151] = {
    StateEvent = T.RT_133,
    StateId = 1151
  },
  [1152] = {
    StateEvent = T.RT_133,
    StateId = 1152
  },
  [1153] = {
    StateEvent = {
      [1] = {
        NextStateId = 1154,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_134
    },
    StateId = 1153
  },
  [1154] = {
    StateEvent = {
      [1] = T.RT_134
    },
    StateId = 1154
  },
  [1801] = {
    EventsCurrentState = T.RT_2,
    StateEvent = {
      [1] = {
        NextStateId = 1802,
        TypeNextState = T.RT_3
      }
    },
    StateId = 1801
  },
  [1802] = {
    EventsCurrentState = T.RT_92,
    StateId = 1802
  },
  [2501] = {
    EventsCurrentState = T.RT_340,
    StateEvent = {
      [1] = {
        NextStateId = 26,
        TypeNextState = {ConditionID = 310, Type = "Condition"}
      }
    },
    StateId = 2501
  },
  [2502] = {
    EventsCurrentState = T.RT_340,
    StateEvent = {
      [1] = {
        NextStateId = 26,
        TypeNextState = {ConditionID = 311, Type = "Condition"}
      }
    },
    StateId = 2502
  },
  [2503] = {
    EventsCurrentState = T.RT_340,
    StateEvent = {
      [1] = {
        NextStateId = 26,
        TypeNextState = {ConditionID = 312, Type = "Condition"}
      }
    },
    StateId = 2503
  },
  [2504] = {
    EventsCurrentState = T.RT_340,
    StateEvent = {
      [1] = {
        NextStateId = 26,
        TypeNextState = {ConditionID = 313, Type = "Condition"}
      }
    },
    StateId = 2504
  },
  [2505] = {
    EventsCurrentState = T.RT_340,
    StateEvent = {
      [1] = {
        NextStateId = 26,
        TypeNextState = {ConditionID = 314, Type = "Condition"}
      }
    },
    StateId = 2505
  },
  [2506] = {
    EventsCurrentState = T.RT_340,
    StateEvent = {
      [1] = {
        NextStateId = 26,
        TypeNextState = {ConditionID = 315, Type = "Condition"}
      }
    },
    StateId = 2506
  },
  [2507] = {
    EventsCurrentState = T.RT_340,
    StateEvent = {
      [1] = {
        NextStateId = 26,
        TypeNextState = {ConditionID = 316, Type = "Condition"}
      }
    },
    StateId = 2507
  },
  [2508] = {
    EventsCurrentState = T.RT_340,
    StateEvent = {
      [1] = {
        NextStateId = 26,
        TypeNextState = {ConditionID = 317, Type = "Condition"}
      }
    },
    StateId = 2508
  },
  [2509] = {
    EventsCurrentState = T.RT_340,
    StateEvent = {
      [1] = {
        NextStateId = 26,
        TypeNextState = {ConditionID = 318, Type = "Condition"}
      }
    },
    StateId = 2509
  },
  [2510] = {
    EventsCurrentState = T.RT_340,
    StateEvent = {
      [1] = {
        NextStateId = 26,
        TypeNextState = {ConditionID = 319, Type = "Condition"}
      }
    },
    StateId = 2510
  },
  [2511] = {
    EventsCurrentState = T.RT_340,
    StateEvent = {
      [1] = {
        NextStateId = 26,
        TypeNextState = {ConditionID = 320, Type = "Condition"}
      }
    },
    StateId = 2511
  },
  [2512] = {
    EventsCurrentState = T.RT_340,
    StateEvent = {
      [1] = {
        NextStateId = 26,
        TypeNextState = {ConditionID = 321, Type = "Condition"}
      }
    },
    StateId = 2512
  },
  [2513] = {
    EventsCurrentState = T.RT_340,
    StateEvent = T.RT_342,
    StateId = 2513
  },
  [2514] = {
    EventsCurrentState = T.RT_340,
    StateEvent = {
      [1] = {
        NextStateId = 26,
        TypeNextState = {ConditionID = 323, Type = "Condition"}
      }
    },
    StateId = 2514
  },
  [2515] = {
    EventsCurrentState = T.RT_340,
    StateEvent = {
      [1] = {
        NextStateId = 26,
        TypeNextState = {ConditionID = 324, Type = "Condition"}
      }
    },
    StateId = 2515
  },
  [2516] = {
    EventsCurrentState = T.RT_340,
    StateEvent = {
      [1] = {
        NextStateId = 26,
        TypeNextState = {ConditionID = 326, Type = "Condition"}
      }
    },
    StateId = 2516
  },
  [2517] = {
    EventsCurrentState = T.RT_340,
    StateEvent = {
      [1] = {
        NextStateId = 26,
        TypeNextState = T.RT_184
      }
    },
    StateId = 2517
  },
  [2518] = {
    EventsCurrentState = T.RT_340,
    StateEvent = {
      [1] = {
        NextStateId = 26,
        TypeNextState = {ConditionID = 328, Type = "Condition"}
      }
    },
    StateId = 2518
  },
  [2519] = {
    EventsCurrentState = T.RT_340,
    StateEvent = {
      [1] = {
        NextStateId = 26,
        TypeNextState = T.RT_185
      }
    },
    StateId = 2519
  },
  [2520] = {
    EventsCurrentState = T.RT_340,
    StateEvent = T.RT_345,
    StateId = 2520
  },
  [2521] = {
    EventsCurrentState = T.RT_340,
    StateEvent = T.RT_345,
    StateId = 2521
  },
  [2522] = {
    EventsCurrentState = T.RT_340,
    StateEvent = {
      [1] = {
        NextStateId = 26,
        TypeNextState = {ConditionID = 331, Type = "Condition"}
      }
    },
    StateId = 2522
  },
  [2523] = {
    EventsCurrentState = T.RT_340,
    StateEvent = {
      [1] = {
        NextStateId = 26,
        TypeNextState = {ConditionID = 332, Type = "Condition"}
      }
    },
    StateId = 2523
  },
  [2524] = {
    EventsCurrentState = T.RT_340,
    StateEvent = {
      [1] = {
        NextStateId = 26,
        TypeNextState = {ConditionID = 2061, Type = "Condition"}
      }
    },
    StateId = 2524
  },
  [2525] = {
    EventsCurrentState = T.RT_340,
    StateEvent = T.RT_348,
    StateId = 2525
  },
  [2526] = {
    EventsCurrentState = T.RT_340,
    StateEvent = T.RT_348,
    StateId = 2526
  },
  [2527] = {
    EventsCurrentState = T.RT_340,
    StateEvent = T.RT_348,
    StateId = 2527
  },
  [2528] = {
    EventsCurrentState = T.RT_340,
    StateEvent = T.RT_348,
    StateId = 2528
  },
  [2529] = {
    EventsCurrentState = T.RT_340,
    StateEvent = {
      [1] = {
        NextStateId = 26,
        TypeNextState = {ConditionID = 10040209, Type = "Condition"}
      }
    },
    StateId = 2529
  },
  [2530] = {
    EventsCurrentState = T.RT_340,
    StateEvent = T.RT_351,
    StateId = 2530
  },
  [2531] = {
    EventsCurrentState = T.RT_340,
    StateEvent = {
      [1] = {
        NextStateId = 26,
        TypeNextState = {ConditionID = 11023205, Type = "Condition"}
      }
    },
    StateId = 2531
  },
  [2532] = {
    EventsCurrentState = T.RT_340,
    StateEvent = {
      [1] = {
        NextStateId = 26,
        TypeNextState = {ConditionID = 11023101, Type = "Condition"}
      }
    },
    StateId = 2532
  },
  [2533] = {
    EventsCurrentState = T.RT_340,
    StateEvent = T.RT_351,
    StateId = 2533
  },
  [2534] = {
    EventsCurrentState = T.RT_340,
    StateEvent = {
      [1] = {
        NextStateId = 26,
        TypeNextState = {ConditionID = 2071, Type = "Condition"}
      }
    },
    StateId = 2534
  },
  [5431] = {
    EventsCurrentState = {
      T.RT_114,
      T.RT_57,
      T.RT_505,
      T.RT_9,
      T.RT_22,
      T.RT_457,
      T.RT_455
    },
    StateEvent = {
      [1] = T.RT_508,
      [2] = {
        NextStateId = 5731,
        TypeNextState = T.RT_4
      }
    },
    StateId = 5431
  },
  [5531] = {
    EventsCurrentState = {
      T.RT_1,
      T.RT_57,
      T.RT_450,
      T.RT_457,
      T.RT_451,
      T.RT_455,
      T.RT_20
    },
    StateEvent = {
      [1] = {
        NextStateId = 5731,
        TypeNextState = T.RT_3
      },
      [2] = T.RT_509
    },
    StateId = 5531
  },
  [5731] = {
    EventsCurrentState = T.RT_513,
    StateEvent = {
      [1] = T.RT_509,
      [2] = T.RT_508
    },
    StateId = 5731
  },
  [9041] = {
    StateEvent = {
      [1] = {
        NextStateId = 9042,
        TypeNextState = T.RT_4
      }
    },
    StateId = 9041
  },
  [9042] = {StateId = 9042},
  [9043] = {
    StateEvent = {
      [1] = {
        TypeNextState = T.RT_4
      }
    },
    StateId = 9043
  },
  [9044] = {
    StateEvent = {
      [1] = {
        NextStateId = 9045,
        TypeNextState = {
          InteractiveId = 118,
          Type = "Interactive"
        }
      }
    },
    StateId = 9044
  },
  [9045] = {StateId = 9045},
  [90430] = {
    StateEvent = T.RT_649,
    StateId = 90430
  },
  [90432] = {
    StateEvent = T.RT_649,
    StateId = 90432
  },
  [90434] = {
    StateEvent = T.RT_649,
    StateId = 90434
  },
  [90436] = {
    StateEvent = T.RT_649,
    StateId = 90436
  },
  [90438] = {
    StateEvent = T.RT_649,
    StateId = 90438
  },
  [104010] = {
    EventsCurrentState = {
      T.RT_11,
      T.RT_12,
      T.RT_13
    },
    StateEvent = {
      [1] = {
        NextStateId = 104011,
        TypeNextState = T.RT_14
      },
      [2] = T.RT_15,
      [3] = T.RT_16
    },
    StateId = 104010
  },
  [104011] = {
    EventsCurrentState = T.RT_18,
    StateEvent = {
      [1] = {
        NextStateId = 104010,
        TypeNextState = T.RT_14
      },
      [2] = T.RT_15,
      [3] = T.RT_16
    },
    StateId = 104011
  },
  [104012] = {
    EventsCurrentState = {
      T.RT_11,
      T.RT_19,
      T.RT_20
    },
    StateEvent = {
      [1] = T.RT_21,
      [2] = T.RT_16
    },
    StateId = 104012
  },
  [104013] = {
    EventsCurrentState = {
      T.RT_11,
      {
        DoorType = 2,
        Function = "SetConditionDoorState"
      },
      T.RT_22
    },
    StateEvent = {
      [1] = T.RT_21,
      [2] = T.RT_15
    },
    StateId = 104013
  },
  [104070] = {
    EventsCurrentState = T.RT_23,
    StateEvent = {
      [1] = {
        NextStateId = 104071,
        TypeNextState = T.RT_4
      }
    },
    StateId = 104070
  },
  [104071] = {
    EventsCurrentState = T.RT_18,
    StateEvent = {
      [1] = {
        NextStateId = 104070,
        TypeNextState = T.RT_4
      }
    },
    StateId = 104071
  },
  [104170] = {
    StateEvent = {
      [1] = {
        NextStateId = 104171,
        TypeNextState = T.RT_4
      }
    },
    StateId = 104170
  },
  [104171] = {StateId = 104171},
  [105010] = {
    StateEvent = {
      [1] = {
        NextStateId = 105011,
        TypeNextState = T.RT_24
      }
    },
    StateId = 105010
  },
  [105011] = {
    StateEvent = {
      [1] = {
        NextStateId = 105012,
        TypeNextState = T.RT_25
      }
    },
    StateId = 105011
  },
  [105012] = {
    StateEvent = {
      [1] = {
        NextStateId = 105010,
        TypeNextState = T.RT_4
      }
    },
    StateId = 105012
  },
  [106050] = {
    StateEvent = {
      [1] = {
        NextStateId = 106051,
        TypeNextState = T.RT_4
      }
    },
    StateId = 106050
  },
  [106051] = {StateId = 106051},
  [108010] = {
    StateEvent = {
      [1] = {
        NextStateId = 108011,
        TypeNextState = T.RT_4
      }
    },
    StateId = 108010
  },
  [108011] = {
    StateEvent = {
      [1] = {
        NextStateId = 108010,
        TypeNextState = T.RT_4
      }
    },
    StateId = 108011
  },
  [109010] = {
    EventsCurrentState = T.RT_90,
    StateEvent = {
      [1] = {
        NextStateId = 109011,
        TypeNextState = T.RT_4
      },
      [2] = {
        NextStateId = 109013,
        TypeNextState = T.RT_4
      }
    },
    StateId = 109010
  },
  [109011] = {
    StateEvent = {
      [1] = T.RT_91,
      [2] = {
        NextStateId = 109012,
        TypeNextState = T.RT_3
      }
    },
    StateId = 109011
  },
  [109012] = {
    StateEvent = {
      [1] = T.RT_91,
      [2] = {
        NextStateId = 109011,
        TypeNextState = T.RT_3
      }
    },
    StateId = 109012
  },
  [109013] = {
    StateEvent = {
      [1] = T.RT_91,
      [2] = {
        NextStateId = 109014,
        TypeNextState = T.RT_3
      }
    },
    StateId = 109013
  },
  [109014] = {
    StateEvent = {
      [1] = T.RT_91
    },
    StateId = 109014
  },
  [110080] = {
    StateEvent = {
      [1] = {
        NextStateId = 110081,
        TypeNextState = T.RT_4
      }
    },
    StateId = 110080
  },
  [110081] = {
    StateEvent = {
      [1] = {
        NextStateId = 110080,
        TypeNextState = T.RT_4
      }
    },
    StateId = 110081
  },
  [111010] = {
    EventsCurrentState = T.RT_31,
    StateEvent = {
      [1] = T.RT_93,
      [2] = {
        NextStateId = 111013,
        TypeNextState = T.RT_4
      },
      [3] = {
        NextStateId = 111015,
        TypeNextState = T.RT_4
      }
    },
    StateId = 111010
  },
  [111011] = {
    EventsCurrentState = T.RT_29,
    StateEvent = {
      [1] = T.RT_94,
      [2] = {
        NextStateId = 111012,
        TypeNextState = T.RT_95
      }
    },
    StateId = 111011
  },
  [111012] = {
    EventsCurrentState = T.RT_96,
    StateEvent = {
      [1] = T.RT_94,
      [2] = T.RT_93
    },
    StateId = 111012
  },
  [111013] = {
    EventsCurrentState = T.RT_29,
    StateEvent = {
      [1] = T.RT_94,
      [2] = T.RT_97
    },
    StateId = 111013
  },
  [111014] = {
    EventsCurrentState = T.RT_96,
    StateEvent = {
      [1] = T.RT_94,
      [2] = T.RT_99,
      [3] = {
        NextStateId = 111015,
        TypeNextState = T.RT_95
      },
      [4] = T.RT_100
    },
    StateId = 111014
  },
  [111015] = {
    EventsCurrentState = T.RT_96,
    StateEvent = {
      [1] = T.RT_94,
      [2] = T.RT_99,
      [3] = T.RT_97,
      [4] = T.RT_100
    },
    StateId = 111015
  },
  [111016] = {
    EventsCurrentState = T.RT_44,
    StateEvent = {
      [1] = {
        NextStateId = 111017,
        TypeNextState = T.RT_95
      }
    },
    StateId = 111016
  },
  [111017] = {
    EventsCurrentState = T.RT_31,
    StateEvent = {
      [1] = {
        NextStateId = 111016,
        TypeNextState = T.RT_4
      }
    },
    StateId = 111017
  },
  [111020] = {
    EventsCurrentState = T.RT_50,
    StateEvent = {
      [1] = {
        NextStateId = 111021,
        TypeNextState = T.RT_4
      }
    },
    StateId = 111020
  },
  [111021] = {
    EventsCurrentState = T.RT_50,
    StateEvent = {
      [1] = T.RT_101,
      [2] = {
        NextStateId = 111022,
        TypeNextState = {
          NeedCountDown = true,
          Param = 30,
          Type = "Time"
        }
      }
    },
    StateId = 111021
  },
  [111022] = {
    EventsCurrentState = {
      T.RT_20,
      T.RT_102
    },
    StateEvent = {
      [1] = T.RT_101,
      [2] = {
        NextStateId = 111023,
        TypeNextState = T.RT_95
      }
    },
    StateId = 111022
  },
  [111023] = {
    EventsCurrentState = T.RT_96,
    StateEvent = {
      [1] = T.RT_101
    },
    StateId = 111023
  },
  [111030] = {
    EventsCurrentState = T.RT_26,
    StateEvent = {
      [1] = {
        NextStateId = 111031,
        TypeNextState = T.RT_4
      }
    },
    StateId = 111030
  },
  [111031] = {
    EventsCurrentState = T.RT_44,
    StateEvent = {
      [1] = {
        NextStateId = 111032,
        TypeNextState = T.RT_95
      },
      [2] = T.RT_103
    },
    StateId = 111031
  },
  [111032] = {
    EventsCurrentState = T.RT_31,
    StateEvent = {
      [1] = {
        NextStateId = 111033,
        TypeNextState = T.RT_104
      },
      [2] = T.RT_103
    },
    StateId = 111032
  },
  [111033] = {
    EventsCurrentState = T.RT_29,
    StateEvent = {
      [1] = {
        NextStateId = 111034,
        TypeNextState = T.RT_95
      },
      [2] = T.RT_103
    },
    StateId = 111033
  },
  [111034] = {
    EventsCurrentState = T.RT_96,
    StateEvent = {
      [1] = {
        NextStateId = 111031,
        TypeNextState = T.RT_104
      },
      [2] = T.RT_103
    },
    StateId = 111034
  },
  [111040] = {
    EventsCurrentState = T.RT_51,
    StateEvent = {
      [1] = {
        NextStateId = 111041,
        TypeNextState = T.RT_4
      }
    },
    StateId = 111040
  },
  [111041] = {
    EventsCurrentState = T.RT_44,
    StateEvent = {
      [1] = T.RT_105,
      [2] = T.RT_106
    },
    StateId = 111041
  },
  [111042] = {
    EventsCurrentState = T.RT_29,
    StateEvent = {
      [1] = T.RT_105,
      [2] = T.RT_107,
      [3] = {
        NextStateId = 111043,
        TypeNextState = T.RT_95
      }
    },
    StateId = 111042
  },
  [111043] = {
    EventsCurrentState = T.RT_29,
    StateEvent = {
      [1] = T.RT_105,
      [2] = T.RT_107,
      [3] = T.RT_106
    },
    StateId = 111043
  },
  [111050] = {
    StateEvent = {
      [1] = T.RT_108,
      [2] = T.RT_109
    },
    StateId = 111050
  },
  [111051] = {
    StateEvent = {
      [1] = T.RT_109,
      [2] = {
        NextStateId = 111053,
        TypeNextState = T.RT_95
      },
      [3] = T.RT_110
    },
    StateId = 111051
  },
  [111052] = {
    StateEvent = {
      [1] = T.RT_108,
      [2] = T.RT_110
    },
    StateId = 111052
  },
  [111053] = {
    StateEvent = {
      [1] = T.RT_110,
      [2] = T.RT_109,
      [3] = T.RT_108
    },
    StateId = 111053
  },
  [112010] = {
    EventsCurrentState = T.RT_111,
    StateEvent = {
      [1] = {
        NextStateId = 112011,
        TypeNextState = T.RT_4
      }
    },
    StateId = 112010
  },
  [112011] = {
    EventsCurrentState = T.RT_112,
    StateEvent = {
      [1] = T.RT_113,
      [2] = {
        NextStateId = 112012,
        TypeNextState = T.RT_4
      }
    },
    StateId = 112011
  },
  [112012] = {
    EventsCurrentState = T.RT_111,
    StateEvent = {
      [1] = T.RT_113,
      [2] = {
        NextStateId = 112013,
        TypeNextState = T.RT_4
      }
    },
    StateId = 112012
  },
  [112013] = {
    EventsCurrentState = T.RT_111,
    StateId = 112013
  },
  [115010] = {
    EventsCurrentState = T.RT_127,
    StateEvent = {
      [1] = {
        NextStateId = 115011,
        TypeNextState = T.RT_3
      },
      [2] = {
        NextStateId = 115012,
        TypeNextState = T.RT_4
      }
    },
    StateId = 115010
  },
  [115011] = {StateId = 115011},
  [115012] = {StateId = 115012},
  [116010] = {
    StateEvent = {
      [1] = T.RT_135,
      [2] = T.RT_136,
      [3] = T.RT_137,
      [4] = T.RT_138,
      [5] = T.RT_139
    },
    StateId = 116010
  },
  [116011] = {
    StateEvent = {
      [1] = T.RT_140,
      [2] = T.RT_136,
      [3] = T.RT_137,
      [4] = T.RT_138,
      [5] = T.RT_139
    },
    StateId = 116011
  },
  [116012] = {
    StateEvent = {
      [1] = T.RT_140,
      [2] = T.RT_135,
      [3] = T.RT_137,
      [4] = T.RT_138,
      [5] = T.RT_139
    },
    StateId = 116012
  },
  [116013] = {
    StateEvent = {
      [1] = T.RT_140,
      [2] = T.RT_135,
      [3] = T.RT_136,
      [4] = T.RT_138,
      [5] = T.RT_139
    },
    StateId = 116013
  },
  [116014] = {
    StateEvent = {
      [1] = T.RT_140,
      [2] = T.RT_135,
      [3] = T.RT_136,
      [4] = T.RT_137,
      [5] = T.RT_139
    },
    StateId = 116014
  },
  [116015] = {
    StateEvent = {
      [1] = T.RT_140,
      [2] = T.RT_135,
      [3] = T.RT_136,
      [4] = T.RT_137,
      [5] = T.RT_138
    },
    StateId = 116015
  },
  [118001] = {
    EventsCurrentState = T.RT_51,
    StateEvent = {
      [1] = T.RT_145,
      [2] = T.RT_146,
      [3] = T.RT_147
    },
    StateId = 118001
  },
  [118002] = {
    EventsCurrentState = T.RT_51,
    StateEvent = {
      [1] = {
        NextStateId = 118003,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_146
    },
    StateId = 118002
  },
  [118003] = {
    EventsCurrentState = T.RT_149,
    StateEvent = {
      [1] = T.RT_150,
      [2] = T.RT_146,
      [3] = T.RT_145,
      [4] = T.RT_147
    },
    StateId = 118003
  },
  [118004] = {
    EventsCurrentState = T.RT_36,
    StateEvent = T.RT_151,
    StateId = 118004
  },
  [118005] = {
    EventsCurrentState = T.RT_149,
    StateEvent = T.RT_151,
    StateId = 118005
  },
  [118010] = {
    EventsCurrentState = T.RT_51,
    StateEvent = {
      [1] = T.RT_152,
      [2] = T.RT_153
    },
    StateId = 118010
  },
  [118011] = {
    EventsCurrentState = T.RT_51,
    StateEvent = {
      [1] = {
        NextStateId = 118012,
        TypeNextState = T.RT_3
      },
      [2] = T.RT_154,
      [3] = T.RT_153
    },
    StateId = 118011
  },
  [118012] = {
    EventsCurrentState = T.RT_155,
    StateEvent = T.RT_157,
    StateId = 118012
  },
  [118013] = {
    EventsCurrentState = T.RT_51,
    StateEvent = {
      [1] = {
        NextStateId = 118014,
        TypeNextState = T.RT_3
      },
      [2] = T.RT_154,
      [3] = T.RT_152
    },
    StateId = 118013
  },
  [118014] = {
    EventsCurrentState = T.RT_155,
    StateEvent = T.RT_157,
    StateId = 118014
  },
  [118015] = {
    EventsCurrentState = T.RT_149,
    StateId = 118015
  },
  [118016] = {
    EventsCurrentState = T.RT_44,
    StateEvent = {
      [1] = {
        NextStateId = 118017,
        TypeNextState = T.RT_14
      }
    },
    StateId = 118016
  },
  [118017] = {
    EventsCurrentState = T.RT_36,
    StateEvent = {
      [1] = {
        NextStateId = 118016,
        TypeNextState = T.RT_4
      }
    },
    StateId = 118017
  },
  [118018] = {
    StateEvent = {
      [1] = {
        NextStateId = 118019,
        TypeNextState = T.RT_4
      }
    },
    StateId = 118018
  },
  [118019] = {
    StateEvent = {
      [1] = {
        NextStateId = 118018,
        TypeNextState = T.RT_4
      },
      [2] = {
        NextStateId = 118020,
        TypeNextState = T.RT_4
      },
      [3] = T.RT_158
    },
    StateId = 118019
  },
  [118020] = {
    StateEvent = {
      [1] = T.RT_158
    },
    StateId = 118020
  },
  [118021] = {
    StateEvent = {
      [1] = {
        NextStateId = 118022,
        TypeNextState = T.RT_4
      }
    },
    StateId = 118021
  },
  [118022] = {
    StateEvent = {
      [1] = {
        NextStateId = 1180221,
        TypeNextState = T.RT_4
      }
    },
    StateId = 118022
  },
  [118023] = {
    EventsCurrentState = T.RT_160,
    StateEvent = {
      [1] = {
        NextStateId = 118024,
        TypeNextState = T.RT_4
      }
    },
    StateId = 118023
  },
  [118024] = {
    EventsCurrentState = T.RT_162,
    StateEvent = {
      [1] = {
        EventsNextState = {
          T.RT_163
        },
        NextStateId = 118025,
        TypeNextState = T.RT_4
      }
    },
    StateId = 118024
  },
  [118025] = {
    EventsCurrentState = T.RT_165,
    StateId = 118025
  },
  [118026] = {
    EventsCurrentState = T.RT_51,
    StateEvent = {
      [1] = {
        NextStateId = 118010,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_152
    },
    StateId = 118026
  },
  [370050] = {
    StateEvent = {
      [1] = {
        NextStateId = 370051,
        TypeNextState = T.RT_4
      }
    },
    StateId = 370050
  },
  [370051] = {
    EventsCurrentState = T.RT_357,
    StateEvent = {
      [1] = {
        NextStateId = 370052,
        TypeNextState = T.RT_3
      }
    },
    StateId = 370051
  },
  [370052] = {
    EventsCurrentState = T.RT_361,
    StateEvent = {
      [1] = {
        NextStateId = 370053,
        TypeNextState = T.RT_10
      }
    },
    StateId = 370052
  },
  [370053] = {StateId = 370053},
  [380041] = {
    StateEvent = {
      [1] = {
        NextStateId = 380042,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_362
    },
    StateId = 380041
  },
  [380042] = {
    StateEvent = {
      [1] = T.RT_362
    },
    StateId = 380042
  },
  [380043] = {
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_170,
        NextStateId = 380044,
        TypeNextState = T.RT_4
      }
    },
    StateId = 380043
  },
  [380044] = {StateId = 380044},
  [380051] = {
    StateEvent = {
      [1] = {
        NextStateId = 380052,
        TypeNextState = T.RT_4
      }
    },
    StateId = 380051
  },
  [380052] = {StateId = 380052},
  [390011] = {
    EventsCurrentState = T.RT_172,
    StateId = 390011
  },
  [390012] = {
    EventsCurrentState = T.RT_171,
    StateEvent = {
      [1] = {
        NextStateId = 390011,
        TypeNextState = T.RT_364
      }
    },
    StateId = 390012
  },
  [390060] = {
    EventsCurrentState = T.RT_372,
    StateEvent = {
      [1] = {
        NextStateId = 390061,
        TypeNextState = T.RT_4
      }
    },
    StateId = 390060
  },
  [390061] = {
    EventsCurrentState = T.RT_373,
    StateId = 390061
  },
  [492061] = {
    StateEvent = {
      [1] = {
        NextStateId = 492062,
        TypeNextState = T.RT_4
      }
    },
    StateId = 492061
  },
  [492062] = {
    EventsCurrentState = T.RT_165,
    StateId = 492062
  },
  [493011] = {
    EventsCurrentState = T.RT_477,
    StateEvent = {
      [1] = {
        NextStateId = 493012,
        TypeNextState = T.RT_4
      }
    },
    StateId = 493011
  },
  [493012] = {
    EventsCurrentState = T.RT_36,
    StateEvent = {
      [1] = {
        NextStateId = 493013,
        TypeNextState = {Param = 3.5, Type = "Time"}
      }
    },
    StateId = 493012
  },
  [493013] = {
    EventsCurrentState = T.RT_478,
    StateId = 493013
  },
  [493021] = {
    EventsCurrentState = T.RT_477,
    StateEvent = {
      [1] = {
        NextStateId = 493022,
        TypeNextState = T.RT_4
      }
    },
    StateId = 493021
  },
  [493022] = {
    EventsCurrentState = T.RT_36,
    StateEvent = {
      [1] = {
        NextStateId = 493023,
        TypeNextState = T.RT_25
      }
    },
    StateId = 493022
  },
  [493023] = {
    EventsCurrentState = T.RT_478,
    StateId = 493023
  },
  [493031] = {
    EventsCurrentState = T.RT_477,
    StateEvent = {
      [1] = {
        NextStateId = 493032,
        TypeNextState = T.RT_25
      }
    },
    StateId = 493031
  },
  [493032] = {
    EventsCurrentState = T.RT_36,
    StateEvent = {
      [1] = {
        NextStateId = 493033,
        TypeNextState = T.RT_25
      }
    },
    StateId = 493032
  },
  [493033] = {
    EventsCurrentState = T.RT_478,
    StateId = 493033
  },
  [494000] = {
    EventsCurrentState = {
      T.RT_479
    },
    StateEvent = T.RT_481,
    StateId = 494000
  },
  [494001] = {
    EventsCurrentState = T.RT_2,
    StateEvent = {
      [1] = {
        NextStateId = 494002,
        TypeNextState = T.RT_3
      }
    },
    StateId = 494001
  },
  [494002] = {
    EventsCurrentState = T.RT_482,
    StateEvent = T.RT_481,
    StateId = 494002
  },
  [494003] = {
    EventsCurrentState = {
      T.RT_1,
      T.RT_479
    },
    StateEvent = {
      [1] = {
        NextStateId = 494004,
        TypeNextState = T.RT_3
      }
    },
    StateId = 494003
  },
  [494004] = {
    EventsCurrentState = T.RT_482,
    StateEvent = {
      [1] = {
        NextStateId = 494003,
        TypeNextState = T.RT_4
      }
    },
    StateId = 494004
  },
  [495000] = {
    StateEvent = {
      [1] = {
        NextStateId = 495001,
        TypeNextState = T.RT_4
      }
    },
    StateId = 495000
  },
  [495001] = {
    StateEvent = {
      [1] = {
        NextStateId = 495002,
        TypeNextState = T.RT_3
      },
      [2] = T.RT_483
    },
    StateId = 495001
  },
  [495002] = {
    EventsCurrentState = T.RT_92,
    StateEvent = {
      [1] = {
        NextStateId = 495003,
        TypeNextState = T.RT_8
      },
      [2] = {
        NextStateId = 495001,
        TypeNextState = T.RT_7
      }
    },
    StateId = 495002
  },
  [495003] = {
    EventsCurrentState = T.RT_90,
    StateEvent = {
      [1] = {
        NextStateId = 495004,
        TypeNextState = T.RT_48
      }
    },
    StateId = 495003
  },
  [495004] = {
    StateEvent = {
      [1] = T.RT_483
    },
    StateId = 495004
  },
  [495030] = {
    StateEvent = {
      [1] = {
        NextStateId = 495031,
        TypeNextState = T.RT_4
      }
    },
    StateId = 495030
  },
  [495031] = {
    StateEvent = {
      [1] = {
        NextStateId = 495032,
        TypeNextState = T.RT_3
      },
      [2] = T.RT_484
    },
    StateId = 495031
  },
  [495032] = {
    EventsCurrentState = T.RT_92,
    StateEvent = {
      [1] = {
        NextStateId = 495033,
        TypeNextState = T.RT_8
      },
      [2] = {
        NextStateId = 495031,
        TypeNextState = T.RT_7
      }
    },
    StateId = 495032
  },
  [495033] = {
    StateEvent = {
      [1] = T.RT_484
    },
    StateId = 495033
  },
  [496001] = {
    EventsCurrentState = T.RT_171,
    StateEvent = {
      [1] = {
        NextStateId = 496002,
        TypeNextState = T.RT_364
      }
    },
    StateId = 496001
  },
  [496002] = {
    EventsCurrentState = T.RT_172,
    StateEvent = {
      [1] = {
        NextStateId = 496003,
        TypeNextState = T.RT_4
      }
    },
    StateId = 496002
  },
  [496003] = {
    EventsCurrentState = T.RT_159,
    StateId = 496003
  },
  [496031] = {
    EventsCurrentState = T.RT_390,
    StateEvent = {
      [1] = {
        NextStateId = 496032,
        TypeNextState = {
          ActiveRange = 7000,
          Type = "DistanceActive"
        }
      }
    },
    StateId = 496031
  },
  [496032] = {
    EventsCurrentState = T.RT_392,
    StateEvent = {
      [1] = {
        NextStateId = 496031,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_391
    },
    StateId = 496032
  },
  [496033] = {
    EventsCurrentState = T.RT_390,
    StateId = 496033
  },
  [497010] = {
    EventsCurrentState = {
      T.RT_159,
      T.RT_166,
      T.RT_334
    },
    StateEvent = {
      [1] = {
        NextStateId = 497011,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_485
    },
    StateId = 497010
  },
  [497011] = {
    EventsCurrentState = {
      T.RT_161,
      T.RT_206,
      T.RT_336
    },
    StateEvent = T.RT_487,
    StateId = 497011
  },
  [497012] = {
    EventsCurrentState = T.RT_92,
    StateEvent = {
      [1] = {
        NextStateId = 497013,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_485
    },
    StateId = 497012
  },
  [497013] = {
    StateEvent = T.RT_487,
    StateId = 497013
  },
  [497014] = {
    EventsCurrentState = {
      T.RT_161,
      T.RT_206,
      T.RT_334
    },
    StateEvent = {
      [1] = T.RT_488,
      [2] = T.RT_489
    },
    StateId = 497014
  },
  [497015] = {
    EventsCurrentState = {
      T.RT_17,
      T.RT_334
    },
    StateEvent = {
      [1] = T.RT_489
    },
    StateId = 497015
  },
  [497016] = {
    StateEvent = {
      [1] = T.RT_488
    },
    StateId = 497016
  },
  [520110] = {
    StateEvent = {
      [1] = {
        NextStateId = 521011,
        TypeNextState = T.RT_4
      }
    },
    StateId = 520110
  },
  [520111] = {
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_497,
        NextStateId = 521012,
        TypeNextState = T.RT_14
      },
      [2] = {
        EventsNextState = T.RT_497,
        NextStateId = 521010,
        TypeNextState = T.RT_4
      }
    },
    StateId = 520111
  },
  [520112] = {
    EventsCurrentState = {
      {
        EffectId = 212,
        Function = "PlayFX",
        Tag = "Trap2"
      }
    },
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_498,
        NextStateId = 521011,
        TypeNextState = T.RT_175
      },
      [2] = {
        EventsNextState = T.RT_498,
        NextStateId = 521010,
        TypeNextState = T.RT_4
      }
    },
    StateId = 520112
  },
  [591010] = {
    StateEvent = {
      [1] = T.RT_518
    },
    StateId = 591010
  },
  [591011] = {
    StateEvent = {
      [1] = T.RT_519
    },
    StateId = 591011
  },
  [591012] = {
    StateEvent = {
      [1] = {
        NextStateId = 591013,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_520
    },
    StateId = 591012
  },
  [591013] = {
    StateEvent = {
      [1] = T.RT_520
    },
    StateId = 591013
  },
  [591014] = {
    StateEvent = {
      [1] = T.RT_518,
      [2] = T.RT_519
    },
    StateId = 591014
  },
  [591020] = {
    StateEvent = {
      [1] = T.RT_521
    },
    StateId = 591020
  },
  [591021] = {
    StateEvent = {
      [1] = T.RT_522,
      [2] = {
        NextStateId = 591022,
        TypeNextState = T.RT_4
      }
    },
    StateId = 591021
  },
  [591022] = {
    StateEvent = {
      [1] = T.RT_522,
      [2] = T.RT_521
    },
    StateId = 591022
  },
  [592010] = {
    StateEvent = {
      [1] = T.RT_523
    },
    StateId = 592010
  },
  [592011] = {
    StateEvent = {
      [1] = T.RT_524
    },
    StateId = 592011
  },
  [592012] = {
    StateEvent = {
      [1] = {
        NextStateId = 592013,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_525
    },
    StateId = 592012
  },
  [592013] = {
    StateEvent = {
      [1] = T.RT_525
    },
    StateId = 592013
  },
  [592014] = {
    StateEvent = {
      [1] = T.RT_523,
      [2] = T.RT_524
    },
    StateId = 592014
  },
  [595010] = {
    StateEvent = {
      [1] = {
        NextStateId = 595011,
        TypeNextState = T.RT_4
      },
      [2] = {
        NextStateId = 595012,
        TypeNextState = T.RT_4
      }
    },
    StateId = 595010
  },
  [595011] = {
    StateEvent = {
      [1] = T.RT_526,
      [2] = T.RT_527
    },
    StateId = 595011
  },
  [595012] = {
    StateEvent = {
      [1] = T.RT_527,
      [2] = T.RT_526
    },
    StateId = 595012
  },
  [595013] = {StateId = 595013},
  [595014] = {StateId = 595014},
  [596010] = {
    StateEvent = {
      [1] = {
        NextStateId = 596011,
        TypeNextState = T.RT_4
      },
      [2] = {
        NextStateId = 596012,
        TypeNextState = T.RT_4
      }
    },
    StateId = 596010
  },
  [596011] = {StateId = 596011},
  [596012] = {
    StateEvent = {
      [1] = {
        NextStateId = 596013,
        TypeNextState = T.RT_4
      }
    },
    StateId = 596012
  },
  [596013] = {
    StateEvent = {
      [1] = {
        NextStateId = 596014,
        TypeNextState = T.RT_4
      }
    },
    StateId = 596013
  },
  [596014] = {StateId = 596014},
  [600110] = {
    EventsCurrentState = T.RT_357,
    StateEvent = {
      [1] = {
        NextStateId = 600111,
        TypeNextState = T.RT_3
      }
    },
    StateId = 600110
  },
  [600111] = {
    EventsCurrentState = T.RT_361,
    StateEvent = {
      [1] = {
        NextStateId = 600112,
        TypeNextState = T.RT_10
      }
    },
    StateId = 600111
  },
  [600112] = {StateId = 600112},
  [610010] = {
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_534,
        NextStateId = 610011,
        TypeNextState = T.RT_3
      }
    },
    StateId = 610010
  },
  [610011] = {
    EventsCurrentState = T.RT_536,
    StateId = 610011
  },
  [610012] = {
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_538,
        NextStateId = 610013,
        TypeNextState = T.RT_4
      },
      [2] = {
        EventsNextState = T.RT_538,
        NextStateId = 610014,
        TypeNextState = T.RT_4
      }
    },
    StateId = 610012
  },
  [610013] = {
    EventsCurrentState = T.RT_540,
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_170,
        NextStateId = 610015,
        TypeNextState = T.RT_541
      }
    },
    StateId = 610013
  },
  [610014] = {
    EventsCurrentState = {
      {
        EffectId = 900030,
        Function = "PlayFX",
        Tag = "Star"
      },
      T.RT_535
    },
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_170,
        NextStateId = 610015,
        TypeNextState = {
          InteractiveId = 91511,
          Type = "Interactive"
        }
      }
    },
    StateId = 610014
  },
  [610015] = {
    EventsCurrentState = T.RT_543,
    StateId = 610015
  },
  [610016] = {
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_170,
        NextStateId = 610017,
        TypeNextState = T.RT_3
      }
    },
    StateId = 610016
  },
  [610017] = {
    EventsCurrentState = {
      T.RT_17,
      T.RT_114,
      T.RT_535
    },
    StateId = 610017
  },
  [610018] = {
    StateEvent = {
      [1] = {
        EventsNextState = {
          T.RT_169,
          {
            Function = "CreateSpecialMonster",
            RuleId = 3
          }
        },
        NextStateId = 610019,
        TypeNextState = T.RT_3
      }
    },
    StateId = 610018
  },
  [610019] = {
    EventsCurrentState = {
      T.RT_17,
      {Function = "StopFX", Tag = "Body"},
      T.RT_164
    },
    StateId = 610019
  },
  [610020] = {
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_544,
        NextStateId = 610021,
        TypeNextState = T.RT_4
      },
      [2] = {
        EventsNextState = T.RT_544,
        NextStateId = 610022,
        TypeNextState = T.RT_4
      }
    },
    StateId = 610020
  },
  [610021] = {
    EventsCurrentState = T.RT_546,
    StateEvent = T.RT_549,
    StateId = 610021
  },
  [610022] = {
    EventsCurrentState = T.RT_546,
    StateEvent = T.RT_549,
    StateId = 610022
  },
  [610023] = {
    EventsCurrentState = T.RT_543,
    StateId = 610023
  },
  [610024] = {
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_551,
        NextStateId = 610025,
        TypeNextState = T.RT_4
      }
    },
    StateId = 610024
  },
  [610025] = {
    EventsCurrentState = T.RT_552,
    StateId = 610025
  },
  [610026] = {
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_551,
        NextStateId = 610027,
        TypeNextState = T.RT_4
      }
    },
    StateId = 610026
  },
  [610027] = {
    EventsCurrentState = T.RT_552,
    StateId = 610027
  },
  [610028] = {
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_170,
        NextStateId = 610029,
        TypeNextState = T.RT_4
      }
    },
    StateId = 610028
  },
  [610029] = {
    EventsCurrentState = T.RT_165,
    StateId = 610029
  },
  [610030] = {
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_170,
        NextStateId = 610031,
        TypeNextState = T.RT_3
      }
    },
    StateId = 610030
  },
  [610031] = {
    EventsCurrentState = T.RT_536,
    StateId = 610031
  },
  [610032] = {
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_170,
        NextStateId = 610033,
        TypeNextState = T.RT_3
      }
    },
    StateId = 610032
  },
  [610033] = {
    EventsCurrentState = T.RT_536,
    StateId = 610033
  },
  [610035] = {
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_534,
        NextStateId = 610036,
        TypeNextState = T.RT_4
      }
    },
    StateId = 610035
  },
  [610036] = {
    EventsCurrentState = T.RT_552,
    StateId = 610036
  },
  [610040] = {
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_170,
        NextStateId = 610041,
        TypeNextState = T.RT_3
      }
    },
    StateId = 610040
  },
  [610041] = {
    EventsCurrentState = {
      T.RT_17,
      T.RT_535
    },
    StateId = 610041
  },
  [610042] = {
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_538,
        NextStateId = 610043,
        TypeNextState = T.RT_4
      }
    },
    StateId = 610042
  },
  [610043] = {
    EventsCurrentState = T.RT_540,
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_170,
        NextStateId = 610044,
        TypeNextState = T.RT_541
      }
    },
    StateId = 610043
  },
  [610044] = {
    EventsCurrentState = {
      T.RT_17,
      T.RT_542
    },
    StateId = 610044
  },
  [701000] = {
    EventsCurrentState = T.RT_127,
    StateEvent = {
      [1] = {
        NextStateId = 701001,
        TypeNextState = T.RT_4
      }
    },
    StateId = 701000
  },
  [701001] = {
    EventsCurrentState = T.RT_2,
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_170,
        NextStateId = 701002,
        TypeNextState = T.RT_3
      }
    },
    StateId = 701001
  },
  [701002] = {
    EventsCurrentState = T.RT_92,
    StateEvent = {
      [1] = {
        NextStateId = 701003,
        TypeNextState = T.RT_10
      }
    },
    StateId = 701002
  },
  [701003] = {StateId = 701003},
  [701004] = {
    EventsCurrentState = T.RT_2,
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_170,
        NextStateId = 701002,
        TypeNextState = T.RT_4
      }
    },
    StateId = 701004
  },
  [701030] = {
    EventsCurrentState = T.RT_127,
    StateEvent = {
      [1] = {
        NextStateId = 701031,
        TypeNextState = T.RT_4
      },
      [2] = {
        NextStateId = 701032,
        TypeNextState = T.RT_4
      }
    },
    StateId = 701030
  },
  [701031] = {
    EventsCurrentState = {
      T.RT_1,
      {
        EffectId = 211,
        Function = "PlayFX",
        Tag = "Loop"
      }
    },
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_170,
        NextStateId = 701032,
        TypeNextState = T.RT_3
      }
    },
    StateId = 701031
  },
  [701032] = {
    EventsCurrentState = {
      T.RT_17,
      {Function = "StopFX", Tag = "Loop"}
    },
    StateEvent = {
      [1] = {
        NextStateId = 701033,
        TypeNextState = T.RT_10
      }
    },
    StateId = 701032
  },
  [701033] = {StateId = 701033},
  [701059] = {
    StateEvent = {
      [1] = {
        NextStateId = 701060,
        TypeNextState = T.RT_3
      }
    },
    StateId = 701059
  },
  [701060] = {
    EventsCurrentState = T.RT_556,
    StateEvent = T.RT_558,
    StateId = 701060
  },
  [701061] = {
    EventsCurrentState = T.RT_560,
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_170,
        NextStateId = 701062,
        TypeNextState = T.RT_561
      }
    },
    StateId = 701061
  },
  [701062] = {
    EventsCurrentState = T.RT_92,
    StateEvent = {
      [1] = {
        NextStateId = 701063,
        TypeNextState = T.RT_10
      }
    },
    StateId = 701062
  },
  [701063] = {StateId = 701063},
  [701100] = {
    EventsCurrentState = T.RT_2,
    StateEvent = {
      [1] = {
        NextStateId = 701101,
        TypeNextState = T.RT_4
      }
    },
    StateId = 701100
  },
  [701101] = {
    EventsCurrentState = T.RT_562,
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_170,
        NextStateId = 701102,
        TypeNextState = {
          InteractiveId = 70002,
          Type = "Interactive"
        }
      }
    },
    StateId = 701101
  },
  [701102] = {
    EventsCurrentState = T.RT_92,
    StateEvent = {
      [1] = {
        NextStateId = 701103,
        TypeNextState = T.RT_10
      }
    },
    StateId = 701102
  },
  [701103] = {StateId = 701103},
  [701130] = {
    EventsCurrentState = T.RT_2,
    StateEvent = {
      [1] = {
        NextStateId = 701131,
        TypeNextState = T.RT_4
      }
    },
    StateId = 701130
  },
  [701131] = {
    EventsCurrentState = T.RT_562,
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_170,
        NextStateId = 701132,
        TypeNextState = {
          InteractiveId = 70003,
          Type = "Interactive"
        }
      }
    },
    StateId = 701131
  },
  [701132] = {
    EventsCurrentState = T.RT_92,
    StateEvent = {
      [1] = {
        NextStateId = 701133,
        TypeNextState = T.RT_10
      }
    },
    StateId = 701132
  },
  [701133] = {StateId = 701133},
  [701300] = {
    EventsCurrentState = {
      {
        ColorLogoMul = 1.5,
        Function = "ChangeFX",
        PositionMove = 0,
        Tag = "Niagara"
      }
    },
    StateEvent = {
      [1] = {
        NextStateId = 701301,
        TypeNextState = T.RT_364
      }
    },
    StateId = 701300
  },
  [701301] = {
    EventsCurrentState = {
      {
        ColorLogoMul = 10,
        Function = "ChangeFX",
        PositionMove = 1,
        Tag = "Niagara"
      }
    },
    StateEvent = {
      [1] = {
        NextStateId = 701302,
        TypeNextState = T.RT_3
      },
      [2] = {
        NextStateId = 701300,
        TypeNextState = T.RT_442
      }
    },
    StateId = 701301
  },
  [701302] = {
    EventsCurrentState = T.RT_565,
    StateEvent = {
      [1] = {
        NextStateId = 701303,
        TypeNextState = T.RT_4
      }
    },
    StateId = 701302
  },
  [701303] = {
    EventsCurrentState = T.RT_569,
    StateEvent = {
      [1] = {
        NextStateId = 701304,
        TypeNextState = T.RT_43
      }
    },
    StateId = 701303
  },
  [701304] = {
    EventsCurrentState = T.RT_570,
    StateId = 701304
  },
  [701310] = {
    EventsCurrentState = {
      {
        EffectId = 201,
        Function = "PlayFX",
        Tag = "Trap"
      }
    },
    StateEvent = {
      [1] = {
        NextStateId = 701311,
        TypeNextState = T.RT_423
      }
    },
    StateId = 701310
  },
  [701311] = {
    EventsCurrentState = {
      {Function = "StopFX", Tag = "Trap"},
      {
        EffectId = 202,
        Function = "PlayFX",
        NotAttached = true,
        Tag = "Die"
      },
      T.RT_9
    },
    StateEvent = {
      [1] = {
        NextStateId = 701312,
        TypeNextState = T.RT_10
      }
    },
    StateId = 701311
  },
  [701312] = {
    EventsCurrentState = T.RT_482,
    StateId = 701312
  },
  [701400] = {
    EventsCurrentState = T.RT_2,
    StateEvent = {
      [1] = {
        EventsNextState = {
          T.RT_571
        },
        NextStateId = 701401,
        TypeNextState = {
          ActiveRange = 220,
          Type = "DistanceActive"
        }
      }
    },
    StateId = 701400
  },
  [701401] = {
    EventsCurrentState = T.RT_92,
    StateEvent = {
      [1] = {
        NextStateId = 701402,
        TypeNextState = T.RT_10
      }
    },
    StateId = 701401
  },
  [701402] = {
    EventsCurrentState = {
      T.RT_572
    },
    StateId = 701402
  },
  [702000] = {
    EventsCurrentState = T.RT_574,
    StateEvent = {
      [1] = {
        NextStateId = 702001,
        TypeNextState = T.RT_364
      }
    },
    StateId = 702000
  },
  [702001] = {
    EventsCurrentState = T.RT_576,
    StateEvent = {
      [1] = {
        NextStateId = 702002,
        TypeNextState = T.RT_3
      },
      [2] = {
        NextStateId = 702000,
        TypeNextState = T.RT_442
      }
    },
    StateId = 702001
  },
  [702002] = {
    EventsCurrentState = T.RT_565,
    StateEvent = {
      [1] = {
        NextStateId = 702003,
        TypeNextState = T.RT_4
      }
    },
    StateId = 702002
  },
  [702003] = {
    EventsCurrentState = T.RT_569,
    StateEvent = {
      [1] = {
        NextStateId = 702004,
        TypeNextState = T.RT_43
      }
    },
    StateId = 702003
  },
  [702004] = {
    EventsCurrentState = T.RT_570,
    StateId = 702004
  },
  [702020] = {
    EventsCurrentState = T.RT_574,
    StateEvent = {
      [1] = {
        NextStateId = 702021,
        TypeNextState = T.RT_364
      }
    },
    StateId = 702020
  },
  [702021] = {
    EventsCurrentState = T.RT_576,
    StateEvent = {
      [1] = {
        NextStateId = 702025,
        TypeNextState = T.RT_3
      },
      [2] = {
        NextStateId = 702020,
        TypeNextState = T.RT_442
      },
      [3] = T.RT_577
    },
    StateId = 702021
  },
  [702022] = {
    EventsCurrentState = {
      T.RT_17,
      {
        EffectId = 265,
        Function = "PlayFX",
        Tag = "Start"
      },
      T.RT_564
    },
    StateEvent = {
      [1] = {
        NextStateId = 702023,
        TypeNextState = T.RT_4
      }
    },
    StateId = 702022
  },
  [702023] = {
    EventsCurrentState = T.RT_569,
    StateEvent = {
      [1] = {
        NextStateId = 702024,
        TypeNextState = T.RT_43
      }
    },
    StateId = 702023
  },
  [702024] = {
    EventsCurrentState = T.RT_570,
    StateId = 702024
  },
  [702025] = {
    StateEvent = {
      [1] = {
        NextStateId = 702021,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_577
    },
    StateId = 702025
  },
  [702030] = {
    StateEvent = {
      [1] = {
        NextStateId = 702031,
        TypeNextState = T.RT_4
      }
    },
    StateId = 702030
  },
  [702031] = {
    StateEvent = {
      [1] = {
        NextStateId = 702032,
        TypeNextState = T.RT_10
      }
    },
    StateId = 702031
  },
  [702032] = {StateId = 702032},
  [702040] = {
    StateEvent = {
      [1] = {
        NextStateId = 702041,
        TypeNextState = T.RT_4
      }
    },
    StateId = 702040
  },
  [702041] = {
    StateEvent = {
      [1] = {
        NextStateId = 702040,
        TypeNextState = T.RT_4
      }
    },
    StateId = 702041
  },
  [703010] = {
    StateEvent = {
      [1] = {
        NextStateId = 703011,
        TypeNextState = T.RT_173
      },
      [2] = T.RT_578
    },
    StateId = 703010
  },
  [703011] = {
    EventsCurrentState = T.RT_92,
    StateEvent = {
      [1] = {
        NextStateId = 703010,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_578
    },
    StateId = 703011
  },
  [703012] = {StateId = 703012},
  [703020] = {
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_229,
        NextStateId = 703021,
        TypeNextState = T.RT_322
      },
      [2] = {
        EventsNextState = T.RT_232,
        NextStateId = 703027,
        TypeNextState = T.RT_323
      },
      [3] = T.RT_578
    },
    StateId = 703020
  },
  [703021] = {
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_229,
        NextStateId = 703022,
        TypeNextState = T.RT_322
      },
      [2] = {
        EventsNextState = T.RT_232,
        NextStateId = 703020,
        TypeNextState = T.RT_323
      },
      [3] = T.RT_578
    },
    StateId = 703021
  },
  [703022] = {
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_229,
        NextStateId = 703023,
        TypeNextState = T.RT_322
      },
      [2] = {
        EventsNextState = T.RT_232,
        NextStateId = 703021,
        TypeNextState = T.RT_323
      },
      [3] = T.RT_578
    },
    StateId = 703022
  },
  [703023] = {
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_229,
        NextStateId = 703024,
        TypeNextState = T.RT_322
      },
      [2] = {
        EventsNextState = T.RT_232,
        NextStateId = 703022,
        TypeNextState = T.RT_323
      },
      [3] = T.RT_578
    },
    StateId = 703023
  },
  [703024] = {
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_229,
        NextStateId = 703025,
        TypeNextState = T.RT_322
      },
      [2] = {
        EventsNextState = T.RT_232,
        NextStateId = 703023,
        TypeNextState = T.RT_323
      },
      [3] = T.RT_578
    },
    StateId = 703024
  },
  [703025] = {
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_229,
        NextStateId = 703026,
        TypeNextState = T.RT_322
      },
      [2] = {
        EventsNextState = T.RT_232,
        NextStateId = 703024,
        TypeNextState = T.RT_323
      },
      [3] = T.RT_578
    },
    StateId = 703025
  },
  [703026] = {
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_229,
        NextStateId = 703027,
        TypeNextState = T.RT_322
      },
      [2] = {
        EventsNextState = T.RT_232,
        NextStateId = 703025,
        TypeNextState = T.RT_323
      },
      [3] = T.RT_578
    },
    StateId = 703026
  },
  [703027] = {
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_229,
        NextStateId = 703020,
        TypeNextState = T.RT_322
      },
      [2] = {
        EventsNextState = T.RT_232,
        NextStateId = 703026,
        TypeNextState = T.RT_323
      },
      [3] = T.RT_578
    },
    StateId = 703027
  },
  [703030] = {
    StateEvent = {
      [1] = {
        NextStateId = 703031,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_578
    },
    StateId = 703030
  },
  [703031] = {
    StateEvent = {
      [1] = T.RT_578
    },
    StateId = 703031
  },
  [704000] = {
    StateEvent = {
      [1] = {
        NextStateId = 704001,
        TypeNextState = T.RT_3
      }
    },
    StateId = 704000
  },
  [704001] = {
    StateEvent = {
      [1] = {
        NextStateId = 704000,
        TypeNextState = T.RT_4
      }
    },
    StateId = 704001
  },
  [704010] = {
    StateEvent = {
      [1] = {
        NextStateId = 704011,
        TypeNextState = T.RT_4
      },
      [2] = {
        NextStateId = 704012,
        TypeNextState = T.RT_4
      }
    },
    StateId = 704010
  },
  [704011] = {
    EventsCurrentState = T.RT_579,
    StateEvent = {
      [1] = {
        NextStateId = 704012,
        TypeNextState = T.RT_3
      },
      [2] = T.RT_580
    },
    StateId = 704011
  },
  [704012] = {
    EventsCurrentState = T.RT_581,
    StateEvent = {
      [1] = {
        NextStateId = 704011,
        TypeNextState = T.RT_3
      },
      [2] = T.RT_580
    },
    StateId = 704012
  },
  [704020] = {
    EventsCurrentState = T.RT_581,
    StateEvent = {
      [1] = {
        NextStateId = 704021,
        TypeNextState = T.RT_4
      }
    },
    StateId = 704020
  },
  [704021] = {
    EventsCurrentState = T.RT_579,
    StateEvent = {
      [1] = {
        NextStateId = 704022,
        TypeNextState = T.RT_3
      },
      [2] = T.RT_582
    },
    StateId = 704021
  },
  [704022] = {
    EventsCurrentState = T.RT_581,
    StateEvent = {
      [2] = T.RT_582
    },
    StateId = 704022
  },
  [704030] = {
    StateEvent = {
      [1] = T.RT_583,
      [2] = T.RT_584,
      [3] = T.RT_585,
      [4] = T.RT_586
    },
    StateId = 704030
  },
  [704031] = {
    StateEvent = {
      [1] = T.RT_584,
      [2] = T.RT_587,
      [3] = {
        NextStateId = 7040311,
        TypeNextState = T.RT_4
      }
    },
    StateId = 704031
  },
  [704032] = {
    StateEvent = {
      [1] = T.RT_585,
      [2] = T.RT_587,
      [3] = {
        NextStateId = 7040321,
        TypeNextState = T.RT_4
      }
    },
    StateId = 704032
  },
  [704033] = {
    StateEvent = {
      [1] = T.RT_586,
      [2] = T.RT_587,
      [3] = {
        NextStateId = 7040331,
        TypeNextState = T.RT_4
      }
    },
    StateId = 704033
  },
  [704034] = {
    StateEvent = {
      [1] = T.RT_587,
      [2] = {
        NextStateId = 7040341,
        TypeNextState = T.RT_4
      },
      [3] = T.RT_585
    },
    StateId = 704034
  },
  [705010] = {
    EventsCurrentState = {
      T.RT_567,
      T.RT_588,
      {Function = "StopFX", Tag = "End"}
    },
    StateEvent = {
      [1] = {
        NextStateId = 705011,
        TypeNextState = T.RT_423
      }
    },
    StateId = 705010
  },
  [705011] = {
    EventsCurrentState = {
      {
        EffectId = 217,
        Function = "PlayFX",
        Tag = "Start"
      }
    },
    StateEvent = {
      [1] = {
        NextStateId = 705012,
        TypeNextState = {
          ActiveRange = 100,
          Type = "DistanceActive"
        }
      },
      [2] = {
        NextStateId = 705010,
        TypeNextState = T.RT_589
      }
    },
    StateId = 705011
  },
  [705012] = {
    EventsCurrentState = {
      {
        DeadTime = true,
        Function = "ChangeFX",
        Tag = "Start"
      },
      {
        EffectId = 219,
        Function = "PlayFX",
        Tag = "Die"
      },
      {
        EffectId = 218,
        Function = "PlayFX",
        Tag = "End"
      }
    },
    StateEvent = {
      [1] = {
        NextStateId = 705013,
        TypeNextState = T.RT_14
      },
      [2] = {
        NextStateId = 705010,
        TypeNextState = T.RT_227
      }
    },
    StateId = 705012
  },
  [705013] = {
    EventsCurrentState = {
      {
        DeadTime = true,
        Function = "ChangeFX",
        Tag = "End"
      },
      T.RT_567,
      T.RT_588
    },
    StateEvent = {
      [1] = {
        NextStateId = 705010,
        TypeNextState = T.RT_25
      }
    },
    StateId = 705013
  },
  [705030] = {
    EventsCurrentState = {
      T.RT_505,
      T.RT_455,
      T.RT_22
    },
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_507,
        NextStateId = 705031,
        TypeNextState = T.RT_3
      },
      [2] = {
        NextStateId = 705032,
        TypeNextState = T.RT_4
      }
    },
    StateId = 705030
  },
  [705031] = {
    EventsCurrentState = {
      T.RT_9,
      T.RT_450,
      T.RT_455,
      T.RT_456,
      T.RT_457,
      T.RT_13
    },
    StateEvent = T.RT_591,
    StateId = 705031
  },
  [705032] = {
    EventsCurrentState = {
      T.RT_9,
      T.RT_450,
      T.RT_456,
      T.RT_457,
      T.RT_13
    },
    StateEvent = T.RT_591,
    StateId = 705032
  },
  [705033] = {
    EventsCurrentState = {
      T.RT_505,
      T.RT_457,
      T.RT_455,
      T.RT_22
    },
    StateId = 705033
  },
  [705040] = {
    StateEvent = {
      [1] = {
        NextStateId = 701060,
        TypeNextState = {
          InteractiveId = 100017,
          Type = "Interactive"
        }
      },
      [2] = {
        NextStateId = 705041,
        TypeNextState = T.RT_4
      }
    },
    StateId = 705040
  },
  [705041] = {
    EventsCurrentState = T.RT_556,
    StateEvent = T.RT_558,
    StateId = 705041
  },
  [705050] = {
    StateEvent = {
      [1] = {
        NextStateId = 705051,
        TypeNextState = T.RT_4
      }
    },
    StateId = 705050
  },
  [705051] = {
    EventsCurrentState = {
      {
        Function = "PlayMontage",
        Mesh = "SkeletalMesh",
        MontagePath = "AnimMontage'/Game/Asset/Scene/common/InterProps/Animation/Com_Hay/Ani_Com_Hay02A_Shake_Montage.Ani_Com_Hay02A_Shake_Montage'"
      }
    },
    StateEvent = {
      [1] = {
        NextStateId = 705052,
        TypeNextState = T.RT_25
      }
    },
    StateId = 705051
  },
  [705052] = {
    StateEvent = {
      [1] = {
        NextStateId = 705050,
        TypeNextState = T.RT_25
      }
    },
    StateId = 705052
  },
  [705060] = {
    StateEvent = {
      [1] = {
        NextStateId = 705061,
        TypeNextState = T.RT_4
      }
    },
    StateId = 705060
  },
  [705061] = {
    StateEvent = {
      [1] = {
        NextStateId = 705062,
        TypeNextState = T.RT_4
      }
    },
    StateId = 705061
  },
  [705062] = {
    StateEvent = {
      [1] = {
        NextStateId = 705060,
        TypeNextState = T.RT_4
      }
    },
    StateId = 705062
  },
  [705070] = {
    StateEvent = {
      [1] = {
        NextStateId = 705071,
        TypeNextState = T.RT_3
      }
    },
    StateId = 705070
  },
  [705071] = {StateId = 705071},
  [705080] = {
    StateEvent = {
      [1] = {
        NextStateId = 705081,
        TypeNextState = T.RT_3
      }
    },
    StateId = 705080
  },
  [705081] = {
    StateEvent = {
      [1] = {
        NextStateId = 705082,
        TypeNextState = T.RT_4
      }
    },
    StateId = 705081
  },
  [705082] = {
    StateEvent = {
      [1] = {
        NextStateId = 705083,
        TypeNextState = T.RT_3
      }
    },
    StateId = 705082
  },
  [705083] = {StateId = 705083},
  [706000] = {
    StateEvent = {
      [1] = {
        NextStateId = 706001,
        TypeNextState = T.RT_14
      }
    },
    StateId = 706000
  },
  [706001] = {
    StateEvent = {
      [1] = {
        NextStateId = 706000,
        TypeNextState = T.RT_592
      }
    },
    StateId = 706001
  },
  [706010] = {
    StateEvent = {
      [1] = {
        NextStateId = 706011,
        TypeNextState = T.RT_95
      }
    },
    StateId = 706010
  },
  [706011] = {StateId = 706011},
  [706020] = {
    StateEvent = {
      [1] = {
        NextStateId = 706021,
        TypeNextState = T.RT_14
      }
    },
    StateId = 706020
  },
  [706021] = {
    EventsCurrentState = {
      {
        Function = "RemoveTag",
        Tag = "TrafficwayPan1"
      }
    },
    StateEvent = {
      [1] = {
        NextStateId = 706022,
        TypeNextState = T.RT_592
      }
    },
    StateId = 706021
  },
  [706022] = {
    EventsCurrentState = {
      {
        Function = "AddTag",
        Tag = "TrafficwayPan1",
        Time = 2
      }
    },
    StateEvent = {
      [1] = {
        NextStateId = 706020,
        TypeNextState = T.RT_333
      }
    },
    StateId = 706022
  },
  [706030] = {
    StateEvent = {
      [1] = {
        NextStateId = 706031,
        TypeNextState = T.RT_14
      }
    },
    StateId = 706030
  },
  [706031] = {StateId = 706031},
  [707030] = {
    StateEvent = {
      [1] = {
        NextStateId = 707031,
        TypeNextState = T.RT_4
      }
    },
    StateId = 707030
  },
  [707031] = {
    StateEvent = {
      [1] = {
        NextStateId = 707032,
        TypeNextState = T.RT_95
      }
    },
    StateId = 707031
  },
  [707032] = {
    StateEvent = {
      [1] = {
        NextStateId = 707033,
        TypeNextState = T.RT_48
      }
    },
    StateId = 707032
  },
  [707033] = {
    StateEvent = {
      [1] = {
        NextStateId = 707034,
        TypeNextState = T.RT_95
      }
    },
    StateId = 707033
  },
  [707034] = {
    StateEvent = {
      [1] = {
        NextStateId = 707035,
        TypeNextState = T.RT_48
      }
    },
    StateId = 707034
  },
  [707035] = {
    StateEvent = {
      [1] = {
        NextStateId = 707036,
        TypeNextState = T.RT_95
      }
    },
    StateId = 707035
  },
  [707036] = {
    StateEvent = {
      [1] = {
        NextStateId = 707037,
        TypeNextState = T.RT_43
      }
    },
    StateId = 707036
  },
  [707037] = {StateId = 707037},
  [707040] = {
    StateEvent = {
      [1] = {
        NextStateId = 707041,
        TypeNextState = T.RT_95
      }
    },
    StateId = 707040
  },
  [707041] = {
    StateEvent = {
      [1] = {
        NextStateId = 707042,
        TypeNextState = T.RT_43
      }
    },
    StateId = 707041
  },
  [707042] = {StateId = 707042},
  [707950] = {
    StateEvent = {
      [1] = {
        NextStateId = 707951,
        TypeNextState = T.RT_3
      }
    },
    StateId = 707950
  },
  [707951] = {StateId = 707951},
  [707960] = {
    StateEvent = {
      [1] = {
        NextStateId = 707961,
        TypeNextState = T.RT_3
      }
    },
    StateId = 707960
  },
  [707961] = {StateId = 707961},
  [707970] = {
    StateEvent = T.RT_594,
    StateId = 707970
  },
  [707980] = {
    EventsCurrentState = {
      {
        EffectId = 230,
        Function = "PlayFX",
        Tag = "fp"
      }
    },
    StateEvent = {
      [1] = {
        EventsNextState = {
          {
            EffectId = 232,
            Function = "PlayFX",
            Tag = "wind"
          }
        },
        NextStateId = 707981,
        TypeNextState = T.RT_3
      }
    },
    StateId = 707980
  },
  [707981] = {
    EventsCurrentState = {
      {Function = "StopFX", Tag = "fp"}
    },
    StateId = 707981
  },
  [707990] = {
    StateEvent = {
      [1] = {
        NextStateId = 707991,
        TypeNextState = T.RT_3
      }
    },
    StateId = 707990
  },
  [707991] = {
    EventsCurrentState = T.RT_596,
    StateEvent = {
      [1] = {
        NextStateId = 707992,
        TypeNextState = T.RT_43
      }
    },
    StateId = 707991
  },
  [707992] = {
    EventsCurrentState = {
      T.RT_597
    },
    StateId = 707992
  },
  [707993] = {
    StateEvent = {
      [1] = {
        NextStateId = 707990,
        TypeNextState = T.RT_4
      }
    },
    StateId = 707993
  },
  [708000] = {
    StateEvent = T.RT_594,
    StateId = 708000
  },
  [708001] = {
    StateEvent = {
      [1] = {
        NextStateId = 708002,
        TypeNextState = T.RT_43
      }
    },
    StateId = 708001
  },
  [708002] = {
    StateEvent = {
      [1] = {
        NextStateId = 708000,
        TypeNextState = T.RT_4
      }
    },
    StateId = 708002
  },
  [708100] = {
    StateEvent = {
      [1] = {
        NextStateId = 708101,
        TypeNextState = T.RT_3
      }
    },
    StateId = 708100
  },
  [708101] = {
    EventsCurrentState = T.RT_596,
    StateEvent = {
      [1] = {
        NextStateId = 708102,
        TypeNextState = T.RT_43
      }
    },
    StateId = 708101
  },
  [708102] = {
    EventsCurrentState = {
      T.RT_555,
      T.RT_597
    },
    StateEvent = {
      [1] = {
        NextStateId = 708103,
        TypeNextState = T.RT_4
      }
    },
    StateId = 708102
  },
  [708103] = {
    EventsCurrentState = T.RT_560,
    StateEvent = {
      [1] = {
        NextStateId = 708104,
        TypeNextState = T.RT_3
      }
    },
    StateId = 708103
  },
  [708104] = {
    EventsCurrentState = {
      T.RT_114,
      T.RT_555,
      T.RT_597
    },
    StateEvent = {
      [1] = {
        NextStateId = 708105,
        TypeNextState = T.RT_4
      }
    },
    StateId = 708104
  },
  [708105] = {
    EventsCurrentState = T.RT_560,
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_170,
        NextStateId = 708106,
        TypeNextState = T.RT_561
      }
    },
    StateId = 708105
  },
  [708106] = {
    EventsCurrentState = T.RT_92,
    StateEvent = {
      [1] = {
        NextStateId = 708107,
        TypeNextState = T.RT_10
      }
    },
    StateId = 708106
  },
  [708107] = {StateId = 708107},
  [710010] = {
    EventsCurrentState = {
      {
        EffectId = 261,
        Function = "PlayFX",
        Tag = "wyloop"
      }
    },
    StateEvent = {
      [1] = {
        NextStateId = 710011,
        TypeNextState = T.RT_3
      }
    },
    StateId = 710010
  },
  [710011] = {
    EventsCurrentState = T.RT_599,
    StateEvent = {
      [1] = {
        NextStateId = 710012,
        TypeNextState = T.RT_25
      }
    },
    StateId = 710011
  },
  [710012] = {
    EventsCurrentState = {
      T.RT_600
    },
    StateId = 710012
  },
  [710020] = {
    EventsCurrentState = {
      {
        EffectId = 262,
        Function = "PlayFX",
        Tag = "wyloop"
      }
    },
    StateEvent = {
      [1] = {
        NextStateId = 710021,
        TypeNextState = T.RT_3
      }
    },
    StateId = 710020
  },
  [710021] = {
    EventsCurrentState = T.RT_599,
    StateEvent = {
      [1] = {
        NextStateId = 710022,
        TypeNextState = T.RT_25
      }
    },
    StateId = 710021
  },
  [710022] = {
    EventsCurrentState = {
      T.RT_600,
      {
        EffectId = 263,
        Function = "PlayFX",
        Tag = "Sphere"
      },
      {
        EffectId = 263,
        Function = "PlayFX",
        Tag = "Start"
      }
    },
    StateEvent = {
      [1] = {
        NextStateId = 710023,
        TypeNextState = T.RT_4
      }
    },
    StateId = 710022
  },
  [710023] = {
    EventsCurrentState = {
      {
        DeadTime = true,
        Function = "ChangeFX",
        Tag = "Sphere"
      },
      T.RT_567
    },
    StateId = 710023
  },
  [710030] = {
    StateEvent = {
      [1] = {
        NextStateId = 710031,
        TypeNextState = T.RT_4
      }
    },
    StateId = 710030
  },
  [710031] = {
    StateEvent = {
      [1] = {
        NextStateId = 710032,
        TypeNextState = T.RT_423
      }
    },
    StateId = 710031
  },
  [710032] = {
    StateEvent = {
      [1] = {
        NextStateId = 710033,
        TypeNextState = T.RT_3
      },
      [2] = {
        NextStateId = 710031,
        TypeNextState = T.RT_589
      }
    },
    StateId = 710032
  },
  [710033] = {StateId = 710033},
  [711000] = {
    EventsCurrentState = {
      {
        EffectId = 234,
        Function = "PlayFX",
        Tag = "Loop01"
      }
    },
    StateEvent = {
      [1] = {
        NextStateId = 711001,
        TypeNextState = T.RT_3
      }
    },
    StateId = 711000
  },
  [711001] = {
    EventsCurrentState = {
      T.RT_17,
      {
        EffectId = 235,
        Function = "PlayFX",
        Tag = "Loop02"
      },
      {Function = "StopFX", Tag = "Loop01"}
    },
    StateEvent = {
      [1] = {
        NextStateId = 711002,
        TypeNextState = T.RT_4
      },
      [2] = {
        NextStateId = 711004,
        TypeNextState = T.RT_4
      }
    },
    StateId = 711001
  },
  [711002] = {
    EventsCurrentState = {
      {
        EffectId = 236,
        Function = "PlayFX",
        Tag = "Add"
      },
      {Function = "StopFX", Tag = "Loop02"}
    },
    StateEvent = {
      [1] = {
        NextStateId = 711003,
        TypeNextState = T.RT_4
      }
    },
    StateId = 711002
  },
  [711003] = {
    EventsCurrentState = {
      {
        EffectId = 237,
        Function = "PlayFX",
        Tag = "Destroy"
      },
      {Function = "StopFX", Tag = "Add"}
    },
    StateId = 711003
  },
  [711004] = {
    EventsCurrentState = {
      {
        DeadTime = true,
        Function = "ChangeFX",
        Tag = "Loop02"
      }
    },
    StateId = 711004
  },
  [711010] = {
    EventsCurrentState = T.RT_602,
    StateId = 711010
  },
  [711020] = {
    EventsCurrentState = T.RT_602,
    StateEvent = {
      [1] = {
        NextStateId = 711021,
        TypeNextState = T.RT_43
      }
    },
    StateId = 711020
  },
  [711021] = {
    EventsCurrentState = T.RT_165,
    StateId = 711021
  },
  [712010] = {
    StateEvent = {
      [1] = {
        NextStateId = 712011,
        TypeNextState = T.RT_173
      }
    },
    StateId = 712010
  },
  [712011] = {
    StateEvent = {
      [1] = {
        NextStateId = 712012,
        TypeNextState = T.RT_48
      }
    },
    StateId = 712011
  },
  [712012] = {
    StateEvent = {
      [1] = {
        NextStateId = 712013,
        TypeNextState = T.RT_173
      },
      [2] = T.RT_603
    },
    StateId = 712012
  },
  [712013] = {
    StateEvent = {
      [1] = {
        NextStateId = 712012,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_603
    },
    StateId = 712013
  },
  [712014] = {StateId = 712014},
  [780020] = {
    StateEvent = {
      [1] = {
        NextStateId = 780021,
        TypeNextState = T.RT_3
      }
    },
    StateId = 780020
  },
  [780021] = {
    EventsCurrentState = T.RT_90,
    StateId = 780021
  },
  [780030] = {
    EventsCurrentState = {
      T.RT_604,
      T.RT_22
    },
    StateEvent = {
      [1] = {
        NextStateId = 780031,
        TypeNextState = T.RT_4
      }
    },
    StateId = 780030
  },
  [780031] = {
    EventsCurrentState = {
      T.RT_604,
      T.RT_22,
      T.RT_102
    },
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_606,
        NextStateId = 780032,
        TypeNextState = T.RT_95
      }
    },
    StateId = 780031
  },
  [780032] = {
    EventsCurrentState = T.RT_608,
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_610,
        NextStateId = 780033,
        TypeNextState = T.RT_87
      }
    },
    StateId = 780032
  },
  [780033] = {
    EventsCurrentState = T.RT_611,
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_606,
        NextStateId = 780034,
        TypeNextState = T.RT_95
      }
    },
    StateId = 780033
  },
  [780034] = {
    EventsCurrentState = T.RT_608,
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_610,
        NextStateId = 780035,
        TypeNextState = T.RT_87
      }
    },
    StateId = 780034
  },
  [780035] = {
    EventsCurrentState = T.RT_611,
    StateEvent = {
      [1] = {
        EventsNextState = {
          T.RT_605,
          T.RT_452
        },
        NextStateId = 780036,
        TypeNextState = T.RT_95
      }
    },
    StateId = 780035
  },
  [780036] = {
    EventsCurrentState = {
      T.RT_9,
      T.RT_607,
      T.RT_456,
      T.RT_13
    },
    StateId = 780036
  },
  [780040] = {
    EventsCurrentState = {
      T.RT_505,
      T.RT_22
    },
    StateEvent = {
      [1] = {
        NextStateId = 780041,
        TypeNextState = T.RT_3
      }
    },
    StateId = 780040
  },
  [780041] = {
    EventsCurrentState = T.RT_56,
    StateEvent = {
      [1] = {
        NextStateId = 780040,
        TypeNextState = T.RT_7
      },
      [2] = {
        EventsNextState = T.RT_311,
        NextStateId = 780042,
        TypeNextState = T.RT_8
      }
    },
    StateId = 780041
  },
  [780042] = {
    EventsCurrentState = {
      T.RT_9,
      T.RT_450,
      T.RT_456,
      T.RT_13
    },
    StateId = 780042
  },
  [780050] = {
    StateEvent = {
      [1] = {
        NextStateId = 780051,
        TypeNextState = T.RT_95
      }
    },
    StateId = 780050
  },
  [780051] = {
    EventsCurrentState = T.RT_165,
    StateId = 780051
  },
  [780060] = {
    StateEvent = {
      [1] = {
        NextStateId = 780061,
        TypeNextState = T.RT_4
      }
    },
    StateId = 780060
  },
  [780061] = {
    StateEvent = {
      [1] = {
        NextStateId = 780060,
        TypeNextState = T.RT_4
      }
    },
    StateId = 780061
  },
  [780080] = {
    EventsCurrentState = T.RT_172,
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_529,
        NextStateId = 780081,
        TypeNextState = T.RT_398
      },
      [2] = {
        EventsNextState = T.RT_529,
        NextStateId = 780082,
        TypeNextState = T.RT_4
      }
    },
    StateId = 780080
  },
  [780081] = {
    EventsCurrentState = T.RT_171,
    StateEvent = T.RT_613,
    StateId = 780081
  },
  [780082] = {
    EventsCurrentState = T.RT_171,
    StateEvent = T.RT_613,
    StateId = 780082
  },
  [780090] = {
    EventsCurrentState = T.RT_615,
    StateEvent = {
      [1] = {
        NextStateId = 780091,
        TypeNextState = T.RT_4
      }
    },
    StateId = 780090
  },
  [780091] = {
    EventsCurrentState = T.RT_615,
    StateEvent = {
      [1] = {
        NextStateId = 780092,
        TypeNextState = T.RT_3
      },
      [2] = {
        NextStateId = 780090,
        TypeNextState = T.RT_4
      }
    },
    StateId = 780091
  },
  [780092] = {
    EventsCurrentState = T.RT_56,
    StateEvent = {
      [1] = {
        NextStateId = 780091,
        TypeNextState = T.RT_7
      },
      [2] = {
        EventsNextState = T.RT_311,
        NextStateId = 780093,
        TypeNextState = T.RT_8
      }
    },
    StateId = 780092
  },
  [780093] = {
    EventsCurrentState = {
      {
        Function = "PlayMontage",
        Mesh = "Mesh",
        MontagePath = "AnimMontage'/Game/AssetDesign/Item/MiniGame/Dyn_Minigame_Tanceqi.Dyn_Minigame_Tanceqi'",
        SectionName = "Loop"
      }
    },
    StateId = 780093
  },
  [780100] = {
    EventsCurrentState = T.RT_172,
    StateEvent = {
      [1] = {
        NextStateId = 780101,
        TypeNextState = T.RT_398
      },
      [2] = {
        NextStateId = 780102,
        TypeNextState = T.RT_4
      }
    },
    StateId = 780100
  },
  [780101] = {
    EventsCurrentState = T.RT_171,
    StateEvent = T.RT_617,
    StateId = 780101
  },
  [780102] = {
    EventsCurrentState = T.RT_171,
    StateEvent = T.RT_617,
    StateId = 780102
  },
  [780110] = {
    EventsCurrentState = {
      T.RT_114,
      T.RT_499,
      T.RT_313,
      T.RT_22,
      T.RT_9
    },
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_501,
        NextStateId = 780111,
        TypeNextState = T.RT_4
      }
    },
    StateId = 780110
  },
  [780111] = {
    EventsCurrentState = {
      T.RT_1,
      T.RT_307,
      T.RT_315,
      T.RT_308,
      T.RT_20,
      T.RT_102
    },
    StateEvent = {
      [1] = {
        NextStateId = 780112,
        TypeNextState = T.RT_3
      },
      [2] = {
        NextStateId = 780110,
        TypeNextState = T.RT_4
      }
    },
    StateId = 780111
  },
  [780112] = {
    EventsCurrentState = T.RT_56,
    StateEvent = {
      [1] = {
        NextStateId = 780111,
        TypeNextState = T.RT_7
      },
      [2] = {
        EventsNextState = T.RT_311,
        NextStateId = 780113,
        TypeNextState = T.RT_8
      }
    },
    StateId = 780112
  },
  [780113] = {
    EventsCurrentState = T.RT_511,
    StateId = 780113
  },
  [780130] = {
    EventsCurrentState = {
      T.RT_114,
      T.RT_22,
      T.RT_9
    },
    StateEvent = {
      [1] = {
        NextStateId = 780131,
        TypeNextState = T.RT_4
      }
    },
    StateId = 780130
  },
  [780131] = {
    EventsCurrentState = {
      T.RT_1,
      T.RT_20,
      T.RT_102
    },
    StateEvent = {
      [1] = {
        NextStateId = 780132,
        TypeNextState = T.RT_3
      },
      [2] = {
        NextStateId = 780130,
        TypeNextState = T.RT_4
      }
    },
    StateId = 780131
  },
  [780132] = {
    EventsCurrentState = T.RT_92,
    StateEvent = {
      [1] = {
        NextStateId = 780131,
        TypeNextState = T.RT_7
      },
      [2] = {
        NextStateId = 780133,
        TypeNextState = T.RT_8
      }
    },
    StateId = 780132
  },
  [780133] = {
    EventsCurrentState = T.RT_532,
    StateId = 780133
  },
  [780140] = {
    EventsCurrentState = T.RT_372,
    StateEvent = {
      [1] = {
        NextStateId = 780141,
        TypeNextState = T.RT_4
      }
    },
    StateId = 780140
  },
  [780141] = {
    EventsCurrentState = T.RT_373,
    StateId = 780141
  },
  [780150] = {
    EventsCurrentState = T.RT_171,
    StateEvent = {
      [1] = {
        NextStateId = 780151,
        TypeNextState = T.RT_4
      }
    },
    StateId = 780150
  },
  [780151] = {
    EventsCurrentState = T.RT_299,
    StateEvent = {
      [1] = {
        NextStateId = 780152,
        TypeNextState = T.RT_4
      }
    },
    StateId = 780151
  },
  [780152] = {
    EventsCurrentState = {
      T.RT_82,
      T.RT_11
    },
    StateId = 780152
  },
  [780160] = {
    EventsCurrentState = T.RT_298,
    StateEvent = {
      [1] = {
        NextStateId = 780161,
        TypeNextState = T.RT_367
      },
      [2] = {
        NextStateId = 780163,
        TypeNextState = T.RT_4
      }
    },
    StateId = 780160
  },
  [780161] = {
    EventsCurrentState = T.RT_299,
    StateEvent = T.RT_619,
    StateId = 780161
  },
  [780162] = {
    EventsCurrentState = T.RT_369,
    StateId = 780162
  },
  [780163] = {
    EventsCurrentState = T.RT_299,
    StateEvent = T.RT_619,
    StateId = 780163
  },
  [780210] = {
    StateEvent = {
      [1] = {
        NextStateId = 780211,
        TypeNextState = T.RT_3
      }
    },
    StateId = 780210
  },
  [780211] = {
    EventsCurrentState = T.RT_92,
    StateEvent = {
      [1] = {
        NextStateId = 780210,
        TypeNextState = T.RT_7
      },
      [2] = {
        EventsNextState = T.RT_311,
        NextStateId = 780212,
        TypeNextState = T.RT_8
      }
    },
    StateId = 780211
  },
  [780212] = {
    EventsCurrentState = T.RT_90,
    StateId = 780212
  },
  [780230] = {
    StateEvent = {
      [1] = {
        NextStateId = 780231,
        TypeNextState = T.RT_4
      }
    },
    StateId = 780230
  },
  [780231] = {
    StateEvent = {
      [1] = {
        NextStateId = 780230,
        TypeNextState = T.RT_4
      }
    },
    StateId = 780231
  },
  [780240] = {
    StateEvent = {
      [1] = {
        NextStateId = 780241,
        TypeNextState = T.RT_4
      }
    },
    StateId = 780240
  },
  [780241] = {
    StateEvent = {
      [1] = {
        NextStateId = 780240,
        TypeNextState = T.RT_4
      }
    },
    StateId = 780241
  },
  [780250] = {
    StateEvent = {
      [1] = {
        NextStateId = 780251,
        TypeNextState = T.RT_4
      }
    },
    StateId = 780250
  },
  [780251] = {
    StateEvent = {
      [1] = {
        NextStateId = 780250,
        TypeNextState = T.RT_4
      }
    },
    StateId = 780251
  },
  [780340] = {
    EventsCurrentState = T.RT_579,
    StateEvent = {
      [1] = {
        NextStateId = 780341,
        TypeNextState = T.RT_4
      }
    },
    StateId = 780340
  },
  [780341] = {
    EventsCurrentState = T.RT_581,
    StateEvent = {
      [1] = {
        NextStateId = 780342,
        TypeNextState = T.RT_10
      }
    },
    StateId = 780341
  },
  [780342] = {StateId = 780342},
  [780420] = {
    StateEvent = {
      [1] = {
        NextStateId = 780421,
        TypeNextState = T.RT_3
      }
    },
    StateId = 780420
  },
  [780421] = {
    EventsCurrentState = T.RT_90,
    StateEvent = {
      [1] = {
        NextStateId = 780420,
        TypeNextState = T.RT_10
      }
    },
    StateId = 780421
  },
  [780580] = {
    StateEvent = {
      [1] = {
        NextStateId = 780581,
        TypeNextState = T.RT_3
      }
    },
    StateId = 780580
  },
  [780581] = {
    EventsCurrentState = T.RT_90,
    StateEvent = {
      [1] = {
        NextStateId = 780580,
        TypeNextState = T.RT_10
      }
    },
    StateId = 780581
  },
  [780650] = {
    StateEvent = {
      [1] = {
        NextStateId = 780651,
        TypeNextState = T.RT_4
      }
    },
    StateId = 780650
  },
  [780651] = {
    StateEvent = {
      [1] = {
        NextStateId = 780652,
        TypeNextState = T.RT_3
      }
    },
    StateId = 780651
  },
  [780652] = {
    EventsCurrentState = T.RT_90,
    StateEvent = {
      [1] = {
        NextStateId = 780650,
        TypeNextState = T.RT_4
      }
    },
    StateId = 780652
  },
  [780670] = {
    StateEvent = {
      [1] = {
        NextStateId = 780671,
        TypeNextState = T.RT_3
      }
    },
    StateId = 780670
  },
  [780671] = {
    StateEvent = {
      [1] = {
        NextStateId = 780672,
        TypeNextState = T.RT_10
      }
    },
    StateId = 780671
  },
  [780672] = {
    EventsCurrentState = T.RT_165,
    StateId = 780672
  },
  [801130] = {
    EventsCurrentState = T.RT_171,
    StateEvent = {
      [1] = {
        NextStateId = 801131,
        TypeNextState = T.RT_3
      },
      [2] = {
        NextStateId = 801132,
        TypeNextState = T.RT_4
      }
    },
    StateId = 801130
  },
  [801131] = {
    EventsCurrentState = T.RT_172,
    StateEvent = {
      [1] = T.RT_620
    },
    StateId = 801131
  },
  [801132] = {
    EventsCurrentState = T.RT_171,
    StateEvent = {
      [1] = T.RT_620,
      [2] = {
        NextStateId = 801131,
        TypeNextState = {
          InteractiveId = 402,
          Type = "Interactive"
        }
      }
    },
    StateId = 801132
  },
  [801261] = {
    EventsCurrentState = T.RT_621,
    StateEvent = {
      [1] = {
        NextStateId = 801265,
        TypeNextState = T.RT_4
      },
      [2] = {
        NextStateId = 801263,
        TypeNextState = T.RT_95
      },
      [3] = {
        NextStateId = 801267,
        TypeNextState = T.RT_4
      },
      [4] = T.RT_622,
      [5] = T.RT_623
    },
    StateId = 801261
  },
  [801262] = {
    EventsCurrentState = T.RT_376,
    StateEvent = {
      [1] = {
        NextStateId = 801266,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_623
    },
    StateId = 801262
  },
  [801263] = {
    EventsCurrentState = T.RT_621,
    StateEvent = T.RT_626,
    StateId = 801263
  },
  [801264] = {
    EventsCurrentState = T.RT_621,
    StateEvent = {
      [1] = T.RT_628
    },
    StateId = 801264
  },
  [801265] = {
    EventsCurrentState = T.RT_621,
    StateEvent = T.RT_626,
    StateId = 801265
  },
  [801266] = {
    EventsCurrentState = T.RT_621,
    StateEvent = {
      [1] = T.RT_628,
      [2] = T.RT_623,
      [3] = T.RT_622
    },
    StateId = 801266
  },
  [801267] = {
    EventsCurrentState = T.RT_621,
    StateEvent = T.RT_630,
    StateId = 801267
  },
  [801268] = {
    EventsCurrentState = T.RT_621,
    StateEvent = T.RT_630,
    StateId = 801268
  },
  [801270] = {
    EventsCurrentState = T.RT_309,
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_311,
        NextStateId = 801271,
        TypeNextState = T.RT_3
      },
      [2] = T.RT_631
    },
    StateId = 801270
  },
  [801271] = {
    EventsCurrentState = T.RT_316,
    StateEvent = {
      [1] = T.RT_631,
      [2] = T.RT_632
    },
    StateId = 801271
  },
  [801272] = {
    EventsCurrentState = T.RT_449,
    StateEvent = {
      [1] = T.RT_632
    },
    StateId = 801272
  },
  [801280] = {
    StateEvent = {
      [1] = T.RT_633,
      [2] = T.RT_634
    },
    StateId = 801280
  },
  [801281] = {
    StateEvent = {
      [1] = {
        NextStateId = 801283,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_633,
      [3] = T.RT_635
    },
    StateId = 801281
  },
  [801282] = {
    StateEvent = {
      [1] = T.RT_634
    },
    StateId = 801282
  },
  [801283] = {
    StateEvent = {
      [1] = T.RT_635,
      [2] = T.RT_633
    },
    StateId = 801283
  },
  [801300] = {
    StateEvent = {
      [1] = T.RT_636
    },
    StateId = 801300
  },
  [801301] = {
    StateEvent = {
      [1] = {
        NextStateId = 801300,
        TypeNextState = T.RT_227
      },
      [2] = {
        NextStateId = 801302,
        TypeNextState = T.RT_4
      }
    },
    StateId = 801301
  },
  [801302] = {
    StateEvent = {
      [1] = {
        NextStateId = 801300,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_636
    },
    StateId = 801302
  },
  [802010] = {
    EventsCurrentState = T.RT_459,
    StateEvent = {
      [1] = {
        NextStateId = 802012,
        TypeNextState = T.RT_87
      }
    },
    StateId = 802010
  },
  [802011] = {
    EventsCurrentState = T.RT_466,
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_468,
        NextStateId = 802010,
        TypeNextState = T.RT_3
      }
    },
    StateId = 802011
  },
  [802012] = {
    EventsCurrentState = T.RT_449,
    StateEvent = {
      [1] = {
        NextStateId = 802011,
        TypeNextState = T.RT_224
      }
    },
    StateId = 802012
  },
  [809010] = {
    StateEvent = {
      [1] = {
        NextStateId = 809011,
        TypeNextState = T.RT_4
      }
    },
    StateId = 809010
  },
  [809011] = {
    StateEvent = {
      [1] = {
        NextStateId = 809010,
        TypeNextState = T.RT_4
      }
    },
    StateId = 809011
  },
  [809021] = {
    StateEvent = {
      [1] = {
        NextStateId = 809022,
        TypeNextState = T.RT_4
      },
      [2] = {
        NextStateId = 809023,
        TypeNextState = T.RT_4
      }
    },
    StateId = 809021
  },
  [809022] = {
    StateEvent = T.RT_638,
    StateId = 809022
  },
  [809023] = {
    StateEvent = T.RT_638,
    StateId = 809023
  },
  [810010] = {
    StateEvent = {
      [1] = {
        NextStateId = 810011,
        TypeNextState = T.RT_4
      },
      [2] = {
        NextStateId = 810012,
        TypeNextState = T.RT_4
      },
      [3] = {
        NextStateId = 810013,
        TypeNextState = T.RT_4
      }
    },
    StateId = 810010
  },
  [810011] = {
    StateEvent = T.RT_640,
    StateId = 810011
  },
  [810012] = {
    StateEvent = T.RT_640,
    StateId = 810012
  },
  [810013] = {
    StateEvent = T.RT_640,
    StateId = 810013
  },
  [900000] = {
    EventsCurrentState = T.RT_352,
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_6,
        NextStateId = 900001,
        TypeNextState = T.RT_3
      }
    },
    StateId = 900000
  },
  [900001] = {
    StateEvent = {
      [1] = {
        NextStateId = 900000,
        TypeNextState = T.RT_8
      }
    },
    StateId = 900001
  },
  [901000] = {
    StateEvent = {
      [1] = {
        EventsNextState = {
          T.RT_353,
          T.RT_571,
          {
            EffectId = 220,
            Function = "PlayFX",
            NeedFinish = false,
            Tag = "Niagara1"
          },
          {
            EffectId = 221,
            Function = "PlayFX",
            NeedFinish = false,
            Tag = "Niagara2"
          }
        },
        NextStateId = 901001,
        TypeNextState = T.RT_24
      }
    },
    StateId = 901000
  },
  [901001] = {
    EventsCurrentState = T.RT_92,
    StateEvent = {
      [1] = {
        NextStateId = 901002,
        TypeNextState = T.RT_10
      }
    },
    StateId = 901001
  },
  [901002] = {
    EventsCurrentState = {
      T.RT_114,
      {
        EffectId = 222,
        Function = "PlayFX",
        Tag = "A"
      },
      {
        EffectId = 223,
        Function = "PlayFX",
        Tag = "B"
      },
      T.RT_572,
      T.RT_252
    },
    StateId = 901002
  },
  [904001] = {
    EventsCurrentState = T.RT_372,
    StateEvent = T.RT_646,
    StateId = 904001
  },
  [904002] = {
    EventsCurrentState = T.RT_373,
    StateEvent = {
      [1] = T.RT_647,
      [2] = {
        NextStateId = 904003,
        TypeNextState = T.RT_4
      },
      [3] = {
        NextStateId = 904004,
        TypeNextState = T.RT_4
      }
    },
    StateId = 904002
  },
  [904003] = {
    EventsCurrentState = T.RT_372,
    StateEvent = {
      [1] = T.RT_647,
      [2] = T.RT_645
    },
    StateId = 904003
  },
  [904004] = {
    EventsCurrentState = T.RT_372,
    StateEvent = T.RT_646,
    StateId = 904004
  },
  [904312] = {
    StateEvent = {
      [1] = T.RT_650,
      [2] = T.RT_650
    },
    StateId = 904312
  },
  [904332] = {
    StateEvent = {
      [1] = T.RT_651,
      [2] = T.RT_651
    },
    StateId = 904332
  },
  [904352] = {
    StateEvent = {
      [1] = T.RT_652,
      [2] = T.RT_652
    },
    StateId = 904352
  },
  [904372] = {
    StateEvent = {
      [1] = T.RT_653,
      [2] = T.RT_653
    },
    StateId = 904372
  },
  [904392] = {
    StateEvent = {
      [1] = T.RT_654,
      [2] = T.RT_654
    },
    StateId = 904392
  },
  [920010] = {
    EventsCurrentState = T.RT_352,
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_6,
        NextStateId = 920011,
        TypeNextState = T.RT_3
      }
    },
    StateId = 920010
  },
  [920011] = {
    StateEvent = T.RT_656,
    StateId = 920011
  },
  [920012] = {
    EventsCurrentState = T.RT_352,
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_6,
        NextStateId = 920013,
        TypeNextState = T.RT_3
      }
    },
    StateId = 920012
  },
  [920013] = {
    StateEvent = T.RT_656,
    StateId = 920013
  },
  [950000] = {
    StateEvent = T.RT_658,
    StateId = 950000
  },
  [950001] = {
    StateEvent = {
      [1] = {
        NextStateId = 950002,
        TypeNextState = T.RT_4
      }
    },
    StateId = 950001
  },
  [950002] = {
    StateEvent = T.RT_658,
    StateId = 950002
  },
  [950020] = {
    StateEvent = {
      [1] = {
        NextStateId = 950021,
        TypeNextState = T.RT_4
      }
    },
    StateId = 950020
  },
  [950021] = {
    StateEvent = {
      [1] = {
        NextStateId = 950022,
        TypeNextState = T.RT_4
      }
    },
    StateId = 950021
  },
  [950022] = {
    StateEvent = {
      [1] = {
        NextStateId = 950020,
        TypeNextState = T.RT_4
      }
    },
    StateId = 950022
  },
  [1060400] = {
    EventsCurrentState = T.RT_26,
    StateEvent = {
      [1] = T.RT_27,
      [2] = T.RT_28
    },
    StateId = 1060400
  },
  [1060401] = {
    EventsCurrentState = T.RT_29,
    StateEvent = {
      [1] = T.RT_30,
      [2] = T.RT_28
    },
    StateId = 1060401
  },
  [1060402] = {
    EventsCurrentState = T.RT_31,
    StateEvent = {
      [1] = T.RT_30,
      [2] = T.RT_27
    },
    StateId = 1060402
  },
  [1060800] = {
    StateEvent = {
      [1] = T.RT_32,
      [2] = T.RT_33
    },
    StateId = 1060800
  },
  [1060801] = {
    StateEvent = {
      [1] = T.RT_34,
      [2] = T.RT_33
    },
    StateId = 1060801
  },
  [1060802] = {
    StateEvent = {
      [1] = T.RT_34,
      [2] = T.RT_32
    },
    StateId = 1060802
  },
  [1061000] = {
    StateEvent = {
      [1] = {
        NextStateId = 1061001,
        TypeNextState = T.RT_24
      }
    },
    StateId = 1061000
  },
  [1061001] = {
    StateEvent = {
      [1] = {
        NextStateId = 1061002,
        TypeNextState = {Param = 8, Type = "Time"}
      }
    },
    StateId = 1061001
  },
  [1061002] = {StateId = 1061002},
  [1061100] = {
    EventsCurrentState = T.RT_36,
    StateEvent = {
      [1] = T.RT_37,
      [2] = T.RT_38,
      [3] = T.RT_39,
      [4] = T.RT_40,
      [5] = T.RT_41
    },
    StateId = 1061100
  },
  [1061101] = {
    EventsCurrentState = T.RT_36,
    StateEvent = {
      [1] = T.RT_42,
      [2] = T.RT_38,
      [3] = T.RT_39,
      [4] = T.RT_40,
      [5] = T.RT_41
    },
    StateId = 1061101
  },
  [1061102] = {
    EventsCurrentState = T.RT_36,
    StateEvent = {
      [1] = T.RT_42,
      [2] = T.RT_37,
      [3] = T.RT_39,
      [4] = T.RT_40,
      [5] = T.RT_41
    },
    StateId = 1061102
  },
  [1061103] = {
    EventsCurrentState = T.RT_36,
    StateEvent = {
      [1] = T.RT_42,
      [2] = T.RT_37,
      [3] = T.RT_38,
      [4] = T.RT_40,
      [5] = T.RT_41
    },
    StateId = 1061103
  },
  [1061104] = {
    EventsCurrentState = T.RT_36,
    StateEvent = {
      [1] = T.RT_42,
      [2] = T.RT_37,
      [3] = T.RT_38,
      [4] = T.RT_39,
      [5] = T.RT_41
    },
    StateId = 1061104
  },
  [1061105] = {
    EventsCurrentState = T.RT_36,
    StateEvent = {
      [1] = {
        NextStateId = 1061106,
        TypeNextState = T.RT_43
      }
    },
    StateId = 1061105
  },
  [1061106] = {
    EventsCurrentState = T.RT_44,
    StateEvent = {
      [1] = T.RT_42
    },
    StateId = 1061106
  },
  [1061200] = {
    EventsCurrentState = T.RT_26,
    StateEvent = {
      [1] = T.RT_45
    },
    StateId = 1061200
  },
  [1061201] = {
    EventsCurrentState = T.RT_29,
    StateEvent = {
      [1] = {
        NextStateId = 1061202,
        TypeNextState = T.RT_46
      },
      [2] = T.RT_47
    },
    StateId = 1061201
  },
  [1061202] = {
    EventsCurrentState = T.RT_29,
    StateEvent = {
      [1] = {
        NextStateId = 1061203,
        TypeNextState = T.RT_48
      },
      [2] = T.RT_47
    },
    StateId = 1061202
  },
  [1061203] = {
    EventsCurrentState = T.RT_44,
    StateEvent = {
      [1] = {
        NextStateId = 1061204,
        TypeNextState = T.RT_49
      },
      [2] = T.RT_47,
      [3] = T.RT_47
    },
    StateId = 1061203
  },
  [1061204] = {
    StateEvent = {
      [1] = {
        NextStateId = 1061205,
        TypeNextState = T.RT_48
      },
      [2] = T.RT_47
    },
    StateId = 1061204
  },
  [1061205] = {
    StateEvent = {
      [1] = {
        NextStateId = 1061206,
        TypeNextState = {
          InteractiveId = 920,
          Type = "Interactive"
        }
      },
      [2] = T.RT_47
    },
    StateId = 1061205
  },
  [1061206] = {
    StateEvent = {
      [1] = {
        NextStateId = 1061207,
        TypeNextState = T.RT_48
      },
      [2] = T.RT_47
    },
    StateId = 1061206
  },
  [1061207] = {
    EventsCurrentState = T.RT_26,
    StateEvent = {
      [1] = T.RT_47,
      [2] = T.RT_45,
      [3] = {
        NextStateId = 1061203,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1061207
  },
  [1061210] = {
    EventsCurrentState = T.RT_50,
    StateId = 1061210
  },
  [1061211] = {
    EventsCurrentState = T.RT_29,
    StateEvent = {
      [1] = {
        NextStateId = 1061212,
        TypeNextState = T.RT_46
      }
    },
    StateId = 1061211
  },
  [1061212] = {
    EventsCurrentState = T.RT_29,
    StateEvent = {
      [1] = {
        NextStateId = 1061210,
        TypeNextState = T.RT_48
      }
    },
    StateId = 1061212
  },
  [1061220] = {
    EventsCurrentState = T.RT_26,
    StateEvent = {
      [1] = {
        NextStateId = 1061221,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1061220
  },
  [1061221] = {
    EventsCurrentState = T.RT_29,
    StateEvent = {
      [1] = {
        NextStateId = 1061210,
        TypeNextState = T.RT_4
      },
      [2] = {
        NextStateId = 1061222,
        TypeNextState = T.RT_46
      }
    },
    StateId = 1061221
  },
  [1061222] = {
    EventsCurrentState = T.RT_29,
    StateEvent = {
      [1] = {
        NextStateId = 1061223,
        TypeNextState = T.RT_48
      },
      [2] = {
        NextStateId = 1061220,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1061222
  },
  [1061223] = {
    EventsCurrentState = T.RT_44,
    StateEvent = {
      [1] = {
        NextStateId = 1061224,
        TypeNextState = T.RT_49
      }
    },
    StateId = 1061223
  },
  [1061224] = {
    EventsCurrentState = T.RT_51,
    StateId = 1061224
  },
  [1061230] = {
    EventsCurrentState = T.RT_26,
    StateEvent = {
      [1] = T.RT_52,
      [2] = T.RT_53
    },
    StateId = 1061230
  },
  [1061231] = {
    EventsCurrentState = T.RT_29,
    StateEvent = {
      [1] = T.RT_53,
      [2] = T.RT_54
    },
    StateId = 1061231
  },
  [1061232] = {
    EventsCurrentState = T.RT_44,
    StateEvent = {
      [1] = T.RT_54,
      [2] = T.RT_52
    },
    StateId = 1061232
  },
  [1061240] = {
    EventsCurrentState = T.RT_29,
    StateEvent = {
      [1] = {
        NextStateId = 1061241,
        TypeNextState = T.RT_55
      }
    },
    StateId = 1061240
  },
  [1061241] = {
    EventsCurrentState = T.RT_56,
    StateEvent = {
      [1] = {
        NextStateId = 1061240,
        TypeNextState = T.RT_7
      },
      [2] = {
        NextStateId = 1061242,
        TypeNextState = T.RT_8
      }
    },
    StateId = 1061241
  },
  [1061242] = {
    EventsCurrentState = T.RT_29,
    StateEvent = {
      [1] = {
        NextStateId = 1061243,
        TypeNextState = T.RT_48
      }
    },
    StateId = 1061242
  },
  [1061243] = {
    EventsCurrentState = {
      T.RT_13,
      T.RT_57
    },
    StateEvent = {
      [1] = {
        NextStateId = 1061244,
        TypeNextState = T.RT_58
      }
    },
    StateId = 1061243
  },
  [1061244] = {
    EventsCurrentState = T.RT_44,
    StateEvent = {
      [1] = {
        NextStateId = 1061245,
        TypeNextState = T.RT_43
      }
    },
    StateId = 1061244
  },
  [1061245] = {
    EventsCurrentState = T.RT_44,
    StateEvent = {
      [1] = {
        NextStateId = 1061246,
        TypeNextState = T.RT_59
      }
    },
    StateId = 1061245
  },
  [1061246] = {
    EventsCurrentState = T.RT_44,
    StateEvent = {
      [1] = {
        NextStateId = 1061243,
        TypeNextState = T.RT_43
      }
    },
    StateId = 1061246
  },
  [1061250] = {
    EventsCurrentState = T.RT_51,
    StateEvent = {
      [1] = T.RT_60
    },
    StateId = 1061250
  },
  [1061251] = {
    EventsCurrentState = T.RT_29,
    StateEvent = {
      [1] = {
        NextStateId = 1061252,
        TypeNextState = T.RT_55
      }
    },
    StateId = 1061251
  },
  [1061252] = {
    EventsCurrentState = T.RT_29,
    StateEvent = {
      [1] = {
        NextStateId = 1061253,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_60
    },
    StateId = 1061252
  },
  [1061253] = {
    EventsCurrentState = T.RT_29,
    StateEvent = {
      [1] = {
        NextStateId = 1061254,
        TypeNextState = T.RT_48
      }
    },
    StateId = 1061253
  },
  [1061254] = {
    EventsCurrentState = T.RT_44,
    StateEvent = {
      [1] = {
        NextStateId = 1061255,
        TypeNextState = T.RT_58
      }
    },
    StateId = 1061254
  },
  [1061255] = {
    EventsCurrentState = T.RT_44,
    StateEvent = {
      [1] = {
        NextStateId = 1061256,
        TypeNextState = T.RT_43
      }
    },
    StateId = 1061255
  },
  [1061256] = {
    EventsCurrentState = T.RT_44,
    StateEvent = {
      [1] = {
        NextStateId = 1061257,
        TypeNextState = T.RT_59
      }
    },
    StateId = 1061256
  },
  [1061257] = {
    EventsCurrentState = T.RT_44,
    StateEvent = {
      [1] = {
        NextStateId = 1061254,
        TypeNextState = T.RT_43
      }
    },
    StateId = 1061257
  },
  [1061260] = {
    EventsCurrentState = T.RT_29,
    StateEvent = {
      [1] = {
        NextStateId = 1061261,
        TypeNextState = T.RT_55
      }
    },
    StateId = 1061260
  },
  [1061261] = {
    EventsCurrentState = T.RT_29,
    StateEvent = {
      [1] = {
        NextStateId = 1061262,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1061261
  },
  [1061262] = {
    EventsCurrentState = T.RT_29,
    StateEvent = {
      [1] = {
        NextStateId = 1061263,
        TypeNextState = T.RT_48
      }
    },
    StateId = 1061262
  },
  [1061263] = {
    EventsCurrentState = T.RT_44,
    StateEvent = {
      [1] = {
        NextStateId = 1061264,
        TypeNextState = T.RT_58
      }
    },
    StateId = 1061263
  },
  [1061264] = {
    EventsCurrentState = T.RT_44,
    StateEvent = {
      [1] = {
        NextStateId = 1061265,
        TypeNextState = T.RT_43
      }
    },
    StateId = 1061264
  },
  [1061265] = {
    EventsCurrentState = T.RT_44,
    StateEvent = {
      [1] = {
        NextStateId = 1061266,
        TypeNextState = T.RT_59
      }
    },
    StateId = 1061265
  },
  [1061266] = {
    EventsCurrentState = T.RT_44,
    StateEvent = {
      [1] = {
        NextStateId = 1061263,
        TypeNextState = T.RT_43
      }
    },
    StateId = 1061266
  },
  [1061300] = {
    StateEvent = {
      [1] = T.RT_61,
      [2] = T.RT_62
    },
    StateId = 1061300
  },
  [1061301] = {
    StateEvent = {
      [1] = T.RT_63,
      [2] = T.RT_62,
      [3] = {
        NextStateId = 10613011,
        TypeNextState = T.RT_64
      }
    },
    StateId = 1061301
  },
  [1061302] = {
    StateEvent = {
      [1] = T.RT_63,
      [2] = T.RT_61,
      [3] = {
        NextStateId = 10613021,
        TypeNextState = T.RT_64
      }
    },
    StateId = 1061302
  },
  [1061310] = {
    EventsCurrentState = {
      {Function = "StopFX", Tag = "Light"}
    },
    StateEvent = {
      [1] = T.RT_66,
      [2] = T.RT_67,
      [3] = T.RT_68
    },
    StateId = 1061310
  },
  [1061311] = {
    StateEvent = {
      [1] = T.RT_69,
      [2] = T.RT_70,
      [3] = T.RT_67,
      [4] = T.RT_68
    },
    StateId = 1061311
  },
  [1061312] = {
    StateEvent = {
      [1] = T.RT_69,
      [2] = T.RT_66,
      [3] = T.RT_67,
      [4] = T.RT_68
    },
    StateId = 1061312
  },
  [1061313] = {
    StateEvent = {
      [1] = T.RT_69,
      [2] = T.RT_66,
      [3] = T.RT_70,
      [4] = T.RT_68
    },
    StateId = 1061313
  },
  [1061314] = {
    StateEvent = {
      [1] = T.RT_69,
      [2] = T.RT_66,
      [3] = T.RT_70
    },
    StateId = 1061314
  },
  [1061320] = {
    StateEvent = {
      [1] = T.RT_71,
      [2] = {
        NextStateId = 1061323,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1061320
  },
  [1061321] = {
    StateEvent = {
      [1] = T.RT_72,
      [2] = {
        NextStateId = 10613211,
        TypeNextState = T.RT_48
      }
    },
    StateId = 1061321
  },
  [1061323] = {
    StateEvent = {
      [1] = T.RT_71
    },
    StateId = 1061323
  },
  [1061400] = {
    StateEvent = {
      [1] = {
        NextStateId = 1061401,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1061400
  },
  [1061401] = {
    StateEvent = {
      [1] = T.RT_73,
      [2] = {
        NextStateId = 1061402,
        TypeNextState = {
          ActiveRange = 10000,
          Type = "DistanceActive"
        }
      }
    },
    StateId = 1061401
  },
  [1061402] = {
    StateEvent = {
      [1] = T.RT_73,
      [2] = {
        NextStateId = 1061401,
        TypeNextState = {
          DeActiveRange = 10000,
          Type = "DistanceDeActive"
        }
      }
    },
    StateId = 1061402
  },
  [1061500] = {
    StateEvent = {
      [1] = {
        NextStateId = 1061501,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1061500
  },
  [1061501] = {
    StateEvent = {
      [1] = {
        NextStateId = 1061500,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1061501
  },
  [1061600] = {
    EventsCurrentState = T.RT_51,
    StateEvent = {
      [1] = {
        NextStateId = 1061601,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1061600
  },
  [1061601] = {
    EventsCurrentState = T.RT_29,
    StateEvent = {
      [1] = {
        NextStateId = 1061602,
        TypeNextState = {
          ActiveRange = 1200,
          Type = "DistanceActive"
        }
      }
    },
    StateId = 1061601
  },
  [1061602] = {
    EventsCurrentState = T.RT_44,
    StateEvent = {
      [1] = T.RT_75,
      [2] = {
        NextStateId = 1061603,
        TypeNextState = {
          NeedCountDown = true,
          Param = 6,
          Type = "Time"
        }
      }
    },
    StateId = 1061602
  },
  [1061603] = {
    EventsCurrentState = T.RT_44,
    StateEvent = {
      [1] = T.RT_75,
      [2] = {
        NextStateId = 1061602,
        TypeNextState = T.RT_25
      }
    },
    StateId = 1061603
  },
  [1061900] = {
    EventsCurrentState = T.RT_51,
    StateEvent = {
      [1] = {
        NextStateId = 1061901,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1061900
  },
  [1061901] = {
    EventsCurrentState = T.RT_29,
    StateEvent = {
      [1] = {
        NextStateId = 1061902,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_76
    },
    StateId = 1061901
  },
  [1061902] = {
    EventsCurrentState = T.RT_44,
    StateEvent = {
      [1] = {
        NextStateId = 1061903,
        TypeNextState = T.RT_48
      },
      [2] = T.RT_76
    },
    StateId = 1061902
  },
  [1061903] = {
    EventsCurrentState = T.RT_29,
    StateEvent = {
      [1] = {
        NextStateId = 1061904,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_76
    },
    StateId = 1061903
  },
  [1061904] = {
    EventsCurrentState = T.RT_44,
    StateEvent = {
      [1] = {
        NextStateId = 1061901,
        TypeNextState = T.RT_48
      },
      [2] = T.RT_76
    },
    StateId = 1061904
  },
  [1062000] = {
    StateEvent = {
      [1] = {
        NextStateId = 1062001,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_77
    },
    StateId = 1062000
  },
  [1062001] = {
    StateEvent = {
      [1] = T.RT_77
    },
    StateId = 1062001
  },
  [1062002] = {
    StateEvent = {
      [1] = {
        NextStateId = 1062000,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1062002
  },
  [1062100] = {
    StateEvent = {
      [1] = {
        NextStateId = 1062101,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1062100
  },
  [1062101] = {
    StateEvent = {
      [1] = {
        NextStateId = 1062102,
        TypeNextState = T.RT_3
      }
    },
    StateId = 1062101
  },
  [1062102] = {
    StateEvent = {
      [1] = {
        NextStateId = 1062100,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1062102
  },
  [1070100] = {
    EventsCurrentState = T.RT_79,
    StateEvent = {
      [1] = {
        NextStateId = 1070101,
        TypeNextState = T.RT_80
      },
      [2] = T.RT_81
    },
    StateId = 1070100
  },
  [1070101] = {
    EventsCurrentState = T.RT_83,
    StateEvent = {
      [1] = {
        NextStateId = 1070100,
        TypeNextState = T.RT_84
      },
      [2] = T.RT_81
    },
    StateId = 1070101
  },
  [1070102] = {
    EventsCurrentState = T.RT_85,
    StateEvent = {
      [1] = {
        NextStateId = 1070100,
        TypeNextState = T.RT_4
      },
      [2] = {
        NextStateId = 1070101,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1070102
  },
  [1070160] = {
    EventsCurrentState = T.RT_85,
    StateEvent = {
      [1] = {
        NextStateId = 1070161,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1070160
  },
  [1070161] = {
    EventsCurrentState = T.RT_83,
    StateEvent = {
      [1] = T.RT_86,
      [2] = {
        NextStateId = 1070162,
        TypeNextState = T.RT_84
      }
    },
    StateId = 1070161
  },
  [1070162] = {
    EventsCurrentState = T.RT_83,
    StateEvent = {
      [1] = T.RT_86,
      [2] = {
        NextStateId = 1070161,
        TypeNextState = T.RT_80
      },
      [3] = {
        NextStateId = 1070163,
        TypeNextState = T.RT_48
      }
    },
    StateId = 1070162
  },
  [1070163] = {
    EventsCurrentState = T.RT_79,
    StateEvent = {
      [1] = T.RT_86,
      [2] = {
        NextStateId = 1070162,
        TypeNextState = T.RT_87
      }
    },
    StateId = 1070163
  },
  [1070200] = {
    EventsCurrentState = T.RT_85,
    StateEvent = {
      [1] = {
        NextStateId = 1070201,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1070200
  },
  [1070201] = {
    EventsCurrentState = T.RT_83,
    StateEvent = {
      [1] = {
        NextStateId = 1070202,
        TypeNextState = {
          ActiveRange = 5000,
          Type = "DistanceActive"
        }
      },
      [2] = T.RT_88
    },
    StateId = 1070201
  },
  [1070202] = {
    EventsCurrentState = T.RT_83,
    StateEvent = {
      [1] = {
        NextStateId = 1070201,
        TypeNextState = T.RT_64
      },
      [2] = {
        NextStateId = 1070203,
        TypeNextState = T.RT_48
      }
    },
    StateId = 1070202
  },
  [1070203] = {
    EventsCurrentState = T.RT_89,
    StateEvent = {
      [1] = {
        NextStateId = 1070204,
        TypeNextState = T.RT_25
      },
      [2] = T.RT_88
    },
    StateId = 1070203
  },
  [1070204] = {
    EventsCurrentState = T.RT_79,
    StateEvent = {
      [1] = {
        NextStateId = 1070205,
        TypeNextState = T.RT_48
      },
      [2] = T.RT_88
    },
    StateId = 1070204
  },
  [1070205] = {
    EventsCurrentState = T.RT_89,
    StateEvent = {
      [1] = {
        NextStateId = 1070202,
        TypeNextState = T.RT_25
      },
      [2] = T.RT_88
    },
    StateId = 1070205
  },
  [1120140] = {
    EventsCurrentState = T.RT_115,
    StateEvent = {
      [1] = {
        NextStateId = 1120141,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_116
    },
    StateId = 1120140
  },
  [1120141] = {
    EventsCurrentState = T.RT_117,
    StateEvent = {
      [1] = {
        NextStateId = 1120142,
        TypeNextState = T.RT_3
      },
      [2] = T.RT_118,
      [3] = T.RT_116
    },
    StateId = 1120141
  },
  [1120142] = {
    EventsCurrentState = T.RT_115,
    StateEvent = {
      [1] = {
        NextStateId = 1120143,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_118,
      [3] = T.RT_116
    },
    StateId = 1120142
  },
  [1120143] = {
    EventsCurrentState = T.RT_115,
    StateEvent = {
      [1] = T.RT_116,
      [2] = T.RT_118,
      [3] = T.RT_116
    },
    StateId = 1120143
  },
  [1120144] = {
    EventsCurrentState = T.RT_115,
    StateId = 1120144
  },
  [1150300] = {
    StateEvent = {
      [1] = T.RT_128,
      [2] = T.RT_129,
      [3] = T.RT_130
    },
    StateId = 1150300
  },
  [1150301] = {
    StateEvent = {
      [1] = T.RT_131,
      [2] = T.RT_129,
      [3] = T.RT_130
    },
    StateId = 1150301
  },
  [1150302] = {
    StateEvent = {
      [1] = T.RT_131,
      [2] = T.RT_128,
      [3] = T.RT_130
    },
    StateId = 1150302
  },
  [1150303] = {
    StateEvent = {
      [1] = T.RT_131,
      [2] = T.RT_128,
      [3] = T.RT_129
    },
    StateId = 1150303
  },
  [1170100] = {
    EventsCurrentState = T.RT_90,
    StateEvent = {
      [1] = {
        NextStateId = 1170101,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_141
    },
    StateId = 1170100
  },
  [1170101] = {
    StateEvent = {
      [1] = {
        NextStateId = 1170100,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_141
    },
    StateId = 1170101
  },
  [1170102] = {
    EventsCurrentState = T.RT_90,
    StateId = 1170102
  },
  [1170140] = {
    EventsCurrentState = T.RT_90,
    StateEvent = {
      [1] = T.RT_142,
      [2] = T.RT_143
    },
    StateId = 1170140
  },
  [1170141] = {
    StateEvent = {
      [1] = T.RT_144,
      [2] = T.RT_143
    },
    StateId = 1170141
  },
  [1170142] = {
    EventsCurrentState = T.RT_90,
    StateEvent = {
      [1] = T.RT_144,
      [2] = T.RT_142
    },
    StateId = 1170142
  },
  [1180180] = {StateId = 1180180},
  [1180221] = {StateId = 1180221},
  [1210021] = {StateId = 1210021},
  [1210022] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210023,
        TypeNextState = T.RT_95
      },
      [2] = T.RT_168
    },
    StateId = 1210022
  },
  [1210023] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210022,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_168
    },
    StateId = 1210023
  },
  [1210121] = {
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_170,
        NextStateId = 1210122,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210121
  },
  [1210122] = {StateId = 1210122},
  [1210130] = {
    EventsCurrentState = T.RT_171,
    StateEvent = {
      [1] = {
        NextStateId = 1210131,
        TypeNextState = T.RT_95
      }
    },
    StateId = 1210130
  },
  [1210131] = {
    EventsCurrentState = T.RT_172,
    StateEvent = {
      [1] = {
        NextStateId = 1210130,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210131
  },
  [1210140] = {
    EventsCurrentState = T.RT_171,
    StateEvent = {
      [1] = {
        NextStateId = 1210141,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210140
  },
  [1210141] = {
    EventsCurrentState = T.RT_172,
    StateEvent = {
      [1] = {
        NextStateId = 1210142,
        TypeNextState = T.RT_4
      },
      [2] = {
        NextStateId = 1210140,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210141
  },
  [1210142] = {
    EventsCurrentState = T.RT_171,
    StateId = 1210142
  },
  [1210150] = {
    EventsCurrentState = {
      T.RT_78,
      T.RT_22
    },
    StateEvent = {
      [1] = {
        NextStateId = 1210151,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210150
  },
  [1210151] = {
    EventsCurrentState = {
      T.RT_82,
      T.RT_148
    },
    StateId = 1210151
  },
  [1210170] = {
    EventsCurrentState = T.RT_171,
    StateEvent = {
      [1] = {
        NextStateId = 1210171,
        TypeNextState = T.RT_4
      },
      [2] = {
        NextStateId = 1210172,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210170
  },
  [1210171] = {
    EventsCurrentState = T.RT_172,
    StateEvent = {
      [1] = {
        NextStateId = 1210170,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210171
  },
  [1210172] = {
    EventsCurrentState = T.RT_171,
    StateId = 1210172
  },
  [1210180] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210181,
        TypeNextState = T.RT_173
      },
      [2] = T.RT_174
    },
    StateId = 1210180
  },
  [1210181] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210180,
        TypeNextState = T.RT_48
      },
      [2] = T.RT_174
    },
    StateId = 1210181
  },
  [1210182] = {
    EventsCurrentState = T.RT_171,
    StateId = 1210182
  },
  [1210183] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210184,
        TypeNextState = T.RT_173
      }
    },
    StateId = 1210183
  },
  [1210184] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210185,
        TypeNextState = T.RT_175
      }
    },
    StateId = 1210184
  },
  [1210185] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210186,
        TypeNextState = T.RT_173
      }
    },
    StateId = 1210185
  },
  [1210186] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210183,
        TypeNextState = T.RT_175
      }
    },
    StateId = 1210186
  },
  [1210187] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210183,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210187
  },
  [1210200] = {
    EventsCurrentState = T.RT_172,
    StateEvent = {
      [1] = {
        NextStateId = 1210201,
        TypeNextState = T.RT_4
      },
      [2] = {
        NextStateId = 1210202,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210200
  },
  [1210201] = {
    EventsCurrentState = T.RT_171,
    StateEvent = {
      [1] = {
        NextStateId = 1210200,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210201
  },
  [1210202] = {
    EventsCurrentState = T.RT_171,
    StateEvent = {
      [1] = {
        NextStateId = 1210200,
        TypeNextState = T.RT_175
      }
    },
    StateId = 1210202
  },
  [1210220] = {
    EventsCurrentState = T.RT_171,
    StateEvent = {
      [1] = {
        NextStateId = 1210221,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210220
  },
  [1210221] = {
    EventsCurrentState = T.RT_172,
    StateEvent = {
      [1] = {
        NextStateId = 1210222,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_176
    },
    StateId = 1210221
  },
  [1210222] = {
    StateEvent = {
      [1] = T.RT_176
    },
    StateId = 1210222
  },
  [1210230] = {
    EventsCurrentState = T.RT_172,
    StateEvent = {
      [1] = {
        NextStateId = 1210231,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210230
  },
  [1210231] = {
    EventsCurrentState = T.RT_171,
    StateEvent = {
      [1] = {
        NextStateId = 1210230,
        TypeNextState = T.RT_175
      }
    },
    StateId = 1210231
  },
  [1210240] = {
    EventsCurrentState = T.RT_171,
    StateEvent = {
      [1] = {
        NextStateId = 1210241,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210240
  },
  [1210241] = {
    EventsCurrentState = T.RT_172,
    StateEvent = {
      [1] = T.RT_177,
      [2] = {
        NextStateId = 1210242,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210241
  },
  [1210242] = {
    StateEvent = {
      [1] = T.RT_177
    },
    StateId = 1210242
  },
  [1210250] = {
    EventsCurrentState = T.RT_178,
    StateEvent = {
      [1] = T.RT_179,
      [2] = T.RT_180
    },
    StateId = 1210250
  },
  [1210251] = {
    EventsCurrentState = {
      T.RT_161,
      T.RT_102
    },
    StateEvent = {
      [1] = {
        NextStateId = 1210252,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_180,
      [3] = T.RT_181
    },
    StateId = 1210251
  },
  [1210252] = {
    EventsCurrentState = T.RT_178,
    StateEvent = {
      [1] = T.RT_179,
      [2] = {
        NextStateId = 1210253,
        TypeNextState = T.RT_4
      },
      [3] = T.RT_181
    },
    StateId = 1210252
  },
  [1210253] = {
    EventsCurrentState = T.RT_160,
    StateEvent = {
      [1] = T.RT_181
    },
    StateId = 1210253
  },
  [1210254] = {
    EventsCurrentState = T.RT_160,
    StateEvent = {
      [1] = T.RT_179,
      [2] = T.RT_181
    },
    StateId = 1210254
  },
  [1210280] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210281,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_182,
      [3] = T.RT_183
    },
    StateId = 1210280
  },
  [1210281] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210282,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_182,
      [3] = T.RT_183
    },
    StateId = 1210281
  },
  [1210282] = {
    StateEvent = {
      [1] = T.RT_182,
      [2] = T.RT_183
    },
    StateId = 1210282
  },
  [1210283] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210284,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210283
  },
  [1210284] = {StateId = 1210284},
  [1210285] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210280,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210285
  },
  [1210286] = {
    StateEvent = {
      [1] = T.RT_182
    },
    StateId = 1210286
  },
  [1210320] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210321,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210320
  },
  [1210321] = {StateId = 1210321},
  [1210330] = {StateId = 1210330},
  [1210340] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210341,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210340
  },
  [1210341] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210342,
        TypeNextState = T.RT_4
      },
      [2] = {
        NextStateId = 1210340,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210341
  },
  [1210342] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210343,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210342
  },
  [1210343] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210344,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210343
  },
  [1210344] = {
    EventsCurrentState = T.RT_165,
    StateId = 1210344
  },
  [1210350] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210351,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210350
  },
  [1210351] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210352,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_186
    },
    StateId = 1210351
  },
  [1210352] = {
    StateEvent = {
      [2] = T.RT_186
    },
    StateId = 1210352
  },
  [1210360] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210361,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210360
  },
  [1210361] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210362,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210361
  },
  [1210362] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210360,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210362
  },
  [1210370] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210371,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210370
  },
  [1210371] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210372,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_187
    },
    StateId = 1210371
  },
  [1210372] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210373,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_187,
      [3] = {
        NextStateId = 1210374,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210372
  },
  [1210373] = {
    StateEvent = {
      [1] = T.RT_187
    },
    StateId = 1210373
  },
  [1210374] = {StateId = 1210374},
  [1210380] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210381,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210380
  },
  [1210381] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210380,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210381
  },
  [1210390] = {
    StateEvent = {
      [1] = T.RT_188
    },
    StateId = 1210390
  },
  [1210391] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210392,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_189
    },
    StateId = 1210391
  },
  [1210392] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210393,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_188,
      [3] = T.RT_189
    },
    StateId = 1210392
  },
  [1210393] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210394,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_189
    },
    StateId = 1210393
  },
  [1210394] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210395,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_189
    },
    StateId = 1210394
  },
  [1210395] = {
    StateEvent = {
      [1] = T.RT_189
    },
    StateId = 1210395
  },
  [1210400] = {
    StateEvent = {
      [1] = T.RT_190
    },
    StateId = 1210400
  },
  [1210401] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210402,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210401
  },
  [1210402] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210403,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_190
    },
    StateId = 1210402
  },
  [1210403] = {StateId = 1210403},
  [1210410] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210411,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210410
  },
  [1210411] = {StateId = 1210411},
  [1210420] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210421,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210420
  },
  [1210421] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210420,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210421
  },
  [1210430] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210431,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210430
  },
  [1210431] = {
    StateEvent = {
      [1] = T.RT_191,
      [2] = T.RT_192
    },
    StateId = 1210431
  },
  [1210432] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210433,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_192
    },
    StateId = 1210432
  },
  [1210433] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210434,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_191
    },
    StateId = 1210433
  },
  [1210434] = {
    StateEvent = {
      [2] = T.RT_191
    },
    StateId = 1210434
  },
  [1210440] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210441,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210440
  },
  [1210441] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210440,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210441
  },
  [1210470] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210471,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210470
  },
  [1210471] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210472,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_193
    },
    StateId = 1210471
  },
  [1210472] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210473,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_193
    },
    StateId = 1210472
  },
  [1210473] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210474,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_193
    },
    StateId = 1210473
  },
  [1210474] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210475,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_193
    },
    StateId = 1210474
  },
  [1210475] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210476,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_193
    },
    StateId = 1210475
  },
  [1210476] = {
    StateEvent = {
      [1] = T.RT_193
    },
    StateId = 1210476
  },
  [1210480] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210481,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210480
  },
  [1210481] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210482,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210481
  },
  [1210482] = {StateId = 1210482},
  [1210520] = {
    StateEvent = {
      [1] = T.RT_194,
      [2] = T.RT_195
    },
    StateId = 1210520
  },
  [1210521] = {
    StateEvent = {
      [1] = T.RT_195,
      [2] = T.RT_196
    },
    StateId = 1210521
  },
  [1210522] = {
    StateEvent = {
      [1] = T.RT_196,
      [2] = T.RT_194
    },
    StateId = 1210522
  },
  [1210540] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210541,
        TypeNextState = T.RT_3
      }
    },
    StateId = 1210540
  },
  [1210541] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210542,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210541
  },
  [1210542] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210543,
        TypeNextState = T.RT_4
      },
      [2] = {
        NextStateId = 1210545,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210542
  },
  [1210543] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210544,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210543
  },
  [1210544] = {StateId = 1210544},
  [1210545] = {StateId = 1210545},
  [1210550] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210551,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210550
  },
  [1210551] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210553,
        TypeNextState = {Param = 30, Type = "Time"}
      },
      [2] = {
        NextStateId = 1210552,
        TypeNextState = T.RT_95
      }
    },
    StateId = 1210551
  },
  [1210552] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210553,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210552
  },
  [1210553] = {
    EventsCurrentState = T.RT_165,
    StateId = 1210553
  },
  [1210560] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210561,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210560
  },
  [1210561] = {StateId = 1210561},
  [1210570] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210571,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210570
  },
  [1210571] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210572,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_197
    },
    StateId = 1210571
  },
  [1210572] = {
    StateEvent = {
      [1] = T.RT_197
    },
    StateId = 1210572
  },
  [1210580] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210581,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_198,
      [3] = T.RT_199
    },
    StateId = 1210580
  },
  [1210581] = {
    StateEvent = {
      [1] = T.RT_198,
      [2] = T.RT_199
    },
    StateId = 1210581
  },
  [1210582] = {
    StateEvent = T.RT_200,
    StateId = 1210582
  },
  [1210583] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210584,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_198,
      [3] = {
        NextStateId = 1210580,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210583
  },
  [1210584] = {
    StateEvent = T.RT_200,
    StateId = 1210584
  },
  [1210590] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210591,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210590
  },
  [1210591] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210590,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210591
  },
  [1210600] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210601,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210600
  },
  [1210601] = {
    StateEvent = {
      [1] = {
        NextStateId = 1210600,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1210601
  },
  [1210610] = {
    StateEvent = {
      [1] = T.RT_201,
      [2] = T.RT_202
    },
    StateId = 1210610
  },
  [1210611] = {
    StateEvent = {
      [1] = T.RT_203,
      [2] = T.RT_202
    },
    StateId = 1210611
  },
  [1210612] = {
    StateEvent = {
      [1] = T.RT_203,
      [2] = T.RT_201
    },
    StateId = 1210612
  },
  [1220110] = {
    StateEvent = {
      [1] = {
        NextStateId = 1220111,
        TypeNextState = T.RT_204
      }
    },
    StateId = 1220110
  },
  [1220111] = {
    StateEvent = {
      [1] = T.RT_205,
      [2] = {
        NextStateId = 1220112,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1220111
  },
  [1220112] = {StateId = 1220112},
  [1220113] = {
    StateEvent = {
      [1] = T.RT_205
    },
    StateId = 1220113
  },
  [1310010] = {
    EventsCurrentState = T.RT_171,
    StateEvent = {
      [1] = {
        NextStateId = 1310011,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310010
  },
  [1310011] = {
    EventsCurrentState = T.RT_172,
    StateEvent = {
      [1] = {
        NextStateId = 1310010,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310011
  },
  [1310014] = {
    EventsCurrentState = T.RT_172,
    StateEvent = {
      [1] = {
        NextStateId = 1310015,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310014
  },
  [1310015] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310014,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310015
  },
  [1310030] = {
    EventsCurrentState = T.RT_171,
    StateEvent = {
      [1] = {
        NextStateId = 1310031,
        TypeNextState = T.RT_95
      }
    },
    StateId = 1310030
  },
  [1310031] = {
    EventsCurrentState = T.RT_172,
    StateEvent = {
      [1] = {
        NextStateId = 1310030,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310031
  },
  [1310040] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310041,
        TypeNextState = T.RT_204
      }
    },
    StateId = 1310040
  },
  [1310041] = {
    StateEvent = {
      [1] = T.RT_208
    },
    StateId = 1310041
  },
  [1310042] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310043,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_209
    },
    StateId = 1310042
  },
  [1310043] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310044,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310043
  },
  [1310044] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310043,
        TypeNextState = T.RT_204
      }
    },
    StateId = 1310044
  },
  [1310045] = {
    EventsCurrentState = T.RT_172,
    StateEvent = {
      [1] = T.RT_209,
      [2] = T.RT_208
    },
    StateId = 1310045
  },
  [1310070] = {
    EventsCurrentState = T.RT_171,
    StateEvent = {
      [1] = T.RT_210,
      [2] = T.RT_211
    },
    StateId = 1310070
  },
  [1310071] = {
    EventsCurrentState = T.RT_172,
    StateEvent = {
      [1] = T.RT_212,
      [2] = {
        NextStateId = 1310072,
        TypeNextState = T.RT_4
      },
      [3] = T.RT_211
    },
    StateId = 1310071
  },
  [1310072] = {
    StateEvent = {
      [1] = T.RT_212,
      [2] = T.RT_210
    },
    StateId = 1310072
  },
  [1310073] = {
    StateEvent = {
      [1] = T.RT_210
    },
    StateId = 1310073
  },
  [1310080] = {
    EventsCurrentState = T.RT_171,
    StateEvent = {
      [1] = {
        NextStateId = 1310081,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310080
  },
  [1310081] = {
    EventsCurrentState = T.RT_172,
    StateEvent = {
      [1] = T.RT_214
    },
    StateId = 1310081
  },
  [1310082] = {
    StateEvent = {
      [1] = T.RT_215
    },
    StateId = 1310082
  },
  [1310083] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310084,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_216
    },
    StateId = 1310083
  },
  [1310084] = {
    StateEvent = {
      [1] = T.RT_214,
      [2] = T.RT_215,
      [3] = T.RT_216
    },
    StateId = 1310084
  },
  [1310085] = {StateId = 1310085},
  [1310090] = {
    EventsCurrentState = T.RT_171,
    StateEvent = {
      [1] = {
        NextStateId = 1310091,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310090
  },
  [1310091] = {
    EventsCurrentState = T.RT_172,
    StateEvent = T.RT_218,
    StateId = 1310091
  },
  [1310092] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310093,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_219
    },
    StateId = 1310092
  },
  [1310093] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310092,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_219,
      [3] = {
        NextStateId = 1310096,
        TypeNextState = T.RT_4
      },
      [4] = T.RT_220
    },
    StateId = 1310093
  },
  [1310094] = {
    EventsCurrentState = T.RT_171,
    StateEvent = {
      [1] = T.RT_220
    },
    StateId = 1310094
  },
  [1310095] = {
    EventsCurrentState = T.RT_172,
    StateEvent = T.RT_218,
    StateId = 1310095
  },
  [1310096] = {StateId = 1310096},
  [1310150] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310151,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310150
  },
  [1310151] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310150,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310151
  },
  [1310170] = {
    EventsCurrentState = T.RT_172,
    StateEvent = {
      [1] = {
        NextStateId = 1310172,
        TypeNextState = T.RT_95
      }
    },
    StateId = 1310170
  },
  [1310171] = {
    EventsCurrentState = T.RT_171,
    StateEvent = T.RT_222,
    StateId = 1310171
  },
  [1310172] = {
    EventsCurrentState = T.RT_172,
    StateEvent = {
      [1] = T.RT_223,
      [2] = {
        NextStateId = 1310171,
        TypeNextState = T.RT_224
      },
      [3] = T.RT_221
    },
    StateId = 1310172
  },
  [1310173] = {
    StateEvent = T.RT_222,
    StateId = 1310173
  },
  [1310174] = {
    StateEvent = {
      [1] = T.RT_221,
      [2] = T.RT_225
    },
    StateId = 1310174
  },
  [1310175] = {
    EventsCurrentState = T.RT_172,
    StateEvent = {
      [1] = T.RT_223,
      [2] = T.RT_225,
      [3] = {
        NextStateId = 1310177,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310175
  },
  [1310176] = {
    EventsCurrentState = T.RT_172,
    StateEvent = {
      [1] = {
        NextStateId = 1310175,
        TypeNextState = T.RT_95
      }
    },
    StateId = 1310176
  },
  [1310177] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310176,
        TypeNextState = {Param = 1.2, Type = "Time"}
      }
    },
    StateId = 1310177
  },
  [1310180] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310181,
        TypeNextState = T.RT_95
      },
      [2] = T.RT_226
    },
    StateId = 1310180
  },
  [1310181] = {
    StateEvent = {
      [1] = T.RT_226,
      [2] = {
        NextStateId = 1310180,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310181
  },
  [1310182] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310183,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310182
  },
  [1310183] = {StateId = 1310183},
  [1310190] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310191,
        TypeNextState = T.RT_95
      }
    },
    StateId = 1310190
  },
  [1310191] = {
    EventsCurrentState = T.RT_172,
    StateId = 1310191
  },
  [1310200] = {
    EventsCurrentState = T.RT_171,
    StateEvent = {
      [1] = {
        NextStateId = 1310201,
        TypeNextState = T.RT_95
      }
    },
    StateId = 1310200
  },
  [1310201] = {
    EventsCurrentState = T.RT_172,
    StateEvent = {
      [1] = {
        NextStateId = 1310200,
        TypeNextState = T.RT_227
      },
      [2] = {
        NextStateId = 1310202,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310201
  },
  [1310202] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310200,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310202
  },
  [1310211] = {
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_229,
        NextStateId = 1310212,
        TypeNextState = T.RT_95
      },
      [2] = T.RT_230
    },
    StateId = 1310211
  },
  [1310212] = {
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_229,
        NextStateId = 1310213,
        TypeNextState = T.RT_95
      },
      [2] = T.RT_230
    },
    StateId = 1310212
  },
  [1310213] = {
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_229,
        NextStateId = 1310214,
        TypeNextState = T.RT_95
      },
      [2] = T.RT_230
    },
    StateId = 1310213
  },
  [1310214] = {
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_229,
        NextStateId = 1310211,
        TypeNextState = T.RT_95
      },
      [2] = T.RT_230
    },
    StateId = 1310214
  },
  [1310215] = {
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_229,
        NextStateId = 1310216,
        TypeNextState = T.RT_95
      },
      [2] = T.RT_230
    },
    StateId = 1310215
  },
  [1310216] = {
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_232,
        NextStateId = 1310215,
        TypeNextState = T.RT_175
      },
      [2] = T.RT_230
    },
    StateId = 1310216
  },
  [1310217] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310211,
        TypeNextState = T.RT_4
      },
      [2] = {
        NextStateId = 1310212,
        TypeNextState = T.RT_4
      },
      [3] = {
        NextStateId = 1310213,
        TypeNextState = T.RT_4
      },
      [4] = {
        NextStateId = 1310214,
        TypeNextState = T.RT_4
      },
      [5] = {
        NextStateId = 1310215,
        TypeNextState = T.RT_4
      },
      [6] = {
        NextStateId = 1310216,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310217
  },
  [1310220] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310221,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310220
  },
  [1310221] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310220,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310221
  },
  [1310230] = {
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_229,
        NextStateId = 1310231,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310230
  },
  [1310231] = {
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_229,
        NextStateId = 1310230,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310231
  },
  [1310250] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310251,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310250
  },
  [1310251] = {StateId = 1310251},
  [1310260] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310261,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310260
  },
  [1310261] = {StateId = 1310261},
  [1310290] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310291,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310290
  },
  [1310291] = {StateId = 1310291},
  [1310310] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310311,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310310
  },
  [1310311] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310310,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310311
  },
  [1310320] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310321,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310320
  },
  [1310321] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310320,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310321
  },
  [1310330] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310331,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310330
  },
  [1310331] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310330,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310331
  },
  [1310340] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310341,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310340
  },
  [1310341] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310340,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310341
  },
  [1310350] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310351,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310350
  },
  [1310351] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310350,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310351
  },
  [1310360] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310361,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310360
  },
  [1310361] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310360,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310361
  },
  [1310370] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310371,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310370
  },
  [1310371] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310370,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310371
  },
  [1310380] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310381,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310380
  },
  [1310381] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310380,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310381
  },
  [1310390] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310391,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310390
  },
  [1310391] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310390,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310391
  },
  [1310450] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310451,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310450
  },
  [1310451] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310450,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310451
  },
  [1310460] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310461,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310460
  },
  [1310461] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310460,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310461
  },
  [1310470] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310471,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310470
  },
  [1310471] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310470,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310471
  },
  [1310480] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310481,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310480
  },
  [1310481] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310480,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310481
  },
  [1310490] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310491,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310490
  },
  [1310491] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310490,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310491
  },
  [1310500] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310501,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310500
  },
  [1310501] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310500,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310501
  },
  [1310510] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310511,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310510
  },
  [1310511] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310510,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310511
  },
  [1310530] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310531,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310530
  },
  [1310531] = {StateId = 1310531},
  [1310540] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310541,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310540
  },
  [1310541] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310542,
        TypeNextState = T.RT_4
      },
      [2] = {
        NextStateId = 1310540,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310541
  },
  [1310542] = {StateId = 1310542},
  [1310560] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310561,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310560
  },
  [1310561] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310562,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310561
  },
  [1310562] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310563,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_233
    },
    StateId = 1310562
  },
  [1310563] = {
    StateEvent = {
      [1] = T.RT_233
    },
    StateId = 1310563
  },
  [1310564] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310565,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310564
  },
  [1310565] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310560,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310565
  },
  [1310570] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310571,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310570
  },
  [1310571] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310572,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_234
    },
    StateId = 1310571
  },
  [1310572] = {
    StateEvent = {
      [1] = T.RT_234
    },
    StateId = 1310572
  },
  [1310573] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310570,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310573
  },
  [1310661] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310662,
        TypeNextState = T.RT_3
      }
    },
    StateId = 1310661
  },
  [1310662] = {
    EventsCurrentState = T.RT_92,
    StateEvent = T.RT_236,
    StateId = 1310662
  },
  [1310663] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310664,
        TypeNextState = T.RT_3
      }
    },
    StateId = 1310663
  },
  [1310664] = {
    EventsCurrentState = T.RT_92,
    StateEvent = T.RT_236,
    StateId = 1310664
  },
  [1310671] = {
    EventsCurrentState = {
      T.RT_82,
      T.RT_159
    },
    StateEvent = {
      [1] = {
        NextStateId = 1310672,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310671
  },
  [1310672] = {
    EventsCurrentState = {
      T.RT_78,
      T.RT_161
    },
    StateEvent = {
      [1] = {
        NextStateId = 1310673,
        TypeNextState = {
          InteractiveId = 118019,
          Type = "Interactive"
        }
      },
      [2] = T.RT_237,
      [3] = T.RT_238
    },
    StateId = 1310672
  },
  [1310673] = {
    EventsCurrentState = T.RT_92,
    StateEvent = {
      [1] = T.RT_237,
      [2] = {
        NextStateId = 1310672,
        TypeNextState = T.RT_7
      },
      [3] = T.RT_238
    },
    StateId = 1310673
  },
  [1310674] = {
    EventsCurrentState = T.RT_160,
    StateEvent = {
      [1] = {
        NextStateId = 1310675,
        TypeNextState = {
          InteractiveId = 118020,
          Type = "Interactive"
        }
      }
    },
    StateId = 1310674
  },
  [1310675] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310674,
        TypeNextState = T.RT_10
      }
    },
    StateId = 1310675
  },
  [1310676] = {StateId = 1310676},
  [1310677] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310674,
        TypeNextState = T.RT_25
      }
    },
    StateId = 1310677
  },
  [1310681] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310682,
        TypeNextState = T.RT_3
      }
    },
    StateId = 1310681
  },
  [1310682] = {
    EventsCurrentState = T.RT_92,
    StateId = 1310682
  },
  [1310691] = {
    StateEvent = T.RT_240,
    StateId = 1310691
  },
  [1310692] = {
    EventsCurrentState = T.RT_92,
    StateEvent = {
      [1] = {
        NextStateId = 1310693,
        TypeNextState = T.RT_4
      },
      [2] = {
        NextStateId = 1310694,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310692
  },
  [1310693] = {
    StateEvent = T.RT_240,
    StateId = 1310693
  },
  [1310694] = {
    EventsCurrentState = T.RT_127,
    StateId = 1310694
  },
  [1310701] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310702,
        TypeNextState = T.RT_3
      }
    },
    StateId = 1310701
  },
  [1310702] = {
    EventsCurrentState = T.RT_92,
    StateEvent = {
      [1] = {
        NextStateId = 1310703,
        TypeNextState = T.RT_4
      },
      [2] = {
        NextStateId = 1310701,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1310702
  },
  [1310703] = {StateId = 1310703},
  [1310711] = {
    StateEvent = {
      [1] = {
        NextStateId = 1310712,
        TypeNextState = T.RT_3
      }
    },
    StateId = 1310711
  },
  [1310712] = {StateId = 1310712},
  [1320011] = {
    EventsCurrentState = {
      T.RT_114,
      T.RT_57
    },
    StateEvent = {
      [1] = {
        NextStateId = 1320012,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_241
    },
    StateId = 1320011
  },
  [1320012] = {
    EventsCurrentState = T.RT_242,
    StateEvent = {
      [1] = {
        NextStateId = 1320013,
        TypeNextState = T.RT_3
      },
      [2] = T.RT_241
    },
    StateId = 1320012
  },
  [1320013] = {
    EventsCurrentState = T.RT_92,
    StateEvent = {
      [1] = {
        NextStateId = 1320012,
        TypeNextState = T.RT_7
      },
      [2] = {
        NextStateId = 1320014,
        TypeNextState = T.RT_8
      }
    },
    StateId = 1320013
  },
  [1320014] = {
    EventsCurrentState = T.RT_243,
    StateEvent = {
      [1] = T.RT_244,
      [2] = T.RT_241
    },
    StateId = 1320014
  },
  [1320015] = {
    EventsCurrentState = T.RT_243,
    StateEvent = {
      [1] = T.RT_244
    },
    StateId = 1320015
  },
  [1330011] = {
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_170,
        NextStateId = 1330012,
        TypeNextState = T.RT_95
      }
    },
    StateId = 1330011
  },
  [1330012] = {
    StateEvent = {
      [1] = {
        NextStateId = 1330011,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1330012
  },
  [1410010] = {
    EventsCurrentState = T.RT_171,
    StateEvent = {
      [1] = T.RT_245
    },
    StateId = 1410010
  },
  [1410011] = {
    EventsCurrentState = T.RT_172,
    StateEvent = {
      [1] = T.RT_246
    },
    StateId = 1410011
  },
  [1410012] = {
    StateEvent = {
      [1] = T.RT_246,
      [2] = T.RT_245
    },
    StateId = 1410012
  },
  [1500110] = {
    StateEvent = {
      [1] = {
        NextStateId = 1500111,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1500110
  },
  [1500111] = {
    StateEvent = {
      [1] = T.RT_247,
      [2] = {
        NextStateId = 1500112,
        TypeNextState = T.RT_43
      }
    },
    StateId = 1500111
  },
  [1500112] = {
    StateEvent = {
      [1] = T.RT_247,
      [2] = {
        NextStateId = 1500113,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1500112
  },
  [1500113] = {
    StateEvent = {
      [1] = {
        NextStateId = 1500110,
        TypeNextState = T.RT_43
      }
    },
    StateId = 1500113
  },
  [1610011] = {
    StateEvent = {
      [1] = {
        NextStateId = 1610012,
        TypeNextState = T.RT_95
      },
      [2] = {
        NextStateId = 1610012,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1610011
  },
  [1610012] = {
    EventsCurrentState = T.RT_90,
    StateEvent = {
      [1] = {
        NextStateId = 1610011,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1610012
  },
  [1610050] = {
    EventsCurrentState = T.RT_171,
    StateEvent = {
      [1] = T.RT_248,
      [2] = T.RT_249
    },
    StateId = 1610050
  },
  [1610051] = {
    EventsCurrentState = T.RT_172,
    StateEvent = {
      [1] = T.RT_250,
      [2] = T.RT_249
    },
    StateId = 1610051
  },
  [1610052] = {
    StateEvent = {
      [1] = T.RT_250,
      [2] = T.RT_248
    },
    StateId = 1610052
  },
  [1700071] = {
    StateEvent = {
      [1] = {
        NextStateId = 1700072,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1700071
  },
  [1700072] = {
    StateEvent = {
      [1] = {
        NextStateId = 1700071,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1700072
  },
  [1701011] = {
    EventsCurrentState = T.RT_127,
    StateEvent = {
      [1] = {
        NextStateId = 1701012,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1701011
  },
  [1701012] = {
    EventsCurrentState = T.RT_242,
    StateEvent = {
      [1] = {
        NextStateId = 1701013,
        TypeNextState = T.RT_3
      }
    },
    StateId = 1701012
  },
  [1701013] = {
    EventsCurrentState = T.RT_251,
    StateEvent = {
      [1] = {
        NextStateId = 1701015,
        TypeNextState = T.RT_7
      },
      [2] = {
        NextStateId = 1701014,
        TypeNextState = T.RT_8
      }
    },
    StateId = 1701013
  },
  [1701014] = {
    EventsCurrentState = T.RT_253,
    StateEvent = T.RT_255,
    StateId = 1701014
  },
  [1701015] = {
    EventsCurrentState = T.RT_127,
    StateEvent = T.RT_255,
    StateId = 1701015
  },
  [1701016] = {
    EventsCurrentState = T.RT_242,
    StateEvent = {
      [1] = {
        NextStateId = 1701012,
        TypeNextState = T.RT_43
      }
    },
    StateId = 1701016
  },
  [1701021] = {
    EventsCurrentState = T.RT_127,
    StateEvent = {
      [1] = {
        NextStateId = 1701022,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1701021
  },
  [1701022] = {
    EventsCurrentState = T.RT_242,
    StateEvent = {
      [1] = {
        NextStateId = 1701023,
        TypeNextState = T.RT_3
      }
    },
    StateId = 1701022
  },
  [1701023] = {
    EventsCurrentState = T.RT_251,
    StateEvent = {
      [1] = {
        NextStateId = 1701025,
        TypeNextState = T.RT_7
      },
      [2] = {
        EventsNextState = T.RT_170,
        NextStateId = 1701024,
        TypeNextState = T.RT_8
      }
    },
    StateId = 1701023
  },
  [1701024] = {
    EventsCurrentState = T.RT_253,
    StateEvent = {
      [1] = {
        NextStateId = 1701026,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1701024
  },
  [1701025] = {
    EventsCurrentState = T.RT_127,
    StateEvent = {
      [1] = {
        NextStateId = 1701027,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1701025
  },
  [1701026] = {StateId = 1701026},
  [1701027] = {
    EventsCurrentState = T.RT_242,
    StateEvent = {
      [1] = {
        NextStateId = 1701022,
        TypeNextState = T.RT_43
      }
    },
    StateId = 1701027
  },
  [1702010] = {
    StateEvent = {
      [1] = T.RT_256
    },
    StateId = 1702010
  },
  [1702011] = {
    StateEvent = {
      [1] = T.RT_257,
      [2] = T.RT_258,
      [3] = T.RT_259,
      [4] = T.RT_260
    },
    StateId = 1702011
  },
  [1702012] = {
    StateEvent = {
      [1] = T.RT_256,
      [2] = T.RT_258,
      [3] = T.RT_259,
      [4] = T.RT_260
    },
    StateId = 1702012
  },
  [1702013] = {
    StateEvent = {
      [1] = T.RT_256,
      [2] = T.RT_257,
      [3] = T.RT_259,
      [4] = T.RT_260
    },
    StateId = 1702013
  },
  [1702014] = {
    StateEvent = {
      [1] = T.RT_256,
      [2] = T.RT_257,
      [3] = T.RT_258,
      [4] = T.RT_260
    },
    StateId = 1702014
  },
  [1702030] = {
    StateEvent = {
      [1] = T.RT_261,
      [2] = {
        NextStateId = 1702032,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1702030
  },
  [1702031] = {
    StateEvent = {
      [1] = {
        NextStateId = 1702033,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_262
    },
    StateId = 1702031
  },
  [1702032] = {
    StateEvent = {
      [1] = T.RT_261,
      [2] = T.RT_262,
      [3] = T.RT_261
    },
    StateId = 1702032
  },
  [1702033] = {
    StateEvent = {
      [1] = T.RT_262,
      [2] = T.RT_262,
      [3] = T.RT_261
    },
    StateId = 1702033
  },
  [1702040] = {
    EventsCurrentState = {
      {
        Function = "SetParam",
        Param = "bCanTrigger",
        Value = false
      }
    },
    StateEvent = {
      [1] = {
        NextStateId = 1702041,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1702040
  },
  [1702041] = {
    EventsCurrentState = {
      {
        Function = "SetParam",
        Param = "bCanTrigger",
        Value = true
      }
    },
    StateEvent = {
      [1] = {
        NextStateId = 1702040,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1702041
  },
  [1703010] = {
    StateEvent = {
      [1] = {
        NextStateId = 1703011,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_263
    },
    StateId = 1703010
  },
  [1703011] = {
    StateEvent = {
      [1] = T.RT_263,
      [2] = T.RT_264
    },
    StateId = 1703011
  },
  [1703012] = {
    StateEvent = {
      [1] = {
        NextStateId = 1703014,
        TypeNextState = T.RT_95
      },
      [2] = T.RT_265,
      [3] = T.RT_266
    },
    StateId = 1703012
  },
  [1703013] = {
    StateEvent = {
      [1] = {
        NextStateId = 1703011,
        TypeNextState = T.RT_25
      },
      [2] = T.RT_264
    },
    StateId = 1703013
  },
  [1703014] = {
    StateEvent = {
      [1] = T.RT_265,
      [2] = T.RT_264,
      [3] = T.RT_266
    },
    StateId = 1703014
  },
  [1703015] = {
    StateEvent = {
      [1] = {
        NextStateId = 1703010,
        TypeNextState = T.RT_25
      }
    },
    StateId = 1703015
  },
  [1704010] = {
    StateEvent = {
      [1] = T.RT_267,
      [2] = T.RT_268,
      [3] = T.RT_269,
      [4] = T.RT_270
    },
    StateId = 1704010
  },
  [1704011] = {
    StateEvent = {
      [1] = T.RT_271,
      [2] = T.RT_268,
      [3] = T.RT_269
    },
    StateId = 1704011
  },
  [1704012] = {
    StateEvent = T.RT_272,
    StateId = 1704012
  },
  [1704013] = {
    StateEvent = {
      [1] = T.RT_271,
      [2] = T.RT_267,
      [3] = T.RT_270
    },
    StateId = 1704013
  },
  [1704014] = {
    StateEvent = T.RT_272,
    StateId = 1704014
  },
  [1705040] = {
    EventsCurrentState = T.RT_172,
    StateEvent = {
      [1] = {
        NextStateId = 1705041,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1705040
  },
  [1705041] = {
    EventsCurrentState = T.RT_172,
    StateEvent = {
      [1] = T.RT_273,
      [2] = {
        NextStateId = 1705042,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1705041
  },
  [1705042] = {
    EventsCurrentState = T.RT_172,
    StateEvent = {
      [1] = T.RT_273
    },
    StateId = 1705042
  },
  [1706010] = {
    StateEvent = {
      [1] = {
        NextStateId = 1706011,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1706010
  },
  [1706011] = {
    StateEvent = {
      [1] = {
        NextStateId = 1706010,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1706011
  },
  [1707010] = {
    StateEvent = {
      [1] = {
        NextStateId = 1707011,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1707010
  },
  [1707011] = {
    StateEvent = {
      [1] = {
        NextStateId = 1707012,
        TypeNextState = T.RT_3
      }
    },
    StateId = 1707011
  },
  [1707012] = {
    StateEvent = {
      [1] = {
        NextStateId = 1707013,
        TypeNextState = T.RT_8
      },
      [2] = {
        NextStateId = 1707011,
        TypeNextState = T.RT_7
      }
    },
    StateId = 1707012
  },
  [1707013] = {StateId = 1707013},
  [1799010] = {
    StateEvent = {
      [1] = {
        NextStateId = 1799011,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1799010
  },
  [1799011] = {
    StateEvent = {
      [1] = T.RT_274,
      [2] = {
        NextStateId = 1799012,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1799011
  },
  [1799012] = {
    StateEvent = {
      [1] = T.RT_274,
      [2] = {
        NextStateId = 1799014,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1799012
  },
  [1799013] = {
    StateEvent = T.RT_276,
    StateId = 1799013
  },
  [1799014] = {
    StateEvent = T.RT_276,
    StateId = 1799014
  },
  [1799100] = {
    EventsCurrentState = {
      {
        Function = "SetParam",
        Param = "CanInteractive",
        Value = false
      },
      T.RT_277,
      T.RT_278,
      T.RT_279
    },
    StateEvent = {
      [1] = T.RT_280,
      [2] = T.RT_281,
      [3] = T.RT_282,
      [4] = T.RT_283,
      [5] = T.RT_284,
      [6] = T.RT_285
    },
    StateId = 1799100
  },
  [1799101] = {
    EventsCurrentState = {
      T.RT_286,
      T.RT_277,
      T.RT_278,
      T.RT_279
    },
    StateEvent = {
      [1] = T.RT_287,
      [2] = T.RT_281,
      [3] = T.RT_282,
      [4] = T.RT_283,
      [5] = T.RT_284,
      [6] = T.RT_285
    },
    StateId = 1799101
  },
  [1799102] = {
    EventsCurrentState = {
      T.RT_286,
      T.RT_288,
      T.RT_278,
      T.RT_279
    },
    StateEvent = {
      [1] = T.RT_287,
      [2] = T.RT_280,
      [3] = T.RT_282,
      [4] = T.RT_283,
      [5] = T.RT_284,
      [6] = T.RT_285
    },
    StateId = 1799102
  },
  [1799103] = {
    EventsCurrentState = {
      T.RT_286,
      T.RT_277,
      T.RT_289,
      T.RT_279
    },
    StateEvent = {
      [1] = T.RT_287,
      [2] = T.RT_280,
      [3] = T.RT_281,
      [4] = T.RT_283,
      [5] = T.RT_284,
      [6] = T.RT_285
    },
    StateId = 1799103
  },
  [1799104] = {
    EventsCurrentState = {
      T.RT_286,
      T.RT_277,
      T.RT_278,
      T.RT_290
    },
    StateEvent = {
      [1] = T.RT_287,
      [2] = T.RT_280,
      [3] = T.RT_281,
      [4] = T.RT_282,
      [5] = T.RT_284,
      [6] = T.RT_285
    },
    StateId = 1799104
  },
  [1799105] = {
    EventsCurrentState = {
      T.RT_286,
      T.RT_288,
      T.RT_278,
      T.RT_290
    },
    StateEvent = {
      [1] = T.RT_287,
      [2] = T.RT_280,
      [3] = T.RT_281,
      [4] = T.RT_282,
      [5] = T.RT_283,
      [6] = T.RT_285
    },
    StateId = 1799105
  },
  [1799106] = {
    EventsCurrentState = {
      T.RT_286,
      T.RT_277,
      T.RT_289,
      T.RT_290
    },
    StateEvent = {
      [1] = T.RT_287,
      [2] = T.RT_280,
      [3] = T.RT_281,
      [4] = T.RT_282,
      [5] = T.RT_283,
      [6] = T.RT_284
    },
    StateId = 1799106
  },
  [1799130] = {
    StateEvent = {
      [1] = T.RT_291,
      [2] = T.RT_292
    },
    StateId = 1799130
  },
  [1799131] = {
    StateEvent = {
      [1] = T.RT_293,
      [2] = T.RT_292
    },
    StateId = 1799131
  },
  [1799132] = {
    StateEvent = {
      [1] = T.RT_293,
      [2] = T.RT_291
    },
    StateId = 1799132
  },
  [1800010] = {
    EventsCurrentState = T.RT_171,
    StateEvent = {
      [1] = {
        NextStateId = 1800011,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1800010
  },
  [1800011] = {
    EventsCurrentState = T.RT_172,
    StateId = 1800011
  },
  [1800200] = {
    EventsCurrentState = T.RT_2,
    StateEvent = {
      [1] = {
        NextStateId = 1800201,
        TypeNextState = T.RT_3
      }
    },
    StateId = 1800200
  },
  [1800201] = {
    StateEvent = {
      [1] = {
        NextStateId = 1800200,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1800201
  },
  [1900010] = {
    EventsCurrentState = T.RT_127,
    StateEvent = T.RT_295,
    StateId = 1900010
  },
  [1900011] = {
    EventsCurrentState = T.RT_2,
    StateEvent = {
      [1] = {
        NextStateId = 1900012,
        TypeNextState = T.RT_3
      }
    },
    StateId = 1900011
  },
  [1900012] = {
    EventsCurrentState = T.RT_296,
    StateEvent = {
      [1] = {
        NextStateId = 1900013,
        TypeNextState = T.RT_25
      }
    },
    StateId = 1900012
  },
  [1900013] = {
    EventsCurrentState = T.RT_127,
    StateId = 1900013
  },
  [1900014] = {
    EventsCurrentState = T.RT_2,
    StateEvent = T.RT_295,
    StateId = 1900014
  },
  [1900020] = {
    EventsCurrentState = T.RT_127,
    StateEvent = {
      [1] = {
        NextStateId = 1900021,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1900020
  },
  [1900021] = {
    EventsCurrentState = T.RT_2,
    StateEvent = {
      [1] = {
        NextStateId = 1900022,
        TypeNextState = T.RT_3
      }
    },
    StateId = 1900021
  },
  [1900022] = {
    EventsCurrentState = T.RT_296,
    StateEvent = {
      [1] = {
        NextStateId = 1900023,
        TypeNextState = T.RT_25
      }
    },
    StateId = 1900022
  },
  [1900023] = {
    EventsCurrentState = T.RT_127,
    StateId = 1900023
  },
  [1900060] = {
    EventsCurrentState = T.RT_127,
    StateEvent = {
      [1] = {
        NextStateId = 1900061,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1900060
  },
  [1900061] = {
    EventsCurrentState = T.RT_2,
    StateEvent = {
      [1] = {
        NextStateId = 1900062,
        TypeNextState = T.RT_3
      }
    },
    StateId = 1900061
  },
  [1900062] = {
    EventsCurrentState = T.RT_127,
    StateEvent = {
      [1] = {
        NextStateId = 1900060,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1900062
  },
  [1900070] = {
    EventsCurrentState = T.RT_298,
    StateEvent = {
      [1] = {
        NextStateId = 1900071,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1900070
  },
  [1900071] = {
    EventsCurrentState = T.RT_299,
    StateEvent = {
      [1] = {
        NextStateId = 1900072,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1900071
  },
  [1900072] = {
    EventsCurrentState = T.RT_301,
    StateId = 1900072
  },
  [1900100] = {
    EventsCurrentState = T.RT_171,
    StateEvent = T.RT_303,
    StateId = 1900100
  },
  [1900101] = {
    EventsCurrentState = T.RT_172,
    StateEvent = {
      [1] = {
        NextStateId = 1900102,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1900101
  },
  [1900102] = {
    StateEvent = T.RT_303,
    StateId = 1900102
  },
  [1900110] = {
    EventsCurrentState = T.RT_127,
    StateEvent = {
      [1] = {
        NextStateId = 1900111,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_304
    },
    StateId = 1900110
  },
  [1900111] = {
    EventsCurrentState = T.RT_242,
    StateEvent = {
      [1] = {
        NextStateId = 1900112,
        TypeNextState = T.RT_3
      },
      [2] = T.RT_304
    },
    StateId = 1900111
  },
  [1900112] = {
    EventsCurrentState = T.RT_92,
    StateEvent = {
      [1] = {
        NextStateId = 1900111,
        TypeNextState = T.RT_7
      },
      [2] = {
        NextStateId = 1900113,
        TypeNextState = T.RT_25
      }
    },
    StateId = 1900112
  },
  [1900113] = {
    EventsCurrentState = T.RT_92,
    StateEvent = {
      [1] = {
        NextStateId = 1900111,
        TypeNextState = T.RT_25
      }
    },
    StateId = 1900113
  },
  [1900200] = {
    EventsCurrentState = T.RT_127,
    StateEvent = {
      [1] = {
        NextStateId = 1900201,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1900200
  },
  [1900201] = {
    EventsCurrentState = T.RT_2,
    StateEvent = {
      [1] = {
        NextStateId = 1900202,
        TypeNextState = T.RT_3
      }
    },
    StateId = 1900201
  },
  [1900202] = {
    EventsCurrentState = T.RT_296,
    StateEvent = {
      [1] = {
        NextStateId = 1900203,
        TypeNextState = T.RT_25
      }
    },
    StateId = 1900202
  },
  [1900203] = {
    EventsCurrentState = T.RT_127,
    StateId = 1900203
  },
  [1900204] = {
    EventsCurrentState = T.RT_127,
    StateEvent = {
      [1] = {
        NextStateId = 1900205,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1900204
  },
  [1900205] = {
    EventsCurrentState = T.RT_2,
    StateEvent = {
      [1] = {
        NextStateId = 1900207,
        TypeNextState = T.RT_3
      }
    },
    StateId = 1900205
  },
  [1900206] = {
    EventsCurrentState = T.RT_296,
    StateEvent = {
      [1] = {
        NextStateId = 1900207,
        TypeNextState = {Param = 0.5, Type = "Time"}
      }
    },
    StateId = 1900206
  },
  [1900207] = {
    EventsCurrentState = T.RT_127,
    StateId = 1900207
  },
  [1900220] = {
    EventsCurrentState = T.RT_127,
    StateEvent = {
      [1] = T.RT_305,
      [2] = T.RT_306
    },
    StateId = 1900220
  },
  [1900221] = {
    EventsCurrentState = T.RT_309,
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_311,
        NextStateId = 1900222,
        TypeNextState = T.RT_3
      },
      [2] = T.RT_306
    },
    StateId = 1900221
  },
  [1900222] = {
    EventsCurrentState = T.RT_92,
    StateEvent = {
      [1] = {
        NextStateId = 1900221,
        TypeNextState = T.RT_7
      },
      [2] = {
        NextStateId = 1900223,
        TypeNextState = T.RT_8
      },
      [3] = T.RT_312
    },
    StateId = 1900222
  },
  [1900223] = {
    EventsCurrentState = T.RT_316,
    StateEvent = {
      [1] = T.RT_312,
      [2] = T.RT_306,
      [3] = T.RT_305
    },
    StateId = 1900223
  },
  [1900224] = {
    EventsCurrentState = T.RT_316,
    StateEvent = {
      [1] = T.RT_312,
      [2] = T.RT_305
    },
    StateId = 1900224
  },
  [1900240] = {
    EventsCurrentState = T.RT_127,
    StateEvent = T.RT_318,
    StateId = 1900240
  },
  [1900241] = {
    EventsCurrentState = T.RT_2,
    StateEvent = {
      [1] = {
        NextStateId = 1900242,
        TypeNextState = T.RT_3
      }
    },
    StateId = 1900241
  },
  [1900242] = {
    EventsCurrentState = T.RT_127,
    StateEvent = T.RT_318,
    StateId = 1900242
  },
  [1900250] = {
    EventsCurrentState = T.RT_127,
    StateEvent = {
      [1] = {
        NextStateId = 1900251,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1900250
  },
  [1900251] = {
    EventsCurrentState = T.RT_2,
    StateEvent = {
      [1] = {
        NextStateId = 1900252,
        TypeNextState = T.RT_3
      }
    },
    StateId = 1900251
  },
  [1900252] = {
    EventsCurrentState = T.RT_92,
    StateEvent = {
      [1] = {
        NextStateId = 1900253,
        TypeNextState = T.RT_8
      },
      [2] = {
        NextStateId = 1900251,
        TypeNextState = T.RT_7
      }
    },
    StateId = 1900252
  },
  [1900253] = {
    EventsCurrentState = T.RT_127,
    StateId = 1900253
  },
  [1900300] = {
    StateEvent = {
      [1] = T.RT_319
    },
    StateId = 1900300
  },
  [1900301] = {
    StateEvent = {
      [1] = {
        NextStateId = 1900302,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1900301
  },
  [1900302] = {
    StateEvent = {
      [1] = T.RT_319,
      [2] = {
        NextStateId = 1900303,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1900302
  },
  [1900303] = {
    StateEvent = {
      [1] = {
        NextStateId = 1900304,
        TypeNextState = T.RT_3
      }
    },
    StateId = 1900303
  },
  [1900304] = {StateId = 1900304},
  [1900400] = {
    EventsCurrentState = T.RT_2,
    StateEvent = {
      [1] = {
        NextStateId = 1900401,
        TypeNextState = {
          InteractiveId = 93011,
          Type = "Interactive"
        }
      },
      [2] = T.RT_320
    },
    StateId = 1900400
  },
  [1900401] = {
    EventsCurrentState = T.RT_92,
    StateEvent = {
      [1] = T.RT_321,
      [2] = T.RT_320
    },
    StateId = 1900401
  },
  [1900402] = {StateId = 1900402},
  [1900403] = {
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_229,
        NextStateId = 1900404,
        TypeNextState = T.RT_322
      },
      [2] = {
        EventsNextState = T.RT_232,
        NextStateId = 1900406,
        TypeNextState = T.RT_323
      },
      [3] = T.RT_320
    },
    StateId = 1900403
  },
  [1900404] = {
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_229,
        NextStateId = 1900405,
        TypeNextState = T.RT_322
      },
      [2] = {
        EventsNextState = T.RT_232,
        NextStateId = 1900403,
        TypeNextState = T.RT_323
      },
      [3] = T.RT_320
    },
    StateId = 1900404
  },
  [1900405] = {
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_229,
        NextStateId = 1900406,
        TypeNextState = T.RT_322
      },
      [2] = {
        EventsNextState = T.RT_232,
        NextStateId = 1900404,
        TypeNextState = T.RT_323
      },
      [3] = T.RT_320
    },
    StateId = 1900405
  },
  [1900406] = {
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_229,
        NextStateId = 1900403,
        TypeNextState = T.RT_322
      },
      [2] = {
        EventsNextState = T.RT_232,
        NextStateId = 1900405,
        TypeNextState = T.RT_323
      },
      [3] = T.RT_320
    },
    StateId = 1900406
  },
  [1900407] = {
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_229,
        NextStateId = 1900408,
        TypeNextState = T.RT_322
      },
      [2] = {
        EventsNextState = T.RT_232,
        NextStateId = 1900414,
        TypeNextState = T.RT_323
      },
      [3] = T.RT_320
    },
    StateId = 1900407
  },
  [1900408] = {
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_229,
        NextStateId = 1900409,
        TypeNextState = T.RT_322
      },
      [2] = {
        EventsNextState = T.RT_232,
        NextStateId = 1900407,
        TypeNextState = T.RT_323
      },
      [3] = T.RT_320
    },
    StateId = 1900408
  },
  [1900409] = {
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_229,
        NextStateId = 1900410,
        TypeNextState = T.RT_322
      },
      [2] = {
        EventsNextState = T.RT_232,
        NextStateId = 1900408,
        TypeNextState = T.RT_323
      },
      [3] = T.RT_320
    },
    StateId = 1900409
  },
  [1900410] = {
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_229,
        NextStateId = 1900411,
        TypeNextState = T.RT_322
      },
      [2] = {
        EventsNextState = T.RT_232,
        NextStateId = 1900409,
        TypeNextState = T.RT_323
      },
      [3] = T.RT_320
    },
    StateId = 1900410
  },
  [1900411] = {
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_229,
        NextStateId = 1900412,
        TypeNextState = T.RT_322
      },
      [2] = {
        EventsNextState = T.RT_232,
        NextStateId = 1900410,
        TypeNextState = T.RT_323
      },
      [3] = T.RT_320
    },
    StateId = 1900411
  },
  [1900412] = {
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_229,
        NextStateId = 1900413,
        TypeNextState = T.RT_322
      },
      [2] = {
        EventsNextState = T.RT_232,
        NextStateId = 1900411,
        TypeNextState = T.RT_323
      },
      [3] = T.RT_320
    },
    StateId = 1900412
  },
  [1900413] = {
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_229,
        NextStateId = 1900414,
        TypeNextState = T.RT_322
      },
      [2] = {
        EventsNextState = T.RT_232,
        NextStateId = 1900412,
        TypeNextState = T.RT_323
      },
      [3] = T.RT_320
    },
    StateId = 1900413
  },
  [1900414] = {
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_229,
        NextStateId = 1900407,
        TypeNextState = T.RT_322
      },
      [2] = {
        EventsNextState = T.RT_232,
        NextStateId = 1900413,
        TypeNextState = T.RT_323
      },
      [3] = T.RT_320
    },
    StateId = 1900414
  },
  [1900415] = {
    StateEvent = {
      [1] = {
        NextStateId = 1900416,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_320
    },
    StateId = 1900415
  },
  [1900416] = {
    StateEvent = {
      [1] = {
        NextStateId = 1900415,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1900416
  },
  [1900417] = {
    EventsCurrentState = T.RT_127,
    StateEvent = {
      [1] = T.RT_321
    },
    StateId = 1900417
  },
  [1900500] = {
    StateEvent = {
      [1] = {
        NextStateId = 1900501,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1900500
  },
  [1900501] = {
    StateEvent = {
      [1] = {
        NextStateId = 1900500,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1900501
  },
  [1900510] = {
    EventsCurrentState = T.RT_117,
    StateEvent = {
      [1] = {
        NextStateId = 1900511,
        TypeNextState = T.RT_3
      }
    },
    StateId = 1900510
  },
  [1900511] = {
    StateEvent = T.RT_325,
    StateId = 1900511
  },
  [1900512] = {
    EventsCurrentState = T.RT_171,
    StateEvent = T.RT_325,
    StateId = 1900512
  },
  [1900700] = {
    EventsCurrentState = T.RT_171,
    StateEvent = {
      [1] = {
        NextStateId = 1900701,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1900700
  },
  [1900701] = {
    EventsCurrentState = T.RT_117,
    StateEvent = {
      [1] = {
        NextStateId = 1900700,
        TypeNextState = T.RT_4
      },
      [2] = {
        NextStateId = 1900702,
        TypeNextState = T.RT_3
      }
    },
    StateId = 1900701
  },
  [1900702] = {
    EventsCurrentState = T.RT_127,
    StateId = 1900702
  },
  [1901000] = {
    EventsCurrentState = T.RT_326,
    StateEvent = {
      [1] = {
        NextStateId = 1901001,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_327
    },
    StateId = 1901000
  },
  [1901001] = {
    StateEvent = {
      [1] = T.RT_327,
      [2] = T.RT_328
    },
    StateId = 1901001
  },
  [1901002] = {
    EventsCurrentState = T.RT_92,
    StateEvent = {
      [1] = T.RT_328
    },
    StateId = 1901002
  },
  [1901100] = {
    EventsCurrentState = T.RT_326,
    StateEvent = {
      [1] = {
        NextStateId = 1901101,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1901100
  },
  [1901101] = {
    EventsCurrentState = T.RT_92,
    StateEvent = {
      [1] = {
        NextStateId = 1901100,
        TypeNextState = T.RT_4
      },
      [2] = {
        NextStateId = 1901100,
        TypeNextState = T.RT_14
      }
    },
    StateId = 1901101
  },
  [1901200] = {
    EventsCurrentState = T.RT_160,
    StateEvent = {
      [1] = {
        NextStateId = 1901201,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1901200
  },
  [1901201] = {
    EventsCurrentState = {
      T.RT_159,
      {
        Function = "PlayMontage",
        Mesh = "ShellMesh",
        MontagePath = "AnimMontage'/Game/Asset/Char/Monster/Boss25_Yidai/Animation/Montage/Sum01/AM_DreamLock_Open.AM_DreamLock_Open'",
        SectionName = "Default"
      }
    },
    StateEvent = {
      [1] = {
        NextStateId = 1901202,
        TypeNextState = T.RT_48
      }
    },
    StateId = 1901201
  },
  [1901202] = {
    EventsCurrentState = T.RT_162,
    StateId = 1901202
  },
  [1999010] = {
    EventsCurrentState = T.RT_2,
    StateEvent = {
      [1] = {
        NextStateId = 1999011,
        TypeNextState = T.RT_3
      },
      [2] = {
        NextStateId = 1999012,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1999010
  },
  [1999011] = {
    StateEvent = {
      [1] = {
        NextStateId = 1999012,
        TypeNextState = T.RT_8
      },
      [2] = {
        NextStateId = 1999010,
        TypeNextState = T.RT_7
      }
    },
    StateId = 1999011
  },
  [1999012] = {
    EventsCurrentState = T.RT_127,
    StateEvent = {
      [1] = {
        NextStateId = 1999010,
        TypeNextState = T.RT_4
      }
    },
    StateId = 1999012
  },
  [3900111] = {
    EventsCurrentState = {
      T.RT_78,
      T.RT_102,
      {
        Function = "PlayMontage",
        Mesh = "Mesh",
        MontagePath = "AnimMontage'/Game/Asset/Scene/EN002_Haiboliya/Common/Prop/Animation/Shouwei_Maer_Montage.Shouwei_Maer_Montage'",
        SectionName = "Start"
      }
    },
    StateEvent = {
      [1] = {
        NextStateId = 3900112,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3900111
  },
  [3900112] = {
    EventsCurrentState = T.RT_363,
    StateEvent = {
      [1] = {
        NextStateId = 3900111,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3900112
  },
  [3900113] = {
    EventsCurrentState = T.RT_363,
    StateEvent = {
      [1] = {
        NextStateId = 3900111,
        TypeNextState = T.RT_25
      }
    },
    StateId = 3900113
  },
  [3900121] = {
    EventsCurrentState = T.RT_365,
    StateEvent = {
      [1] = {
        NextStateId = 3900122,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3900121
  },
  [3900122] = {
    EventsCurrentState = T.RT_363,
    StateEvent = {
      [1] = {
        NextStateId = 3900121,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3900122
  },
  [3900123] = {
    EventsCurrentState = T.RT_363,
    StateEvent = {
      [1] = {
        NextStateId = 3900121,
        TypeNextState = T.RT_25
      }
    },
    StateId = 3900123
  },
  [3900130] = {
    EventsCurrentState = {
      T.RT_82,
      T.RT_9,
      T.RT_22
    },
    StateEvent = {
      [1] = {
        NextStateId = 3900131,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3900130
  },
  [3900131] = {
    EventsCurrentState = {
      T.RT_78,
      T.RT_102,
      T.RT_20
    },
    StateEvent = {
      [1] = T.RT_366,
      [2] = {
        NextStateId = 3900132,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3900131
  },
  [3900132] = {
    EventsCurrentState = T.RT_112,
    StateEvent = {
      [1] = T.RT_366,
      [2] = {
        NextStateId = 3900133,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3900132
  },
  [3900133] = {
    EventsCurrentState = T.RT_79,
    StateEvent = {
      [1] = T.RT_366
    },
    StateId = 3900133
  },
  [3900141] = {
    EventsCurrentState = T.RT_298,
    StateEvent = {
      [1] = {
        NextStateId = 3900142,
        TypeNextState = T.RT_367
      }
    },
    StateId = 3900141
  },
  [3900142] = {
    EventsCurrentState = T.RT_299,
    StateEvent = {
      [1] = {
        NextStateId = 3900143,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3900142
  },
  [3900143] = {
    EventsCurrentState = T.RT_369,
    StateId = 3900143
  },
  [3900151] = {
    EventsCurrentState = T.RT_172,
    StateId = 3900151
  },
  [3900152] = {
    EventsCurrentState = T.RT_171,
    StateEvent = {
      [1] = {
        NextStateId = 3900151,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3900152
  },
  [3900180] = {
    EventsCurrentState = T.RT_363,
    StateEvent = {
      [1] = {
        NextStateId = 3900181,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3900180
  },
  [3900181] = {
    EventsCurrentState = T.RT_365,
    StateEvent = {
      [1] = {
        NextStateId = 3900182,
        TypeNextState = {Param = 60, Type = "Time"}
      },
      [2] = T.RT_370
    },
    StateId = 3900181
  },
  [3900182] = {
    EventsCurrentState = T.RT_365,
    StateEvent = T.RT_371,
    StateId = 3900182
  },
  [3900183] = {
    EventsCurrentState = T.RT_363,
    StateEvent = T.RT_371,
    StateId = 3900183
  },
  [3900200] = {
    EventsCurrentState = T.RT_85,
    StateEvent = {
      [1] = {
        NextStateId = 3900131,
        TypeNextState = T.RT_364
      }
    },
    StateId = 3900200
  },
  [3900221] = {
    EventsCurrentState = T.RT_298,
    StateEvent = {
      [1] = {
        NextStateId = 3900222,
        TypeNextState = T.RT_367
      }
    },
    StateId = 3900221
  },
  [3900222] = {
    EventsCurrentState = T.RT_299,
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_170,
        NextStateId = 3900223,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3900222
  },
  [3900223] = {
    EventsCurrentState = T.RT_301,
    StateId = 3900223
  },
  [3900700] = {
    EventsCurrentState = {
      T.RT_82,
      T.RT_374
    },
    StateEvent = {
      [1] = {
        NextStateId = 3900701,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3900700
  },
  [3900701] = {
    EventsCurrentState = T.RT_376,
    StateEvent = {
      [1] = {
        NextStateId = 3900700,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3900701
  },
  [3901500] = {
    EventsCurrentState = T.RT_171,
    StateEvent = {
      [1] = T.RT_377,
      [2] = T.RT_378
    },
    StateId = 3901500
  },
  [3901501] = {
    EventsCurrentState = T.RT_172,
    StateEvent = {
      [1] = T.RT_379,
      [2] = T.RT_378
    },
    StateId = 3901501
  },
  [3901502] = {
    EventsCurrentState = T.RT_172,
    StateEvent = {
      [1] = T.RT_379,
      [2] = T.RT_377
    },
    StateId = 3901502
  },
  [3901510] = {
    EventsCurrentState = T.RT_171,
    StateEvent = {
      [1] = T.RT_380
    },
    StateId = 3901510
  },
  [3901511] = {
    EventsCurrentState = T.RT_172,
    StateEvent = {
      [1] = T.RT_381,
      [2] = {
        NextStateId = 3901512,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3901511
  },
  [3901512] = {
    EventsCurrentState = T.RT_171,
    StateEvent = {
      [1] = T.RT_381,
      [2] = T.RT_380
    },
    StateId = 3901512
  },
  [3901600] = {
    EventsCurrentState = {
      T.RT_82,
      T.RT_374,
      T.RT_22,
      T.RT_9
    },
    StateEvent = {
      [1] = {
        NextStateId = 3901601,
        TypeNextState = T.RT_4
      },
      [2] = {
        NextStateId = 3901603,
        TypeNextState = T.RT_4
      },
      [3] = {
        NextStateId = 3901605,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3901600
  },
  [3901601] = {
    EventsCurrentState = T.RT_382,
    StateEvent = {
      [1] = T.RT_383,
      [2] = {
        NextStateId = 3901602,
        TypeNextState = T.RT_95
      }
    },
    StateId = 3901601
  },
  [3901602] = {
    EventsCurrentState = T.RT_384,
    StateEvent = {
      [1] = T.RT_383
    },
    StateId = 3901602
  },
  [3901603] = {
    EventsCurrentState = T.RT_382,
    StateEvent = {
      [1] = T.RT_383,
      [2] = {
        NextStateId = 3901604,
        TypeNextState = T.RT_95
      }
    },
    StateId = 3901603
  },
  [3901604] = {
    EventsCurrentState = T.RT_384,
    StateEvent = {
      [1] = {
        NextStateId = 3901603,
        TypeNextState = T.RT_385
      }
    },
    StateId = 3901604
  },
  [3901605] = {
    EventsCurrentState = T.RT_382,
    StateEvent = {
      [1] = T.RT_383,
      [2] = {
        NextStateId = 3901606,
        TypeNextState = T.RT_95
      }
    },
    StateId = 3901605
  },
  [3901606] = {
    EventsCurrentState = T.RT_384,
    StateEvent = {
      [1] = {
        NextStateId = 3901600,
        TypeNextState = T.RT_385
      }
    },
    StateId = 3901606
  },
  [3901700] = {
    EventsCurrentState = T.RT_171,
    StateEvent = {
      [1] = {
        NextStateId = 3901701,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_386
    },
    StateId = 3901700
  },
  [3901701] = {
    EventsCurrentState = T.RT_172,
    StateEvent = {
      [1] = T.RT_386,
      [2] = T.RT_387
    },
    StateId = 3901701
  },
  [3901702] = {
    EventsCurrentState = T.RT_172,
    StateEvent = {
      [1] = T.RT_387
    },
    StateId = 3901702
  },
  [3901800] = {
    EventsCurrentState = T.RT_372,
    StateEvent = {
      [1] = {
        NextStateId = 3901801,
        TypeNextState = T.RT_4
      },
      [2] = {
        NextStateId = 3901802,
        TypeNextState = T.RT_95
      }
    },
    StateId = 3901800
  },
  [3901801] = {
    EventsCurrentState = T.RT_373,
    StateEvent = T.RT_389,
    StateId = 3901801
  },
  [3901802] = {
    EventsCurrentState = T.RT_373,
    StateEvent = T.RT_389,
    StateId = 3901802
  },
  [3901803] = {StateId = 3901803},
  [3902000] = {
    EventsCurrentState = T.RT_390,
    StateEvent = {
      [1] = {
        NextStateId = 3902001,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3902000
  },
  [3902001] = {
    EventsCurrentState = {
      T.RT_161,
      T.RT_82
    },
    StateEvent = {
      [1] = {
        NextStateId = 3902002,
        TypeNextState = {
          ActiveRange = 2000,
          Type = "DistanceActive"
        }
      },
      [2] = T.RT_391
    },
    StateId = 3902001
  },
  [3902002] = {
    EventsCurrentState = T.RT_392,
    StateEvent = {
      [1] = {
        NextStateId = 3902001,
        TypeNextState = T.RT_393
      },
      [2] = T.RT_391
    },
    StateId = 3902002
  },
  [3902100] = {
    EventsCurrentState = T.RT_171,
    StateEvent = {
      [1] = {
        NextStateId = 3902101,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3902100
  },
  [3902101] = {
    EventsCurrentState = T.RT_172,
    StateEvent = {
      [1] = {
        NextStateId = 3902100,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3902101
  },
  [3902300] = {
    EventsCurrentState = T.RT_172,
    StateEvent = {
      [1] = T.RT_394,
      [2] = T.RT_395,
      [3] = T.RT_396
    },
    StateId = 3902300
  },
  [3902301] = {
    StateEvent = {
      [1] = T.RT_395,
      [2] = T.RT_397,
      [3] = T.RT_396
    },
    StateId = 3902301
  },
  [3902302] = {
    StateEvent = {
      [1] = T.RT_394,
      [2] = T.RT_397,
      [3] = T.RT_396
    },
    StateId = 3902302
  },
  [3902303] = {
    EventsCurrentState = {
      {
        Function = "StopVisionDetection"
      }
    },
    StateEvent = {
      [1] = {
        EventsNextState = {
          {
            Function = "ResumeVisionDetection"
          }
        },
        NextStateId = 3902300,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3902303
  },
  [3902400] = {
    EventsCurrentState = T.RT_172,
    StateEvent = {
      [1] = {
        NextStateId = 3902401,
        TypeNextState = T.RT_398
      },
      [2] = {
        NextStateId = 3902402,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3902400
  },
  [3902401] = {
    EventsCurrentState = T.RT_171,
    StateEvent = T.RT_400,
    StateId = 3902401
  },
  [3902402] = {
    EventsCurrentState = T.RT_171,
    StateEvent = T.RT_400,
    StateId = 3902402
  },
  [3902500] = {
    EventsCurrentState = T.RT_172,
    StateEvent = {
      [1] = T.RT_401,
      [2] = T.RT_402
    },
    StateId = 3902500
  },
  [3902501] = {
    StateEvent = {
      [1] = T.RT_402,
      [2] = T.RT_403
    },
    StateId = 3902501
  },
  [3902502] = {
    StateEvent = {
      [1] = T.RT_401,
      [2] = T.RT_403
    },
    StateId = 3902502
  },
  [3902700] = {
    StateEvent = {
      [1] = T.RT_404,
      [2] = T.RT_405,
      [3] = T.RT_406,
      [4] = {
        NextStateId = 3902708,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3902700
  },
  [3902701] = {
    StateEvent = {
      [1] = T.RT_407,
      [2] = T.RT_405,
      [3] = T.RT_406,
      [4] = T.RT_408,
      [5] = T.RT_409,
      [6] = T.RT_410
    },
    StateId = 3902701
  },
  [3902702] = {
    StateEvent = {
      [1] = T.RT_404,
      [2] = T.RT_407,
      [3] = T.RT_406,
      [4] = T.RT_408,
      [5] = T.RT_409,
      [6] = T.RT_410
    },
    StateId = 3902702
  },
  [3902703] = {
    StateEvent = {
      [1] = T.RT_404,
      [2] = T.RT_405,
      [3] = T.RT_407,
      [4] = T.RT_408,
      [5] = T.RT_409,
      [6] = T.RT_410
    },
    StateId = 3902703
  },
  [3902704] = {
    StateEvent = T.RT_412,
    StateId = 3902704
  },
  [3902705] = {
    StateEvent = T.RT_412,
    StateId = 3902705
  },
  [3902706] = {
    StateEvent = T.RT_412,
    StateId = 3902706
  },
  [3902707] = {StateId = 3902707},
  [3902708] = {
    StateEvent = {
      [1] = T.RT_407
    },
    StateId = 3902708
  },
  [3902710] = {
    StateEvent = {
      [1] = {
        NextStateId = 3902711,
        TypeNextState = T.RT_4
      },
      [2] = {
        NextStateId = 3902712,
        TypeNextState = T.RT_4
      },
      [3] = {
        NextStateId = 3902713,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3902710
  },
  [3902711] = {
    StateEvent = {
      [1] = T.RT_413,
      [2] = {
        NextStateId = 3902714,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3902711
  },
  [3902712] = {
    StateEvent = {
      [1] = T.RT_413,
      [2] = {
        NextStateId = 3902715,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3902712
  },
  [3902713] = {
    StateEvent = {
      [1] = T.RT_413,
      [2] = {
        NextStateId = 3902716,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3902713
  },
  [3902714] = {StateId = 3902714},
  [3902715] = {StateId = 3902715},
  [3902716] = {StateId = 3902716},
  [3902720] = {
    StateEvent = {
      [1] = {
        NextStateId = 3902721,
        TypeNextState = T.RT_4
      },
      [2] = {
        NextStateId = 3902722,
        TypeNextState = T.RT_4
      },
      [3] = {
        NextStateId = 3902723,
        TypeNextState = T.RT_4
      },
      [4] = {
        NextStateId = 3902724,
        TypeNextState = T.RT_4
      },
      [5] = {
        NextStateId = 3902725,
        TypeNextState = T.RT_4
      },
      [6] = {
        NextStateId = 3902726,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3902720
  },
  [3902721] = {
    StateEvent = T.RT_415,
    StateId = 3902721
  },
  [3902722] = {
    StateEvent = T.RT_415,
    StateId = 3902722
  },
  [3902723] = {
    StateEvent = T.RT_415,
    StateId = 3902723
  },
  [3902724] = {
    StateEvent = T.RT_417,
    StateId = 3902724
  },
  [3902725] = {
    StateEvent = T.RT_417,
    StateId = 3902725
  },
  [3902726] = {
    StateEvent = T.RT_417,
    StateId = 3902726
  },
  [3902727] = {StateId = 3902727},
  [3902750] = {
    StateEvent = {
      [1] = {
        NextStateId = 3902751,
        TypeNextState = T.RT_4
      },
      [2] = {
        NextStateId = 3902752,
        TypeNextState = T.RT_4
      },
      [3] = {
        NextStateId = 3902753,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3902750
  },
  [3902751] = {
    StateEvent = {
      [1] = T.RT_418,
      [2] = {
        NextStateId = 3902754,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3902751
  },
  [3902752] = {
    StateEvent = {
      [1] = T.RT_418,
      [2] = {
        NextStateId = 3902755,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3902752
  },
  [3902753] = {
    StateEvent = {
      [1] = T.RT_418,
      [2] = {
        NextStateId = 3902756,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3902753
  },
  [3902754] = {
    StateEvent = T.RT_420,
    StateId = 3902754
  },
  [3902755] = {
    StateEvent = T.RT_420,
    StateId = 3902755
  },
  [3902756] = {
    StateEvent = T.RT_420,
    StateId = 3902756
  },
  [3902757] = {
    StateEvent = {
      [1] = {
        NextStateId = 3902758,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3902757
  },
  [3902758] = {StateId = 3902758},
  [3902790] = {
    StateEvent = {
      [1] = {
        NextStateId = 3902791,
        TypeNextState = T.RT_4
      },
      [2] = {
        NextStateId = 3902794,
        TypeNextState = T.RT_4
      },
      [3] = {
        NextStateId = 3902797,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3902790
  },
  [3902791] = {
    StateEvent = {
      [1] = T.RT_421,
      [2] = T.RT_422
    },
    StateId = 3902791
  },
  [3902792] = {
    StateEvent = {
      [1] = {
        NextStateId = 3902793,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3902792
  },
  [3902793] = {StateId = 3902793},
  [3902794] = {
    StateEvent = {
      [1] = {
        NextStateId = 3902795,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_422,
      [3] = T.RT_421
    },
    StateId = 3902794
  },
  [3902795] = {
    StateEvent = {
      [1] = {
        NextStateId = 3902796,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3902795
  },
  [3902796] = {StateId = 3902796},
  [3902797] = {
    StateEvent = {
      [1] = {
        NextStateId = 3902798,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_422,
      [3] = T.RT_421
    },
    StateId = 3902797
  },
  [3902798] = {
    StateEvent = {
      [1] = {
        NextStateId = 3902799,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3902798
  },
  [3902799] = {StateId = 3902799},
  [3902800] = {
    StateEvent = {
      [1] = {
        NextStateId = 3902801,
        TypeNextState = T.RT_423
      }
    },
    StateId = 3902800
  },
  [3902801] = {
    StateEvent = {
      [1] = {
        NextStateId = 3902802,
        TypeNextState = T.RT_10
      }
    },
    StateId = 3902801
  },
  [3902802] = {StateId = 3902802},
  [3902803] = {
    StateEvent = {
      [1] = {
        NextStateId = 3902800,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3902803
  },
  [3902900] = {
    EventsCurrentState = T.RT_172,
    StateEvent = {
      [1] = T.RT_424,
      [2] = T.RT_425,
      [3] = {
        NextStateId = 3902903,
        TypeNextState = T.RT_3
      }
    },
    StateId = 3902900
  },
  [3902901] = {
    StateEvent = {
      [1] = T.RT_425,
      [2] = T.RT_426
    },
    StateId = 3902901
  },
  [3902902] = {
    StateEvent = {
      [1] = T.RT_424,
      [2] = T.RT_426
    },
    StateId = 3902902
  },
  [3902903] = {
    EventsCurrentState = T.RT_171,
    StateEvent = {
      [1] = {
        NextStateId = 3902900,
        TypeNextState = T.RT_227
      }
    },
    StateId = 3902903
  },
  [3903000] = {
    StateEvent = {
      [1] = {
        NextStateId = 3903001,
        TypeNextState = T.RT_3
      }
    },
    StateId = 3903000
  },
  [3903001] = {
    StateEvent = {
      [1] = {
        NextStateId = 3903002,
        TypeNextState = T.RT_10
      }
    },
    StateId = 3903001
  },
  [3903002] = {
    StateEvent = T.RT_428,
    StateId = 3903002
  },
  [3903003] = {
    StateEvent = T.RT_428,
    StateId = 3903003
  },
  [3903100] = {
    StateEvent = T.RT_431,
    StateId = 3903100
  },
  [3903101] = {
    StateEvent = {
      [1] = {
        NextStateId = 3903103,
        TypeNextState = {
          ActiveRange = 500,
          Type = "DistanceActive"
        }
      }
    },
    StateId = 3903101
  },
  [3903102] = {
    StateEvent = {
      [1] = {
        NextStateId = 3903103,
        TypeNextState = T.RT_3
      }
    },
    StateId = 3903102
  },
  [3903103] = {
    StateEvent = {
      [1] = {
        NextStateId = 3903104,
        TypeNextState = T.RT_10
      }
    },
    StateId = 3903103
  },
  [3903104] = {
    StateEvent = T.RT_431,
    StateId = 3903104
  },
  [3903200] = {
    StateEvent = {
      [1] = T.RT_432,
      [2] = T.RT_433,
      [3] = T.RT_434,
      [4] = {
        NextStateId = 3903208,
        TypeNextState = T.RT_4
      },
      [5] = T.RT_435,
      [6] = T.RT_436
    },
    StateId = 3903200
  },
  [3903201] = {
    StateEvent = {
      [1] = T.RT_437,
      [2] = T.RT_433,
      [3] = T.RT_434,
      [4] = T.RT_436,
      [5] = T.RT_438,
      [6] = T.RT_435
    },
    StateId = 3903201
  },
  [3903202] = {
    StateEvent = {
      [1] = T.RT_432,
      [2] = T.RT_437,
      [3] = T.RT_434,
      [4] = T.RT_436,
      [5] = T.RT_438,
      [6] = T.RT_435
    },
    StateId = 3903202
  },
  [3903203] = {
    StateEvent = {
      [1] = T.RT_432,
      [2] = T.RT_433,
      [3] = T.RT_437,
      [4] = T.RT_436,
      [5] = T.RT_438,
      [6] = T.RT_435
    },
    StateId = 3903203
  },
  [3903204] = {StateId = 3903204},
  [3903205] = {StateId = 3903205},
  [3903206] = {StateId = 3903206},
  [3903208] = {
    StateEvent = {
      [1] = T.RT_437
    },
    StateId = 3903208
  },
  [3903600] = {
    StateEvent = {
      [1] = {
        NextStateId = 3903601,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_439,
      [3] = T.RT_440
    },
    StateId = 3903600
  },
  [3903601] = {
    StateEvent = {
      [1] = {
        NextStateId = 3903602,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_439
    },
    StateId = 3903601
  },
  [3903602] = {
    StateEvent = {
      [1] = T.RT_439
    },
    StateId = 3903602
  },
  [3903603] = {
    StateEvent = {
      [1] = T.RT_440
    },
    StateId = 3903603
  },
  [3903604] = {
    StateEvent = {
      [1] = {
        NextStateId = 3903605,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3903604
  },
  [3903605] = {
    StateEvent = {
      [1] = {
        NextStateId = 3903600,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_439
    },
    StateId = 3903605
  },
  [3904200] = {
    StateEvent = {
      [1] = {
        NextStateId = 3904201,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3904200
  },
  [3904201] = {
    StateEvent = {
      [1] = {
        NextStateId = 3904202,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3904201
  },
  [3904202] = {
    StateEvent = {
      [1] = {
        NextStateId = 3904203,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3904202
  },
  [3904203] = {
    StateEvent = {
      [1] = {
        NextStateId = 3904204,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3904203
  },
  [3904204] = {StateId = 3904204},
  [3904300] = {
    StateEvent = {
      [1] = {
        NextStateId = 3904301,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3904300
  },
  [3904301] = {
    StateEvent = {
      [1] = {
        NextStateId = 3904302,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3904301
  },
  [3904302] = {StateId = 3904302},
  [3904400] = {
    StateEvent = {
      [1] = T.RT_441
    },
    StateId = 3904400
  },
  [3904401] = {
    StateEvent = {
      [1] = {
        NextStateId = 3904402,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3904401
  },
  [3904402] = {
    StateEvent = {
      [1] = {
        NextStateId = 3904403,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3904402
  },
  [3904403] = {
    StateEvent = {
      [1] = {
        NextStateId = 3904404,
        TypeNextState = T.RT_25
      }
    },
    StateId = 3904403
  },
  [3904404] = {
    StateEvent = {
      [1] = {
        NextStateId = 3904405,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3904404
  },
  [3904405] = {
    StateEvent = {
      [1] = {NextStateId = 3904406}
    },
    StateId = 3904405
  },
  [3904500] = {
    StateEvent = {
      [1] = {
        NextStateId = 3904501,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3904500
  },
  [3904501] = {
    StateEvent = {
      [1] = {
        NextStateId = 3904502,
        TypeNextState = T.RT_3
      }
    },
    StateId = 3904501
  },
  [3904502] = {
    StateEvent = {
      [1] = {
        NextStateId = 3904500,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_441
    },
    StateId = 3904502
  },
  [3904601] = {
    StateEvent = {
      [1] = {
        NextStateId = 3904602,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3904601
  },
  [3904602] = {
    StateEvent = {
      [1] = {
        NextStateId = 3904601,
        TypeNextState = T.RT_4
      }
    },
    StateId = 3904602
  },
  [4900101] = {
    EventsCurrentState = T.RT_172,
    StateEvent = {
      [1] = T.RT_444,
      [2] = T.RT_445
    },
    StateId = 4900101
  },
  [4900102] = {
    StateEvent = {
      [1] = T.RT_444
    },
    StateId = 4900102
  },
  [4900103] = {
    StateEvent = {
      [1] = T.RT_445
    },
    StateId = 4900103
  },
  [4900104] = {
    EventsCurrentState = T.RT_171,
    StateEvent = {
      [1] = {
        NextStateId = 4900101,
        TypeNextState = T.RT_364
      }
    },
    StateId = 4900104
  },
  [4900710] = {
    EventsCurrentState = T.RT_309,
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_311,
        NextStateId = 4900711,
        TypeNextState = T.RT_3
      },
      [2] = T.RT_446
    },
    StateId = 4900710
  },
  [4900711] = {
    EventsCurrentState = T.RT_316,
    StateEvent = {
      [1] = T.RT_447,
      [2] = T.RT_446
    },
    StateId = 4900711
  },
  [4900712] = {
    EventsCurrentState = T.RT_449,
    StateEvent = {
      [1] = T.RT_447
    },
    StateId = 4900712
  },
  [4900730] = {
    EventsCurrentState = {
      T.RT_1,
      T.RT_450,
      T.RT_451,
      T.RT_20,
      T.RT_57
    },
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_453,
        NextStateId = 4900731,
        TypeNextState = T.RT_3
      },
      [2] = T.RT_454
    },
    StateId = 4900730
  },
  [4900731] = {
    EventsCurrentState = {
      T.RT_17,
      T.RT_450,
      T.RT_455,
      T.RT_456,
      T.RT_457,
      T.RT_13
    },
    StateEvent = {
      [1] = T.RT_458,
      [2] = T.RT_454
    },
    StateId = 4900731
  },
  [4900732] = {
    EventsCurrentState = {
      T.RT_114,
      T.RT_448,
      T.RT_457,
      T.RT_22,
      T.RT_455,
      T.RT_57
    },
    StateEvent = {
      [1] = T.RT_458
    },
    StateId = 4900732
  },
  [4900750] = {
    EventsCurrentState = T.RT_459,
    StateEvent = T.RT_465,
    StateId = 4900750
  },
  [4900751] = {
    EventsCurrentState = T.RT_466,
    StateEvent = {
      [1] = T.RT_464,
      [2] = {
        EventsNextState = T.RT_468,
        NextStateId = 4900750,
        TypeNextState = T.RT_3
      },
      [3] = {
        EventsNextState = T.RT_468,
        NextStateId = 4900753,
        TypeNextState = T.RT_4
      }
    },
    StateId = 4900751
  },
  [4900752] = {
    EventsCurrentState = T.RT_449,
    StateId = 4900752
  },
  [4900753] = {
    EventsCurrentState = T.RT_459,
    StateEvent = T.RT_465,
    StateId = 4900753
  },
  [4900761] = {
    EventsCurrentState = T.RT_469,
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_463,
        NextStateId = 4900762,
        TypeNextState = T.RT_3
      }
    },
    StateId = 4900761
  },
  [4900762] = {
    EventsCurrentState = T.RT_469,
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_463,
        NextStateId = 4900763,
        TypeNextState = T.RT_3
      }
    },
    StateId = 4900762
  },
  [4900763] = {
    EventsCurrentState = T.RT_469,
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_463,
        NextStateId = 4900764,
        TypeNextState = T.RT_3
      }
    },
    StateId = 4900763
  },
  [4900764] = {
    EventsCurrentState = T.RT_469,
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_463,
        NextStateId = 4900761,
        TypeNextState = T.RT_3
      }
    },
    StateId = 4900764
  },
  [4900801] = {
    StateEvent = {
      [1] = {
        NextStateId = 4900802,
        TypeNextState = T.RT_3
      }
    },
    StateId = 4900801
  },
  [4900802] = {
    EventsCurrentState = T.RT_92,
    StateEvent = {
      [1] = {
        NextStateId = 4900801,
        TypeNextState = T.RT_8
      }
    },
    StateId = 4900802
  },
  [4901301] = {
    StateEvent = {
      [1] = {
        NextStateId = 4901302,
        TypeNextState = T.RT_4
      },
      [2] = T.RT_470
    },
    StateId = 4901301
  },
  [4901302] = {
    StateEvent = {
      [1] = T.RT_470,
      [2] = {
        NextStateId = 4901301,
        TypeNextState = T.RT_4
      }
    },
    StateId = 4901302
  },
  [4901303] = {StateId = 4901303},
  [4920010] = {
    EventsCurrentState = {
      T.RT_332,
      T.RT_17,
      T.RT_78,
      T.RT_13,
      T.RT_102
    },
    StateEvent = {
      [1] = T.RT_471,
      [2] = {
        NextStateId = 4920013,
        TypeNextState = T.RT_4
      }
    },
    StateId = 4920010
  },
  [4920011] = {
    EventsCurrentState = T.RT_472,
    StateEvent = {
      [1] = T.RT_473,
      [2] = T.RT_474,
      [3] = T.RT_475,
      [4] = T.RT_476
    },
    StateId = 4920011
  },
  [4920012] = {
    EventsCurrentState = {
      T.RT_332,
      T.RT_20,
      T.RT_102
    },
    StateEvent = {
      [1] = {
        NextStateId = 4920010,
        TypeNextState = {
          InteractiveId = 912,
          Type = "Interactive"
        }
      },
      [2] = T.RT_471
    },
    StateId = 4920012
  },
  [4920013] = {
    EventsCurrentState = T.RT_472,
    StateEvent = {
      [1] = T.RT_474,
      [2] = T.RT_473
    },
    StateId = 4920013
  },
  [4920014] = {
    EventsCurrentState = T.RT_29,
    StateEvent = {
      [1] = T.RT_471,
      [2] = T.RT_476
    },
    StateId = 4920014
  },
  [4920015] = {
    EventsCurrentState = T.RT_29,
    StateEvent = {
      [1] = T.RT_471,
      [2] = T.RT_475
    },
    StateId = 4920015
  },
  [6100171] = {
    EventsCurrentState = {
      T.RT_114,
      T.RT_535
    },
    StateId = 6100171
  },
  [7040311] = {
    StateEvent = {
      [1] = T.RT_584,
      [2] = T.RT_587,
      [3] = T.RT_585,
      [4] = T.RT_586
    },
    StateId = 7040311
  },
  [7040321] = {
    StateEvent = {
      [1] = T.RT_585,
      [2] = T.RT_587,
      [3] = T.RT_583,
      [4] = T.RT_586
    },
    StateId = 7040321
  },
  [7040331] = {
    StateEvent = {
      [1] = T.RT_586,
      [2] = T.RT_587,
      [3] = T.RT_583,
      [4] = T.RT_584
    },
    StateId = 7040331
  },
  [7040341] = {
    StateEvent = {
      [1] = T.RT_587,
      [2] = T.RT_583,
      [3] = T.RT_584,
      [4] = T.RT_585
    },
    StateId = 7040341
  },
  [8020110] = {
    EventsCurrentState = T.RT_459,
    StateEvent = {
      [1] = {
        NextStateId = 8020112,
        TypeNextState = T.RT_43
      }
    },
    StateId = 8020110
  },
  [8020111] = {
    EventsCurrentState = T.RT_466,
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_468,
        NextStateId = 8020110,
        TypeNextState = T.RT_3
      }
    },
    StateId = 8020111
  },
  [8020112] = {
    EventsCurrentState = T.RT_449,
    StateEvent = {
      [1] = {
        NextStateId = 8020111,
        TypeNextState = T.RT_25
      }
    },
    StateId = 8020112
  },
  [9020001] = {
    EventsCurrentState = T.RT_2,
    StateEvent = {
      [1] = {
        EventsNextState = T.RT_6,
        NextStateId = 9020002,
        TypeNextState = T.RT_3
      }
    },
    StateId = 9020001
  },
  [9020002] = {
    StateEvent = {
      [1] = {
        NextStateId = 9020001,
        TypeNextState = T.RT_10
      }
    },
    StateId = 9020002
  },
  [9020003] = {
    EventsCurrentState = T.RT_127,
    StateEvent = T.RT_643,
    StateId = 9020003
  },
  [9020004] = {
    EventsCurrentState = T.RT_127,
    StateEvent = T.RT_643,
    StateId = 9020004
  },
  [9020005] = {
    EventsCurrentState = T.RT_127,
    StateEvent = T.RT_643,
    StateId = 9020005
  },
  [9020006] = {
    EventsCurrentState = T.RT_127,
    StateEvent = T.RT_643,
    StateId = 9020006
  },
  [9020007] = {
    EventsCurrentState = T.RT_127,
    StateEvent = T.RT_643,
    StateId = 9020007
  },
  [9020008] = {
    EventsCurrentState = T.RT_127,
    StateEvent = T.RT_643,
    StateId = 9020008
  },
  [9020009] = {
    EventsCurrentState = T.RT_127,
    StateEvent = T.RT_643,
    StateId = 9020009
  },
  [9020010] = {
    EventsCurrentState = T.RT_127,
    StateEvent = T.RT_643,
    StateId = 9020010
  },
  [9020011] = {
    EventsCurrentState = T.RT_127,
    StateEvent = T.RT_643,
    StateId = 9020011
  },
  [9020012] = {
    EventsCurrentState = T.RT_127,
    StateEvent = T.RT_643,
    StateId = 9020012
  },
  [9020013] = {
    EventsCurrentState = T.RT_127,
    StateEvent = T.RT_643,
    StateId = 9020013
  },
  [9020014] = {
    EventsCurrentState = T.RT_127,
    StateEvent = T.RT_643,
    StateId = 9020014
  },
  [9020015] = {
    EventsCurrentState = T.RT_127,
    StateEvent = T.RT_643,
    StateId = 9020015
  },
  [9020016] = {
    EventsCurrentState = T.RT_127,
    StateEvent = T.RT_643,
    StateId = 9020016
  },
  [9020017] = {
    EventsCurrentState = T.RT_127,
    StateEvent = T.RT_643,
    StateId = 9020017
  },
  [10613011] = {
    StateEvent = {
      [1] = T.RT_63,
      [2] = T.RT_62,
      [3] = {
        NextStateId = 1061301,
        TypeNextState = T.RT_65
      }
    },
    StateId = 10613011
  },
  [10613021] = {
    StateEvent = {
      [1] = T.RT_63,
      [2] = T.RT_61,
      [3] = {
        NextStateId = 1061302,
        TypeNextState = T.RT_65
      }
    },
    StateId = 10613021
  },
  [10613211] = {
    StateEvent = {
      [1] = T.RT_72,
      [2] = {
        NextStateId = 1061323,
        TypeNextState = {
          NeedCountDown = true,
          Param = 7,
          Type = "Time"
        }
      }
    },
    StateId = 10613211
  },
  [11301170] = {
    StateEvent = {
      [1] = {
        NextStateId = 11301171,
        TypeNextState = T.RT_4
      }
    },
    StateId = 11301170
  },
  [11301171] = {
    StateEvent = {
      [1] = {
        NextStateId = 11301170,
        TypeNextState = T.RT_4
      }
    },
    StateId = 11301171
  },
  [11301180] = {
    StateEvent = {
      [1] = {
        NextStateId = 11301181,
        TypeNextState = T.RT_3
      }
    },
    StateId = 11301180
  },
  [11301181] = {StateId = 11301181},
  [11301190] = {
    StateEvent = {
      [1] = {
        NextStateId = 11301191,
        TypeNextState = T.RT_3
      }
    },
    StateId = 11301190
  },
  [11301191] = {StateId = 11301191},
  [11301200] = {
    StateEvent = {
      [1] = {
        NextStateId = 11301201,
        TypeNextState = T.RT_3
      },
      [2] = {
        NextStateId = 11301202,
        TypeNextState = T.RT_4
      }
    },
    StateId = 11301200
  },
  [11301201] = {StateId = 11301201},
  [11301202] = {
    StateEvent = {
      [1] = {
        NextStateId = 11301200,
        TypeNextState = T.RT_4
      }
    },
    StateId = 11301202
  },
  [11301210] = {
    StateEvent = {
      [1] = {
        NextStateId = 11301211,
        TypeNextState = T.RT_3
      }
    },
    StateId = 11301210
  },
  [11301211] = {StateId = 11301211},
  [11301220] = {
    StateEvent = {
      [1] = {
        NextStateId = 11301221,
        TypeNextState = T.RT_4
      }
    },
    StateId = 11301220
  },
  [11301221] = {
    StateEvent = {
      [1] = {
        NextStateId = 11301222,
        TypeNextState = T.RT_4
      }
    },
    StateId = 11301221
  },
  [11301222] = {
    StateEvent = {
      [1] = {
        NextStateId = 11301223,
        TypeNextState = T.RT_4
      }
    },
    StateId = 11301222
  },
  [11301223] = {
    StateEvent = {
      [1] = {
        NextStateId = 11301224,
        TypeNextState = T.RT_4
      }
    },
    StateId = 11301223
  },
  [11301224] = {
    StateEvent = {
      [1] = {
        NextStateId = 11301225,
        TypeNextState = T.RT_4
      }
    },
    StateId = 11301224
  },
  [11301225] = {StateId = 11301225},
  [11301230] = {
    EventsCurrentState = {
      T.RT_119,
      T.RT_120,
      T.RT_121,
      T.RT_122,
      T.RT_123
    },
    StateEvent = {
      [1] = T.RT_124,
      [2] = T.RT_125
    },
    StateId = 11301230
  },
  [11301231] = {
    EventsCurrentState = {
      T.RT_119,
      T.RT_120,
      T.RT_121,
      T.RT_122,
      {
        EffectId = 900071,
        Function = "PlayFX",
        Tag = "GearS"
      }
    },
    StateEvent = {
      [1] = T.RT_126,
      [2] = T.RT_125
    },
    StateId = 11301231
  },
  [11301232] = {
    EventsCurrentState = {
      T.RT_123,
      {
        EffectId = 900067,
        Function = "PlayFX",
        Tag = "GearR1"
      },
      {
        EffectId = 900068,
        Function = "PlayFX",
        Tag = "GearR2"
      },
      {
        EffectId = 900069,
        Function = "PlayFX",
        Tag = "GearR3"
      },
      {
        EffectId = 900070,
        Function = "PlayFX",
        Tag = "GearR4"
      }
    },
    StateEvent = {
      [1] = T.RT_126,
      [2] = T.RT_124
    },
    StateId = 11301232
  },
  [11301250] = {
    EventsCurrentState = {
      {
        EffectId = 900065,
        Function = "PlayFX",
        Tag = "Boss"
      }
    },
    StateEvent = {
      [1] = {
        NextStateId = 11301251,
        TypeNextState = T.RT_4
      }
    },
    StateId = 11301250
  },
  [11301260] = {
    StateEvent = {
      [1] = {
        NextStateId = 11301261,
        TypeNextState = T.RT_4
      }
    },
    StateId = 11301260
  },
  [11301261] = {
    StateEvent = {
      [1] = {
        NextStateId = 11301260,
        TypeNextState = T.RT_4
      }
    },
    StateId = 11301261
  },
  [11301270] = {
    StateEvent = {
      [1] = {
        NextStateId = 11301271,
        TypeNextState = T.RT_3
      }
    },
    StateId = 11301270
  },
  [11301271] = {StateId = 11301271},
  [11301280] = {
    StateEvent = {
      [1] = {
        NextStateId = 11301281,
        TypeNextState = T.RT_3
      }
    },
    StateId = 11301280
  },
  [11301281] = {
    StateEvent = {
      [1] = {
        NextStateId = 11301280,
        TypeNextState = T.RT_4
      }
    },
    StateId = 11301281
  },
  [12103280] = {
    StateEvent = {
      [1] = {
        NextStateId = 12103281,
        TypeNextState = T.RT_184
      },
      [2] = {
        NextStateId = 12103282,
        TypeNextState = T.RT_185
      }
    },
    StateId = 12103280
  },
  [12103281] = {StateId = 12103281},
  [12103282] = {StateId = 12103282}
})
