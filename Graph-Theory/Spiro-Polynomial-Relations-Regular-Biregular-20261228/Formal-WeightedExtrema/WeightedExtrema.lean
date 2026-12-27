import Mathlib.Data.Real.Sqrt
import Mathlib.LinearAlgebra.Matrix.DotProduct
import Mathlib.Tactic
open Finset
open scoped BigOperators Matrix
namespace WeightedExtrema
variable {V : Type*} [Fintype V] [Nonempty V]
set_option maxHeartbeats 1000000
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
noncomputable def act (A : Matrix V V ℝ) (x : V → ℝ) (i : V) : ℝ :=
  ∑ j, A i j * x j
noncomputable def degree (A : Matrix V V ℝ) (i : V) : ℝ := ∑ j, A i j
def SupportConnected (A : Matrix V V ℝ) : Prop :=
  ∀ i j, Relation.ReflTransGen (fun i j => 0 < A i j) i j
theorem closed_all (A : Matrix V V ℝ) (hconn : SupportConnected A) (P : V → Prop)
    (i : V) (hi : P i) (h : ∀ i j, P i → 0 < A i j → P j) : ∀ j, P j := by
  intro j
  induction hconn i j with
  | refl => exact hi
  | tail _ hp ih => exact h _ _ ih hp
theorem bounds_sum (c x : V → ℝ) (l u : ℝ) (hc : ∀ j, 0 ≤ c j)
    (hx : ∀ j, 0 < c j → l ≤ x j ∧ x j ≤ u) :
    l*(∑ j,c j) ≤ ∑ j,c j*x j ∧ (∑ j,c j*x j) ≤ u*(∑ j,c j) := by
  rw [mul_sum,mul_sum]
  constructor
  · apply sum_le_sum
    intro j _
    rcases (hc j).eq_or_lt with h | h
    · simp [← h]
    · simpa [mul_comm] using mul_le_mul_of_nonneg_left (hx j h).1 (hc j)
  · apply sum_le_sum
    intro j _
    rcases (hc j).eq_or_lt with h | h
    · simp [← h]
    · simpa [mul_comm] using mul_le_mul_of_nonneg_left (hx j h).2 (hc j)
