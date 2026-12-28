import Mathlib.Data.Real.Basic
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Sum
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Powerset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
open Finset
namespace ParetoOrbit
set_option maxHeartbeats 1500000
set_option maxRecDepth 4096
noncomputable section
open Classical

def sg (b : Bool) : ℝ := if b then 1 else -1
theorem sg_sq (b : Bool) : sg b * sg b = 1 := by cases b <;> norm_num [sg]
theorem sg_mul_ne (b : Bool) : sg b ≠ 0 := by cases b <;> norm_num [sg]
theorem sg_not (b : Bool) : sg (!b) = -sg b := by cases b <;> norm_num [sg]

def posSign (x : ℝ) : Bool := decide (0 < x)

theorem sign_positive_iff (b : Bool) (x : ℝ) (hx : x≠0) :
    0 < sg b*x ↔ b=posSign x := by
  rcases lt_or_gt_of_ne hx with h|h <;> cases b <;> simp [sg,posSign,h,not_lt_of_ge h.le]

theorem sign_global_iff (s b : Bool) (x : ℝ) (hx : x≠0) :
    0 < sg s * sg b*x ↔ b=(if s then posSign x else !posSign x) := by
  rcases lt_or_gt_of_ne hx with h|h <;> cases s <;> cases b <;> simp [sg,posSign,h,not_lt_of_ge h.le]

variable {I J : Type*} [Fintype I] [Fintype J] [DecidableEq I] [DecidableEq J]

def mv (A : I → J → ℝ) (v : J → ℝ) (i : I) : ℝ := ∑ j, A i j * v j

def smat (A : I → J → ℝ) (e : I → Bool) (d : J → Bool) (i : I) (j : J) : ℝ :=
  sg (e i) * A i j * sg (d j)

def svec (s : Bool) (e : I → Bool) (v : I → ℝ) (i : I) : ℝ :=
  sg s * sg (e i) * v i

omit [Fintype I] [DecidableEq I] [DecidableEq J] in
theorem signed_mv (A : I → J → ℝ) (e : I → Bool) (d : J → Bool)
    (s : Bool) (v : J → ℝ) (i : I) :
    mv (smat A e d) (svec s d v) i = svec s e (mv A v) i := by
  unfold mv svec smat
  rw [mul_sum]
  apply sum_congr rfl
  intro j hj
  calc
    _ = sg s * sg (e i) * (A i j * v j) * (sg (d j)*sg (d j)) := by ring
    _ = _ := by rw [sg_sq,mul_one]

def residual (A : I → I → ℝ) (lam : ℝ) (v : I → ℝ) (i : I) := mv A v i - lam*v i

omit [DecidableEq I] in
theorem signed_residual (A : I → I → ℝ) (lam : ℝ) (e : I → Bool) (s : Bool) (v : I → ℝ) :
    residual (smat A e e) lam (svec s e v) = svec s e (residual A lam v) := by
  funext i
  unfold residual
  rw [signed_mv]
  unfold svec
  ring

def pareto (A : I → I → ℝ) (lam : ℝ) (v : I → ℝ) : Prop :=
  v ≠ 0 ∧ ∀ i, 0 ≤ v i ∧ 0 ≤ residual A lam v i ∧ v i * residual A lam v i = 0

def regularSupport (A : I → I → ℝ) (lam : ℝ) (S : Finset I) (v : I → ℝ) : Prop :=
  v≠0 ∧ ∀ i, if i∈S then v i≠0 ∧ residual A lam v i=0
      else v i=0 ∧ residual A lam v i≠0

def joined (S : Finset I) (v r : I → ℝ) (i : I) := if i∈S then v i else r i

theorem joined_ne (A : I → I → ℝ) (lam : ℝ) (S : Finset I) (v : I → ℝ)
    (h : regularSupport A lam S v) (i : I) : joined S v (residual A lam v) i≠0 := by
  have hi := h.2 i
  unfold joined
  split <;> simp_all

omit [Fintype I] [DecidableEq I] in
theorem signed_vec_ne (s : Bool) (e : I → Bool) (v : I → ℝ) (hv : v≠0) :
    svec s e v≠0 := by
  intro h
  apply hv
  funext i
  have hi := congrFun h i
  change sg s*sg (e i)*v i=0 at hi
  exact (mul_eq_zero.mp hi).resolve_left (mul_ne_zero (sg_mul_ne _) (sg_mul_ne _))

theorem actual_eigen_feasible (A : I → I → ℝ) (lam : ℝ) (S : Finset I) (v : I → ℝ)
    (h : regularSupport A lam S v) (e : I → Bool) (s : Bool) :
    pareto (smat A e e) lam (svec s e v) ↔
      ∀ i, 0 < sg s*sg (e i)*joined S v (residual A lam v) i := by
  unfold pareto
  rw [signed_residual]
  constructor
  · intro hh i
    have hi := h.2 i
    have he := hh.2 i
    by_cases hmem : i∈S
    · rw [if_pos hmem] at hi
      simp only [joined,if_pos hmem]
      exact lt_of_le_of_ne he.1 (Ne.symm (mul_ne_zero (mul_ne_zero (sg_mul_ne _) (sg_mul_ne _)) hi.1))
    · rw [if_neg hmem] at hi
      simp only [joined,if_neg hmem]
      exact lt_of_le_of_ne he.2.1 (Ne.symm (mul_ne_zero (mul_ne_zero (sg_mul_ne _) (sg_mul_ne _)) hi.2))
  · intro hh
    refine ⟨signed_vec_ne s e v h.1,?_⟩
    intro i
    have hi := h.2 i
    have hp := hh i
    unfold joined at hp
    split at hp <;> simp_all [svec] <;> exact le_of_lt hp

def pattern (x : I → ℝ) (s : Bool) : I → Bool :=
  fun i => if s then posSign (x i) else !posSign (x i)

