import Pauli.Basis
import Mathlib.GroupTheory.Index
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Nat.Prime.Basic
namespace Pauli
open scoped BigOperators
variable {α ι : Type*} [DecidableEq α] [Fintype ι] [DecidableEq ι]
variable (S : ι→Finset α)

def residue (m : ι→ℕ) : (ι→ℤ) →+ (∀ i,ZMod (m i)) where
  toFun x i := x i
  map_zero' := by funext i; simp
  map_add' x y := by funext i; simp

omit [Fintype ι] [DecidableEq ι] in theorem residue_ker_iff (m : ι→ℕ) (x : ι→ℤ) :
    x∈(residue m).ker ↔ ∀ i,(m i:ℤ)∣x i := by
  change (residue m x=0) ↔ _
  rw [funext_iff]
  exact forall_congr' fun i=>ZMod.intCast_zmod_eq_zero_iff_dvd _ _

omit [Fintype ι] [DecidableEq ι] in theorem residue_surjective (m : ι→ℕ) (hm : ∀ i,0<m i) :
    Function.Surjective (residue m) := by
  intro y
  refine ⟨fun i=>(y i).val,?_⟩
  funext i
  letI : NeZero (m i) := ⟨Nat.ne_of_gt (hm i)⟩
  change (((y i).val:ℤ):ZMod (m i))=y i
  rw [Int.cast_natCast,ZMod.natCast_zmod_val]

theorem residue_index (m : ι→ℕ) (hm : ∀ i,0<m i) :
    (residue m).ker.index=∏ i,m i := by
  letI : ∀ i,NeZero (m i) := fun i=>⟨Nat.ne_of_gt (hm i)⟩
  change ((⊥ : AddSubgroup (∀ i,ZMod (m i))).comap (residue m)).index=_
  rw [AddSubgroup.index_comap_of_surjective _ (residue_surjective m hm),AddSubgroup.index_bot]
  simp [Nat.card_eq_fintype_card,Fintype.card_pi,ZMod.card]

noncomputable def periodIndex : ℕ := (lattice S).toAddSubgroup.index

theorem period_index_dvd (hinj : Function.Injective S) (hn : ∀ i,(S i).Nonempty)
    (d : ℕ) (hd : ∀ i,(S i).card≤d) :
    periodIndex S ∣ 2^((d-1)*Fintype.card ι) := by
  let m : ι→ℕ := fun _=>2^(d-1)
  have H : (residue m).ker≤(lattice S).toAddSubgroup := by
    intro y hy
    have H := (residue_ker_iff m y).mp hy
    choose x hx using H
    have he : y=(2:ℤ)^(d-1) • x := by
      funext i
      have hi := hx i
      simpa [m] using hi
    rw [he]
    exact scaled_full_lattice S hinj hn d hd x
  have hdvd := AddSubgroup.index_dvd_of_le H
  rw [residue_index m (fun _=>pow_pos (by decide) _)] at hdvd
  change periodIndex S ∣ ∏ i,m i at hdvd
  simpa [m,Finset.prod_const,← pow_mul] using hdvd

theorem period_index_power_two (hinj : Function.Injective S) (hn : ∀ i,(S i).Nonempty)
    (d : ℕ) (hd : ∀ i,(S i).card≤d) :
    ∃ k≤(d-1)*Fintype.card ι, periodIndex S=2^k :=
  (Nat.dvd_prime_pow Nat.prime_two).mp (period_index_dvd S hinj hn d hd)

theorem period_index_positive (hinj : Function.Injective S) (hn : ∀ i,(S i).Nonempty)
    (d : ℕ) (hd : ∀ i,(S i).card≤d) : 0<periodIndex S := by
  obtain ⟨k,hk,H⟩ := period_index_power_two S hinj hn d hd
  rw [H]
  exact pow_pos (by decide) _

end Pauli

#print axioms Pauli.residue_ker_iff
#print axioms Pauli.residue_surjective
#print axioms Pauli.residue_index
#print axioms Pauli.period_index_dvd
#print axioms Pauli.period_index_power_two
#print axioms Pauli.period_index_positive
