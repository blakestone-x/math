import ChebyshevInput
import CriticalOverlap
open scoped BigOperators
open Finset Filter
open scoped Topology
namespace Erdos783
noncomputable section
theorem uncovered_mono (A B:Finset ℕ) (N:ℕ) (h:B⊆A) :
    uncovered A N≤uncovered B N := by
  unfold uncovered
  apply div_le_div_of_nonneg_right _ (by positivity)
  exact_mod_cast card_le_card (show (sample N).filter (fun m=>active A m=∅) ⊆
      (sample N).filter (fun m=>active B m=∅) from by
    intro m hm
    have hs := mem_filter.1 hm
    refine mem_filter.2 ⟨hs.1,?_⟩
    apply subset_empty.1
    rw [←hs.2]
    intro a ha
    exact mem_filter.2 ⟨h (mem_filter.1 ha).1,(mem_filter.1 ha).2⟩)
theorem moment_floor_loss (A:Finset ℕ) (N:ℕ)
    (h:∀ a∈A,∀ b∈A,a≠b→a.Coprime b)
    (hp:∀ a∈A,0<a) (hN:0<N) :
    mass A-moment A N 1≤(A.card:ℝ)/N := by
  rw [moment_joint A N 1 h,powersetCard_one,sum_map]
  unfold mass
  rw [←sum_sub_distrib]
  have he : (∑ a∈A, (1:ℝ)/N) = (A.card:ℝ)/N := by simp [div_eq_mul_inv,nsmul_eq_mul]
  rw [←he]
  apply sum_le_sum
  intro a ha
  change (a:ℝ)⁻¹-joint N {a}≤1/N
  have H := floor_error N a hN (hp a ha)
  unfold joint
  rw [prod_singleton]
  linarith
theorem pair_free_overlap (A:Finset ℕ) (N:ℕ)
    (h:∀ a∈A,∀ b∈A,a≠b→a.Coprime b)
    (hprod:∀ a∈A,∀ b∈A,a≠b→N<a*b) :
    overlap A N=0 := by
  unfold overlap
  have hz : ∑ m∈sample N, (((active A m).card-1:ℕ):ℝ)=0 := by
    apply sum_eq_zero
    intro m hm
    have hcard : (active A m).card≤1 := by
      rw [card_le_one]
      intro a ha b hb
      by_contra! H
      obtain ⟨haA,had⟩ := mem_filter.1 ha
      obtain ⟨hbA,hbd⟩ := mem_filter.1 hb
      have hd := (h a haA b hbA H).mul_dvd_of_dvd_of_dvd had hbd
      have hM := mem_Ioc.1 hm
      exact (not_lt_of_ge ((Nat.le_of_dvd hM.1 hd).trans hM.2)) (hprod a haA b hbA H)
    simp [Nat.sub_eq_zero_of_le hcard]
  rw [hz,zero_div]
theorem tail_no_pairs (A:Finset ℕ) (N:ℕ) :
    ∀ a∈primeTail A N,∀ b∈primeTail A N,a≠b→N<a*b := by
  intro a ha b hb _
  have ha' := (mem_filter.1 ha).2.2
  have hb' := (mem_filter.1 hb).2.2
  rcases le_total a b with h|h
  · exact ha'.trans_le (Nat.mul_le_mul_left a h)
  · exact hb'.trans_le (Nat.mul_le_mul_right b h)
