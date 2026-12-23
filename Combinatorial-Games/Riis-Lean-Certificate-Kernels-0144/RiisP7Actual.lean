import Mathlib
import RiisUnequalFormal

noncomputable section
open Finset
open scoped BigOperators

namespace RiisP7
open RiisUnequal

def D : Int := 281474976710656
def E : Int := D^2
def lo : Int := 63108745538709122858484309982
def hi : Int := 63108745538709122858484309983

def powList : List Int := [281474976710656, 224207303527311, 178591061779045, 142255701957905, 113312976237149, 90258811471193, 71895146687724, 57267673183344, 45616241748266, 36335359821140, 28942725720755, 23054164765956, 18363664783469, 14627473504380, 11651431435077, 9280881927125, 7392634100385, 5888560954799, 4690499982486, 3736191279089, 2976042069302, 2370549507951, 1888247826740, 1504073145585, 1198060972312, 954308703397, 760149209786, 605492561350, 482301681210, 384174681155, 306012173273, 243752268915]
def powApprox (j : Nat) : Int := powList.getD j 0

theorem Dpos : 0 < D := by decide

theorem q_bracket (q : Real) (hq0 : 0 < q) (hq : q^7+q=1) :
    (lo:Real)/E < q ∧ q < (hi:Real)/E := by
  have Hlow : ((lo:Real)/E)^7+(lo:Real)/E < 1 := by norm_num [lo,E,D]
  have Hhigh : 1 < ((hi:Real)/E)^7+(hi:Real)/E := by norm_num [hi,E,D]
  constructor
  · by_contra! H
    have HH := pow_le_pow_left₀ hq0.le H 7
    linarith
  · by_contra! H
    have HH := pow_le_pow_left₀ (show 0 ≤ (hi:Real)/E by norm_num [hi,E,D]) H 7
    linarith

theorem powApprox_bounds (q : Real) (hq0 : 0 < q) (hq : q^7+q=1) (j : Nat) (hj : j ≤ 31) :
    |(D:Real)*q^j-(powApprox j:Real)| ≤ 1 := by
  have HB := q_bracket q hq0 hq
  have HL := pow_le_pow_left₀ (show 0 ≤ (lo:Real)/E by norm_num [lo,E,D]) HB.1.le j
  have HU := pow_le_pow_left₀ hq0.le HB.2.le j
  have HD : 0 ≤ (D:Real) := by norm_num [D]
  have HL' := mul_le_mul_of_nonneg_left HL HD
  have HU' := mul_le_mul_of_nonneg_left HU HD
  have Hlow : (powApprox j:Real) ≤ (D:Real)*((lo:Real)/E)^j := by
    interval_cases j <;> norm_num [powApprox,powList,D,lo,E,List.getD]
  have Hhigh : (D:Real)*((hi:Real)/E)^j ≤ (powApprox j:Real)+1 := by
    interval_cases j <;> norm_num [powApprox,powList,D,hi,E,List.getD]
  exact abs_le.mpr ⟨by linarith,by linarith⟩

theorem powApprox_abs_le (j : Nat) (hj : j ≤ 31) : |(powApprox j:Real)| ≤ D := by
  interval_cases j <;> norm_num [powApprox,powList,D,List.getD,abs_of_nonneg]

/-- Words represented by the finite positions occupied by ones. -/
def bitsAt (l : List Nat) : Bits := fun i => l.contains i

def wordWeight (w : Bits) (m : Nat) : Nat :=
  ∑ j ∈ range m, if w j then 7 else 1

def suffixWeight (w : Bits) (m d : Nat) : Nat :=
  ∑ j ∈ range d, if w (m-d+j) then 7 else 1

theorem suffixWeight_le (w : Bits) (m d : Nat) (hd : d ≤ m) :
    suffixWeight w m d ≤ wordWeight w m := by
  unfold suffixWeight wordWeight
  have H := Finset.sum_range_add (fun i : Nat => if w i then 7 else 1) (m-d) d
  rw [Nat.sub_add_cancel hd] at H
  omega

