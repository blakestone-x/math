import CCTBridge
import CCTRows00
import CCTRows01
import CCTRows02
import CCTRows03
import CCTRows04
import CCTRows05
import CCTRows06
import CCTRows07
import CCTRows08
import CCTRows09
import CCTRows10
import CCTRows11
import CCTRows12
import CCTRows13
set_option maxRecDepth 10000
set_option maxHeartbeats 20000000
namespace CCTExact
theorem all_cert : ∀ i : Fin 196, rowCheck i ∧ boundsCheck i ∧ modCheck i ∧ packedBoundCheck i := by
  intro i
  fin_cases i
  · exact rowCert_0
  · exact rowCert_1
  · exact rowCert_2
  · exact rowCert_3
  · exact rowCert_4
  · exact rowCert_5
  · exact rowCert_6
  · exact rowCert_7
  · exact rowCert_8
  · exact rowCert_9
  · exact rowCert_10
  · exact rowCert_11
  · exact rowCert_12
  · exact rowCert_13
  · exact rowCert_14
  · exact rowCert_15
  · exact rowCert_16
  · exact rowCert_17
  · exact rowCert_18
  · exact rowCert_19
  · exact rowCert_20
  · exact rowCert_21
  · exact rowCert_22
  · exact rowCert_23
  · exact rowCert_24
  · exact rowCert_25
  · exact rowCert_26
  · exact rowCert_27
  · exact rowCert_28
  · exact rowCert_29
  · exact rowCert_30
  · exact rowCert_31
  · exact rowCert_32
  · exact rowCert_33
  · exact rowCert_34
  · exact rowCert_35
  · exact rowCert_36
  · exact rowCert_37
  · exact rowCert_38
  · exact rowCert_39
  · exact rowCert_40
  · exact rowCert_41
  · exact rowCert_42
  · exact rowCert_43
  · exact rowCert_44
  · exact rowCert_45
  · exact rowCert_46
  · exact rowCert_47
  · exact rowCert_48
  · exact rowCert_49
  · exact rowCert_50
  · exact rowCert_51
  · exact rowCert_52
  · exact rowCert_53
  · exact rowCert_54
  · exact rowCert_55
  · exact rowCert_56
  · exact rowCert_57
  · exact rowCert_58
  · exact rowCert_59
  · exact rowCert_60
  · exact rowCert_61
  · exact rowCert_62
  · exact rowCert_63
  · exact rowCert_64
  · exact rowCert_65
  · exact rowCert_66
  · exact rowCert_67
  · exact rowCert_68
  · exact rowCert_69
  · exact rowCert_70
  · exact rowCert_71
  · exact rowCert_72
  · exact rowCert_73
  · exact rowCert_74
  · exact rowCert_75
  · exact rowCert_76
  · exact rowCert_77
  · exact rowCert_78
  · exact rowCert_79
  · exact rowCert_80
  · exact rowCert_81
  · exact rowCert_82
  · exact rowCert_83
  · exact rowCert_84
  · exact rowCert_85
  · exact rowCert_86
  · exact rowCert_87
  · exact rowCert_88
  · exact rowCert_89
  · exact rowCert_90
  · exact rowCert_91
  · exact rowCert_92
  · exact rowCert_93
  · exact rowCert_94
  · exact rowCert_95
  · exact rowCert_96
  · exact rowCert_97
  · exact rowCert_98
  · exact rowCert_99
  · exact rowCert_100
  · exact rowCert_101
  · exact rowCert_102
  · exact rowCert_103
  · exact rowCert_104
  · exact rowCert_105
  · exact rowCert_106
  · exact rowCert_107
  · exact rowCert_108
  · exact rowCert_109
  · exact rowCert_110
  · exact rowCert_111
  · exact rowCert_112
  · exact rowCert_113
  · exact rowCert_114
  · exact rowCert_115
  · exact rowCert_116
  · exact rowCert_117
  · exact rowCert_118
  · exact rowCert_119
  · exact rowCert_120
  · exact rowCert_121
  · exact rowCert_122
  · exact rowCert_123
  · exact rowCert_124
  · exact rowCert_125
  · exact rowCert_126
  · exact rowCert_127
  · exact rowCert_128
  · exact rowCert_129
  · exact rowCert_130
  · exact rowCert_131
  · exact rowCert_132
  · exact rowCert_133
  · exact rowCert_134
  · exact rowCert_135
  · exact rowCert_136
  · exact rowCert_137
  · exact rowCert_138
  · exact rowCert_139
  · exact rowCert_140
  · exact rowCert_141
  · exact rowCert_142
  · exact rowCert_143
  · exact rowCert_144
  · exact rowCert_145
  · exact rowCert_146
  · exact rowCert_147
  · exact rowCert_148
  · exact rowCert_149
  · exact rowCert_150
  · exact rowCert_151
  · exact rowCert_152
  · exact rowCert_153
  · exact rowCert_154
  · exact rowCert_155
  · exact rowCert_156
  · exact rowCert_157
  · exact rowCert_158
  · exact rowCert_159
  · exact rowCert_160
  · exact rowCert_161
  · exact rowCert_162
  · exact rowCert_163
  · exact rowCert_164
  · exact rowCert_165
  · exact rowCert_166
  · exact rowCert_167
  · exact rowCert_168
  · exact rowCert_169
  · exact rowCert_170
  · exact rowCert_171
  · exact rowCert_172
  · exact rowCert_173
  · exact rowCert_174
  · exact rowCert_175
  · exact rowCert_176
  · exact rowCert_177
  · exact rowCert_178
  · exact rowCert_179
  · exact rowCert_180
  · exact rowCert_181
  · exact rowCert_182
  · exact rowCert_183
  · exact rowCert_184
  · exact rowCert_185
  · exact rowCert_186
  · exact rowCert_187
  · exact rowCert_188
  · exact rowCert_189
  · exact rowCert_190
  · exact rowCert_191
  · exact rowCert_192
  · exact rowCert_193
  · exact rowCert_194
  · exact rowCert_195
theorem actual_inverse : Kmod * Bmod = 1 := packed_cert_implies_inverse all_cert
theorem actual_integer_nonsingular : Kint.det ≠ 0 := det_nonzero_of_cert all_cert
theorem actual_real_nonsingular : Kreal.det ≠ 0 := real_det_nonzero_of_cert all_cert
theorem actual_Haagerup_no_neg_one (v : Fin 196 → ℝ) (hv : Lambda.mulVec v = -v) : v=0 :=
  no_neg_one_eigenvector_of_cert all_cert v hv
#print axioms all_cert
#print axioms actual_inverse
#print axioms actual_integer_nonsingular
#print axioms actual_real_nonsingular
#print axioms actual_Haagerup_no_neg_one
end CCTExact