theorem converse_tail_bound (A:Finset ℕ) (N:ℕ) (C:ℝ)
    (hA:Admissible A N C) (hN:0<N) :
    deficit A N C≤C-mass (primeTail A N)+(A.card:ℝ)/N := by
  let T := primeTail A N
  have hT : T⊆A := filter_subset _ _
  have h := hA.2.1
  have ht : ∀ a∈T,∀ b∈T,a≠b→a.Coprime b := fun a ha b hb => h a (hT ha) b (hT hb)
  have hp : ∀ a∈T,0<a := fun a ha => by have := (hA.1 a (hT ha)).1; omega
  have H := uncovered_mono A T N hT
  have Hf := moment_floor_loss T N ht hp hN
  have Hd := exact_deficit T N C hN
  have H0 := pair_free_overlap T N ht (tail_no_pairs A N)
  have Hcard := div_le_div_of_nonneg_right
    (show (T.card:ℝ)≤A.card by exact_mod_cast card_le_card hT) (show 0≤(N:ℝ) by positivity)
  change deficit A N C≤C-mass T+(A.card:ℝ)/N
  unfold deficit at Hd ⊢
  linarith
theorem converse_singleton_bound (A:Finset ℕ) (N:ℕ) (C:ℝ)
    (hN:0<N) (h : ∃ a:ℕ, 2≤a ∧ (a:ℝ)⁻¹=C ∧ A={a}) :
    deficit A N C≤(A.card:ℝ)/N := by
  obtain ⟨a,ha,heq,rfl⟩ := h
  have hh : ∀ x∈({a}:Finset ℕ),∀ y∈({a}:Finset ℕ),x≠y→x.Coprime y := by simp
  have hp : ∀ x∈({a}:Finset ℕ),0<x := by simpa using (show 0<a by omega)
  have Hf := moment_floor_loss {a} N hh hp hN
  have Hd := exact_deficit {a} N C hN
  have H0 : overlap {a} N=0 := pair_free_overlap {a} N hh (by simp)
  have hm : mass {a}=C := by simp [mass,heq]
  linarith
def singletonBranch (A:Finset ℕ) (C:ℝ) : Prop :=
  ∃ a:ℕ, 2≤a ∧ (a:ℝ)⁻¹=C ∧ A={a}
def classificationError (A:Finset ℕ) (N:ℕ) (C:ℝ) : ℝ := by
  classical
  exact if singletonBranch A C then 0 else C-mass (primeTail A N)
