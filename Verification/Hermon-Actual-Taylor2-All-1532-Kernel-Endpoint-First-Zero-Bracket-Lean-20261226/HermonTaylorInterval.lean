import HermonInterval
import HermonTaylor2
open Set
namespace Hermon
def tH : ℤ := 1000
def th : ℤ := fixedS/tH
def tHalf : ℤ := th*th/(2*fixedS)
def tStep : FixedInterval := fexact th
def tHalfStep : FixedInterval := fexact tHalf
def tStepHi : ℤ := fixedS-th+th*th/(2*fixedS)
def tStepLo : ℤ := tStepHi-(-(-(th^3)/(6*fixedS^2)))
def tExpStep : FixedInterval := ⟨tStepLo,tStepHi⟩
def tQuad (n : ℕ) : FixedInterval := let x := (n:ℤ)*th; fexact (x+x*x/(2*fixedS))
def tCquad (n : ℕ) : FixedInterval := let x := (n:ℤ)*th; fexact (fixedS-x*x/(2*fixedS))
def tFixedNext (n : ℕ) (s : FixedState) : FixedState :=
  let b := fsub fOne (fmul s.e (tQuad n))
  let c := fmul (fneg s.e) (tCquad n)
  let eb := fmul s.e b
  let ev := fmul s.e s.w
  let bv := fmul b s.v
  ⟨fmul s.e tExpStep,
   fadd (fsub s.v (fmul tStep ev)) (fmul tHalfStep (fsub ev (fmul eb s.v))),
   fadd (fadd s.w (fmul tStep bv)) (fmul tHalfStep (fsub (fmul c s.v) (fmul eb s.w)))⟩
def tFixedAt : ℕ→FixedState
| 0 => fixedInit
| n+1 => tFixedNext n (tFixedAt n)
def tFixedRun (start : ℕ) (s : FixedState) : ℕ→FixedState
| 0 => s
| k+1 => tFixedRun (start+1) (tFixedNext start s) k
theorem tFixedRun_from_at (start k : ℕ) :
    tFixedRun start (tFixedAt start) k=tFixedAt (start+k) := by
  induction k generalizing start with
  | zero => simp [tFixedRun]
  | succ k ih =>
    rw [tFixedRun,←tFixedAt,ih]
    congr 1
    omega
theorem tStep_sound : Contains tStep (1/1000) := by norm_num [Contains,tStep,fexact,th,tH,fixedS]
theorem tHalfStep_sound : Contains tHalfStep ((1/1000:ℝ)^2/2) := by
  norm_num [Contains,tHalfStep,tHalf,th,tH,fexact,fixedS]
theorem tExpStep_sound : Contains tExpStep (Real.exp (-(1/1000))) := by
  have hl := expNeg_taylor3 (1/1000) (by norm_num)
  have hu := expNeg_taylor2 (1/1000) (by norm_num)
  norm_num [Contains,tExpStep,tStepLo,tStepHi,th,tH,fixedS]
  constructor <;> linarith
theorem tQuad_exact (n : ℕ) : ((n:ℤ)*th)*((n:ℤ)*th)/(2*fixedS) = (n:ℤ)^2*500000000000 := by
  have hcalc : ((n:ℤ)*th)*((n:ℤ)*th) = ((n:ℤ)^2*500000000000)*(2*fixedS) := by
    norm_num [th,tH,fixedS]
    ring
  rw [hcalc, Int.mul_ediv_cancel _ (by norm_num [fixedS])]
theorem tQuad_sound (n : ℕ) :
    Contains (tQuad n) ((n:ℝ)/1000+((n:ℝ)/1000)^2/2) := by
  unfold tQuad
  dsimp only
  rw [tQuad_exact]
  unfold Contains fexact
  push_cast
  norm_num [th,tH,fixedS]
  constructor <;> ring_nf <;> linarith
theorem tCquad_sound (n : ℕ) :
    Contains (tCquad n) (1-((n:ℝ)/1000)^2/2) := by
  unfold tCquad
  dsimp only
  rw [tQuad_exact]
  unfold Contains fexact
  push_cast
  norm_num [th,tH,fixedS]
  constructor <;> ring_nf <;> linarith
theorem tFixedAt_sound (n : ℕ) :
    Contains (tFixedAt n).e (Real.exp (-((n:ℝ)/1000))) ∧
    Contains (tFixedAt n).v (taylorAt (1/1000) n).1 ∧
    Contains (tFixedAt n).w (taylorAt (1/1000) n).2 := by
  induction n with
  | zero => simpa [tFixedAt,fixedInit,taylorAt] using And.intro fOne_sound (And.intro fOne_sound fOne_sound)
  | succ n ih =>
    have hq := fmul_contains ih.1 (tQuad_sound n)
    have hb := fsub_contains fOne_sound hq
    have hc := fmul_contains (fneg_contains ih.1) (tCquad_sound n)
    have heb := fmul_contains ih.1 hb
    have hev := fmul_contains ih.1 ih.2.2
    have hbv := fmul_contains hb ih.2.1
    have hv := fadd_contains (fsub_contains ih.2.1 (fmul_contains tStep_sound hev))
      (fmul_contains tHalfStep_sound (fsub_contains hev (fmul_contains heb ih.2.1)))
    have hw := fadd_contains (fadd_contains ih.2.2 (fmul_contains tStep_sound hbv))
      (fmul_contains tHalfStep_sound (fsub_contains (fmul_contains hc ih.2.1) (fmul_contains heb ih.2.2)))
    have he := fmul_contains ih.1 tExpStep_sound
    change Contains (tFixedNext n (tFixedAt n)).e _ ∧ Contains (tFixedNext n (tFixedAt n)).v _ ∧ Contains (tFixedNext n (tFixedAt n)).w _
    unfold tFixedNext
    constructor
    · have hh : Real.exp (-((↑(n+1):ℝ)/1000)) = Real.exp (-((n:ℝ)/1000))*Real.exp (-(1/1000)) := by
        rw [←Real.exp_add,Nat.cast_succ]
        congr 1
        ring
      rw [hh]
      exact he
    · rw [taylorAt]
      have hn : (n:ℝ)*(1/1000)=n/1000 := by ring
      rw [hn]
      unfold taylorStep D3 A3 B3
      simp only [Prod.fst_add,Prod.snd_add,Prod.smul_fst,Prod.smul_snd,smul_eq_mul]
      constructor
      · convert hv using 1 <;> ring
      · convert hw using 1 <;> ring
theorem tFixedRun_sound (n : ℕ) :
    Contains (tFixedRun 0 fixedInit n).v (taylorAt (1/1000) n).1 := by
  rw [←show tFixedAt 0=fixedInit from rfl,tFixedRun_from_at,zero_add]
  exact (tFixedAt_sound n).2.1
theorem tFixedRun_add (i n m : ℕ) (s : FixedState) :
    tFixedRun i s (n+m)=tFixedRun (i+n) (tFixedRun i s n) m := by
  induction n generalizing i s with
  | zero => simp [tFixedRun]
  | succ n ih =>
    rw [show n+1+m=(n+m)+1 by omega,tFixedRun,ih,tFixedRun]
    congr 1
    omega
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem tExact10 : tFixedRun 0 fixedInit 10=(⟨⟨990049833748755195,990049835400489173⟩,⟨990000490540423485,990000490547938116⟩,⟨1009900494957863851,1009900494957938272⟩⟩:FixedState) := by
  rfl
theorem tExact20 : tFixedRun 0 fixedInit 20=(⟨⟨980198673305937801,980198676576535705⟩,⟨980003917798395703,980003917830119324⟩,⟨1019603989258112978,1019603989258735057⟩⟩:FixedState) := by
  rw [show (20:ℕ)=10+10 by decide,tFixedRun_add,tExact10] <;> rfl
theorem tExact30 : tFixedRun 0 fixedInit 30=(⟨⟨970445533547294126,970445538404376499⟩,⟨970013120121534192,970013120194146638⟩,⟨1029113479876121283,1029113479878236043⟩⟩:FixedState) := by
  rw [show (30:ℕ)=20+10 by decide,tFixedRun_add,tExact20] <;> rfl
