import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Real.Basic
import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Push
import Mathlib.Logic.Equiv.Fin.Basic
import Mathlib.Data.Fintype.Sigma
import Mathlib.Data.Fintype.Option
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

open Finset Filter
open scoped Topology
open scoped BigOperators
namespace KalaiBranch
abbrev St (M L b : ℕ) := Fin M × (Σ j : Fin L, Fin (b^j.val))

def time {M L b : ℕ} (x : St M L b) : ℕ := x.1.val
def level {M L b : ℕ} (x : St M L b) : ℕ := x.2.1.val
def label {M L b : ℕ} (x : St M L b) : ℕ := x.2.2.val

/-- On success, advance level and branch; absorb at deadline or final level. -/
def success {M L b : ℕ} (x : St M L b) (r : Fin b) : Option (St M L b) :=
  if h : 0 < x.1.val ∧ x.2.1.val+1 < L then
    some (⟨x.1.val-1, by omega⟩,
      ⟨⟨x.2.1.val+1,h.2⟩,
        Fin.cast (by rw [pow_succ]) (finProdFinEquiv (x.2.2,r))⟩)
  else none

theorem success_time {M L b : ℕ} {x y : St M L b} {r : Fin b}
   (h : success x r = some y) : time y < time x := by
  unfold success at h
  split at h
  · next ht =>
    injection h with he
    have hh := congrArg time he
    simp [time] at hh ⊢
    omega
  · contradiction

