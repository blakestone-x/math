import Mathlib.Data.Finset.Max
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic
open scoped BigOperators
namespace ETP3
noncomputable section
open Classical
/-- Exact Davenport property for arbitrary finite sets of labels, allowing repeated values. -/
def DavenportBound (G : Type*) [AddCommMonoid G] (D : ℕ) : Prop :=
  ∀ (S : Finset ℕ) (g : ℕ → G), D ≤ S.card →
    ∃ U : Finset ℕ, U ⊆ S ∧ U.Nonempty ∧ ∑ i ∈ U, g i = 0
def GoodAnchor {G : Type*} [AddCommMonoid G] (S : Finset ℕ) (g : ℕ → G) (i : ℕ) : Prop :=
  ∃ U : Finset ℕ, U ⊆ S ∧ i ∈ U ∧ (∀ j ∈ U, i ≤ j) ∧ ∑ j ∈ U, g j = 0
def badAnchors {G : Type*} [AddCommMonoid G] (S : Finset ℕ) (g : ℕ → G) : Finset ℕ :=
  S.filter fun i => ¬GoodAnchor S g i
theorem badAnchors_lt {G : Type*} [AddCommMonoid G] {D : ℕ} (hD : DavenportBound G D)
    (S : Finset ℕ) (g : ℕ → G) : (badAnchors S g).card < D := by
  by_contra! h
  obtain ⟨U,hU,hne,hzero⟩ := hD (badAnchors S g) g h
  let i := U.min' hne
  have hi := Finset.min'_mem U hne
  have hbad := (Finset.mem_filter.mp (hU hi)).2
  exact hbad ⟨U, hU.trans (Finset.filter_subset _ _), hi, fun j hj => Finset.min'_le U j hj, hzero⟩
theorem badAnchors_le {G : Type*} [AddCommMonoid G] {D : ℕ} (hD : DavenportBound G D)
    (S : Finset ℕ) (g : ℕ → G) : (badAnchors S g).card ≤ D-1 := by
  have := badAnchors_lt hD S g; omega
/-- Simultaneous lower bound without requiring the same witness subsequence at each modulus. -/
def commonAnchors {M : Type*} (I : Finset M) (S : Finset ℕ)
    (P : M → ℕ → Prop) : Finset ℕ := S.filter fun i => ∀ m ∈ I, P m i
theorem card_commonAnchors_add {M : Type*} (I : Finset M) (S : Finset ℕ)
    (P : M → ℕ → Prop) (D : M → ℕ)
    (h : ∀ m ∈ I, (S.filter fun i => ¬P m i).card ≤ D m) :
    S.card ≤ (commonAnchors I S P).card + ∑ m ∈ I, D m := by
  classical
  have hc : (S.filter fun i => ¬∀ m ∈ I, P m i).card +
      (commonAnchors I S P).card = S.card := by
    simpa [commonAnchors,add_comm] using Finset.card_filter_add_card_filter_not (s:=S) (p:=fun i => ∀ m ∈ I, P m i) 
  have hsub : (S.filter fun i => ¬∀ m ∈ I, P m i) ⊆ I.biUnion (fun m => S.filter fun i => ¬P m i) := by
    intro i hi
    obtain ⟨hiS,hiP⟩ := Finset.mem_filter.mp hi
    push Not at hiP
    obtain ⟨m,hm,hmi⟩ := hiP
    exact Finset.mem_biUnion.mpr ⟨m,hm,Finset.mem_filter.mpr ⟨hiS,hmi⟩⟩
  have hb : (S.filter fun i => ¬∀ m ∈ I, P m i).card ≤ ∑ m ∈ I,D m :=
    (Finset.card_le_card hsub).trans ((Finset.card_biUnion_le).trans (Finset.sum_le_sum h))
  omega
end
end ETP3

#print axioms ETP3.DavenportBound
#print axioms ETP3.GoodAnchor
#print axioms ETP3.badAnchors
#print axioms ETP3.badAnchors_lt
#print axioms ETP3.badAnchors_le
#print axioms ETP3.commonAnchors
#print axioms ETP3.card_commonAnchors_add