theorem tExact40 : tFixedRun 0 fixedInit 40=(⟨⟨960789439150720580,960789445562392049⟩,⟨960030831191757685,960030831321914910⟩,⟨1038431959055586378,1038431959060591036⟩⟩:FixedState) := by
  rw [show (40:ℕ)=30+10 by decide,tFixedRun_add,tExact30] <;> rfl
theorem tExact50 : tFixedRun 0 fixedInit 50=(⟨⟨951229424498730655,951229432433573501⟩,⟨950059682647225626,950059682851550661⟩,⟨1047562412113024363,1047562412122748965⟩⟩:FixedState) := by
  rw [show (50:ℕ)=40+10 by decide,tFixedRun_add,tExact40] <;> rfl
theorem tExact60 : tFixedRun 0 fixedInit 60=(⟨⟨941764533581892365,941764543008960183⟩,⟨940102206670561202,940102206965635430⟩,⟨1056507815357652516,1056507815374340854⟩⟩:FixedState) := by
  rw [show (60:ℕ)=50+10 by decide,tFixedRun_add,tExact50] <;> rfl
theorem tExact70 : tFixedRun 0 fixedInit 70=(⟨⟨932393819903226515,932393830792037936⟩,⟨930160838542066220,930160838944420961⟩,⟨1065271134122894813,1065271134149185611⟩⟩:FixedState) := by
  rw [show (70:ℕ)=60+10 by decide,tFixedRun_add,tExact60] <;> rfl
theorem tExact80 : tFixedRun 0 fixedInit 80=(⟨⟨923116346383556202,923116358704088713⟩,⟨920237919156770624,920237919682879025⟩,⟨1073855320905805397,1073855320944713773⟩⟩:FixedState) := by
  rw [show (80:ℕ)=70+10 by decide,tFixedRun_add,tExact70] <;> rfl
theorem tExact90 : tFixedRun 0 fixedInit 90=(⟨⟨913931185267798131,913931198990481952⟩,⟨910335697504286857,910335698170556075⟩,⟨1082263313610767949,1082263313665667189⟩⟩:FixedState) := by
  rw [show (90:ℕ)=80+10 by decide,tFixedRun_add,tExact80] <;> rfl
theorem tExact100 : tFixedRun 0 fixedInit 100=(⟨⟨904837418032186322,904837433127898376⟩,⟨900456333110559683,900456333933323362⟩,⟨1090498033893894415,1090498033968498065⟩⟩:FixedState) := by
  rw [show (100:ℕ)=90+10 by decide,tFixedRun_add,tExact90] <;> rfl
theorem tExact110 : tFixedRun 0 fixedInit 110=(⟨⟨895834135292418974,895834151732476917⟩,⟨890601898440715994,890601899436227023⟩,⟨1098562385604613898,1098562385702958162⟩⟩:FixedState) := by
  rw [show (110:ℕ)=100+10 by decide,tFixedRun_add,tExact100] <;> rfl
theorem tExact120 : tFixedRun 0 fixedInit 120=(⟨⟨886920436712719272,886920454468875615⟩,⟨880774381262326619,880774382446750179⟩,⟨1106459253321011769,1106459253447438263⟩⟩:FixedState) := by
  rw [show (120:ℕ)=110+10 by decide,tFixedRun_add,tExact110] <;> rfl
theorem tExact130 : tFixedRun 0 fixedInit 130=(⟨⟨878095430915801068,878095449960237355⟩,⟨870975686968493506,870975688357900391⟩,⟨1114191500975549866,1114191501134688687⟩⟩:FixedState) := by
  rw [show (130:ℕ)=120+10 by decide,tFixedRun_add,tExact120] <;> rfl
theorem tExact140 : tFixedRun 0 fixedInit 140=(⟨⟨869358235393730400,869358255699051473⟩,⟨861207640860271190,861207642470631386⟩,⟨1121761970567870616,1121761970764623770⟩⟩:FixedState) := by
  rw [show (140:ℕ)=130+10 by decide,tFixedRun_add,tExact130] <;> rfl
theorem tExact150 : tFixedRun 0 fixedInit 150=(⟨⟨860707976419673967,860707997958902289⟩,⟨851471990388021244,851471992235197787⟩,⟨1129173480961460939,1129173481200986129⟩⟩:FixedState) := by
  rw [show (150:ℕ)=140+10 by decide,tFixedRun_add,tExact140] <;> rfl
theorem tExact160 : tFixedRun 0 fixedInit 160=(⟨⟨852143788960525716,852143811707095783⟩,⟨841770407351382958,841770409451126042⟩,⟨1136428826761025700,1136428827048720453⟩⟩:FixedState) := by
  rw [show (160:ℕ)=150+10 by decide,tFixedRun_add,tExact150] <;> rfl
theorem tExact170 : tFixedRun 0 fixedInit 170=(⟨⟨843664816590402817,843664840518155620⟩,⟨832104490057622660,832104492425564011⟩,⟨1143530777267494712,1143530777608980893⟩⟩:FixedState) := by
  rw [show (170:ℕ)=160+10 by decide,tFixedRun_add,tExact160] <;> rfl
theorem tExact180 : tFixedRun 0 fixedInit 180=(⟨⟨835270211405002351,835270236488179922⟩,⟨822475765438198466,822475768089845935⟩,⟨1150482075507662228,1150482075908770903⟩⟩:FixedState) := by
  rw [show (180:ℕ)=170+10 by decide,tFixedRun_add,tExact170] <;> rfl
theorem tExact190 : tFixedRun 0 fixedInit 190=(⟨⟨826959133936810182,826959160150050199⟩,⟨812885691123446742,812885694074179167⟩,⟨1157285437335532711,1157285437802289389⟩⟩:FixedState) := by
  rw [show (190:ℕ)=180+10 by decide,tFixedRun_add,tExact180] <;> rfl
theorem tExact200 : tFixedRun 0 fixedInit 200=(⟨⟨818730753071153500,818730780389483966⟩,⟨803335657475361634,803335660740423934⟩,⟨1163943550602521756,1163943551141132002⟩⟩:FixedState) := by
  rw [show (200:ℕ)=190+10 by decide,tFixedRun_add,tExact190] <;> rfl
theorem tExact210 : tFixedRun 0 fixedInit 210=(⟨⟨810584245963088663,810584274361922651⟩,⟨793826989578499644,793826993172998136⟩,⟨1170459074393735852,1170459075010571275⟩⟩:FixedState) := by
  rw [show (210:ℕ)=200+10 by decide,tFixedRun_add,tExact200] <;> rfl
theorem tExact220 : tFixedRun 0 fixedInit 220=(⟨⟨802518797955116018,802518827410246477⟩,⟨784360949189097791,784360953127995742⟩,⟨1176834638327629366,1176834639029213983⟩⟩:FixedState) := by
  rw [show (220:ℕ)=210+10 by decide,tFixedRun_add,tExact210] <;> rfl
theorem tExact230 : tFixedRun 0 fixedInit 230=(⟨⟨794533602495713471,794533632983308104⟩,⟨774938736642546485,774938740940659882⟩,⟨1183072841916411277,1183072842709408250⟩⟩:FixedState) := by
  rw [show (230:ℕ)=220+10 by decide,tFixedRun_add,tExact220] <;> rfl
theorem tExact240 : tFixedRun 0 fixedInit 240=(⟨⟨786627861058680665,786627892555276865⟩,⟨765561492719407038,765561497391400564⟩,⟨1189176253984647951,1189176254875846706⟩⟩:FixedState) := by
  rw [show (240:ℕ)=230+10 by decide,tFixedRun_add,tExact230] <;> rfl
theorem tExact250 : tFixedRun 0 fixedInit 250=(⟨⟨778800783063285691,778800815545785544⟩,⟨756230300470208982,756230305530592227⟩,⟨1195147412143581326,1195147413139885047⟩⟩:FixedState) := by
  rw [show (250:ℕ)=240+10 by decide,tFixedRun_add,tExact240] <;> rfl
theorem tExact260 : tFixedRun 0 fixedInit 260=(⟨⟨771051585795206359,771051619240871708⟩,⟨746946186999304194,746946192462428049⟩,⟨1200988822318754229,1200988823427167716⟩⟩:FixedState) := by
  rw [show (260:ℕ)=250+10 by decide,tFixedRun_add,tExact250] <;> rfl
