import LucasPowers

namespace LucasPowers.Zero

theorem alpha_gt_eight_fifths : (8:ℝ)/5<α := by
  unfold α
  have h := Real.sq_sqrt (by norm_num : 0≤(5:ℝ))
  have hh := Real.sqrt_nonneg 5
  nlinarith

theorem beta_abs_lt_five_eighths : |β|<(5:ℝ)/8 := by
  unfold β
  rw [abs_lt]
  have h := Real.sq_sqrt (by norm_num : 0≤(5:ℝ))
  have hh := Real.sqrt_nonneg 5
  constructor <;> nlinarith

theorem small_binet_ratio (m : ℕ) (hm : 8≤m) :
    |β^m/α^m|<1/1000 := by
  have ha : 0<α := by linarith [alpha_gt_eight_fifths]
  rw [abs_div,abs_pow,abs_of_pos (pow_pos ha _),div_lt_iff₀ (pow_pos ha _)]
  have h1 : |β|^m≤((5:ℝ)/8)^m := pow_le_pow_left₀ (abs_nonneg _) (le_of_lt beta_abs_lt_five_eighths) _
  have h2 : ((5:ℝ)/8)^m≤((5:ℝ)/8)^8 := pow_le_pow_of_le_one (by norm_num) (by norm_num) hm
  have h3 : ((8:ℝ)/5)^8≤((8:ℝ)/5)^m := pow_le_pow_right₀ (by norm_num) hm
  have h4 : ((8:ℝ)/5)^m≤α^m := pow_le_pow_left₀ (by norm_num) (le_of_lt alpha_gt_eight_fifths) _
  have h5 : ((5:ℝ)/8)^8<1/1000*((8:ℝ)/5)^8 := by norm_num
  linarith

theorem large_m_power_comparison (m b : ℕ) (hm : 8≤m) (hb : b≤119) :
    (7:ℝ)/8*α^(m*b)≤(L m:ℝ)^b ∧
    (L m:ℝ)^b≤(8:ℝ)/7*α^(m*b) := by
  have ha : 0<α := by linarith [alpha_gt_eight_fifths]
  let u := (L m:ℝ)/α^m
  have hsmall := small_binet_ratio m hm
  rw [abs_lt] at hsmall
  have hu : u=1+β^m/α^m := by
    dsimp [u]
    rw [binet,add_div,div_self (ne_of_gt (pow_pos ha _))]
  have hlow : (999:ℝ)/1000≤u := by linarith
  have hhigh : u≤(1001:ℝ)/1000 := by linarith
  have hp1 : ((999:ℝ)/1000)^119≤((999:ℝ)/1000)^b :=
    pow_le_pow_of_le_one (by norm_num) (by norm_num) hb
  have hp2 : ((1001:ℝ)/1000)^b≤((1001:ℝ)/1000)^119 :=
    pow_le_pow_right₀ (by norm_num) hb
  have hp3 : ((999:ℝ)/1000)^b≤u^b :=
    pow_le_pow_left₀ (by norm_num) hlow _
  have hp4 : u^b≤((1001:ℝ)/1000)^b :=
    pow_le_pow_left₀ (by linarith) hhigh _
  have hb1 : (7:ℝ)/8≤((999:ℝ)/1000)^119 := by norm_num
  have hb2 : ((1001:ℝ)/1000)^119≤(8:ℝ)/7 := by norm_num
  have hu1 : (7:ℝ)/8≤u^b := hb1.trans (hp1.trans hp3)
  have hu2 : u^b≤(8:ℝ)/7 := hp4.trans (hp2.trans hb2)
  have he : (L m:ℝ)^b=u^b*α^(m*b) := by
    rw [pow_mul]
    dsimp [u]
    rw [div_pow]
    field_simp
  rw [he]
  exact ⟨mul_le_mul_of_nonneg_right hu1 (by positivity),mul_le_mul_of_nonneg_right hu2 (by positivity)⟩

theorem zero_trace_constant (m b : ℕ) :
    L m ∣ L (m*b) ∨ L m ∣ L (m*b)-2 ∨ L m ∣ L (m*b)+2 := by
  by_cases h : b%2=0
  · obtain ⟨v,rfl⟩ : ∃ v,b=2*v := ⟨b/2,by omega⟩
    obtain ⟨a,c,ha,hc⟩ := trace_expansion (L m) ((-1:ℤ)^m) v
    rw [trace_eval] at ha
    have hs := exponent_sign_sq m v
    have hs' : ((-((-1:ℤ)^m))^v-1)*((-((-1:ℤ)^m))^v+1)=0 := by nlinarith only [hs]
    rcases mul_eq_zero.mp hs' with h1|h2
    · right; left
      refine ⟨L m*a,?_⟩
      have he : (-((-1:ℤ)^m))^v=1 := by omega
      rw [he] at ha
      nlinarith only [ha]
    · right; right
      refine ⟨L m*a,?_⟩
      have he : (-((-1:ℤ)^m))^v=-1 := by omega
      rw [he] at ha
      nlinarith only [ha]
  · obtain ⟨v,rfl⟩ : ∃ v,b=2*v+1 := ⟨b/2,by omega⟩
    obtain ⟨a,c,ha,hc⟩ := trace_expansion (L m) ((-1:ℤ)^m) v
    rw [trace_eval] at hc
    left
    refine ⟨((2*v+1:ℕ):ℤ)*(-((-1:ℤ)^m))^v+(L m)^2*c,?_⟩
    rw [hc]
    ring

