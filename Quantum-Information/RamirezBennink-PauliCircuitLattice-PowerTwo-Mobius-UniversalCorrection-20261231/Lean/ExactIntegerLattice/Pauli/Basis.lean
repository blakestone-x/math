import Pauli.Span
import Mathlib.LinearAlgebra.Pi
namespace Pauli
open scoped BigOperators
variable {α ι : Type*} [DecidableEq α] [Fintype ι] [DecidableEq ι]
variable (S : ι→Finset α)

def unitVec (a : ι) : ι→ℤ := Pi.single a 1

omit [Fintype ι] in theorem unit_apply (a i : ι) : unitVec a i=if i=a then 1 else 0 := by simp [unitVec,Pi.single_apply]

noncomputable def zeta : (ι→ℤ) →ₗ[ℤ] (ι→ℤ) where
  toFun v := ∑ a,v a • indicator S (S a)
  map_add' v w := by simp only [Pi.add_apply,add_smul,Finset.sum_add_distrib]
  map_smul' c v := by
    simp only [Pi.smul_apply,smul_eq_mul,RingHom.id_apply,mul_smul,Finset.smul_sum]

omit [DecidableEq ι] in theorem zeta_apply (v : ι→ℤ) (i : ι) :
    zeta S v i=∑ a, if S a⊆S i then v a else 0 := by
  change (∑ a,v a • indicator S (S a)) i=_
  rw [Finset.sum_apply]
  apply Finset.sum_congr rfl
  intro a ha
  by_cases h : S a⊆S i <;> simp [indicator,h]

theorem zeta_unit (a : ι) : zeta S (unitVec a)=indicator S (S a) := by
  change (∑ b,unitVec a b • indicator S (S b))=_
  rw [Finset.sum_eq_single a]
  · simp [unit_apply]
  · intro b hb hba
    simp [unit_apply,hba]
  · simp

theorem indicator_decompose (a : ι) :
    indicator S (S a)= unitVec a+
      ∑ b∈(Finset.univ:Finset ι).erase a, if S a⊆S b then unitVec b else 0 := by
  classical
  have H : indicator S (S a)=∑ b, if S a⊆S b then unitVec b else 0 := by
    funext i
    rw [Finset.sum_apply,Finset.sum_eq_single i]
    · by_cases h : S a⊆S i <;> simp [indicator,h,unit_apply]
    · intro b hb hbi
      by_cases h : S a⊆S b <;> simp [h,unit_apply,Ne.symm hbi]
    · simp
  rw [H,← Finset.sum_erase_add _ _ (Finset.mem_univ a)]
  simp [add_comm]

theorem unit_range (hinj : Function.Injective S) (d : ℕ) (hd : ∀ i,(S i).card≤d) :
    ∀ a,unitVec a∈LinearMap.range (zeta S) := by
  have H : ∀ k,∀ a, d-(S a).card=k → unitVec a∈LinearMap.range (zeta S) := by
    intro k
    induction k using Nat.strong_induction_on with
    | h k ih =>
      intro a ha
      let R := LinearMap.range (zeta S)
      have hrow : indicator S (S a)∈R := ⟨unitVec a,zeta_unit S a⟩
      have hsum : (∑ b∈(Finset.univ:Finset ι).erase a,
          if S a⊆S b then unitVec b else 0)∈R := by
        apply R.sum_mem
        intro b hb
        by_cases hh : S a⊆S b
        · rw [if_pos hh]
          have hbne : b≠a := (Finset.mem_erase.mp hb).1
          have Hs : S a ⊂ S b := Finset.ssubset_iff_subset_ne.mpr ⟨hh,fun h=>hbne (hinj h.symm)⟩
          have Hc := Finset.card_lt_card Hs
          have hlt : d-(S b).card < k := by have := hd b; omega
          exact ih _ hlt b rfl
        · rw [if_neg hh]
          exact R.zero_mem
      have He := indicator_decompose S a
      have Hu : unitVec a=indicator S (S a)-
          ∑ b∈(Finset.univ:Finset ι).erase a, if S a⊆S b then unitVec b else 0 := by rw [He]; abel
      rw [Hu]
      exact R.sub_mem hrow hsum
  exact fun a=>H _ a rfl

