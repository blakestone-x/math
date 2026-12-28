import Mathlib.Probability.Martingale.OptionalStopping
import Mathlib.Probability.CondVar
import Mathlib.MeasureTheory.Function.ConditionalExpectation.CondJensen
import Mathlib.Analysis.Convex.Mul
import Mathlib.Tactic

open MeasureTheory ProbabilityTheory Filter Finset
open scoped MeasureTheory ProbabilityTheory ENNReal NNReal BigOperators
namespace PersistenceWindow
set_option linter.unusedSectionVars false

variable {Ω : Type*} [m : MeasurableSpace Ω] {μ : Measure Ω} [IsProbabilityMeasure μ]

def shiftFiltration (F : Filtration ℕ m) (a : ℕ) : Filtration ℕ m :=
  ⟨fun k => F (a+k),fun _ _ h => F.mono (Nat.add_le_add_left h a),fun k => F.le (a+k)⟩

def shifted (M : ℕ→Ω→ℝ) (a : ℕ) : ℕ→Ω→ℝ :=
  fun k => M (a+k)-M a

theorem shifted_martingale {M : ℕ→Ω→ℝ} {F : Filtration ℕ m}
    (hM : Martingale M F μ) (a : ℕ) :
    Martingale (shifted M a) (shiftFiltration F a) μ := by
  constructor
  · intro k
    exact (hM.stronglyMeasurable (a+k)).sub ((hM.stronglyMeasurable a).mono (F.mono (by omega)))
  · intro i j hij
    change μ[M (a+j)-M a | F (a+i)] =ᵐ[μ] M (a+i)-M a
    have h₁ := condExp_sub (m:=F (a+i)) (hM.integrable (a+j)) (hM.integrable a)
    have h₂ := hM.condExp_ae_eq (Nat.add_le_add_left hij a)
    have h₃ : μ[M a | F (a+i)] = M a :=
      condExp_of_stronglyMeasurable (F.le _) ((hM.stronglyMeasurable a).mono (F.mono (by omega))) (hM.integrable a)
    rw [h₃] at h₁
    exact h₁.trans (h₂.sub (EventuallyEq.refl _ _))

theorem shifted_memLp {M : ℕ→Ω→ℝ} (h : ∀ k,MemLp (M k) 2 μ) (a k : ℕ) :
    MemLp (shifted M a k) 2 μ := (h (a+k)).sub (h a)

theorem square_submartingale {M : ℕ→Ω→ℝ} {F : Filtration ℕ m}
    (hM : Martingale M F μ) (h₂ : ∀ k,MemLp (M k) 2 μ) :
    Submartingale (fun k ω => M k ω ^ 2) F μ := by
  refine ⟨?_,?_,fun k => (h₂ k).integrable_sq⟩
  · intro k
    exact (hM.stronglyMeasurable k).pow 2
  · intro i j hij
    have hev : Even (2:ℕ) := by decide
    have hcvx : ConvexOn ℝ Set.univ (fun x : ℝ => x^2) := hev.convexOn_pow
    have hj := hcvx.map_condExp_le_univ (F.le i)
      (continuous_pow 2).lowerSemicontinuous (hM.integrable j) (h₂ j).integrable_sq
    filter_upwards [hj,hM.condExp_ae_eq hij] with ω hhh he
    simpa [Function.comp_apply,he] using hhh