theorem tExact270 : tFixedRun 0 fixedInit 270=(⟨⟨763379494328258107,763379528714705686⟩,⟨737710125208093388,737710131088146647⟩,⟨1206702958328606095,1206702959556224012⟩⟩:FixedState) := by
  rw [show (270:ℕ)=260+10 by decide,tFixedRun_add,tExact260] <;> rfl
theorem tExact280 : tFixedRun 0 fixedInit 280=(⟨⟨755783741446900748,755783776752097364⟩,⟨728523035497975975,728523041808982138⟩,⟨1212292261511773073,1212292262865768551⟩⟩:FixedState) := by
  rw [show (280:ℕ)=270+10 by decide,tFixedRun_add,tExact270] <;> rfl
theorem tExact290 : tFixedRun 0 fixedInit 290=(⟨⟨748263567569516264,748263603771774052⟩,⟨719385787433406956,719385794189221212⟩,⟨1217759140400896113,1217759141888509741⟩⟩:FixedState) := by
  rw [show (290:ℕ)=280+10 by decide,tFixedRun_add,tExact280] <;> rfl
theorem tExact300 : tFixedRun 0 fixedInit 300=(⟨⟨740818220672450025,740818257750421752⟩,⟨710299201365474164,710299208579780577⟩,⟨1223105970440809405,1223105972069338574⟩⟩:FixedState) := by
  rw [show (300:ℕ)=290+10 by decide,tFixedRun_add,tExact290] <;> rfl
theorem tExact310 : tFixedRun 0 fixedInit 310=(⟨⟨733446956214807784,733446994147482222⟩,⟨701264050016436401,701264057702745257⟩,⟨1228335093749049033,1228335095525837636⟩⟩:FixedState) := by
  rw [show (310:ℕ)=300+10 by decide,tFixedRun_add,tExact300] <;> rfl
theorem tExact320 : tFixedRun 0 fixedInit 320=(⟨⟨726149037064000976,726149075830698324⟩,⟨692281060025687594,692281068197332934⟩,⟨1233448818916688196,1233448820849116713⟩⟩:FixedState) := by
  rw [show (320:ℕ)=310+10 by decide,tFixedRun_add,tExact310] <;> rfl
theorem tExact330 : tFixedRun 0 fixedInit 330=(⟨⟨718923733422032839,718923773002400211⟩,⟨683350913457634414,683350922127771743⟩,⟨1238449420847570635,1238449422943046543⟩⟩:FixedState) := by
  rw [show (330:ℕ)=320+10 by decide,tFixedRun_add,tExact320] <;> rfl
theorem tExact340 : tFixedRun 0 fixedInit 340=(⟨⟨711770322752518009,711770363126524972⟩,⟨674474249271994832,674474258453598991⟩,⟨1243339140634077861,1243339142900026426⟩⟩:FixedState) := by
  rw [show (340:ℕ)=330+10 by decide,tFixedRun_add,tExact330] <;> rfl
theorem tExact350 : tFixedRun 0 fixedInit 350=(⟨⟨704688089708428281,704688130856362458⟩,⟨665651664757042982,665651674462906179⟩,⟨1248120185467628716,1248120187911484120⟩⟩:FixedState) := by
  rw [show (350:ℕ)=340+10 by decide,tFixedRun_add,tExact340] <;> rfl
theorem tExact360 : tFixedRun 0 fixedInit 360=(⟨⟨697676326060557304,697676367963020029⟩,⟨656883716926341691,656883727169071690⟩,⟨1252794728582171145,1252794731211367944⟩⟩:FixedState) := by
  rw [show (360:ℕ)=350+10 by decide,tFixedRun_add,tExact350] <;> rfl
theorem tExact370 : tFixedRun 0 fixedInit 370=(⟨⟨690734330626697081,690734373264599100⟩,⟨648170923879518035,648170934671536509⟩,⟨1257364909228986394,1257364912050951343⟩⟩:FixedState) := by
  rw [show (370:ℕ)=360+10 by decide,tFixedRun_add,tExact360] <;> rfl
theorem tExact380 : tFixedRun 0 fixedInit 380=(⟨⟨683861409201519146,683861452556076390⟩,⟨639513766127649596,639513777481190617⟩,⟨1261832832681184687,1261832835703328873⟩⟩:FixedState) := by
  rw [show (380:ℕ)=370+10 by decide,tFixedRun_add,tExact370] <;> rfl
theorem tExact390 : tFixedRun 0 fixedInit 390=(⟨⟨677056874487153476,677056918539882868⟩,⟨630912687883839690,630912699810948366⟩,⟨1266200570266328975,1266200573496040288⟩⟩:FixedState) := by
  rw [show (390:ℕ)=380+10 by decide,tFixedRun_add,tExact380] <;> rfl
theorem tExact400 : tFixedRun 0 fixedInit 400=(⟨⟨670320046024458110,670320090757173442⟩,⟨622368098319568871,622368110832100142⟩,⟨1270470159425679591,1270470162870315530⟩⟩:FixedState) := by
  rw [show (400:ℕ)=390+10 by decide,tFixedRun_add,tExact390] <;> rfl
theorem tExact410 : tFixedRun 0 fixedInit 410=(⟨⟨663650250124972681,663650295519780533⟩,⟨613880372787417624,613880385897035155⟩,⟨1274643603798607496,1274643607465488276⟩⟩:FixedState) := by
  rw [show (410:ℕ)=400+10 by decide,tFixedRun_add,tExact400] <;> rfl
theorem tExact420 : tFixedRun 0 fixedInit 420=(⟨⟨657046819803549004,657046865842844716⟩,⟨605449854010761272,605449867728936521⟩,⟨1278722873330777274,1278722877227179262⟩⟩:FixedState) := by
  rw [show (420:ℕ)=410+10 by decide,tFixedRun_add,tExact410] <;> rfl
theorem tExact430 : tFixedRun 0 fixedInit 430=(⟨⟨650509094711652002,650509141378115705⟩,⟨597076853241043093,597076867579054476⟩,⟨1282709904404753230,1282709908537902670⟩⟩:FixedState) := by
  rw [show (430:ℕ)=420+10 by decide,tFixedRun_add,tExact420] <;> rfl
theorem tExact440 : tFixedRun 0 fixedInit 440=(⟨⟨644036421071324310,644036468347916998⟩,⟨588761651383235229,588761666352167435⟩,⟨1286606599991732706,1286606604368799754⟩⟩:FixedState) := by
  rw [show (440:ℕ)=430+10 by decide,tFixedRun_add,tExact430] <;> rfl
theorem tExact450 : tFixedRun 0 fixedInit 450=(⟨⟨637628151609807928,637628199479767581⟩,⟨580504500090099626,580504515700843024⟩,⟨1290414829823160178,1290414834451253247⟩⟩:FixedState) := by
  rw [show (450:ℕ)=440+10 by decide,tFixedRun_add,tExact440] <;> rfl
theorem tExact460 : tFixedRun 0 fixedInit 460=(⟨⟨631283645494816408,631283693941654172⟩,⟨572305622825862586,572305639089112770⟩,⟨1294136430581023874,1294136435467184243⟩⟩:FixedState) := by
  rw [show (460:ℕ)=450+10 by decide,tFixedRun_add,tExact450] <;> rfl
theorem tExact470 : tFixedRun 0 fixedInit 470=(⟨⟨625002268270451093,625002317277947500⟩,⟨564165215899917109,564165232826174555⟩,⟨1297773206105683341,1297773211256880058⟩⟩:FixedState) := by
  rw [show (470:ℕ)=460+10 by decide,tFixedRun_add,tExact460] <;> rfl
theorem tExact480 : tFixedRun 0 fixedInit 480=(⟨⟨618783391793754994,618783441345956235⟩,⟨556083449471166753,556083467070736574⟩,⟨1301326927620121894,1301326933043246966⟩⟩:FixedState) := by
  rw [show (480:ℕ)=470+10 by decide,tFixedRun_add,tExact470] <;> rfl
theorem tExact490 : tFixedRun 0 fixedInit 490=(⟨⟨612626394171897979,612626444253112219⟩,⟨548060468523623414,548060486806615226⟩,⟨1304799333969562094,1304799339671425941⟩⟩:FixedState) := by
  rw [show (490:ℕ)=480+10 by decide,tFixedRun_add,tExact480] <;> rfl