theorem coin_power {p q : Real} (hp : p=q^7) (hqp : 1-p=q)
    (w : Bits) (m : Nat) :
    coin p w m = q^(wordWeight w m) := by
  unfold coin wordWeight
  rw [← Finset.prod_pow_eq_pow_sum]
  apply prod_congr rfl
  intro i hi
  rw [hp] at *
  cases H : w i
  · simp [H,← hp,hqp]
  · simp [H]

def overlapTest (w : Bits) (m d : Nat) : Bool :=
  (List.range (m-d)).all (fun j => w (d+j) == w j)

theorem overlapTest_correct (w : Bits) (m d : Nat) :
    overlapTest w m d=true ↔ overlap w m d := by
  simp [overlapTest,overlap,List.all_eq_true,List.mem_range]

def retApprox (w : Bits) (m d : Nat) : Int :=
  if overlapTest w m d then powApprox (suffixWeight w m d) else 0

def coeffApprox (w : Bits) (m d : Nat) : Int :=
  retApprox w m d - if d=0 then 0 else retApprox w m (d-1)

theorem ret_power {p q : Real} (hp : p=q^7) (hqp : 1-p=q) (w : Bits) (m d : Nat) (hd : d ≤ m) :
    ret p w m d =
      if overlapTest w m d then q^(suffixWeight w m d) else 0 := by
  rw [ret_short p w m d hd]
  by_cases H : overlapTest w m d=true
  · rw [if_pos H,if_pos ((overlapTest_correct w m d).mp H),coin_power hp hqp]
    rfl
  · rw [if_neg H,if_neg (mt (overlapTest_correct w m d).mpr H)]

theorem retApprox_bound {p q : Real} (hp : p=q^7) (hqp : 1-p=q) (hq0 : 0 < q) (hq : q^7+q=1)
    (w : Bits) (m d : Nat) (hd : d ≤ m) (hW : wordWeight w m ≤ 31) :
    |(D:Real)*ret p w m d-retApprox w m d| ≤ 1 := by
  rw [ret_power hp hqp w m d hd]
  unfold retApprox
  by_cases H : overlapTest w m d=true
  · rw [if_pos H,if_pos H]
    exact powApprox_bounds q hq0 hq _ ((suffixWeight_le w m d hd).trans hW)
  · simp [H]

theorem coeffApprox_bound {p q : Real} (hp0 : 0 < p) (hp1 : p < 1) (hp : p=q^7) (hqp : 1-p=q)
    (hq0 : 0 < q) (hq : q^7+q=1) (w : Bits) (m d : Nat) (hd : d ≤ m) (hW : wordWeight w m ≤ 31) :
    |(D:Real)*(lawOf hp0 hp1 w m).coeff d-coeffApprox w m d| ≤ 2 := by
  unfold Law.coeff coeffApprox
  change |(D:Real)*(ret p w m d - if d=0 then 0 else ret p w m (d-1))-
    ((retApprox w m d:Int)-if d=0 then 0 else retApprox w m (d-1):Int)| ≤ 2
  push_cast
  have H := retApprox_bound hp hqp hq0 hq w m d hd hW
  by_cases Hd : d=0
  · simp [Hd] at H ⊢
    linarith
  · rw [if_neg Hd,if_neg Hd]
    have Hprev := retApprox_bound hp hqp hq0 hq w m (d-1) (by omega) hW
    rw [show (D:Real)*(ret p w m d-ret p w m (d-1))-(retApprox w m d-retApprox w m (d-1))=
      ((D:Real)*ret p w m d-retApprox w m d)-((D:Real)*ret p w m (d-1)-retApprox w m (d-1)) by ring]
    exact (abs_sub _ _).trans (by linarith)

