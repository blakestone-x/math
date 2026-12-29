import Mathlib.Tactic

open Finset
namespace TiltedBirth

noncomputable def boundary (a b : ℝ) : ℝ := (b-a)/Real.log (b/a)

theorem boundary_between (a b : ℝ) (ha : 0 < a) (hab : a < b) :
    a < boundary a b ∧ boundary a b < b := by
  have hb : 0 < b := lt_trans ha hab
  have hr : 1 < b/a := (lt_div_iff₀ ha).mpr (by simpa using hab)
  have hl : 0 < Real.log (b/a) := Real.log_pos hr
  have h1 := Real.log_lt_sub_one_of_pos (by positivity : 0 < b/a) (ne_of_gt hr)
  have hr' : a/b < 1 := (div_lt_iff₀ hb).mpr (by simpa using hab)
  have h2 := Real.log_lt_sub_one_of_pos (by positivity : 0 < a/b) (ne_of_lt hr')
  rw [Real.log_div ha.ne' hb.ne'] at h2
  have he : Real.log (b/a)=Real.log b-Real.log a := Real.log_div hb.ne' ha.ne'
  unfold boundary
  refine ⟨(lt_div_iff₀ hl).mpr ?_,(div_lt_iff₀ hl).mpr ?_⟩
  · have hm := mul_lt_mul_of_pos_left h1 ha
    have hd : a*(b/a-1)=b-a := by field_simp
    linarith
  · have hm := mul_lt_mul_of_pos_left h2 hb
    have hd : b*(a/b-1)=a-b := by field_simp
    rw [he]
    linarith

noncomputable def score (l x : ℝ) : ℝ := x*Real.log l-l

theorem adjacent_score_difference (a b x : ℝ) (ha : 0 < a) (hab : a < b) :
    score b x-score a x=(x-boundary a b)*Real.log (b/a) := by
  have hb := lt_trans ha hab
  have hr : 1 < b/a := (lt_div_iff₀ ha).mpr (by simpa using hab)
  have hl := (Real.log_pos hr).ne'
  have he : boundary a b*Real.log (b/a)=b-a := by unfold boundary; exact div_mul_cancel₀ _ hl
  unfold score
  rw [sub_mul,he,Real.log_div hb.ne' ha.ne']
  ring

theorem score_order (a b x : ℝ) (ha : 0 < a) (hab : a < b) :
    (score a x < score b x ↔ boundary a b < x) ∧
    (score b x < score a x ↔ x < boundary a b) ∧
    (score a x=score b x ↔ x=boundary a b) := by
  have hr : 1 < b/a := (lt_div_iff₀ ha).mpr (by simpa using hab)
  have hl := Real.log_pos hr
  have he := adjacent_score_difference a b x ha hab
  constructor
  · constructor
    · intro h
      by_contra hn
      have hh := mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr (le_of_not_gt hn)) hl.le
      linarith
    · intro h
      have hh := mul_pos (sub_pos.mpr h) hl
      linarith
  constructor
  · constructor
    · intro h
      by_contra hn
      have hh := mul_nonneg (sub_nonneg.mpr (le_of_not_gt hn)) hl.le
      linarith
    · intro h
      have hh := mul_neg_of_neg_of_pos (sub_neg.mpr h) hl
      linarith
  · constructor
    · intro h
      have hh : (x-boundary a b)*Real.log (b/a)=0 := by linarith
      exact sub_eq_zero.mp ((mul_eq_zero.mp hh).resolve_right hl.ne')
    · intro h
      subst x
      rw [sub_self,zero_mul] at he
      linarith

theorem adjacent_boundaries_increasing (l : ℕ → ℝ) (K : ℕ)
    (hl : ∀ i < K, 0 < l i) (hinc : ∀ i j, i < j → j < K → l i < l j)
    (i : ℕ) (hi : i+2 < K) :
    boundary (l i) (l (i+1)) < boundary (l (i+1)) (l (i+2)) := by
  have h1 := boundary_between (l i) (l (i+1)) (hl i (by omega)) (hinc i (i+1) (by omega) (by omega))
  have h2 := boundary_between (l (i+1)) (l (i+2)) (hl (i+1) (by omega)) (hinc (i+1) (i+2) (by omega) hi)
  linarith

theorem boundaries_strict_mono (l : ℕ → ℝ) (K : ℕ)
    (hl : ∀ i < K, 0 < l i) (hinc : ∀ i j, i < j → j < K → l i < l j) :
    ∀ i j, i < j → j+1 < K → boundary (l i) (l (i+1)) < boundary (l j) (l (j+1)) := by
  intro i j hij hj
  have hi : i+1≤j := by omega
  induction j,hi using Nat.le_induction with
  | base =>
    exact adjacent_boundaries_increasing l K hl hinc i (by omega)
  | succ j hj' ih =>
    exact lt_trans (ih (by omega) (by omega))
      (adjacent_boundaries_increasing l K hl hinc j (by omega))

theorem unique_cell_maximum (l : ℕ → ℝ) (K : ℕ) (x : ℝ) (i : ℕ)
    (hi : i < K) (hl : ∀ j < K, 0 < l j) (hinc : ∀ j k, j < k → k < K → l j < l k)
    (hleft : i>0 → boundary (l (i-1)) (l i) < x)
    (hright : i+1 < K → x < boundary (l i) (l (i+1))) :
    ∀ j < K, j≠i → score (l j) x < score (l i) x := by
  intro j hj hji
  have hL : ∀ k < i, boundary (l k) (l (k+1)) < x := by
    intro k hk
    have hh := hleft (by omega)
    by_cases he : k=i-1
    · rw [he,show i-1+1=i by omega]; exact hh
    · exact lt_trans (by
        have h := boundaries_strict_mono l K hl hinc k (i-1) (by omega) (by omega)
        rwa [show i-1+1=i by omega] at h) hh
  have hR : ∀ k, i ≤ k → k+1 < K → x < boundary (l k) (l (k+1)) := by
    intro k hk hk'
    have hh := hright (by omega)
    by_cases he : k=i
    · simpa [he] using hh
    · exact lt_trans hh (boundaries_strict_mono l K hl hinc i k (by omega) hk')
  by_cases h : j < i
  · have aux : ∀ k, j < k → k ≤ i → score (l j) x < score (l k) x := by
      intro k hjk hki
      have hstart : j+1 ≤ k := by omega
      induction k,hstart using Nat.le_induction with
      | base =>
        exact (score_order (l j) (l (j+1)) x (hl j hj) (hinc j (j+1) (by omega) (by omega))).1.mpr (hL j (by omega))
      | succ k hk ih =>
        exact lt_trans (ih (by omega) (by omega))
          ((score_order (l k) (l (k+1)) x (hl k (by omega)) (hinc k (k+1) (by omega) (by omega))).1.mpr (hL k (by omega)))
    exact aux i h (by omega)
  · have h' : i < j := by omega
    have aux : ∀ k, i < k → k < K → score (l k) x < score (l i) x := by
      intro k hik hk
      have hstart : i+1 ≤ k := by omega
      induction k,hstart using Nat.le_induction with
      | base =>
        exact (score_order (l i) (l (i+1)) x (hl i hi) (hinc i (i+1) (by omega) hk)).2.1.mpr (hR i (by omega) hk)
      | succ k hk' ih =>
        exact lt_trans
          ((score_order (l k) (l (k+1)) x (hl k (by omega)) (hinc k (k+1) (by omega) hk )).2.1.mpr (hR k (by omega) hk))
          (ih (by omega) (by omega))
    exact aux j h' hj

variable {I : Type*} [Fintype I] [DecidableEq I]

noncomputable def weight (π rate : I → ℝ) (x t : ℝ) (i : I) : ℝ :=
  π i * Real.exp (t*score (rate i) x)

noncomputable def posterior (π rate : I → ℝ) (x t : ℝ) : ℝ :=
  (∑ i, weight π rate x t i*rate i)/(∑ i, weight π rate x t i)

omit [Fintype I] [DecidableEq I] in
theorem weight_pos (π rate : I → ℝ) (x t : ℝ) (hπ : ∀ i, 0 < π i) (i : I) :
    0 < weight π rate x t i := mul_pos (hπ i) (Real.exp_pos _)

omit [Fintype I] [DecidableEq I] in
theorem posterior_ratio (π rate : I → ℝ) (x t : ℝ) (_hπ : ∀ i,0 < π i) (i j : I) :
    weight π rate x t j / weight π rate x t i =
      (π j/π i)*Real.exp (t*(score (rate j) x-score (rate i) x)) := by
  unfold weight
  rw [mul_sub,Real.exp_sub]
  ring

theorem posterior_gap_bound (π rate : I → ℝ) (x t c : ℝ) (i : I)
    (hπ : ∀ i, 0 < π i) (ht : 0 ≤ t)
    (hgap : ∀ j, j≠i → score (rate j) x ≤ score (rate i) x-c) :
    |posterior π rate x t-rate i| ≤
      Real.exp (-c*t)*(∑ j ∈ univ.erase i, (π j/π i)*|rate j-rate i|) := by
  classical
  let w := weight π rate x t
  have hw : ∀ j, 0 < w j := weight_pos π rate x t hπ
  have hden : 0 < ∑ j,w j := lt_of_lt_of_le (hw i)
    (single_le_sum (fun j _ => (hw j).le) (mem_univ i))
  have hl : w i ≤ ∑ j,w j := single_le_sum (fun j _ => (hw j).le) (mem_univ i)
  have he : posterior π rate x t-rate i = (∑ j ∈ univ.erase i,w j*(rate j-rate i))/(∑ j,w j) := by
    unfold posterior
    change (∑ j,w j*rate j)/(∑ j,w j)-rate i=_
    have hd : (∑ j,w j*rate j)/(∑ j,w j)-rate i=
      ((∑ j,w j*rate j)-rate i*(∑ j,w j))/(∑ j,w j) := by field_simp
    rw [hd]
    have hnum : (∑ j,w j*rate j)-rate i*(∑ j,w j) =
        ∑ j,w j*(rate j-rate i) := by
      rw [mul_sum,← sum_sub_distrib]
      apply sum_congr rfl
      intro j _
      ring
    rw [hnum,← sum_erase_add univ (fun j => w j*(rate j-rate i)) (mem_univ i)]
    simp
  rw [he,abs_div,abs_of_pos hden]
  have hsum : |∑ j ∈ univ.erase i,w j*(rate j-rate i)| ≤ ∑ j ∈ univ.erase i,w j*|rate j-rate i| := by
    calc
      _ ≤ ∑ j ∈ univ.erase i, |w j*(rate j-rate i)| := abs_sum_le_sum_abs _ _
      _ = _ := by apply sum_congr rfl; intro j _; rw [abs_mul,abs_of_pos (hw j)]
  calc
    _ ≤ (∑ j ∈ univ.erase i,w j*|rate j-rate i|)/(∑ j,w j) := div_le_div_of_nonneg_right hsum hden.le
    _ ≤ (∑ j ∈ univ.erase i,w j*|rate j-rate i|)/w i :=
      div_le_div_of_nonneg_left (sum_nonneg (fun j _ => mul_nonneg (hw j).le (abs_nonneg _))) (hw i) hl
    _ = ∑ j ∈ univ.erase i,(w j/w i)*|rate j-rate i| := by rw [sum_div]; apply sum_congr rfl; intro j _; ring
    _ ≤ _ := by
      rw [mul_sum]
      apply sum_le_sum
      intro j hj
      change (weight π rate x t j / weight π rate x t i)*|rate j-rate i| ≤ _
      rw [posterior_ratio π rate x t hπ i j]
      have he' : t*(score (rate j) x-score (rate i) x) ≤ -c*t :=
        by nlinarith [mul_le_mul_of_nonneg_left (hgap j (mem_erase.mp hj).1) ht]
      have hπ' : 0 ≤ π j/π i := div_nonneg (hπ j).le (hπ i).le
      have hexp := Real.exp_le_exp.mpr he'
      have hle := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hexp hπ') (abs_nonneg (rate j-rate i))
      linarith

omit [DecidableEq I] in
theorem posterior_bounds (π rate : I → ℝ) (x t a b : ℝ) (i : I)
    (hπ : ∀ j,0 < π j) (h : ∀ j,a ≤ rate j ∧ rate j ≤ b) :
    a ≤ posterior π rate x t ∧ posterior π rate x t ≤ b := by
  have hw : ∀ j, 0 < weight π rate x t j := weight_pos π rate x t hπ
  have hd : 0 < ∑ j,weight π rate x t j := lt_of_lt_of_le (hw i) (single_le_sum (fun j _ => (hw j).le) (mem_univ i))
  unfold posterior
  constructor
  · apply (le_div_iff₀ hd).mpr
    rw [mul_sum]
    apply sum_le_sum
    intro j _
    nlinarith [mul_le_mul_of_nonneg_left (h j).1 (hw j).le]
  · apply (div_le_iff₀ hd).mpr
    rw [mul_sum]
    apply sum_le_sum
    intro j _
    nlinarith [mul_le_mul_of_nonneg_left (h j).2 (hw j).le]

noncomputable def logistic (a b C k z : ℝ) : ℝ :=
  (a+b*C*Real.exp (k*z))/(1+C*Real.exp (k*z))

theorem logistic_bounds (a b C k z : ℝ) (hab : a < b) (hC : 0 < C) :
    a < logistic a b C k z ∧ logistic a b C k z < b := by
  have hq : 0 < C*Real.exp (k*z) := mul_pos hC (Real.exp_pos _)
  have hd : 0 < 1+C*Real.exp (k*z) := by linarith
  unfold logistic
  constructor
  · apply (lt_div_iff₀ hd).mpr
    nlinarith [mul_pos (sub_pos.mpr hab) hq]
  · apply (div_lt_iff₀ hd).mpr
    linarith

theorem adjacent_critical_repulsion (a b C k z m : ℝ) (_ha : 0 < a) (hab : a < b)
    (hC : 0 < C) (hm : 1 < m) (hcrit : m*a=boundary a b) :
    boundary a b < m*logistic a b C k z := by
  rw [← hcrit]
  exact mul_lt_mul_of_pos_left (logistic_bounds a b C k z hab hC).1 (by linarith)

theorem exact_two_atom_posterior (a b πa πb x t : ℝ)
    (ha : 0 < a) (hab : a < b) (hπa : 0 < πa) (hπb : 0 < πb) :
    (πa*Real.exp (t*score a x)*a+πb*Real.exp (t*score b x)*b)/
      (πa*Real.exp (t*score a x)+πb*Real.exp (t*score b x)) =
    logistic a b (πb/πa) (Real.log (b/a)) (t*(x-boundary a b)) := by
  have hA : 0 < πa*Real.exp (t*score a x) := mul_pos hπa (Real.exp_pos _)
  have hB : 0 < πb*Real.exp (t*score b x) := mul_pos hπb (Real.exp_pos _)
  have hh : (πb*Real.exp (t*score b x))/(πa*Real.exp (t*score a x)) =
      (πb/πa)*Real.exp (Real.log (b/a)*(t*(x-boundary a b))) := by
    rw [show Real.log (b/a)*(t*(x-boundary a b))=t*(score b x-score a x) by rw [adjacent_score_difference a b x ha hab]; ring]
    rw [mul_sub,Real.exp_sub]
    ring
  unfold logistic
  rw [show b*(πb/πa)*Real.exp (Real.log (b/a)*(t*(x-boundary a b))) = b*((πb/πa)*Real.exp (Real.log (b/a)*(t*(x-boundary a b)))) by ring,← hh]
  have hden : πa*Real.exp (t*score a x)+πb*Real.exp (t*score b x)≠0 := by linarith
  have hd' : 1+πb*Real.exp (t*score b x)/(πa*Real.exp (t*score a x))≠0 := by
    have h := div_pos hB hA
    linarith
  field_simp

theorem strict_interior_root_criterion (l : ℕ → ℝ) (K i : ℕ) (m : ℝ)
    (hi : i+1 < K) (hi0 : 0 < i) (hm : 1 < m)
    (hl : ∀ j < K, 0 < l j) (hinc : ∀ j k, j < k → k < K → l j < l k) :
    (boundary (l (i-1)) (l i) < m*l i ∧ m*l i < boundary (l i) (l (i+1))) ↔
      m*l i < boundary (l i) (l (i+1)) := by
  have h := boundary_between (l (i-1)) (l i) (hl _ (by omega)) (hinc _ _ (by omega) (by omega))
  have hp : l i < m*l i := by nlinarith [mul_lt_mul_of_pos_right hm (hl i (by omega))]
  exact ⟨And.right,fun hr => ⟨lt_trans h.2 hp,hr⟩⟩

end TiltedBirth
#print axioms TiltedBirth.boundary_between
#print axioms TiltedBirth.adjacent_score_difference
#print axioms TiltedBirth.score_order
#print axioms TiltedBirth.adjacent_boundaries_increasing
#print axioms TiltedBirth.boundaries_strict_mono
#print axioms TiltedBirth.unique_cell_maximum
#print axioms TiltedBirth.weight_pos
#print axioms TiltedBirth.posterior_ratio
#print axioms TiltedBirth.posterior_gap_bound
#print axioms TiltedBirth.posterior_bounds
#print axioms TiltedBirth.logistic_bounds
#print axioms TiltedBirth.adjacent_critical_repulsion
#print axioms TiltedBirth.exact_two_atom_posterior
#print axioms TiltedBirth.strict_interior_root_criterion
