import EJMContinuousPolygon
import Mathlib.Tactic.FunProp
open scoped BigOperators
namespace EJMContinuousOdd
open EJMFinite EJMPhysical EJMRadius EJMPolygon EJMContinuousPolygon
noncomputable section
set_option maxHeartbeats 2000000
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false

def alt (h w : ℕ) : ℂ := (-1:ℂ)^(h-w)
def oddState (h : ℕ) (t : ℝ) (u : ℕ→ℂ) : Amp (2*h+1) := fun z =>
  if weight z≤h then ((Real.sqrt (1+t):ℝ):ℂ)*u (weight z)
  else Complex.I*alt h (2*h+1-weight z)*((Real.sqrt (1-t):ℝ):ℂ)*u (2*h+1-weight z)

theorem alt_conj (h w : ℕ) : (starRingEnd ℂ) (alt h w)=alt h w := by simp [alt]
theorem alt_sq (h w : ℕ) : alt h w*alt h w=1 := by
  unfold alt
  rw [← mul_pow]
  simp
theorem alt_next (h w : ℕ) (hw : w<h) : alt h w= -alt h (w+1) := by
  unfold alt
  rw [show h-w=h-(w+1)+1 by omega,pow_succ,mul_neg_one]
theorem alt_center (h : ℕ) : alt h h=1 := by simp [alt]

theorem oddState_mass (h : ℕ) (t : ℝ) (ht0 : 0≤t) (ht1 : t≤1)
    (u : ℕ→ℂ) (hu : unitPhases u) (z : Q (2*h+1)) :
    mass (oddState h t u) z = if weight z≤h then 1+t else 1-t := by
  have hsplus : (((Real.sqrt (1+t):ℝ):ℂ))^2=1+(t:ℂ) := by norm_cast; exact Real.sq_sqrt (by linarith)
  have hsminus : (((Real.sqrt (1-t):ℝ):ℂ))^2=1-(t:ℂ) := by norm_cast; exact Real.sq_sqrt (by linarith)
  unfold mass oddState
  by_cases hz : weight z≤h
  · rw [if_pos hz,if_pos hz,map_mul,Complex.conj_ofReal]
    calc
      _ = ((((Real.sqrt (1+t):ℝ):ℂ))^2*((starRingEnd ℂ) (u (weight z))*u (weight z))).re := by congr 1; ring
      _ = _ := by rw [hsplus,hu,mul_one]; simp
  · rw [if_neg hz,if_neg hz]
    simp only [map_mul,Complex.conj_I,alt_conj,Complex.conj_ofReal]
    calc
      _ = ((-Complex.I*Complex.I)*(alt h (2*h+1-weight z)*alt h (2*h+1-weight z))*
        (((Real.sqrt (1-t):ℝ):ℂ))^2*((starRingEnd ℂ) (u (2*h+1-weight z))*u (2*h+1-weight z))).re := by congr 1; ring
      _ = _ := by rw [neg_mul,Complex.I_mul_I,neg_neg,alt_sq,hsminus,hu,one_mul,mul_one]; simp