theorem coeffApprox_l1 {p q : Real} (hp0 : 0 < p) (hp1 : p < 1) (hp : p=q^7) (hqp : 1-p=q)
    (hq0 : 0 < q) (hq : q^7+q=1) (w : Bits) (m : Nat) (hW : wordWeight w m ≤ 31)
    (P : Nat→Int) (HP : ∀ d ≤ m, P d=coeffApprox w m d) :
    l1 (m+1) (fun i => (D:Real)*(lawOf hp0 hp1 w m).coeff i-P i) ≤ (2*(m+1):Int) := by
  unfold l1
  calc
    _ ≤ ∑ i ∈ range (m+1), (2:Real) := by
      apply sum_le_sum
      intro i hi
      have Hi : i ≤ m := by have := mem_range.mp hi; omega
      change |(D:Real)*(lawOf hp0 hp1 w m).coeff i-P i| ≤ 2
      rw [HP i Hi]
      exact coeffApprox_bound hp0 hp1 hp hqp hq0 hq w m i Hi hW
    _ = _ := by simp; ring

theorem probApprox_bound {p q : Real} (hp0 : 0 < p) (hp1 : p < 1) (hp : p=q^7) (hqp : 1-p=q)
    (hq0 : 0 < q) (hq : q^7+q=1) (w : Bits) (m : Nat) (hW : wordWeight w m ≤ 31) :
    |(D:Real)*(lawOf hp0 hp1 w m).prob-powApprox (wordWeight w m)| ≤ 1 := by
  change |(D:Real)*coin p w m-powApprox (wordWeight w m)| ≤ 1
  rw [coin_power hp hqp]
  exact powApprox_bounds q hq0 hq _ hW

theorem prob_le_one {p q : Real} (hp0 : 0 < p) (hp1 : p < 1) (hp : p=q^7) (hqp : 1-p=q)
    (hq0 : 0 < q) (hq1 : q ≤ 1) (w : Bits) (m : Nat) :
    |(lawOf hp0 hp1 w m).prob| ≤ 1 := by
  change |coin p w m| ≤ 1
  rw [coin_power hp hqp,abs_of_nonneg (pow_nonneg hq0.le _)]
  exact pow_le_one₀ hq0.le hq1

end RiisP7


namespace RiisP7
open RiisUnequal
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def listAt (l : List Int) (i : Nat) : Int := l.getD i 0

def a1 : Bits := bitsAt [0,5,7]
def P_a1 : Nat→Int := listAt [281474976710656, -281474976710656, 0, 0, 0, 0, 0, 3736191279089, -3736191279089, 0, 0, 0, 306012173273]
theorem weight_a1 : wordWeight a1 12=30 := by decide
theorem coeff_a1 (d : Nat) (hd : d ≤ 12) : P_a1 d=coeffApprox a1 12 d := by
  have H : ∀ i : Fin 13, P_a1 i.val=coeffApprox a1 12 i.val := by decide
  exact H ⟨d, by omega⟩

def b1 : Bits := bitsAt [0,16]
def P_b1 : Nat→Int := listAt [281474976710656, -281474976710656, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1888247826740, -1888247826740, 306012173273]
theorem weight_b1 : wordWeight b1 18=30 := by decide
theorem coeff_b1 (d : Nat) (hd : d ≤ 18) : P_b1 d=coeffApprox b1 18 d := by
  have H : ∀ i : Fin 19, P_b1 i.val=coeffApprox b1 18 i.val := by decide
  exact H ⟨d, by omega⟩

def c1 : Bits := bitsAt [0]
def P_c1 : Nat→Int := listAt [281474976710656, -281474976710656, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 306012173273]
theorem weight_c1 : wordWeight c1 24=30 := by decide
theorem coeff_c1 (d : Nat) (hd : d ≤ 24) : P_c1 d=coeffApprox c1 24 d := by
  have H : ∀ i : Fin 25, P_c1 i.val=coeffApprox c1 24 i.val := by decide
  exact H ⟨d, by omega⟩