theorem tExact500 : tFixedRun 0 fixedInit 500=(⟨⟨606530659699986959,606530710294780711⟩,⟨540096393813869428,540096412790197320⟩,⟨1308192131875425207,1308192137862752377⟩⟩:FixedState) := by
  rw [show (500:ℕ)=490+10 by decide,tFixedRun_add,tExact490] <;> rfl
theorem tExact510 : tFixedRun 0 fixedInit 510=(⟨⟨600495578799494900,600495629892689429⟩,⟨532191322790991518,532191342470374119⟩,⟨1311506996202657209,1311507002482082354⟩⟩:FixedState) := by
  rw [show (510:ℕ)=500+10 by decide,tFixedRun_add,tExact500] <;> rfl
theorem tExact520 : tFixedRun 0 fixedInit 520=(⟨⟨594520547957302447,594520599533970236⟩,⟨524345330489590689,524345350881551331⟩,⟨1314745570239484276,1314745576817548388⟩⟩:FixedState) := by
  rw [show (520:ℕ)=510+10 by decide,tFixedRun_add,tExact510] <;> rfl
theorem tExact530 : tFixedRun 0 fixedInit 530=(⟨⟨588604969665346124,588605021710807375⟩,⟨516558470396468013,516558491510334973⟩,⟨1317909465988699803,1317909472871846687⟩⟩:FixedState) := by
  rw [show (530:ℕ)=520+10 by decide,tFixedRun_add,tExact520] <;> rfl
theorem tExact540 : tFixedRun 0 fixedInit 540=(⟨⟨582748252360867022,582748304860686202⟩,⟨508830775291581577,508830797136488436⟩,⟨1321000264469622870,1321000271664195865⟩⟩:FixedState) := by
  rw [show (540:ℕ)=530+10 by decide,tFixedRun_add,tExact530] <;> rfl
theorem tExact550 : tFixedRun 0 fixedInit 550=(⟨⟨576949810367254030,576949863307236462⟩,⟨501162258063864693,501162280648750748⟩,⟨1324019516029904808,1324019523542143740⟩⟩:FixedState) := by
  rw [show (550:ℕ)=540+10 by decide,tFixedRun_add,tExact540] <;> rfl
theorem tExact560 : tFixedRun 0 fixedInit 560=(⟨⟨571209063835475687,571209117201664189⟩,⟨493552912502489674,493552935836100452⟩,⟨1326968740666396033,1326968748502434396⟩⟩:FixedState) := by
  rw [show (560:ℕ)=550+10 by decide,tFixedRun_add,tExact550] <;> rfl
theorem tExact570 : tFixedRun 0 fixedInit 570=(⟨⟨565525438686094794,565525492464766360⟩,⟨486002714064155483,486002738155043330⟩,⟨1329849428354319680,1329849436520182038⟩⟩:FixedState) := by
  rw [show (570:ℕ)=560+10 by decide,tFixedRun_add,tExact560] <;> rfl
theorem tExact580 : tFixedRun 0 fixedInit 580=(⟨⟨559898366551859998,559898420729522518⟩,⟨478511620616970873,478511645473495608⟩,⟨1332663039384031856,1332663047885631456⟩⟩:FixedState) := by
  rw [show (580:ℕ)=570+10 by decide,tFixedRun_add,tExact570] <;> rfl
theorem tExact590 : tFixedRun 0 fixedInit 590=(⟨⟨554327284720868584,554327339284257607⟩,⟨471079573161497873,471079598791827535⟩,⟨1335411004704680443,1335411013547817054⟩⟩:FixedState) := by
  rw [show (590:ℕ)=580+10 by decide,tFixedRun_add,tExact580] <;> rfl
theorem tExact600 : tFixedRun 0 fixedInit 600=(⟨⟨548811636080294825,548811691016370363⟩,⟨463706496529513164,463706522941624812⟩,⟨1338094726274105480,1338094735464463427⟩⟩:FixedState) := by
  rw [show (600:ℕ)=590+10 by decide,tFixedRun_add,tExact590] <;> rfl
theorem tExact610 : tFixedRun 0 fixedInit 610=(⟨⟨543350869060678228,543350924356621603⟩,⟨456392300061037401,456392327262717987⟩,⟨1340715577414354150,1340715586957500530⟩⟩:FixedState) := by
  rw [show (610:ℕ)=600+10 by decide,tFixedRun_add,tExact600] <;> rfl
theorem tExact620 : tFixedRun 0 fixedInit 620=(⟨⟨537944437580766129,537944493223976863⟩,⟨449136878260174751,449136906259022058⟩,⟨1343274903172212340,1343274913073595458⟩⟩:FixedState) := by
  rw [show (620:ℕ)=610+10 by decide,tFixedRun_add,tExact610] <;> rfl
theorem tExact630 : tFixedRun 0 fixedInit 630=(⟨⟨532591800992905118,532591856970997860⟩,⟨441940111430296923,441940140233720561⟩,⟨1345774020684182799,1345774030949130773⟩⟩:FixedState) := by
  rw [show (630:ℕ)=620+10 by decide,tFixedRun_add,tExact620] <;> rfl
theorem tExact640 : tFixedRun 0 fixedInit 640=(⟨⟨527292424028975820,527292480329777305⟩,⟨434801866289097750,434801895904320220⟩,⟨1348214219545366814,1348214230179086362⟩⟩:FixedState) := by
  rw [show (640:ℕ)=630+10 by decide,tFixedRun_add,tExact630] <;> rfl
theorem tExact650 : tFixedRun 0 fixedInit 650=(⟨⟨522045776746865638,522045833358411699⟩,⟨427721996564035971,427722026998093769⟩,⟨1350596762181732377,1350596773189307784⟩⟩:FixedState) := by
  rw [show (650:ℕ)=640+10 by decide,tFixedRun_add,tExact640] <;> rfl
theorem tExact660 : tFixedRun 0 fixedInit 660=(⟨⟨516851334477474092,516851391388006705⟩,⟨420700343568675350,420700374828420144⟩,⟨1352922884225276962,1352922895611669212⟩⟩:FixedState) := by
  rw [show (660:ℕ)=650+10 by decide,tFixedRun_add,tExact650] <;> rfl
theorem tExact670 : tFixedRun 0 fixedInit 670=(⟨⟨511708577772245485,511708634970209849⟩,⟨413736736760422605,413736768852522451⟩,⟨1355193794891617114,1355193806661663186⟩⟩:FixedState) := by
  rw [show (670:ℕ)=660+10 by decide,tFixedRun_add,tExact660] <;> rfl
theorem tExact680 : tFixedRun 0 fixedInit 680=(⟨⟨506616992351223607,506617049825265262⟩,⟨406830994280154833,406831027211095437⟩,⟨1357410677359560432,1357410689517972745⟩⟩:FixedState) := by
  rw [show (680:ℕ)=670+10 by decide,tFixedRun_add,tExact670] <;> rfl
theorem tExact690 : tFixedRun 0 fixedInit 690=(⟨⟨501576069051623311,501576126790585297⟩,⟨399982923474219249,399982957250305291⟩,⟨1359574689152237889,1359574701703603917⟩⟩:FixedState) := by
  rw [show (690:ℕ)=680+10 by decide,tFixedRun_add,tExact680] <;> rfl
theorem tExact700 : tFixedRun 0 fixedInit 700=(⟨⟨496585303776913812,496585361769833863⟩,⟨393192321399279168,393192356026635656⟩,⟨1361686962519396088,1361686975468178110⟩⟩:FixedState) := by
  rw [show (700:ℕ)=690+10 by decide,tFixedRun_add,tExact690] <;> rfl
theorem tExact710 : tFixedRun 0 fixedInit 710=(⟨⟨491644197446408613,491644255682516388⟩,⟨386458975310471163,386459010795044832⟩,⟨1363748604820469784,1363748618171004783⟩⟩:FixedState) := by
  rw [show (710:ℕ)=700+10 by decide,tFixedRun_add,tExact700] <;> rfl
theorem tExact720 : tFixedRun 0 fixedInit 720=(⟨⟨486752255945357017,486752314414071367⟩,⟨379782663133329325,379782699480890084⟩,⟨1365760698908075001,1365760712664574684⟩⟩:FixedState) := by
  rw [show (720:ℕ)=710+10 by decide,tFixedRun_add,tExact710] <;> rfl
