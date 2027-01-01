import Jain.Eliminant
import Mathlib.Data.Set.Card
open Polynomial
namespace Jain
variable {K : Type*} [Field K]

noncomputable def charEval (p q : K[X]) (z ell : K) := p.eval ell+z*q.eval ell
noncomputable def charDerivative (p q : K[X]) (z ell : K) := p.derivative.eval ell+z*q.derivative.eval ell
noncomputable def branchDerivative (p q : K[X]) (z ell : K) := -(q.eval ell)/charDerivative p q z ell

-- Algebraic regular pair fiber of the one-entry affine characteristic polynomial.
-- The first component is the varied entry z, the second is the smaller-labelled branch ell.
def regularPair (p q : K[X]) (w : K) : Set (K×K) :=
  {r | w ≠ 0 ∧ charEval p q r.1 r.2=0 ∧ charEval p q r.1 (r.2+w)=0 ∧
    charDerivative p q r.1 r.2 ≠ 0 ∧ charDerivative p q r.1 (r.2+w) ≠ 0 ∧
    branchDerivative p q r.1 (r.2+w) - branchDerivative p q r.1 r.2 ≠ 0 }

theorem regular_nonconstant {p q : K[X]} {w : K} {r : K×K} (hr : r∈regularPair p q w) :
    q.eval r.2 ≠ 0 ∨ q.eval (r.2+w) ≠ 0 := by
  obtain ⟨_,_,_,_,_,h⟩ := hr
  by_contra! H
  simp [branchDerivative,H.1,H.2] at h

theorem common_root_constant {p q : K[X]} {ell : K} (hp : p.eval ell=0) (hq : q.eval ell=0) :
    ∀ z : K, charEval p q z ell=0 ∧ branchDerivative p q z ell=0 := by
  intro z; simp [charEval,branchDerivative,hp,hq]

theorem regular_empty_q_zero (p : K[X]) (w : K) : regularPair p 0 w = ∅ := by
  ext r; constructor
  · intro h; obtain h|h := regular_nonconstant h <;> simp at h
  · simp

theorem regular_eliminant_root {p q : K[X]} {w : K} {r : K×K} (hr : r∈regularPair p q w) :
    (eliminant w p q).eval r.2=0 := by
  obtain ⟨_,h1,h2,_,_,_⟩ := hr
  unfold eliminant
  rw [eval_sub,eval_mul,eval_mul,taylor_eval,taylor_eval]
  unfold charEval at h1 h2
  linear_combination q.eval r.2*h2-q.eval (r.2+w)*h1

theorem regular_projection_injOn (p q : K[X]) (w : K) :
    Set.InjOn Prod.snd (regularPair p q w) := by
  intro r hr s hs he
  obtain ⟨z,ell⟩ := r
  obtain ⟨z',ell'⟩ := s
  change ell=ell' at he
  subst ell'
  have hnon := regular_nonconstant hr
  obtain ⟨_,h1,h2,_,_,_⟩ := hr
  obtain ⟨_,h1',h2',_,_,_⟩ := hs
  have hz : z=z' := by
    rcases hnon with h|h
    · apply (mul_right_cancel₀ h)
      change charEval p q z ell = 0 at h1
      change charEval p q z' ell = 0 at h1'
      unfold charEval at h1 h1'
      linear_combination h1-h1'
    · apply (mul_right_cancel₀ h)
      change charEval p q z (ell+w) = 0 at h2
      change charEval p q z' (ell+w) = 0 at h2'
      unfold charEval at h2 h2'
      linear_combination h2-h2'
  subst z'; rfl

variable [CharZero K]

theorem regular_valence_exact {p q : K[X]} {w : K} (hq : q ≠ 0) (hw : w ≠ 0)
    (h : q.natDegree<p.natDegree) :
    (regularPair p q w).Finite ∧ (regularPair p q w).ncard ≤ p.natDegree+q.natDegree-1 := by
  classical
  obtain ⟨hF,hdeg⟩ := eliminant_exact_degree p q w hq hw h
  let T : Finset K := (eliminant w p q).roots.toFinset
  have hmap : Set.MapsTo Prod.snd (regularPair p q w) (T : Set K) := by
    intro r hr
    change r.2∈T
    unfold T
    rw [Multiset.mem_toFinset,mem_roots hF,IsRoot.def]
    exact regular_eliminant_root hr
  have hinj := regular_projection_injOn p q w
  refine ⟨Set.Finite.of_injOn hmap hinj T.finite_toSet,?_⟩
  calc
    _  ≤  (T : Set K).ncard := Set.ncard_le_ncard_of_injOn Prod.snd hmap hinj T.finite_toSet
    _ = T.card := Set.ncard_coe_finset T
    _  ≤  (eliminant w p q).roots.card := Multiset.toFinset_card_le _
    _  ≤  (eliminant w p q).natDegree := card_roots' _
    _ = _ := hdeg

-- Source §2.2, including the zero q and zero target cases.
theorem regular_valence {p q : K[X]} (n : ℕ) (hn : 1 ≤ n)
    (hp : p.natDegree=n) (hq : q=0 ∨ q.natDegree ≤ n-1) (w : K) :
    (regularPair p q w).Finite ∧ (regularPair p q w).ncard ≤ 2*n-2 := by
  classical
  by_cases hq0 : q=0
  · subst q; rw [regular_empty_q_zero]; simp
  by_cases hw : w=0
  · subst w
    have E : regularPair p q 0=∅ := by ext r; simp [regularPair]
    rw [E]; simp
  have hqd : q.natDegree ≤ n-1 := hq.resolve_left hq0
  have hlt : q.natDegree<p.natDegree := by omega
  obtain ⟨hf,hc⟩ := regular_valence_exact hq0 hw hlt
  exact ⟨hf,hc.trans (by omega)⟩

end Jain

#print axioms Jain.regular_nonconstant
#print axioms Jain.common_root_constant
#print axioms Jain.regular_empty_q_zero
#print axioms Jain.regular_eliminant_root
#print axioms Jain.regular_projection_injOn
#print axioms Jain.regular_valence_exact
#print axioms Jain.regular_valence
