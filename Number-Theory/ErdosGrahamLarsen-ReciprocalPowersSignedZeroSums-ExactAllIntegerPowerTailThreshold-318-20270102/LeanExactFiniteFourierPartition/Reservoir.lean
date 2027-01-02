import Mathlib.Algebra.GCDMonoid.FinsetLemmas
import Mathlib.Data.Nat.GCD.BigOperators
import Mathlib.Data.Finset.Powerset
import Mathlib.Tactic
open scoped BigOperators
namespace Erdos318
noncomputable def productCode (b : ℕ) (S : Finset ℕ) : ℕ := b*∏ q∈S,q
noncomputable def mixedReservoir (B Q : Finset ℕ) : Finset ℕ :=
  ((B ×ˢ (Q.powerset.filter Finset.Nonempty))).image (fun p=>productCode p.1 p.2)
noncomputable def reservoir (B Q pure : Finset ℕ) : Finset ℕ := mixedReservoir B Q ∪ pure
theorem mixed_mem_iff (B Q : Finset ℕ) (n : ℕ) :
    n∈mixedReservoir B Q ↔ ∃ b∈B,∃ S⊆Q,S.Nonempty ∧ n=productCode b S := by
  classical
  unfold mixedReservoir
  constructor
  · rintro hn
    obtain ⟨⟨b,S⟩,hp,he⟩ := Finset.mem_image.mp hn
    have hh := Finset.mem_product.mp hp
    have hS := Finset.mem_filter.mp hh.2
    exact ⟨b,hh.1,S,Finset.mem_powerset.mp hS.1,hS.2,he.symm⟩
  · rintro ⟨b,hb,S,hS,hne,rfl⟩
    exact Finset.mem_image.mpr ⟨(b,S),Finset.mem_product.mpr ⟨hb,Finset.mem_filter.mpr ⟨Finset.mem_powerset.mpr hS,hne⟩⟩,rfl⟩
theorem productCode_injective {B Q : Finset ℕ}
    (hQpos : ∀ q∈Q,1<q)
    (hpair : ∀ q∈Q,∀ r∈Q,q≠r→Nat.Coprime q r)
    (hcop : ∀ b∈B,∀ q∈Q,Nat.Coprime b q)
    {b c : ℕ} (hb : b∈B) (hc : c∈B) {S T : Finset ℕ} (hS : S⊆Q) (hT : T⊆Q)
    (heq : productCode b S=productCode c T) : b=c ∧ S=T := by
  unfold productCode at heq
  have hsubset (b c : ℕ) (hb : b∈B) (hc : c∈B) (S T : Finset ℕ)
      (hS : S⊆Q) (hT : T⊆Q) (h : b*(∏ q∈S,q)=c*(∏ q∈T,q)) : S⊆T := by
    intro p hp
    by_contra hn
    have hd : p∣c*(∏ q∈T,q) := by
      rw [←h]
      exact (Finset.dvd_prod_of_mem id hp).trans (dvd_mul_left _ _)
    have hpT : Nat.Coprime p (∏ q∈T,q) := Nat.coprime_prod_right_iff.mpr
      (fun q hq=>hpair p (hS hp) q (hT hq) (by intro h; subst q; contradiction))
    have hpC := (hcop c hc p (hS hp)).symm
    have hcoprime := hpC.mul_right hpT
    have hp1 := Nat.eq_one_of_dvd_coprimes hcoprime dvd_rfl hd
    have hpgt := hQpos p (hS hp)
    omega
  have hST : S=T := Finset.Subset.antisymm (hsubset b c hb hc S T hS hT heq) (hsubset c b hc hb T S hT hS heq.symm)
  refine ⟨?_,hST⟩
  rw [hST] at heq
  have hpos : 0<∏ q∈T,q := Finset.prod_pos (fun q hq=>by have := hQpos q (hT hq); omega)
  exact Nat.eq_of_mul_eq_mul_right hpos heq
theorem reservoir_lcm {B Q pure : Finset ℕ} (h1 : 1∈B) (hq : Q.Nonempty) (hpure : pure⊆B)
    (hcop : ∀ b∈B,∀ q∈Q,Nat.Coprime b q) :
    (reservoir B Q pure).lcm id=(B.lcm id)*(∏ q∈Q,q) := by
  classical
  let D := reservoir B Q pure
  have hDL : D.lcm id ∣ (B.lcm id)*(∏ q∈Q,q) := by
    apply Finset.lcm_dvd
    intro n hn
    rcases Finset.mem_union.mp hn with hm|hp
    · obtain ⟨b,hb,S,hS,hne,he⟩ := (mixed_mem_iff B Q n).mp hm
      rw [he,productCode]
      exact mul_dvd_mul (Finset.dvd_lcm hb) (Finset.prod_dvd_prod_of_subset S Q id hS)
    · exact (Finset.dvd_lcm (hpure hp)).trans (dvd_mul_right _ _)
  have hBD : B.lcm id ∣ D.lcm id := by
    obtain ⟨q,hq⟩ := hq
    apply Finset.lcm_dvd
    intro b hb
    have hmem : b*q∈D := Finset.mem_union_left _ ((mixed_mem_iff B Q _).mpr
      ⟨b,hb,{q},Finset.singleton_subset_iff.mpr hq,Finset.singleton_nonempty _,by simp [productCode]⟩)
    exact (dvd_mul_right b q).trans (Finset.dvd_lcm hmem)
  have hQD : (∏ q∈Q,q)∣D.lcm id := by
    apply Finset.dvd_lcm
    exact Finset.mem_union_left _ ((mixed_mem_iff B Q _).mpr ⟨1,h1,Q,Finset.Subset.rfl,hq,by simp [productCode]⟩)
  have hrel : Nat.Coprime (B.lcm id) (∏ q∈Q,q) := by
    apply Nat.Coprime.of_dvd_left (Finset.lcm_dvd_prod B id)
    apply Nat.coprime_prod_left_iff.mpr
    intro b hb
    exact Nat.coprime_prod_right_iff.mpr (fun q hq=>hcop b hb q hq)
  exact Nat.dvd_antisymm hDL (hrel.mul_dvd_of_dvd_of_dvd hBD hQD)
end Erdos318

#print axioms Erdos318.productCode
#print axioms Erdos318.mixedReservoir
#print axioms Erdos318.reservoir
#print axioms Erdos318.mixed_mem_iff
#print axioms Erdos318.productCode_injective
#print axioms Erdos318.reservoir_lcm
