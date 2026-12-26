import EJMRadius
import Mathlib.Data.Nat.Choose.Sum
open scoped BigOperators
namespace EJMPolygon
noncomputable section
set_option maxHeartbeats 1000000
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false

theorem norm_of_sq (z : ℂ) (r : ℝ) (hr : 0≤r) (h : z.re^2+z.im^2=r^2) :
    ‖z‖=r := by
  rw [Complex.norm_def,Complex.normSq_apply]
  rw [show z.re*z.re+z.im*z.im=r^2 by nlinarith]
  exact Real.sqrt_sq hr

theorem two_vectors_real (r t b : ℝ) (hr : 0≤r) (ht : 0≤t) (hb : 0≤b)
    (h1 : t≤r+b) (h2 : b≤r+t) (h3 : r≤t+b) :
    ∃ x y : ℂ, ‖x‖=t ∧ ‖y‖=b ∧ x+y=(r:ℂ) := by
  by_cases h0 : r=0
  · have he : t=b := by linarith
    refine ⟨(t:ℂ),-(t:ℂ),?_,?_,?_⟩
    · simp [Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg ht]
    · simp [Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg ht,he,hb]
    · simp [h0]
  · have hrp : 0<r := lt_of_le_of_ne hr (Ne.symm h0)
    let x : ℝ := (r^2+t^2-b^2)/(2*r)
    have hden : 0<2*r := by positivity
    have hrt : -b≤r-t ∧ r-t≤b := by constructor <;> linarith
    have hlow : (r-t)^2≤b^2 := by
      have habs : |r-t|≤b := abs_le.mpr hrt
      nlinarith [abs_nonneg (r-t),sq_abs (r-t),sq_nonneg (b-|r-t|)]
    have hhigh : b^2≤(r+t)^2 := by nlinarith
    have hxlo : -t≤x := (le_div_iff₀ hden).mpr (by nlinarith)
    have hxhi : x≤t := (div_le_iff₀ hden).mpr (by nlinarith)
    have hxsq : x^2≤t^2 := by
      have habs : |x|≤t := abs_le.mpr ⟨hxlo,hxhi⟩
      nlinarith [abs_nonneg x,sq_abs x,sq_nonneg (t-|x|)]
    let y := Real.sqrt (t^2-x^2)
    have hysq : y^2=t^2-x^2 := Real.sq_sqrt (by linarith)
    have hxe : 2*r*x=r^2+t^2-b^2 := by dsimp [x]; field_simp
    let w : ℂ := ⟨x,y⟩
    refine ⟨w,(r:ℂ)-w,?_,?_,?_⟩
    · apply norm_of_sq _ t ht
      change x^2+y^2=t^2
      linarith
    · apply norm_of_sq _ b hb
      simp only [Complex.sub_re,Complex.sub_im,Complex.ofReal_re,Complex.ofReal_im]
      change (r-x)^2+(0-y)^2=b^2
      nlinarith
    · ring

theorem two_vectors (z : ℂ) (t b : ℝ) (ht : 0≤t) (hb : 0≤b)
    (h1 : t≤‖z‖+b) (h2 : b≤‖z‖+t) (h3 : ‖z‖≤t+b) :
    ∃ x y : ℂ, ‖x‖=t ∧ ‖y‖=b ∧ x+y=z := by
  obtain ⟨x,y,hx,hy,hxy⟩ := two_vectors_real ‖z‖ t b (norm_nonneg _) ht hb h1 h2 h3
  by_cases hz : z=0
  · exact ⟨x,y,hx,hy,by simpa [hz] using hxy⟩
  · let c : ℂ := z/(‖z‖:ℂ)
    have hn : (‖z‖:ℂ)≠0 := by exact_mod_cast norm_ne_zero_iff.mpr hz
    have hc : ‖c‖=1 := by
      rw [show c=z/(‖z‖:ℂ) from rfl,norm_div,Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg (norm_nonneg z)]
      exact div_self (norm_ne_zero_iff.mpr hz)
    refine ⟨c*x,c*y,by rw [norm_mul,hc,hx,one_mul],by rw [norm_mul,hc,hy,one_mul],?_⟩
    rw [← mul_add,hxy]
    exact div_mul_cancel₀ z hn

