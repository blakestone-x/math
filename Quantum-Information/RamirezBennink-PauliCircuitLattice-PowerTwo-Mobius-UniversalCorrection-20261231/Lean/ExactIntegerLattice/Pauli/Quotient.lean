import Pauli.Difference
namespace Pauli
open scoped BigOperators
variable {α ι : Type*} [DecidableEq α] [Fintype ι] [DecidableEq ι]
variable (S : ι→Finset α)

theorem quotient_annihilated (hinj : Function.Injective S) (hn : ∀ i,(S i).Nonempty)
    (d : ℕ) (hd : ∀ i,(S i).card≤d) (q : (ι→ℤ) ⧸ (lattice S).toAddSubgroup) :
    (2:ℤ)^(d-1) • q=0 := by
  obtain ⟨x,rfl⟩:=(QuotientAddGroup.mk'_surjective (lattice S).toAddSubgroup) q
  rw [← map_zsmul,QuotientAddGroup.mk'_apply,QuotientAddGroup.eq_zero_iff]
  exact scaled_full_lattice S hinj hn d hd x

theorem cyclic_factor_divides {J : Type*} [DecidableEq J] (m : J→ℕ)
    (e : ((ι→ℤ) ⧸ (lattice S).toAddSubgroup) ≃+ (∀ j,ZMod (m j)))
    (hinj : Function.Injective S) (hn : ∀ i,(S i).Nonempty)
    (d : ℕ) (hd : ∀ i,(S i).card≤d) (j : J) : m j∣2^(d-1) := by
  obtain ⟨q,hq⟩:=e.surjective (Pi.single j 1)
  have H := congrArg e (quotient_annihilated S hinj hn d hd q)
  rw [map_zsmul,map_zero,hq] at H
  have H' := congrFun H j
  simp only [Pi.smul_apply,Pi.single_eq_same,Pi.zero_apply,zsmul_one] at H'
  exact_mod_cast (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp H'

theorem cyclic_factor_power_two {J : Type*} [DecidableEq J] (m : J→ℕ)
    (e : ((ι→ℤ) ⧸ (lattice S).toAddSubgroup) ≃+ (∀ j,ZMod (m j)))
    (hinj : Function.Injective S) (hn : ∀ i,(S i).Nonempty)
    (d : ℕ) (hd : ∀ i,(S i).card≤d) (j : J) :
    ∃ k≤d-1,m j=2^k :=
  (Nat.dvd_prime_pow Nat.prime_two).mp (cyclic_factor_divides S m e hinj hn d hd j)

noncomputable def downwardQuotientEquiv (hinj : Function.Injective S) (hn : ∀ i,(S i).Nonempty)
    (hdown : ∀ T,supported S T→∃ a,S a=T) (d : ℕ) (hd : ∀ i,(S i).card≤d) :
    ((ι→ℤ) ⧸ (lattice S).toAddSubgroup) ≃+ (∀ i,ZMod (weight S i)) := by
  let e := zetaEquiv S hinj d hd
  have he : (coordinateLattice (weight S)).toAddSubgroup.map e.toAddEquiv.toAddMonoidHom =
      (lattice S).toAddSubgroup := by
    rw [downward_diagonal S hn hdown,Submodule.map_toAddSubgroup]
    rfl
  exact (QuotientAddGroup.congr (coordinateLattice (weight S)).toAddSubgroup (lattice S).toAddSubgroup
    e.toAddEquiv he).symm.trans ((QuotientAddGroup.quotientAddEquivOfEq
      (coordinateLattice_eq_ker (weight S))).trans
      (QuotientAddGroup.quotientKerEquivOfSurjective _ (residue_surjective (weight S) (fun _=>pow_pos (by decide) _))))

def supportRows : Finset (Finset α) :=
    Finset.univ.biUnion (fun i=> (S i).powerset.erase ∅)

omit [DecidableEq ι] in theorem supportRows_mem (T : Finset α) : T∈supportRows S ↔ supported S T := by
  classical
  simp [supportRows,supported,Finset.mem_erase,Finset.nonempty_iff_ne_empty,← exists_and_left]

omit [DecidableEq ι] in theorem supportRows_card_bound (d : ℕ) (hd : ∀ i,(S i).card≤d) :
    (supportRows S).card≤Fintype.card ι*(2^d-1) := by
  calc
    _≤∑ i : ι,((S i).powerset.erase ∅).card := Finset.card_biUnion_le
    _=∑ i : ι,(2^(S i).card-1) := by
      apply Finset.sum_congr rfl
      intro i hi
      rw [Finset.card_erase_of_mem (Finset.empty_mem_powerset _),Finset.card_powerset]
    _≤∑ _i : ι,(2^d-1) := by
      apply Finset.sum_le_sum
      intro i hi
      exact Nat.sub_le_sub_right (Nat.pow_le_pow_right (by decide) (hd i)) 1
    _=_ := by simp

end Pauli

#print axioms Pauli.quotient_annihilated
#print axioms Pauli.cyclic_factor_divides
#print axioms Pauli.cyclic_factor_power_two
#print axioms Pauli.supportRows_mem
#print axioms Pauli.supportRows_card_bound
#print axioms Pauli.downwardQuotientEquiv