theorem upper_eq (c x : V → ℝ) (u : ℝ) (hc : ∀ j, 0 ≤ c j)
    (hx : ∀ j, 0 < c j → x j ≤ u)
    (he : ∑ j,c j*x j = u*(∑ j,c j)) :
    ∀ j, 0 < c j → x j = u := by
  have hn : ∀ j ∈ univ, 0 ≤ c j*(u-x j) := by
    intro j _
    rcases (hc j).eq_or_lt with h | h
    · simp [← h]
    · exact mul_nonneg (hc j) (sub_nonneg.mpr (hx j h))
  have hz : ∑ j, c j*(u-x j)=0 := by
    simp only [mul_sub, sum_sub_distrib, ← sum_mul]
    linarith
  intro j hj
  have hh := (sum_eq_zero_iff_of_nonneg hn).mp hz j (mem_univ j)
  exact (sub_eq_zero.mp ((mul_eq_zero.mp hh).resolve_left hj.ne')).symm
theorem lower_eq (c x : V → ℝ) (l : ℝ) (hc : ∀ j, 0 ≤ c j)
    (hx : ∀ j, 0 < c j → l ≤ x j)
    (he : ∑ j,c j*x j = l*(∑ j,c j)) :
    ∀ j, 0 < c j → x j = l := by
  have hh : ∑ j,c j*(-x j)=(-l)*(∑ j,c j) := by
    simp only [mul_neg,sum_neg_distrib,neg_mul,he]
  intro j hj
  exact neg_injective (upper_eq c (fun j => -x j) (-l) hc (fun j h => neg_le_neg (hx j h)) hh j hj)

theorem act_pos (A : Matrix V V ℝ) (x : V → ℝ) (hA : ∀ i j, 0 ≤ A i j)
    (hd : ∀ i, 0 < degree A i) (hx : ∀ i, 0 < x i) : ∀ i, 0 < act A x i := by
  intro i
  unfold act
  apply sum_pos'
  · intro j _
    exact mul_nonneg (hA i j) (hx j).le
  · have hh : ∃ j, 0 < A i j := by
      by_contra! h
      have hz : ∀ j, A i j=0 := fun j => le_antisymm (h j) (hA i j)
      simpa [degree,hz] using hd i
    obtain ⟨j,hj⟩ := hh
    exact ⟨j,mem_univ j,mul_pos hj (hx j)⟩

/-- For a positive vector x with A²x=e x, the ratio Ax/x alternates between
    its global minimum and maximum along every positive support edge. -/
theorem ratio_alternates (A : Matrix V V ℝ) (x : V → ℝ) (e : ℝ)
    (hA : ∀ i j, 0 ≤ A i j) (hd : ∀ i, 0 < degree A i)
    (hx : ∀ i, 0 < x i) (hc : SupportConnected A)
    (he : ∀ i, act A (act A x) i = e*x i) :
    ∃ l u : ℝ, 0 < l ∧ l ≤ u ∧
      (∃ i, act A x i / x i = l) ∧ (∃ i, act A x i / x i = u) ∧
      (∀ i, act A x i / x i = l ∨ act A x i / x i = u) ∧
      (∀ i j, 0 < A i j → ((act A x i / x i = l → act A x j / x j = u) ∧
        (act A x i / x i = u → act A x j / x j = l))) := by
  classical
  let r := fun i => act A x i / x i
  have hr : ∀ i, 0 < r i := fun i => div_pos (act_pos A x hA hd hx i) (hx i)
  have hrepr : ∀ i, act A x i = r i*x i := fun i => (div_mul_cancel₀ _ (hx i).ne').symm
  obtain ⟨il,_,hl⟩ := exists_min_image (univ : Finset V) r univ_nonempty
  obtain ⟨iu,_,hu⟩ := exists_max_image (univ : Finset V) r univ_nonempty
  let l := r il
  let u := r iu
  have hbounds : ∀ i, l ≤ r i ∧ r i ≤ u := fun i => ⟨hl i (mem_univ _),hu i (mem_univ _)⟩
  have hsum : ∀ i, ∑ j, (A i j*x j)*r j = e*x i := by
    intro i
    rw [← he i]
    unfold act
    apply sum_congr rfl
    intro j _
    rw [← show r j*x j = ∑ k,A j k*x k from (hrepr j).symm]
    ring
  have htot : ∀ i, ∑ j,A i j*x j = r i*x i := hrepr
  have hb : ∀ i, l*r i ≤ e ∧ e ≤ u*r i := by
    intro i
    have hh := bounds_sum (fun j => A i j*x j) r l u
      (fun j => mul_nonneg (hA i j) (hx j).le) (fun j _ => hbounds j)
    rw [hsum i,htot i] at hh
    exact ⟨le_of_mul_le_mul_right (by simpa [mul_assoc] using hh.1) (hx i),
      le_of_mul_le_mul_right (by simpa [mul_assoc] using hh.2) (hx i)⟩
  have hel : e=l*u := le_antisymm (by simpa [l,u,mul_comm] using (hb il).2) (by simpa [l,u] using (hb iu).1)
  have hflip : ∀ i j, 0 < A i j → (r i=l → r j=u) ∧ (r i=u → r j=l) := by
    intro i j hij
    constructor
    · intro hi
      apply upper_eq (fun j => A i j*x j) r u (fun j => mul_nonneg (hA i j) (hx j).le)
        (fun j _ => (hbounds j).2) _ j (mul_pos hij (hx j))
      rw [hsum i,htot i,hi,hel]
      ring
    · intro hi
      apply lower_eq (fun j => A i j*x j) r l (fun j => mul_nonneg (hA i j) (hx j).le)
        (fun j _ => (hbounds j).1) _ j (mul_pos hij (hx j))
      rw [hsum i,htot i,hi,hel]
      ring
  refine ⟨l,u,hr il,(hbounds il).2,⟨il,rfl⟩,⟨iu,rfl⟩,?_,hflip⟩
  exact closed_all A hc (fun i => r i=l ∨ r i=u) il (Or.inl rfl)
    (fun i j hi hij => hi.elim (fun h => Or.inr ((hflip i j hij).1 h)) (fun h => Or.inl ((hflip i j hij).2 h)))
theorem degree_ratio_collapse (A : Matrix V V ℝ) (x : V → ℝ) (l u : ℝ)
    (hA : ∀ i j, 0 ≤ A i j) (hx : ∀ i, 0 < x i)
    (hdeg : ∀ i, degree A i=x i^2)
    (hlu : l ≤ u)
    (hl : ∃ i, act A x i/x i=l) (hu : ∃ i, act A x i/x i=u)
    (hflip : ∀ i j, 0 < A i j → ((act A x i/x i=l → act A x j/x j=u) ∧
      (act A x i/x i=u → act A x j/x j=l))) : l=u := by
  classical
  let r := fun i => act A x i/x i
  let L := univ.filter (fun i => r i=l)
  let U := univ.filter (fun i => r i=u)
  have hL : L.Nonempty := by obtain ⟨i,hi⟩ := hl; exact ⟨i,by simp [L,r,hi]⟩
  have hU : U.Nonempty := by obtain ⟨i,hi⟩ := hu; exact ⟨i,by simp [U,r,hi]⟩
  obtain ⟨i,hi,hmax⟩ := exists_max_image L x hL
  obtain ⟨j,hj,hmin⟩ := exists_min_image U x hU
  have hi' : r i=l := (mem_filter.mp hi).2
  have hj' : r j=u := (mem_filter.mp hj).2
  have hrep : ∀ i, act A x i = r i*x i := fun i => (div_mul_cancel₀ _ (hx i).ne').symm
  have hb1 : x j*degree A i ≤ act A x i := by
    unfold degree act
    rw [mul_sum]
    apply sum_le_sum
    intro k _
    rcases (hA i k).eq_or_lt with h | h
    · simp [← h]
    · have hk : k ∈ U := by simp [U, r, (hflip i k h).1 hi']
      simpa [mul_comm] using mul_le_mul_of_nonneg_left (hmin k hk) (hA i k)
  have hb2 : act A x j ≤ x i*degree A j := by
    unfold degree act
    rw [mul_sum]
    apply sum_le_sum
    intro k _
    rcases (hA j k).eq_or_lt with h | h
    · simp [← h]
    · have hk : k ∈ L := by simp [L, r, (hflip j k h).2 hj']
      simpa [mul_comm] using mul_le_mul_of_nonneg_left (hmax k hk) (hA j k)
  rw [hrep i, hi',hdeg i] at hb1
  rw [hrep j, hj',hdeg j] at hb2
  have h1 : x j*x i ≤ l := by
    apply le_of_mul_le_mul_right _ (hx i)
    simpa [pow_two,mul_assoc] using hb1
  have h2 : u ≤ x i*x j := by
    apply le_of_mul_le_mul_right _ (hx j)
    simpa [pow_two,mul_assoc] using hb2
  exact le_antisymm hlu (by linarith [mul_comm (x i) (x j)])
theorem one_ratio_classifies (A : Matrix V V ℝ) (x : V → ℝ) (rho : ℝ)
    (hA : ∀ i j, 0 ≤ A i j) (hx : ∀ i, 0 < x i)
    (hdeg : ∀ i, degree A i=x i^2)
    (hc : SupportConnected A)
    (he : ∀ i, act A x i=rho*x i) :
    ∃ l u : ℝ, 0 < l ∧ l ≤ u ∧ rho=l*u ∧
      (∀ i, x i=l ∨ x i=u) ∧
      (∀ i j, 0 < A i j → (x i=l → x j=u) ∧ (x i=u → x j=l)) := by
  classical
  obtain ⟨il,_,hl⟩ := exists_min_image (univ : Finset V) x univ_nonempty
  obtain ⟨iu,_,hu⟩ := exists_max_image (univ : Finset V) x univ_nonempty
  let l := x il
  let u := x iu
  have hbo : ∀ i, l ≤ x i ∧ x i ≤ u := fun i => ⟨hl i (mem_univ _),hu i (mem_univ _)⟩
  have hh : ∀ i, l*degree A i ≤ act A x i ∧ act A x i ≤ u*degree A i :=
    fun i => bounds_sum (A i) x l u (hA i) (fun j _ => hbo j)
  have h1 : rho ≤ l*u := by
    have h := (hh il).2
    rw [hdeg il,he il] at h
    apply le_of_mul_le_mul_right _ (hx il)
    dsimp [l,u]
    simpa [pow_two,mul_assoc,mul_comm,mul_left_comm] using h
  have h2 : l*u ≤ rho := by
    have h := (hh iu).1
    rw [hdeg iu,he iu] at h
    apply le_of_mul_le_mul_right _ (hx iu)
    simpa [l,u,pow_two,mul_assoc] using h
  have hρ := le_antisymm h1 h2
  have hflip : ∀ i j, 0 < A i j → (x i=l → x j=u) ∧ (x i=u → x j=l) := by
    intro i j hij
    constructor
    · intro hi
      apply upper_eq (A i) x u (hA i) (fun k _ => (hbo k).2) _ j hij
      change act A x i = u*degree A i
      rw [he i,hdeg i,hi,hρ]
      ring
    · intro hi
      apply lower_eq (A i) x l (hA i) (fun k _ => (hbo k).1) _ j hij
      change act A x i = l*degree A i
      rw [he i,hdeg i,hi,hρ]
      ring
  refine ⟨l,u,hx il,(hbo il).2,hρ,?_,hflip⟩
  exact closed_all A hc (fun i => x i=l ∨ x i=u) il (Or.inl rfl)
    (fun i j hi hij => hi.elim (fun h => Or.inr ((hflip i j hij).1 h)) (fun h => Or.inl ((hflip i j hij).2 h)))

/-- Actual finite matrix A² sqrt(d) eigenvector theorem. No PF or symmetry
    is needed beyond strong connectivity of the positive support. -/
theorem square_degree_classification (A : Matrix V V ℝ) (e : ℝ)
    (hA : ∀ i j, 0 ≤ A i j) (hd : ∀ i, 0 < degree A i)
    (hc : SupportConnected A)
    (he : ∀ i, act A (act A (fun j => Real.sqrt (degree A j))) i =
       e*Real.sqrt (degree A i)) :
    ∃ l u rho : ℝ, 0 < l ∧ l ≤ u ∧ rho=l*u ∧
      (∀ i, act A (fun j => Real.sqrt (degree A j)) i=rho*Real.sqrt (degree A i)) ∧
      (∀ i, degree A i=l^2 ∨ degree A i=u^2) ∧
      (∀ i j, 0 < A i j → ((degree A i=l^2 → degree A j=u^2) ∧
        (degree A i=u^2 → degree A j=l^2))) := by
  let x := fun i => Real.sqrt (degree A i)
  have hx : ∀ i, 0 < x i := fun i => Real.sqrt_pos.mpr (hd i)
  have hdeg : ∀ i, degree A i=x i^2 := fun i => (Real.sq_sqrt (hd i).le).symm
  obtain ⟨a,b,ha,hab,hla,hlb,hall,hflip⟩ := ratio_alternates A x e hA hd hx hc he
  have hab' := degree_ratio_collapse A x a b hA hx hdeg hab hla hlb hflip
  have hact : ∀ i, act A x i=a*x i := by
    intro i
    have h : act A x i/x i=a := (hall i).elim id (fun h => h.trans hab'.symm)
    exact (div_eq_iff (hx i).ne').mp h
  obtain ⟨l,u,hl,hlu,hρ,hvals,hflip'⟩ := one_ratio_classifies A x a hA hx hdeg hc hact
  refine ⟨l,u,a,hl,hlu,hρ,hact,?_,?_⟩
  · intro i
    rw [hdeg i]
    exact (hvals i).elim (fun h => Or.inl (by rw [h])) (fun h => Or.inr (by rw [h]))
  · intro i j hij
    rw [hdeg i,hdeg j]
    constructor
    · intro hi
      have hi' : x i=l := by nlinarith [hx i,hl]
      rw [(hflip' i j hij).1 hi']
    · intro hi
      have hi' : x i=u := by nlinarith [hx i,hl,hlu]
      rw [(hflip' i j hij).2 hi']

noncomputable def normalizedAdj (A : Matrix V V ℝ) : Matrix V V ℝ :=
  fun i j => A i j/(Real.sqrt (degree A i)*Real.sqrt (degree A j))

theorem actual_mulVec (A : Matrix V V ℝ) (x : V → ℝ) :
    act A x = A.mulVec x := by
  funext i
  rfl

theorem from_degree_pattern (A : Matrix V V ℝ) (l u : ℝ)
    (hA : ∀ i j, 0 ≤ A i j) (hd : ∀ i, 0 < degree A i)
    (hl : 0 < l) (hlu : l ≤ u)
    (hvals : ∀ i, degree A i=l^2 ∨ degree A i=u^2)
    (hedge : ∀ i j, 0 < A i j → ((degree A i=l^2 → degree A j=u^2) ∧
        (degree A i=u^2 → degree A j=l^2))) :
    A = (l*u) • normalizedAdj A := by
  have hu : 0 < u := lt_of_lt_of_le hl hlu
  ext i j
  simp only [normalizedAdj, Matrix.smul_apply, smul_eq_mul]
  rcases (hA i j).eq_or_lt with h | h
  · simp [← h]
  · have hab : Real.sqrt (degree A i)*Real.sqrt (degree A j) = l*u := by
      rcases hvals i with hh | hh
      · rw [hh, (hedge i j h).1 hh, Real.sqrt_sq hl.le, Real.sqrt_sq hu.le]
      · rw [hh, (hedge i j h).2 hh, Real.sqrt_sq hu.le, Real.sqrt_sq hl.le,mul_comm]
    rw [hab]
    field_simp [hl.ne',hu.ne']

theorem normalizedAdj_mulVec (A : Matrix V V ℝ) (hd : ∀ i, 0 < degree A i) :
    (normalizedAdj A).mulVec (fun j => Real.sqrt (degree A j)) =
      fun j => Real.sqrt (degree A j) := by
  funext i
  simp only [← actual_mulVec, act, normalizedAdj]
  have h : ∑ j, A i j / (Real.sqrt (degree A i)*Real.sqrt (degree A j)) *
      Real.sqrt (degree A j) = ∑ j,A i j/Real.sqrt (degree A i) := by
    apply sum_congr rfl
    intro j _
    field_simp [(Real.sqrt_pos.mpr (hd i)).ne',(Real.sqrt_pos.mpr (hd j)).ne']
  rw [h,← sum_div,← show degree A i=∑ j,A i j from rfl]
  apply (div_eq_iff (Real.sqrt_pos.mpr (hd i)).ne').mpr
  nlinarith [Real.sq_sqrt (hd i).le]

/-- Matrix-level statement of the square criterion and the structural
    normalized adjacency identity. -/
theorem square_matrix_theorem (A : Matrix V V ℝ) (e : ℝ)
    (hA : ∀ i j, 0 ≤ A i j) (hd : ∀ i, 0 < degree A i)
    (hc : SupportConnected A)
    (he : (A*A).mulVec (fun j => Real.sqrt (degree A j)) =
      fun j => e*Real.sqrt (degree A j)) :
    ∃ l u : ℝ, 0 < l ∧ l ≤ u ∧
      (∀ i, degree A i=l^2 ∨ degree A i=u^2) ∧
      (∀ i j, 0 < A i j → ((degree A i=l^2 → degree A j=u^2) ∧
        (degree A i=u^2 → degree A j=l^2))) ∧
      A = (l*u) • normalizedAdj A := by
  have he' : ∀ i, act A (act A (fun j => Real.sqrt (degree A j))) i =
       e*Real.sqrt (degree A i) := by
    intro i
    rw [actual_mulVec,actual_mulVec,Matrix.mulVec_mulVec,he]
  obtain ⟨l,u,rho,hl,hlu,_,_,hvals,hedge⟩ := square_degree_classification A e hA hd hc he'
  exact ⟨l,u,hl,hlu,hvals,hedge,from_degree_pattern A l u hA hd hl hlu hvals hedge⟩


noncomputable def normalizedLap [DecidableEq V] (A : Matrix V V ℝ) : Matrix V V ℝ :=
  1 - normalizedAdj A

theorem normalized_power [DecidableEq V] (A : Matrix V V ℝ) (c : ℝ)
    (h : A=c • normalizedAdj A) (r : ℕ) :
    A^r=c^r • (1-normalizedLap A)^r := by
  rw [normalizedLap, sub_sub_cancel]
  conv_lhs => rw [h,smul_pow]

theorem normalizedAdj_eigenpowers [DecidableEq V] (A : Matrix V V ℝ)
    (hd : ∀ i, 0 < degree A i) (r : ℕ) :
    ((normalizedAdj A)^r).mulVec (fun j => Real.sqrt (degree A j)) =
      fun j => Real.sqrt (degree A j) := by
  induction r with
  | zero => simp
  | succ r ih => rw [pow_succ, ← Matrix.mulVec_mulVec,normalizedAdj_mulVec A hd, ih]

theorem structural_eigenpowers [DecidableEq V] (A : Matrix V V ℝ)
    (hd : ∀ i, 0 < degree A i) (c : ℝ) (h : A=c • normalizedAdj A) (r : ℕ) :
    (A^r).mulVec (fun j => Real.sqrt (degree A j)) =
      fun j => c^r*Real.sqrt (degree A j) := by
  rw [show A^r=c^r • normalizedAdj A^r by conv_lhs => rw [h,smul_pow],Matrix.smul_mulVec,
    normalizedAdj_eigenpowers A hd r]
  rfl

end WeightedExtrema

#print axioms WeightedExtrema.act
#print axioms WeightedExtrema.degree
#print axioms WeightedExtrema.SupportConnected
#print axioms WeightedExtrema.closed_all
#print axioms WeightedExtrema.bounds_sum
#print axioms WeightedExtrema.upper_eq
#print axioms WeightedExtrema.lower_eq
#print axioms WeightedExtrema.act_pos
#print axioms WeightedExtrema.ratio_alternates
#print axioms WeightedExtrema.degree_ratio_collapse
#print axioms WeightedExtrema.one_ratio_classifies
#print axioms WeightedExtrema.square_degree_classification
#print axioms WeightedExtrema.normalizedAdj
#print axioms WeightedExtrema.actual_mulVec
#print axioms WeightedExtrema.from_degree_pattern
#print axioms WeightedExtrema.normalizedAdj_mulVec
#print axioms WeightedExtrema.square_matrix_theorem
#print axioms WeightedExtrema.normalizedLap
#print axioms WeightedExtrema.normalized_power
#print axioms WeightedExtrema.normalizedAdj_eigenpowers
#print axioms WeightedExtrema.structural_eigenpowers