theorem tExact730 : tFixedRun 0 fixedInit 730=(⟨⟨481908990075532249,481909048766458514⟩,⟨373163153919923534,373163191136065937⟩,⟨1367724303511582285,1367724317678133251⟩⟩:FixedState) := by
  rw [show (730:ℕ)=720+10 by decide,tFixedRun_add,tExact720] <;> rfl
theorem tExact740 : tFixedRun 0 fixedInit 740=(⟨⟨477113915506311219,477113974409238565⟩,⟨366600208289649646,366600246379794413⟩,⟨1369640453620448119,1369640468201012146⟩⟩:FixedState) := by
  rw [show (740:ℕ)=730+10 by decide,tFixedRun_add,tExact730] <;> rfl
theorem tExact750 : tFixedRun 0 fixedInit 750=(⟨⟨472366552726241051,472366611831139847⟩,⟨360093578855100462,360093617824496026⟩,⟨1371510160867000253,1371510175865414711⟩⟩:FixedState) := by
  rw [show (750:ℕ)=740+10 by decide,tFixedRun_add,tExact740] <;> rfl
theorem tExact760 : tFixedRun 0 fixedInit 760=(⟨⟨467666426995087555,467666486292106768⟩,⟨353643010633437394,353643050487161478⟩,⟨1373334413908389766,1373334429328368134⟩⟩:FixedState) := by
  rw [show (760:ℕ)=750+10 by decide,tFixedRun_add,tExact750] <;> rfl
theorem tExact770 : tFixedRun 0 fixedInit 770=(⟨⟨463013068296360789,463013127775825434⟩,⟨347248241443673720,347248282186634951⟩,⟨1375114178807439003,1375114194652571510⟩⟩:FixedState) := by
  rw [show (770:ℕ)=760+10 by decide,tFixedRun_add,tExact760] <;> rfl
theorem tExact780 : tFixedRun 0 fixedInit 780=(⟨⟨458406011290313032,458406070942721636⟩,⟨340909002290271526,340909043927211066⟩,⟨1376850399412130289,1376850415685884664⟩⟩:FixedState) := by
  rw [show (780:ℕ)=770+10 by decide,tFixedRun_add,tExact770] <;> rfl
theorem tExact790 : tFixedRun 0 fixedInit 790=(⟨⟨453844795267404412,453844855083426521⟩,⟨334625017733445480,334625060268938690⟩,⟨1378543997733495370,1378544014439217679⟩⟩:FixedState) := by
  rw [show (790:ℕ)=780+10 by decide,tFixedRun_add,tExact780] <;> rfl
theorem tExact800 : tFixedRun 0 fixedInit 800=(⟨⟨449328964102231574,449329024072705292⟩,⟨328396006246557841,328396049685015980⟩,⟨1380195874321679929,1380195891462595525⟩⟩:FixedState) := by
  rw [show (800:ℕ)=790+10 by decide,tFixedRun_add,tExact790] <;> rfl
theorem tExact810 : tFixedRun 0 fixedInit 810=(⟨⟨444858066207914758,444858126323844314⟩,⟨322221680560980413,322221724906652339⟩,⟨1381806908639971489,1381806926219186048⟩⟩:FixedState) := by
  rw [show (810:ℕ)=800+10 by decide,tFixedRun_add,tExact800] <;> rfl
theorem tExact820 : tFixedRun 0 fixedInit 820=(⟨⟨440431654490938734,440431714743492086⟩,⟨316101747998790497,316101793255764398⟩,⟨1383377959436592171,1383377977457092823⟩⟩:FixedState) := by
  rw [show (820:ℕ)=810+10 by decide,tFixedRun_add,tExact810] <;> rfl
theorem tExact830 : tFixedRun 0 fixedInit 830=(⟨⟨436049286306443079,436049346686949543⟩,⟨310035910793659319,310035956965864478⟩,⟨1384909865114070572,1384909883578727105⟩⟩:FixedState) := by
  rw [show (830:ℕ)=820+10 by decide,tFixedRun_add,tExact820] <;> rfl
theorem tExact840 : tFixedRun 0 fixedInit 840=(⟨⟨431710523413957322,431710583913905238⟩,⟨304023866400283058,304023913491491607⟩,⟨1386403444096019180,1386403463007585339⟩⟩:FixedState) := by
  rw [show (840:ℕ)=830+10 by decide,tFixedRun_add,tExact830] <;> rfl
theorem tExact850 : tFixedRun 0 fixedInit 850=(⟨⟨427414931933576530,427414992544610954⟩,⟨298065307792698130,298065355806526845⟩,⟨1387859495191155386,1387859514552270236⟩⟩:FixedState) := by
  rw [show (850:ℕ)=840+10 by decide,tFixedRun_add,tExact840] <;> rfl
theorem tExact860 : tFixedRun 0 fixedInit 860=(⟨⟨423162082302572958,423162143016493386⟩,⟨292159923751814230,292159972691726331⟩,⟨1389278797954415317,1389278817767604696⟩⟩:FixedState) := by
  rw [show (860:ℕ)=850+10 by decide,tFixedRun_add,tExact850] <;> rfl
theorem tExact870 : tFixedRun 0 fixedInit 870=(⟨⟨418951549232439417,418951610041197538⟩,⟨286307399142490428,286307449011797392⟩,⟨1390662113045020406,1390662133312698423⟩⟩:FixedState) := by
  rw [show (870:ℕ)=860+10 by decide,tFixedRun_add,tExact860] <;> rfl
theorem tExact880 : tFixedRun 0 fixedInit 880=(⟨⟨414782911666360069,414782972562057554⟩,⟨280507415180471661,280507465982335048⟩,⟨1392010182581366734,1392010203305837359⟩⟩:FixedState) := by
  rw [show (880:ℕ)=870+10 by decide,tFixedRun_add,tExact870] <;> rfl
theorem tExact890 : tFixedRun 0 fixedInit 890=(⟨⟨410655752737104392,410655813711990699⟩,⟨274759649689494958,274759701426928254⟩,⟨1393323730492617038,1393323751676075728⟩⟩:FixedState) := by
  rw [show (890:ℕ)=880+10 by decide,tFixedRun_add,tExact880] <;> rfl
theorem tExact900 : tFixedRun 0 fixedInit 900=(⟨⟨406569659725340121,406569720771810340⟩,⟨269063777348867059,269063830024737516⟩,⟨1394603462866884440,1394603484511419843⟩⟩:FixedState) := by
  rw [show (900:ℕ)=890+10 by decide,tFixedRun_add,tExact890] <;> rfl
theorem tExact910 : tFixedRun 0 fixedInit 910=(⟨⟨402524224018360954,402524285128953675⟩,⟨263419469931807321,263419523548837819⟩,⟨1395850068295906004,1395850090403501709⟩⟩:FixedState) := by
  rw [show (910:ℕ)=900+10 by decide,tFixedRun_add,tExact900] <;> rfl
theorem tExact920 : tFixedRun 0 fixedInit 920=(⟨⟨398519041069224951,398519102236620160⟩,⟨257826396534842331,257826451095613240⟩,⟨1397064218216112573,1397064240788648908⟩⟩:FixedState) := by
  rw [show (920:ℕ)=910+10 by decide,tFixedRun_add,tExact910] <;> rfl
theorem tExact930 : tFixedRun 0 fixedInit 930=(⟨⟨394553710356299504,394553771573316511⟩,⟨252284223798531195,252284279305482244⟩,⟨1398246567246009486,1398246590285265369⟩⟩:FixedState) := by
  rw [show (930:ℕ)=920+10 by decide,tFixedRun_add,tExact920] <;> rfl
theorem tExact940 : tFixedRun 0 fixedInit 940=(⟨⟨390627835343208832,390627896602804220⟩,⟨246792616119793213,246792672575225360⟩,⟨1399397753519790485,1399397777027445326⟩⟩:FixedState) := by
  rw [show (940:ℕ)=930+10 by decide,tFixedRun_add,tExact930] <;> rfl
theorem tExact950 : tFixedRun 0 fixedInit 950=(⟨⟨386741023439180019,386741084734445626⟩,⟨241351235856102443,241351293262179762⟩,⟨1400518399017114494,1400518422994750123⟩⟩:FixedState) := by
  rw [show (950:ℕ)=940+10 by decide,tFixedRun_add,tExact940] <;> rfl
