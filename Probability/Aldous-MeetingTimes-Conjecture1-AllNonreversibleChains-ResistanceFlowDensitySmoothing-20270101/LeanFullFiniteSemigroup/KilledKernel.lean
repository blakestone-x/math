import ProductKernel
namespace AldousSemigroup
open scoped BigOperators Matrix.Norms.Operator
open NormedSpace
variable {V : Type*} [Fintype V] [DecidableEq V]

def killedMatrix (A : Matrix V V ℝ) (D : V→Prop) [DecidablePred D] : Matrix V V ℝ :=
  fun i j=>if i=j then A i j else if D i∨D j then 0 else A i j

omit [Fintype V] in
theorem killed_metzler (A : Matrix V V ℝ) (D : V→Prop) [DecidablePred D] (h : metzler A) :
    metzler (killedMatrix A D) := by
  intro i j hij
  unfold killedMatrix
  simp only [hij,if_false]
  split_ifs <;> simp [h i j hij]

omit [Fintype V] in
theorem killed_entryLE (A : Matrix V V ℝ) (D : V→Prop) [DecidablePred D] (h : metzler A) :
    entryLE (killedMatrix A D) A := by
  intro i j
  unfold killedMatrix
  split_ifs with h1 h2 <;> simp_all [h i j]

omit [Fintype V] in
theorem killed_row (A : Matrix V V ℝ) (D : V→Prop) [DecidablePred D] (i j : V)
    (hi : D i) (hij : i≠j) : killedMatrix A D i j=0 := by simp [killedMatrix,hi,hij]

theorem isolated_pow_row (A : Matrix V V ℝ) (i : V) (h : ∀j,j≠i→A i j=0)
    (n : ℕ) (j : V) (hj : j≠i) : (A^n) i j=0 := by
  induction n generalizing j with
  | zero => simp [Ne.symm hj]
  | succ n ih =>
    rw [pow_succ,Matrix.mul_apply]
    apply Finset.sum_eq_zero
    intro k _
    by_cases hk : k=i
    · subst k; simp [h j hj]
    · simp [ih k hk]

theorem isolated_exp_row (A : Matrix V V ℝ) (i : V) (h : ∀j,j≠i→A i j=0)
    (j : V) (hj : j≠i) : exp A i j=0 := by
  rw [exp_entries]
  simp [isolated_pow_row A i h _ j hj]

theorem killed_kernel_row (A : Matrix V V ℝ) (D : V→Prop) [DecidablePred D]
    (t : ℝ) (i j : V) (hi : D i) (hij : j≠i) : kernel (killedMatrix A D) t i j=0 := by
  unfold kernel
  apply isolated_exp_row _ i _ j hij
  intro k hk
  simp [Matrix.smul_apply,killed_row A D i k hi (Ne.symm hk)]

def indicatorOff (D : V→Prop) [DecidablePred D] (i : V) : ℝ := if D i then 0 else 1

noncomputable def survival (A : Matrix V V ℝ) (D : V→Prop) [DecidablePred D] (t : ℝ) (i : V) : ℝ :=
  ∑j,kernel (killedMatrix A D) t i j*indicatorOff D j

omit [Fintype V] [DecidableEq V] in
theorem indicator_bounds (D : V→Prop) [DecidablePred D] (i : V) :
    0 ≤ indicatorOff D i ∧ indicatorOff D i ≤ 1 := by unfold indicatorOff; split_ifs <;> norm_num

theorem survival_zero_diag (A : Matrix V V ℝ) (D : V→Prop) [DecidablePred D]
    (t : ℝ) (i : V) (hi : D i) : survival A D t i=0 := by
  unfold survival
  apply Finset.sum_eq_zero
  intro j _
  by_cases H : j=i
  · subst j; simp [indicatorOff,hi]
  · simp [killed_kernel_row A D t i j hi H]

theorem survival_initial (A : Matrix V V ℝ) (D : V→Prop) [DecidablePred D] (i : V) :
    survival A D 0 i=indicatorOff D i := by
  simp [survival,kernel_zero,Matrix.one_apply]

theorem survival_nonneg (A : Matrix V V ℝ) (D : V→Prop) [DecidablePred D]
    (h : metzler A) (t : ℝ) (ht : 0≤t) (i : V) : 0≤survival A D t i := by
  unfold survival
  exact Finset.sum_nonneg fun j _=>mul_nonneg
    (kernel_nonneg _ (killed_metzler A D h) t ht i j) (indicator_bounds D j).1

