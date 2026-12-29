import Tensor
namespace QRAC
open Matrix
open scoped MatrixOrder ComplexOrder Kronecker BigOperators
variable {n m I J : Type*} [Fintype n] [Fintype m] [DecidableEq n] [DecidableEq m]
  [Fintype I] [Fintype J] [DecidableEq I] [DecidableEq J]

def splitWord : Word (I⊕J)≃(Word I×Word J) where
  toFun x := (fun i=>x (Sum.inl i),fun j=>x (Sum.inr j))
  invFun x := Sum.elim x.1 x.2
  left_inv x := by funext i; cases i <;> rfl
  right_inv x := rfl

noncomputable def tensorCode (A : Code n I) (B : Code m J) : Code (n×m) (I⊕J) where
  state x := tensorDensity (A.state (fun i=>x (Sum.inl i))) (B.state (fun j=>x (Sum.inr j)))
  bitPOVM := Sum.elim (fun i=>tensorLeftPOVM (m:=m) (A.bitPOVM i))
    (fun j=>tensorRightPOVM (n:=n) (B.bitPOVM j))

omit [Fintype I] [Fintype J] [DecidableEq I] [DecidableEq J] in theorem tensor_code_separate (A : Code n I) (B : Code m J) (p : ℝ)
    (hA : SeparateSuccess A p) (hB : SeparateSuccess B p) :
    SeparateSuccess (tensorCode A B) p := by
  intro x i
  cases i with
  | inl i =>
    change eventError (tensorLeftPOVM (m:=m) (A.bitPOVM i))
      (tensorDensity (A.state (fun j=>x (Sum.inl j))) (B.state (fun j=>x (Sum.inr j))))
      (fun b=>b≠x (Sum.inl i))≤1-p
    rw [tensor_left_error]
    exact hA _ i
  | inr j =>
    change eventError (tensorRightPOVM (n:=n) (B.bitPOVM j))
      (tensorDensity (A.state (fun i=>x (Sum.inl i))) (B.state (fun j=>x (Sum.inr j))))
      (fun b=>b≠x (Sum.inr j))≤1-p
    rw [tensor_right_error]
    exact hB _ j

def splitPOVM (Q : POVM (n×m) (Word (I⊕J))) : POVM (n×m) (Word I×Word J) where
  effect y := Q.effect (splitWord.symm y)
  psd y := Q.psd _
  total := by rw [Equiv.sum_comp splitWord.symm,Q.total]

noncomputable def marginalLeft (Q : POVM (n×m) (Word I×Word J)) : POVM (n×m) (Word I) where
  effect y := ∑ z:Word J,Q.effect (y,z)
  psd y := posSemidef_sum _ (fun z _=>Q.psd (y,z))
  total := by rw [←Fintype.sum_prod_type,Q.total]

theorem word_marginal_error (A : Code n I) (B : Code m J)
    (Q : POVM (n×m) (Word (I⊕J))) (x : Word I) (z : Word J) (i : I) :
    wordError (tensorCode A B) Q (Sum.elim x z) (Sum.inl i)=
      eventError (marginalLeft (splitPOVM Q)) (tensorDensity (A.state x) (B.state z)) (fun y=>y i≠x i) := by
  unfold wordError eventError tensorCode marginalLeft splitPOVM
  dsimp
  simp_rw [prob_sum_left]
  -- Transport the entire word summation through the split-word equivalence.
  rw [Finset.sum_filter]
  have h1 : (∑ y : Word (I⊕J),if y (Sum.inl i)≠x i then
      prob (Q.effect y) (tensorDensity (A.state x) (B.state z)).mat else 0) =
      ∑ y : Word I×Word J,if y.1 i≠x i then
      prob (Q.effect (splitWord.symm y)) (tensorDensity (A.state x) (B.state z)).mat else 0 := by
    apply Fintype.sum_equiv splitWord
    intro y
    change (if y (Sum.inl i)≠x i then prob (Q.effect y) (tensorDensity (A.state x) (B.state z)).mat else 0)=
      (if y (Sum.inl i)≠x i then prob (Q.effect (splitWord.symm (splitWord y))) (tensorDensity (A.state x) (B.state z)).mat else 0)
    rw [Equiv.symm_apply_apply]
  rw [Finset.sum_filter]
  change (∑ y : Word (I⊕J),if y (Sum.inl i)≠x i then prob (Q.effect y) (tensorDensity (A.state x) (B.state z)).mat else 0)=
    ∑ a:Word I,if a i≠x i then ∑ z₁:Word J,prob (Q.effect (splitWord.symm (a,z₁))) (tensorDensity (A.state x) (B.state z)).mat else 0
  rw [h1,Fintype.sum_prod_type]
  apply Finset.sum_congr rfl
  intro y _
  by_cases h:y i≠x i
  · simp [h]
  · simp [h]

theorem sliced_marginal_error (A : Code n I) (B : Code m J)
    (Q : POVM (n×m) (Word (I⊕J))) (x : Word I) (z : Word J) (i : I)
    (U : Matrix m m ℂ) (hU : (B.state z).mat=Uᴴ*U)
    (htr : (Uᴴ*U).trace=1) :
    wordError (tensorCode A B) Q (Sum.elim x z) (Sum.inl i)=
      wordError A (slicePOVM U htr (marginalLeft (splitPOVM Q))) x i := by
  rw [word_marginal_error]
  unfold wordError eventError slicePOVM
  apply Finset.sum_congr rfl
  intro y _
  exact (slice_prob (A.state x) (B.state z) U hU ((marginalLeft (splitPOVM Q)).effect y)).symm

theorem tensor_code_obstruction (A : Code n I) (B : Code m J) (q : ℝ)
    (hA : Obstruction A q) : Obstruction (tensorCode A B) q := by
  intro Q
  let z : Word J:=fun _=>false
  obtain ⟨U,hU⟩:=psd_factor (B.state z).mat (B.state z).psd
  have htr : (Uᴴ*U).trace=1 := by rw [←hU,(B.state z).trace_one]
  obtain ⟨x,i,he⟩:=hA (slicePOVM U htr (marginalLeft (splitPOVM Q)))
  refine ⟨Sum.elim x z,Sum.inl i,?_⟩
  rw [sliced_marginal_error A B Q x z i U hU htr]
  exact he

end QRAC

#print axioms QRAC.splitWord
#print axioms QRAC.tensorCode
#print axioms QRAC.tensor_code_separate
#print axioms QRAC.splitPOVM
#print axioms QRAC.marginalLeft
#print axioms QRAC.word_marginal_error
#print axioms QRAC.sliced_marginal_error
#print axioms QRAC.tensor_code_obstruction