theorem tExact960 : tFixedRun 0 fixedInit 960=(⟨⟨382892885959783611,382892947283944531⟩,⟨235959743521806718,235959801880558272⟩,⟨1401609109888981887,1401609134338084527⟩⟩:FixedState) := by
  rw [show (960:ℕ)=950+10 by decide,tFixedRun_add,tExact950] <;> rfl
theorem tExact970 : tFixedRun 0 fixedInit 970=(⟨⟨379083038088064844,379083099434477465⟩,⟨230617797976821683,230617857290143404⟩,⟨1402670476779653599,1402670501701615884⟩⟩:FixedState) := by
  rw [show (970:ℕ)=960+10 by decide,tFixedRun_add,tExact960] <;> rfl
theorem tExact980 : tFixedRun 0 fixedInit 980=(⟨⟨375311098836061629,375311160198211688⟩,⟨225325056607943739,225325116877600319⟩,⟨1403703075144562750,1403703100540685761⟩⟩:FixedState) := by
  rw [show (980:ℕ)=970+10 by decide,tFixedRun_add,tExact970] <;> rfl
theorem tExact990 : tFixedRun 0 fixedInit 990=(⟨⟨371576691006705441,371576752378206109⟩,⟨220081175503019126,220081236730645887⟩,⟨1404707465564174483,1404707491435669825⟩⟩:FixedState) := by
  rw [show (990:ℕ)=980+10 by decide,tFixedRun_add,tExact980] <;> rfl
theorem tExact1000 : tFixedRun 0 fixedInit 1000=(⟨⟨367879441156101298,367879502530691286⟩,⟨214885809618199837,214885871805304632⟩,⟨1405684194053755450,1405684220401747358⟩⟩:FixedState) := by
  rw [show (1000:ℕ)=990+10 by decide,tFixedRun_add,tExact990] <;> rfl
theorem tExact1010 : tFixedRun 0 fixedInit 1010=(⟨⟨364218979556183057,364219040927724752⟩,⟨209738612938510805,209738676086475884⟩,⟨1406633792369019842,1406633819194547293⟩⟩:FixedState) := by
  rw [show (1010:ℕ)=1000+10 by decide,tFixedRun_add,tExact1000] <;> rfl
theorem tExact1020 : tFixedRun 0 fixedInit 1020=(⟨⟨360594940157740299,360595001520217922⟩,⟨204639238631946426,204639302742030312⟩,⟨1407556778307624007,1407556805611642882⟩⟩:FixedState) := by
  rw [show (1020:ℕ)=1010+10 by decide,tFixedRun_add,tExact1010] <;> rfl
theorem tExact1030 : tFixedRun 0 fixedInit 1030=(⟨⟨357006960553813108,357007021901330901⟩,⟨199587339197308490,199587404270647859⟩,⟨1408453656006486652,1408453683789871894⟩⟩:FixedState) := by
  rw [show (1030:ℕ)=1020+10 by decide,tFixedRun_add,tExact1020] <;> rfl
theorem tExact1040 : tFixedRun 0 fixedInit 1040=(⟨⟨353454681943451069,353454743270231495⟩,⟨194582566605991601,194582632643603149⟩,⟨1409324916234916219,1409324944498464018⟩⟩:FixedState) := by
  rw [show (1040:ℕ)=1030+10 by decide,tFixedRun_add,tExact1030] <;> rfl
theorem tExact1050 : tFixedRun 0 fixedInit 1050=(⟨⟨349937749095832873,349937810396214854⟩,⟨189624572437916293,189624639440698600⟩,⟨1410171036683531478,1410171065427961465⟩⟩:FixedState) := by
  rw [show (1050:ℕ)=1040+10 by decide,tFixedRun_add,tExact1040] <;> rfl
theorem tExact1060 : tFixedRun 0 fixedInit 1060=(⟨⟨346455810314742942,346455871583180108⟩,⟨184713008011804386,184713075980539773⟩,⟨1410992482248965545,1410992511474923017⟩⟩:FixedState) := by
  rw [show (1060:ℕ)=1050+10 by decide,tFixedRun_add,tExact1050] <;> rfl
theorem tExact1070 : tFixedRun 0 fixedInit 1070=(⟨⟨343008517403401513,343008578634460484⟩,⟨179847524509985509,179847593445341891⟩,⟨1411789705314347488,1411789735022405622⟩⟩:FixedState) := by
  rw [show (1070:ℕ)=1060+10 by decide,tFixedRun_add,tExact1060] <;> rfl
theorem tExact1080 : tFixedRun 0 fixedInit 1080=(⟨⟨339595525629644666,339595586818003352⟩,⟨175027773097918289,175027843000451021⟩,⟨1412563146025559392,1412563176216221480⟩⟩:FixedState) := by
  rw [show (1080:ℕ)=1070+10 by decide,tFixedRun_add,tExact1070] <;> rfl
theorem tExact1090 : tFixedRun 0 fixedInit 1090=(⟨⟨336216493691450830,336216554831896752⟩,⟨170253405038604380,170253475908758090⟩,⟨1413313232563270328,1413313263236972015⟩⟩:FixedState) := by
  rw [show (1090:ℕ)=1080+10 by decide,tFixedRun_add,tExact1080] <;> rfl
theorem tExact1100 : tFixedRun 0 fixedInit 1100=(⟨⟨332871083682810290,332871144770238926⟩,⟨165524071802068268,165524143640178691⟩,⟨1414040381410751962,1414040412567863485⟩⟩:FixedState) := by
  rw [show (1100:ℕ)=1090+10 by decide,tFixedRun_add,tExact1090] <;> rfl
theorem tExact1110 : tFixedRun 0 fixedInit 1110=(⟨⟨329558961059934303,329559022089347455⟩,⟨160839425170070768,160839497976366556⟩,⟨1414744997617483702,1414745029258312138⟩⟩:FixedState) := by
  rw [show (1110:ℕ)=1100+10 by decide,tFixedRun_add,tExact1100] <;> rfl
theorem tExact1120 : tFixedRun 0 fixedInit 1120=(⟨⟨326279794607800441,326279855574304628⟩,⟨156199117336219098,156199191110823642⟩,⟨1415427475058558240,1415427507183349756⟩⟩:FixedState) := by
  rw [show (1120:ℕ)=1110+10 by decide,tFixedRun_add,tExact1110] <;> rfl
theorem tExact1130 : tFixedRun 0 fixedInit 1130=(⟨⟨323033256407030815,323033317305835681⟩,⟨151602801001631665,151602875744564887⟩,⟨1416088196689901131,1416088229298843218⟩⟩:FixedState) := by
  rw [show (1130:ℕ)=1120+10 by decide,tFixedRun_add,tExact1120] <;> rfl
theorem tExact1140 : tFixedRun 0 fixedInit 1140=(⟨⟨319819021801099864,319819082627516610⟩,⟨147050129466310890,147050205177491033⟩,⟨1416727534799320645,1416727567892544377⟩⟩:FixedState) := by
  rw [show (1140:ℕ)=1130+10 by decide,tFixedRun_add,tExact1130] <;> rfl
theorem tExact1150 : tFixedRun 0 fixedInit 1150=(⟨⟨316636769363868430,316636830113308269⟩,⟨142540756716372860,142540833395618270⟩,⟨1417345851253406647,1417345884830988911⟩⟩:FixedState) := by
  rw [show (1150:ℕ)=1140+10 by decide,tFixedRun_add,tExact1140] <;> rfl
theorem tExact1160 : tFixedRun 0 fixedInit 1160=(⟨⟨313486180867440877,313486241535413508⟩,⟨138074337507278094,138074415154308983⟩,⟨1417943497740299505,1417943531802265236⟩⟩:FixedState) := by
  rw [show (1160:ℕ)=1150+10 by decide,tFixedRun_add,tExact1150] <;> rfl
theorem tExact1170 : tFixedRun 0 fixedInit 1170=(⟨⟨310366941250342038,310367001832454140⟩,⟨133650527443203295,133650606057643501⟩,⟨1418520816008352218,1418520850554676630⟩⟩:FixedState) := by
  rw [show (1170:ℕ)=1160+10 by decide,tFixedRun_add,tExact1160] <;> rfl
