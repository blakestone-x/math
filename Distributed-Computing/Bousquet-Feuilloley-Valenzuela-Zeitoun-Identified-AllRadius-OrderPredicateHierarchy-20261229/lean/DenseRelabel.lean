import Eventual
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Combinatorics.SimpleGraph.Maps

namespace UnaryRadius

noncomputable def denseIDEquiv {V : Type*} [Fintype V] (id : V → Fin (Fintype.card V))
    (hi : Function.Injective id) : V ≃ Fin (Fintype.card V) :=
  Equiv.ofBijective id ((Fintype.bijective_iff_injective_and_card id).mpr ⟨hi,by simp⟩)

theorem relabeled_connected {V : Type*} {n : ℕ} (G : SimpleGraph V) (e : V ≃ Fin n)
    (hc : G.Connected) : (G.comap e.symm).Connected := by
  let f : G →g G.comap e.symm := {
    toFun := e
    map_rel' := by intro a b hab; simpa using hab }
  exact hc.map f e.surjective

theorem dense_identifier_exact {V : Type*} [Fintype V] [NeZero (Fintype.card V)]
    (G : SimpleGraph V) (hc : G.Connected) (id : V → Fin (Fintype.card V))
    (hi : Function.Injective id) (a : ℕ → ZMod 2) (ha0 : a 0=0) :
    (∃ d q, Accept (G.comap (denseIDEquiv id hi).symm) a d q) ↔ a (Fintype.card V)=1 :=
  dense_id_exact _ (relabeled_connected G (denseIDEquiv id hi) hc) a ha0

noncomputable def indicator (A : Set ℕ) (i : ℕ) : ZMod 2 := by
  classical
  exact if i=0 then 0 else if i∈A then 1 else 0

theorem exact_arbitrary_order_predicate {V : Type*} [Fintype V] [NeZero (Fintype.card V)]
    (G : SimpleGraph V) (hc : G.Connected) (id : V → Fin (Fintype.card V))
    (hi : Function.Injective id) (A : Set ℕ) :
    (∃ d q, Accept (G.comap (denseIDEquiv id hi).symm) (indicator A) d q) ↔ Fintype.card V∈A := by
  classical
  rw [dense_identifier_exact G hc id hi (indicator A) (by simp [indicator])]
  simp [indicator,NeZero.ne (Fintype.card V)]

theorem six_certificate_labels : Fintype.card (ZMod 3 × ZMod 2) = 6 := by
  rw [Fintype.card_prod,ZMod.card,ZMod.card]

end UnaryRadius

#print axioms UnaryRadius.relabeled_connected
#print axioms UnaryRadius.dense_identifier_exact
#print axioms UnaryRadius.exact_arbitrary_order_predicate
#print axioms UnaryRadius.six_certificate_labels
