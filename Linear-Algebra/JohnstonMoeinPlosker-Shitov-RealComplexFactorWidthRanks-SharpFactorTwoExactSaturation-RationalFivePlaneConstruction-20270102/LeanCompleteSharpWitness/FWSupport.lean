import FWPlane

noncomputable section
open scoped Matrix

namespace FactorWidth
open Matrix

def width {α K : Type*} [Fintype α] [Zero K] [DecidableEq K] (z : α→K) : ℕ :=
  ∑ a, if z a=0 then 0 else 1

def zeros {α K : Type*} [Fintype α] [Zero K] [DecidableEq K] (z : α→K) : ℕ :=
  ∑ a, if z a=0 then 1 else 0

theorem width_eq_support {α K : Type*} [Fintype α] [Zero K] [DecidableEq K] (z : α→K) :
    width z = (Finset.univ.filter (fun a=>z a≠0)).card := by
  unfold width
  calc
    _ = ∑ a, if z a≠0 then (1:ℕ) else 0 := by
      apply Finset.sum_congr rfl
      intro a _
      by_cases h : z a=0 <;> simp [h]
    _ = _ := Finset.sum_boole _ _

theorem width_add_zeros {α K : Type*} [Fintype α] [Zero K] [DecidableEq K] (z : α→K) :
    width z+zeros z=Fintype.card α := by
  unfold width zeros
  rw [← Finset.sum_add_distrib]
  calc
    _ = ∑ _a : α, (1:ℕ) := by
      apply Finset.sum_congr rfl
      intro a _
      by_cases h : z a=0 <;> simp [h]
    _ = _ := by simp

