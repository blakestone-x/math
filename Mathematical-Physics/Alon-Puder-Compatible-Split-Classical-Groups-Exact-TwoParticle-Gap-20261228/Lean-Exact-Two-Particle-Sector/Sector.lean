import Projection
open scoped BigOperators
namespace DMTwo
variable {V : Type*} [Fintype V] [DecidableEq V]

def delta (i : V) (j : V) : ℕ := if i = j then 1 else 0

theorem delta_sum (i : V) : ∑ j, delta i j = 1 := by
  classical
  simp [delta]

theorem occ_sum (x : V × V) : ∑ i, occ x i = 2 := by
  change ∑ i, (delta x.1 i + delta x.2 i) = 2
  rw [Finset.sum_add_distrib, delta_sum, delta_sum]

omit [DecidableEq V] in
theorem positive_coordinate (z : V → ℕ) (h : 0 < ∑ i, z i) : ∃ i, 0 < z i := by
  by_contra! hh
  have hz : ∀ i, z i = 0 := fun i => Nat.eq_zero_of_le_zero (hh i)
  simp [hz] at h

theorem single_removed (z : V → ℕ) (i : V) (hi : 0 < z i) :
    (∑ j, (z j - delta i j)) + 1 = ∑ j, z j := by
  rw [← delta_sum i, ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro j _
  unfold delta
  split_ifs with h
  · subst j; omega
  · omega

theorem sum_one_rep (z : V → ℕ) (h : ∑ i, z i = 1) : ∃ i, z = delta i := by
  obtain ⟨i,hi⟩ := positive_coordinate z (by omega)
  have hs := single_removed z i hi
  have h0 : ∑ j, (z j - delta i j) = 0 := by omega
  refine ⟨i, ?_⟩
  funext j
  have hle : z j - delta i j ≤ ∑ l, (z l - delta i l) := Finset.single_le_sum (f := fun l => z l - delta i l) (fun x _ => Nat.zero_le _) (Finset.mem_univ j)
  rw [h0] at hle
  unfold delta at *
  split_ifs at hle ⊢ with e
  · subst j; omega
  · omega

theorem occupation_complete (z : V → ℕ) : (∑ i, z i = 2) ↔ ∃ x : V × V, occ x = z := by
  constructor
  · intro h
    obtain ⟨i,hi⟩ := positive_coordinate z (by omega)
    have hh := single_removed z i hi
    have hs : ∑ l, (z l - delta i l) = 1 := by rw [h] at hh; omega
    obtain ⟨j,hj⟩ := sum_one_rep (fun l => z l - delta i l) hs
    refine ⟨(i,j), ?_⟩
    funext l
    have he := congrFun hj l
    change z l - delta i l = delta j l at he
    change delta i l + delta j l = z l
    have hd : delta i l ≤ z l := by
      unfold delta
      split_ifs with e
      · subst l; omega
      · exact Nat.zero_le _
    omega
  · rintro ⟨x,rfl⟩; exact occ_sum x

theorem configuration_iff (z : V → ℕ) : z ∈ configurations (V:=V) ↔ ∑ i, z i = 2 := by
  classical
  rw [occupation_complete]
  constructor
  · intro h
    obtain ⟨x,_,hx⟩ := Finset.mem_image.mp h
    exact ⟨x,hx⟩
  · rintro ⟨x,rfl⟩; exact occ_member x
end DMTwo

#print axioms DMTwo.delta
#print axioms DMTwo.delta_sum
#print axioms DMTwo.occ_sum
#print axioms DMTwo.positive_coordinate
#print axioms DMTwo.single_removed
#print axioms DMTwo.sum_one_rep
#print axioms DMTwo.occupation_complete
#print axioms DMTwo.configuration_iff