def a2 : Bits := bitsAt [0,5,8]
def P_a2 : Nat→Int := listAt [281474976710656, -281474976710656, 0, 0, 0, 0, 0, 0, 2976042069302, -2976042069302, 0, 0, 0, 243752268915]
theorem weight_a2 : wordWeight a2 13=31 := by decide
theorem coeff_a2 (d : Nat) (hd : d ≤ 13) : P_a2 d=coeffApprox a2 13 d := by
  have H : ∀ i : Fin 14, P_a2 i.val=coeffApprox a2 13 i.val := by decide
  exact H ⟨d, by omega⟩

def b2 : Bits := bitsAt [0,17]
def P_b2 : Nat→Int := listAt [281474976710656, -281474976710656, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1504073145585, -1504073145585, 243752268915]
theorem weight_b2 : wordWeight b2 19=31 := by decide
theorem coeff_b2 (d : Nat) (hd : d ≤ 19) : P_b2 d=coeffApprox b2 19 d := by
  have H : ∀ i : Fin 20, P_b2 i.val=coeffApprox b2 19 i.val := by decide
  exact H ⟨d, by omega⟩

def c2 : Bits := bitsAt [0]
def P_c2 : Nat→Int := listAt [281474976710656, -281474976710656, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 243752268915]
theorem weight_c2 : wordWeight c2 25=31 := by decide
theorem coeff_c2 (d : Nat) (hd : d ≤ 25) : P_c2 d=coeffApprox c2 25 d := by
  have H : ∀ i : Fin 26, P_c2 i.val=coeffApprox c2 25 i.val := by decide
  exact H ⟨d, by omega⟩

def T_a1_b1 : Nat→Int := listAt [-140624683513525, 727254875045188, -141275348733300, -141099948841459, -140949448219295, -140798783163629, -140647953860315, -140497293170613, -140344748417220, -140192318717022, -140040390850964, -139888299621108, 141738598811498, 141890350855414, 142041941875803, 142193317197119, 142344530426090, 129491367866841247]
def R_a1_b1 : Nat→Int := listAt [129348872280324159, -142646476461969, -139061013583839, -139211578394394, -139361979625203, -139512218547594, -139662294272010, 1577421307023321, -141243367258015, -141088943003904, -140934354178536, -140779600958131]
theorem int_cert_a1_b1 : boundZ D 12 18 P_a1 P_b1 T_a1_b1 R_a1_b1 26 38 < marginZ D (powApprox 30) (powApprox 30) 12 18 T_a1_b1 R_a1_b1 := by decide

def T_b1_c1 : Nat→Int := listAt [-142497892120791, -142342762271324, -142187466425364, -142032004769534, -141876377474100, -141720584726112, -141564626706753, -141408503598067, -141252215581840, -141095762838994, -140939145548510, -140784416746602, -140629523762231, -140474799462784, -140320244029640, -140165857641864, -140011640480888, -139857592726830, 141771262143363, 141924970539905, 142078508991945, 142231877319858, 142385075345170, 131214418142889774]
def R_b1_c1 : Nat→Int := listAt [131071880040000683, -142690959773467, -142843645819674, -142996160849928, -143148518458389, -143300704695125, -143452723846956, -143604575736019, -143756260547373, -143907778465291, -144059129675043, -142322066535109, -142473084884413, -142317924908223, -142162598965579, -142007107242435, 737431659090716, -142652855788078]
theorem int_cert_b1_c1 : boundZ D 18 24 P_b1 P_c1 T_b1_c1 R_b1_c1 38 50 < marginZ D (powApprox 30) (powApprox 30) 18 24 T_b1_c1 R_b1_c1 := by decide

