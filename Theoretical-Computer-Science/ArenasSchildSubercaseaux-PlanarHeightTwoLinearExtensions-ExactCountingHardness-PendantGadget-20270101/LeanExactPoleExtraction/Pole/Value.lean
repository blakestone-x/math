import Pole.Limit
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Data.Nat.Factorial.BigOperators
namespace Pole
noncomputable section
open Classical Finset Filter Topology
variable {U : Type*} [Fintype U] {n h : ℕ}
theorem exact_cover_after (S : Fin n→Finset U) (σ : Equiv.Perm (Fin n))
    (hc : exactCover S (pref σ h) h) {k : ℕ} (hk : h≤k) : coveredPrefix S σ k=Finset.univ := by
  apply Finset.eq_univ_of_forall
  intro u
  apply cover_mono S (prefix_mono σ hk)
  rw [hc.2]
  exact Finset.mem_univ u

theorem regularFactor_top (S : Fin n→Finset U) (hS : ∀ i,(S i).card=3) (hm : Fintype.card U=3*h)
    (hn : h≤n) (σ : Equiv.Perm (Fin n)) (hc : exactCover S (pref σ h) h)
    (k : ℕ) : regularFactor S σ Finset.univ k t0=if k≤h then (k:ℝ)⁻¹ else ((k-h:ℕ):ℝ)⁻¹ := by
  unfold regularFactor
  by_cases hk : k≤h
  · simp [hk,exact_vanish_below S hS hm σ hc hk hn]
  · have hv := no_vanish_above S hS hm σ (Finset.univ : Finset U) (lt_of_not_ge hk)
    simp only [hv,hk,ite_false]
    have hu := exact_cover_after S σ hc (le_of_lt (lt_of_not_ge hk))
    unfold den c d
    rw [hu]
    simp [hm,t0,Nat.cast_sub (le_of_lt (lt_of_not_ge hk))]
    ring_nf

theorem prod_Icc_reciprocal (h : ℕ) : (∏ k∈Finset.Icc 1 h, (k:ℝ)⁻¹)=((h.factorial:ℕ):ℝ)⁻¹ := by
  rw [←Finset.Ico_add_one_right_eq_Icc,←Finset.prod_Ico_add' (fun k : ℕ=>(k:ℝ)⁻¹) 0 h 1]
  simp only [Nat.Ico_zero_eq_range, Nat.cast_add,Nat.cast_one]
  rw [Finset.prod_inv_distrib]
  norm_cast
  rw [Finset.prod_range_add_one_eq_factorial]

theorem reciprocal_tail (h n : ℕ) (hn : h≤n) :
    (∏ k∈Finset.Ioc h n,((k-h:ℕ):ℝ)⁻¹)=(((n-h).factorial:ℕ):ℝ)⁻¹ := by
  rw [←Finset.Icc_add_one_left_eq_Ioc,←Finset.Ico_add_one_right_eq_Icc]
  have he : h+1=1+h := Nat.add_comm _ _
  have hn' : n+1=(n-h+1)+h := by omega
  rw [he,hn',Finset.prod_Ico_add_right_sub_eq (f:=fun k : ℕ=>(k:ℝ)⁻¹)]
  rw [Finset.Ico_add_one_right_eq_Icc,prod_Icc_reciprocal]

theorem regular_top_value (S : Fin n→Finset U) (hS : ∀ i,(S i).card=3) (hm : Fintype.card U=3*h)
    (hpos : 0<h) (hn : h≤n) (σ : Equiv.Perm (Fin n)) (hc : exactCover S (pref σ h) h) :
    regularTerm S σ Finset.univ h t0=(3:ℝ)^(Fintype.card U)/((h.factorial:ℝ)*(n-h).factorial) := by
  have hv := (vanIndices_top_iff S hS hm hpos hn σ Finset.univ).2 ⟨rfl,hc⟩
  unfold regularTerm
  rw [hv,Nat.sub_self,pow_zero,one_mul]
  have hm' : (-1/t0:ℝ)=3 := by norm_num [t0]
  rw [hm',Finset.card_univ]
  rw [Finset.prod_congr rfl (fun k _=>regularFactor_top S hS hm hn σ hc k),Finset.prod_ite]
  have hfilter1 : (Finset.Icc 1 n).filter (fun k=>k≤h)=Finset.Icc 1 h := by
    ext k; simp only [Finset.mem_filter,Finset.mem_Icc]; omega
  have hfilter2 : (Finset.Icc 1 n).filter (fun k=>¬k≤h)=Finset.Ioc h n := by
    ext k; simp only [Finset.mem_filter,Finset.mem_Icc,Finset.mem_Ioc]; omega
  rw [hfilter1,hfilter2,prod_Icc_reciprocal,reciprocal_tail h n hn]
  ring

theorem regular_zero_if_not_top (S : Fin n→Finset U) (hS : ∀ i,(S i).card=3) (hm : Fintype.card U=3*h)
    (hpos : 0<h) (hn : h≤n) (σ : Equiv.Perm (Fin n)) (J : Finset U)
    (hbad : ¬(J=Finset.univ∧exactCover S (pref σ h) h)) : regularTerm S σ J h t0=0 := by
  have hv := vanIndices_card_le S hS hm σ J
  have hne : (vanIndices S σ J).card≠h := fun he=>hbad ((vanIndices_top_iff S hS hm hpos hn σ J).mp he)
  have hp : 0<h-(vanIndices S σ J).card := by omega
  unfold regularTerm
  have hz : 1+3*t0=0 := by norm_num [t0]
  rw [hz,zero_pow hp.ne',zero_mul]
end
end Pole

#print axioms Pole.exact_cover_after
#print axioms Pole.regularFactor_top
#print axioms Pole.prod_Icc_reciprocal
#print axioms Pole.reciprocal_tail
#print axioms Pole.regular_top_value
#print axioms Pole.regular_zero_if_not_top