theorem tExact1180 : tFixedRun 0 fixedInit 1180=(⟨⟨307278738586010801,307278799077964546⟩,⟨129268983052689776,129269062634068500⟩,⟨1419078138100710981,1419078173131321783⟩⟩:FixedState) := by
  rw [show (1180:ℕ)=1170+10 by decide,tFixedRun_add,tExact1170] <;> rfl
theorem tExact1190 : tFixedRun 0 fixedInit 1190=(⟨⟨304221264051607200,304221324449198788⟩,⟨124929361860700003,124929442408453547⟩,⟨1419615786585841284,1419615822100620884⟩⟩:FixedState) := by
  rw [show (1190:ℕ)=1180+10 by decide,tFixedRun_add,tExact1180] <;> rfl
theorem tExact1200 : tFixedRun 0 fixedInit 1200=(⟨⟨301194211897129860,301194272196248076⟩,⟨120631322457209743,120631403970683217⟩,⟨1420134074784028399,1420134110782816114⟩⟩:FixedState) := by
  rw [show (1200:ℕ)=1190+10 by decide,tFixedRun_add,tExact1190] <;> rfl
theorem tExact1210 : tFixedRun 0 fixedInit 1210=(⟨⟨298197279414840758,298197339611465544⟩,⟨116374524562459281,116374607040908318⟩,⟨1420633306989882778,1420633343472477007⟩⟩:FixedState) := by
  rw [show (1210:ℕ)=1200+10 by decide,tFixedRun_add,tExact1200] <;> rfl
theorem tExact1220 : tFixedRun 0 fixedInit 1220=(⟨⟨295230166908994188,295230226999195235⟩,⟨112158629088983397,112158712531575838⟩,⟨1421113778690882363,1421113815657042762⟩⟩:FixedState) := by
  rw [show (1220:ℕ)=1210+10 by decide,tFixedRun_add,tExact1210] <;> rfl
theorem tExact1230 : tFixedRun 0 fixedInit 1230=(⟨⟨292292577665866939,292292637645802300⟩,⟨107983298200536025,107983382606353593⟩,⟨1421575776781985260,1421575814231434906⟩⟩:FixedState) := by
  rw [show (1230:ℕ)=1220+10 by decide,tFixedRun_add,tExact1220] <;> rfl
theorem tExact1240 : tFixedRun 0 fixedInit 1240=(⟨⟨289384217924086675,289384277790001397⟩,⟨103848195368021896,103848280736061855⟩,⟨1422019579776347542,1422019617708775064⟩⟩:FixedState) := by
  rw [show (1240:ℕ)=1230+10 by decide,tFixedRun_add,tExact1230] <;> rfl
theorem tExact1250 : tFixedRun 0 fixedInit 1250=(⟨⟨286504796845255551,286504856593480320⟩,⟨99752985422543908,99753071751720723⟩,⟨1422445458012182096,1422445496427243808⟩⟩:FixedState) := by
  rw [show (1250:ℕ)=1240+10 by decide,tFixedRun_add,tExact1240] <;> rfl
theorem tExact1260 : tFixedRun 0 fixedInit 1260=(⟨⟨283654026484866135,283654086111815950⟩,⟨95697334605671582,95697421894818545⟩,⟨1422853673855795633,1422853712753117636⟩⟩:FixedState) := by
  rw [show (1260:ℕ)=1250+10 by decide,tFixedRun_add,tExact1250] <;> rfl
theorem tExact1270 : tFixedRun 0 fixedInit 1270=(⟨⟨280831621763506717,280831681265679566⟩,⟨91680910617032547,91680998864903389⟩,⟨1423244481900841900,1423244521280022175⟩⟩:FixedState) := by
  rw [show (1270:ℕ)=1260+10 by decide,tFixedRun_add,tExact1260] <;> rfl
theorem tExact1280 : tFixedRun 0 fixedInit 1280=(⟨⟨278037300438353123,278037359812328697⟩,⟨87703382659325754,87703471864596253⟩,⟨1423618129163830156,1423618169024440629⟩⟩:FixedState) := by
  rw [show (1280:ℕ)=1270+10 by decide,tFixedRun_add,tExact1270] <;> rfl
theorem tExact1290 : tFixedRun 0 fixedInit 1290=(⟨⟨275270783074944206,275270842317382613⟩,⟨83764421480852012,83764511642121582⟩,⟨1423974855275928737,1423974895617517328⟩⟩:FixedState) := by
  rw [show (1290:ℕ)=1280+10 by decide,tFixedRun_add,tExact1280] <;> rfl
theorem tExact1300 : tFixedRun 0 fixedInit 1300=(⟨⟨272531793019238162,272531852126878669⟩,⟨79863699415654312,79863790531447573⟩,⟨1424314892671104397,1424314933493197050⟩⟩:FixedState) := by
  rw [show (1300:ℕ)=1290+10 by decide,tFixedRun_add,tExact1290] <;> rfl
theorem tExact1310 : tFixedRun 0 fixedInit 1310=(⟨⟨269820056369946900,269820115339606686⟩,⟨76000890421357410,76000982490125741⟩,⟨1424638466770638735,1424638508072741418⟩⟩:FixedState) := by
  rw [show (1310:ℕ)=1300+10 by decide,tFixedRun_add,tExact1300] <;> rfl
theorem tExact1320 : tFixedRun 0 fixedInit 1320=(⟨⟨267135301951145680,267135360779718608⟩,⟨72175670114793256,72175763134916335⟩,⟨1424945796164063657,1424945837945664347⟩⟩:FixedState) := by
  rw [show (1320:ℕ)=1310+10 by decide,tFixedRun_add,tExact1310] <;> rfl
theorem tExact1330 : tFixedRun 0 fixedInit 1330=(⟨⟨264477261285155296,264477319969610702⟩,⟨68387715805496042,68387809775283366⟩,⟨1425237092786558412,1425237135047129054⟩⟩:FixedState) := by
  rw [show (1330:ℕ)=1320+10 by decide,tFixedRun_add,tExact1320] <;> rfl
theorem tExact1340 : tFixedRun 0 fixedInit 1340=(⟨⟨261845668565694085,261845727103075587⟩,⟨64636706527147842,64636801444840246⟩,⟨1425512562092851211,1425512604831849654⟩⟩:FixedState) := by
  rw [show (1340:ℕ)=1330+10 by decide,tFixedRun_add,tExact1330] <;> rfl
theorem tExact1350 : tFixedRun 0 fixedInit 1350=(⟨⟨259240260631297080,259240319018721394⟩,⟨60922323067053272,60922418930824406⟩,⟨1425772403227668837,1425772446444540741⟩⟩:FixedState) := by
  rw [show (1350:ℕ)=1340+10 by decide,tFixedRun_add,tExact1340] <;> rfl
theorem tExact1360 : tFixedRun 0 fixedInit 1360=(⟨⟨256660776938999637,256660835173655422⟩,⟨57244247993718840,57244344801676651⟩,⟨1426016809192778091,1426016852886958818⟩⟩:FixedState) := by
  rw [show (1360:ℕ)=1350+10 by decide,tFixedRun_add,tExact1350] <;> rfl
theorem tExact1370 : tFixedRun 0 fixedInit 1370=(⟨⟨254106959538282928,254107017617429637⟩,⟨53602165682610310,53602263432798501⟩,⟨1426245967010663187,1426246011181579651⟩⟩:FixedState) := by
  rw [show (1370:ℕ)=1360+10 by decide,tFixedRun_add,tExact1360] <;> rfl
theorem tExact1380 : tFixedRun 0 fixedInit 1380=(⟨⟨251578553045278672,251578610966245420⟩,⟨49995762340158855,49995861030558325⟩,⟨1426460057884883472,1426460102531955983⟩⟩:FixedState) := by
  rw [show (1380:ℕ)=1370+10 by decide,tFixedRun_add,tExact1370] <;> rfl
theorem tExact1390 : tFixedRun 0 fixedInit 1390=(⟨⟨249075304617230535,249075362377414982⟩,⟨46424726026084485,46424825654614746⟩,⟨1426659257357156116,1426659302479800180⟩⟩:FixedState) := by
  rw [show (1390:ℕ)=1380+10 by decide,tFixedRun_add,tExact1380] <;> rfl
