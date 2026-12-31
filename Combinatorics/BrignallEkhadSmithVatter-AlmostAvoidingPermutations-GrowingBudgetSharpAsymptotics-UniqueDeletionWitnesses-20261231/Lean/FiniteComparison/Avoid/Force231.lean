import Avoid.Witnesses

open scoped BigOperators
namespace AlmostAvoid

def Avoid231After {n : ℕ} (π : Equiv.Perm (Fin n)) (D : Finset (Fin n)) : Prop :=
  ∀ i j k : Fin n, i < j → j < k → i ∉ D → j ∉ D → k ∉ D →
     ¬ (π k < π i ∧ π i < π j)

def Pattern231 {n : ℕ} (π : Equiv.Perm (Fin n)) (S : Finset (Fin n)) : Prop :=
  ∃ i j k : Fin n, i<j ∧ j<k ∧ π k<π i ∧ π i<π j ∧ i∈S ∧ j∈S ∧ k∈S

theorem pattern231_hits {n : ℕ} {π : Equiv.Perm (Fin n)} {D S : Finset (Fin n)}
    (hD : Avoid231After π D) (hS : Pattern231 π S) :
    (S ∩ D).Nonempty := by
  obtain ⟨i,j,k,hij,hjk,hv1,hv2,hi,hj,hk⟩ := hS
  by_contra hn
  have H (x : Fin n) (hx : x∈S) : x∉D := by
    intro hd
    exact hn ⟨x,Finset.mem_inter.mpr ⟨hx,hd⟩⟩
  exact hD i j k hij hjk (H _ hi) (H _ hj) (H _ hk) ⟨hv1,hv2⟩

-- Two disjoint forbidden-pattern core pairs for every retained mark imply
-- a cost of at least t-r+2r. This is the deterministic new forcing argument
-- of the 231 stopped-spine theorem; no random-tree assumptions are needed.
theorem force_all_231 {n : ℕ} (π : Equiv.Perm (Fin n)) (T : Finset (Fin n))
    (pair : Fin n × Bool → Finset (Fin n))
    (_hpair : ∀ x∈T, ∀ b, (pair (x,b)).card = 2)
    (hcore : ∀ x∈T, ∀ b, Disjoint (pair (x,b)) T)
    (hdisjoint : ∀ u v : Fin n × Bool, u.1∈T → v.1∈T → u≠v →
      Disjoint (pair u) (pair v))
    (hpattern : ∀ x∈T, ∀ b, Pattern231 π (insert x (pair (x,b))))
    (D : Finset (Fin n)) (hD : Avoid231After π D) (hbudget : D.card≤T.card) :
    D=T := by
  classical
  let U := T \ D
  let K := U ×ˢ (Finset.univ : Finset Bool)
  let hit (u : Fin n × Bool) := pair u ∩ D
  let H := K.biUnion hit
  have hhit (u : Fin n × Bool) (hu : u∈K) : 1 ≤ (hit u).card := by
    obtain ⟨hx,_⟩ := Finset.mem_product.mp hu
    obtain ⟨ht,hn⟩ := Finset.mem_sdiff.mp hx
    have h := pattern231_hits hD (hpattern u.1 ht u.2)
    obtain ⟨v,hv⟩ := h
    obtain ⟨hs,hd⟩ := Finset.mem_inter.mp hv
    have hp : v ∈ pair u := by
      rcases Finset.mem_insert.mp hs with he | hp
      · exact (hn (he ▸ hd)).elim
      · exact hp
    exact Finset.card_pos.mpr ⟨v,Finset.mem_inter.mpr ⟨hp,hd⟩⟩
  have hdj : (↑K : Set (Fin n × Bool)).PairwiseDisjoint hit := by
    intro u hu v hv hne
    have ht1 := (Finset.mem_sdiff.mp (Finset.mem_product.mp hu).1).1
    have ht2 := (Finset.mem_sdiff.mp (Finset.mem_product.mp hv).1).1
    exact (hdisjoint u v ht1 ht2 hne).mono Finset.inter_subset_left Finset.inter_subset_left
  have hH : 2*U.card ≤ H.card := by
    rw [show H = _ from rfl,Finset.card_biUnion hdj]
    calc
      _ = K.card := by simp [K,Finset.card_product]; omega
      _ = ∑ u ∈ K, (1 : ℕ) := by simp
      _ ≤ _ := Finset.sum_le_sum hhit
  have hHsub : H ⊆ D \ T := by
    intro a ha
    obtain ⟨u,hu,haa⟩ := Finset.mem_biUnion.mp ha
    obtain ⟨hp,hd⟩ := Finset.mem_inter.mp haa
    have ht := (Finset.mem_sdiff.mp (Finset.mem_product.mp hu).1).1
    exact Finset.mem_sdiff.mpr ⟨hd,fun hT => Finset.disjoint_left.mp (hcore _ ht _) hp hT⟩
  have hcost := Finset.card_le_card hHsub
  have h1 := Finset.card_sdiff_add_card_inter T D
  have h2 := Finset.card_sdiff_add_card_inter D T
  have he : (D∩T).card = (T∩D).card := by rw [Finset.inter_comm]
  have hUzero : U.card=0 := by dsimp [U] at hH ⊢; omega
  have hsub : T⊆D := by
    intro x hx
    by_contra hn
    have hmem : x∈U := Finset.mem_sdiff.mpr ⟨hx,hn⟩
    exact (Finset.notMem_empty x) (Finset.card_eq_zero.mp hUzero ▸ hmem)
  exact (Finset.eq_of_subset_of_card_le hsub hbudget).symm

end AlmostAvoid

#print axioms AlmostAvoid.pattern231_hits
#print axioms AlmostAvoid.force_all_231