theorem oddState_pair (h : ℕ) (t : ℝ) (ht0 : 0≤t) (ht1 : t≤1)
    (u : ℕ→ℂ) (hu : unitPhases u) : PairCondition (oddState h t u) := by
  intro z
  have hw := weight_complement z
  have hp : 2*h+1-weight (z+allOnes (2*h+1))=weight z := by omega
  by_cases hz : weight z≤h
  · have hc : ¬weight (z+allOnes (2*h+1))≤h := by omega
    constructor
    · rw [oddState_mass h t ht0 ht1 u hu,oddState_mass h t ht0 ht1 u hu,if_pos hz,if_neg hc]
      ring
    · simp only [oddState,hz,if_pos,hc,if_neg,if_false,hp,map_mul,Complex.conj_ofReal]
      have he : (((Real.sqrt (1+t):ℝ):ℂ)*(starRingEnd ℂ) (u (weight z))*
        (Complex.I*alt h (weight z)*((Real.sqrt (1-t):ℝ):ℂ)*u (weight z))) =
        Complex.I*alt h (weight z)*((Real.sqrt (1+t):ℝ):ℂ)*((Real.sqrt (1-t):ℝ):ℂ) := by
        calc
          _ = (Complex.I*alt h (weight z)*((Real.sqrt (1+t):ℝ):ℂ)*((Real.sqrt (1-t):ℝ):ℂ))*
            ((starRingEnd ℂ) (u (weight z))*u (weight z)) := by ring
          _ = _ := by rw [hu,mul_one]
      rw [he]
      have ha : ∀ w, (alt h w).im=0 := fun w => Complex.conj_eq_iff_im.mp (alt_conj h w)
      simp [Complex.mul_re,Complex.mul_im,ha]
  · have hc : weight (z+allOnes (2*h+1))≤h := by omega
    have hp' : 2*h+1-weight z=weight (z+allOnes (2*h+1)) := by omega
    constructor
    · rw [oddState_mass h t ht0 ht1 u hu,oddState_mass h t ht0 ht1 u hu,if_neg hz,if_pos hc]
      ring
    · simp only [oddState,hz,if_neg,if_false,hc,if_pos,hp',map_mul,Complex.conj_ofReal,Complex.conj_I,alt_conj]
      have he : (-Complex.I*alt h (weight (z+allOnes (2*h+1)))*((Real.sqrt (1-t):ℝ):ℂ)*
        (starRingEnd ℂ) (u (weight (z+allOnes (2*h+1))))*
        (((Real.sqrt (1+t):ℝ):ℂ)*u (weight (z+allOnes (2*h+1))))) =
        -Complex.I*alt h (weight (z+allOnes (2*h+1)))*((Real.sqrt (1-t):ℝ):ℂ)*((Real.sqrt (1+t):ℝ):ℂ) := by
        calc
          _ = (-Complex.I*alt h (weight (z+allOnes (2*h+1)))*((Real.sqrt (1-t):ℝ):ℂ)*((Real.sqrt (1+t):ℝ):ℂ))*
            ((starRingEnd ℂ) (u (weight (z+allOnes (2*h+1))))*u (weight (z+allOnes (2*h+1)))) := by ring
          _ = _ := by rw [hu,mul_one]
      rw [he]
      have ha : ∀ w, (alt h w).im=0 := fun w => Complex.conj_eq_iff_im.mp (alt_conj h w)
      simp [Complex.mul_re,Complex.mul_im,ha]

theorem oddState_Z (h : ℕ) (t : ℝ) (ht0 : 0≤t) (ht1 : t≤1)
    (u : ℕ→ℂ) (hu : unitPhases u) (j : Fin (2*h+1)) :
    (inner (oddState h t u) (Z (unit j) (oddState h t u))).re=t*coeff h := by
  have he : ∀ z : Q (2*h+1), mass (oddState h t u) z=t*mass (majorityState h u) z+(1-t) := by
    intro z
    rw [oddState_mass h t ht0 ht1 u hu,majority_mass h u hu]
    split <;> ring
  rw [Z_mean]
  simp_rw [he,mul_add]
  rw [Finset.sum_add_distrib]
  have hzero : ∑ z : Q (2*h+1),(char (unit j) z:ℝ)*(1-t)=0 := by
    rw [← Finset.sum_mul]
    have hh := char_sum_of_ne_zero (unit j) (unit_nonzero j)
    have hh' : ∑ z : Q (2*h+1),(char (unit j) z:ℝ)=0 := by exact_mod_cast hh
    rw [hh',zero_mul]
  rw [hzero,add_zero]
  have hh : ∑ z : Q (2*h+1),(char (unit j) z:ℝ)*(t*mass (majorityState h u) z) =
      t*(∑ z : Q (2*h+1),(char (unit j) z:ℝ)*mass (majorityState h u) z) := by
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro z hz
    ring
  rw [hh,mul_div_assoc,← Z_mean,Z_majority_exact h u hu]
  rfl

theorem continuous_oddState {α : Type*} [TopologicalSpace α] (h : ℕ) (t : α→ℝ)
    (u : ℕ→α→ℂ) (ht : Continuous t) (hu : ∀ k,Continuous (u k)) (z : Q (2*h+1)) :
    Continuous (fun a => oddState h (t a) (fun k => u k a) z) := by
  unfold oddState
  split
  · exact (Complex.continuous_ofReal.comp (continuous_const.add ht).sqrt).mul (hu _)
  · exact (continuous_const.mul (Complex.continuous_ofReal.comp (continuous_const.sub ht).sqrt)).mul (hu _)

def flipEdge {n : ℕ} (j : Fin n) (z : Q n) : Q n := z+unit j+allOnes n
theorem flipEdge_self {n : ℕ} (j : Fin n) (z : Q n) : flipEdge j (flipEdge j z)=z := by
  unfold flipEdge
  have he : z+unit j+allOnes n+unit j+allOnes n=z+(unit j+unit j)+(allOnes n+allOnes n) := by abel
  rw [he,cube_add_self,cube_add_self,add_zero,add_zero]
theorem flipEdge_bit {n : ℕ} (j : Fin n) (z : Q n) : flipEdge j z j=z j := by
  simp [flipEdge,unit_self,allOnes,add_assoc,f2_add_self]
theorem flipEdge_weight (h : ℕ) (j : Fin (2*h+1)) (z : Q (2*h+1)) (hz : z j=0) :
    weight (flipEdge j z)=2*h-weight z := by
  have hh := weight_complement (z+unit j)
  rw [weight_flip_other z j hz] at hh
  unfold flipEdge
  omega

def oddEdge (h : ℕ) (t : ℝ) (u : ℕ→ℂ) (j : Fin (2*h+1)) (z : Q (2*h+1)) : ℂ :=
  (starRingEnd ℂ) (oddState h t u z)*oddState h t u (z+unit j)

theorem edge_pair_low (h : ℕ) (t : ℝ) (ht0 : 0≤t) (ht1 : t≤1)
    (u : ℕ→ℂ) (j : Fin (2*h+1)) (z : Q (2*h+1)) (hz : z j=0) (hw : weight z<h) :
    oddEdge h t u j z+oddEdge h t u j (flipEdge j z)=
      ((1+t:ℝ):ℂ)*(starRingEnd ℂ) (u (weight z))*u (weight z+1)-
        ((1-t:ℝ):ℂ)*(starRingEnd ℂ) (u (weight z+1))*u (weight z) := by
  have h1 : weight z≤h := by omega
  have h2 : weight (z+unit j)≤h := by rw [weight_flip_other z j hz]; omega
  have h3 : ¬weight (flipEdge j z)≤h := by rw [flipEdge_weight h j z hz]; omega
  have h4 : ¬weight (flipEdge j z+unit j)≤h := by rw [weight_flip_other _ _ (by rw [flipEdge_bit,hz]),flipEdge_weight h j z hz]; omega
  have he3 : 2*h+1-weight (flipEdge j z)=weight z+1 := by rw [flipEdge_weight h j z hz]; omega
  have he4 : 2*h+1-weight (flipEdge j z+unit j)=weight z := by rw [weight_flip_other _ _ (by rw [flipEdge_bit,hz]),flipEdge_weight h j z hz]; omega
  have hsplus : (((Real.sqrt (1+t):ℝ):ℂ))^2=1+(t:ℂ) := by norm_cast; exact Real.sq_sqrt (by linarith)
  have hsminus : (((Real.sqrt (1-t):ℝ):ℂ))^2=1-(t:ℂ) := by norm_cast; exact Real.sq_sqrt (by linarith)
  unfold oddEdge oddState
  simp only [h1,h2,h3,h4,if_pos,if_neg,if_false,he3,he4,weight_flip_other z j hz,show weight z+1≤h by omega,map_mul,Complex.conj_ofReal,
    Complex.conj_I,alt_conj]
  have halt : alt h (weight z+1)*alt h (weight z)=-1 := by
    rw [alt_next h (weight z) hw, mul_neg,alt_sq]
  calc
    _ = (((Real.sqrt (1+t):ℝ):ℂ))^2*(starRingEnd ℂ) (u (weight z))*u (weight z+1)+
      (-Complex.I*Complex.I)*(alt h (weight z+1)*alt h (weight z))*
        (((Real.sqrt (1-t):ℝ):ℂ))^2*(starRingEnd ℂ) (u (weight z+1))*u (weight z) := by ring
    _ = _ := by rw [hsplus,hsminus,neg_mul,Complex.I_mul_I,neg_neg,one_mul,halt,neg_one_mul]; push_cast; ring

theorem edge_center (h : ℕ) (t : ℝ) (ht0 : 0≤t) (ht1 : t≤1)
    (u : ℕ→ℂ) (hu : unitPhases u) (j : Fin (2*h+1)) (z : Q (2*h+1)) (hz : z j=0) (hw : weight z=h) :
    oddEdge h t u j z=Complex.I*((Real.sqrt (1-t^2):ℝ):ℂ) := by
  have he : weight (z+unit j)=h+1 := by rw [weight_flip_other z j hz,hw]
  have hhigh : ¬weight (z+unit j)≤h := by omega
  have hcalc : 2*h+1-weight (z+unit j)=h := by omega
  have hs : Real.sqrt (1+t)*Real.sqrt (1-t)=Real.sqrt (1-t^2) := by
    rw [← Real.sqrt_mul (by linarith : 0≤1+t)]
    congr 1
    ring
  unfold oddEdge oddState
  simp only [hw,le_refl,if_pos,hhigh,if_neg,if_false,hcalc,map_mul,Complex.conj_ofReal,alt_center, mul_one]
  calc
    _ = Complex.I*(((Real.sqrt (1+t):ℝ):ℂ)*((Real.sqrt (1-t):ℝ):ℂ))*
      ((starRingEnd ℂ) (u h)*u h) := by ring
    _ = _ := by rw [hu,mul_one,← Complex.ofReal_mul,hs]

theorem upper_edge_reindex (h : ℕ) (j : Fin (2*h+1)) (F : Q (2*h+1)→ℂ) :
    ∑ z ∈ Finset.univ.filter (fun z : Q (2*h+1) => z j=0 ∧ h<weight z),F z =
      ∑ z ∈ Finset.univ.filter (fun z : Q (2*h+1) => z j=0 ∧ weight z<h),F (flipEdge j z) := by
  apply Finset.sum_bij' (fun z _ => flipEdge j z) (fun z _ => flipEdge j z)
  · intro z hz
    have hh := (Finset.mem_filter.mp hz).2
    have hwbound : weight z≤2*h := by
      have hcard := Finset.card_le_univ (ones (z+unit j))
      rw [← weight_card,weight_flip_other z j hh.1,Fintype.card_fin] at hcard
      omega
    simp [flipEdge_bit,hh.1,flipEdge_weight h j z hh.1]
    omega
  · intro z hz
    have hh := (Finset.mem_filter.mp hz).2
    simp [flipEdge_bit,hh.1,flipEdge_weight h j z hh.1]
    omega
  · intro z hz
    exact flipEdge_self j z
  · intro z hz
    exact flipEdge_self j z
  · intro z hz
    rw [flipEdge_self]

theorem oddState_XY (h : ℕ) (t : ℝ) (ht0 : 0≤t) (ht1 : t≤1)
    (u : ℕ→ℂ) (hu : unitPhases u) (j : Fin (2*h+1)) :
    inner (oddState h t u) (physical j Axis.X (oddState h t u))+
      Complex.I*inner (oddState h t u) (physical j Axis.Y (oddState h t u)) =
    (2*(∑ w ∈ Finset.range h,(Nat.choose (2*h) w:ℂ)*
      (((1+t:ℝ):ℂ)*(starRingEnd ℂ) (u w)*u (w+1)-((1-t:ℝ):ℂ)*(starRingEnd ℂ) (u (w+1))*u w))+
      2*(Nat.choose (2*h) h:ℂ)*Complex.I*((Real.sqrt (1-t^2):ℝ):ℂ))/(2^(2*h+1):ℂ) := by
  rw [XY_sum,card_cube]
  push_cast
  congr 1
  simp_rw [show ∀ z : Q (2*h+1),2*(starRingEnd ℂ) (oddState h t u z)*oddState h t u (z+unit j)=
      2*oddEdge h t u j z by intro z; unfold oddEdge; ring]
  rw [← Finset.sum_filter,← Finset.mul_sum]
  let S : Finset (Q (2*h+1)) := Finset.univ.filter (fun z => z j=0)
  let F := oddEdge h t u j
  have hsum : (∑ z ∈ S,F z)=
      (∑ z ∈ S.filter (fun z => weight z<h),F z)+
      (∑ z ∈ S.filter (fun z => h<weight z),F z)+
      ∑ z ∈ S.filter (fun z => weight z=h),F z := by
    rw [← Finset.sum_filter_add_sum_filter_not S (fun z => weight z<h) F]
    have he : (∑ z ∈ S.filter (fun z => ¬weight z<h),F z)=
      (∑ z ∈ S.filter (fun z => h<weight z),F z)+
      ∑ z ∈ S.filter (fun z => weight z=h),F z := by
      rw [← Finset.sum_filter_add_sum_filter_not (S.filter (fun z => ¬weight z<h)) (fun z => h<weight z) F]
      simp only [Finset.filter_filter]
      have h1 : (fun z : Q (2*h+1) => z j=0 ∧ ¬weight z<h ∧ h<weight z) =
          fun z => z j=0 ∧ h<weight z := by
        funext z; apply propext
        constructor
        · rintro ⟨hz,_,hh⟩; exact ⟨hz,hh⟩
        · rintro ⟨hz,hh⟩; exact ⟨hz,by omega,hh⟩
      have h2 : (fun z : Q (2*h+1) => z j=0 ∧ ¬weight z<h ∧ ¬h<weight z) =
          fun z => z j=0 ∧ weight z=h := by
        funext z; apply propext
        constructor
        · rintro ⟨hz,h1,h2⟩; exact ⟨hz,by omega⟩
        · rintro ⟨hz,hh⟩; exact ⟨hz,by omega,by omega⟩
      simp only [S,Finset.filter_filter,h1,h2]
    rw [he]
    ring
  change 2*(∑ z ∈ S,F z)=_
  rw [hsum]
  have hh : (∑ z ∈ S.filter (fun z => h<weight z),F z)=
      ∑ z ∈ S.filter (fun z => weight z<h),F (flipEdge j z) := by
    simpa [S,Finset.filter_filter] using upper_edge_reindex h j F
  rw [hh,← Finset.sum_add_distrib]
  have hlow : (∑ z ∈ S.filter (fun z => weight z<h), (F z+F (flipEdge j z))) =
      ∑ w ∈ Finset.range h,(Nat.choose (2*h) w:ℂ)*
      (((1+t:ℝ):ℂ)*(starRingEnd ℂ) (u w)*u (w+1)-((1-t:ℝ):ℂ)*(starRingEnd ℂ) (u (w+1))*u w) := by
    let A : ℕ→ℂ := fun w => ((1+t:ℝ):ℂ)*(starRingEnd ℂ) (u w)*u (w+1)-((1-t:ℝ):ℂ)*(starRingEnd ℂ) (u (w+1))*u w
    have he : (∑ z ∈ S.filter (fun z => weight z<h), (F z+F (flipEdge j z))) =
        ∑ z ∈ S.filter (fun z => weight z<h),A (weight z) := by
      apply Finset.sum_congr rfl
      intro z hz
      have hp := Finset.mem_filter.mp hz
      have h0 := (Finset.mem_filter.mp hp.1).2
      exact edge_pair_low h t ht0 ht1 u j z h0 hp.2
    rw [he]
    have hf := Finset.sum_fiberwise_eq_sum_filter S (Finset.range h) weight (fun z => A (weight z))
    simp only [Finset.mem_range] at hf
    rw [← hf]
    apply Finset.sum_congr rfl
    intro w hw
    have hp : (∑ z ∈ S.filter (fun z => weight z=w),A (weight z)) =
        ∑ z ∈ S.filter (fun z => weight z=w),A w := by
      apply Finset.sum_congr rfl
      intro z hz
      rw [(Finset.mem_filter.mp hz).2]
    rw [hp,Finset.sum_const,nsmul_eq_mul]
    simp only [S,Finset.filter_filter,card_zero_weight,show 2*h+1-1=2*h by omega]
    rfl
  have hcenter : (∑ z ∈ S.filter (fun z => weight z=h),F z) =
      (Nat.choose (2*h) h:ℂ)*Complex.I*((Real.sqrt (1-t^2):ℝ):ℂ) := by
    have hp : (∑ z ∈ S.filter (fun z => weight z=h),F z) =
        ∑ z ∈ S.filter (fun z => weight z=h),Complex.I*((Real.sqrt (1-t^2):ℝ):ℂ) := by
      apply Finset.sum_congr rfl
      intro z hz
      have hh := Finset.mem_filter.mp hz
      have h0 := (Finset.mem_filter.mp hh.1).2
      exact edge_center h t ht0 ht1 u hu j z h0 hh.2
    rw [hp,Finset.sum_const,nsmul_eq_mul]
    simp only [S,Finset.filter_filter,card_zero_weight,show 2*h+1-1=2*h by omega]
    ring
  rw [hlow,hcenter,mul_add]
  push_cast
  simp only [mul_assoc]

def Param := Set.Icc (0:ℝ) 1
def par (a : Param) : ℝ := a.val
def pathTarget (h : ℕ) (a : Param) : ℂ :=
  ((central h/2:ℝ):ℂ)*(1+Complex.I*((par a-Real.sqrt (1-(par a)^2):ℝ):ℂ))

theorem coeff_h_ratio (h : ℕ) (hh : 2≤h) :
    4*coeff h*(h:ℝ)/(h+1)≤1 := by
  by_cases h2 : h=2
  · subst h; rw [coeff_2]; norm_num
  · by_cases h3 : h=3
    · subst h; rw [coeff_3]; norm_num
    · by_cases h4 : h=4
      · subst h; rw [coeff_4]; norm_num
      · have hc := coeff_antitone 5 h (by omega)
        have h5 : coeff 5=63/256 := by norm_num [coeff,central,Nat.choose]
        rw [h5] at hc
        have hp : 0<(h:ℝ)+1 := by positivity
        apply (div_le_iff₀ hp).mpr
        have hh : 4*coeff h≤1 := by linarith
        nlinarith [mul_le_mul_of_nonneg_right hh (by positivity : (0:ℝ)≤h)]

theorem pathTarget_norm_bounds (h : ℕ) (a : Param) :
    central h/2≤‖pathTarget h a‖ ∧ ‖pathTarget h a‖≤Real.sqrt 2*central h/2 := by
  have ha0 : 0≤par a := a.property.1
  have ha1 : par a≤1 := a.property.2
  have hh : 0≤1-(par a)^2 := by nlinarith
  have hs : (Real.sqrt (1-(par a)^2))^2=1-(par a)^2 := Real.sq_sqrt hh
  have hs0 := Real.sqrt_nonneg (1-(par a)^2)
  have hs1 : Real.sqrt (1-(par a)^2)≤1 := by nlinarith
  have hb : |par a-Real.sqrt (1-(par a)^2)|≤1 := abs_le.mpr ⟨by linarith,by linarith⟩
  have hb2 : (par a-Real.sqrt (1-(par a)^2))^2≤1 := by nlinarith [sq_abs (par a-Real.sqrt (1-(par a)^2)),abs_nonneg (par a-Real.sqrt (1-(par a)^2))]
  have he : ‖(1+Complex.I*(((par a-Real.sqrt (1-(par a)^2)):ℝ):ℂ))‖ =
      Real.sqrt (1+(par a-Real.sqrt (1-(par a)^2))^2) := by
    rw [Complex.norm_def,Complex.normSq_apply]
    congr 1
    simp [Complex.mul_re,Complex.mul_im]
    ring
  have hc := central_pos h
  unfold pathTarget
  rw [norm_mul,Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg (by positivity),he]
  have hlow : 1≤Real.sqrt (1+(par a-Real.sqrt (1-(par a)^2))^2) := by
    have h : Real.sqrt 1≤Real.sqrt (1+(par a-Real.sqrt (1-(par a)^2))^2) := Real.sqrt_le_sqrt (by nlinarith)
    simpa using h
  have hhigh : Real.sqrt (1+(par a-Real.sqrt (1-(par a)^2))^2)≤Real.sqrt 2 := Real.sqrt_le_sqrt (by linarith)
  exact ⟨by nlinarith,by nlinarith⟩

theorem continuous_pathTarget (h : ℕ) : Continuous (pathTarget h) := by
  have ht : Continuous par := continuous_subtype_val
  have hs : Continuous (fun a : Param => Real.sqrt (1-(par a)^2)) := (continuous_const.sub (ht.pow 2)).sqrt
  unfold pathTarget
  exact continuous_const.mul (continuous_const.add (continuous_const.mul (Complex.continuous_ofReal.comp (ht.sub hs))))

theorem pathTarget_polygon_bounds (h : ℕ) (hh : 2≤h) (a : Param) :
    2*maxLen (lengths h) h-sumLen (lengths h) h≤‖pathTarget h a‖ ∧
      ‖pathTarget h a‖≤sumLen (lengths h) h := by
  have hn := pathTarget_norm_bounds h a
  have hmax := maxLen_le_precentral h (by omega)
  rw [precentral_ratio h (by omega)] at hmax
  have hsum := length_sum h
  have hc := coeff_h_ratio h hh
  have hu := polygon_coeff_upper h hh
  let M : ℝ := 2^(2*h)
  have hM : 0<M := by dsimp [M]; positivity
  unfold coeff at hc hu
  change 4*(central h/M)*(h:ℝ)/(h+1)≤1 at hc
  have hc' : 4*central h*(h:ℝ)/(h+1)≤M := by
    have hp : 0<(h:ℝ)+1 := by positivity
    apply (div_le_iff₀ hp).mpr
    have ht := (div_le_iff₀ hp).mp hc
    have ht' := mul_le_mul_of_nonneg_right ht hM.le
    field_simp at ht'
    nlinarith
  have hu' : Real.sqrt 2*central h≤M-central h := by
    change Real.sqrt 2*(central h/M)≤1-central h/M at hu
    have ht := mul_le_mul_of_nonneg_right hu hM.le
    field_simp at ht
    linarith
  dsimp [M] at hc' hu'
  have hratio : 4*(central h*(h:ℝ)/(h+1))≤2^(2*h) := by
    convert hc' using 1; ring
  constructor
  · linarith [hn.1,hsum]
  · linarith [hn.2,hsum,hu']

theorem continuous_Udag {α : Type*} [TopologicalSpace α] {n : ℕ} (hn : 2≤n)
    (f : α→Amp n) (hf : ∀ z,Continuous (fun a => f a z)) (z : Q n) :
    Continuous (fun a => Udag hn (f a) z) := by
  unfold Udag H X Z Sdag
  exact continuous_const.mul ((hf _).add (continuous_const.mul (hf _)))

theorem maxLen_congr (L M : ℕ→ℝ) (n : ℕ) (h : ∀ k<n,L k=M k) :
    maxLen L n=maxLen M n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [maxLen,ih (fun k hk => h k (by omega)),h n (by omega)]

theorem continuous_phase_path (h : ℕ) (hh : 2≤h) :
    ∃ u : ℕ→Param→ℂ, (∀ k,Continuous (u k)) ∧
      (∀ a, unitPhases (fun k => u k a)) ∧
      ∀ a, ∑ w ∈ Finset.range h,(Nat.choose (2*h) w:ℂ)*(starRingEnd ℂ) (u w a)*u (w+1) a=pathTarget h a := by
  let L : ℕ→ℝ := fun k => if k<h then lengths h k else 1
  have hL : ∀ k,0<L k := by
    intro k
    unfold L
    by_cases hk : k<h
    · rw [if_pos hk]
      unfold lengths
      exact_mod_cast Nat.choose_pos (by omega : k≤2*h)
    · simp [hk]
  have hmax : maxLen L h=maxLen (lengths h) h := maxLen_congr _ _ _ (by intro k hk; simp [L,hk])
  have hsum : sumLen L h=sumLen (lengths h) h := by
    unfold sumLen
    apply Finset.sum_congr rfl
    intro k hk
    simp [L,Finset.mem_range.mp hk]
  have hnz : ∀ a,pathTarget h a≠0 := by
    intro a he
    have hn := (pathTarget_norm_bounds h a).1
    rw [he,norm_zero] at hn
    linarith [central_pos h]
  have hb := pathTarget_polygon_bounds h hh
  obtain ⟨q,hqc,hqn,hqs⟩ := continuous_polygon L h (by omega) hL (pathTarget h)
    (continuous_pathTarget h) hnz (fun a => by rw [hmax,hsum]; exact (hb a).1)
    (fun a => by rw [hsum]; exact (hb a).2)
  let d : ℕ→Param→ℂ := fun k a => increments h (fun i => q i a) k
  have hdu : ∀ a,unitPhases (fun k => d k a) := by
    intro a
    exact increments_unit h (fun i => q i a) (fun k hk => by simpa [L,hk] using hqn k hk a)
  have hdc : ∀ k,Continuous (d k) := by
    intro k
    unfold d increments
    by_cases hk : k<h
    · simp only [hk,if_pos]
      exact (hqc k).div_const _
    · simp only [hk,if_false]
      exact continuous_const
  let u : ℕ→Param→ℂ := fun k a => phaseSeq (fun i => d i a) k
  refine ⟨u,?_,fun a => phaseSeq_unit _ (hdu a),?_⟩
  · intro k
    unfold u phaseSeq
    exact continuous_finset_prod _ (fun i _ => hdc i)
  · intro a
    rw [← hqs a]
    apply Finset.sum_congr rfl
    intro w hw
    change (Nat.choose (2*h) w:ℂ)*(starRingEnd ℂ) (phaseSeq (fun i => d i a) w)*phaseSeq (fun i => d i a) (w+1)=_
    rw [mul_assoc,phaseSeq_increment _ (hdu a)]
    have hk := Finset.mem_range.mp hw
    have hn : (lengths h w:ℂ)≠0 := by
      unfold lengths
      exact_mod_cast (Nat.choose_pos (by omega : w≤2*h)).ne'
    change (Nat.choose (2*h) w:ℂ)*increments h (fun i => q i a) w=q w a
    simp only [increments,if_pos hk]
    have he : (Nat.choose (2*h) w:ℂ)=(lengths h w:ℂ) := by unfold lengths; push_cast; rfl
    rw [he]
    field_simp

theorem XY_path_target (h : ℕ) (a : Param) (u : ℕ→ℂ) (hu : unitPhases u)
    (hs : ∑ w ∈ Finset.range h,(Nat.choose (2*h) w:ℂ)*(starRingEnd ℂ) (u w)*u (w+1)=pathTarget h a)
    (j : Fin (2*h+1)) :
    inner (oddState h (par a) u) (physical j Axis.X (oddState h (par a) u))+
      Complex.I*inner (oddState h (par a) u) (physical j Axis.Y (oddState h (par a) u)) =
      ((par a*coeff h:ℝ):ℂ)*(1+Complex.I) := by
  rw [oddState_XY h (par a) a.property.1 a.property.2 u hu]
  have hc : ∑ w ∈ Finset.range h,(Nat.choose (2*h) w:ℂ)*(starRingEnd ℂ) (u (w+1))*u w =
      (starRingEnd ℂ) (pathTarget h a) := by
    rw [← hs,map_sum]
    apply Finset.sum_congr rfl
    intro w hw
    rw [map_mul,map_mul,map_natCast,Complex.conj_conj]
    ring
  have hp : (∑ w ∈ Finset.range h,(Nat.choose (2*h) w:ℂ)*
      (((1+par a:ℝ):ℂ)*(starRingEnd ℂ) (u w)*u (w+1)-((1-par a:ℝ):ℂ)*(starRingEnd ℂ) (u (w+1))*u w)) =
      ((1+par a:ℝ):ℂ)*(pathTarget h a)-((1-par a:ℝ):ℂ)*(starRingEnd ℂ) (pathTarget h a) := by
    rw [← hc,← hs,Finset.mul_sum,Finset.mul_sum,← Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro w hw
    ring
  rw [hp]
  unfold pathTarget coeff central
  simp only [map_mul,map_add,map_one,Complex.conj_I,Complex.conj_ofReal]
  push_cast
  rw [pow_succ]
  ring

/-- Continuous flat-input path in the exact phase circuit, sweeping the
whole common-component interval [0,choose(2h,h)/4^h]. -/
theorem odd_continuous_radius (h : ℕ) (hh : 2≤h) :
    ∃ f : Param→Amp (2*h+1), (∀ z,Continuous (fun a => f a z)) ∧
      ∀ a, Flat (f a) ∧ ∀ j : Fin (2*h+1), ∀ axis : Axis,
        (inner (U (by omega) (f a)) (physical j axis (U (by omega) (f a)))).re=par a*coeff h := by
  obtain ⟨u,huc,hu,hp⟩ := continuous_phase_path h hh
  let g : Param→Amp (2*h+1) := fun a => oddState h (par a) (fun k => u k a)
  let f : Param→Amp (2*h+1) := fun a => Udag (by omega) (g a)
  refine ⟨f,?_,?_⟩
  · intro z
    apply continuous_Udag (by omega) g
    intro y
    exact continuous_oddState h par u continuous_subtype_val huc y
  · intro a
    have h0 : 0≤par a := a.property.1
    have h1 : par a≤1 := a.property.2
    refine ⟨pair_flat_inverse (by omega) _ (oddState_pair h (par a) h0 h1 _ (hu a)),?_⟩
    intro j axis
    have he : U (by omega : 2≤2*h+1) (f a)=g a := U_Udag _ _
    rw [he]
    have hz : (inner (g a) (physical j Axis.Z (g a))).re=par a*coeff h :=
      oddState_Z h (par a) h0 h1 _ (hu a) j
    have hxy := XY_path_target h a (fun k => u k a) (hu a) (hp a) j
    have hx0 := X_mean_real (g a) j
    have hy0 := Y_mean_real (g a) j
    have hx := congrArg Complex.re hxy
    have hy := congrArg Complex.im hxy
    change _ = _ at hx hy
    simp only [Complex.add_re,Complex.mul_re,Complex.I_re,Complex.I_im,zero_mul,one_mul,zero_sub,
      Complex.ofReal_re,Complex.ofReal_im,Complex.one_re,Complex.one_im,add_zero,zero_add,sub_zero,mul_one] at hx
    simp only [Complex.add_im,Complex.mul_im,Complex.I_re,Complex.I_im,zero_mul,one_mul,zero_add,
      Complex.ofReal_re,Complex.ofReal_im,Complex.one_re,Complex.one_im,add_zero,mul_one] at hy
    change (inner (g a) (physical j Axis.X (g a))).re+(-(inner (g a) (physical j Axis.Y (g a))).im)=_ at hx
    change (inner (g a) (physical j Axis.X (g a))).im+(inner (g a) (physical j Axis.Y (g a))).re=_ at hy
    rw [hy0,neg_zero,add_zero] at hx
    rw [hx0,zero_add] at hy
    cases axis
    · exact hx
    · exact hz
    · exact hy

end
end EJMContinuousOdd

#print axioms EJMContinuousOdd.alt_conj
#print axioms EJMContinuousOdd.alt_sq
#print axioms EJMContinuousOdd.alt_next
#print axioms EJMContinuousOdd.alt_center
#print axioms EJMContinuousOdd.oddState_mass
#print axioms EJMContinuousOdd.oddState_pair
#print axioms EJMContinuousOdd.oddState_Z
#print axioms EJMContinuousOdd.continuous_oddState
#print axioms EJMContinuousOdd.flipEdge_self
#print axioms EJMContinuousOdd.flipEdge_bit
#print axioms EJMContinuousOdd.flipEdge_weight
#print axioms EJMContinuousOdd.edge_pair_low
#print axioms EJMContinuousOdd.edge_center
#print axioms EJMContinuousOdd.upper_edge_reindex
#print axioms EJMContinuousOdd.oddState_XY
#print axioms EJMContinuousOdd.coeff_h_ratio
#print axioms EJMContinuousOdd.pathTarget_norm_bounds
#print axioms EJMContinuousOdd.continuous_pathTarget
#print axioms EJMContinuousOdd.pathTarget_polygon_bounds
#print axioms EJMContinuousOdd.continuous_Udag
#print axioms EJMContinuousOdd.maxLen_congr
#print axioms EJMContinuousOdd.continuous_phase_path
#print axioms EJMContinuousOdd.XY_path_target
#print axioms EJMContinuousOdd.odd_continuous_radius
