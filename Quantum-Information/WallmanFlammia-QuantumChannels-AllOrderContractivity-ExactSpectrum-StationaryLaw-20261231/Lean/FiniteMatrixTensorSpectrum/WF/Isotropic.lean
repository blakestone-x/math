import WF.Higher
open scoped BigOperators
open Matrix
namespace WF
noncomputable section
variable {ι Ω : Type*} [Fintype ι] [DecidableEq ι] [Fintype Ω]

def matrixMean (w : Ω→ℝ) (B : Ω→Matrix ι ι ℝ) : Matrix ι ι ℝ := ∑ o : Ω,w o•B o

omit [DecidableEq ι] in
theorem dot_mean_mulVec (w : Ω→ℝ) (B : Ω→Matrix ι ι ℝ) (x y : ι→ℝ) :
    dot x ((matrixMean w B).mulVec y)=∑ o,w o*dot x ((B o).mulVec y) := by
  unfold matrixMean
  rw [Matrix.sum_mulVec]
  simp only [Matrix.smul_mulVec]
  unfold dot
  simp only [Finset.sum_apply,Pi.smul_apply,smul_eq_mul,Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro o _
  apply Finset.sum_congr rfl
  intro i _
  ring

omit [DecidableEq ι] in
theorem sqnorm_mulVec (A : Matrix ι ι ℝ) (x : ι→ℝ) :
    sqnorm (A.mulVec x)=dot x ((Aᵀ*A).mulVec x) := by
  unfold sqnorm dot
  change (A*ᵥx) ⬝ᵥ (A*ᵥx)=x ⬝ᵥ ((Aᵀ*A)*ᵥx)
  calc
    _ = (x ᵥ* Aᵀ) ⬝ᵥ (A*ᵥx) := by rw [vecMul_transpose]
    _ = x ⬝ᵥ (Aᵀ*ᵥ(A*ᵥx)) := (dotProduct_mulVec x Aᵀ (A*ᵥx)).symm
    _ = _ := by rw [mulVec_mulVec]

def IsotropicLeft (w : Ω→ℝ) (A : Ω→Matrix ι ι ℝ) (u : ℝ) : Prop :=
  matrixMean w (fun o=>(A o)ᵀ*A o)=u•1

def IsotropicRight (w : Ω→ℝ) (A : Ω→Matrix ι ι ℝ) (u : ℝ) : Prop :=
  matrixMean w (fun o=>A o*(A o)ᵀ)=u•1

theorem isotropic_sqnorm (w : Ω→ℝ) (A : Ω→Matrix ι ι ℝ) {u : ℝ}
    (h : IsotropicLeft w A u) (x : ι→ℝ) :
    ∑ o,w o*sqnorm ((A o).mulVec x)=u*sqnorm x := by
  simp_rw [sqnorm_mulVec]
  rw [←dot_mean_mulVec,h,Matrix.smul_mulVec,Matrix.one_mulVec]
  unfold sqnorm dot
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  simp only [Pi.smul_apply,smul_eq_mul]
  ring

def actionMeanSq (m : ℕ) (w : Ω→ℝ) (A : Ω→Matrix ι ι ℝ) (x : ι→ℝ) : ℝ :=
  ∑ p : Index Ω m,wordWeight w p*sqnorm ((wordProduct A m p).mulVec x)

theorem exact_iid_sqnorm (w : Ω→ℝ) (A : Ω→Matrix ι ι ℝ) {u : ℝ}
    (h : IsotropicLeft w A u) (m : ℕ) (x : ι→ℝ) :
    actionMeanSq m w A x=u^m*sqnorm x := by
  induction m with
  | zero => simp [actionMeanSq,wordWeight,wordProduct]
  | succ m ih =>
    unfold actionMeanSq
    rw [sum_cons]
    simp_rw [wordWeight_cons,wordProduct_cons,←Matrix.mulVec_mulVec]
    rw [Finset.sum_comm]
    calc
      _ = ∑ p : Index Ω m,wordWeight w p*(∑ o : Ω,w o*sqnorm ((A o).mulVec ((wordProduct A m p).mulVec x))) := by
        apply Finset.sum_congr rfl
        intro p _
        rw [Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro o _
        ring
      _ = _ := by
        simp_rw [isotropic_sqnorm w A h,show ∀ p : Index Ω m,wordWeight w p*(u*sqnorm ((wordProduct A m p).mulVec x))=u*(wordWeight w p*sqnorm ((wordProduct A m p).mulVec x)) by intro p;ring]
        rw [←Finset.mul_sum]
        change u*actionMeanSq m w A x=u^(m+1)*sqnorm x
        rw [ih,pow_succ']
        ring

def basisVec (b : ι) : ι→ℝ := fun a=>if a=b then 1 else 0

theorem basisVec_sqnorm (b : ι) : sqnorm (basisVec b)=1 := by
  unfold sqnorm dot basisVec
  simp

theorem basisVec_mulVec (A : Matrix ι ι ℝ) (b : ι) (i : ι) :
    A.mulVec (basisVec b) i=A i b := by
  simp [Matrix.mulVec,dotProduct,basisVec]

theorem frobSq_columns (A : Matrix ι ι ℝ) : frobSq A=∑ b,sqnorm (A.mulVec (basisVec b)) := by
  unfold frobSq sqnorm dot
  rw [Finset.sum_comm]
  simp only [basisVec_mulVec,pow_two]

theorem exact_frob_expectation (w : Ω→ℝ) (A : Ω→Matrix ι ι ℝ) {u : ℝ}
    (h : IsotropicLeft w A u) (m : ℕ) :
    frobExpectation m w A=(Fintype.card ι:ℝ)*u^m := by
  unfold frobExpectation
  simp_rw [frobSq_columns,Finset.mul_sum]
  rw [Finset.sum_comm]
  change (∑ b : ι,actionMeanSq m w A (basisVec b))=_
  simp [exact_iid_sqnorm w A h,basisVec_sqnorm]

theorem tensor_delta_action (A : Matrix ι ι ℝ) (i : Index ι 2) :
    (tensor 2 A).mulVec delta i=(A*Aᵀ) (i 0) (i 1) := by
  unfold Matrix.mulVec dotProduct
  rw [sum_fin_two_equiv]
  simp [tensor,Fin.prod_univ_two,delta,finTwoArrowEquiv,piFinTwoEquiv,Matrix.mul_apply]

theorem delta_eigen (w : Ω→ℝ) (A : Ω→Matrix ι ι ℝ) {u : ℝ}
    (h : IsotropicRight w A u) :
    (tensorMean 2 w A).mulVec delta=u•delta := by
  funext i
  unfold tensorMean
  rw [Matrix.sum_mulVec]
  simp only [Finset.sum_apply,Matrix.smul_mulVec,Pi.smul_apply,smul_eq_mul,tensor_delta_action]
  have he := congrArg (fun M : Matrix ι ι ℝ=>M (i 0) (i 1)) h
  unfold IsotropicRight matrixMean at he
  simpa [delta,Matrix.one_apply,Matrix.smul_apply,smul_eq_mul,Matrix.sum_apply] using he

theorem exact_design_higher_bound (r m : ℕ) (hr : 2≤r) (w : Ω→ℝ) (A : Ω→Matrix ι ι ℝ)
    (hw : ∀ o,0≤w o) {u C : ℝ} (_hC : 0≤C)
    (hp : ∀ p : Index Ω m,OpBound (wordProduct A m p) C)
    (h : IsotropicLeft w A u) :
    OpBound ((tensorMean r w A)^m) (C^(r-2)*(Fintype.card ι:ℝ)*u^m) := by
  rw [←iid_tensor_power]
  have he := opBound_average Finset.univ (fun p : Index Ω m=>wordWeight w p)
    (fun p=>tensor r (wordProduct A m p)) (fun p=>C^(r-2)*frobSq (wordProduct A m p))
    (fun p _=>wordWeight_nonneg w hw p)
    (fun p _=>tensor_mixedBound (hp p) r hr)
  change OpBound (wordMean r m w A) _ at he
  have eq : (∑ p : Index Ω m,wordWeight w p*(C^(r-2)*frobSq (wordProduct A m p)))=
      C^(r-2)*frobExpectation m w A := by
    unfold frobExpectation
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl; intro p _; ring
  rw [eq,exact_frob_expectation w A h] at he
  simpa [mul_assoc] using he

end
end WF

#print axioms WF.matrixMean
#print axioms WF.dot_mean_mulVec
#print axioms WF.sqnorm_mulVec
#print axioms WF.IsotropicLeft
#print axioms WF.IsotropicRight
#print axioms WF.isotropic_sqnorm
#print axioms WF.actionMeanSq
#print axioms WF.exact_iid_sqnorm
#print axioms WF.basisVec
#print axioms WF.basisVec_sqnorm
#print axioms WF.basisVec_mulVec
#print axioms WF.frobSq_columns
#print axioms WF.exact_frob_expectation
#print axioms WF.tensor_delta_action
#print axioms WF.delta_eigen
#print axioms WF.exact_design_higher_bound