theorem second_moment_increment {M : ℕ→Ω→ℝ} {F : Filtration ℕ m}
    (hM : Martingale M F μ) (h₂ : ∀ k,MemLp (M k) 2 μ) (i j : ℕ) (hij : i≤j) :
    (∫ ω, M j ω^2 ∂μ) =
      (∫ ω, M i ω^2 ∂μ) + ∫ ω,(M j ω-M i ω)^2 ∂μ := by
  have hc := hM.condExp_ae_eq hij
  have hvar := condVar_ae_eq_condExp_sq_sub_sq_condExp (F.le i) (h₂ j)
  have hvar' : Var[M j; μ | F i] =ᵐ[μ] μ[(M j-M i)^2 | F i] := by
    apply condExp_congr_ae
    filter_upwards [hc] with ω he
    simp [Pi.sub_apply,Pi.pow_apply,he]
  have hR : (μ[(M j)^2 | F i] - μ[(M j) | F i]^2 : Ω→ℝ) =ᵐ[μ]
      μ[(M j)^2 | F i] - (M i)^2 := by
    filter_upwards [hc] with ω he
    simp [Pi.sub_apply,Pi.pow_apply,he]
  have hm := integral_congr_ae (hvar'.symm.trans (hvar.trans hR))
  rw [integral_condExp (F.le i)] at hm
  have hint : Integrable ((M i)^2) μ := (h₂ i).integrable_sq
  rw [integral_sub' integrable_condExp hint,integral_condExp (F.le i)] at hm
  change (∫ x,(M j x-M i x)^2 ∂μ) =
    (∫ x,M j x^2 ∂μ) - ∫ x,M i x^2 ∂μ at hm
  linarith

theorem shifted_second_moment {M : ℕ→Ω→ℝ} {F : Filtration ℕ m}
    (hM : Martingale M F μ) (h₂ : ∀ k,MemLp (M k) 2 μ) {C : ℝ}
    (hC : ∀ k, (∫ ω,(M (k+1) ω-M k ω)^2 ∂μ) ≤ C)
    (a L : ℕ) :
    (∫ ω,(shifted M a L ω)^2 ∂μ) ≤ C*L := by
  induction L with
  | zero => simp [shifted]
  | succ L ih =>
    have h := second_moment_increment (shifted_martingale hM a) (shifted_memLp h₂ a)
      L (L+1) (by omega)
    rw [h]
    have he : (fun ω => (shifted M a (L+1) ω-shifted M a L ω)^2) =
      fun ω => (M (a+L+1) ω-M (a+L) ω)^2 := by
      funext ω
      simp only [shifted,Pi.sub_apply]
      rw [Nat.add_assoc]
      ring
    rw [he]
    have hh := hC (a+L)
    push_cast
    linarith

end PersistenceWindow

namespace PersistenceWindow
variable {Ω : Type*} [m : MeasurableSpace Ω] {μ : Measure Ω} [IsProbabilityMeasure μ]
set_option linter.unusedSectionVars false

def windowEvent (M : ℕ→Ω→ℝ) (a L : ℕ) (r : ℝ) : Set Ω :=
  {ω | ∃ k≤L,r≤|shifted M a k ω|}

theorem martingale_window_bound {M : ℕ→Ω→ℝ} {F : Filtration ℕ m}
    (hM : Martingale M F μ) (h₂ : ∀ k,MemLp (M k) 2 μ) {C : ℝ}
    (hC : ∀ k, (∫ ω,(M (k+1) ω-M k ω)^2 ∂μ) ≤ C)
    (a L : ℕ) {r : ℝ} (hr : 0<r) :
    μ (windowEvent M a L r) ≤ ENNReal.ofReal (C*L/r^2) := by
  let ε : ℝ≥0 := ⟨r^2,sq_nonneg _⟩
  let S : Set Ω := {ω | (ε:ℝ)≤(Finset.range (L+1)).sup' Finset.nonempty_range_add_one
    (fun k => shifted M a k ω^2)}
  have hsub := square_submartingale (shifted_martingale hM a) (shifted_memLp h₂ a)
  have hDoob := maximal_ineq hsub (fun n ω => sq_nonneg _) (ε:=ε) L
  change (ε:ℝ≥0∞)*μ S≤ENNReal.ofReal (∫ ω in S,shifted M a L ω^2 ∂μ) at hDoob
  have hsubS : windowEvent M a L r ⊆ S := by
    rintro ω ⟨k,hk,hrk⟩
    have hsq : r^2≤shifted M a k ω^2 := by
      rw [←sq_abs (shifted M a k ω)]
      exact pow_le_pow_left₀ hr.le hrk 2
    exact hsq.trans (Finset.le_sup' (fun k => shifted M a k ω^2) (Finset.mem_range.mpr (by omega : k<L+1)))
  have he : (ε:ℝ≥0∞)=ENNReal.ofReal (r^2) := by
    exact ENNReal.coe_nnreal_eq ε
  have hε : (ε:ℝ≥0∞)≠0 := by
    rw [he]
    exact ENNReal.ofReal_ne_zero_iff.mpr (sq_pos_of_pos hr)
  rw [ENNReal.ofReal_div_of_pos (sq_pos_of_pos hr),←he]
  apply (ENNReal.le_div_iff_mul_le (Or.inl hε) (Or.inl ENNReal.coe_ne_top)).2
  calc
    _ ≤ μ S * (ε:ℝ≥0∞) := mul_le_mul_left (measure_mono hsubS) _
    _ = _ := mul_comm _ _
    _ ≤ ENNReal.ofReal (∫ ω in S,shifted M a L ω^2 ∂μ) := hDoob
    _ ≤ ENNReal.ofReal (∫ ω,shifted M a L ω^2 ∂μ) :=
      ENNReal.ofReal_le_ofReal (setIntegral_le_integral ((shifted_memLp h₂ a L).integrable_sq)
        (Eventually.of_forall (fun _ => sq_nonneg _)))
    _ ≤ ENNReal.ofReal (C*L) :=
      ENNReal.ofReal_le_ofReal (shifted_second_moment hM h₂ hC a L)

end PersistenceWindow

namespace PersistenceWindow
set_option linter.unusedSectionVars false

/-- Predictable-drift path decomposition; no last visit is treated as a stopping time. -/
def DriftPath (V drift M : ℕ→ℝ) (J B δ : ℝ) : Prop :=
  (∀ t, 0≤V t) ∧ (∀ t,V (t+1)=V t+drift t+M (t+1)-M t) ∧
    (∀ t,drift t≤B) ∧ (∀ t,J<V t→drift t≤-δ)

theorem last_low_telescope {V d M : ℕ→ℝ} {J B δ : ℝ} (h : DriftPath V d M J B δ)
    (a L : ℕ) (hL : 1≤L) (ha : V a≤J)
    (hHigh : ∀ k,0<k → k<L → J<V (a+k)) :
    V (a+L) ≤ J+B-δ*(L-1:ℕ)+M (a+L)-M a := by
  obtain ⟨_,hr,hB,hδ⟩ := h
  induction L with
  | zero => omega
  | succ l ih =>
    by_cases hl : l=0
    · subst l
      simp at *
      rw [hr]
      linarith [hB a]
    · have hprev : V (a+l)≤J+B-δ*(l-1:ℕ)+M (a+l)-M a :=
        ih (by omega) (fun k hk hkl => hHigh k hk (by omega))
      have hh := hδ (a+l) (hHigh l (by omega) (by omega))
      rw [show a+(l+1)=a+l+1 by omega,hr]
      have he : (l-1:ℕ)+1=l := by omega
      have he' : ((l-1:ℕ):ℝ)+1=l := by exact_mod_cast he
      simp only [Nat.succ_sub_one]
      linarith [show (δ:ℝ)*((l-1:ℕ):ℝ)+δ=δ*l from by calc
        _ = δ * (((l-1:ℕ):ℝ)+1) := by ring
        _ = δ*l := by rw [he']]

theorem no_low_telescope {V d M : ℕ→ℝ} {J B δ : ℝ} (h : DriftPath V d M J B δ)
    (n : ℕ) (hHigh : ∀ k,k<n → J<V k) :
    V n≤V 0-δ*n+M n-M 0 := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hp := ih (fun k hk => hHigh k (by omega))
    have hd := h.2.2.2 n (hHigh n (by omega))
    rw [h.2.1]
    push_cast
    linarith

theorem exists_last_low {V : ℕ→ℝ} {J : ℝ} {n : ℕ}
    (h : ∃ k≤n,V k≤J) (hn : J<V n) :
    ∃ a<n,V a≤J ∧ ∀ k,a<k → k≤n → J<V k := by
  classical
  let S : Finset ℕ := (Finset.range (n+1)).filter (fun k => V k≤J)
  obtain ⟨i,hi,hi'⟩ := h
  have hS : S.Nonempty := ⟨i,Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega),hi'⟩⟩
  let a := S.max' hS
  have ha := Finset.max'_mem S hS
  have ha' := (Finset.mem_filter.mp ha).2
  have han := Finset.mem_range.mp (Finset.mem_filter.mp ha).1
  refine ⟨a,?_ ,ha',?_⟩
  · by_contra hn'
    have : a=n := by omega
    exact (not_le_of_gt hn) (this ▸ ha')
  · intro k hak hkn
    by_contra! hlow
    have hk : k∈S := Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega),hlow⟩
    exact (not_le_of_gt hak) (Finset.le_max' S k hk)

theorem exists_dyadic_window (R k : ℕ) (hR : 0<R) :
    ∃ j : ℕ,k≤R*2^j ∧ (j=0 ∨ R*2^(j-1)<k) := by
  have hex : ∃ j : ℕ,k≤R*2^j := ⟨k,(Nat.le_of_lt ((Nat.lt_two_pow_self : k<2^k))).trans
    (by simpa using Nat.mul_le_mul_right (2^k) (show 1≤R by omega))⟩
  let j := Nat.find hex
  refine ⟨j,Nat.find_spec hex,?_⟩
  by_cases h0 : j=0
  · exact Or.inl h0
  · exact Or.inr (lt_of_not_ge (Nat.find_min hex (show j-1<Nat.find hex from by omega)))

end PersistenceWindow

namespace PersistenceWindow
variable {Ω : Type*} [m : MeasurableSpace Ω] {μ : Measure Ω} [IsProbabilityMeasure μ]
set_option linter.unusedSectionVars false

def dyadicWindow (M : ℕ→Ω→ℝ) (n R : ℕ) (c : ℝ) (j : ℕ) : Set Ω :=
  windowEvent M (n-R*2^j) (min n (R*2^j)) (c*(R*2^j:ℕ)/4)

def lastEvent (V : ℕ→Ω→ℝ) (n R : ℕ) (J : ℝ) : Set Ω :=
  {ω | (R:ℝ)<V n ω ∧ ∃a≤n,V a ω≤J}

theorem lastEvent_subset {V d M : ℕ→Ω→ℝ} {J B δ : ℝ}
    (h : ∀ω, DriftPath (fun t=>V t ω) (fun t=>d t ω) (fun t=>M t ω) J B δ)
    (n R : ℕ) (hR : 0<R) (hRJ : J≤(R:ℝ)) (hRB : J+B+δ≤(R:ℝ)/2)
    (hδ : 0<δ) :
    lastEvent V n R J ⊆ ⋃ j,dyadicWindow M n R (min 1 δ) j := by
  intro ω hω
  obtain ⟨hV,hex⟩ := hω
  obtain ⟨a,han,ha,haH⟩ := exists_last_low hex (lt_of_le_of_lt hRJ hV)
  let k := n-a
  have hk : 0<k := by dsimp [k]; omega
  have hak : a+k=n := by dsimp [k]; omega
  have htel := last_low_telescope (h ω) a k (by omega)
    ha (fun l hl hlk => haH (a+l) (by omega) (by omega))
  rw [hak] at htel
  have hc : ((k-1:ℕ):ℝ)+1=k := by exact_mod_cast (show k-1+1=k by omega)
  have hdis : (R:ℝ)/2+δ*k<M n ω-M a ω := by
    have hh : δ*((k-1:ℕ):ℝ)+δ=δ*k := by
      calc
        _ = δ*(((k-1:ℕ):ℝ)+1) := by ring
        _ = _ := by rw [hc]
    linarith
  obtain ⟨j,hj,hj'⟩ := exists_dyadic_window R k hR
  let W := R*2^j
  let t := n-W
  let L := min n W
  let r := min 1 δ*(W:ℝ)/4
  have htr : 2*r≤(R:ℝ)/2+δ*k := by
    rcases hj' with e|e
    · subst j
      have hw : W=R := by simp [W]
      have hm : min 1 δ≤1 := min_le_left _ _
      have hx := mul_le_mul_of_nonneg_right hm (show (0:ℝ)≤R by positivity)
      have hy : 0≤δ*(k:ℝ) := by positivity
      simp only [r,hw]
      linarith
    · have jpos : 0<j := by
        by_contra! hh
        have : j=0 := by omega
        subst j
        simp at e hj
        omega
      have hw : W=2*(R*2^(j-1)) := by
        dsimp [W]
        have he : j=j-1+1 := by omega
        conv_lhs => rw [he,pow_succ]
        ring
      have he : ((R*2^(j-1):ℕ):ℝ)<k := by exact_mod_cast e
      have hm : min 1 δ≤δ := min_le_right _ _
      have hx := mul_le_mul_of_nonneg_right hm (show (0:ℝ)≤W by positivity)
      have hy := mul_le_mul_of_nonneg_left he.le hδ.le
      have hw' : (W:ℝ)=2*((R*2^(j-1):ℕ):ℝ) := by exact_mod_cast hw
      have hr0 : (0:ℝ)≤R := by positivity
      dsimp [r]
      nlinarith
  have htL : t+L=n := by dsimp [t,L]; omega
  have hta : t≤a := by dsimp [t]; change k≤W at hj; omega
  have haL : a-t≤L := by omega
  refine Set.mem_iUnion.mpr ⟨j,?_⟩
  change ω∈windowEvent M t L r
  by_contra! hnot
  have hnot' : ∀ l≤L,|M (t+l) ω-M t ω|<r := by
    intro l hl
    by_contra! he
    exact hnot ⟨l,hl,he⟩
  have h1 := hnot' L (le_refl _)
  have h2 := hnot' (a-t) haL
  rw [htL] at h1
  rw [show t+(a-t)=a by omega] at h2
  have q1 := le_abs_self (M n ω-M t ω)
  have q2 := neg_abs_le (M a ω-M t ω)
  linarith

end PersistenceWindow

namespace PersistenceWindow
variable {Ω : Type*} [m : MeasurableSpace Ω] {μ : Measure Ω} [IsProbabilityMeasure μ]
set_option linter.unusedSectionVars false

theorem dyadic_measure_bound {M : ℕ→Ω→ℝ} {F : Filtration ℕ m}
    (hM : Martingale M F μ) (h₂ : ∀ k,MemLp (M k) 2 μ) {C c : ℝ}
    (hC : ∀ k, (∫ ω,(M (k+1) ω-M k ω)^2 ∂μ) ≤ C) (hC0 : 0≤C)
    (n R : ℕ) (hR : 0<R) (hc : 0<c) (j : ℕ) :
    μ (dyadicWindow M n R c j)≤ENNReal.ofReal (16*C/(c^2*R)) * (2⁻¹ : ℝ≥0∞)^j := by
  let W := R*2^j
  have hW : (0:ℝ)<W := by dsimp [W]; positivity
  have hr : 0<c*(W:ℝ)/4 := by positivity
  apply le_trans (martingale_window_bound hM h₂ hC (n-W) (min n W) hr)
  have hL : ((min n W:ℕ):ℝ)≤W := by exact_mod_cast min_le_right n W
  have h1 : C*(min n W:ℕ)/(c*(W:ℝ)/4)^2≤C*(W:ℝ)/(c*(W:ℝ)/4)^2 :=
    div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left hL hC0) (sq_nonneg _)
  apply le_trans (ENNReal.ofReal_le_ofReal h1)
  have h2 : C*(W:ℝ)/(c*(W:ℝ)/4)^2=(16*C/(c^2*R))*( (2:ℝ)⁻¹)^j := by
    have hR' : (R:ℝ)≠0 := by positivity
    have h2j : ((2:ℝ)^j)≠0 := by positivity
    have hW' : (W:ℝ)=(R:ℝ)*2^j := by simp [W]
    rw [hW',inv_pow]
    field_simp
    ring
  rw [h2,ENNReal.ofReal_mul (by positivity : 0≤16*C/(c^2*R)),ENNReal.ofReal_pow (by norm_num : 0≤(2:ℝ)⁻¹)]
  rw [show ENNReal.ofReal ((2:ℝ)⁻¹)= (2:ℝ≥0∞)⁻¹ by rw [ENNReal.ofReal_inv_of_pos (by norm_num)]; norm_num]

theorem lastEvent_measure_bound {V d M : ℕ→Ω→ℝ} {F : Filtration ℕ m}
    (hM : Martingale M F μ) (h₂ : ∀ k,MemLp (M k) 2 μ) {C J B δ : ℝ}
    (hC : ∀ k, (∫ ω,(M (k+1) ω-M k ω)^2 ∂μ) ≤ C) (hC0 : 0≤C)
    (h : ∀ω, DriftPath (fun t=>V t ω) (fun t=>d t ω) (fun t=>M t ω) J B δ)
    (n R : ℕ) (hR : 0<R) (hRJ : J≤(R:ℝ)) (hRB : J+B+δ≤(R:ℝ)/2)
    (hδ : 0<δ) :
    μ (lastEvent V n R J) ≤ ENNReal.ofReal (32*C/((min 1 δ)^2*R)) := by
  let c := min 1 δ
  have hc : 0<c := lt_min (by norm_num) hδ
  calc
    _ ≤ μ (⋃ j,dyadicWindow M n R c j) := measure_mono (lastEvent_subset h n R hR hRJ hRB hδ)
    _ ≤ ∑' j, μ (dyadicWindow M n R c j) := measure_iUnion_le _
    _ ≤ ∑' j, ENNReal.ofReal (16*C/(c^2*R)) * (2⁻¹ : ℝ≥0∞)^j :=
      ENNReal.tsum_le_tsum (dyadic_measure_bound hM h₂ hC hC0 n R hR hc)
    _ = _ := by
      rw [ENNReal.tsum_mul_left,ENNReal.tsum_geometric_two]
      rw [←show ENNReal.ofReal (2:ℝ)=2 by norm_num,←ENNReal.ofReal_mul (by positivity : 0≤16*C/(c^2*R))]
      congr 1
      dsimp [c]
      ring

end PersistenceWindow

namespace PersistenceWindow
variable {Ω : Type*} [m : MeasurableSpace Ω] {μ : Measure Ω} [IsProbabilityMeasure μ]
set_option linter.unusedSectionVars false

/-- Quantitative finite-time tail for square-integrable martingale plus negative drift above J.
The deterministic initial bound is used only for paths with no low visit by time n. -/
theorem persistence_tail {V d M : ℕ→Ω→ℝ} {F : Filtration ℕ m}
    (hM : Martingale M F μ) (h₂ : ∀ k,MemLp (M k) 2 μ) {C J B δ Vinit : ℝ}
    (hC : ∀ k, (∫ ω,(M (k+1) ω-M k ω)^2 ∂μ) ≤ C) (hC0 : 0≤C)
    (h : ∀ω, DriftPath (fun t=>V t ω) (fun t=>d t ω) (fun t=>M t ω) J B δ)
    (hinit : ∀ω,V 0 ω≤Vinit)
    (n R : ℕ) (hn : 0<n) (hR : 0<R) (hRJ : J≤(R:ℝ))
    (hRB : J+B+δ≤(R:ℝ)/2) (hδ : 0<δ) (hninit : Vinit≤δ*n/2) :
    μ {ω | (R:ℝ)<V n ω} ≤ ENNReal.ofReal (32*C/((min 1 δ)^2*R)) +
      ENNReal.ofReal (4*C/(δ^2*n)) := by
  let r := δ*n/2
  have hr : 0<r := by dsimp [r]; positivity
  have hset : {ω | (R:ℝ)<V n ω}⊆lastEvent V n R J ∪ windowEvent M 0 n r := by
    intro ω hw
    by_cases ha : ∃a≤n,V a ω≤J
    · exact Or.inl ⟨hw,ha⟩
    · apply Or.inr
      have hhigh : ∀ k,k<n → J<V k ω := by
        intro k hk
        by_contra! he
        exact ha ⟨k,hk.le,he⟩
      have ht := no_low_telescope (h ω) n hhigh
      have hV : 0≤V n ω := (h ω).1 n
      have hM' : r≤M n ω-M 0 ω := by dsimp [r]; linarith [hinit ω]
      exact ⟨n,le_refl _,hM'.trans (by simpa [shifted] using le_abs_self (M n ω-M 0 ω))⟩
  calc
    _ ≤ μ (lastEvent V n R J ∪ windowEvent M 0 n r) := measure_mono hset
    _ ≤ μ (lastEvent V n R J)+μ (windowEvent M 0 n r) := measure_union_le _ _
    _ ≤ _ := by
      apply add_le_add (lastEvent_measure_bound hM h₂ hC hC0 h n R hR hRJ hRB hδ)
      apply le_trans (martingale_window_bound hM h₂ hC 0 n hr)
      apply le_of_eq
      congr 1
      dsimp [r]
      have hn' : (n:ℝ)≠0 := by positivity
      field_simp
      ring

end PersistenceWindow

#print axioms PersistenceWindow.shifted_martingale
#print axioms PersistenceWindow.shifted_memLp
#print axioms PersistenceWindow.square_submartingale
#print axioms PersistenceWindow.second_moment_increment
#print axioms PersistenceWindow.shifted_second_moment
#print axioms PersistenceWindow.martingale_window_bound
#print axioms PersistenceWindow.last_low_telescope
#print axioms PersistenceWindow.no_low_telescope
#print axioms PersistenceWindow.exists_last_low
#print axioms PersistenceWindow.exists_dyadic_window
#print axioms PersistenceWindow.lastEvent_subset
#print axioms PersistenceWindow.dyadic_measure_bound
#print axioms PersistenceWindow.lastEvent_measure_bound
#print axioms PersistenceWindow.persistence_tail