theorem exact_classification_comparison (C:ℝ) (hC0:0<C) (hC1:C≤Real.log 2) :
    ∃ K:ℝ, 0<K ∧ ∃ N0:ℕ, 0<N0 ∧ ∀ N≥N0, ∀ A:Finset ℕ, Admissible A N C →
      let D := deficit A N C
      let e := classificationError A N C
      0≤D ∧ 0≤e ∧ e≤K*(Real.sqrt D+logError N) ∧ D≤e+(A.card:ℝ)/N := by
  classical
  obtain ⟨K,d,hK,hd,N0,H⟩ := small_budget_theorem1 C hC0 hC1
  refine ⟨K,hK,max 2 N0,by omega,?_⟩
  intro N hN A hA
  have hN' : N0≤N := (le_max_right _ _).trans hN
  have hpN : 0<N := by omega
  have hCp : C<3 := by
    have hr := Real.log_le_sub_one_of_pos (by norm_num : 0<(2:ℝ))
    linarith
  have h := main_pair_deficit A N C hA.2.1 (fun a ha=>by have := (hA.1 a ha).1; omega) hpN hA.2.2 hCp
  have hlog : 0≤logError N := by unfold logError; exact inv_nonneg.2 (Real.log_nonneg (by exact_mod_cast (show 1≤N by omega)))
  unfold classificationError
  by_cases Hs : singletonBranch A C
  · rw [if_pos Hs]
    exact ⟨h.1,le_rfl,by positivity,by simpa using converse_singleton_bound A N C hpN Hs⟩
  · rw [if_neg Hs]
    rcases H N hN' A hA with H'|H'
    · exact ⟨h.1,H'.2.1,H'.2.2,converse_tail_bound A N C hA hpN⟩
    · exact (Hs H'.2).elim
theorem logError_tendsto : Tendsto logError atTop (𝓝 0) :=
  tendsto_inv_atTop_zero.comp (Real.tendsto_log_atTop.comp tendsto_natCast_atTop_atTop)
theorem coprime_card_error_tendsto (C:ℝ) (A:ℕ→Finset ℕ)
    (hA : ∀ᶠ N in atTop, Admissible (A N) N C) :
    Tendsto (fun N:ℕ => ((A N).card:ℝ)/N) atTop (𝓝 0) := by
  have hc := (Chebyshev.eventually_primeCounting_le (ε:=1) (by norm_num)).filter_mono
    (show map (fun N:ℕ=>(N:ℝ)) atTop ≤ atTop from tendsto_natCast_atTop_atTop)
  have hbound : ∀ᶠ N in atTop, ((A N).card:ℝ)/N ≤ (Real.log 4+1)*logError N := by
    filter_upwards [hA, hc, eventually_ge_atTop (2:ℕ)] with N hN hcN hN2
    have hNpos : 0<(N:ℝ) := by exact_mod_cast (show 0<N by omega)
    have hcard := countBoundReal (A N) (N:ℝ) (Real.log 4+1) hN.2.1
      (fun a ha => ⟨(hN.1 a ha).1,by exact_mod_cast (hN.1 a ha).2⟩) hcN
    unfold logError
    apply (div_le_iff₀ hNpos).2
    convert hcard using 1
    ring
  have hconst : Tendsto (fun _ : ℕ => Real.log 4+1) atTop (𝓝 (Real.log 4+1)) := tendsto_const_nhds
  have H := hconst.mul logError_tendsto
  exact squeeze_zero' (Filter.Eventually.of_forall (fun N=>by positivity)) hbound (by simpa using H)
theorem asymptotic_classification (C:ℝ) (hC0:0<C) (hC1:C≤Real.log 2)
    (A:ℕ→Finset ℕ) (hA : ∀ᶠ N in atTop, Admissible (A N) N C) :
    Tendsto (fun N=>deficit (A N) N C) atTop (𝓝 0) ↔
      Tendsto (fun N=>classificationError (A N) N C) atTop (𝓝 0) := by
  obtain ⟨K,hK,N0,hN0,H⟩ := exact_classification_comparison C hC0 hC1
  have hh : ∀ᶠ N in atTop, 0≤deficit (A N) N C ∧ 0≤classificationError (A N) N C ∧
      classificationError (A N) N C≤K*(Real.sqrt (deficit (A N) N C)+logError N) ∧
      deficit (A N) N C≤classificationError (A N) N C+((A N).card:ℝ)/N := by
    filter_upwards [eventually_ge_atTop N0,hA] with N hN hA'
    exact H N hN (A N) hA'
  constructor
  · intro h
    have hs : Tendsto (fun N=>Real.sqrt (deficit (A N) N C)) atTop (𝓝 0) := by
      simpa using (Real.continuous_sqrt.continuousAt.tendsto.comp h)
    have hconst : Tendsto (fun _ : ℕ => K) atTop (𝓝 K) := tendsto_const_nhds
    have Hlim := hconst.mul (hs.add logError_tendsto)
    exact squeeze_zero' (hh.mono fun _ h=>h.2.1) (hh.mono fun _ h=>h.2.2.1) (by simpa using Hlim)
  · intro h
    have Hlim := h.add (coprime_card_error_tendsto C A hA)
    exact squeeze_zero' (hh.mono fun _ h=>h.1) (hh.mono fun _ h=>h.2.2.2) (by simpa using Hlim)
end
end Erdos783

#print axioms Erdos783.uncovered_mono
#print axioms Erdos783.moment_floor_loss
#print axioms Erdos783.pair_free_overlap
#print axioms Erdos783.tail_no_pairs
#print axioms Erdos783.converse_tail_bound
#print axioms Erdos783.converse_singleton_bound
#print axioms Erdos783.singletonBranch
#print axioms Erdos783.classificationError
#print axioms Erdos783.exact_classification_comparison
#print axioms Erdos783.logError_tendsto
#print axioms Erdos783.coprime_card_error_tendsto
#print axioms Erdos783.asymptotic_classification