omit [Fintype I] [DecidableEq I] in
theorem unique_assignment (x : I → ℝ) (hx : ∀ i, x i≠0) (s : Bool) (e : I → Bool) :
    (∀ i, 0 < sg s*sg (e i)*x i) ↔ e=pattern x s := by
  simp_rw [sign_global_iff _ _ _ (hx _)]
  constructor
  · intro h; funext i; exact h i
  · rintro rfl; intro i; rfl

omit [Fintype I] [DecidableEq I] in
theorem pattern_inj [Nonempty I] (x : I → ℝ) : Function.Injective (pattern x) := by
  intro s t h
  cases s <;> cases t <;> try rfl
  all_goals
    let i : I := Classical.choice inferInstance
    have hi := congrFun h i
    cases he : posSign (x i) <;> simp [pattern,he] at hi

abbrev good (x : I → ℝ) (e : I → Bool) : Prop := ∃ s : Bool, ∀ i, 0 < sg s*sg (e i)*x i

theorem good_set [Nonempty I] (x : I → ℝ) (hx : ∀ i, x i≠0) :
    (univ.filter (good x)) = univ.image (pattern x) := by
  ext e
  simp only [mem_filter,mem_univ,true_and,mem_image,good]
  constructor
  · rintro ⟨s,hs⟩
    exact ⟨s,((unique_assignment x hx s e).mp hs).symm⟩
  · rintro ⟨s,rfl⟩
    exact ⟨s,(unique_assignment x hx s _).mpr rfl⟩

theorem two_assignments [Nonempty I] (x : I → ℝ) (hx : ∀ i, x i≠0) :
    (univ.filter (good x)).card=2 := by
  rw [good_set x hx,card_image_of_injective _ (pattern_inj x)]
  simp

theorem eigenpair_exact_two [Nonempty I] (A : I → I → ℝ) (lam : ℝ) (S : Finset I) (v : I → ℝ)
    (h : regularSupport A lam S v) :
    (univ.filter fun e : I→Bool => ∃ s : Bool, pareto (smat A e e) lam (svec s e v)).card=2 := by
  simp_rw [actual_eigen_feasible A lam S v h]
  simpa only [good] using two_assignments _ (joined_ne A lam S v h)


def tr (A : I → J → ℝ) : J → I → ℝ := fun j i => A i j

def leftRes (A : I → J → ℝ) (σ : ℝ) (u : I → ℝ) (v : J → ℝ) (i : I) :=
  mv A v i - σ*u i

def rightRes (A : I → J → ℝ) (σ : ℝ) (u : I → ℝ) (v : J → ℝ) (j : J) :=
  mv (tr A) u j - σ*v j

omit [Fintype I] [DecidableEq I] [DecidableEq J] in
theorem signed_left_res (A : I → J → ℝ) (σ : ℝ) (e : I → Bool) (d : J → Bool)
    (s : Bool) (u : I → ℝ) (v : J → ℝ) :
    leftRes (smat A e d) σ (svec s e u) (svec s d v) =
      svec s e (leftRes A σ u v) := by
  funext i
  unfold leftRes
  rw [signed_mv]
  unfold svec
  ring

omit [Fintype I] [Fintype J] [DecidableEq I] [DecidableEq J] in
theorem transpose_signed (A : I → J → ℝ) (e : I → Bool) (d : J → Bool) :
    tr (smat A e d)=smat (tr A) d e := by
  funext i j
  unfold tr smat
  ring

omit [Fintype J] [DecidableEq I] [DecidableEq J] in
theorem signed_right_res (A : I → J → ℝ) (σ : ℝ) (e : I → Bool) (d : J → Bool)
    (s : Bool) (u : I → ℝ) (v : J → ℝ) :
    rightRes (smat A e d) σ (svec s e u) (svec s d v) =
      svec s d (rightRes A σ u v) := by
  funext j
  unfold rightRes
  rw [transpose_signed,signed_mv]
  unfold svec
  ring

def regSide (S : Finset I) (u r : I → ℝ) : Prop :=
  u≠0 ∧ ∀ i, if i∈S then u i≠0 ∧ r i=0 else u i=0 ∧ r i≠0

def nonnegativeComp (u r : I → ℝ) : Prop :=
  u≠0 ∧ ∀ i, 0≤u i ∧ 0≤r i ∧ u i*r i=0

omit [Fintype I] in
theorem side_ne (S : Finset I) (u r : I → ℝ) (h : regSide S u r) :
    ∀ i, joined S u r i≠0 := by
  intro i
  have hi := h.2 i
  unfold joined
  split <;> simp_all

omit [Fintype I] in
theorem side_feasible (S : Finset I) (u r : I → ℝ) (h : regSide S u r) (e : I → Bool) (s : Bool) :
    nonnegativeComp (svec s e u) (svec s e r) ↔
      ∀ i, 0 < sg s*sg (e i)*joined S u r i := by
  unfold nonnegativeComp
  constructor
  · intro hh i
    have hi := h.2 i
    have he := hh.2 i
    by_cases hmem : i∈S
    · rw [if_pos hmem] at hi
      simp only [joined,if_pos hmem]
      exact lt_of_le_of_ne he.1 (Ne.symm (mul_ne_zero (mul_ne_zero (sg_mul_ne _) (sg_mul_ne _)) hi.1))
    · rw [if_neg hmem] at hi
      simp only [joined,if_neg hmem]
      exact lt_of_le_of_ne he.2.1 (Ne.symm (mul_ne_zero (mul_ne_zero (sg_mul_ne _) (sg_mul_ne _)) hi.2))
  · intro hh
    refine ⟨signed_vec_ne s e u h.1,?_⟩
    intro i
    have hi := h.2 i
    have hp := hh i
    unfold joined at hp
    split at hp <;> simp_all [svec] <;> exact le_of_lt hp