def T_a1_c1 : Nat→Int := listAt [-140629442895698, -140476779404791, -140324286879675, -140171911579263, -140019707595165, -139867675103130, -139715814277245, -139564125292662, -139412599493128, -139261237051665, -139110038859728, -138959004373702, 142666842936008, 142817549841495, 142968093241597, 143118473150388, 143268689755133, 143418743254776, 143568633828766, 139982170387350, 140131735663100, 140281138552364, 140430379233272, 129493829497887894]
def R_a1_c1 : Nat→Int := listAt [129353250040006688, -140422362498326, -140265105433484, -140157279637232, -139999699734388, -139841958675467, -139684056635430, 1577459616687023, -141239806867642, -141087459339361, -140934949384198, -140782277178502]
theorem int_cert_a1_c1 : marginZ D (powApprox 30) (powApprox 30) 12 24 T_a1_c1 R_a1_c1 + boundZ D 12 24 P_a1 P_c1 T_a1_c1 R_a1_c1 26 50 < 0 := by decide

def T_a2_b2 : Nat→Int := listAt [-140771294103408, 727981039028740, -141284976667809, -141164793717465, -141028603403296, -140908211026644, -140787714074524, -140667112637541, -140546617893717, -140424927430318, -140303343838312, -140181839959684, -140060611270819, 141535655118340, 141656837565317, 141777912689656, 141898884866323, 142019726461145, 162698972881961475]
def R_a2_b2 : Nat→Int := listAt [162556832417031548, -142261099893894, -142381633329224, -139526019703939, -139646343900000, -139766563942017, -139886679852508, -140006692162332, 1578834664676032, -141263030726138, -141140253602914, -141017371719960, -140894385190357]
theorem int_cert_a2_b2 : boundZ D 13 19 P_a2 P_b2 T_a2_b2 R_a2_b2 28 40 < marginZ D (powApprox 31) (powApprox 31) 13 19 T_a2_b2 R_a2_b2 := by decide

def T_b2_c2 : Nat→Int := listAt [-142261265654121, -142138044228378, -142014717339886, -141891285081718, -141767747548338, -141644104826608, -141520357010182, -141396504191531, -141272546462216, -141148483913495, -141024316637447, -140900044724487, -140776970766772, -140653792352300, -140530720662976, -140407755790126, -140284897823570, -140162146852770, -140039502971242, 141558010430387, 141680439853135, 141802761914083, 141924976524047, 142047083590581, 164419558643596590]
def R_b2_c2 : Nat→Int := listAt [164277389560572554, -142290974732433, -142412758626583, -142534434616030, -142656002610956, -142777469481024, -142898828175478, -143020080860829, -143141227446941, -143262268026760, -143383202692931, -143504031538357, -142120681511595, -142241298996589, -142118058671790, -141994712899482, -141871261773131, 736075300240467, -142384381523824]
theorem int_cert_b2_c2 : boundZ D 19 25 P_b2 P_c2 T_b2_c2 R_b2_c2 40 52 < marginZ D (powApprox 31) (powApprox 31) 19 25 T_b2_c2 R_b2_c2 := by decide

def T_a2_c2 : Nat→Int := listAt [-140774446954857, -140652568531696, -140530797905044, -140409135164217, -140287580397981, -140166106447909, -140044740651494, -139923483097443, -139802333875272, -139681293073974, -139560356317926, -139439523698439, -139318795300793, 142276805199679, 142397324587820, 142517739669581, 142638050540107, 142758257292570, 142878359950891, 142998358609373, 143118253363036, 140262002241549, 140381689474419, 140501273081149, 162701093954652360]
def R_a2_c2 : Nat→Int := listAt [162560473201500913, -140740129774183, -140615650770563, -140491068498911, -140366383048553, -140273060276980, -140148168736808, -140023174285533, 1578857930029230, -141260925968504, -141139461596472, -141017893577448, -140896222001171]
theorem int_cert_a2_c2 : marginZ D (powApprox 31) (powApprox 31) 13 25 T_a2_c2 R_a2_c2 + boundZ D 13 25 P_a2 P_c2 T_a2_c2 R_a2_c2 28 52 < 0 := by decide

