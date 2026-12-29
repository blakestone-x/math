import TensorCode
namespace QRAC
open Matrix
open scoped MatrixOrder ComplexOrder BigOperators
variable {I : Type*} [Fintype I] [DecidableEq I]

def bitNat (b : Bool) : ℕ := if b then 1 else 0

def countOnes (x : Word I) : ℕ := ∑ i,bitNat (x i)

def evenWord (x : Word I) : Prop := countOnes x%2=0

instance : DecidablePred (@evenWord I _) := fun x=>by unfold evenWord; infer_instance

abbrev EvenWords (I : Type*) [Fintype I] := {x : Word I // evenWord x}

def flipBit (x : Word I) (j : I) : Word I := Function.update x j (!(x j))

omit [Fintype I] in theorem flipBit_here (x : Word I) (j : I) : flipBit x j j=!(x j) := by simp [flipBit]

omit [Fintype I] in theorem flipBit_else (x : Word I) (j i : I) (h:i≠j) : flipBit x j i=x i :=
  Function.update_of_ne h _ _

theorem flipBit_count (x : Word I) (j : I) :
    countOnes (flipBit x j)+bitNat (x j)=countOnes x+bitNat (!(x j)) := by
  unfold countOnes
  have he : (∑ i ∈ Finset.univ.erase j,bitNat (flipBit x j i)) =
      ∑ i ∈ Finset.univ.erase j,bitNat (x i) := by
    apply Finset.sum_congr rfl
    intro i hi
    rw [flipBit_else x j i (Finset.mem_erase.mp hi).1]
  have h1 := Finset.sum_erase_add (Finset.univ:Finset I) (fun i=>bitNat (flipBit x j i)) (Finset.mem_univ j)
  have h2 := Finset.sum_erase_add (Finset.univ:Finset I) (fun i=>bitNat (x i)) (Finset.mem_univ j)
  dsimp at h1 h2
  rw [he,flipBit_here] at h1
  omega

theorem flipBit_even (x : Word I) (j : I) (hodd : ¬evenWord x) : evenWord (flipBit x j) := by
  have he:=flipBit_count x j
  unfold evenWord at *
  cases hx:x j <;> simp [hx,bitNat] at he <;> omega

theorem flipBit_odd (x : Word I) (j : I) (heven : evenWord x) : ¬evenWord (flipBit x j) := by
  have he:=flipBit_count x j
  unfold evenWord at *
  cases hx:x j <;> simp [hx,bitNat] at he <;> omega

omit [Fintype I] in theorem flipBit_distinct (x : Word I) (j i : I) :
    flipBit x j i≠x i ↔ i=j := by
  by_cases he:i=j
  · subst i
    rw [flipBit_here]
    cases x j <;> simp
  · rw [flipBit_else x j i he]
    simp [he]

def basisPure (x : I) : Density I where
  mat := diagonal (fun j=>if j=x then 1 else 0)
  psd := PosSemidef.diagonal (fun j=>by split_ifs <;> simp)
  trace_one := by simp [trace_diagonal]

noncomputable def classicalReadout {X : Type*} [Fintype X] [DecidableEq X] (f : I→X) : POVM I X where
  effect y := diagonal (fun j=>if f j=y then 1 else 0)
  psd y := PosSemidef.diagonal (fun j=>by split_ifs <;> simp)
  total := by
    ext i j
    by_cases h:i=j
    · subst j
      simp [Matrix.sum_apply,diagonal_apply_eq]
    · simp [Matrix.sum_apply,h]

theorem pure_readout_prob {X : Type*} [Fintype X] [DecidableEq X] (f : I→X) (y : X) (x : I) :
    prob ((classicalReadout f).effect y) (basisPure x).mat=if f x=y then 1 else 0 := by
  unfold prob classicalReadout basisPure
  dsimp
  rw [diagonal_mul_diagonal,trace_diagonal]
  simp only [mul_ite,mul_one,mul_zero]
  simp
  split <;> simp

theorem pure_readout_event {X : Type*} [Fintype X] [DecidableEq X] (f : I→X) (x : I)
    (bad : X→Prop) [DecidablePred bad] :
    eventError (classicalReadout f) (basisPure x) bad=if bad (f x) then 1 else 0 := by
  unfold eventError
  simp_rw [pure_readout_prob]
  simp

noncomputable def averageDensity {K : Type*} [Fintype K] (S : I→Density K) [Nonempty I] : Density K := by
  let N : ℝ:=Fintype.card I
  have hN : 0<N := by dsimp [N]; exact_mod_cast (Fintype.card_pos (α:=I))
  refine ⟨(1/N) • (∑ i,(S i).mat),?_,?_⟩
  · have hS: (∑ i,(S i).mat).PosSemidef := posSemidef_sum _ (fun i _=>(S i).psd)
    have hh : (0:ℂ)≤((1/N:ℝ):ℂ) := Complex.nonneg_iff.mpr (by simp [hN.le])
    change (((1/N:ℝ):ℂ) • (∑ i,(S i).mat)).PosSemidef
    exact hS.smul (α:=ℂ) hh
  · have he : ((1/N) • (∑ i,(S i).mat)).trace=(1/N) • (∑ i,(S i).mat).trace :=
      Matrix.trace_smul (1/N:ℝ) _
    rw [he,trace_sum]
    simp_rw [fun i=>(S i).trace_one]
    simp [N,Complex.real_smul,show (Fintype.card I:ℂ)≠0 by exact_mod_cast Fintype.card_pos.ne']

end QRAC

#print axioms QRAC.bitNat
#print axioms QRAC.countOnes
#print axioms QRAC.evenWord
#print axioms QRAC.EvenWords
#print axioms QRAC.flipBit
#print axioms QRAC.flipBit_here
#print axioms QRAC.flipBit_else
#print axioms QRAC.flipBit_count
#print axioms QRAC.flipBit_even
#print axioms QRAC.flipBit_odd
#print axioms QRAC.flipBit_distinct
#print axioms QRAC.basisPure
#print axioms QRAC.classicalReadout
#print axioms QRAC.pure_readout_prob
#print axioms QRAC.pure_readout_event
#print axioms QRAC.averageDensity
