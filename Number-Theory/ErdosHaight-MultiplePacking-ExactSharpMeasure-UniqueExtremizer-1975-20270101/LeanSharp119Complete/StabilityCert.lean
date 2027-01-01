import StabilityCellChunk0
import StabilityCellChunk1
import StabilityCellChunk2
import StabilityCellChunk3
import StabilityCellChunk4
import StabilityCellChunk5
import StabilityCellChunk6
import StabilityCellChunk7
import StabilityCellChunk8
import StabilityCellChunk9
import StabilityCellChunk10
import StabilityGridFinal
namespace HaightStability
set_option maxRecDepth 40000
set_option maxHeartbeats 0
theorem cells_correct (k:Fin 343) : CCell k := by
  by_cases h0:k.val<8
  · have H:=cell_cert_0 ⟨k.val-0,by omega⟩
    have he:(⟨0+(k.val-0),by omega⟩:Fin 343)=k:=Fin.ext (by change 0+(k.val-0)=k.val;omega)
    simpa only [he] using H
  by_cases h8:k.val<16
  · have H:=cell_cert_8 ⟨k.val-8,by omega⟩
    have he:(⟨8+(k.val-8),by omega⟩:Fin 343)=k:=Fin.ext (by change 8+(k.val-8)=k.val;omega)
    simpa only [he] using H
  by_cases h16:k.val<24
  · have H:=cell_cert_16 ⟨k.val-16,by omega⟩
    have he:(⟨16+(k.val-16),by omega⟩:Fin 343)=k:=Fin.ext (by change 16+(k.val-16)=k.val;omega)
    simpa only [he] using H
  by_cases h24:k.val<32
  · have H:=cell_cert_24 ⟨k.val-24,by omega⟩
    have he:(⟨24+(k.val-24),by omega⟩:Fin 343)=k:=Fin.ext (by change 24+(k.val-24)=k.val;omega)
    simpa only [he] using H
  by_cases h32:k.val<40
  · have H:=cell_cert_32 ⟨k.val-32,by omega⟩
    have he:(⟨32+(k.val-32),by omega⟩:Fin 343)=k:=Fin.ext (by change 32+(k.val-32)=k.val;omega)
    simpa only [he] using H
  by_cases h40:k.val<48
  · have H:=cell_cert_40 ⟨k.val-40,by omega⟩
    have he:(⟨40+(k.val-40),by omega⟩:Fin 343)=k:=Fin.ext (by change 40+(k.val-40)=k.val;omega)
    simpa only [he] using H
  by_cases h48:k.val<56
  · have H:=cell_cert_48 ⟨k.val-48,by omega⟩
    have he:(⟨48+(k.val-48),by omega⟩:Fin 343)=k:=Fin.ext (by change 48+(k.val-48)=k.val;omega)
    simpa only [he] using H
  by_cases h56:k.val<64
  · have H:=cell_cert_56 ⟨k.val-56,by omega⟩
    have he:(⟨56+(k.val-56),by omega⟩:Fin 343)=k:=Fin.ext (by change 56+(k.val-56)=k.val;omega)
    simpa only [he] using H
  by_cases h64:k.val<72
  · have H:=cell_cert_64 ⟨k.val-64,by omega⟩
    have he:(⟨64+(k.val-64),by omega⟩:Fin 343)=k:=Fin.ext (by change 64+(k.val-64)=k.val;omega)
    simpa only [he] using H
  by_cases h72:k.val<80
  · have H:=cell_cert_72 ⟨k.val-72,by omega⟩
    have he:(⟨72+(k.val-72),by omega⟩:Fin 343)=k:=Fin.ext (by change 72+(k.val-72)=k.val;omega)
    simpa only [he] using H
  by_cases h80:k.val<88
  · have H:=cell_cert_80 ⟨k.val-80,by omega⟩
    have he:(⟨80+(k.val-80),by omega⟩:Fin 343)=k:=Fin.ext (by change 80+(k.val-80)=k.val;omega)
    simpa only [he] using H
  by_cases h88:k.val<96
  · have H:=cell_cert_88 ⟨k.val-88,by omega⟩
    have he:(⟨88+(k.val-88),by omega⟩:Fin 343)=k:=Fin.ext (by change 88+(k.val-88)=k.val;omega)
    simpa only [he] using H
  by_cases h96:k.val<104
  · have H:=cell_cert_96 ⟨k.val-96,by omega⟩
    have he:(⟨96+(k.val-96),by omega⟩:Fin 343)=k:=Fin.ext (by change 96+(k.val-96)=k.val;omega)
    simpa only [he] using H
  by_cases h104:k.val<112
  · have H:=cell_cert_104 ⟨k.val-104,by omega⟩
    have he:(⟨104+(k.val-104),by omega⟩:Fin 343)=k:=Fin.ext (by change 104+(k.val-104)=k.val;omega)
    simpa only [he] using H
  by_cases h112:k.val<120
  · have H:=cell_cert_112 ⟨k.val-112,by omega⟩
    have he:(⟨112+(k.val-112),by omega⟩:Fin 343)=k:=Fin.ext (by change 112+(k.val-112)=k.val;omega)
    simpa only [he] using H
  by_cases h120:k.val<128
  · have H:=cell_cert_120 ⟨k.val-120,by omega⟩
    have he:(⟨120+(k.val-120),by omega⟩:Fin 343)=k:=Fin.ext (by change 120+(k.val-120)=k.val;omega)
    simpa only [he] using H
  by_cases h128:k.val<136
  · have H:=cell_cert_128 ⟨k.val-128,by omega⟩
    have he:(⟨128+(k.val-128),by omega⟩:Fin 343)=k:=Fin.ext (by change 128+(k.val-128)=k.val;omega)
    simpa only [he] using H
  by_cases h136:k.val<144
  · have H:=cell_cert_136 ⟨k.val-136,by omega⟩
    have he:(⟨136+(k.val-136),by omega⟩:Fin 343)=k:=Fin.ext (by change 136+(k.val-136)=k.val;omega)
    simpa only [he] using H
  by_cases h144:k.val<152
  · have H:=cell_cert_144 ⟨k.val-144,by omega⟩
    have he:(⟨144+(k.val-144),by omega⟩:Fin 343)=k:=Fin.ext (by change 144+(k.val-144)=k.val;omega)
    simpa only [he] using H
  by_cases h152:k.val<160
  · have H:=cell_cert_152 ⟨k.val-152,by omega⟩
    have he:(⟨152+(k.val-152),by omega⟩:Fin 343)=k:=Fin.ext (by change 152+(k.val-152)=k.val;omega)
    simpa only [he] using H
  by_cases h160:k.val<168
  · have H:=cell_cert_160 ⟨k.val-160,by omega⟩
    have he:(⟨160+(k.val-160),by omega⟩:Fin 343)=k:=Fin.ext (by change 160+(k.val-160)=k.val;omega)
    simpa only [he] using H
  by_cases h168:k.val<176
  · have H:=cell_cert_168 ⟨k.val-168,by omega⟩
    have he:(⟨168+(k.val-168),by omega⟩:Fin 343)=k:=Fin.ext (by change 168+(k.val-168)=k.val;omega)
    simpa only [he] using H
  by_cases h176:k.val<184
  · have H:=cell_cert_176 ⟨k.val-176,by omega⟩
    have he:(⟨176+(k.val-176),by omega⟩:Fin 343)=k:=Fin.ext (by change 176+(k.val-176)=k.val;omega)
    simpa only [he] using H
  by_cases h184:k.val<192
  · have H:=cell_cert_184 ⟨k.val-184,by omega⟩
    have he:(⟨184+(k.val-184),by omega⟩:Fin 343)=k:=Fin.ext (by change 184+(k.val-184)=k.val;omega)
    simpa only [he] using H
  by_cases h192:k.val<200
  · have H:=cell_cert_192 ⟨k.val-192,by omega⟩
    have he:(⟨192+(k.val-192),by omega⟩:Fin 343)=k:=Fin.ext (by change 192+(k.val-192)=k.val;omega)
    simpa only [he] using H
  by_cases h200:k.val<208
  · have H:=cell_cert_200 ⟨k.val-200,by omega⟩
    have he:(⟨200+(k.val-200),by omega⟩:Fin 343)=k:=Fin.ext (by change 200+(k.val-200)=k.val;omega)
    simpa only [he] using H
  by_cases h208:k.val<216
  · have H:=cell_cert_208 ⟨k.val-208,by omega⟩
    have he:(⟨208+(k.val-208),by omega⟩:Fin 343)=k:=Fin.ext (by change 208+(k.val-208)=k.val;omega)
    simpa only [he] using H
  by_cases h216:k.val<224
  · have H:=cell_cert_216 ⟨k.val-216,by omega⟩
    have he:(⟨216+(k.val-216),by omega⟩:Fin 343)=k:=Fin.ext (by change 216+(k.val-216)=k.val;omega)
    simpa only [he] using H
  by_cases h224:k.val<232
  · have H:=cell_cert_224 ⟨k.val-224,by omega⟩
    have he:(⟨224+(k.val-224),by omega⟩:Fin 343)=k:=Fin.ext (by change 224+(k.val-224)=k.val;omega)
    simpa only [he] using H
  by_cases h232:k.val<240
  · have H:=cell_cert_232 ⟨k.val-232,by omega⟩
    have he:(⟨232+(k.val-232),by omega⟩:Fin 343)=k:=Fin.ext (by change 232+(k.val-232)=k.val;omega)
    simpa only [he] using H
  by_cases h240:k.val<248
  · have H:=cell_cert_240 ⟨k.val-240,by omega⟩
    have he:(⟨240+(k.val-240),by omega⟩:Fin 343)=k:=Fin.ext (by change 240+(k.val-240)=k.val;omega)
    simpa only [he] using H
  by_cases h248:k.val<256
  · have H:=cell_cert_248 ⟨k.val-248,by omega⟩
    have he:(⟨248+(k.val-248),by omega⟩:Fin 343)=k:=Fin.ext (by change 248+(k.val-248)=k.val;omega)
    simpa only [he] using H
  by_cases h256:k.val<264
  · have H:=cell_cert_256 ⟨k.val-256,by omega⟩
    have he:(⟨256+(k.val-256),by omega⟩:Fin 343)=k:=Fin.ext (by change 256+(k.val-256)=k.val;omega)
    simpa only [he] using H
  by_cases h264:k.val<272
  · have H:=cell_cert_264 ⟨k.val-264,by omega⟩
    have he:(⟨264+(k.val-264),by omega⟩:Fin 343)=k:=Fin.ext (by change 264+(k.val-264)=k.val;omega)
    simpa only [he] using H
  by_cases h272:k.val<280
  · have H:=cell_cert_272 ⟨k.val-272,by omega⟩
    have he:(⟨272+(k.val-272),by omega⟩:Fin 343)=k:=Fin.ext (by change 272+(k.val-272)=k.val;omega)
    simpa only [he] using H
  by_cases h280:k.val<288
  · have H:=cell_cert_280 ⟨k.val-280,by omega⟩
    have he:(⟨280+(k.val-280),by omega⟩:Fin 343)=k:=Fin.ext (by change 280+(k.val-280)=k.val;omega)
    simpa only [he] using H
  by_cases h288:k.val<296
  · have H:=cell_cert_288 ⟨k.val-288,by omega⟩
    have he:(⟨288+(k.val-288),by omega⟩:Fin 343)=k:=Fin.ext (by change 288+(k.val-288)=k.val;omega)
    simpa only [he] using H
  by_cases h296:k.val<304
  · have H:=cell_cert_296 ⟨k.val-296,by omega⟩
    have he:(⟨296+(k.val-296),by omega⟩:Fin 343)=k:=Fin.ext (by change 296+(k.val-296)=k.val;omega)
    simpa only [he] using H
  by_cases h304:k.val<312
  · have H:=cell_cert_304 ⟨k.val-304,by omega⟩
    have he:(⟨304+(k.val-304),by omega⟩:Fin 343)=k:=Fin.ext (by change 304+(k.val-304)=k.val;omega)
    simpa only [he] using H
  by_cases h312:k.val<320
  · have H:=cell_cert_312 ⟨k.val-312,by omega⟩
    have he:(⟨312+(k.val-312),by omega⟩:Fin 343)=k:=Fin.ext (by change 312+(k.val-312)=k.val;omega)
    simpa only [he] using H
  by_cases h320:k.val<328
  · have H:=cell_cert_320 ⟨k.val-320,by omega⟩
    have he:(⟨320+(k.val-320),by omega⟩:Fin 343)=k:=Fin.ext (by change 320+(k.val-320)=k.val;omega)
    simpa only [he] using H
  by_cases h328:k.val<336
  · have H:=cell_cert_328 ⟨k.val-328,by omega⟩
    have he:(⟨328+(k.val-328),by omega⟩:Fin 343)=k:=Fin.ext (by change 328+(k.val-328)=k.val;omega)
    simpa only [he] using H
  have H:=cell_cert_336 ⟨k.val-336,by omega⟩
  have he:(⟨336+(k.val-336),by omega⟩:Fin 343)=k:=Fin.ext (by change 336+(k.val-336)=k.val;omega)
  simpa only [he] using H
theorem certified : Certified := ⟨grid_correct,cells_correct⟩
end HaightStability

#print axioms HaightStability.cells_correct
#print axioms HaightStability.certified