end RiisP7


namespace RiisP7
open RiisUnequal

theorem win_swap_sum {p : Real} (hp : 0<p) (hq : p<1) (m n : Nat) (a b : Bits) :
    W p m n a b+W p n m b a=1 := by
  have H := score_swap (lawOf hp hq a m) (lawOf hp hq b n) m n
  rw [score_half_unequal hp hq,score_half_unequal hp hq] at H
  linarith

theorem edge_a1_b1 (p : Real) (hp0 : 0<p) (hp1 : p<1) (hp : p=(1-p)^7) :
    1/2 < W p 12 18 a1 b1 := by
  let q := 1-p
  have hq0 : 0<q := by dsimp [q]; linarith
  have hq1 : q ≤ 1 := by dsimp [q]; linarith
  have hpoly : q^7+q=1 := by dsimp [q]; linarith
  have hpa : p=q^7 := hp
  have hqp : 1-p=q := rfl
  refine dyadic_word_positive hp0 hp1 12 18 (by omega) (by omega) a1 b1
    P_a1 P_b1 T_a1_b1 R_a1_b1 D (powApprox 30) (powApprox 30) 26 38
    Dpos (prob_le_one hp0 hp1 hpa hqp hq0 hq1 b1 18) (powApprox_abs_le 30 (by omega)) ?_ ?_ ?_ ?_ int_cert_a1_b1
  · simpa [weight_a1] using probApprox_bound hp0 hp1 hpa hqp hq0 hpoly a1 12 (by rw [weight_a1] <;> omega)
  · simpa [weight_b1] using probApprox_bound hp0 hp1 hpa hqp hq0 hpoly b1 18 (by rw [weight_b1] <;> omega)
  · exact coeffApprox_l1 hp0 hp1 hpa hqp hq0 hpoly a1 12 (by rw [weight_a1] <;> omega) P_a1 coeff_a1
  · exact coeffApprox_l1 hp0 hp1 hpa hqp hq0 hpoly b1 18 (by rw [weight_b1] <;> omega) P_b1 coeff_b1

theorem edge_b1_c1 (p : Real) (hp0 : 0<p) (hp1 : p<1) (hp : p=(1-p)^7) :
    1/2 < W p 18 24 b1 c1 := by
  let q := 1-p
  have hq0 : 0<q := by dsimp [q]; linarith
  have hq1 : q ≤ 1 := by dsimp [q]; linarith
  have hpoly : q^7+q=1 := by dsimp [q]; linarith
  have hpa : p=q^7 := hp
  have hqp : 1-p=q := rfl
  refine dyadic_word_positive hp0 hp1 18 24 (by omega) (by omega) b1 c1
    P_b1 P_c1 T_b1_c1 R_b1_c1 D (powApprox 30) (powApprox 30) 38 50
    Dpos (prob_le_one hp0 hp1 hpa hqp hq0 hq1 c1 24) (powApprox_abs_le 30 (by omega)) ?_ ?_ ?_ ?_ int_cert_b1_c1
  · simpa [weight_b1] using probApprox_bound hp0 hp1 hpa hqp hq0 hpoly b1 18 (by rw [weight_b1] <;> omega)
  · simpa [weight_c1] using probApprox_bound hp0 hp1 hpa hqp hq0 hpoly c1 24 (by rw [weight_c1] <;> omega)
  · exact coeffApprox_l1 hp0 hp1 hpa hqp hq0 hpoly b1 18 (by rw [weight_b1] <;> omega) P_b1 coeff_b1
  · exact coeffApprox_l1 hp0 hp1 hpa hqp hq0 hpoly c1 24 (by rw [weight_c1] <;> omega) P_c1 coeff_c1