theorem zero_not_exact_multiple (m a b : ℕ) (hm : 3≤m) (ha : 1≤a) (hab : a<b) :
    L (m*b)≠1+(L m)^a+(L m)^b := by
  intro he
  let x := L m
  have hx : 4≤x := by
    have h3 : L 3=4 := by decide
    by_cases h : m=3
    · simp [x,h,h3]
    · have hh := L_lt 3 m (by omega) (by omega)
      omega
  have hp : x∣L (m*b)-1 := by
    obtain ⟨a',rfl⟩ : ∃ a',a=a'+1 := ⟨a-1,by omega⟩
    obtain ⟨b',rfl⟩ : ∃ b',b=b'+1 := ⟨b-1,by omega⟩
    refine ⟨x^a'+x^b',?_⟩
    rw [he,pow_succ,pow_succ]
    dsimp [x]
    ring
  rcases zero_trace_constant m b with h|h|h
  · have hh := dvd_sub h hp
    have h1 : x∣(1:ℤ) := by convert hh using 1; ring
    have := Int.le_of_dvd (by decide : (0:ℤ)<1) h1
    omega
  · have hh := dvd_sub hp h
    have h1 : x∣(1:ℤ) := by convert hh using 1; ring
    have := Int.le_of_dvd (by decide : (0:ℤ)<1) h1
    omega
  · have hh := dvd_sub h hp
    have h1 : x∣(3:ℤ) := by convert hh using 1; ring
    have := Int.le_of_dvd (by decide : (0:ℤ)<3) h1
    omega