theorem quadratic_three_roots {K : Type*} [Field K] {a b c s t u : K}
    (hst : s≠t) (hsu : s≠u) (htu : t≠u)
    (hs : a+s*b+s^2*c=0) (ht : a+t*b+t^2*c=0) (hu : a+u*b+u^2*c=0) :
    a=0 ∧ b=0 ∧ c=0 := by
  have h1 : (s-t)*(b+(s+t)*c)=0 := by linear_combination hs-ht
  have h2 : (s-u)*(b+(s+u)*c)=0 := by linear_combination hs-hu
  have h1' := (mul_eq_zero.mp h1).resolve_left (sub_ne_zero.mpr hst)
  have h2' := (mul_eq_zero.mp h2).resolve_left (sub_ne_zero.mpr hsu)
  have hc : (t-u)*c=0 := by linear_combination h1'-h2'
  have hc' := (mul_eq_zero.mp hc).resolve_left (sub_ne_zero.mpr htu)
  rw [hc',mul_zero,add_zero] at h1'
  exact ⟨by simpa [hc',h1'] using hs,h1',hc'⟩

theorem row_eval {K : Type*} [Field K] [CharZero K] (z : Fin 5→K) (j : Fin 5) (t : Fin 11) :
    (WK K *ᵥ z) (j,t) = (BK K j *ᵥ z) 0 + (t.val:K)*(BK K j *ᵥ z) 1 + (t.val:K)^2*(BK K j *ᵥ z) 2 := by
  change (∑ a : Fin 5, ((B j 0 a + (t.val:ℤ)*B j 1 a + (t.val:ℤ)^2*B j 2 a : ℤ):K)*z a) = _
  push_cast
  simp only [Matrix.mulVec,dotProduct,BK,Matrix.map_apply]
  change (∑ a : Fin 5, ((B j 0 a:K)+(t.val:K)*(B j 1 a:K)+(t.val:K)^2*(B j 2 a:K))*z a)=_
  simp_rw [add_mul,Finset.sum_add_distrib,mul_assoc,Finset.mul_sum]
  rfl

theorem zeros_eq_filter {α K : Type*} [Fintype α] [Zero K] [DecidableEq K] (z : α→K) :
    zeros z = (Finset.univ.filter (fun a=>z a=0)).card := by
  unfold zeros
  exact Finset.sum_boole _ _

theorem plane_or_at_most_two {K : Type*} [Field K] [CharZero K] [DecidableEq K]
    (z : Fin 5→K) (j : Fin 5) (h : BK K j *ᵥ z ≠ 0) :
    zeros (fun t : Fin 11=>(WK K *ᵥ z) (j,t)) ≤ 2 := by
  rw [zeros_eq_filter]
  by_contra! hbad
  obtain ⟨s,t,u,hs,ht,hu,hst,hsu,htu⟩ := Finset.two_lt_card_iff.mp hbad
  have hs' : (WK K *ᵥ z) (j,s)=0 := (Finset.mem_filter.mp hs).2
  have ht' : (WK K *ᵥ z) (j,t)=0 := (Finset.mem_filter.mp ht).2
  have hu' : (WK K *ᵥ z) (j,u)=0 := (Finset.mem_filter.mp hu).2
  rw [row_eval] at hs' ht' hu'
  have neCast (a b : Fin 11) (hab : a≠b) : (a.val:K)≠(b.val:K) := fun he=>hab (Fin.ext (Nat.cast_injective he))
  obtain ⟨h0,h1,h2⟩ := quadratic_three_roots (neCast s t hst) (neCast s u hsu) (neCast t u htu) hs' ht' hu'
  apply h
  funext i
  fin_cases i <;> assumption

theorem zeros_product {K : Type*} [Field K] [CharZero K] [DecidableEq K]
    (z : Fin 5→K) :
    zeros (WK K *ᵥ z) = ∑ j : Fin 5,zeros (fun t : Fin 11=>(WK K *ᵥ z) (j,t)) := by
  unfold zeros
  rw [Fintype.sum_prod_type]

theorem width_iff_annihilator {K : Type*} [Field K] [CharZero K] [DecidableEq K]
    (z : Fin 5→K) :
    width (WK K *ᵥ z) ≤ 44 ↔ ∃ j : Fin 5,BK K j *ᵥ z=0 := by
  have ht := width_add_zeros (WK K *ᵥ z)
  have ht' : width (WK K *ᵥ z)+zeros (WK K *ᵥ z)=55 := by simpa using ht
  constructor
  · intro hw
    by_contra! hn
    have hsum : (∑ j : Fin 5,zeros (fun t : Fin 11=>(WK K *ᵥ z) (j,t))) ≤ ∑ _j : Fin 5,(2:ℕ) :=
      Finset.sum_le_sum (fun j _=>plane_or_at_most_two z j (hn j))
    rw [← zeros_product] at hsum
    simp at hsum
    omega
  · rintro ⟨j,hj⟩
    have hzero : zeros (fun t : Fin 11=>(WK K *ᵥ z) (j,t))=11 := by
      unfold zeros
      simp [row_eval,hj]
    have hb := Finset.single_le_sum (f:=fun j : Fin 5=>zeros (fun t : Fin 11=>(WK K *ᵥ z) (j,t)))
      (fun j _=>Nat.zero_le _) (Finset.mem_univ j)
    change zeros (fun t : Fin 11=>(WK K *ᵥ z) (j,t)) ≤ _ at hb
    rw [← zeros_product,hzero] at hb
    omega

theorem width_iff_plane {K : Type*} [Field K] [CharZero K] [DecidableEq K] (z : Fin 5→K) :
    width (WK K *ᵥ z) ≤ 44 ↔ ∃ j : Fin 5,∃ u : Fin 2→K,PK K j *ᵥ u=z := by
  rw [width_iff_annihilator]
  exact exists_congr (fun j=>plane_iff j z)

end FactorWidth

#print axioms FactorWidth.width
#print axioms FactorWidth.zeros
#print axioms FactorWidth.width_eq_support
#print axioms FactorWidth.width_add_zeros
#print axioms FactorWidth.quadratic_three_roots
#print axioms FactorWidth.row_eval
#print axioms FactorWidth.zeros_eq_filter
#print axioms FactorWidth.plane_or_at_most_two
#print axioms FactorWidth.zeros_product
#print axioms FactorWidth.width_iff_annihilator
#print axioms FactorWidth.width_iff_plane