def maxLen (L : ℕ→ℝ) : ℕ→ℝ
  | 0 => 0
  | n+1 => max (maxLen L n) (L n)
def sumLen (L : ℕ→ℝ) (n : ℕ) : ℝ := ∑ k ∈ Finset.range n,L k

theorem maxLen_nonneg (L : ℕ→ℝ) (n : ℕ) (hL : ∀ k,0≤L k) : 0≤maxLen L n := by
  induction n with
  | zero => simp [maxLen]
  | succ n ih => exact le_trans ih (le_max_left _ _)

theorem maxLen_le_sum (L : ℕ→ℝ) (n : ℕ) (hL : ∀ k,0≤L k) : maxLen L n≤sumLen L n := by
  induction n with
  | zero => simp [maxLen,sumLen]
  | succ n ih =>
    simp only [maxLen,sumLen,Finset.sum_range_succ,max_le_iff]
    have hsum : 0≤∑ k ∈ Finset.range n,L k := Finset.sum_nonneg (fun k _ => hL k)
    exact ⟨by unfold sumLen at ih; linarith [hL n],by linarith⟩

theorem polygon_resultant (L : ℕ→ℝ) (n : ℕ) (hL : ∀ k,0≤L k) (z : ℂ)
    (hl : 2*maxLen L n-sumLen L n≤‖z‖) (hu : ‖z‖≤sumLen L n) :
    ∃ q : ℕ→ℂ, (∀ k<n,‖q k‖=L k) ∧ ∑ k ∈ Finset.range n,q k=z := by
  induction n generalizing z with
  | zero =>
    have hz : z=0 := norm_eq_zero.mp (le_antisymm (by simpa [sumLen] using hu) (norm_nonneg _))
    exact ⟨fun _ => 0,by omega,by simp [hz]⟩
  | succ n ih =>
    let l := max 0 (2*maxLen L n-sumLen L n)
    let u := sumLen L n
    let b := L n
    let r := ‖z‖
    let t := max l |r-b|
    have hnn : 0≤u := Finset.sum_nonneg (fun k _ => hL k)
    have hmax := maxLen_le_sum L n hL
    have hbu : 0≤b := hL n
    have hr : 0≤r := norm_nonneg _
    have hlu : l≤u := by dsimp [l,u]; rw [max_le_iff]; exact ⟨hnn,by linarith⟩
    have hll : l≤r+b := by
      dsimp [l,r,b]
      rw [max_le_iff]
      constructor
      · positivity
      · have hle := le_max_left (maxLen L n) (L n)
        simp [maxLen,sumLen,Finset.sum_range_succ] at hl
        unfold sumLen at hmax
        dsimp [sumLen] 
        linarith
    have hbr : b-r≤u := by
      have hle := le_max_right (maxLen L n) (L n)
      simp [maxLen,sumLen,Finset.sum_range_succ] at hl
      dsimp [b,r,u,sumLen]
      linarith
    have hrb : r-b≤u := by
      simp [sumLen,Finset.sum_range_succ] at hu
      dsimp [r,b,u,sumLen]
      linarith
    have htu : t≤u := max_le hlu (abs_le.mpr ⟨by linarith,hrb⟩)
    have htr : t≤r+b := max_le hll (abs_le.mpr ⟨by linarith,by linarith⟩)
    have ht0 : 0≤t := le_trans (le_max_left _ _) (le_max_left _ _)
    have htlo : |r-b|≤t := le_max_right _ _
    have ht2 : b≤r+t := by have hh := neg_le_abs (r-b); linarith
    have ht3 : r≤t+b := by have hh := le_abs_self (r-b); linarith
    obtain ⟨x,y,hx,hy,hxy⟩ := two_vectors z t b ht0 hbu htr ht2 ht3
    have hlt : 2*maxLen L n-sumLen L n≤t := le_trans (le_max_right _ _) (le_max_left _ _)
    obtain ⟨q,hq,hs⟩ := ih x (by rw [hx]; exact hlt) (by rw [hx]; exact htu)
    let q' : ℕ→ℂ := fun k => if k=n then y else q k
    refine ⟨q',?_,?_⟩
    · intro k hk
      by_cases he : k=n
      · subst k; simp [q',hy,b]
      · simp [q',he,hq k (by omega)]
    · rw [Finset.sum_range_succ]
      have hh : ∑ k ∈ Finset.range n,q' k=∑ k ∈ Finset.range n,q k := by
        apply Finset.sum_congr rfl
        intro k hk
        simp [q',Nat.ne_of_lt (Finset.mem_range.mp hk)]
      rw [hh,hs]
      simpa [q'] using hxy

def central (h : ℕ) : ℝ := Nat.choose (2*h) h
def coeff (h : ℕ) : ℝ := central h/(2^(2*h):ℝ)
def lengths (h w : ℕ) : ℝ := Nat.choose (2*h) w

theorem lengths_nonneg (h w : ℕ) : 0≤lengths h w := by unfold lengths; positivity
theorem central_pos (h : ℕ) : 0<central h := by
  unfold central
  exact_mod_cast Nat.choose_pos (by omega : h≤2*h)

theorem length_sum (h : ℕ) :
    2*sumLen (lengths h) h+central h=(2^(2*h):ℝ) := by
  have hs := Nat.sum_range_choose (2*h)
  rw [show 2*h+1=h+1+h by omega,Finset.sum_range_add,Finset.sum_range_succ] at hs
  have he : (∑ k ∈ Finset.range h,Nat.choose (2*h) (h+1+k)) =
      ∑ k ∈ Finset.range h,Nat.choose (2*h) k := by
    rw [← Finset.sum_range_reflect (fun k => Nat.choose (2*h) k) h]
    apply Finset.sum_congr rfl
    intro k hk
    have hkn := Finset.mem_range.mp hk
    have heq : 2*h-(h+1+k)=h-1-k := by omega
    rw [← heq,Nat.choose_symm (by omega)]
  rw [he] at hs
  have hh : (((∑ k ∈ Finset.range h,Nat.choose (2*h) k)+Nat.choose (2*h) h+
      ∑ k ∈ Finset.range h,Nat.choose (2*h) k:ℕ):ℝ) = (2^(2*h):ℝ) := by exact_mod_cast hs
  push_cast at hh
  unfold sumLen lengths central
  linarith

theorem choose_inc_to_half (h k : ℕ) (hk : k<h) :
    (Nat.choose (2*h) k:ℝ)≤Nat.choose (2*h) (k+1) := by
  have hh := Nat.choose_succ_right_eq (2*h) k
  have hc : (Nat.choose (2*h) (k+1):ℝ)*((k+1:ℕ):ℝ) =
      (Nat.choose (2*h) k:ℝ)*((2*h-k:ℕ):ℝ) := by exact_mod_cast hh
  rw [Nat.cast_sub (by omega : k≤2*h)] at hc
  push_cast at hc
  have hle : (k:ℝ)+1≤2*h-k := by
    have hnat : k+1+k≤2*h := by omega
    have hreal : ((k+1+k:ℕ):ℝ)≤((2*h:ℕ):ℝ) := by exact_mod_cast hnat
    push_cast at hreal
    linarith
  have hp : (0:ℝ)<k+1 := by positivity
  apply (mul_le_mul_iff_left₀ hp).mp
  calc
    _ ≤ (Nat.choose (2*h) k:ℝ)*(2*h-k) := mul_le_mul_of_nonneg_left hle (by positivity)
    _ = _ := hc.symm

theorem choose_precentral_bound (h k : ℕ) (hk : k<h) :
    lengths h k≤lengths h (h-1) := by
  have haux : ∀ j, j≤h-1 → k≤j → lengths h k≤lengths h j := by
    intro j
    induction j with
    | zero =>
      intro hj hkj
      have he : k=0 := by omega
      rw [he]
    | succ j ih =>
      intro hj hkj
      by_cases he : k=j+1
      · simp [he]
      · exact le_trans (ih (by omega) (by omega)) (choose_inc_to_half h j (by omega))
  exact haux _ (by omega) (by omega)

theorem maxLen_le_precentral (h : ℕ) (hh : 1≤h) :
    maxLen (lengths h) h≤lengths h (h-1) := by
  have haux : ∀ k, k≤h→maxLen (lengths h) k≤lengths h (h-1) := by
    intro k
    induction k with
    | zero => intro hk; exact lengths_nonneg _ _
    | succ k ih =>
      intro hk
      exact max_le (ih (by omega)) (choose_precentral_bound h k (by omega))
  exact haux _ (by omega)

theorem precentral_ratio (h : ℕ) (hh : 1≤h) :
    lengths h (h-1)=central h*(h:ℝ)/(h+1) := by
  have ht := Nat.choose_succ_right_eq (2*h) (h-1)
  rw [show h-1+1=h by omega,show 2*h-(h-1)=h+1 by omega] at ht
  have hc : (Nat.choose (2*h) h:ℝ)*(h:ℝ) = (Nat.choose (2*h) (h-1):ℝ)*((h+1:ℕ):ℝ) := by exact_mod_cast ht
  unfold central lengths
  rw [eq_div_iff (by positivity)]
  push_cast at hc
  exact hc.symm

theorem central_recurrence (h : ℕ) :
    central (h+1)*((h:ℝ)+1)=2*(2*h+1)*central h := by
  have hs : Nat.choose (2*h+1) (h+1)=Nat.choose (2*h+1) h := Nat.choose_symm_half h
  have hp := Nat.choose_succ_succ (2*h+1) h
  change Nat.choose (2*h+1+1) (h+1)=Nat.choose (2*h+1) h+Nat.choose (2*h+1) (h+1) at hp
  rw [show 2*h+1+1=2*(h+1) by omega,hs] at hp
  have hk := Nat.choose_mul_succ_eq (2*h) h
  rw [show 2*h+1-h=h+1 by omega] at hk
  have hk' : (Nat.choose (2*h) h:ℝ)*((2*h+1:ℕ):ℝ) =
      (Nat.choose (2*h+1) h:ℝ)*((h+1:ℕ):ℝ) := by exact_mod_cast hk
  unfold central
  rw [hp]
  push_cast at hk' ⊢
  nlinarith

theorem coeff_nonneg (h : ℕ) : 0≤coeff h := by unfold coeff central; positivity

theorem coeff_decrease (h : ℕ) : coeff (h+1)≤coeff h := by
  have hr := central_recurrence h
  have hpos := central_pos h
  unfold coeff
  rw [show 2*(h+1)=2*h+2 by omega,pow_add]
  norm_num
  apply (div_le_div_iff₀ (by positivity) (by positivity)).mpr
  have he : central (h+1)≤4*central h := by
    apply (mul_le_mul_iff_left₀ (by positivity : (0:ℝ)<(h:ℝ)+1)).mp
    rw [central_recurrence]
    nlinarith
  calc
    _ ≤ (4*central h)*(2:ℝ)^(2*h) := mul_le_mul_of_nonneg_right he (by positivity)
    _ = _ := by ring

theorem coeff_antitone (a b : ℕ) (hab : a≤b) : coeff b≤coeff a := by
  induction b with
  | zero =>
    have h : a=0 := by omega
    rw [h]
  | succ b ih =>
    by_cases h : a=b+1
    · simp [h]
    · exact le_trans (coeff_decrease b) (ih (by omega))

theorem coeff_2 : coeff 2=3/8 := by norm_num [coeff,central,Nat.choose]
theorem coeff_3 : coeff 3=5/16 := by norm_num [coeff,central,Nat.choose]
theorem coeff_4 : coeff 4=35/128 := by norm_num [coeff,central,Nat.choose]

theorem polygon_coeff_upper (h : ℕ) (hh : 2≤h) :
    Real.sqrt 2*coeff h≤1-coeff h := by
  have hc := coeff_antitone 2 h hh
  rw [coeff_2] at hc
  have hs : (Real.sqrt 2)^2=2 := Real.sq_sqrt (by norm_num)
  have hp := Real.sqrt_nonneg 2
  have hbound : Real.sqrt 2≤5/3 := by nlinarith
  nlinarith [mul_le_mul_of_nonneg_left hc (Real.sqrt_nonneg 2)]

theorem polygon_coeff_lower (h : ℕ) (hh : 2≤h) :
    coeff h*(1+4*(h:ℝ)/(h+1)-Real.sqrt 2)≤1 := by
  have hs : (Real.sqrt 2)^2=2 := Real.sq_sqrt (by norm_num)
  have hp := Real.sqrt_nonneg 2
  have hmin : 1≤Real.sqrt 2 := by nlinarith
  by_cases h2 : h=2
  · subst h
    rw [coeff_2]
    norm_num
    linarith
  · by_cases h3 : h=3
    · subst h
      rw [coeff_3]
      norm_num
      linarith
    · have hc := coeff_antitone 4 h (by omega)
      rw [coeff_4] at hc
      have hfrac : (h:ℝ)/(h+1)≤1 := (div_le_iff₀ (by positivity)).mpr (by linarith)
      have hfrac2 : 4*(h:ℝ)/(h+1)≤4 := by rw [mul_div_assoc]; linarith
      have hcoef := coeff_nonneg h
      have hmax : 47/35≤Real.sqrt 2 := by nlinarith
      have hpos : 0≤5-Real.sqrt 2 := by nlinarith
      calc
        _ ≤ coeff h*(5-Real.sqrt 2) := mul_le_mul_of_nonneg_left (by linarith) hcoef
        _ ≤ (35/128)*(5-Real.sqrt 2) := mul_le_mul_of_nonneg_right hc hpos
        _ ≤ 1 := by linarith

open EJMFinite EJMPhysical EJMRadius

theorem target_norm (h : ℕ) :
    ‖((central h/2:ℝ):ℂ)*(1+Complex.I)‖=Real.sqrt 2*central h/2 := by
  have hnorm : ‖(1+Complex.I:ℂ)‖=Real.sqrt 2 := by
    apply norm_of_sq _ _ (Real.sqrt_nonneg 2)
    norm_num [Real.sq_sqrt (by norm_num : (0:ℝ)≤2)]
  rw [norm_mul,hnorm,Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg (by have := central_pos h; positivity)]
  ring

theorem target_polygon (h : ℕ) (hh : 2≤h) :
    ∃ q : ℕ→ℂ, (∀ k<h,‖q k‖=lengths h k) ∧
      ∑ k ∈ Finset.range h,q k=((central h/2:ℝ):ℂ)*(1+Complex.I) := by
  have hu := polygon_coeff_upper h hh
  have hl := polygon_coeff_lower h hh
  have hs := length_sum h
  let M : ℝ := 2^(2*h)
  have hM : 0<M := by dsimp [M]; positivity
  have hu' : Real.sqrt 2*central h≤M-central h := by
    unfold coeff at hu
    change Real.sqrt 2*(central h/M)≤1-central h/M at hu
    have hm := mul_le_mul_of_nonneg_right hu hM.le
    field_simp at hm
    nlinarith
  have hl' : central h*(1+4*(h:ℝ)/(h+1)-Real.sqrt 2)≤M := by
    unfold coeff at hl
    change central h/M*(1+4*(h:ℝ)/(h+1)-Real.sqrt 2)≤1 at hl
    rw [div_mul_eq_mul_div] at hl
    simpa using (div_le_iff₀ hM).mp hl
  apply polygon_resultant (lengths h) h (lengths_nonneg h)
  · rw [target_norm]
    have hmax := maxLen_le_precentral h (by omega)
    rw [precentral_ratio h (by omega)] at hmax
    dsimp [M] at hl'
    have he : central h*(1+4*(h:ℝ)/(h+1)-Real.sqrt 2) =
       central h+4*(central h*(h:ℝ)/(h+1))-Real.sqrt 2*central h := by ring
    rw [he] at hl'
    linarith
  · rw [target_norm]
    dsimp [M] at hu'
    linarith

def increments (h : ℕ) (q : ℕ→ℂ) : ℕ→ℂ :=
  fun k => if k<h then q k/(lengths h k:ℂ) else 1

theorem increments_unit (h : ℕ) (q : ℕ→ℂ) (hq : ∀ k<h,‖q k‖=lengths h k) :
    unitPhases (increments h q) := by
  intro k
  have hnorm : ‖increments h q k‖=1 := by
    unfold increments
    by_cases hk : k<h
    · rw [if_pos hk,norm_div,hq k hk,Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg (lengths_nonneg h k)]
      exact div_self (by unfold lengths; exact_mod_cast (Nat.choose_pos (by omega : k≤2*h)).ne')
    · simp [hk]
  rw [mul_comm,Complex.mul_conj,Complex.normSq_eq_norm_sq,hnorm]
  norm_num

def phaseSeq (d : ℕ→ℂ) (k : ℕ) : ℂ := ∏ i ∈ Finset.range k,d i

theorem phaseSeq_unit (d : ℕ→ℂ) (hd : unitPhases d) :
    unitPhases (phaseSeq d) := by
  intro k
  induction k with
  | zero => simp [phaseSeq]
  | succ k ih =>
    unfold phaseSeq
    rw [Finset.prod_range_succ,map_mul]
    have he := hd k
    change (starRingEnd ℂ) (∏ i ∈ Finset.range k,d i)*(∏ i ∈ Finset.range k,d i)=1 at ih
    calc
      _ = ((starRingEnd ℂ) (∏ i ∈ Finset.range k,d i)*(∏ i ∈ Finset.range k,d i))*
        ((starRingEnd ℂ) (d k)*d k) := by ring
      _ = _ := by rw [ih,he,one_mul]

theorem phaseSeq_increment (d : ℕ→ℂ) (hd : unitPhases d) (k : ℕ) :
    (starRingEnd ℂ) (phaseSeq d k)*phaseSeq d (k+1)=d k := by
  have hh := phaseSeq_unit d hd k
  change (starRingEnd ℂ) (∏ i ∈ Finset.range k,d i)*(∏ i ∈ Finset.range (k+1),d i)=_
  rw [Finset.prod_range_succ,← mul_assoc]
  exact congrArg (·*d k) hh |>.trans (one_mul _)

theorem odd_attainment_complex (h : ℕ) (hh : 2≤h) :
    ∃ f : Amp (2*h+1), Flat f ∧
      ∀ j : Fin (2*h+1),
      (inner (U (by omega) f) (physical j Axis.Z (U (by omega) f))).re=coeff h ∧
      inner (U (by omega) f) (physical j Axis.X (U (by omega) f))+
        Complex.I*inner (U (by omega) f) (physical j Axis.Y (U (by omega) f))=
        (coeff h:ℂ)*(1+Complex.I) := by
  obtain ⟨q,hq,hs⟩ := target_polygon h hh
  let d := increments h q
  have hd : unitPhases d := increments_unit h q hq
  let u := phaseSeq d
  have hu : unitPhases u := phaseSeq_unit d hd
  obtain ⟨f,hf,he⟩ := majority_in_ansatz h (by omega) u hu
  refine ⟨f,hf,?_⟩
  intro j
  rw [he]
  refine ⟨Z_majority_exact h u hu j,?_⟩
  rw [majority_XY_exact]
  have ht : (∑ w ∈ Finset.range h,(Nat.choose (2*h) w:ℂ)*(starRingEnd ℂ) (u w)*u (w+1)) =
      ∑ w ∈ Finset.range h,q w := by
    apply Finset.sum_congr rfl
    intro w hw
    rw [mul_assoc,phaseSeq_increment d hd w]
    have hk := Finset.mem_range.mp hw
    have hn : (lengths h w:ℂ)≠0 := by
      apply Complex.ofReal_ne_zero.mpr
      unfold lengths
      exact_mod_cast (Nat.choose_pos (by omega : w≤2*h)).ne'
    change (Nat.choose (2*h) w:ℂ)*d w=q w
    simp only [d,increments,if_pos hk]
    have hcast : (Nat.choose (2*h) w:ℂ)=(lengths h w:ℂ) := by unfold lengths; push_cast; rfl
    rw [hcast]
    field_simp
  rw [ht,hs]
  unfold coeff
  push_cast
  rw [pow_succ]
  ring

theorem X_mean_real {n : ℕ} (f : Amp n) (j : Fin n) :
    (inner f (physical j Axis.X f)).im=0 := by
  let a := unit j
  let g : Q n → ℂ := fun z => (starRingEnd ℂ) (f z)*f (z+a)
  have hshift : ∀ z,g (z+a)=(starRingEnd ℂ) (g z) := by
    intro z
    dsimp [g]
    rw [add_assoc,cube_add_self,add_zero,map_mul,Complex.conj_conj]
    ring
  have hh := shift_conj_sum_real a g hshift
  change ((∑ z,g z)/(Fintype.card (Q n):ℂ)).im=0
  rw [show (Fintype.card (Q n):ℂ)=((Fintype.card (Q n):ℝ):ℂ) by norm_cast,Complex.div_ofReal_im,hh,zero_div]

theorem Y_mean_real {n : ℕ} (f : Amp n) (j : Fin n) :
    (inner f (physical j Axis.Y f)).im=0 := by
  let a := unit j
  let g : Q n → ℂ := fun z => (starRingEnd ℂ) (f z)*(Complex.I*((char a (z+a):ℂ)*f (z+a)))
  have hshift : ∀ z,g (z+a)=(starRingEnd ℂ) (g z) := by
    intro z
    have he : z+a+a=z := by rw [add_assoc,cube_add_self,add_zero]
    have hc : char a (z+a)= -char a z := by rw [char_add]; simp [a,char_self_unit]
    dsimp [g]
    rw [he,hc,map_mul,map_mul,map_mul,Complex.conj_conj,Complex.conj_I,map_intCast,Int.cast_neg]
    ring
  have hh := shift_conj_sum_real a g hshift
  change ((∑ z,g z)/(Fintype.card (Q n):ℂ)).im=0
  rw [show (Fintype.card (Q n):ℂ)=((Fintype.card (Q n):ℝ):ℂ) by norm_cast,Complex.div_ofReal_im,hh,zero_div]

/-- Full odd sharp attainment in the original source's arbitrary flat
    physical CNOT/H ansatz. All three local Pauli means equal the central
    binomial coefficient, simultaneously at every qubit. -/
theorem odd_sharp_attainment (h : ℕ) (hh : 2≤h) :
    ∃ f : Amp (2*h+1), Flat f ∧ ∀ j : Fin (2*h+1), ∀ axis : Axis,
      (inner (U (by omega) f) (physical j axis (U (by omega) f))).re=coeff h := by
  obtain ⟨f,hf,ha⟩ := odd_attainment_complex h hh
  refine ⟨f,hf,?_⟩
  intro j axis
  obtain ⟨hz,hxy⟩ := ha j
  have hx0 := X_mean_real (U (by omega : 2≤2*h+1) f) j
  have hy0 := Y_mean_real (U (by omega : 2≤2*h+1) f) j
  have hx := congrArg Complex.re hxy
  have hy := congrArg Complex.im hxy
  simp only [Complex.add_re,Complex.mul_re,Complex.I_re,Complex.I_im,zero_mul,one_mul,zero_sub,
    Complex.ofReal_re,Complex.ofReal_im,Complex.one_re,Complex.one_im,add_zero,zero_add,sub_zero,mul_one] at hx
  simp only [Complex.add_im,Complex.mul_im,Complex.I_re,Complex.I_im,zero_mul,one_mul,zero_add,
    Complex.ofReal_re,Complex.ofReal_im,Complex.one_re,Complex.one_im,add_zero,mul_one] at hy
  rw [hy0,neg_zero,add_zero] at hx
  rw [hx0,zero_add] at hy
  cases axis
  · exact hx
  · exact hz
  · exact hy

theorem odd_sharp_optimum (h : ℕ) (hh : 2≤h) :
    (∃ f : Amp (2*h+1), Flat f ∧ ∀ j : Fin (2*h+1), ∀ axis : Axis,
      (inner (U (by omega) f) (physical j axis (U (by omega) f))).re=coeff h) ∧
    (∀ (f : Amp (2*h+1)) (a : ℝ), Flat f →
      (∀ j : Fin (2*h+1), ∀ axis : Axis,
        |(inner (U (by omega) f) (physical j axis (U (by omega) f))).re|=a) → a≤coeff h) := by
  refine ⟨odd_sharp_attainment h hh,?_⟩
  intro f a hf ha
  exact sharp_odd_upper h hh f hf a (fun j => ha j Axis.Z)

end
end EJMPolygon

#print axioms EJMPolygon.norm_of_sq
#print axioms EJMPolygon.two_vectors_real
#print axioms EJMPolygon.two_vectors
#print axioms EJMPolygon.maxLen_nonneg
#print axioms EJMPolygon.maxLen_le_sum
#print axioms EJMPolygon.polygon_resultant
#print axioms EJMPolygon.lengths_nonneg
#print axioms EJMPolygon.central_pos
#print axioms EJMPolygon.length_sum
#print axioms EJMPolygon.choose_inc_to_half
#print axioms EJMPolygon.choose_precentral_bound
#print axioms EJMPolygon.maxLen_le_precentral
#print axioms EJMPolygon.precentral_ratio
#print axioms EJMPolygon.central_recurrence
#print axioms EJMPolygon.coeff_nonneg
#print axioms EJMPolygon.coeff_decrease
#print axioms EJMPolygon.coeff_antitone
#print axioms EJMPolygon.coeff_2
#print axioms EJMPolygon.coeff_3
#print axioms EJMPolygon.coeff_4
#print axioms EJMPolygon.polygon_coeff_upper
#print axioms EJMPolygon.polygon_coeff_lower
#print axioms EJMPolygon.target_norm
#print axioms EJMPolygon.target_polygon
#print axioms EJMPolygon.increments_unit
#print axioms EJMPolygon.phaseSeq_unit
#print axioms EJMPolygon.phaseSeq_increment
#print axioms EJMPolygon.odd_attainment_complex
#print axioms EJMPolygon.X_mean_real
#print axioms EJMPolygon.Y_mean_real
#print axioms EJMPolygon.odd_sharp_attainment
#print axioms EJMPolygon.odd_sharp_optimum