theorem survival_le_one (A : Matrix V V ℝ) (D : V→Prop) [DecidablePred D]
    (h : metzler A) (hzero : ∀i,rowMass A i=0) (t : ℝ) (ht : 0≤t) (i : V) :
    survival A D t i≤1 := by
  have H:=kernel_mono (killedMatrix A D) A (killed_metzler A D h) (killed_entryLE A D h) t ht
  unfold survival
  calc
    _ ≤ ∑j,kernel A t i j := Finset.sum_le_sum fun j _=>by
      have H' := mul_le_mul (H i j) (indicator_bounds D j).2 (indicator_bounds D j).1
        (kernel_nonneg A h t ht i j)
      simpa using H'
    _ = 1 := (kernel_stochastic A h hzero t ht).2 i

theorem survival_add (A : Matrix V V ℝ) (D : V→Prop) [DecidablePred D] (b s : ℝ) (i : V) :
    survival A D (b+s) i=∑j,kernel (killedMatrix A D) b i j*survival A D s j := by
  unfold survival
  rw [kernel_add]
  simp_rw [Matrix.mul_apply,Finset.sum_mul,Finset.mul_sum]
  rw [Finset.sum_comm]
  simp_rw [mul_assoc]

theorem survival_markov_bound (A : Matrix V V ℝ) (D : V→Prop) [DecidablePred D]
    (h : metzler A) (b s : ℝ) (hb : 0≤b) (hs : 0≤s) (i : V) :
    survival A D (b+s) i≤∑j,kernel A b i j*survival A D s j := by
  rw [survival_add]
  apply Finset.sum_le_sum
  intro j _
  exact mul_le_mul_of_nonneg_right
    (kernel_mono (killedMatrix A D) A (killed_metzler A D h) (killed_entryLE A D h) b hb i j)
    (survival_nonneg A D h s hs j)

theorem survival_derivative (A : Matrix V V ℝ) (D : V→Prop) [DecidablePred D]
    (t : ℝ) (i : V) :
    HasDerivAt (fun u=>survival A D u i)
      (∑j,killedMatrix A D i j*survival A D t j) t := by
  have H:=HasDerivAt.fun_sum (u:=(Finset.univ : Finset V))
    (fun j _ => (kernel_entry_deriv_left (killedMatrix A D) t i j).mul_const (indicatorOff D j))
  convert H using 1
  unfold survival
  simp_rw [Matrix.mul_apply,Finset.sum_mul,Finset.mul_sum]
  rw [Finset.sum_comm]
  simp_rw [mul_assoc]

theorem killed_action (A : Matrix V V ℝ) (D : V→Prop) [DecidablePred D] (f : V→ℝ)
    (hf : ∀i,D i→f i=0) (i : V) :
    ∑j,killedMatrix A D i j*f j=if D i then 0 else ∑j,A i j*f j := by
  by_cases hi : D i
  · simp only [hi,if_true]
    apply Finset.sum_eq_zero
    intro j _
    by_cases hij : i=j
    · subst j; simp [hf i hi]
    · simp [killed_row A D i j hi hij]
  · simp only [hi,if_false]
    apply Finset.sum_congr rfl
    intro j _
    unfold killedMatrix
    split_ifs with hij hj
    · rfl
    · have hj' : D j := hj.resolve_left hi
      simp [hf j hj']
    · rfl

end AldousSemigroup

#print axioms AldousSemigroup.killed_metzler
#print axioms AldousSemigroup.killed_entryLE
#print axioms AldousSemigroup.killed_row
#print axioms AldousSemigroup.isolated_pow_row
#print axioms AldousSemigroup.isolated_exp_row
#print axioms AldousSemigroup.killed_kernel_row
#print axioms AldousSemigroup.indicator_bounds
#print axioms AldousSemigroup.survival_zero_diag
#print axioms AldousSemigroup.survival_initial
#print axioms AldousSemigroup.survival_nonneg
#print axioms AldousSemigroup.survival_le_one
#print axioms AldousSemigroup.survival_add
#print axioms AldousSemigroup.survival_markov_bound
#print axioms AldousSemigroup.survival_derivative
#print axioms AldousSemigroup.killed_action