theorem sum_units (v : ι→ℤ) : ∑ a,v a • unitVec a=v := by
  funext i
  rw [Finset.sum_apply,Finset.sum_eq_single i]
  · simp [unit_apply]
  · intro b hb hbi
    simp [unit_apply,Ne.symm hbi]
  · simp

theorem zeta_surjective (hinj : Function.Injective S) (d : ℕ) (hd : ∀ i,(S i).card≤d) :
    Function.Surjective (zeta S) := by
  intro y
  have H : y∈LinearMap.range (zeta S) := by
    rw [← sum_units y]
    exact (LinearMap.range (zeta S)).sum_mem (fun a _=>
      (LinearMap.range (zeta S)).smul_mem _ (unit_range S hinj d hd a))
  exact H

omit [DecidableEq ι] in theorem zeta_injective (hinj : Function.Injective S) : Function.Injective (zeta S) := by
  intro v w H
  have H0 : zeta S (v-w)=0 := by rw [map_sub,H,sub_self]
  let u := v-w
  have Hu : ∀ a,u a=0 := by
    have IH : ∀ k,∀ a,(S a).card=k→u a=0 := by
      intro k
      induction k using Nat.strong_induction_on with
      | h k ih =>
        intro a ha
        have H := congrFun H0 a
        change zeta S u a=0 at H
        rw [zeta_apply] at H
        have HH : (∑ b, if S b⊆S a then u b else 0)=u a := by
          rw [Finset.sum_eq_single a]
          · simp
          · intro b hb hba
            by_cases hs : S b⊆S a
            · rw [if_pos hs]
              have Hs : S b ⊂ S a := Finset.ssubset_iff_subset_ne.mpr ⟨hs,fun h=>hba (hinj h)⟩
              exact ih _ (by rw [← ha]; exact Finset.card_lt_card Hs) b rfl
            · simp [hs]
          · simp
        rw [HH] at H
        exact H
    exact fun a=>IH _ a rfl
  funext a
  exact sub_eq_zero.mp (Hu a)

noncomputable def zetaEquiv (hinj : Function.Injective S) (d : ℕ) (hd : ∀ i,(S i).card≤d) :
    (ι→ℤ) ≃ₗ[ℤ] (ι→ℤ) :=
    LinearEquiv.ofBijective (zeta S) ⟨zeta_injective S hinj,zeta_surjective S hinj d hd⟩

omit [Fintype ι] [DecidableEq ι] in theorem scaled_indicator (hn : ∀ i,(S i).Nonempty) (d : ℕ) (hd : ∀ i,(S i).card≤d) (a : ι) :
    (2:ℤ)^(d-1) • indicator S (S a)∈lattice S := by
  have H : d-1=(d-(S a).card)+((S a).card-1) := by
    have := hd a
    have := Finset.card_pos.mpr (hn a)
    omega
  rw [H,pow_add,mul_smul]
  exact (lattice S).smul_mem _ (supported_row_mem S (S a) (hn a))

theorem scaled_full_lattice (hinj : Function.Injective S) (hn : ∀ i,(S i).Nonempty)
    (d : ℕ) (hd : ∀ i,(S i).card≤d) (x : ι→ℤ) :
    (2:ℤ)^(d-1) • x∈lattice S := by
  obtain ⟨u,rfl⟩ := zeta_surjective S hinj d hd x
  change (2:ℤ)^(d-1) • (∑ a,u a • indicator S (S a))∈lattice S
  rw [Finset.smul_sum]
  apply (lattice S).sum_mem
  intro a ha
  rw [smul_comm ((2:ℤ)^(d-1)) (u a)]
  exact (lattice S).smul_mem _ (scaled_indicator S hn d hd a)

end Pauli

#print axioms Pauli.unit_apply
#print axioms Pauli.zeta_apply
#print axioms Pauli.zeta_unit
#print axioms Pauli.indicator_decompose
#print axioms Pauli.unit_range
#print axioms Pauli.sum_units
#print axioms Pauli.zeta_surjective
#print axioms Pauli.zeta_injective
#print axioms Pauli.scaled_indicator
#print axioms Pauli.scaled_full_lattice
#print axioms Pauli.zetaEquiv