def singularPareto (A : I → J → ℝ) (σ : ℝ) (u : I → ℝ) (v : J → ℝ) : Prop :=
  nonnegativeComp u (leftRes A σ u v) ∧ nonnegativeComp v (rightRes A σ u v)

def realPair (A : I → J → ℝ) (σ : ℝ) (S : Finset I) (T : Finset J)
    (u : I → ℝ) (v : J → ℝ) : Prop :=
  regSide S u (leftRes A σ u v) ∧ regSide T v (rightRes A σ u v)

def combined (A : I → J → ℝ) (σ : ℝ) (S : Finset I) (T : Finset J)
    (u : I → ℝ) (v : J → ℝ) : I ⊕ J → ℝ :=
  Sum.elim (joined S u (leftRes A σ u v)) (joined T v (rightRes A σ u v))

theorem combined_ne (A : I → J → ℝ) (σ : ℝ) (S : Finset I) (T : Finset J)
    (u : I → ℝ) (v : J → ℝ) (h : realPair A σ S T u v) :
    ∀ k, combined A σ S T u v k≠0 := by
  rintro (i|j)
  · exact side_ne _ _ _ h.1 i
  · exact side_ne _ _ _ h.2 j

theorem actual_sing_feasible (A : I → J → ℝ) (σ : ℝ) (S : Finset I) (T : Finset J)
    (u : I → ℝ) (v : J → ℝ) (h : realPair A σ S T u v) (e : I⊕J → Bool) (s : Bool) :
    singularPareto (smat A (e ∘ Sum.inl) (e ∘ Sum.inr)) σ
      (svec s (e ∘ Sum.inl) u) (svec s (e ∘ Sum.inr) v) ↔
    ∀ k, 0<sg s*sg (e k)*combined A σ S T u v k := by
  unfold singularPareto
  rw [signed_left_res,signed_right_res,side_feasible _ _ _ h.1,side_feasible _ _ _ h.2]
  constructor
  · rintro ⟨hi,hj⟩ (i|j)
    · exact hi i
    · exact hj j
  · intro hh
    exact ⟨fun i => hh (.inl i),fun j => hh (.inr j)⟩

theorem singular_exact_two [Nonempty I] [Nonempty J]
    (A : I → J → ℝ) (σ : ℝ) (S : Finset I) (T : Finset J)
    (u : I → ℝ) (v : J → ℝ) (h : realPair A σ S T u v) :
    (univ.filter fun e : I⊕J→Bool => ∃ s : Bool,
      singularPareto (smat A (e ∘ Sum.inl) (e ∘ Sum.inr)) σ
        (svec s (e ∘ Sum.inl) u) (svec s (e ∘ Sum.inr) v)).card=2 := by
  simp_rw [actual_sing_feasible A σ S T u v h]
  simpa only [good] using two_assignments _ (combined_ne A σ S T u v h)

variable {K : Type*} [Fintype K] [DecidableEq K]

omit [DecidableEq K] in
theorem weighted_sum [Nonempty I] (x : K → I → ℝ) (hx : ∀ k i, x k i≠0)
    (φ : K → ℝ) :
    (∑ e : I→Bool, ∑ k : K, if good (x k) e then φ k else 0) = 2*∑ k : K, φ k := by
  rw [sum_comm,mul_sum]
  apply sum_congr rfl
  intro k hk
  rw [← sum_filter]
  rw [sum_const,nsmul_eq_mul,two_assignments (x k) (hx k)]
  norm_num

omit [DecidableEq K] in
theorem eigen_orbit_intensity [Nonempty I] (A : I→I→ℝ)
    (lam : K→ℝ) (S : K→Finset I) (v : K→I→ℝ)
    (h : ∀ k, regularSupport A (lam k) (S k) (v k)) (φ : K→ℝ) :
    (∑ e : I→Bool, ∑ k : K,
      if ∃ s : Bool, pareto (smat A e e) (lam k) (svec s e (v k)) then φ k else 0) =
    2*∑ k : K, φ k := by
  simp_rw [actual_eigen_feasible A _ _ _ (h _)]
  simpa only [good] using weighted_sum _ (fun k => joined_ne A _ _ _ (h k)) φ

omit [DecidableEq K] in
theorem singular_orbit_intensity [Nonempty I] [Nonempty J] (A : I→J→ℝ)
    (σ : K→ℝ) (S : K→Finset I) (T : K→Finset J) (u : K→I→ℝ) (v : K→J→ℝ)
    (h : ∀ k, realPair A (σ k) (S k) (T k) (u k) (v k)) (φ : K→ℝ) :
    (∑ e : I⊕J→Bool, ∑ k : K,
      if ∃ s : Bool, singularPareto (smat A (e ∘ Sum.inl) (e ∘ Sum.inr)) (σ k)
        (svec s (e ∘ Sum.inl) (u k)) (svec s (e ∘ Sum.inr) (v k)) then φ k else 0) =
    2*∑ k : K, φ k := by
  simp_rw [actual_sing_feasible A _ _ _ _ _ (h _)]
  simpa only [good] using weighted_sum _ (fun k => combined_ne A _ _ _ _ _ (h k)) φ


omit [Fintype I] [DecidableEq I] in
theorem size_grouping (U : Finset I) (f : ℕ → ℝ) :
    (∑ S ∈ U.powerset, f S.card) =
      ∑ k ∈ range (U.card+1), (U.card.choose k : ℝ)*f k := by
  rw [sum_powerset]
  apply sum_congr rfl
  intro k hk
  rw [sum_powersetCard]
  simp [nsmul_eq_mul]

