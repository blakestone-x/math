import Even

namespace FixedInversion
open Finset
open scoped BigOperators
variable {V : Type*} [Fintype V] [LinearOrder V]

def Directed.cutOut (D : Directed V) (S : Finset V) := ∑ x ∈ S, ∑ y ∈ Sᶜ, bit (D.arc x y)
def Directed.cutIn (D : Directed V) (S : Finset V) := ∑ x ∈ S, ∑ y ∈ Sᶜ, bit (D.arc y x)
def Directed.underlyingCut (D : Directed V) (S : Finset V) := D.cutOut S+D.cutIn S
def Directed.digonOut (D : Directed V) (S : Finset V) := ∑ x ∈ S, ∑ y ∈ Sᶜ, bit (D.arc x y && D.arc y x)
def Directed.residualCut (D : Directed V) (S : Finset V) := ∑ x ∈ S, ∑ y ∈ Sᶜ, bit (xor (D.arc x y) (D.arc y x))

def Directed.edgeConnected (D : Directed V) (q : ℕ) :=
  ∀ S : Finset V, S.Nonempty → Sᶜ.Nonempty → q≤D.underlyingCut S

def Directed.jacksonCondition (D : Directed V) (k : ℕ) :=
  ∀ S : Finset V, S.Nonempty → Sᶜ.Nonempty → 2*k ≤ 2*D.digonOut S+D.residualCut S

theorem bit_digon (x y : Bool) : bit x+bit y=2*bit (x&&y)+bit (xor x y) := by cases x <;> cases y <;> decide

theorem digon_residual_identity (D : Directed V) (S : Finset V) :
    D.underlyingCut S=2*D.digonOut S+D.residualCut S := by
  unfold Directed.underlyingCut Directed.cutOut Directed.cutIn Directed.digonOut Directed.residualCut
  rw [←sum_add_distrib]
  simp_rw [←sum_add_distrib,bit_digon,sum_add_distrib,←mul_sum]

theorem jackson_condition_iff (D : Directed V) (k : ℕ) :
    D.edgeConnected (2*k) ↔ D.jacksonCondition k := by
  constructor
  · intro h S hS hSc
    rw [←digon_residual_identity]
    exact h S hS hSc
  · intro h S hS hSc
    rw [digon_residual_identity]
    exact h S hS hSc

-- External theorem interface: Jackson's digon-preserving mixed orientation theorem.
-- This implication is an explicit premise, not an asserted Lean axiom.
def JacksonFor (D : Directed V) (k : ℕ) :=
  D.jacksonCondition k → ∃ T : Directed V, Compatible D T ∧ T.strong k

def Directed.asTour (D : Directed V) (h : ∀ x y : V, x≠y → D.arc x y≠D.arc y x) : Tour V where
  arc := D.arc
  loopless := D.loopless
  opposite := by
    intro x y hxy
    have hne := h x y hxy
    cases hx : D.arc x y <;> cases hy : D.arc y x <;> simp_all

theorem tournament_underlying (T : Tour V) (S : Finset V) :
    T.toDirected.underlyingCut S=underlyingCut S := cut_total T S

theorem edgeConnected_tour_order (T : Tour V) (q : ℕ) (hn : 2≤Fintype.card V)
    (h : T.toDirected.edgeConnected q) : q+1 ≤ Fintype.card V := by
  classical
  have hV : Nonempty V := Fintype.card_pos_iff.mp (by omega)
  obtain ⟨x⟩ := hV
  have hc : ({x}:Finset V)ᶜ.Nonempty := by
    apply card_pos.mp
    rw [card_compl,card_singleton]
    omega
  have hh := h {x} (singleton_nonempty x) hc
  rw [tournament_underlying] at hh
  simp [underlyingCut] at hh
  omega

theorem even_mixed_given_jackson (D : Directed V) (p k : ℕ) (hp : 2≤p) (hpe : p%2=0)
    (hn : p+2≤Fintype.card V) (hk : 1≤k) (hc : D.edgeConnected (2*k))
    (hJackson : JacksonFor D k) :
    ∃ L : List (Finset V), (∀ S ∈ L, S.card=p) ∧ (D.execute L).strong k := by
  classical
  by_cases h : ∃ e : Edge V, D.arc e.val.1 e.val.2=D.arc e.val.2 e.val.1
  · obtain ⟨e,h0⟩ := h
    obtain ⟨T,hT,hstrong⟩ := hJackson ((jackson_condition_iff D k).mp hc)
    obtain ⟨L,hL,he⟩ := inactive_target_reachable D T p hp hpe hn hT e h0
    exact ⟨L,hL,he ▸ hstrong⟩
  · have ht : ∀ x y : V, x≠y → D.arc x y≠D.arc y x := by
      intro x y hxy he
      apply h
      refine ⟨edgeOf x y hxy,?_⟩
      unfold edgeOf
      split_ifs <;> simp [he]
    let T := D.asTour ht
    have he : T.toDirected=D := rfl
    have hcard : 2*k+1 ≤ Fintype.card V := edgeConnected_tour_order T (2*k) (by omega) (he.symm ▸ hc)
    have hh := even_tournament T p k hp hpe hn hk hcard
    rwa [he] at hh

#print axioms Directed.cutOut
#print axioms Directed.cutIn
#print axioms Directed.underlyingCut
#print axioms Directed.digonOut
#print axioms Directed.residualCut
#print axioms Directed.edgeConnected
#print axioms Directed.jacksonCondition
#print axioms bit_digon
#print axioms digon_residual_identity
#print axioms jackson_condition_iff
#print axioms JacksonFor
#print axioms Directed.asTour
#print axioms tournament_underlying
#print axioms edgeConnected_tour_order
#print axioms even_mixed_given_jackson

end FixedInversion
