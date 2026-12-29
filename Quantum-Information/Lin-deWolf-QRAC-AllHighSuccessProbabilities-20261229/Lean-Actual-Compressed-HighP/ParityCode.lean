import Parity
namespace QRAC
open Matrix
open scoped BigOperators MatrixOrder ComplexOrder
variable {I K : Type*} [Fintype I] [DecidableEq I] [Fintype K] [DecidableEq K]
omit [DecidableEq K] in theorem prob_sum_right {Z : Type*} (s : Finset Z) (A : Matrix K K ℂ) (B : Z→Matrix K K ℂ) :
    prob A (∑ z∈s,B z)=∑ z∈s,prob A (B z) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [prob]
  | insert z s hz ih => rw [Finset.sum_insert hz,Finset.sum_insert hz,prob_add_right,ih]
omit [DecidableEq I] in theorem average_event {X : Type*} [Fintype X] [Nonempty I]
    (Q:POVM K X) (S:I→Density K) (bad:X→Prop) [DecidablePred bad] :
    eventError Q (averageDensity S) bad=(1/(Fintype.card I:ℝ)) * ∑ i,eventError Q (S i) bad := by
  unfold eventError averageDensity
  dsimp
  simp_rw [prob_smul_right,prob_sum_right,←Finset.mul_sum]
  rw [Finset.sum_comm]

noncomputable def parityCode [Nonempty I] : Code (EvenWords I) I where
  state x := if h:evenWord x then basisPure ⟨x,h⟩ else
    averageDensity (fun j : I => basisPure (⟨flipBit x j,flipBit_even x j h⟩ : EvenWords I))
  bitPOVM i := classicalReadout (fun y:EvenWords I=>y.val i)

theorem parity_error [Nonempty I] (x:Word I) (i:I) :
    bitError parityCode x i=if evenWord x then 0 else 1/(Fintype.card I:ℝ) := by
  unfold bitError parityCode
  dsimp
  split_ifs with h
  · rw [pure_readout_event]; simp
  · rw [average_event]
    simp_rw [pure_readout_event]
    simp only [flipBit_distinct]
    rw [Finset.sum_ite_eq]
    simp

theorem parity_separate [Nonempty I] :
    SeparateSuccess (parityCode (I:=I)) (1-1/(Fintype.card I:ℝ)) := by
  intro x i
  rw [parity_error]
  split_ifs
  · have h : 0≤1/(Fintype.card I:ℝ) := by positivity
    linarith
  · ring_nf; rfl

def wordPrepend {t:ℕ} (b:Bool) (y:Word (Fin t)) : Word (Fin (t+1)) :=
  Fin.cases b y

theorem count_prepend {t:ℕ} (b:Bool) (y:Word (Fin t)) :
    countOnes (wordPrepend b y)=bitNat b+countOnes y := by
  unfold countOnes
  rw [Fin.sum_univ_succ]
  simp [wordPrepend]

def parityHead {t:ℕ} (y:Word (Fin t)) : Bool := decide (countOnes y%2=1)

theorem prepend_even {t:ℕ} (y:Word (Fin t)) : evenWord (wordPrepend (parityHead y) y) := by
  unfold evenWord
  rw [count_prepend]
  by_cases h:countOnes y%2=1 <;> simp [parityHead,h,bitNat] <;> omega

theorem head_unique {t:ℕ} (b:Bool) (y:Word (Fin t)) (h:evenWord (wordPrepend b y)) :
    parityHead y=b := by
  unfold evenWord at h
  rw [count_prepend] at h
  cases b <;> simp [bitNat] at h
  · have h': countOnes y%2≠1 := by omega
    simp [parityHead,h']
  · have h': countOnes y%2=1 := by omega
    simp [parityHead,h']

def parityEquiv (t:ℕ) : EvenWords (Fin (t+1)) ≃ Word (Fin t) where
  toFun x i:= x.val i.succ
  invFun y:=⟨wordPrepend (parityHead y) y,prepend_even y⟩
  left_inv x := by
    apply Subtype.ext
    let y : Word (Fin t):=fun i=>x.val i.succ
    have he : wordPrepend (x.val 0) y=x.val := by
      funext i
      refine Fin.cases ?_ (fun j=>?_) i <;> simp [wordPrepend,y]
    have h:=head_unique (x.val 0) y (he ▸ x.property : evenWord (wordPrepend (x.val 0) y))
    change wordPrepend (parityHead y) y=x.val
    rw [h,he]
  right_inv y := by funext i; simp [wordPrepend]

theorem parity_dimension (t:ℕ) : Fintype.card (EvenWords (Fin (t+1)))=2^t := by
  rw [Fintype.card_congr (parityEquiv t)]
  simp
end QRAC

#print axioms QRAC.prob_sum_right
#print axioms QRAC.average_event
#print axioms QRAC.parityCode
#print axioms QRAC.parity_error
#print axioms QRAC.parity_separate
#print axioms QRAC.wordPrepend
#print axioms QRAC.count_prepend
#print axioms QRAC.parityHead
#print axioms QRAC.prepend_even
#print axioms QRAC.head_unique
#print axioms QRAC.parityEquiv
#print axioms QRAC.parity_dimension