omit [Fintype I] [Fintype J] [DecidableEq I] [DecidableEq J] in
theorem rectangle_grouping (U : Finset I) (V : Finset J) :
    (∑ S ∈ U.powerset, ∑ T ∈ V.powerset, ((min S.card T.card : ℕ) : ℝ)) =
      ∑ a ∈ range (U.card+1), ∑ b ∈ range (V.card+1),
        (U.card.choose a : ℝ)*(V.card.choose b : ℝ)*((min a b : ℕ) : ℝ) := by
  calc
    _ = ∑ S ∈ U.powerset, ∑ b ∈ range (V.card+1), (V.card.choose b : ℝ)*((min S.card b : ℕ) : ℝ) := by
      apply sum_congr rfl
      intro S hS
      exact size_grouping V (fun b => ((min S.card b : ℕ) : ℝ))
    _ = _ := by
      rw [size_grouping U (fun a => ∑ b ∈ range (V.card+1), (V.card.choose b : ℝ)*((min a b : ℕ) : ℝ))]
      apply sum_congr rfl
      intro a ha
      rw [mul_sum]
      apply sum_congr rfl
      intro b hb
      ring

theorem sign_card : Fintype.card (I→Bool)=2^Fintype.card I := by simp

theorem row_col_sign_card : Fintype.card (I⊕J→Bool)=2^(Fintype.card I+Fintype.card J) := by
  rw [sign_card,Fintype.card_sum]

theorem minimum_abs (a b : ℕ) :
    2*((min a b : ℕ) : ℝ)=(a:ℝ)+(b:ℝ)-|(a:ℝ)-(b:ℝ)| := by
  rcases le_total a b with h|h
  · rw [min_eq_left h,abs_of_nonpos (sub_nonpos.mpr (by exact_mod_cast h))]
    ring
  · rw [min_eq_right h,abs_of_nonneg (sub_nonneg.mpr (by exact_mod_cast h))]
    ring

omit [Fintype I] [Fintype J] [DecidableEq I] [DecidableEq J] in
theorem rectangle_min_abs (U : Finset I) (V : Finset J) :
    2*(∑ S ∈ U.powerset, ∑ T ∈ V.powerset, ((min S.card T.card : ℕ) : ℝ)) =
    ∑ S ∈ U.powerset, ∑ T ∈ V.powerset,
      ((S.card : ℝ)+(T.card : ℝ)-|(S.card:ℝ)-(T.card:ℝ)|) := by
  simp_rw [mul_sum,minimum_abs]


omit [DecidableEq K] in
theorem eigen_mean [Nonempty I] (A : I→I→ℝ) (lam : K→ℝ)
    (S : K→Finset I) (v : K→I→ℝ)
    (h : ∀ k, regularSupport A (lam k) (S k) (v k)) (φ : K→ℝ) :
    (∑ e : I→Bool, ∑ k : K,
      if ∃ s : Bool, pareto (smat A e e) (lam k) (svec s e (v k)) then φ k else 0) /
      (Fintype.card (I→Bool):ℝ) =
    (2/(2:ℝ)^Fintype.card I)*∑ k : K,φ k := by
  rw [eigen_orbit_intensity A lam S v h φ,sign_card]
  push_cast
  ring

omit [DecidableEq K] in
theorem singular_mean [Nonempty I] [Nonempty J] (A : I→J→ℝ)
    (σ : K→ℝ) (S : K→Finset I) (T : K→Finset J) (u : K→I→ℝ) (v : K→J→ℝ)
    (h : ∀ k, realPair A (σ k) (S k) (T k) (u k) (v k)) (φ : K→ℝ) :
    (∑ e : I⊕J→Bool, ∑ k : K,
      if ∃ s : Bool, singularPareto (smat A (e ∘ Sum.inl) (e ∘ Sum.inr)) (σ k)
        (svec s (e ∘ Sum.inl) (u k)) (svec s (e ∘ Sum.inr) (v k)) then φ k else 0) /
      (Fintype.card (I⊕J→Bool):ℝ) =
    (2/(2:ℝ)^(Fintype.card I+Fintype.card J))*∑ k : K,φ k := by
  rw [singular_orbit_intensity A σ S T u v h φ,row_col_sign_card]
  push_cast
  ring


def normSq (v : I→ℝ) : ℝ := ∑ i, (v i)^2

omit [DecidableEq I] in
theorem signed_normSq (s : Bool) (e : I→Bool) (v : I→ℝ) :
    normSq (svec s e v)=normSq v := by
  unfold normSq
  apply sum_congr rfl
  intro i hi
  unfold svec
  calc
    _ = (sg s*sg s)*(sg (e i)*sg (e i))*(v i)^2 := by ring
    _ = _ := by rw [sg_sq,sg_sq,one_mul,one_mul]

def unitSingularPareto (A : I→J→ℝ) (σ : ℝ) (u : I→ℝ) (v : J→ℝ) : Prop :=
  singularPareto A σ u v ∧ normSq u=1 ∧ normSq v=1

omit [DecidableEq I] [DecidableEq J] in
theorem signed_unit_feasible (A : I→J→ℝ) (σ : ℝ)
    (u : I→ℝ) (v : J→ℝ) (e : I⊕J→Bool) (s : Bool)
    (hu : normSq u=1) (hv : normSq v=1) :
    unitSingularPareto (smat A (e∘Sum.inl) (e∘Sum.inr)) σ
        (svec s (e∘Sum.inl) u) (svec s (e∘Sum.inr) v) ↔
      singularPareto (smat A (e∘Sum.inl) (e∘Sum.inr)) σ
        (svec s (e∘Sum.inl) u) (svec s (e∘Sum.inr) v) := by
  simp [unitSingularPareto,signed_normSq,hu,hv]

theorem singular_unit_exact_two [Nonempty I] [Nonempty J]
    (A : I→J→ℝ) (σ : ℝ) (S : Finset I) (T : Finset J)
    (u : I→ℝ) (v : J→ℝ) (h : realPair A σ S T u v)
    (hu : normSq u=1) (hv : normSq v=1) :
    (univ.filter fun e : I⊕J→Bool => ∃ s : Bool,
      unitSingularPareto (smat A (e∘Sum.inl) (e∘Sum.inr)) σ
        (svec s (e∘Sum.inl) u) (svec s (e∘Sum.inr) v)).card=2 := by
  simp_rw [signed_unit_feasible A σ u v _ _ hu hv]
  exact singular_exact_two A σ S T u v h

