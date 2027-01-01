import QuaternionCase
open Subgroup
namespace CD
noncomputable section

/-- Isolate one prescribed prime. The second factor has coprime order. -/
theorem split (G : Type) [Group G] [Finite G] [nil : Group.IsNilpotent G]
    (p : ℕ) (hp : p.Prime) (hd : p ∣ Nat.card G) :
    ∃ (A B : Type) (_ : Group A) (_ : Group B), Finite A ∧ Finite B ∧
      Group.IsNilpotent B ∧ Nonempty ((A × B) ≃* G) ∧
      (∃ a, Nat.card A = p^a) ∧ p ∣ Nat.card A ∧
      (Nat.card A).Coprime (Nat.card B) ∧ Nat.card B < Nat.card G := by
  classical
  have hn : ∀ (q : ℕ) (_ : Fact q.Prime) (P : Sylow q G), (P : Subgroup G).Normal :=
    ((isNilpotent_of_finite_tfae (G := G)).out 0 3).mp nil
  let I := ↥(Nat.card G).primeFactors
  let i : I := ⟨p,Nat.mem_primeFactors.mpr ⟨hp,hd,Nat.card_pos.ne'⟩⟩
  let P (j : I) : Sylow j.val G := default
  let F (j : I) := ↥(P j)
  let B := (j : {j : I // j ≠ i}) → F j.val
  have hj (j : I) : Fact (Nat.Prime j.val) := ⟨Nat.prime_of_mem_primeFactors j.property⟩
  have hnil (j : I) : Group.IsNilpotent (F j) := by
    letI := hj j
    exact (P j).isPGroup'.isNilpotent
  letI : ∀ j : {j : I // j ≠ i}, Group.IsNilpotent (F j.val) := fun j => hnil j.val
  let core : ((j : I) → F j) ≃* G := by
    refine MulEquiv.trans ?_ (Sylow.directProductOfNormal (G := G) (fun {q h} => hn q h))
    apply MulEquiv.symm
    apply @MulEquiv.piCongrRight I (fun j => ∀ S : Sylow j.val G, S) F _ _
    intro j
    letI := hj j
    letI := Sylow.unique_of_normal (P j) (hn j.val (hj j) (P j))
    apply MulEquiv.piUnique
  let sep : ((j : I) → F j) ≃* F i × B := { Equiv.piSplitAt i F with map_mul' := by intros; rfl }
  let e := sep.symm.trans core
  haveI : Fact p.Prime := ⟨hp⟩
  have hx : Nat.card (F i) = p ^ (Nat.card G).factorization p :=
    (show Sylow p G from P i).card_eq_multiplicity
  have hdiv : p ∣ Nat.card (F i) := (show Sylow p G from P i).dvd_card_of_dvd_card hd
  have mul : Nat.card (F i) * Nat.card B = Nat.card G :=
    (Nat.card_prod _ _).symm.trans (Nat.card_congr e.toEquiv)
  have ind : Nat.card B = (P i : Subgroup G).index :=
    Nat.eq_of_mul_eq_mul_left (Nat.card_pos (α := F i)) (mul.trans (P i : Subgroup G).card_mul_index.symm)
  have hcp : (Nat.card (F i)).Coprime (Nat.card B) := by
    rw [hx, ind]
    exact Nat.Coprime.pow_left _ (hp.coprime_iff_not_dvd.mpr (show Sylow p G from P i).not_dvd_index)
  have hmore := hp.one_lt.trans_le (Nat.le_of_dvd Nat.card_pos hdiv)
  have lt : Nat.card B < Nat.card G := by
    have hc := Nat.mul_lt_mul_of_pos_right hmore (Nat.card_pos (α := B))
    rwa [one_mul, mul] at hc
  exact ⟨F i,B,_,_,inferInstance,inferInstance,inferInstance,⟨e⟩,⟨_,hx⟩,hdiv,hcp,lt⟩

theorem tau_at_least_two {n : ℕ} (hn : 1 < n) : 2 ≤ tau n := by
  have sub : ({1,n} : Finset ℕ) ⊆ n.divisors := by
    intro x hx
    simp only [Finset.mem_insert,Finset.mem_singleton] at hx
    exact Nat.mem_divisors.mpr ⟨by rcases hx with rfl|rfl <;> simp, by omega⟩
  simpa [tau,hn.ne] using Finset.card_le_card sub

theorem tau_at_least_three {n : ℕ} (hn : 1 < n) (np : ¬ n.Prime) : 3 ≤ tau n := by
  rw [Nat.prime_def_lt] at np
  push_neg at np
  obtain ⟨m,hlt,hd,hm⟩ := np (by omega)
  have sub : ({1,m,n} : Finset ℕ) ⊆ n.divisors := by
    intro x hx
    simp only [Finset.mem_insert,Finset.mem_singleton] at hx
    exact Nat.mem_divisors.mpr ⟨by rcases hx with rfl|rfl|rfl <;> simp_all, by omega⟩
  simpa [tau,hn.ne,hm.symm,hlt.ne] using Finset.card_le_card sub
end
end CD