theorem edge_a1_c1 (p : Real) (hp0 : 0<p) (hp1 : p<1) (hp : p=(1-p)^7) :
    W p 12 24 a1 c1 < 1/2 := by
  let q := 1-p
  have hq0 : 0<q := by dsimp [q]; linarith
  have hq1 : q ≤ 1 := by dsimp [q]; linarith
  have hpoly : q^7+q=1 := by dsimp [q]; linarith
  have hpa : p=q^7 := hp
  have hqp : 1-p=q := rfl
  refine dyadic_word_negative hp0 hp1 12 24 (by omega) (by omega) a1 c1
    P_a1 P_c1 T_a1_c1 R_a1_c1 D (powApprox 30) (powApprox 30) 26 50
    Dpos (prob_le_one hp0 hp1 hpa hqp hq0 hq1 c1 24) (powApprox_abs_le 30 (by omega)) ?_ ?_ ?_ ?_ int_cert_a1_c1
  · simpa [weight_a1] using probApprox_bound hp0 hp1 hpa hqp hq0 hpoly a1 12 (by rw [weight_a1] <;> omega)
  · simpa [weight_c1] using probApprox_bound hp0 hp1 hpa hqp hq0 hpoly c1 24 (by rw [weight_c1] <;> omega)
  · exact coeffApprox_l1 hp0 hp1 hpa hqp hq0 hpoly a1 12 (by rw [weight_a1] <;> omega) P_a1 coeff_a1
  · exact coeffApprox_l1 hp0 hp1 hpa hqp hq0 hpoly c1 24 (by rw [weight_c1] <;> omega) P_c1 coeff_c1

theorem edge_a2_b2 (p : Real) (hp0 : 0<p) (hp1 : p<1) (hp : p=(1-p)^7) :
    1/2 < W p 13 19 a2 b2 := by
  let q := 1-p
  have hq0 : 0<q := by dsimp [q]; linarith
  have hq1 : q ≤ 1 := by dsimp [q]; linarith
  have hpoly : q^7+q=1 := by dsimp [q]; linarith
  have hpa : p=q^7 := hp
  have hqp : 1-p=q := rfl
  refine dyadic_word_positive hp0 hp1 13 19 (by omega) (by omega) a2 b2
    P_a2 P_b2 T_a2_b2 R_a2_b2 D (powApprox 31) (powApprox 31) 28 40
    Dpos (prob_le_one hp0 hp1 hpa hqp hq0 hq1 b2 19) (powApprox_abs_le 31 (by omega)) ?_ ?_ ?_ ?_ int_cert_a2_b2
  · simpa [weight_a2] using probApprox_bound hp0 hp1 hpa hqp hq0 hpoly a2 13 (by rw [weight_a2] <;> omega)
  · simpa [weight_b2] using probApprox_bound hp0 hp1 hpa hqp hq0 hpoly b2 19 (by rw [weight_b2] <;> omega)
  · exact coeffApprox_l1 hp0 hp1 hpa hqp hq0 hpoly a2 13 (by rw [weight_a2] <;> omega) P_a2 coeff_a2
  · exact coeffApprox_l1 hp0 hp1 hpa hqp hq0 hpoly b2 19 (by rw [weight_b2] <;> omega) P_b2 coeff_b2

