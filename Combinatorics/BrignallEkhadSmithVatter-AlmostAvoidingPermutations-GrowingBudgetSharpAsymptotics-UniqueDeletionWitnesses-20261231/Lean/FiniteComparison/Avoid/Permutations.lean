import Avoid.Families
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.Powerset
import Mathlib.GroupTheory.Perm.Fin

open scoped BigOperators
namespace AlmostAvoid

def Avoid321After {n : ℕ} (π : Equiv.Perm (Fin n)) (D : Finset (Fin n)) : Prop :=
  ∀ i j k : Fin n, i < j → j < k → i ∉ D → j ∉ D → k ∉ D →
     ¬ (π k < π j ∧ π j < π i)

theorem avoid321_mono {n : ℕ} {π : Equiv.Perm (Fin n)} {D E : Finset (Fin n)}
    (h : D ⊆ E) (hD : Avoid321After π D) : Avoid321After π E := by
  intro i j k hij hjk hi hj hk
  exact hD i j k hij hjk (fun h' => hi (h h')) (fun h' => hj (h h')) (fun h' => hk (h h'))

def Near321 {n : ℕ} (π : Equiv.Perm (Fin n)) (t : ℕ) : Prop :=
  ∃ D : Finset (Fin n), D.card ≤ t ∧ Avoid321After π D

noncomputable def near321 (n t : ℕ) : Finset (Equiv.Perm (Fin n)) := by
  classical
  exact Finset.univ.filter fun π => Near321 π t

theorem mem_near321 {n t : ℕ} {π : Equiv.Perm (Fin n)} :
    π ∈ near321 n t ↔ Near321 π t := by
  classical
  simp [near321]

noncomputable def shapeFiber {n : ℕ} (shape : Equiv.Perm (Fin n) → Diagram) (D : Diagram) :
    Finset (Equiv.Perm (Fin n)) := by
  classical
  exact Finset.univ.filter fun π => shape π = D

theorem mem_shapeFiber {n : ℕ} {shape : Equiv.Perm (Fin n) → Diagram}
    {D : Diagram} {π : Equiv.Perm (Fin n)} :
    π ∈ shapeFiber shape D ↔ shape π = D := by
  classical
  simp [shapeFiber]

theorem shapeFibers_disjoint {n : ℕ} (shape : Equiv.Perm (Fin n) → Diagram)
    {D E : Diagram} (h : D ≠ E) : Disjoint (shapeFiber shape D) (shapeFiber shape E) := by
  rw [Finset.disjoint_left]
  intro π hp hq
  exact h ((mem_shapeFiber.mp hp).symm.trans (mem_shapeFiber.mp hq))

-- RSK and Greene's theorem are explicit cited inputs. The exact finite graph-
-- and partition-shape count inequality is derived beneath them.
theorem source_321_lower (N B t : ℕ) (hBt : t≤B)
    (hδ : 0 ≤ (1-(2*t : ℚ)/(B-t+1 : ℕ)))
    (shape : Equiv.Perm (Fin (N+t)) → Diagram)
    (hRSK : ∀ D : Diagram, DownClosed D → D.card=N+t →
      ((shapeFiber shape D).card : ℚ) = (hookValue D)^2)
    (hGreene : ∀ (π : Equiv.Perm (Fin (N+t))) a b (E : Diagram),
      shape π = join a b E → ∃ D : Finset (Fin (N+t)),
        D.card ≤ E.card ∧ Avoid321After π D)
    (hTail : ∑ E ∈ partitions t, (hookValue E)^2 = (t.factorial : ℚ)) :
    (1-(2*t : ℚ)/(B-t+1 : ℕ))^2 * ((N+t).choose t : ℚ)^2 *
      (∑ b ∈ rowPairs N B, (hookValue (top (N-b) b))^2) * (t.factorial : ℚ) ≤
      ((near321 (N+t) t).card : ℚ) := by
  classical
  let S := (joins N B t).biUnion (shapeFiber shape)
  have hsub : S ⊆ near321 (N+t) t := by
    intro π hπ
    obtain ⟨D,hD,hp⟩ := Finset.mem_biUnion.mp hπ
    obtain ⟨⟨b,E⟩,hmem,rfl⟩ := Finset.mem_image.mp hD
    obtain ⟨hb,hE⟩ := Finset.mem_product.mp hmem
    have hshape := mem_shapeFiber.mp hp
    obtain ⟨U,hU,hUavoid⟩ := hGreene π _ _ _ hshape
    change U.card ≤ E.card at hU
    have hc := ((mem_partitions t E).1 hE).1
    exact mem_near321.mpr ⟨U,by omega,hUavoid⟩
  have hdisj : (↑(joins N B t) : Set Diagram).PairwiseDisjoint (shapeFiber shape) := by
    intro D hD E hE hne
    exact shapeFibers_disjoint shape hne
  have hcard : (S.card : ℚ) = ∑ D ∈ joins N B t, (hookValue D)^2 := by
    rw [show S = _ from rfl,Finset.card_biUnion hdisj,Nat.cast_sum]
    apply Finset.sum_congr rfl
    intro D hD
    obtain ⟨hd,hc⟩ := joins_valid hBt hD
    exact hRSK D hd hc
  have hbound := sum_hook_squared_lower N B t hBt hδ
  rw [hTail,← hcard] at hbound
  exact hbound.trans (by exact_mod_cast Finset.card_le_card hsub)

end AlmostAvoid

#print axioms AlmostAvoid.avoid321_mono
#print axioms AlmostAvoid.mem_near321
#print axioms AlmostAvoid.mem_shapeFiber
#print axioms AlmostAvoid.shapeFibers_disjoint
#print axioms AlmostAvoid.source_321_lower
