import Mathlib.Tactic
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.LinearAlgebra.Matrix.BilinearForm

namespace MRD
set_option linter.unusedSectionVars false
open scoped BigOperators
variable {F : Type*} [Field F] {I J V : Type*} [Fintype I] [Fintype J] [Fintype V]

def dot (x y : V → F) : F := ∑ v, x v * y v

def mulTwist (T : I → J → F) (a : I → F) : J → F :=
  fun j => ∑ i, a i * T i j

def negTranspose (T : I → J → F) : J → I → F := fun j i => -T i j

def word (G : (I ⊕ J) → V → F) (T : I → J → F) (a : I → F) : V → F :=
  fun v => (∑ i, a i * G (.inl i) v) + ∑ j, mulTwist T a j * G (.inr j) v

def dualWord (H : (I ⊕ J) → V → F) (T : I → J → F) (c : J → F) : V → F :=
  fun v => (∑ j, c j * H (.inr j) v) + ∑ i, mulTwist (negTranspose T) c i * H (.inl i) v

def code (G : (I ⊕ J) → V → F) (T : I → J → F) : Set (V → F) :=
  Set.range (word G T)

def orthogonal (C : Set (V → F)) : Set (V → F) :=
  {y | ∀ x ∈ C, dot x y = 0}

def pairExpansion (H : (I ⊕ J) → V → F) (b : I → F) (c : J → F) : V → F :=
  fun v => (∑ i,b i * H (.inl i) v) + ∑ j,c j * H (.inr j) v

theorem dot_expand [DecidableEq (I ⊕ J)] (G H : (I ⊕ J) → V → F)
    (hpair : ∀ p q, dot (G p) (H q) = if p = q then 1 else 0)
    (a b : I → F) (d c : J → F) :
    dot (pairExpansion G a d) (pairExpansion H b c) =
      (∑ i,a i*b i) + ∑ j,d j*c j := by
  classical
  have h (p : I ⊕ J) :
      dot (G p) (pairExpansion H b c) =
        (∑ i,b i * dot (G p) (H (.inl i))) +
        ∑ j,c j * dot (G p) (H (.inr j)) := by
    simp only [dot,pairExpansion,mul_add,Finset.mul_sum,Finset.sum_add_distrib]
    congr 1
    · rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro i _
      apply Finset.sum_congr rfl
      intro v _
      ring
    · rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro i _
      apply Finset.sum_congr rfl
      intro v _
      ring
  have hL (i : I) : dot (G (.inl i)) (pairExpansion H b c) = b i := by
    rw [h]
    simp [hpair]
  have hR (j : J) : dot (G (.inr j)) (pairExpansion H b c) = c j := by
    rw [h]
    simp [hpair]
  calc
    _ = (∑ i,a i * dot (G (.inl i)) (pairExpansion H b c)) +
        ∑ j,d j * dot (G (.inr j)) (pairExpansion H b c) := by
      simp only [dot,pairExpansion,add_mul,Finset.sum_mul,Finset.sum_add_distrib]
      congr 1
      · rw [Finset.sum_comm]
        apply Finset.sum_congr rfl
        intro i _
        rw [Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro v _
        ring
      · rw [Finset.sum_comm]
        apply Finset.sum_congr rfl
        intro i _
        rw [Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro v _
        ring
    _ = _ := by simp [hL,hR]

theorem twist_dot (T : I → J → F) (a : I → F) (c : J → F) :
    (∑ j,mulTwist T a j*c j) = ∑ i,a i*(∑ j,T i j*c j) := by
  simp only [mulTwist,Finset.sum_mul,Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  ring

theorem word_dot [DecidableEq (I ⊕ J)] (G H : (I ⊕ J) → V → F)
    (hpair : ∀ p q, dot (G p) (H q) = if p = q then 1 else 0)
    (T : I → J → F) (a b : I → F) (c : J → F) :
    dot (word G T a) (pairExpansion H b c) =
      ∑ i,a i*(b i+∑ j,T i j*c j) := by
  change dot (pairExpansion G a (mulTwist T a)) (pairExpansion H b c) = _
  rw [dot_expand G H hpair,twist_dot]
  simp only [mul_add,Finset.sum_add_distrib]

theorem negTranspose_apply (T : I → J → F) (c : J → F) (i : I) :
    mulTwist (negTranspose T) c i = -(∑ j,T i j*c j) := by
  simp only [mulTwist,negTranspose,mul_neg,Finset.sum_neg_distrib]
  congr 1
  apply Finset.sum_congr rfl
  intro j _
  ring

theorem source_dot_dual [DecidableEq (I ⊕ J)] (G H : (I ⊕ J) → V → F)
    (hpair : ∀ p q, dot (G p) (H q) = if p = q then 1 else 0)
    (hspan : ∀ y, ∃ b c, y = pairExpansion H b c) (T : I → J → F) :
    orthogonal (code G T) = Set.range (dualWord H T) := by
  classical
  ext y
  constructor
  · intro hy
    obtain ⟨b,c,rfl⟩ := hspan y
    have hcoeff (i : I) : b i = mulTwist (negTranspose T) c i := by
      have hh := hy (word G T (fun j => if j = i then 1 else 0)) ⟨_,rfl⟩
      rw [word_dot G H hpair] at hh
      simp at hh
      rw [negTranspose_apply]
      exact eq_neg_of_add_eq_zero_left hh
    refine ⟨c,?_⟩
    funext v
    have hb : b = mulTwist (negTranspose T) c := funext hcoeff
    simp [dualWord,pairExpansion,hb,add_comm]
  · rintro ⟨c,rfl⟩
    intro x hx
    obtain ⟨a,rfl⟩ := hx
    have he : dualWord H T c = pairExpansion H (mulTwist (negTranspose T) c) c := by
      funext v; simp [dualWord,pairExpansion,add_comm]
    rw [he,word_dot G H hpair]
    simp [negTranspose_apply]

end MRD
#print axioms MRD.dot_expand
#print axioms MRD.twist_dot
#print axioms MRD.word_dot
#print axioms MRD.negTranspose_apply
#print axioms MRD.source_dot_dual