theorem success_unique {M L b : ℕ} {x x' y : St M L b} {r r' : Fin b}
    (h : success x r = some y) (h' : success x' r' = some y) :
    (x,r) = (x',r') := by
  unfold success at h h'
  split at h <;> split at h' <;> try contradiction
  next hx hx' =>
    have he := h.trans h'.symm
    injection he with he
    have htime := congrArg time he
    have hlev := congrArg level he
    simp [time] at htime
    simp [level] at hlev
    have ht : x.1 = x'.1 := Fin.ext (by omega)
    have hl : x.2.1 = x'.2.1 := Fin.ext (by omega)
    have hchild := congrArg label he
    -- equal level and time let us compare the child coordinates.
    rcases x with ⟨t, j, k⟩
    rcases x' with ⟨t', j', k'⟩
    dsimp only at ht hl
    subst t'
    subst j'
    simp [label] at hchild
    have hc : finProdFinEquiv (k,r) = finProdFinEquiv (k',r') := Fin.ext hchild
    have hkr := finProdFinEquiv.injective hc
    injection hkr with hk hr
    simp [hk,hr]

/-- Failure resets the streak, unless the deadline is reached. -/
def failure {M L b : ℕ} (x : St M L b) : Option (St M L b) :=
  if h : 0 < x.1.val then
    some (⟨x.1.val-1, by omega⟩,
      ⟨⟨0, Nat.zero_lt_of_lt x.2.1.isLt⟩, ⟨0, by simp⟩⟩)
  else none

theorem failure_time {M L b : ℕ} {x y : St M L b}
    (h : failure x = some y) : time y < time x := by
  unfold failure at h
  split at h
  · next ht =>
    injection h with he
    have hh := congrArg time he
    simp [time] at hh ⊢
    omega
  · contradiction

noncomputable def S {M L b : ℕ} (p : ℝ) (x : St M L b)
    (y : Option (St M L b)) : ℝ :=
  ∑ r : Fin b, if success x r = y then p/(b:ℝ) else 0

noncomputable def P {M L b : ℕ} (p : ℝ)
    (x y : Option (St M L b)) : ℝ :=
  match x with
  | none => if y = none then 1 else 0
  | some x => S p x y + if failure x = y then 1-p else 0

theorem S_nonnegative {M L b : ℕ} {p : ℝ} (hp : 0 ≤ p)
    (x : St M L b) (y : Option (St M L b)) : 0 ≤ S p x y := by
  unfold S
  apply sum_nonneg
  intro r hr
  split <;> positivity

theorem P_nonnegative {M L b : ℕ} {p : ℝ} (hp : 0 ≤ p) (hp' : p ≤ 1)
    (x y : Option (St M L b)) : 0 ≤ P p x y := by
  cases x with
  | none => simp only [P]; split <;> norm_num
  | some x =>
    unfold P
    apply add_nonneg (S_nonnegative hp x y)
    split <;> linarith

theorem S_row_sum {M L b : ℕ} {p : ℝ} (hb : 0 < b) (x : St M L b) :
    ∑ y : Option (St M L b), S p x y = p := by
  unfold S
  rw [sum_comm]
  simp [sum_ite_eq']
  field_simp

theorem P_row_sum {M L b : ℕ} {p : ℝ} (hb : 0 < b)
    (x : Option (St M L b)) :
    ∑ y : Option (St M L b), P p x y = 1 := by
  cases x with
  | none => simp [P]
  | some x => simp [P, sum_add_distrib, S_row_sum (p:=p) hb x, sum_ite_eq']

theorem P_downward {M L b : ℕ} {p : ℝ} {x y : St M L b}
    (h : time x ≤ time y) : P p (some x) (some y) = 0 := by
  have hf : failure x ≠ some y := fun hh => (not_lt_of_ge h) (failure_time hh)
  simp only [P, S, if_neg hf, add_zero]
  apply sum_eq_zero
  intro r hr
  rw [if_neg (fun hh => (not_lt_of_ge h) (success_time hh))]

/-- Each transient column receives at most one successful branch, for every
subset D of transient origins. -/
theorem S_column_bound {M L b : ℕ} {p : ℝ} (hp : 0 ≤ p)
    (D : Finset (St M L b)) (y : St M L b) :
    ∑ x ∈ D, S p x (some y) ≤ p/(b:ℝ) := by
  classical
  unfold S
  rw [← sum_product (f := fun z : St M L b × Fin b => if success z.1 z.2 = some y then p/(b:ℝ) else 0)]
  by_cases h : ∃ z ∈ D.product (univ : Finset (Fin b)), success z.1 z.2 = some y
  · obtain ⟨z,hz,he⟩ := h
    rw [sum_eq_single z]
    · simp [he]
    · intro z' hz' hne
      apply if_neg
      intro he'
      exact hne (success_unique he' he)
    · exact fun hnot => False.elim (hnot hz)
  · push_neg at h
    calc
      (∑ z ∈ D ×ˢ (univ : Finset (Fin b)), if success z.1 z.2 = some y then p/(b:ℝ) else 0) = (0:ℝ) := by
        apply sum_eq_zero
        intro z hz
        exact if_neg (h z hz)
      _ ≤ _ := by positivity

/-- True cut: outside the set of transient vertices, including the absorber. -/
noncomputable def outgoing {M L b : ℕ} (p : ℝ) (D : Finset (St M L b)) : ℝ :=
  ∑ x ∈ D, ∑ y ∈ (univ : Finset (Option (St M L b))) \ D.image some, P p (some x) y

theorem outgoing_bound {M L b : ℕ} {p : ℝ} (hp : 0 ≤ p) (hp' : p ≤ 1)
    (hb : 0 < b) (D : Finset (St M L b)) :
    p*(1-1/(b:ℝ))*(D.card:ℝ) ≤ outgoing p D := by
  classical
  have hrow (x : St M L b) :
      ∑ y ∈ (univ : Finset (Option (St M L b))) \ D.image some, S p x y =
        p - ∑ y ∈ D, S p x (some y) := by
    have hsub : D.image some ⊆ (univ : Finset (Option (St M L b))) := subset_univ _
    have h := sum_sdiff (f := S p x) hsub
    rw [S_row_sum hb x, sum_image (fun _ _ _ _ hh => Option.some.inj hh)] at h
    linarith
  have hsum (x : St M L b) :
      (∑ y ∈ (univ : Finset (Option (St M L b))) \ D.image some, S p x y)
        ≤ ∑ y ∈ (univ : Finset (Option (St M L b))) \ D.image some, P p (some x) y := by
    apply sum_le_sum
    intro y hy
    simp only [P]
    split <;> linarith
  calc
    _ = p*(D.card:ℝ) - (D.card:ℝ)*(p/(b:ℝ)) := by ring
    _ ≤ p*(D.card:ℝ) - ∑ y ∈ D, ∑ x ∈ D, S p x (some y) := by
      apply sub_le_sub_left
      simpa [nsmul_eq_mul] using
        (sum_le_sum fun y (_ : y ∈ D) => S_column_bound hp D y)
    _ = ∑ x ∈ D, ∑ y ∈ (univ : Finset (Option (St M L b))) \ D.image some, S p x y := by
      rw [sum_comm (s:=D) (t:=D)]
      simp_rw [hrow, sum_sub_distrib, sum_const, nsmul_eq_mul]
      ring
    _ ≤ outgoing p D := sum_le_sum fun x _ => hsum x

theorem state_count (M L b : ℕ) :
    Fintype.card (Option (St M L b)) = 1+M * ∑ j ∈ range L, b^j := by
  simp [St, Fintype.card_sigma, Fin.sum_univ_eq_sum_range, add_comm]

/-- Original AF 9.27 cut ratio for every nonempty transient set. -/
theorem cut_ratio {M L b : ℕ} {p : ℝ} (hp : 0 < p) (hp' : p ≤ 1)
    (hb : 2 ≤ b) (D : Finset (St M L b)) (hD : D.Nonempty) :
    let n := (Fintype.card (Option (St M L b)):ℝ)
    (D.card:ℝ)*(n-D.card)/(n*outgoing p D) ≤ 1/(p*(1-1/(b:ℝ))) := by
  dsimp only
  let n := (Fintype.card (Option (St M L b)):ℝ)
  let c := p*(1-1/(b:ℝ))
  have hb' : 0 < b := by omega
  have hbr : (1:ℝ) < b := by exact_mod_cast (show 1 < b by omega)
  have hc : 0 < c := by
    dsimp [c]
    apply mul_pos hp
    have h : (1:ℝ)/(b:ℝ) < 1 := (div_lt_iff₀ (show (0:ℝ)<b by positivity)).mpr (by simpa using hbr)
    linarith
  have hd : (0:ℝ) < D.card := by exact_mod_cast hD.card_pos
  have hn : 0 < n := by
    dsimp [n]
    rw [state_count]
    positivity
  have hout : c*(D.card:ℝ) ≤ outgoing p D :=
    outgoing_bound (le_of_lt hp) hp' hb' D
  have ho : 0 < outgoing p D := lt_of_lt_of_le (mul_pos hc hd) hout
  change (D.card:ℝ)*(n-D.card)/(n*outgoing p D) ≤ 1/c
  apply (div_le_div_iff₀ (mul_pos hn ho) hc).mpr
  have h1 : (D.card:ℝ)*c ≤ outgoing p D := by simpa [mul_comm] using hout
  have h2 : (D.card:ℝ)*c*n ≤ outgoing p D*n := mul_le_mul_of_nonneg_right h1 (le_of_lt hn)
  have h3 : 0 ≤ (D.card:ℝ)^2*c := mul_nonneg (sq_nonneg _) (le_of_lt hc)
  nlinarith

/-- Expectation against the actual transition kernel is a weighted average
of the failure destination and all b successful destinations. -/
theorem P_apply {M L b : ℕ} {p : ℝ} (x : St M L b)
    (f : Option (St M L b) → ℝ) :
    ∑ y, P p (some x) y * f y =
      (p/(b:ℝ))*(∑ r : Fin b, f (success x r))+(1-p)*f (failure x) := by
  simp only [P, S, add_mul, sum_add_distrib, sum_mul, ite_mul, zero_mul]
  rw [sum_comm]
  simp [sum_ite_eq', ← mul_sum]

/-- Finite horizon probability of still being transient after k transitions. -/
noncomputable def survival {M L b : ℕ} (p : ℝ) :
    ℕ → Option (St M L b) → ℝ
  | 0, x => if x = none then 0 else 1
  | k+1, x => ∑ y, P p x y * survival p k y

theorem survival_none {M L b : ℕ} (p : ℝ) (k : ℕ) :
    survival (M:=M) (L:=L) (b:=b) p k none = 0 := by
  induction k with
  | zero => simp [survival]
  | succ k ih => simp [survival, P, ite_mul, sum_ite_eq', ih]

theorem survival_nonnegative {M L b : ℕ} {p : ℝ} (hp : 0 ≤ p) (hp' : p ≤ 1)
    (k : ℕ) (x : Option (St M L b)) : 0 ≤ survival p k x := by
  induction k generalizing x with
  | zero => simp [survival]; split <;> norm_num
  | succ k ih =>
    rw [survival]
    apply sum_nonneg
    intro y hy
    exact mul_nonneg (P_nonnegative hp hp' x y) (ih y)

/-- When the deadline is at least k further transitions away, the
streak deficit potential bounds the absorption chance by
p^(L-j)+k*p^L. This is for the actual finite kernel, not a coin surrogate. -/
theorem survival_lower {M L b : ℕ} {p : ℝ} (hp : 0 ≤ p) (hp' : p ≤ 1)
    (hb : 0 < b) (k : ℕ) (x : St M L b) (ht : k ≤ time x) :
    1 - p^(L-level x) - (k:ℝ)*p^L ≤ survival p k (some x) := by
  induction k generalizing x with
  | zero =>
    simp [survival]
    positivity
  | succ k ih =>
    have hx : 0 < x.1.val := by simp [time] at ht; omega
    have hfail : 1-p^L-(k:ℝ)*p^L ≤ survival p k (failure x) := by
      unfold failure
      rw [dif_pos hx]
      refine le_trans ?_ (ih _ ?_)
      · simp [level]
      · simp [time] at ht ⊢
        omega
    have hsuc (r : Fin b) :
        1-p^(L-(level x+1))-(k:ℝ)*p^L ≤ survival p k (success x r) := by
      unfold success
      split
      · next hh =>
        refine le_trans ?_ (ih _ ?_)
        · simp [level]
        · simp [time] at ht ⊢
          omega
      · next hh =>
        have hz : L-(level x+1)=0 := by
          have hl := x.2.1.isLt
          simp [level]
          omega
        rw [hz, pow_zero, survival_none]
        have hprod : 0 ≤ (k:ℝ)*p^L := by positivity
        linarith
    have hsum : (b:ℝ)*(1-p^(L-(level x+1))-(k:ℝ)*p^L) ≤
        ∑ r : Fin b, survival p k (success x r) := by
      have h := sum_le_sum (s := (univ : Finset (Fin b))) (fun r _ => hsuc r)
      rw [sum_const, nsmul_eq_mul, card_univ, Fintype.card_fin] at h
      exact h
    have hbR : (0:ℝ)<b := by positivity
    have hfactor : (p/(b:ℝ))*(b:ℝ) = p := by field_simp
    have hsum' := mul_le_mul_of_nonneg_left hsum (div_nonneg hp (le_of_lt hbR))
    have hf' := mul_le_mul_of_nonneg_left hfail (sub_nonneg.mpr hp')
    have hpow : p*p^(L-(level x+1)) = p^(L-level x) := by
      have hL : level x < L := x.2.1.isLt
      have he : L-level x = L-(level x+1)+1 := by omega
      conv_rhs => rw [he, pow_succ]
      ring
    rw [survival, P_apply]
    have heq : (p/(b:ℝ))*((b:ℝ)*(1-p^(L-(level x+1))-(k:ℝ)*p^L)) =
        p*(1-p^(L-(level x+1))-(k:ℝ)*p^L) := by rw [← mul_assoc,hfactor]
    rw [heq] at hsum'
    push_cast
    nlinarith [mul_nonneg hp (pow_nonneg hp L)]

theorem survival_deadline {M L b : ℕ} (p : ℝ)
    (k : ℕ) (x : St M L b) (ht : time x < k) :
    survival p k (some x) = 0 := by
  induction k generalizing x with
  | zero => omega
  | succ k ih =>
    rw [survival]
    apply sum_eq_zero
    intro y hy
    cases y with
    | none => rw [survival_none, mul_zero]
    | some y =>
      by_cases h : time x ≤ time y
      · rw [P_downward h, zero_mul]
      · rw [ih y (by omega), mul_zero]

/-- This tail sum is complete because every transient path dies by time M. -/
noncomputable def mean {M L b : ℕ} (p : ℝ) (x : St M L b) : ℝ :=
  ∑ k ∈ range M, survival p k (some x)

/-- Linear lower bound at a zero-streak start for a suitable integer horizon. -/
theorem mean_lower {M L b : ℕ} {p : ℝ} (hp : 0 ≤ p) (hp' : p ≤ 1)
    (hb : 0 < b) (x : St M L b) (hzero : level x = 0)
    (u : ℕ) (hu : u ≤ time x+1) (huM : u ≤ M)
    (hsmall : (u:ℝ)*p^L ≤ 1/2) : (u:ℝ)/2 ≤ mean p x := by
  unfold mean
  have hhalf (k : ℕ) (hk : k ∈ range u) : (1/2:ℝ) ≤ survival p k (some x) := by
    have hku := mem_range.mp hk
    have hkt : k ≤ time x := by omega
    have h := survival_lower hp hp' hb k x hkt
    rw [hzero, Nat.sub_zero] at h
    have hcast : (k:ℝ)+1 ≤ u := by exact_mod_cast Nat.succ_le_of_lt hku
    have hmul := mul_le_mul_of_nonneg_right hcast (pow_nonneg hp L)
    linarith
  calc
    _ = ∑ k ∈ range u, (1/2:ℝ) := by simp [nsmul_eq_mul]; ring
    _ ≤ ∑ k ∈ range u, survival p k (some x) := sum_le_sum fun k hk => hhalf k hk
    _ ≤ _ := sum_le_sum_of_subset_of_nonneg (range_mono huM)
      (fun k _ _ => survival_nonnegative hp hp' k (some x))

/-- Initial state with zero streak and the longest time-to-deadline. -/
def start (M L b : ℕ) (hM : 0 < M) (hL : 0 < L) : St M L b :=
  (⟨M-1, by omega⟩, ⟨⟨0,hL⟩, ⟨0,by simp⟩⟩)

/-- Fair binary counterexample with explicit exponential mean lower bound. -/
theorem fair_binary_mean (L : ℕ) (hL : 1 ≤ L) :
    (2:ℝ)^L/4 ≤ mean (1/2) (start (2^L) L 2 (by positivity) (by omega)) := by
  obtain ⟨k,hk⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : L ≠ 0)
  subst L
  let x := start (2^(k+1)) (k+1) 2 (by positivity) (by omega)
  have hpow : (↑(2^k:ℕ):ℝ) = (2:ℝ)^k := by push_cast; rfl
  have hsmall : (↑(2^k:ℕ):ℝ)*(1/2:ℝ)^(k+1) ≤ 1/2 := by
    rw [hpow,pow_succ, ← mul_assoc, ← mul_pow]
    norm_num
  have h := mean_lower (p:=(1/2:ℝ)) (by norm_num) (by norm_num)
    (by omega : 0 < 2) x (by rfl) (2^k)
    (by dsimp [x,start,time]; rw [Nat.sub_add_cancel (Nat.one_le_iff_ne_zero.mpr (by positivity)), pow_succ]; omega)
    (by rw [pow_succ]; omega) hsmall
  rw [hpow] at h
  calc
    _ = (2:ℝ)^k/2 := by rw [pow_succ]; ring
    _ ≤ _ := h

theorem binary_geom (L : ℕ) : (∑ j ∈ range L, 2^j)+1 = 2^L := by
  induction L with
  | zero => simp
  | succ L ih =>
    rw [sum_range_succ, pow_succ]
    omega

theorem fair_binary_size (L : ℕ) :
    Fintype.card (Option (St (2^L) L 2)) ≤ (2^L)^2 := by
  rw [state_count]
  have h := binary_geom L
  have hM : 0 < (2:ℕ)^L := by positivity
  nlinarith

/-- Concrete family: stochastic strictly downward kernel, every nonempty
transient cut ratio <=4, at most (2^L)^2 states, and complete expected
absorption time >=2^L/4. This is the finite core of the AF counterexample. -/
theorem fair_binary_counterexample (L : ℕ) (hL : 1 ≤ L) :
    let M := 2^L
    let n := (Fintype.card (Option (St M L 2)):ℝ)
    (∀ D : Finset (St M L 2), D.Nonempty →
      (D.card:ℝ)*(n-D.card)/(n*outgoing (1/2) D) ≤ 4) ∧
    n ≤ ((2:ℝ)^L)^2 ∧
    (2:ℝ)^L/4 ≤ mean (1/2) (start M L 2 (by positivity) (by omega)) := by
  dsimp only
  refine ⟨?_,?_,fair_binary_mean L hL⟩
  · intro D hD
    have h := cut_ratio (p:=(1/2:ℝ)) (by norm_num) (by norm_num)
      (by norm_num : 2 ≤ 2) D hD
    norm_num at h ⊢
    exact h
  · exact_mod_cast fair_binary_size L

/-- The actual fair-binary kernels violate every fixed polynomial bound
even with the fixed cut-parameter upper bound 4 substituted for kappa. -/
theorem no_polynomial_bound (C : ℝ) (hC : 0 < C) (d : ℕ) :
    ∃ L : ℕ, ∃ hL : 1 ≤ L,
      let M := 2^L
      let n := (Fintype.card (Option (St M L 2)):ℝ)
      C*(4*Real.log n)^d <
        mean (1/2) (start M L 2 (by positivity) (by omega)) := by
  let A : ℝ := 4*C*8^d
  have hA : 0 < A := by dsimp [A]; positivity
  have hlim := tendsto_pow_const_div_const_pow_of_one_lt d (show (1:ℝ)<2 by norm_num)
  obtain ⟨N,hN⟩ := Filter.eventually_atTop.1
    (hlim.eventually (gt_mem_nhds (inv_pos.mpr hA)))
  let L := N+1
  have hL : 1 ≤ L := by dsimp [L]; omega
  have hr := hN L (by dsimp [L]; omega)
  have h2 : 0 < (2:ℝ)^L := by positivity
  have hgrowth := (div_lt_iff₀ h2).mp hr
  have hprod : A*(L:ℝ)^d < (2:ℝ)^L := by
    have hh := mul_lt_mul_of_pos_left hgrowth hA
    convert hh using 1
    field_simp
  let n := (Fintype.card (Option (St (2^L) L 2)):ℝ)
  have hn : 1 ≤ n := by
    dsimp [n]
    rw [state_count]
    exact_mod_cast (show 1 ≤ 1+2^L * ∑ j ∈ range L, 2^j by omega)
  have hpos : 0 < n := lt_of_lt_of_le zero_lt_one hn
  have hsize : n ≤ ((2:ℝ)^L)^2 := by dsimp [n]; exact_mod_cast fair_binary_size L
  have hlog : Real.log n ≤ 2*(L:ℝ) := by
    calc
      _ ≤ Real.log (((2:ℝ)^L)^2) := Real.log_le_log hpos hsize
      _ = 2*((L:ℝ)*Real.log 2) := by rw [Real.log_pow, Real.log_pow]; norm_num
      _ ≤ _ := by
        have hl2 : Real.log 2 ≤ 1 := by linarith [Real.log_le_sub_one_of_pos (show (0:ℝ)<2 by norm_num)]
        nlinarith [mul_le_mul_of_nonneg_left hl2 (Nat.cast_nonneg L : (0:ℝ)≤L)]
  have hlog0 : 0 ≤ Real.log n := Real.log_nonneg hn
  have hpow : (4*Real.log n)^d ≤ (8*(L:ℝ))^d :=
    pow_le_pow_left₀ (by positivity) (by linarith) d
  refine ⟨L,hL,?_⟩
  change C*(4*Real.log n)^d < _
  calc
    _ ≤ C*(8*(L:ℝ))^d := mul_le_mul_of_nonneg_left hpow (le_of_lt hC)
    _ = A*(L:ℝ)^d/4 := by dsimp [A]; rw [mul_pow]; ring
    _ < (2:ℝ)^L/4 := by linarith
    _ ≤ _ := fair_binary_mean L hL

/-- One witness simultaneously has every cut ratio <=4 and violates
the requested arbitrary fixed monomial majorant. -/
theorem negative_answer (C : ℝ) (hC : 0 < C) (d : ℕ) :
    ∃ L : ℕ, ∃ hL : 1 ≤ L,
      let M := 2^L
      let n := (Fintype.card (Option (St M L 2)):ℝ)
      (∀ D : Finset (St M L 2), D.Nonempty →
        (D.card:ℝ)*(n-D.card)/(n*outgoing (1/2) D) ≤ 4) ∧
      C*(4*Real.log n)^d <
        mean (1/2) (start M L 2 (by positivity) (by omega)) := by
  obtain ⟨L,hL,h⟩ := no_polynomial_bound C hC d
  exact ⟨L,hL,(fair_binary_counterexample L hL).1,h⟩

abbrev Inner (L b : ℕ) := Σ j : Fin L, Fin (b^j.val)
noncomputable def flat (M L b : ℕ) :
    St M L b ≃ Fin (M*Fintype.card (Inner L b)) :=
  (Equiv.prodCongr (Equiv.refl (Fin M)) (Fintype.equivFin (Inner L b))).trans finProdFinEquiv

/-- Exact numeric order with absorber at 0. This is equivalent to the
original labels 1,...,n after adding one. The order within each time block
does not matter. -/
noncomputable def flatAll (M L b : ℕ) :
    Option (St M L b) ≃ Fin (M*Fintype.card (Inner L b)+1) :=
  (Equiv.optionCongr (flat M L b)).trans (finSuccEquiv _).symm

theorem flatAll_none (M L b : ℕ) : flatAll M L b none = 0 := by
  simp [flatAll]

theorem flatAll_some (M L b : ℕ) (x : St M L b) :
    flatAll M L b (some x) = (flat M L b x).succ := by
  simp [flatAll]

theorem flat_value (M L b : ℕ) (x : St M L b) :
    (flat M L b x).val =
      (Fintype.equivFin (Inner L b) x.2).val + Fintype.card (Inner L b)*x.1.val := by
  rfl

theorem flat_time_strict {M L b : ℕ} {x y : St M L b} (h : time x < time y) :
    flatAll M L b (some x) < flatAll M L b (some y) := by
  rw [flatAll_some, flatAll_some, Fin.succ_lt_succ_iff]
  change (flat M L b x).val < (flat M L b y).val
  rw [flat_value, flat_value]
  let B := Fintype.card (Inner L b)
  have hx := (Fintype.equivFin (Inner L b) x.2).isLt
  have ht : x.1.val+1 ≤ y.1.val := by exact h
  have hm := Nat.mul_le_mul_left B ht
  rw [Nat.mul_add, Nat.mul_one] at hm
  change (Fintype.equivFin (Inner L b) x.2).val + B*x.1.val <
    (Fintype.equivFin (Inner L b) y.2).val+B*y.1.val
  omega

/-- Numeric matrix, with 0 absorbing and all other transitions downward. -/
noncomputable def numericP {M L b : ℕ} (p : ℝ)
    (i j : Fin (M*Fintype.card (Inner L b)+1)) : ℝ :=
  P p ((flatAll M L b).symm i) ((flatAll M L b).symm j)

theorem numericP_absorbing {M L b : ℕ} (p : ℝ) :
    numericP (M:=M) (L:=L) (b:=b) p 0 0 = 1 := by
  have h : (flatAll M L b).symm 0 = none := by
    rw [← flatAll_none M L b, Equiv.symm_apply_apply]
  simp [numericP, h, P]

theorem numericP_downward {M L b : ℕ} (p : ℝ)
    (i j : Fin (M*Fintype.card (Inner L b)+1)) (hi : i ≠ 0) (hij : i ≤ j) :
    numericP (M:=M) (L:=L) (b:=b) p i j = 0 := by
  unfold numericP
  cases hx : (flatAll M L b).symm i with
  | none =>
    have h := congrArg (flatAll M L b) hx
    simp [flatAll_none] at h
    contradiction
  | some x =>
    cases hy : (flatAll M L b).symm j with
    | none =>
      have h := congrArg (flatAll M L b) hy
      simp [flatAll_none] at h
      subst j
      exact False.elim (hi (Fin.le_zero_iff.mp hij))
    | some y =>
      apply P_downward
      by_contra h
      push_neg at h
      have hh := flat_time_strict h
      rw [← hx, ← hy, Equiv.apply_symm_apply, Equiv.apply_symm_apply] at hh
      exact (not_lt_of_ge hij) hh

theorem numericP_nonnegative {M L b : ℕ} {p : ℝ} (hp : 0 ≤ p) (hp' : p ≤ 1)
    (i j : Fin (M*Fintype.card (Inner L b)+1)) :
    0 ≤ numericP (M:=M) (L:=L) (b:=b) p i j :=
  P_nonnegative hp hp' _ _

theorem numericP_row_sum {M L b : ℕ} {p : ℝ} (hb : 0 < b)
    (i : Fin (M*Fintype.card (Inner L b)+1)) :
    ∑ j, numericP (M:=M) (L:=L) (b:=b) p i j = 1 := by
  unfold numericP
  rw [Equiv.sum_comp (flatAll M L b).symm]
  exact P_row_sum hb _

/-- Actual outgoing cut in the transported numeric matrix. -/
noncomputable def numericCut {M L b : ℕ} (p : ℝ)
    (D : Finset (Fin (M*Fintype.card (Inner L b)+1))) : ℝ :=
  ∑ i ∈ D, ∑ j ∈ univ \ D, numericP (M:=M) (L:=L) (b:=b) p i j

theorem image_some_flat_injective (M L b : ℕ) :
    Function.Injective (fun x : St M L b => flatAll M L b (some x)) := by
  intro x y h
  exact Option.some.inj ((flatAll M L b).injective h)

theorem numericCut_image {M L b : ℕ} (p : ℝ) (E : Finset (St M L b)) :
    numericCut (M:=M) (L:=L) (b:=b) p (E.image (fun x => flatAll M L b (some x))) = outgoing p E := by
  classical
  let f := flatAll M L b
  have hD : E.image (fun x => f (some x)) = (E.image some).image f := by
    rw [image_image]
    rfl
  have hcomp : (univ : Finset (Fin (M*Fintype.card (Inner L b)+1))) \ (E.image some).image f =
      ((univ : Finset (Option (St M L b))) \ E.image some).image f := by
    ext j
    constructor
    · intro hj
      have hnot := (mem_sdiff.mp hj).2
      apply mem_image.mpr
      refine ⟨f.symm j,mem_sdiff.mpr ⟨mem_univ _,?_⟩,f.apply_symm_apply j⟩
      intro hh
      apply hnot
      exact mem_image.mpr ⟨_,hh,f.apply_symm_apply j⟩
    · intro hj
      obtain ⟨y,hy,rfl⟩ := mem_image.mp hj
      apply mem_sdiff.mpr
      refine ⟨mem_univ _,?_⟩
      intro hh
      obtain ⟨z,hz,he⟩ := mem_image.mp hh
      have hz' : z=y := f.injective he
      subst z
      exact (mem_sdiff.mp hy).2 hz
  unfold numericCut outgoing
  rw [hD,hcomp]
  rw [sum_image (fun _ _ _ _ hh => f.injective hh)]
  rw [sum_image (fun _ _ _ _ hh => Option.some.inj hh)]
  apply sum_congr rfl
  intro x hx
  rw [sum_image (fun _ _ _ _ hh => f.injective hh)]
  apply sum_congr rfl
  intro y hy
  simp [numericP, f]

theorem numericCut_ratio {M L b : ℕ} {p : ℝ} (hp : 0 < p) (hp' : p ≤ 1)
    (hb : 2 ≤ b) (D : Finset (Fin (M*Fintype.card (Inner L b)+1)))
    (hD : D.Nonempty) (hz : 0 ∉ D) :
    let n := (M*Fintype.card (Inner L b)+1:ℕ)
    (D.card:ℝ)*((n:ℝ)-D.card)/((n:ℝ)*numericCut (M:=M) (L:=L) (b:=b) p D)
      ≤ 1/(p*(1-1/(b:ℝ))) := by
  classical
  dsimp only
  let f := flatAll M L b
  let E : Finset (St M L b) := univ.filter (fun x => f (some x) ∈ D)
  have hE : E.image (fun x => f (some x)) = D := by
    ext i
    constructor
    · intro hi
      obtain ⟨x,hx,rfl⟩ := mem_image.mp hi
      exact (mem_filter.mp hx).2
    · intro hi
      have hne : f.symm i ≠ none := by
        intro hh
        have h := congrArg f hh
        have h0 : i=0 := by simpa [f, flatAll_none] using h
        exact hz (h0 ▸ hi)
      cases hh : f.symm i with
      | none => contradiction
      | some x =>
        have hxi : f (some x)=i := by rw [← hh, f.apply_symm_apply]
        exact mem_image.mpr ⟨x, mem_filter.mpr ⟨mem_univ _, hxi.symm ▸ hi⟩,hxi⟩
  have hEn : E.Nonempty := by
    obtain ⟨i,hi⟩ := hD
    rw [← hE] at hi
    obtain ⟨x,hx,_⟩ := mem_image.mp hi
    exact ⟨x,hx⟩
  have hcard : E.card = D.card := by
    rw [← hE, card_image_of_injective _ (image_some_flat_injective M L b)]
  have hn : Fintype.card (Option (St M L b)) = M*Fintype.card (Inner L b)+1 := by
    simpa only [Fintype.card_fin] using Fintype.card_congr f
  have h := cut_ratio hp hp' hb E hEn
  dsimp only at h
  rw [hn,hcard] at h
  rw [← hE, numericCut_image]
  rw [card_image_of_injective _ (image_some_flat_injective M L b),hcard]
  exact h

/-- Full finite path survival for the numeric kernel. -/
noncomputable def numericSurvival {M L b : ℕ} (p : ℝ) :
    ℕ → Fin (M*Fintype.card (Inner L b)+1) → ℝ
  | 0, i => if i=0 then 0 else 1
  | k+1, i => ∑ j, numericP (M:=M) (L:=L) (b:=b) p i j *
      numericSurvival p k j

theorem numericSurvival_eq {M L b : ℕ} (p : ℝ) (k : ℕ) (x : Option (St M L b)) :
    numericSurvival (M:=M) (L:=L) (b:=b) p k (flatAll M L b x) = survival p k x := by
  induction k generalizing x with
  | zero =>
    cases x with
    | none => simp [numericSurvival,survival,flatAll_none]
    | some x => simp [numericSurvival,survival,flatAll_some]
  | succ k ih =>
    rw [numericSurvival,survival]
    rw [← Equiv.sum_comp (flatAll M L b)]
    apply sum_congr rfl
    intro y hy
    rw [ih]
    simp [numericP]

/-- Numeric expected absorption time as the complete tail sum over all
possible horizons (at most the state count by strict descent). -/
noncomputable def numericMean {M L b : ℕ} (p : ℝ)
    (i : Fin (M*Fintype.card (Inner L b)+1)) : ℝ :=
  ∑ k ∈ range (M*Fintype.card (Inner L b)+1),
    numericSurvival (M:=M) (L:=L) (b:=b) p k i

theorem numericMean_eq {M L b : ℕ} (p : ℝ) (x : St M L b) :
    numericMean (M:=M) (L:=L) (b:=b) p (flatAll M L b (some x)) = mean p x := by
  unfold numericMean mean
  simp_rw [numericSurvival_eq]
  symm
  apply sum_subset
  · apply range_mono
    have hB : 0 < Fintype.card (Inner L b) := Fintype.card_pos_iff.mpr ⟨x.2⟩
    have h := Nat.mul_le_mul_left M (Nat.one_le_iff_ne_zero.mpr (ne_of_gt hB))
    simpa using h.trans (Nat.le_succ _)
  · intro k hk hnot
    apply survival_deadline
    have hk' : M ≤ k := by simpa [mem_range,not_lt] using hnot
    exact lt_of_lt_of_le x.1.isLt hk'

/-- Numeric witness with strictly downward transitions and original actual
cut ratio. This is the original finite-chain formulation with indices 0..n-1. -/
theorem numeric_negative_answer (C : ℝ) (hC : 0 < C) (d : ℕ) :
    ∃ L : ℕ, ∃ hL : 1 ≤ L,
      let M := 2^L
      let n := M*Fintype.card (Inner L 2)+1
      let Q := numericP (M:=M) (L:=L) (b:=2) (1/2)
      (∀ i j : Fin n, 0 ≤ Q i j) ∧
      (∀ i : Fin n, ∑ j, Q i j = 1) ∧
      Q 0 0 = 1 ∧
      (∀ i j : Fin n, i ≠ 0 → i ≤ j → Q i j = 0) ∧
      (∀ D : Finset (Fin n), D.Nonempty → 0 ∉ D →
        (D.card:ℝ)*((n:ℝ)-D.card)/((n:ℝ)*numericCut (M:=M) (L:=L) (b:=2) (1/2) D) ≤ 4) ∧
      C*(4*Real.log (n:ℝ))^d <
        numericMean (M:=M) (L:=L) (b:=2) (1/2)
          (flatAll M L 2 (some (start M L 2 (by positivity) (by omega)))) := by
  obtain ⟨L,hL,h⟩ := no_polynomial_bound C hC d
  refine ⟨L,hL,?_,?_,?_,?_,?_,?_⟩
  · intro i j; exact numericP_nonnegative (by norm_num) (by norm_num) i j
  · intro i; exact numericP_row_sum (by omega) i
  · exact numericP_absorbing _
  · intro i j hi hij; exact numericP_downward _ i j hi hij
  · intro D hD hz
    have hh := numericCut_ratio (p:=(1/2:ℝ)) (by norm_num) (by norm_num)
      (by norm_num : 2 ≤ 2) D hD hz
    norm_num at hh ⊢
    exact hh
  · dsimp only
    rw [numericMean_eq]
    have hn : Fintype.card (Option (St (2^L) L 2)) = 2^L*Fintype.card (Inner L 2)+1 := by
      simpa only [Fintype.card_fin] using Fintype.card_congr (flatAll (2^L) L 2)
    dsimp only at h
    rw [hn] at h
    exact h

#print axioms numeric_negative_answer
#print axioms numericMean_eq
#print axioms numericSurvival_eq
#print axioms numericCut_ratio
#print axioms numericCut_image
#print axioms numericP_row_sum
#print axioms numericP_downward
#print axioms numericP_absorbing
#print axioms flat_time_strict
#print axioms negative_answer
#print axioms no_polynomial_bound
#print axioms fair_binary_counterexample
#print axioms fair_binary_size
#print axioms fair_binary_mean
#print axioms mean_lower
#print axioms survival_deadline
#print axioms survival_lower
#print axioms P_apply
#print axioms cut_ratio
#print axioms state_count
#print axioms outgoing_bound
#print axioms P_row_sum
#print axioms P_nonnegative
#print axioms P_downward
#print axioms success_unique
end KalaiBranch
