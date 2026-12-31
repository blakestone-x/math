import MRD.Dual
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

namespace MRD
set_option linter.unusedSectionVars false
open scoped BigOperators
variable {K F : Type*} [Field K] [Field F]
variable {A X : Type*} [AddCommGroup A] [Fintype A] [DecidableEq A] [Fintype X]

theorem artin (act : A → K ≃+* K) (hinj : Function.Injective act) :
    LinearIndependent K (fun i => fun x : K => act i x) := by
  have h : Function.Injective (fun i => (act i : K →* K)) := by
    intro i j hij
    apply hinj
    ext x
    exact congrArg (fun f : K →* K => f x) hij
  exact (linearIndependent_monoidHom K K).comp _ h

theorem trace_cancellation (act : A → K ≃+* K) (hinj : Function.Injective act)
    (hzero : ∀ x, act 0 x = x) (g h : X → K)
    (htrace : ∀ x : K, ∑ i, g i * (∑ r, act r (h i*x)) = x) :
    ∀ r, ∑ i,g i*act r (h i) = if r=0 then 1 else 0 := by
  classical
  let c : A → K := fun r => (∑ i,g i*act r (h i)) - (if r = 0 then 1 else 0)
  have hs : ∑ r, c r • (fun x : K => act r x) = 0 := by
    funext x
    have hx := htrace x
    simp only [map_mul,Finset.mul_sum] at hx
    rw [Finset.sum_comm] at hx
    have hh : (∑ r,(∑ i,g i*act r (h i))*act r x) = x := by
      calc
        _ = ∑ r, ∑ i,g i*((act r) (h i)*(act r) x) := by
          apply Finset.sum_congr rfl
          intro r _
          rw [Finset.sum_mul]
          apply Finset.sum_congr rfl
          intro i _
          ring
        _ = x := hx
    simp only [Finset.sum_apply,Pi.smul_apply,smul_eq_mul,Pi.zero_apply,c,sub_mul,Finset.sum_sub_distrib,hh]
    simp [hzero]
  have hz := (Fintype.linearIndependent_iff.mp (artin act hinj)) c hs
  intro r
  exact sub_eq_zero.mp (hz r)

theorem source_trace_pairing (act : A → K ≃+* K) (hinj : Function.Injective act)
    (hzero : ∀ x, act 0 x = x)
    (hadd : ∀ a b x, act (a+b) x = act a (act b x))
    (g h : X → K)
    (htrace : ∀ x : K, ∑ i, g i*(∑ r, act r (h i*x)) = x)
    (embed : K →+* F) :
    ∀ a b, dot (fun i => embed (act a (g i))) (fun i => embed (act b (h i))) =
      if a=b then 1 else 0 := by
  classical
  intro a b
  have hb : a+(b-a)=b := by abel
  have hh := trace_cancellation act hinj hzero g h htrace (b-a)
  have hs : (∑ i, act a (g i)*act b (h i)) =
      act a (∑ i,g i*act (b-a) (h i)) := by
    simp only [map_sum,map_mul,← hadd,hb]
  simp only [dot,← map_mul,← map_sum,hs,hh]
  by_cases hab : a=b
  · subst b
    simp
  · have hn : b-a ≠ 0 := sub_ne_zero.mpr (Ne.symm hab)
    simp [hab,hn]

variable {I J V : Type*} [Fintype I] [Fintype J] [Fintype V] [Nonempty (I ⊕ J)]

