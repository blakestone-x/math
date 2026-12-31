import WF.TensorNorm
open scoped BigOperators
open Matrix
namespace WF
noncomputable section
variable {ι Ω : Type*} [Fintype ι] [DecidableEq ι] [Fintype Ω]

def wordWeight (w : Ω→ℝ) {m : ℕ} (p : Index Ω m) : ℝ := ∏ k : Fin m,w (p k)

def wordProduct (A : Ω→Matrix ι ι ℝ) : (m : ℕ)→Index Ω m→Matrix ι ι ℝ
| 0,_ => 1
| m+1,p => A (p 0)*wordProduct A m (fun k=>p k.succ)

def tensorMean (r : ℕ) (w : Ω→ℝ) (A : Ω→Matrix ι ι ℝ) :
    Matrix (Index ι r) (Index ι r) ℝ := ∑ o : Ω,w o • tensor r (A o)

def wordMean (r m : ℕ) (w : Ω→ℝ) (A : Ω→Matrix ι ι ℝ) :
    Matrix (Index ι r) (Index ι r) ℝ := ∑ p : Index Ω m,wordWeight w p • tensor r (wordProduct A m p)

omit [Fintype Ω] in
theorem wordWeight_cons (w : Ω→ℝ) {m : ℕ} (o : Ω) (p : Index Ω m) :
    wordWeight w (Fin.cons o p)=w o*wordWeight w p := by
  simp [wordWeight,Fin.prod_univ_succ]

omit [Fintype Ω] in
theorem wordProduct_cons (A : Ω→Matrix ι ι ℝ) (m : ℕ) (o : Ω) (p : Index Ω m) :
    wordProduct A (m+1) (Fin.cons o p)=A o*wordProduct A m p := by
  simp [wordProduct,Fin.cons_succ]

omit [Fintype Ω] in
theorem wordWeight_nonneg (w : Ω→ℝ) (hw : ∀ o,0≤w o) {m : ℕ} (p : Index Ω m) :
    0≤wordWeight w p := Finset.prod_nonneg fun _ _=>hw _

theorem wordWeight_total (w : Ω→ℝ) (hw : ∑ o,w o=1) (m : ℕ) :
    ∑ p : Index Ω m,wordWeight w p=1 := by
  unfold wordWeight
  rw [←Fintype.prod_sum]
  simp [hw]

theorem iid_tensor_power (r m : ℕ) (w : Ω→ℝ) (A : Ω→Matrix ι ι ℝ) :
    wordMean r m w A=(tensorMean r w A)^m := by
  induction m with
  | zero =>
    unfold wordMean
    simp [wordWeight,wordProduct,tensor_one]
  | succ m ih =>
    rw [pow_succ',←ih]
    unfold wordMean tensorMean
    rw [sum_cons,Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro o _
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro p _
    rw [wordWeight_cons,wordProduct_cons,tensor_mul,smul_mul_smul]

def frobExpectation (m : ℕ) (w : Ω→ℝ) (A : Ω→Matrix ι ι ℝ) : ℝ :=
  ∑ p : Index Ω m,wordWeight w p*frobSq (wordProduct A m p)

theorem omega_pairing_mean (m : ℕ) (w : Ω→ℝ) (A : Ω→Matrix ι ι ℝ) :
    dot delta (((tensorMean 2 w A)^m).mulVec delta)=frobExpectation m w A := by
  rw [←iid_tensor_power]
  unfold wordMean frobExpectation
  rw [Matrix.sum_mulVec]
  simp only [Matrix.smul_mulVec]
  unfold dot
  simp only [Finset.sum_apply,Pi.smul_apply,smul_eq_mul,Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro p _
  rw [←omega_pairing (wordProduct A m p)]
  unfold dot
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  ring

theorem momentSq_bound (m : ℕ) (w : Ω→ℝ) (A : Ω→Matrix ι ι ℝ) {K : ℝ}
    (hK : OpBound ((tensorMean 2 w A)^m) K) :
    frobExpectation m w A≤(Fintype.card ι:ℝ)*K := by
  rw [←omega_pairing_mean]
  exact opBound_delta_pairing _ hK

end
end WF

#print axioms WF.wordWeight
#print axioms WF.wordProduct
#print axioms WF.tensorMean
#print axioms WF.wordMean
#print axioms WF.wordWeight_cons
#print axioms WF.wordProduct_cons
#print axioms WF.wordWeight_nonneg
#print axioms WF.wordWeight_total
#print axioms WF.iid_tensor_power
#print axioms WF.frobExpectation
#print axioms WF.omega_pairing_mean
#print axioms WF.momentSq_bound