theorem edge_b2_c2 (p : Real) (hp0 : 0<p) (hp1 : p<1) (hp : p=(1-p)^7) :
    1/2 < W p 19 25 b2 c2 := by
  let q := 1-p
  have hq0 : 0<q := by dsimp [q]; linarith
  have hq1 : q ≤ 1 := by dsimp [q]; linarith
  have hpoly : q^7+q=1 := by dsimp [q]; linarith
  have hpa : p=q^7 := hp
  have hqp : 1-p=q := rfl
  refine dyadic_word_positive hp0 hp1 19 25 (by omega) (by omega) b2 c2
    P_b2 P_c2 T_b2_c2 R_b2_c2 D (powApprox 31) (powApprox 31) 40 52
    Dpos (prob_le_one hp0 hp1 hpa hqp hq0 hq1 c2 25) (powApprox_abs_le 31 (by omega)) ?_ ?_ ?_ ?_ int_cert_b2_c2
  · simpa [weight_b2] using probApprox_bound hp0 hp1 hpa hqp hq0 hpoly b2 19 (by rw [weight_b2] <;> omega)
  · simpa [weight_c2] using probApprox_bound hp0 hp1 hpa hqp hq0 hpoly c2 25 (by rw [weight_c2] <;> omega)
  · exact coeffApprox_l1 hp0 hp1 hpa hqp hq0 hpoly b2 19 (by rw [weight_b2] <;> omega) P_b2 coeff_b2
  · exact coeffApprox_l1 hp0 hp1 hpa hqp hq0 hpoly c2 25 (by rw [weight_c2] <;> omega) P_c2 coeff_c2

theorem edge_a2_c2 (p : Real) (hp0 : 0<p) (hp1 : p<1) (hp : p=(1-p)^7) :
    W p 13 25 a2 c2 < 1/2 := by
  let q := 1-p
  have hq0 : 0<q := by dsimp [q]; linarith
  have hq1 : q ≤ 1 := by dsimp [q]; linarith
  have hpoly : q^7+q=1 := by dsimp [q]; linarith
  have hpa : p=q^7 := hp
  have hqp : 1-p=q := rfl
  refine dyadic_word_negative hp0 hp1 13 25 (by omega) (by omega) a2 c2
    P_a2 P_c2 T_a2_c2 R_a2_c2 D (powApprox 31) (powApprox 31) 28 52
    Dpos (prob_le_one hp0 hp1 hpa hqp hq0 hq1 c2 25) (powApprox_abs_le 31 (by omega)) ?_ ?_ ?_ ?_ int_cert_a2_c2
  · simpa [weight_a2] using probApprox_bound hp0 hp1 hpa hqp hq0 hpoly a2 13 (by rw [weight_a2] <;> omega)
  · simpa [weight_c2] using probApprox_bound hp0 hp1 hpa hqp hq0 hpoly c2 25 (by rw [weight_c2] <;> omega)
  · exact coeffApprox_l1 hp0 hp1 hpa hqp hq0 hpoly a2 13 (by rw [weight_a2] <;> omega) P_a2 coeff_a2
  · exact coeffApprox_l1 hp0 hp1 hpa hqp hq0 hpoly c2 25 (by rw [weight_c2] <;> omega) P_c2 coeff_c2

/-- The two source Riis p7 examples, independently checked as actual unequal-
    length Bernoulli races with the exact arithmetic-bias certificates. -/
theorem two_p7_cycles (p : Real) (hp0 : 0<p) (hp1 : p<1) (hp : p=(1-p)^7) :
    (1/2 < W p 12 18 a1 b1 ∧ 1/2 < W p 18 24 b1 c1 ∧ 1/2 < W p 24 12 c1 a1) ∧
    (1/2 < W p 13 19 a2 b2 ∧ 1/2 < W p 19 25 b2 c2 ∧ 1/2 < W p 25 13 c2 a2) := by
  refine ⟨⟨edge_a1_b1 p hp0 hp1 hp, edge_b1_c1 p hp0 hp1 hp,?_⟩,
      ⟨edge_a2_b2 p hp0 hp1 hp, edge_b2_c2 p hp0 hp1 hp,?_⟩⟩
  · have H := edge_a1_c1 p hp0 hp1 hp
    have H' := win_swap_sum hp0 hp1 12 24 a1 c1
    linarith
  · have H := edge_a2_c2 p hp0 hp1 hp
    have H' := win_swap_sum hp0 hp1 13 25 a2 c2
    linarith

end RiisP7
#print axioms RiisP7.two_p7_cycles