omit [DecidableEq I] in
theorem complementarity_support (A : I→I→ℝ) (lam : ℝ) (v : I→ℝ) :
    pareto A lam v ↔ v≠0 ∧ ∀ i, (0 < v i ∧ residual A lam v i=0) ∨
      (v i=0 ∧ 0≤residual A lam v i) := by
  unfold pareto
  constructor
  · rintro ⟨hn,h⟩
    refine ⟨hn,?_⟩
    intro i
    obtain ⟨hv,hr,hm⟩ := h i
    rcases mul_eq_zero.mp hm with hz|hz
    · exact Or.inr ⟨hz,hr⟩
    · by_cases he : v i=0
      · exact Or.inr ⟨he,hr⟩
      · exact Or.inl ⟨lt_of_le_of_ne hv (Ne.symm he),hz⟩
  · rintro ⟨hn,h⟩
    refine ⟨hn,?_⟩
    intro i
    rcases h i with ⟨hp,hz⟩|⟨hz,hr⟩
    · simp [hz,hp.le]
    · simp [hz,hr]


def binWeight (n k : ℕ) : ℝ := (n.choose k : ℝ)/2^n

theorem binWeight_sum (n : ℕ) :
    (∑ k ∈ range (n+1), binWeight n k)=1 := by
  unfold binWeight
  simp_rw [div_eq_mul_inv]
  rw [← sum_mul,← Nat.cast_sum,Nat.sum_range_choose]
  push_cast
  exact mul_inv_cancel₀ (by positivity)

theorem binWeight_first (n : ℕ) :
    (∑ k ∈ range (n+1), binWeight n k*(k:ℝ))=(n:ℝ)/2 := by
  unfold binWeight
  simp_rw [div_mul_eq_mul_div,mul_comm (↑(n.choose _)) (_ : ℝ)]
  simp_rw [div_eq_mul_inv]
  rw [← sum_mul]
  simp_rw [← Nat.cast_mul]
  rw [← Nat.cast_sum]
  have h : (∑ k ∈ range (n+1), k*n.choose k)=n*2^(n-1) := Nat.sum_range_mul_choose n
  rw [h]
  push_cast
  rcases n with _|n
  · norm_num
  · simp only [Nat.succ_sub_one,pow_succ]
    field_simp

def minMean (m n : ℕ) : ℝ :=
  ∑ a ∈ range (m+1), ∑ b ∈ range (n+1), binWeight m a*binWeight n b*((min a b : ℕ):ℝ)

def absMean (m n : ℕ) : ℝ :=
  ∑ a ∈ range (m+1), ∑ b ∈ range (n+1), binWeight m a*binWeight n b*|(a:ℝ)-(b:ℝ)|

theorem exact_min_mean (m n : ℕ) :
    4*minMean m n=(m:ℝ)+(n:ℝ)-2*absMean m n := by
  have h1 : (∑ a ∈ range (m+1), ∑ b ∈ range (n+1), binWeight m a*binWeight n b*(a:ℝ))=(m:ℝ)/2 := by
    calc
      _ = ∑ a ∈ range (m+1), (binWeight m a*(a:ℝ))*(∑ b ∈ range (n+1), binWeight n b) := by
        apply sum_congr rfl
        intro a ha
        rw [mul_sum]
        apply sum_congr rfl
        intro b hb
        ring
      _ = _ := by simp_rw [binWeight_sum,mul_one,binWeight_first]
  have h2 : (∑ a ∈ range (m+1), ∑ b ∈ range (n+1), binWeight m a*binWeight n b*(b:ℝ))=(n:ℝ)/2 := by
    calc
      _ = ∑ a ∈ range (m+1), binWeight m a*(∑ b ∈ range (n+1), binWeight n b*(b:ℝ)) := by
        apply sum_congr rfl
        intro a ha
        rw [mul_sum]
        apply sum_congr rfl
        intro b hb
        ring
      _ = _ := by rw [← sum_mul,binWeight_sum,binWeight_first,one_mul]
  have he : 2*minMean m n = (m:ℝ)/2+(n:ℝ)/2-absMean m n := by
    unfold minMean absMean
    rw [← h1,← h2,← sum_add_distrib,← sum_sub_distrib]
    simp_rw [← sum_add_distrib,← sum_sub_distrib,mul_sum]
    apply sum_congr rfl
    intro a ha
    apply sum_congr rfl
    intro b hb
    have h := congrArg (fun z : ℝ => binWeight m a*binWeight n b*z) (minimum_abs a b)
    dsimp at h
    linarith [h]
  linarith

omit [Fintype I] [Fintype J] [DecidableEq I] [DecidableEq J] in
theorem rectangle_bin_count (U : Finset I) (V : Finset J) :
    4*(∑ S ∈ U.powerset, ∑ T ∈ V.powerset, ((min S.card T.card : ℕ):ℝ))/(2:ℝ)^(U.card+V.card) =
      (U.card:ℝ)+(V.card:ℝ)-2*absMean U.card V.card := by
  rw [rectangle_grouping,← exact_min_mean]
  unfold minMean binWeight
  rw [pow_add]
  simp_rw [div_eq_mul_inv,mul_sum,sum_mul]
  apply sum_congr rfl
  intro a ha
  apply sum_congr rfl
  intro b hb
  ring


def scaled (c : ℝ) (v : I→ℝ) : I→ℝ := fun i => c*v i

