import Semigroup.Profiles
open scoped BigOperators
namespace SemigroupCover
set_option linter.unusedSectionVars false
variable {q : ℕ} [NeZero q] {I : Type*} [Fintype I] [DecidableEq I]

def goodJointEquiv (w v : I→ℤ) (i j : I) (hij : i≠j)
    (hwi : w i=1) (hwj : w j=0) (hvi : v i=0) (hvj : v j=1) (r s : ZMod q) :
    JointFiber w v r s≃(Rest2 i j→ZMod q) where
  toFun X k:=X.val k.val
  invFun X:=⟨fillTwo i j (r-sumRest2 w i j X) (s-sumRest2 v i j X) X,by
    have hrest : (fun k : Rest2 i j=>fillTwo i j (r-sumRest2 w i j X) (s-sumRest2 v i j X) X k.val)=X :=
      funext (fillTwo_rest i j _ _ X)
    constructor
    · rw [sum_split_two w i j hij,fillTwo_i,fillTwo_j i j hij,hrest,hwi,hwj]
      simp
    · rw [sum_split_two v i j hij,fillTwo_i,fillTwo_j i j hij,hrest,hvi,hvj]
      simp⟩
  left_inv X:=by
    apply Subtype.ext
    funext k
    let R : Rest2 i j→ZMod q := fun k=>X.val k.val
    change fillTwo i j (r-sumRest2 w i j R) (s-sumRest2 v i j R) R k=X.val k
    by_cases hi:k=i
    · subst k
      rw [fillTwo_i]
      have he := sum_split_two w i j hij X.val
      rw [X.property.1,hwi,hwj] at he
      simp at he
      exact (eq_sub_of_add_eq he.symm).symm
    · by_cases hj:k=j
      · subst k
        rw [fillTwo_j i j hij]
        have he := sum_split_two v i j hij X.val
        rw [X.property.2,hvi,hvj] at he
        simp at he
        exact (eq_sub_of_add_eq he.symm).symm
      · simp [fillTwo,hi,hj,R]
  right_inv X:=funext (fillTwo_rest i j _ _ X)

theorem good_pair_uniform (w v : I→ℤ) (i j : I) (hij : i≠j)
    (hwi : w i=1) (hwj : w j=0) (hvi : v i=0) (hvj : v j=1) (r s : ZMod q) :
    Nat.card (JointFiber w v r s)=q^(Fintype.card I-2) :=
  (Nat.card_congr (goodJointEquiv w v i j hij hwi hwj hvi hvj r s)).trans
    (card_rest2_functions i j hij)

theorem distinct_fixed_sum_minor (w v : I→ℤ) (hneq : w≠v)
    (hsum : ∑ i,w i=∑ i,v i) (hpos : 0<∑ i,w i) (hunit : ∃ i,w i=1) :
    ∃ i j,i≠j ∧ w i*v j-w j*v i≠0 := by
  obtain ⟨i,hi⟩:=hunit
  by_contra! hn
  have hscale (j : I) : v j=w j*v i := by
    by_cases h : i=j
    · subst j; rw [hi,one_mul]
    · have he := hn i j h
      rw [hi,one_mul] at he
      exact sub_eq_zero.mp he
  have he : (∑ j,w j)*v i=∑ j,w j := by
    rw [Finset.sum_mul,hsum]
    exact Finset.sum_congr rfl (fun j _=>(hscale j).symm)
  have hv : v i=1 := by
    apply mul_left_cancel₀ (ne_of_gt hpos)
    simpa using he
  exact hneq (funext (fun j=>by rw [hscale j,hv,mul_one]))

theorem bounded_minor (w v : I→ℤ) (M : ℕ)
    (hw : ∀ i,0≤w i ∧ w i≤M) (hv : ∀ i,0≤v i ∧ v i≤M) (i j : I) :
    (w i*v j-w j*v i).natAbs ≤ M*M := by
  have h1 : 0≤w i*v j := mul_nonneg (hw i).1 (hv j).1
  have h2 : 0≤w j*v i := mul_nonneg (hw j).1 (hv i).1
  have h3 : w i*v j≤(M:ℤ)*M := mul_le_mul (hw i).2 (hv j).2 (hv j).1 (by positivity)
  have h4 : w j*v i≤(M:ℤ)*M := mul_le_mul (hw j).2 (hv i).2 (hv i).1 (by positivity)
  have h : |w i*v j-w j*v i|≤(M:ℤ)*M := abs_le.mpr ⟨by linarith,by linarith⟩
  have he : ((w i*v j-w j*v i).natAbs : ℤ)=|w i*v j-w j*v i| := Int.natCast_natAbs _
  rw [←he] at h
  exact_mod_cast h

theorem distinct_profile_joint_bound (w v : I→ℤ) (M : ℕ) (hneq : w≠v)
    (hsum : ∑ i,w i=∑ i,v i) (hpos : 0<∑ i,w i) (hunit : ∃ i,w i=1)
    (hw : ∀ i,0≤w i ∧ w i≤M) (hv : ∀ i,0≤v i ∧ v i≤M) (r s : ZMod q) :
    Nat.card (JointFiber w v r s) ≤ q^(Fintype.card I-2)*(M*M) := by
  obtain ⟨i,j,hij,hdet⟩ := distinct_fixed_sum_minor w v hneq hsum hpos hunit
  exact (joint_det_bound w v i j hij hdet r s).trans (Nat.mul_le_mul_left _ (bounded_minor w v M hw hv i j))

end SemigroupCover

#print axioms SemigroupCover.goodJointEquiv
#print axioms SemigroupCover.good_pair_uniform
#print axioms SemigroupCover.distinct_fixed_sum_minor
#print axioms SemigroupCover.bounded_minor
#print axioms SemigroupCover.distinct_profile_joint_bound
