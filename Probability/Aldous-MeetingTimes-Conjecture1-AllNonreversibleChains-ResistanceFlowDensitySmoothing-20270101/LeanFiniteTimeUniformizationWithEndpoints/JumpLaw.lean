import Paths
open Matrix
open scoped BigOperators ENNReal Matrix.Norms.Operator
namespace AldousUniform
variable {V : Type*} [Fintype V] [DecidableEq V]
def kill (A : Matrix V V ℝ) (D : V→Prop) [DecidablePred D] : Matrix V V ℝ :=
  fun i j=>if i=j then A i j else if D i∨D j then 0 else A i j
def off (D : V→Prop) [DecidablePred D] (i : V) : ℝ := if D i then 0 else 1
theorem kill_action (A : Matrix V V ℝ) (D : V→Prop) [DecidablePred D] (f : V→ℝ)
    (hf : ∀ i,D i→f i=0) (i : V) :
    (kill A D*ᵥ f) i = if D i then 0 else (A*ᵥ f) i := by
  by_cases hi : D i
  · simp only [hi,if_true,Matrix.mulVec,dotProduct]
    apply Finset.sum_eq_zero
    intro j _
    by_cases hij : i=j
    · subst j; simp [kill,hf i hi]
    · simp [kill,hi,hij]
  · simp only [hi,if_false,Matrix.mulVec,dotProduct]
    apply Finset.sum_congr rfl
    intro j _
    by_cases hij : i=j
    · simp [kill,hij]
    · by_cases hj : D j <;> simp [kill,hij,hi,hj,hf j]
theorem discrete_surv_power (P : Matrix V V ℝ) (h : Stoch P) (D : V→Prop) [DecidablePred D] (n : ℕ) :
    discreteSurv P h D n=(kill P D)^n*ᵥ off D := by
  induction n with
  | zero =>
    ext i; simp [discreteSurv_initial,off]
  | succ n ih =>
    rw [pow_succ',← Matrix.mulVec_mulVec,← ih]
    ext i
    rw [kill_action _ _ _ (fun j hj=>discreteSurv_zero P h D n j hj),discreteSurv_succ]
    rfl
noncomputable def jump (A : Matrix V V ℝ) (L : ℝ) : Matrix V V ℝ := L⁻¹•A+1
theorem jump_stoch (A : Matrix V V ℝ) (L : ℝ) (hL : 0<L)
    (ha : ∀ i j,i≠j→0≤A i j) (hzero : ∀ i,∑j,A i j=0) (hd : ∀i,-A i i≤L) :
    Stoch (jump A L) := by
  refine ⟨?_,?_⟩
  · intro i j
    by_cases hij : i=j
    · subst j
      have h := mul_le_mul_of_nonneg_left (hd i) (inv_nonneg.mpr hL.le)
      have hh : L⁻¹*L=1 := inv_mul_cancel₀ hL.ne'
      simp [jump]; linarith
    · simp [jump,hij, mul_nonneg (inv_nonneg.mpr hL.le) (ha i j hij)]
  · intro i
    simp [jump,Matrix.one_apply,Finset.sum_add_distrib,←Finset.mul_sum,hzero]
omit [Fintype V] in
theorem kill_jump (A : Matrix V V ℝ) (L : ℝ) (D : V→Prop) [DecidablePred D] :
    kill (jump A L) D=jump (kill A D) L := by
  ext i j
  by_cases hij : i=j
  · subst j; simp [kill,jump]
  · by_cases h : D i∨D j <;> simp [kill,jump,hij,h]
end AldousUniform
#print axioms AldousUniform.kill
#print axioms AldousUniform.off
#print axioms AldousUniform.kill_action
#print axioms AldousUniform.discrete_surv_power
#print axioms AldousUniform.jump
#print axioms AldousUniform.jump_stoch
#print axioms AldousUniform.kill_jump
