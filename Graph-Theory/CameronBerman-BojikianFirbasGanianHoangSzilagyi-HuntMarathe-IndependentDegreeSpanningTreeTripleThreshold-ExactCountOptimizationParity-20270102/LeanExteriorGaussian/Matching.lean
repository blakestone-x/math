import Mathlib.Data.ZMod.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Algebra.Ring.Int.Units
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Algebra.CharP.Two
import Mathlib.Tactic.Push
open scoped BigOperators
open Matrix
namespace DegreeParity
noncomputable section
variable {I : Type*} [Fintype I] [DecidableEq I]

def permWeight (A : Matrix I I (ZMod 2)) (p : Equiv.Perm I) := ∏ i,A (p i) i
def invPerms : Finset (Equiv.Perm I) := Finset.univ.filter (fun p=>p⁻¹=p)
def matchPerms : Finset (Equiv.Perm I) := Finset.univ.filter (fun p=>p⁻¹=p ∧ ∀ i, p i ≠ i)

theorem sign_mod2 (p : Equiv.Perm I) : (↑(↑p.sign : ℤ) : ZMod 2)=1 := by
  rcases Int.units_eq_one_or p.sign with h|h
  · simp [h]
  · rw [h]
    decide

omit [DecidableEq I] in
theorem weight_inv (A : Matrix I I (ZMod 2)) (hs : Aᵀ=A) (p : Equiv.Perm I) :
    permWeight A p⁻¹=permWeight A p := by
  unfold permWeight
  rw [←Equiv.prod_comp p (fun j=>A (p⁻¹ j) j)]
  apply Finset.prod_congr rfl
  intro j hj
  have hh := congrArg (fun B : Matrix I I (ZMod 2)=>B (p j) j) hs
  change A j (p j)=A (p j) j at hh
  simpa using hh

omit [DecidableEq I] in
theorem weight_fixed (A : Matrix I I (ZMod 2)) (hz : ∀i,A i i=0) (p : Equiv.Perm I)
    (i : I) (hi : p i=i) : permWeight A p=0 := by
  unfold permWeight
  exact Finset.prod_eq_zero (Finset.mem_univ i) (by rw [hi,hz])

