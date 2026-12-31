import WF.Norm
open scoped BigOperators
open Matrix
namespace WF
noncomputable section
variable {ι : Type*} [Fintype ι]

theorem sum_cons {R : Type*} [AddCommMonoid R] {r : ℕ} (f : Index ι (r+1)→R) :
    (∑ i,f i)=∑ a : ι,∑ j : Index ι r,f (Fin.cons a j) := by
  let e := Fin.consEquiv (fun _ : Fin (r+1)=>ι)
  calc
    _ = ∑ p : ι×Index ι r,f (e p) := Fintype.sum_equiv e.symm f _ (fun i=>congrArg f (e.apply_symm_apply i).symm)
    _ = _ := Fintype.sum_prod_type _

def slice {r : ℕ} (v : Index ι (r+1)→ℝ) (a : ι) : Index ι r→ℝ := fun j=>v (Fin.cons a j)

theorem sqnorm_slice {r : ℕ} (v : Index ι (r+1)→ℝ) : sqnorm v=∑ a : ι,sqnorm (slice v a) := by
  unfold sqnorm dot slice
  exact sum_cons _

theorem tensor_mulVec_slice (r : ℕ) (A : Matrix ι ι ℝ) (v : Index ι (r+1)→ℝ) (a : ι) (i : Index ι r) :
    (tensor (r+1) A).mulVec v (Fin.cons a i)=
      A.mulVec (fun b=>(tensor r A).mulVec (slice v b) i) a := by
  unfold Matrix.mulVec dotProduct tensor slice
  rw [sum_cons]
  simp only [Fin.prod_univ_succ,Fin.cons_zero,Fin.cons_succ]
  apply Finset.sum_congr rfl
  intro b _
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  ring

theorem tensor_opBound {A : Matrix ι ι ℝ} {C : ℝ} (hA : OpBound A C) (r : ℕ) :
    OpBound (tensor r A) (C^r) := by
  induction r with
  | zero =>
    classical
    have he : tensor 0 A=(1 : Matrix (Index ι 0) (Index ι 0) ℝ) := by
      ext i j
      have hij : i=j := Subsingleton.elim _ _
      subst j
      simp [tensor]
    rw [he,pow_zero]
    exact ⟨by norm_num,fun x=>by simp⟩
  | succ r ih =>
    rw [opBound_iff_sq _ _ (pow_nonneg hA.1 _)]
    intro v
    set B := tensor r A
    let z (b : ι) (i : Index ι r) := B.mulVec (slice v b) i
    have hA' := (opBound_iff_sq _ _ hA.1).mp hA
    have hB' := (opBound_iff_sq _ _ (pow_nonneg hA.1 _)).mp ih
    calc
      sqnorm ((tensor (r+1) A).mulVec v) = ∑ a : ι,∑ i : Index ι r,(A.mulVec (fun b=>z b i) a)^2 := by
        unfold sqnorm dot
        rw [sum_cons]
        apply Finset.sum_congr rfl
        intro a _
        apply Finset.sum_congr rfl
        intro i _
        rw [tensor_mulVec_slice]
        simp [B,z,pow_two]
      _ = ∑ i : Index ι r,sqnorm (A.mulVec (fun b=>z b i)) := by
        rw [Finset.sum_comm]
        simp [sqnorm,dot,pow_two]
      _ ≤ ∑ i : Index ι r,C^2*sqnorm (fun b=>z b i) := Finset.sum_le_sum fun i _=>hA' _
      _ = C^2*(∑ b : ι,sqnorm (B.mulVec (slice v b))) := by
        rw [←Finset.mul_sum]
        congr 1
        unfold sqnorm dot
        rw [Finset.sum_comm]
      _ ≤ C^2*(∑ b : ι,(C^r)^2*sqnorm (slice v b)) :=
        mul_le_mul_of_nonneg_left (Finset.sum_le_sum fun b _=>hB' _) (sq_nonneg C)
      _ = (C^(r+1))^2*sqnorm v := by
        rw [←Finset.mul_sum,←sqnorm_slice,pow_succ]
        ring

end
end WF

#print axioms WF.sum_cons
#print axioms WF.slice
#print axioms WF.sqnorm_slice
#print axioms WF.tensor_mulVec_slice
#print axioms WF.tensor_opBound
