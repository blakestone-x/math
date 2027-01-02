import Assembly
import OddGraph
open scoped BigOperators Matrix ComplexOrder
namespace HornPatterns
noncomputable section
variable {V W : Type*} [Fintype V] [DecidableEq V] [Fintype W] [DecidableEq W]
def offGraph (R : V→V→Prop) (H : ∀ i j, i≠j → (R i j ↔ R j i)) : SimpleGraph V where
  Adj i j := i≠j ∧ R i j
  symm := by intro i j h; exact ⟨h.1.symm,(H i j h.1).mp h.2⟩
  loopless := by constructor; intro i; simp
def OffBipartite (R : V→V→Prop) : Prop :=
  ∃ c : V→Bool, ∀ i j, i≠j → c i=c j → ¬R i j
theorem full_relaxed_hermitian [Nonempty V] [Nonempty W] (R : V→V→Prop)
  (hsym : ∀ i j, i≠j → (R i j ↔ R j i)) (f : Two ↪ W) :
  UniversalHermitianPSD (W:=W) R ↔ OffBipartite R := by
  constructor
  · intro HU
    by_contra h
    let G := offGraph R hsym
    have hnocol : ¬∃ c : V→Bool, ∀ i j, G.Adj i j → c i≠c j := by
      rintro ⟨c,hc⟩
      apply h
      exact ⟨c,fun i j hne hsame hR => hc i j ⟨hne,hR⟩ hsame⟩
    obtain ⟨n,hn,ho,e,he⟩ := odd_cycle_embedding G hnocol
    letI : NeZero n := ⟨by omega⟩
    have he' : ∀ i, R (e i) (e (i+1)) ∧ R (e (i+1)) (e i) := by
      intro i
      have h1 : e i≠e (i+1) ∧ R (e i) (e (i+1)) := he i
      exact ⟨h1.2,(hsym _ _ h1.1).mp h1.2⟩
    exact bad_odd_cycle_pattern R f hn ho e he' HU
  · rintro ⟨c,hc⟩
    exact bipartite_pattern_perron R c hc
end
end HornPatterns
#print axioms HornPatterns.offGraph
#print axioms HornPatterns.OffBipartite
#print axioms HornPatterns.full_relaxed_hermitian
