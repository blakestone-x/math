import Mathlib.Tactic.Positivity
import Branch
open scoped BigOperators Matrix
namespace TE
open Matrix
variable {I J K : Type} [Fintype J] [DecidableEq J] [Fintype K] [DecidableEq K]

def aggregate (cl : J → K) (eps : J → ℤ) (x : J → ℤ) (k : K) : ℤ := ∑ j, if cl j=k then eps j*x j else 0

def duplicated (A : Matrix I K ℤ) (cl : J → K) (eps : J → ℤ) : Matrix I J ℤ := fun i j => eps j*A i (cl j)

omit [DecidableEq J] in
theorem aggregate_values (A : Matrix I K ℤ) (cl : J → K) (eps : J → ℤ) (x : J → ℤ) :
    duplicated A cl eps *ᵥ x = A *ᵥ aggregate cl eps x := by
  classical
  funext i
  unfold Matrix.mulVec dotProduct aggregate duplicated
  simp_rw [Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro j _
  have h : ∑ k : K, A i k * (if cl j = k then eps j*x j else 0) = A i (cl j)*(eps j*x j) := by
    simp_rw [mul_ite, mul_zero]
    exact Finset.sum_ite_eq_of_mem _ _ _ (Finset.mem_univ _)
  rw [h]; ring

def sectionVec (cl : J → K) (rep : K → J) (z : K → ℤ) : J → ℤ := fun j => if rep (cl j)=j then z (cl j) else 0

omit [Fintype K] in
theorem aggregate_surjective (cl : J → K) (rep : K → J) (eps : J → ℤ)
    (hrep : ∀ k, cl (rep k)=k) (heps : ∀ k, eps (rep k)=1) (z : K → ℤ) :
    aggregate cl eps (sectionVec cl rep z)=z := by
  funext k
  unfold aggregate
  rw [Finset.sum_eq_single (rep k)]
  · simp [sectionVec,hrep,heps]
  · intro j _ hj
    by_cases h : cl j=k
    · simp [h,sectionVec,Ne.symm hj]
    · simp [h]
  · simp

omit [DecidableEq J] in
theorem aggregate_objective (cl : J → K) (eps : J → ℤ) (c : K → ℤ) (x : J → ℤ) :
    ∑ j,(eps j*c (cl j))*x j = ∑ k,c k*aggregate cl eps x k := by
  let A : Matrix Unit K ℤ := fun _ k => c k
  exact congrFun (aggregate_values A cl eps x) ()

def kernelDir (cl : J → K) (rep : K → J) (eps : J → ℤ) (j : J) : J → ℤ :=
  fun i => (if i=j then 1 else 0) - (if i=rep (cl j) then eps j else 0)

omit [Fintype K] in
theorem aggregate_kernel (cl : J → K) (rep : K → J) (eps : J → ℤ)
    (hrep : ∀ k, cl (rep k)=k) (heps : ∀ k, eps (rep k)=1) (j : J) :
    aggregate cl eps (kernelDir cl rep eps j)=0 := by
  funext k
  unfold aggregate kernelDir
  have hsum : ∑ i : J, (if cl i=k then eps i*((if i=j then 1 else 0)-(if i=rep (cl j) then eps j else 0)) else 0) =
      (∑ i : J, if i=j then (if cl i=k then eps i else 0) else 0) -
        ∑ i : J, if i=rep (cl j) then (if cl i=k then eps i*eps j else 0) else 0 := by
    rw [←Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro i _
    split_ifs <;> ring
  rw [hsum]
  simp [hrep,heps]

omit [DecidableEq J] [Fintype K] in
theorem aggregate_add (cl : J → K) (eps : J → ℤ) (x y : J → ℤ) : aggregate cl eps (x+y)=aggregate cl eps x+aggregate cl eps y := by
  funext k
  unfold aggregate
  simp only [Pi.add_apply]
  rw [←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro j _
  split_ifs <;> simp [mul_add]

omit [DecidableEq J] [Fintype K] in
theorem aggregate_smul (cl : J → K) (eps : J → ℤ) (t : ℤ) (x : J → ℤ) : aggregate cl eps (t • x)=t • aggregate cl eps x := by
  funext k
  unfold aggregate
  change _ = t * _
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  split_ifs
  · simp; ring
  · simp

theorem duplicate_unbounded (A : Matrix I K ℤ) (cl : J → K) (rep : K → J) (eps : J → ℤ)
    (hrep : ∀ k, cl (rep k)=k) (heps : ∀ k, eps (rep k)=1) (c x : J → ℤ) (j : J)
    (hc : c j ≠ eps j*c (rep (cl j))) :
    ∀ bound : ℤ, ∃ y : J → ℤ, duplicated A cl eps *ᵥ y = duplicated A cl eps *ᵥ x ∧ bound < ∑ i,c i*y i := by
  intro bound
  let d := kernelDir cl rep eps j
  have hd : ∑ i,c i*d i = c j-eps j*c (rep (cl j)) := by
    unfold d kernelDir
    simp_rw [mul_sub,mul_ite,mul_zero]
    rw [Finset.sum_sub_distrib]
    simp; ring
  have hne : (∑ i,c i*d i) ≠ 0 := by rw [hd]; exact sub_ne_zero.mpr hc
  let q := ∑ i,c i*d i
  let t : ℤ := (|bound|+|∑ i,c i*x i|+1)*q
  refine ⟨x+t • d, ?_, ?_⟩
  · rw [aggregate_values,aggregate_values,aggregate_add,aggregate_smul,aggregate_kernel cl rep eps hrep heps j]
    simp
  · have he : ∑ i,c i*(x+t • d) i = (∑ i,c i*x i)+t*q := by
      simp only [Pi.add_apply,Pi.smul_apply,smul_eq_mul,mul_add]
      rw [Finset.sum_add_distrib,Finset.mul_sum]
      congr 1
      apply Finset.sum_congr rfl
      intro i _; ring
    rw [he]
    have hq : 1 ≤ q*q := by
      have hqne : q ≠ 0 := hne
      rcases lt_or_gt_of_ne hqne with h|h
      · have hq' : q ≤ -1 := by omega
        nlinarith [mul_nonneg (show 0 ≤ -q-1 by omega) (show 0 ≤ -q-1 by omega)]
      · have hq' : 1 ≤ q := by omega
        nlinarith [mul_nonneg (show 0 ≤ q-1 by omega) (show 0 ≤ q-1 by omega)]
    have hpos : 0 ≤ |bound|+|∑ i,c i*x i|+1 := by positivity
    have hmul := mul_le_mul_of_nonneg_right hq hpos
    have hB := le_abs_self bound
    have hX := neg_abs_le (∑ i,c i*x i)
    dsimp [t]
    nlinarith
end TE

#print axioms TE.aggregate
#print axioms TE.duplicated
#print axioms TE.aggregate_values
#print axioms TE.sectionVec
#print axioms TE.aggregate_surjective
#print axioms TE.aggregate_objective
#print axioms TE.kernelDir
#print axioms TE.aggregate_kernel
#print axioms TE.aggregate_add
#print axioms TE.aggregate_smul
#print axioms TE.duplicate_unbounded