theorem zero_large_m_impossible (m r a b : ℕ) (hm : 8≤m) (ha : 1≤a)
    (hab : a<b) (hb : b≤119) :
    L r≠1+(L m)^a+(L m)^b := by
  intro he
  let x := (L m:ℝ)
  have hx : 47≤L m := by
    have h8 : L 8=47 := by decide
    by_cases h : m=8
    · simp [h,h8]
    · have hh := L_lt 8 m (by omega) (by omega)
      omega
  have hx' : (47:ℝ)≤x := by dsimp [x]; exact_mod_cast hx
  have hxp : 0<x := by linarith
  have hbase : 1≤x := by linarith
  have hpow : x^1≤x^b := pow_le_pow_right₀ hbase (by omega)
  rw [pow_one] at hpow
  have hpow' : x^(a+1)≤x^b := pow_le_pow_right₀ hbase (by omega)
  rw [pow_succ] at hpow'
  have hsmall : 16*x^a≤x^b := by
    have hh := mul_le_mul_of_nonneg_left (by linarith : (16:ℝ)≤x) (le_of_lt (pow_pos hxp a))
    linarith
  have hsmall' : 32≤x^b := by linarith
  have he' : (L r:ℝ)=1+x^a+x^b := by dsimp [x]; exact_mod_cast he
  have hbeta : |β^r|≤1 := by
    rw [abs_pow]
    exact pow_le_one₀ (abs_nonneg _) (le_of_lt beta_abs_lt_one)
  rw [abs_le] at hbeta
  have hbin := binet r
  rw [he'] at hbin
  have hleft : x^b≤α^r := by linarith [pow_pos hxp a]
  have hright : α^r≤(9:ℝ)/8*x^b := by linarith
  have ⟨hlo,hhi⟩ := large_m_power_comparison m b hm hb
  change (7:ℝ)/8*α^(m*b)≤x^b at hlo
  change x^b≤(8:ℝ)/7*α^(m*b) at hhi
  have hα := alpha_gt_eight_fifths
  have hαp : 0<α := by linarith
  have hlow : α^(m*b)<α^(r+1) := by
    rw [pow_succ]
    have hh : α^(m*b)<((7:ℝ)/8*α^(m*b))*α := by
      have hcoef : (1:ℝ)<(7/8)*α := by linarith
      have hh := mul_lt_mul_of_pos_right hcoef (pow_pos hαp (m*b))
      nlinarith only [hh]
    exact hh.trans_le (mul_le_mul_of_nonneg_right (hlo.trans hleft) (le_of_lt hαp))
  have hup : α^r<α^(m*b+1) := by
    rw [pow_succ]
    have hh : (9:ℝ)/7*α^(m*b)<α^(m*b)*α := by
      have hcoef : (9:ℝ)/7<α := by linarith
      have hh := mul_lt_mul_of_pos_right hcoef (pow_pos hαp (m*b))
      linarith
    have hh' := mul_le_mul_of_nonneg_left hhi (by norm_num : (0:ℝ)≤9/8)
    have hr' : α^r≤(9:ℝ)/7*α^(m*b) := by linarith
    exact hr'.trans_lt hh
  have h1 := (pow_lt_pow_iff_right₀ alpha_gt_one).mp hlow
  have h2 := (pow_lt_pow_iff_right₀ alpha_gt_one).mp hup
  have hr : r=m*b := by omega
  rw [hr] at he
  exact zero_not_exact_multiple m a b (by omega) ha hab he

theorem zero_degree_log (m r a b : ℕ) (hm : 2≤m) (ha : 1≤a) (hab : a<b)
    (he : L r=1+(L m)^a+(L m)^b) :
    Nat.log (L m).toNat (L r).toNat=b := by
  let x := L m
  have hx : 3≤x := by
    have hh : L 2=3 := by decide
    by_cases h : m=2
    · simp [x,h,hh]
    · have hlt := L_lt 2 m (by omega) hm
      omega
  have hxp : 0<x := by omega
  have hp : x^b≤L r := by
    have hh := pow_pos hxp a
    dsimp [x] at *
    omega
  have hlt : L r<x^(b+1) := by
    have ht : x^a<x^b := pow_lt_pow_right₀ (by omega) hab
    have hu : x^0<x^b := pow_lt_pow_right₀ (by omega) (by omega)
    rw [pow_zero] at hu
    have hh : x^b*3≤x^b*x := mul_le_mul_of_nonneg_left hx (le_of_lt (pow_pos hxp _))
    rw [pow_succ]
    dsimp [x] at *
    linarith
  apply Nat.log_eq_of_pow_le_of_lt_pow
  · have hh : (((L m).toNat^b:ℕ):ℤ)≤((L r).toNat:ℤ) := by
      push_cast
      rw [Int.toNat_of_nonneg (le_of_lt (L_pos m)),Int.toNat_of_nonneg (le_of_lt (L_pos r))]
      exact hp
    exact_mod_cast hh
  · have hh : ((L r).toNat:ℤ)<(((L m).toNat^(b+1):ℕ):ℤ) := by
      push_cast
      rw [Int.toNat_of_nonneg (le_of_lt (L_pos m)),Int.toNat_of_nonneg (le_of_lt (L_pos r))]
      exact hlt
    exact_mod_cast hh

theorem zero_lower_degree_log (m r a b : ℕ) (hm : 2≤m) (_ha : 1≤a) (_hab : a<b)
    (he : L r=1+(L m)^a+(L m)^b) :
    Nat.log (L m).toNat (L r-1-(L m)^b).toNat=a := by
  rw [he]
  have hh : (1+(L m)^a+(L m)^b)-1-(L m)^b=(L m)^a := by ring
  rw [hh]
  have hcast : ((L m).toNat^a:ℤ)=(L m)^a := by
    rw [Int.toNat_of_nonneg (le_of_lt (L_pos m))]
  rw [←hcast,←Nat.cast_pow,Int.toNat_natCast]
  apply Nat.log_pow
  have hx : 3≤L m := by
    have hh : L 2=3 := by decide
    by_cases h : m=2
    · simp [h,hh]
    · have hlt := L_lt 2 m (by omega) hm
      omega
  have h2 : ((L m).toNat:ℤ)=L m := Int.toNat_of_nonneg (le_of_lt (L_pos m))
  omega

theorem zero_r_bound (m r a b : ℕ) (hm : 2≤m) (ha : 1≤a) (hab : a<b)
    (he : L r=1+(L m)^a+(L m)^b) :
    r≤3+(m+1)*b := by
  let x := (L m:ℝ)
  have hx : 3≤L m := by
    have hh : L 2=3 := by decide
    by_cases h : m=2
    · simp [h,hh]
    · have hlt := L_lt 2 m (by omega) hm
      omega
  have hx' : (3:ℝ)≤x := by dsimp [x]; exact_mod_cast hx
  have hxp : 0<x := by linarith
  have hxa : x<α^(m+1) := (lucas_real_bounds m hm).2
  have hα := alpha_gt_one
  have hap : 0<α := by linarith
  have hr2 : 2≤r := by
    have hh := pow_pos (L_pos m) a
    have hh' := pow_pos (L_pos m) b
    by_contra hn
    have hr : r=0 ∨ r=1 := by omega
    rcases hr with rfl|rfl <;> norm_num [L] at he <;> omega
  have hL := (lucas_real_bounds r hr2).1
  have he' : (L r:ℝ)=1+x^a+x^b := by
    dsimp [x]
    exact_mod_cast he
  have hsmall : x^a<x^b := pow_lt_pow_right₀ (by linarith : 1<x) hab
  have hone : x^0<x^b := pow_lt_pow_right₀ (by linarith : 1<x) (by omega)
  rw [pow_zero] at hone
  have hepow : x^b<α^((m+1)*b) := by
    rw [pow_mul]
    exact pow_lt_pow_left₀ hxa (le_of_lt hxp) (by omega)
  have hmul : 3*α^((m+1)*b)<α^((m+1)*b+3) := by
    rw [pow_add]
    simpa [mul_comm] using mul_lt_mul_of_pos_left alpha_cube_gt_three (pow_pos hap ((m+1)*b))
  have hlt : α^(r-1)<α^((m+1)*b+3) := by linarith
  have hindex := (pow_lt_pow_iff_right₀ hα).mp hlt
  omega

def checkZero (m : ℕ) : Prop :=
  ∀ r : Fin 956,
    let x := Lfast m
    let y := Lfast r.val
    let b := Nat.log x.toNat y.toNat
    let a := Nat.log x.toNat (y-1-x^b).toNat
    1≤a → a≤61 → a<b → b-a≤58 → y≠1+x^a+x^b

instance checkZeroDec (m : ℕ) : Decidable (checkZero m) := by
  unfold checkZero
  infer_instance

set_option maxHeartbeats 2000000 in
theorem check2 : checkZero 2 := by decide +kernel

set_option maxHeartbeats 2000000 in
theorem check3 : checkZero 3 := by decide +kernel

set_option maxHeartbeats 2000000 in
theorem check4 : checkZero 4 := by decide +kernel

set_option maxHeartbeats 2000000 in
theorem check5 : checkZero 5 := by decide +kernel

set_option maxHeartbeats 2000000 in
theorem check6 : checkZero 6 := by decide +kernel

set_option maxHeartbeats 2000000 in
theorem check7 : checkZero 7 := by decide +kernel

theorem checkZero_all (m : ℕ) (hm : 2≤m) (hm' : m≤7) : checkZero m := by
  have hh : m=2 ∨ m=3 ∨ m=4 ∨ m=5 ∨ m=6 ∨ m=7 := by omega
  rcases hh with rfl|rfl|rfl|rfl|rfl|rfl
  · exact check2
  · exact check3
  · exact check4
  · exact check5
  · exact check6
  · exact check7

theorem no_zero_equation_under_exponent_caps (m r a b : ℕ) (hm : 2≤m)
    (ha : 1≤a) (hab : a<b) (hamax : a≤61) (hgap : b-a≤58) :
    L r≠1+(L m)^a+(L m)^b := by
  intro he
  have hb : b≤119 := by omega
  have hm' : m≤7 := by
    by_contra hn
    exact zero_large_m_impossible m r a b (by omega) ha hab hb he
  have hrmax := zero_r_bound m r a b hm ha hab he
  have hr : r<956 := by nlinarith only [hrmax,hm',hb,mul_nonneg (show 0≤7-m by omega) (show 0≤119-b by omega)]
  let rr : Fin 956 := ⟨r,hr⟩
  have hcheck := checkZero_all m hm hm' rr
  dsimp [rr] at hcheck
  rw [Lfast_correct,Lfast_correct,zero_degree_log m r a b hm ha hab he,
    zero_lower_degree_log m r a b hm ha hab he] at hcheck
  exact hcheck ha hamax hab hgap he

end LucasPowers.Zero

#print axioms LucasPowers.Zero.alpha_gt_eight_fifths
#print axioms LucasPowers.Zero.beta_abs_lt_five_eighths
#print axioms LucasPowers.Zero.small_binet_ratio
#print axioms LucasPowers.Zero.large_m_power_comparison
#print axioms LucasPowers.Zero.zero_trace_constant
#print axioms LucasPowers.Zero.zero_not_exact_multiple
#print axioms LucasPowers.Zero.zero_large_m_impossible
#print axioms LucasPowers.Zero.zero_degree_log
#print axioms LucasPowers.Zero.zero_lower_degree_log
#print axioms LucasPowers.Zero.zero_r_bound
#print axioms LucasPowers.Zero.check2
#print axioms LucasPowers.Zero.check3
#print axioms LucasPowers.Zero.check4
#print axioms LucasPowers.Zero.check5
#print axioms LucasPowers.Zero.check6
#print axioms LucasPowers.Zero.check7
#print axioms LucasPowers.Zero.checkZero_all
#print axioms LucasPowers.Zero.no_zero_equation_under_exponent_caps
