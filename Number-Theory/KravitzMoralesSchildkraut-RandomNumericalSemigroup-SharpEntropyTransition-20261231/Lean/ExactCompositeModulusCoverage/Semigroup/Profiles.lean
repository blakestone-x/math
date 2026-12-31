import Semigroup.Triangular
open scoped BigOperators
namespace SemigroupCover
set_option linter.unusedSectionVars false
variable {q : ℕ} [NeZero q] {I : Type*} [Fintype I] [DecidableEq I]

def residueSum (w : I→ℤ) (X : I→ZMod q) : ZMod q := ∑ i,(w i:ZMod q)*X i

abbrev SumFiber (w : I→ℤ) (r : ZMod q) :=
  {X : I→ZMod q // residueSum w X=r}

abbrev JointFiber (w v : I→ℤ) (r s : ZMod q) :=
  {X : I→ZMod q // residueSum w X=r ∧ residueSum v X=s}

abbrev Rest (i : I) := {j : I // j≠i}
abbrev Rest2 (i j : I) := {k : I // k≠i ∧ k≠j}

def sumRest (w : I→ℤ) (i : I) (X : Rest i→ZMod q) : ZMod q :=
  ∑ j,(w j.val:ZMod q)*X j

def sumRest2 (w : I→ℤ) (i j : I) (X : Rest2 i j→ZMod q) : ZMod q :=
  ∑ k,(w k.val:ZMod q)*X k

theorem sum_split (w : I→ℤ) (i : I) (X : I→ZMod q) :
    residueSum w X=(w i:ZMod q)*X i+sumRest w i (fun j=>X j.val) := by
  unfold residueSum sumRest
  have h := Finset.sum_erase_add Finset.univ (fun j=> (w j:ZMod q)*X j) (Finset.mem_univ i)
  rw [←h,add_comm]
  congr 1
  exact Finset.sum_subtype _ (by simp) _

theorem sum_split_two (w : I→ℤ) (i j : I) (hij : i≠j) (X : I→ZMod q) :
    residueSum w X=(w i:ZMod q)*X i+(w j:ZMod q)*X j+
      sumRest2 w i j (fun k=>X k.val) := by
  unfold residueSum sumRest2
  have h1 := Finset.sum_erase_add Finset.univ (fun k=> (w k:ZMod q)*X k) (Finset.mem_univ i)
  have h2 := Finset.sum_erase_add (Finset.univ.erase i) (fun k=> (w k:ZMod q)*X k)
    (by simpa using hij.symm : j∈Finset.univ.erase i)
  rw [←h1,←h2]
  have h3 : (∑ k∈(Finset.univ.erase i).erase j,(w k:ZMod q)*X k)=
      ∑ k : Rest2 i j,(w k.val:ZMod q)*X k.val :=
    Finset.sum_subtype _ (by intro k; simp [and_comm]) _
  rw [h3]
  abel

theorem card_rest (i : I) : Nat.card (Rest i)=Fintype.card I-1 := by
  classical
  rw [Nat.card_eq_fintype_card,Fintype.card_subtype]
  have he : (Finset.univ.filter (fun j : I=>j≠i))=Finset.univ.erase i := by ext j; simp
  rw [he,Finset.card_erase_of_mem (Finset.mem_univ _),Finset.card_univ]

theorem card_rest2 (i j : I) (hij : i≠j) : Nat.card (Rest2 i j)=Fintype.card I-2 := by
  classical
  rw [Nat.card_eq_fintype_card,Fintype.card_subtype]
  have he : (Finset.univ.filter (fun k : I=>k≠i∧k≠j))=(Finset.univ.erase i).erase j := by ext k; simp [and_comm]
  rw [he,Finset.card_erase_of_mem (by simpa using hij.symm),Finset.card_erase_of_mem (Finset.mem_univ _),Finset.card_univ]
  omega

theorem card_rest_functions (i : I) : Nat.card (Rest i→ZMod q)=q^(Fintype.card I-1) := by
  classical
  rw [Nat.card_pi]
  simp [Nat.card_zmod,←Nat.card_eq_fintype_card,card_rest]

theorem card_rest2_functions (i j : I) (hij : i≠j) :
    Nat.card (Rest2 i j→ZMod q)=q^(Fintype.card I-2) := by
  classical
  rw [Nat.card_pi]
  simp [Nat.card_zmod,←Nat.card_eq_fintype_card,card_rest2 i j hij]

def fillOne (i : I) (a : ZMod q) (X : Rest i→ZMod q) (j : I) : ZMod q :=
  if h : j=i then a else X ⟨j,h⟩

theorem fillOne_self (i : I) (a : ZMod q) (X : Rest i→ZMod q) : fillOne i a X i=a := by simp [fillOne]
theorem fillOne_rest (i : I) (a : ZMod q) (X : Rest i→ZMod q) (j : Rest i) :
    fillOne i a X j.val=X j := by simp [fillOne,j.property]

def marginalEquiv (w : I→ℤ) (i : I) (hi : w i=1) (r : ZMod q) :
    SumFiber w r≃(Rest i→ZMod q) where
  toFun X j:=X.val j.val
  invFun X:=⟨fillOne i (r-sumRest w i X) X,by
    rw [sum_split w i,fillOne_self,hi,Int.cast_one,one_mul]
    have hrest : (fun j : Rest i=>fillOne i (r-sumRest w i X) X j.val)=X :=
      funext (fillOne_rest i _ X)
    rw [hrest,sub_add_cancel]⟩
  left_inv X:=by
    apply Subtype.ext
    funext j
    change fillOne i (r-sumRest w i (fun j=>X.val j.val)) (fun j=>X.val j.val) j=X.val j
    by_cases h:j=i
    · subst j
      rw [fillOne_self]
      have hs := sum_split w i X.val
      rw [X.property,hi,Int.cast_one,one_mul] at hs
      exact (eq_sub_of_add_eq hs.symm).symm
    · simp [fillOne,h]
  right_inv X:=funext (fillOne_rest i _ X)

theorem marginal_uniform_count (w : I→ℤ) (i : I) (hi : w i=1) (r : ZMod q) :
    Nat.card (SumFiber w r)=q^(Fintype.card I-1) :=
  (Nat.card_congr (marginalEquiv w i hi r)).trans (card_rest_functions i)

def fillTwo (i j : I) (a b : ZMod q) (X : Rest2 i j→ZMod q) (k : I) : ZMod q :=
  if hi:k=i then a else if hj:k=j then b else X ⟨k,hi,hj⟩

theorem fillTwo_i (i j : I) (a b : ZMod q) (X : Rest2 i j→ZMod q) :
    fillTwo i j a b X i=a := by simp [fillTwo]
theorem fillTwo_j (i j : I) (hij : i≠j) (a b : ZMod q) (X : Rest2 i j→ZMod q) :
    fillTwo i j a b X j=b := by simp [fillTwo,hij.symm]
theorem fillTwo_rest (i j : I) (a b : ZMod q) (X : Rest2 i j→ZMod q) (k : Rest2 i j) :
    fillTwo i j a b X k.val=X k := by simp [fillTwo,k.property.1,k.property.2]

theorem joint_det_bound (w v : I→ℤ) (i j : I) (hij : i≠j)
    (hD : w i*v j-w j*v i≠0) (r s : ZMod q) :
    Nat.card (JointFiber w v r s) ≤ q^(Fintype.card I-2)*(w i*v j-w j*v i).natAbs := by
  classical
  let R := Rest2 i j→ZMod q
  let P : R→Type := fun X=>
    pairFiber (w i) (w j) (v i) (v j) (r-sumRest2 w i j X) (s-sumRest2 v i j X)
  let f : JointFiber w v r s→Sigma P := fun X=>
    ⟨fun k=>X.val k.val,⟨(X.val i,X.val j),by
      constructor
      · have he := sum_split_two w i j hij X.val
        rw [X.property.1] at he
        exact eq_sub_of_add_eq he.symm
      · have he := sum_split_two v i j hij X.val
        rw [X.property.2] at he
        exact eq_sub_of_add_eq he.symm⟩⟩
  have hf : Function.Injective f := by
    intro X Y he
    apply Subtype.ext
    funext k
    by_cases hi:k=i
    · subst k; exact congrArg (fun p : Sigma P=>p.2.val.1) he
    · by_cases hj:k=j
      · subst k; exact congrArg (fun p : Sigma P=>p.2.val.2) he
      · exact congrArg (fun p : Sigma P=>p.1 ⟨k,hi,hj⟩) he
  letI : Fintype R := Fintype.ofFinite R
  calc _≤Nat.card (Sigma P):=Nat.card_le_card_of_injective f hf
    _=∑ X : R,Nat.card (P X):=Nat.card_sigma
    _≤∑ _ : R,(w i*v j-w j*v i).natAbs := Finset.sum_le_sum (fun X _=>pair_fiber_det_bound _ _ _ _ hD _ _)
    _=Nat.card R*(w i*v j-w j*v i).natAbs := by simp [Nat.card_eq_fintype_card]
    _=_:=by rw [card_rest2_functions i j hij]

end SemigroupCover

#print axioms SemigroupCover.residueSum
#print axioms SemigroupCover.SumFiber
#print axioms SemigroupCover.JointFiber
#print axioms SemigroupCover.Rest
#print axioms SemigroupCover.Rest2
#print axioms SemigroupCover.sumRest
#print axioms SemigroupCover.sumRest2
#print axioms SemigroupCover.sum_split
#print axioms SemigroupCover.sum_split_two
#print axioms SemigroupCover.card_rest
#print axioms SemigroupCover.card_rest2
#print axioms SemigroupCover.card_rest_functions
#print axioms SemigroupCover.card_rest2_functions
#print axioms SemigroupCover.fillOne
#print axioms SemigroupCover.fillOne_self
#print axioms SemigroupCover.fillOne_rest
#print axioms SemigroupCover.marginalEquiv
#print axioms SemigroupCover.marginal_uniform_count
#print axioms SemigroupCover.fillTwo
#print axioms SemigroupCover.fillTwo_i
#print axioms SemigroupCover.fillTwo_j
#print axioms SemigroupCover.fillTwo_rest
#print axioms SemigroupCover.joint_det_bound
