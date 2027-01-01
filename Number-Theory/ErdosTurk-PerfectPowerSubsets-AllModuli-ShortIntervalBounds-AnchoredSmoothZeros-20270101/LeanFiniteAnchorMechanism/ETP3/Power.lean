import ETP3.Anchor
import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Data.ZMod.Basic
open scoped BigOperators
namespace ETP3
noncomputable section
open Classical
def IsPower (m n : ℕ) : Prop := ∃ x : ℕ, n=x^m
def Smooth (P : Finset ℕ) (n : ℕ) : Prop := n.primeFactors ⊆ P
def valuationVec (P : Finset ℕ) (m n : ℕ) : P → ZMod m := fun p => n.factorization p
theorem isPower_iff_factorization_dvd {n m : ℕ} (hn : n ≠ 0) (_hm : 0<m) :
    IsPower m n ↔ ∀ p : ℕ, m ∣ n.factorization p := by
  constructor
  · rintro ⟨a,rfl⟩ p
    rw [Nat.factorization_pow, Finsupp.smul_apply, nsmul_eq_mul]
    exact dvd_mul_right m _
  · intro h
    let a := ∏ p ∈ n.primeFactors, p^(n.factorization p/m)
    refine ⟨a,?_⟩
    have hx : ∀ p : ℕ, (n.factorization p/m)*m=n.factorization p := fun p => Nat.div_mul_cancel (h p)
    unfold a
    rw [← Finset.prod_pow]
    simp_rw [← pow_mul, hx]
    exact (Nat.prod_factorization_pow_eq_self hn).symm
theorem product_smooth {P U : Finset ℕ} (hU : ∀ i ∈ U, i ≠ 0 ∧ Smooth P i) :
    Smooth P (∏ i ∈ U, i) := by
  intro p hp
  have hv : (∏ i ∈ U, i).factorization p ≠ 0 :=
    Finsupp.mem_support_iff.mp (show p ∈ (∏ i ∈ U, i).factorization.support by simpa using hp)
  rw [Nat.factorization_prod_apply (fun i hi => (hU i hi).1)] at hv
  by_contra hc
  apply hv
  refine Finset.sum_eq_zero fun i hi => ?_
  exact Finsupp.notMem_support_iff.mp (fun hp => hc ((hU i hi).2 (by simpa using hp)))
theorem valuation_sum_zero_iff {P U : Finset ℕ} {m : ℕ}
    (hm : 0<m) (hU : ∀ i ∈ U, i ≠ 0 ∧ Smooth P i) :
    (∑ i ∈ U, valuationVec P m i)=0 ↔ IsPower m (∏ i ∈ U,i) := by
  have hprod : (∏ i ∈ U,i) ≠ 0 := Finset.prod_ne_zero_iff.mpr fun i hi => (hU i hi).1
  rw [isPower_iff_factorization_dvd hprod hm]
  constructor
  · intro h p
    by_cases hp : p ∈ P
    · have hp' := congrFun h ⟨p,hp⟩
      simp only [Finset.sum_apply, valuationVec, Pi.zero_apply] at hp'
      rw [← Nat.cast_sum, ZMod.natCast_eq_zero_iff] at hp'
      simpa [Nat.factorization_prod_apply (fun i hi => (hU i hi).1)] using hp'
    · have hzero : (∏ i ∈ U,i).factorization p=0 :=
        Finsupp.notMem_support_iff.mp (fun hh => hp (product_smooth hU (by simpa using hh)))
      simp [hzero]
  · intro h
    funext p
    simp only [Finset.sum_apply, valuationVec, Pi.zero_apply]
    rw [← Nat.cast_sum, ZMod.natCast_eq_zero_iff, ← Nat.factorization_prod_apply (fun i hi => (hU i hi).1)]
    exact h p
def PowerAnchor (S : Finset ℕ) (m i : ℕ) : Prop :=
  ∃ U : Finset ℕ, U ⊆ S ∧ i ∈ U ∧ 2 ≤ U.card ∧
    (∀ j ∈ U, i ≤ j) ∧ IsPower m (∏ j ∈ U,j)
theorem powerAnchor_iff {P S : Finset ℕ} {m : ℕ} (hm : 0<m)
    (hS : ∀ i ∈ S, i ≠ 0 ∧ Smooth P i ∧ ¬IsPower m i) (i : ℕ) :
    PowerAnchor S m i ↔ GoodAnchor S (valuationVec P m) i := by
  constructor
  · rintro ⟨U,hU,hi,_,hmin,hpow⟩
    exact ⟨U,hU,hi,hmin, (valuation_sum_zero_iff hm (fun j hj => ⟨(hS j (hU hj)).1,(hS j (hU hj)).2.1⟩)).2 hpow⟩
  · rintro ⟨U,hU,hi,hmin,hzero⟩
    have hp := (valuation_sum_zero_iff hm (fun j hj => ⟨(hS j (hU hj)).1,(hS j (hU hj)).2.1⟩)).1 hzero
    refine ⟨U,hU,hi,?_,hmin,hp⟩
    by_contra! h
    have hc : 0<U.card := Finset.card_pos.mpr ⟨i,hi⟩
    obtain ⟨j,hj⟩ := Finset.card_eq_one.mp (show U.card=1 by omega)
    rw [hj] at hi hp
    simp at hi hp
    exact (hS i (hU (by simpa [hj] using hi))).2.2 (by simpa [hi] using hp)
theorem powerAnchor_count {P S : Finset ℕ} {m D : ℕ} (hm : 0<m)
    (hD : DavenportBound (P → ZMod m) D)
    (hS : ∀ i ∈ S, i ≠ 0 ∧ Smooth P i ∧ ¬IsPower m i) :
    (S.filter fun i => ¬PowerAnchor S m i).card ≤ D-1 := by
  have h := badAnchors_le hD S (valuationVec P m)
  simpa [badAnchors, powerAnchor_iff hm hS] using h
theorem simultaneous_power_anchors {P S M : Finset ℕ} (D : ℕ → ℕ)
    (hm : ∀ m ∈ M, 0<m) (hD : ∀ m ∈ M, DavenportBound (P → ZMod m) (D m))
    (hS : ∀ i ∈ S, i ≠ 0 ∧ Smooth P i ∧ ∀ m ∈ M, ¬IsPower m i) :
    S.card ≤ (commonAnchors M S (PowerAnchor S)).card + ∑ m ∈ M, (D m-1) := by
  apply card_commonAnchors_add
  intro m hmem
  exact powerAnchor_count (hm m hmem) (hD m hmem)
    (fun i hi => ⟨(hS i hi).1,(hS i hi).2.1,(hS i hi).2.2 m hmem⟩)
end
end ETP3

#print axioms ETP3.IsPower
#print axioms ETP3.Smooth
#print axioms ETP3.valuationVec
#print axioms ETP3.isPower_iff_factorization_dvd
#print axioms ETP3.product_smooth
#print axioms ETP3.valuation_sum_zero_iff
#print axioms ETP3.PowerAnchor
#print axioms ETP3.powerAnchor_iff
#print axioms ETP3.powerAnchor_count
#print axioms ETP3.simultaneous_power_anchors