theorem tExact1400 : tFixedRun 0 fixedInit 1400=(⟨⟨246596963927209645,246597021524076899⟩,⟨42888746674102821,42888847238623416⟩,⟨1426843735461208501,1426843781058836603⟩⟩:FixedState) := by
  rw [show (1400:ℕ)=1390+10 by decide,tFixedRun_add,tExact1390] <;> rfl
theorem tExact1410 : tFixedRun 0 fixedInit 1410=(⟨⟨244143283139081687,244143340570163224⟩,⟨39387516111079253,39387617609391143⟩,⟨1427013656873445253,1427013702945468608⟩⟩:FixedState) := by
  rw [show (1410:ℕ)=1400+10 by decide,tFixedRun_add,tExact1400] <;> rfl
theorem tExact1420 : tFixedRun 0 fixedInit 1420=(⟨⟨241714016882723085,241714074145615674⟩,⟨35920728074692130,35920830504539064⟩,⟨1427169181060474610,1427169227606305414⟩⟩:FixedState) := by
  rw [show (1420:ℕ)=1410+10 by decide,tFixedRun_add,tExact1410] <;> rfl
theorem tExact1430 : tFixedRun 0 fixedInit 1430=(⟨⟨239308922229483793,239308979321848438⟩,⟨32488078229664709,32488181588734595⟩,⟨1427310462423538786,1427310509442594228⟩⟩:FixedState) := by
  rw [show (1430:ℕ)=1420+10 by decide,tFixedRun_add,tExact1420] <;> rfl
theorem tExact1440 : tFixedRun 0 fixedInit 1440=(⟨⟨236927758667894212,236927815587455117⟩,⟨29089264182623465,29089368468549708⟩,⟨1427437650439897270,1427437697931598738⟩⟩:FixedState) := by
  rw [show (1440:ℕ)=1430+10 by decide,tFixedRun_add,tExact1430] <;> rfl
theorem tExact1450 : tFixedRun 0 fixedInit 1450=(⟨⟨234570288079613853,234570344824157395⟩,⟨25723985495638429,25724090706001254⟩,⟨1427550889801201384,1427550937764975686⟩⟩:FixedState) := by
  rw [show (1450:ℕ)=1440+10 by decide,tFixedRun_add,tExact1440] <;> rfl
theorem tExact1460 : tFixedRun 0 fixedInit 1460=(⟨⟨232236274715619303,232236331282993020⟩,⟨22391943698499276,22392049830827040⟩,⟨1427650320548909228,1427650368984190206⟩⟩:FixedState) := by
  rw [show (1460:ℕ)=1450+10 by decide,tFixedRun_add,tExact1450] <;> rfl
theorem tExact1470 : tFixedRun 0 fixedInit 1470=(⟨⟨229925485172629125,229925541560740719⟩,⟨19092842299779068,19092949351549541⟩,⟨1427736078206785295,1427736127113015394⟩⟩:FixedState) := by
  rw [show (1470:ℕ)=1460+10 by decide,tFixedRun_add,tExact1460] <;> rfl
theorem tExact1480 : tFixedRun 0 fixedInit 1480=(⟨⟨227637688369763340,227637744576579685⟩,⟨15826386796735723,15826494765377370⟩,⟨1427808293910529191,1427808343287161021⟩⟩:FixedState) := by
  rw [show (1480:ℕ)=1470+10 by decide,tFixedRun_add,tExact1470] <;> rfl
theorem tExact1490 : tFixedRun 0 fixedInit 1490=(⟨⟨225372655525435134,225372711548981317⟩,⟨12592284684099573,12592393566992799⟩,⟨1427867094534578093,1427867144381075948⟩⟩:FixedState) := by
  rw [show (1490:ℕ)=1480+10 by decide,tFixedRun_add,tExact1480] <;> rfl
theorem tExact1500 : tFixedRun 0 fixedInit 1500=(⟨⟨223130160134472525,223130215972830882⟩,⟨9390245461793648,9390355256272042⟩,⟨1427912602816127290,1427912653131968638⟩⟩:FixedState) := by
  rw [show (1500:ℕ)=1490+10 by decide,tFixedRun_add,tExact1490] <;> rfl
theorem tExact1510 : tFixedRun 0 fixedInit 1510=(⟨⟨220909977945467645,220910033596776819⟩,⟨6219980641631724,6220091344983286⟩,⟨1427944937476413002,1427944988261089955⟩⟩:FixedState) := by
  rw [show (1510:ℕ)=1500+10 by decide,tFixedRun_add,tExact1500] <;> rfl
theorem tExact1520 : tFixedRun 0 fixedInit 1520=(⟨⟨218711886938351415,218711942400805426⟩,⟨3081203753037568,3081315362505907⟩,⟨1427964213339301427,1427964264592322166⟩⟩:FixedState) := by
  rw [show (1520:ℕ)=1510+10 by decide,tFixedRun_add,tExact1510] <;> rfl
theorem tExact1528 : tFixedRun 0 fixedInit 1528=(⟨⟨216969171997007079,216969227307113280⟩,⟨592662335655404,592774668003494⟩,⟨1427970306440151417,1427970358067504773⟩⟩:FixedState) := by
  rw [show (1528:ℕ)=1520+8 by decide,tFixedRun_add,tExact1520] <;> rfl
theorem tExact1530 : tFixedRun 0 fixedInit 1530=(⟨⟨216535667302191357,216535722574038684⟩,⟨-26369652172720,-26257139387194⟩,⟨1427970541447227729,1427970593168117912⟩⟩:FixedState) := by
  rw [show (1530:ℕ)=1528+2 by decide,tFixedRun_add,tExact1528] <;> rfl
theorem tExact1532 : tFixedRun 0 fixedInit 1532=(⟨⟨216103028750333631,216103083983854167⟩,⟨-644164804035856,-644052110926540⟩,⟨1427970262850407375,1427970314664924190⟩⟩:FixedState) := by
  rw [show (1532:ℕ)=1530+2 by decide,tFixedRun_add,tExact1530] <;> rfl
theorem taylor_firstZero_bracket (u v : ℝ→ℝ) (hODE : ODE 0 u v) (r : ℝ) (hr : FirstZero v r) :
    1.528<r ∧ r<1.532 := by
  have h1 := (tFixedRun_sound 1528).1
  have h2 := (tFixedRun_sound 1532).2
  rw [tExact1528] at h1
  rw [tExact1532] at h2
  norm_num [fixedS] at h1 h2
  have h3 : ‖(v 1.528,w3 u v 1.528)-taylorAt (1/1000) 1528‖ < 0.0002 := by
    convert taylorAt_error_1e3 u v hODE 1528 (by norm_num) using 1 <;> norm_num
  have h4 : ‖(v 1.532,w3 u v 1.532)-taylorAt (1/1000) 1532‖ < 0.0002 := by
    convert taylorAt_error_1e3 u v hODE 1532 (by norm_num) using 1 <;> norm_num
  have hlo : |v 1.528-(taylorAt (1/1000) 1528).1| < 0.0002 := by
    apply lt_of_le_of_lt _ h3
    rw [Prod.norm_def]
    exact le_max_left _ _
  have hhi : |v 1.532-(taylorAt (1/1000) 1532).1| < 0.0002 := by
    apply lt_of_le_of_lt _ h4
    rw [Prod.norm_def]
    exact le_max_left _ _
  have hlow : 0<v 1.528 := by linarith [h1,(abs_lt.mp hlo).1]
  have hhigh : v 1.532<0 := by linarith [h2,(abs_lt.mp hhi).2]
  have hgt := firstZero_gt_one 0 u v hODE r hr
  constructor
  · by_contra! hn
    rcases eq_or_lt_of_le hn with he|hl
    · rw [←he,hr.2.1] at hlow; linarith
    · linarith [c3_negative_after_firstZero_short u v hODE r 1.528 hr hl (by linarith)]
  · by_contra! hn
    rcases eq_or_lt_of_le hn with he|hl
    · rw [he,hr.2.1] at hhigh; linarith
    · linarith [hr.2.2 1.532 ⟨by norm_num,hl⟩]
#print axioms tFixedAt_sound
#print axioms tFixedRun_sound
#print axioms tExact1528
#print axioms tExact1532
#print axioms taylor_firstZero_bracket
end Hermon