theorem paired_span [DecidableEq (I ⊕ J)] (G H : (I ⊕ J) → V → F)
    (hpair : ∀ p q, dot (G p) (H q) = if p=q then 1 else 0)
    (hcard : Fintype.card (I ⊕ J) = Fintype.card V) :
    ∀ y, ∃ b c, y = pairExpansion H b c := by
  classical
  have hlin : LinearIndependent F H := by
    apply Fintype.linearIndependent_iff.mpr
    intro a ha p
    have hh := congrArg (dot (G p)) ha
    have hc : dot (G p) (∑ i,a i • H i) = ∑ i,a i*dot (G p) (H i) := by
      simp only [dot,Finset.sum_apply,Pi.smul_apply,smul_eq_mul,Finset.mul_sum]
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro i _
      apply Finset.sum_congr rfl
      intro x _
      ring
    rw [hc] at hh
    simp only [hpair,mul_ite,mul_one,mul_zero] at hh
    rw [Finset.sum_eq_single p] at hh
    · simpa [dot] using hh
    · intro q _ hq; simp [Ne.symm hq]
    · simp
  let B := basisOfLinearIndependentOfCardEqFinrank hlin (by simpa [Module.finrank_fintype_fun_eq_card] using hcard)
  intro y
  refine ⟨fun i => B.repr y (.inl i),fun j => B.repr y (.inr j),?_⟩
  have hh := B.sum_repr y
  have he : (B : (I ⊕ J) → V → F) = H :=
    coe_basisOfLinearIndependentOfCardEqFinrank _ _
  funext v
  have hv := congrFun hh v
  simp only [Finset.sum_apply,Pi.smul_apply,smul_eq_mul,Fintype.sum_sum_type,he] at hv
  exact hv.symm

theorem dualWord_swap (H : (I ⊕ J) → V → F) (T : I → J → F) (c : J → F) :
    dualWord H T c = word (H ∘ Sum.swap) (negTranspose T) c := rfl

theorem source_moore_dual (act : A → K ≃+* K) (hinj : Function.Injective act)
    (hzero : ∀ x, act 0 x = x)
    (hadd : ∀ a b x, act (a+b) x = act a (act b x))
    (g h : V → K) (htrace : ∀ x : K, ∑ i, g i*(∑ r,act r (h i*x)) = x)
    (embed : K →+* F) (idx : (I ⊕ J) ≃ A)
    (hcard : Fintype.card A = Fintype.card V) (T : I → J → F) :
    orthogonal (code (fun p v => embed (act (idx p) (g v))) T) =
      code (fun q v => embed (act (idx q.swap) (h v))) (negTranspose T) := by
  classical
  let G : (I ⊕ J) → V → F := fun p v => embed (act (idx p) (g v))
  let H : (I ⊕ J) → V → F := fun p v => embed (act (idx p) (h v))
  have hp (p q : I ⊕ J) : dot (G p) (H q) = if p=q then 1 else 0 := by
    simpa [G,H,idx.injective.eq_iff] using source_trace_pairing act hinj hzero hadd g h htrace embed (idx p) (idx q)
  have hc : Fintype.card (I ⊕ J) = Fintype.card V := (Fintype.card_congr idx).trans hcard
  rw [show orthogonal (code (fun p v => embed (act (idx p) (g v))) T) = orthogonal (code G T) from rfl]
  rw [source_dot_dual G H hp (paired_span G H hp hc)]
  rfl


theorem source_rotated_dual (act : A → K ≃+* K) (hinj : Function.Injective act)
    (hzero : ∀ x, act 0 x = x)
    (hadd : ∀ a b x, act (a+b) x = act a (act b x))
    (g h : V → K) (htrace : ∀ x : K, ∑ i, g i*(∑ r,act r (h i*x)) = x)
    (embed : K →+* F) (idx : (I ⊕ J) ≃ A) (idx' : (J ⊕ I) ≃ A)
    (offset : A) (hrotate : ∀ q, idx q.swap = idx' q+offset)
    (hcard : Fintype.card A = Fintype.card V) (T : I → J → F) :
    orthogonal (code (fun p v => embed (act (idx p) (g v))) T) =
      code (fun q v => embed (act (idx' q) (act offset (h v)))) (negTranspose T) := by
  rw [source_moore_dual act hinj hzero hadd g h htrace embed idx hcard T]
  congr 2
  funext q v
  rw [hrotate,hadd]

end MRD
#print axioms MRD.artin
#print axioms MRD.trace_cancellation
#print axioms MRD.source_trace_pairing
#print axioms MRD.paired_span
#print axioms MRD.dualWord_swap
#print axioms MRD.source_moore_dual
#print axioms MRD.source_rotated_dual