theorem det_inv_perms (A : Matrix I I (ZMod 2)) (hs : Aᵀ=A) :
    A.det=∑ p ∈ (invPerms : Finset (Equiv.Perm I)),permWeight A p := by
  rw [Matrix.det_apply']
  simp only [sign_mod2,one_mul]
  let T : Finset (Equiv.Perm I) := Finset.univ.filter (fun p=>p⁻¹≠p)
  have hu : invPerms∪T=(Finset.univ : Finset (Equiv.Perm I)) := by
    ext p
    simp only [invPerms,T,Finset.mem_union,Finset.mem_filter,Finset.mem_univ,true_and]
    exact iff_true_intro (em _)
  have hd : Disjoint (invPerms : Finset (Equiv.Perm I)) T := by
    apply Finset.disjoint_left.mpr
    intro p hp hpt
    simp [invPerms,T] at hp hpt
    exact hpt hp
  have hz : ∑ p ∈ T,permWeight A p=0 := by
    apply Finset.sum_involution (fun p _=>p⁻¹)
    · intro p hp
      rw [weight_inv A hs]
      exact CharTwo.add_self_eq_zero _
    · intro p hp hne
      exact (Finset.mem_filter.mp hp).2
    · intro p hp
      simp
    · intro p hp
      have hn := (Finset.mem_filter.mp hp).2
      exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,by simpa using Ne.symm hn⟩
  change (∑ p ∈ Finset.univ,permWeight A p)=_
  rw [←hu,Finset.sum_union hd,hz,add_zero]

theorem det_match_perms (A : Matrix I I (ZMod 2)) (hs : Aᵀ=A) (hz : ∀i,A i i=0) :
    A.det=∑ p ∈ (matchPerms : Finset (Equiv.Perm I)),permWeight A p := by
  rw [det_inv_perms A hs]
  have hsub : (matchPerms : Finset (Equiv.Perm I))⊆invPerms := by
    intro p hp
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,(Finset.mem_filter.mp hp).2.1⟩
  symm
  apply Finset.sum_subset hsub
  intro p hp hnot
  have hp' := (Finset.mem_filter.mp hp).2
  have hn : ¬∀i,p i≠i := by
    intro h
    exact hnot (Finset.mem_filter.mpr ⟨Finset.mem_univ _,hp',h⟩)
  push Not at hn
  obtain ⟨i,hi⟩ := hn
  exact weight_fixed A hz p i hi
end
end DegreeParity
namespace DegreeParity
noncomputable section
open scoped BigOperators
open Matrix
variable {I : Type*} [Fintype I] [DecidableEq I] [LinearOrder I]
def lowerEnds (p : Equiv.Perm I) : Finset I := Finset.univ.filter (fun i=>i < p i)
def upperEnds (p : Equiv.Perm I) : Finset I := Finset.univ.filter (fun i=>p i < i)
def pairingWeight (A : Matrix I I (ZMod 2)) (p : Equiv.Perm I) := ∏ i ∈ lowerEnds p,A (p i) i

omit [Fintype I] [DecidableEq I] [LinearOrder I] in
theorem perm_involution_apply {p : Equiv.Perm I} (hp : p⁻¹=p) (i : I) : p (p i)=i := by
  have hh := congrArg (fun q : Equiv.Perm I=>q (p i)) hp
  simpa using hh.symm

theorem pairing_prod (A : Matrix I I (ZMod 2)) (hs : Aᵀ=A) (p : Equiv.Perm I)
    (hp : p⁻¹=p) (hn : ∀i,p i≠i) :
    permWeight A p=pairingWeight A p := by
  have hu : lowerEnds p∪upperEnds p=(Finset.univ : Finset I) := by
    ext i
    simp only [lowerEnds,upperEnds,Finset.mem_union,Finset.mem_filter,Finset.mem_univ,true_and]
    exact iff_true_intro (lt_or_gt_of_ne (Ne.symm (hn i)))
  have hd : Disjoint (lowerEnds p) (upperEnds p) := by
    apply Finset.disjoint_left.mpr
    intro i hi hj
    exact lt_asymm ((Finset.mem_filter.mp (show i ∈ Finset.univ.filter (fun i=>i < p i) from hi)).2) ((Finset.mem_filter.mp (show i ∈ Finset.univ.filter (fun i=>p i < i) from hj)).2)
  have he : ∏ i ∈ lowerEnds p,A (p i) i = ∏ i ∈ upperEnds p,A (p i) i := by
    apply Finset.prod_bij (fun i _=>p i)
    · intro i hi
      have hh := (Finset.mem_filter.mp (show i ∈ Finset.univ.filter (fun i=>i < p i) from hi)).2
      change p i ∈ Finset.univ.filter (fun j=>p j < j)
      exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,by rw [perm_involution_apply hp]; exact hh⟩
    · intro i hi j hj hjj
      exact p.injective hjj
    · intro j hj
      have hh := (Finset.mem_filter.mp (show j ∈ Finset.univ.filter (fun i=>p i < i) from hj)).2
      refine ⟨p j,?_,perm_involution_apply hp j⟩
      change p j ∈ Finset.univ.filter (fun i=>i < p i)
      exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,by rw [perm_involution_apply hp]; exact hh⟩
    · intro i hi
      rw [perm_involution_apply hp]
      have hh := congrArg (fun B : Matrix I I (ZMod 2)=>B i (p i)) hs
      exact hh
  unfold permWeight pairingWeight
  rw [←hu,Finset.prod_union hd,←he]
  exact (show ∀x : ZMod 2,x*x=x by decide) _

theorem det_pairing_weight (A : Matrix I I (ZMod 2)) (hs : Aᵀ=A) (hz : ∀i,A i i=0) :
    A.det=∑ p ∈ (matchPerms : Finset (Equiv.Perm I)),pairingWeight A p := by
  rw [det_match_perms A hs hz]
  apply Finset.sum_congr rfl
  intro p hp
  have hh := (Finset.mem_filter.mp hp).2
  exact pairing_prod A hs p hh.1 hh.2
end
end DegreeParity

#print axioms DegreeParity.sign_mod2
#print axioms DegreeParity.weight_inv
#print axioms DegreeParity.weight_fixed
#print axioms DegreeParity.det_inv_perms
#print axioms DegreeParity.det_match_perms
#print axioms DegreeParity.perm_involution_apply
#print axioms DegreeParity.pairing_prod
#print axioms DegreeParity.det_pairing_weight