omit [DecidableEq I] in
theorem scaled_residual (A : I→I→ℝ) (lam c : ℝ) (v : I→ℝ) :
    residual A lam (scaled c v) = scaled c (residual A lam v) := by
  funext i
  unfold residual mv scaled
  rw [mul_sub,mul_sum]
  congr 1
  · apply sum_congr rfl
    intro j hj
    ring
  · ring

omit [DecidableEq I] in
theorem positive_scale_pareto (A : I→I→ℝ) (lam c : ℝ) (hc : 0<c) (v : I→ℝ) :
    pareto A lam (scaled c v) ↔ pareto A lam v := by
  unfold pareto
  rw [scaled_residual]
  have hne : scaled c v≠0 ↔ v≠0 := by
    constructor
    · intro h hv
      apply h
      rw [hv]
      funext i
      simp [scaled]
    · intro hv h
      apply hv
      funext i
      have hi:=congrFun h i
      change c*v i=0 at hi
      exact (mul_eq_zero.mp hi).resolve_left hc.ne'
  rw [hne]
  apply and_congr Iff.rfl
  apply forall_congr'
  intro i
  unfold scaled
  simp only [mul_nonneg_iff_of_pos_left hc]
  constructor
  · rintro ⟨hv,hr,hm⟩
    refine ⟨hv,hr,?_⟩
    rcases mul_eq_zero.mp hm with h|h
    · rw [(mul_eq_zero.mp h).resolve_left hc.ne',zero_mul]
    · rw [(mul_eq_zero.mp h).resolve_left hc.ne',mul_zero]
  · rintro ⟨hv,hr,hm⟩
    exact ⟨hv,hr,by calc
      _ = c*c*(v i*residual A lam v i) := by ring
      _ = 0 := by rw [hm,mul_zero]⟩

omit [Fintype I] [DecidableEq I] in
theorem sign_action_involution (e : I→Bool) (v : I→ℝ) :
    svec true e (svec true e v)=v := by
  funext i
  cases h : e i <;> simp [svec,sg,h]

omit [Fintype I] [DecidableEq I] in
theorem matrix_sign_involution (A : I→I→ℝ) (e : I→Bool) :
    smat (smat A e e) e e=A := by
  funext i j
  unfold smat
  calc
    _ = (sg (e i)*sg (e i))*A i j*(sg (e j)*sg (e j)) := by ring
    _ = _ := by rw [sg_sq,sg_sq,one_mul,mul_one]

def support (v : I→ℝ) : Finset I := univ.filter fun i => v i≠0

def principalWitness (A : I→I→ℝ) (lam : ℝ) (v : I→ℝ) : Prop :=
  v≠0 ∧ ∀ i∈support v, residual A lam v i=0

omit [DecidableEq I] in
theorem principal_of_pareto (A : I→I→ℝ) (lam : ℝ) (v : I→ℝ) (h : pareto A lam v) :
    principalWitness A lam v := by
  refine ⟨h.1,?_⟩
  intro i hi
  exact (mul_eq_zero.mp (h.2 i).2.2).resolve_left (mem_filter.mp hi).2

omit [DecidableEq I] in
theorem witness_undo_sign (A : I→I→ℝ) (lam : ℝ) (e : I→Bool) (v : I→ℝ)
    (h : principalWitness (smat A e e) lam v) :
    principalWitness A lam (svec true e v) := by
  refine ⟨signed_vec_ne true e v h.1,?_⟩
  intro i hi
  have hvi : v i≠0 := by
    intro hz
    exact (mem_filter.mp hi).2 (by simp [svec,hz])
  have hr := h.2 i (mem_filter.mpr ⟨mem_univ _,hvi⟩)
  have hh := signed_residual (smat A e e) lam e true v
  rw [matrix_sign_involution] at hh
  rw [hh]
  simp [svec,hr]

def paretoValue (A : I→I→ℝ) (lam : ℝ) : Prop := ∃ v, pareto A lam v

omit [Fintype K] [DecidableEq K] [DecidableEq I] in
theorem finite_list_complete (A : I→I→ℝ) (lam : K→ℝ) (v : K→I→ℝ)
    (hcover : ∀ l w, principalWitness A l w → ∃ k : K, ∃ c : ℝ,
        lam k=l ∧ c≠0 ∧ w=scaled c (v k)) (e : I→Bool) (l : ℝ) :
    paretoValue (smat A e e) l ↔ ∃ k : K, lam k=l ∧
        ∃ s : Bool, pareto (smat A e e) (lam k) (svec s e (v k)) := by
  constructor
  · rintro ⟨w,hw⟩
    obtain ⟨k,c,hk,hc,he⟩ := hcover l _ (witness_undo_sign A l e w (principal_of_pareto _ _ _ hw))
    have hw' : w=svec true e (scaled c (v k)) := by rw [← he,sign_action_involution]
    have hscale : svec true e (scaled c (v k))=
        scaled |c| (svec (posSign c) e (v k)) := by
      funext i
      unfold svec scaled
      rcases lt_or_gt_of_ne hc with hneg|hpos
      · simp [sg,posSign,not_lt_of_ge hneg.le,abs_of_neg hneg]
      · simp [sg,posSign,hpos,abs_of_pos hpos]
    rw [hw',hscale] at hw
    refine ⟨k,hk,posSign c,?_⟩
    rw [hk]
    exact (positive_scale_pareto _ _ _ (abs_pos.mpr hc) _).mp hw
  · rintro ⟨k,hk,s,hs⟩
    exact ⟨svec s e (v k),hk ▸ hs⟩

def values (A : I→I→ℝ) (lam : K→ℝ) (v : K→I→ℝ) (e : I→Bool) : Finset ℝ :=
  (univ.filter fun k : K => ∃ s : Bool, pareto (smat A e e) (lam k) (svec s e (v k))).image lam

omit [DecidableEq K] [DecidableEq I] in
theorem actual_value_set (A : I→I→ℝ) (lam : K→ℝ) (v : K→I→ℝ)
    (hcover : ∀ l w, principalWitness A l w → ∃ k : K, ∃ c : ℝ,
      lam k=l ∧ c≠0 ∧ w=scaled c (v k)) (e : I→Bool) (l : ℝ) :
    l∈values A lam v e ↔ paretoValue (smat A e e) l := by
  rw [finite_list_complete A lam v hcover]
  simp only [values,mem_image,mem_filter,mem_univ,true_and]
  tauto

omit [DecidableEq K] in
theorem actual_eigen_value_intensity [Nonempty I] (A : I→I→ℝ) (lam : K→ℝ)
    (S : K→Finset I) (v : K→I→ℝ)
    (h : ∀ k, regularSupport A (lam k) (S k) (v k)) (hinj : Function.Injective lam)
    (φ : ℝ→ℝ) :
    (∑ e : I→Bool, ∑ l ∈ values A lam v e, φ l)=2*∑ k : K,φ (lam k) := by
  change _ = 2*∑ k : K,(φ ∘ lam) k
  rw [← eigen_orbit_intensity A lam S v h (φ ∘ lam)]
  apply sum_congr rfl
  intro e he
  unfold values
  rw [sum_image]
  · rw [sum_filter]
    rfl
  · exact hinj.injOn


def principalPairWitness (A : I→J→ℝ) (σ : ℝ) (u : I→ℝ) (v : J→ℝ) : Prop :=
  normSq u=1 ∧ normSq v=1 ∧
    (∀ i∈support u, leftRes A σ u v i=0) ∧
    (∀ j∈support v, rightRes A σ u v j=0)

omit [DecidableEq I] [DecidableEq J] in
theorem principal_pair_of_pareto (A : I→J→ℝ) (σ : ℝ) (u : I→ℝ) (v : J→ℝ)
    (h : unitSingularPareto A σ u v) : principalPairWitness A σ u v := by
  refine ⟨h.2.1,h.2.2,?_,?_⟩
  · intro i hi
    exact (mul_eq_zero.mp (h.1.1.2 i).2.2).resolve_left (mem_filter.mp hi).2
  · intro j hj
    exact (mul_eq_zero.mp (h.1.2.2 j).2.2).resolve_left (mem_filter.mp hj).2

omit [Fintype I] [Fintype J] [DecidableEq I] [DecidableEq J] in
theorem rectangular_sign_involution (A : I→J→ℝ) (e : I→Bool) (d : J→Bool) :
    smat (smat A e d) e d=A := by
  funext i j
  unfold smat
  calc
    _ = (sg (e i)*sg (e i))*A i j*(sg (d j)*sg (d j)) := by ring
    _ = _ := by rw [sg_sq,sg_sq,one_mul,mul_one]

omit [DecidableEq I] [DecidableEq J] in
theorem pair_undo_sign (A : I→J→ℝ) (σ : ℝ) (e : I→Bool) (d : J→Bool)
    (u : I→ℝ) (v : J→ℝ) (h : principalPairWitness (smat A e d) σ u v) :
    principalPairWitness A σ (svec true e u) (svec true d v) := by
  refine ⟨by rw [signed_normSq]; exact h.1,by rw [signed_normSq]; exact h.2.1,?_,?_⟩
  · intro i hi
    have hvi : u i≠0 := by
      intro hz
      exact (mem_filter.mp hi).2 (by simp [svec,hz])
    have hr := h.2.2.1 i (mem_filter.mpr ⟨mem_univ _,hvi⟩)
    have hh := signed_left_res (smat A e d) σ e d true u v
    rw [rectangular_sign_involution] at hh
    rw [hh]
    simp [svec,hr]
  · intro j hj
    have hvj : v j≠0 := by
      intro hz
      exact (mem_filter.mp hj).2 (by simp [svec,hz])
    have hr := h.2.2.2 j (mem_filter.mpr ⟨mem_univ _,hvj⟩)
    have hh := signed_right_res (smat A e d) σ e d true u v
    rw [rectangular_sign_involution] at hh
    rw [hh]
    simp [svec,hr]

def singValue (A : I→J→ℝ) (σ : ℝ) : Prop := ∃ u v, unitSingularPareto A σ u v

omit [Fintype K] [DecidableEq K] [DecidableEq I] [DecidableEq J] in
theorem finite_singular_list_complete (A : I→J→ℝ) (σ : K→ℝ) (u : K→I→ℝ) (v : K→J→ℝ)
    (hcover : ∀ l x y, principalPairWitness A l x y → ∃ k : K, ∃ s : Bool,
      σ k=l ∧ x=(fun i => sg s*u k i) ∧ y=(fun j => sg s*v k j))
    (e : I⊕J→Bool) (l : ℝ) :
    singValue (smat A (e∘Sum.inl) (e∘Sum.inr)) l ↔ ∃ k : K, σ k=l ∧
      ∃ s : Bool, unitSingularPareto (smat A (e∘Sum.inl) (e∘Sum.inr)) (σ k)
        (svec s (e∘Sum.inl) (u k)) (svec s (e∘Sum.inr) (v k)) := by
  constructor
  · rintro ⟨x,y,hxy⟩
    obtain ⟨k,s,hk,hx,hy⟩ := hcover l _ _
      (pair_undo_sign A l _ _ x y (principal_pair_of_pareto _ _ _ _ hxy))
    have hx' : x=svec s (e∘Sum.inl) (u k) := by
      have hh := congrArg (svec true (e∘Sum.inl)) hx
      rw [sign_action_involution] at hh
      rw [hh]
      funext i
      unfold svec
      cases s <;> cases he : e (Sum.inl i) <;> simp [sg,he]
    have hy' : y=svec s (e∘Sum.inr) (v k) := by
      have hh := congrArg (svec true (e∘Sum.inr)) hy
      rw [sign_action_involution] at hh
      rw [hh]
      funext j
      unfold svec
      cases s <;> cases he : e (Sum.inr j) <;> simp [sg,he]
    exact ⟨k,hk,s,by rwa [hk,← hx',← hy']⟩
  · rintro ⟨k,rfl,s,hs⟩
    exact ⟨_,_,hs⟩

def singValues (A : I→J→ℝ) (σ : K→ℝ) (u : K→I→ℝ) (v : K→J→ℝ)
    (e : I⊕J→Bool) : Finset ℝ :=
  (univ.filter fun k : K => ∃ s : Bool,
    unitSingularPareto (smat A (e∘Sum.inl) (e∘Sum.inr)) (σ k)
      (svec s (e∘Sum.inl) (u k)) (svec s (e∘Sum.inr) (v k))).image σ

omit [DecidableEq K] [DecidableEq I] [DecidableEq J] in
theorem actual_sing_value_set (A : I→J→ℝ) (σ : K→ℝ) (u : K→I→ℝ) (v : K→J→ℝ)
    (hcover : ∀ l x y, principalPairWitness A l x y → ∃ k : K, ∃ s : Bool,
      σ k=l ∧ x=(fun i => sg s*u k i) ∧ y=(fun j => sg s*v k j))
    (e : I⊕J→Bool) (l : ℝ) :
    l∈singValues A σ u v e ↔ singValue (smat A (e∘Sum.inl) (e∘Sum.inr)) l := by
  rw [finite_singular_list_complete A σ u v hcover]
  simp only [singValues,mem_image,mem_filter,mem_univ,true_and]
  tauto

omit [DecidableEq K] in
theorem actual_singular_value_intensity [Nonempty I] [Nonempty J] (A : I→J→ℝ)
    (σ : K→ℝ) (S : K→Finset I) (T : K→Finset J) (u : K→I→ℝ) (v : K→J→ℝ)
    (h : ∀ k, realPair A (σ k) (S k) (T k) (u k) (v k))
    (hu : ∀ k, normSq (u k)=1) (hv : ∀ k, normSq (v k)=1)
    (hinj : Function.Injective σ) (φ : ℝ→ℝ) :
    (∑ e : I⊕J→Bool, ∑ l ∈ singValues A σ u v e, φ l)=2*∑ k : K,φ (σ k) := by
  change _ = 2*∑ k : K,(φ ∘ σ) k
  rw [← singular_orbit_intensity A σ S T u v h (φ ∘ σ)]
  apply sum_congr rfl
  intro e he
  unfold singValues
  rw [sum_image]
  · rw [sum_filter]
    simp_rw [signed_unit_feasible A _ _ _ _ _ (hu _) (hv _)]
    rfl
  · exact hinj.injOn

end
end ParetoOrbit

#print axioms ParetoOrbit.sg_sq
#print axioms ParetoOrbit.sg_mul_ne
#print axioms ParetoOrbit.sg_not
#print axioms ParetoOrbit.sign_positive_iff
#print axioms ParetoOrbit.sign_global_iff
#print axioms ParetoOrbit.signed_mv
#print axioms ParetoOrbit.signed_residual
#print axioms ParetoOrbit.joined_ne
#print axioms ParetoOrbit.signed_vec_ne
#print axioms ParetoOrbit.actual_eigen_feasible
#print axioms ParetoOrbit.unique_assignment
#print axioms ParetoOrbit.pattern_inj
#print axioms ParetoOrbit.good_set
#print axioms ParetoOrbit.two_assignments
#print axioms ParetoOrbit.eigenpair_exact_two
#print axioms ParetoOrbit.signed_left_res
#print axioms ParetoOrbit.transpose_signed
#print axioms ParetoOrbit.signed_right_res
#print axioms ParetoOrbit.side_ne
#print axioms ParetoOrbit.side_feasible
#print axioms ParetoOrbit.combined_ne
#print axioms ParetoOrbit.actual_sing_feasible
#print axioms ParetoOrbit.singular_exact_two
#print axioms ParetoOrbit.weighted_sum
#print axioms ParetoOrbit.eigen_orbit_intensity
#print axioms ParetoOrbit.singular_orbit_intensity
#print axioms ParetoOrbit.size_grouping
#print axioms ParetoOrbit.rectangle_grouping
#print axioms ParetoOrbit.sign_card
#print axioms ParetoOrbit.row_col_sign_card
#print axioms ParetoOrbit.minimum_abs
#print axioms ParetoOrbit.rectangle_min_abs
#print axioms ParetoOrbit.eigen_mean
#print axioms ParetoOrbit.singular_mean
#print axioms ParetoOrbit.signed_normSq
#print axioms ParetoOrbit.signed_unit_feasible
#print axioms ParetoOrbit.singular_unit_exact_two
#print axioms ParetoOrbit.complementarity_support
#print axioms ParetoOrbit.binWeight_sum
#print axioms ParetoOrbit.binWeight_first
#print axioms ParetoOrbit.exact_min_mean
#print axioms ParetoOrbit.rectangle_bin_count
#print axioms ParetoOrbit.scaled_residual
#print axioms ParetoOrbit.positive_scale_pareto
#print axioms ParetoOrbit.sign_action_involution
#print axioms ParetoOrbit.matrix_sign_involution
#print axioms ParetoOrbit.principal_of_pareto
#print axioms ParetoOrbit.witness_undo_sign
#print axioms ParetoOrbit.finite_list_complete
#print axioms ParetoOrbit.actual_value_set
#print axioms ParetoOrbit.actual_eigen_value_intensity
#print axioms ParetoOrbit.principal_pair_of_pareto
#print axioms ParetoOrbit.rectangular_sign_involution
#print axioms ParetoOrbit.pair_undo_sign
#print axioms ParetoOrbit.finite_singular_list_complete
#print axioms ParetoOrbit.actual_sing_value_set
#print axioms ParetoOrbit.actual_singular_value_intensity
