import PrimeBands
open scoped BigOperators Topology
open Finset Filter
namespace Erdos783
noncomputable section
theorem profile_cells_from_mertens {ι:Type*} [DecidableEq ι] (I:Finset ι)
    (l u t:ι→ℝ) (hMer:FixedPrimeBandMertens)
    (hlu:∀ i∈I, 1/2≤l i ∧ l i<u i ∧ u i≤1)
    (ht:∀ i∈I,0≤t i ∧ t i≤Real.log (u i/l i)) :
    ∃ B:ℕ→ι→Finset ℕ,
      (∀ N,∀ i∈I,B N i⊆primeBand N (l i) (u i) ∧ mass (B N i)≤t i) ∧
      (∀ i∈I,Tendsto (fun N=>mass (B N i)) atTop (𝓝 (t i))) := by
  classical
  let e := fun N:ℕ=>((N:ℝ)^(1/2:ℝ))⁻¹
  have he : Tendsto e atTop (𝓝 0) := tendsto_inv_atTop_zero.comp
    ((tendsto_rpow_atTop (by norm_num : 0<(1:ℝ)/2)).comp tendsto_natCast_atTop_atTop)
  have H : ∀ N:ℕ,∃ B:ι→Finset ℕ,
      (∀ i∈I,B i⊆primeBand N (l i) (u i) ∧ mass (B i)≤t i) ∧
      (2≤N→∀ i∈I,min (t i) (mass (primeBand N (l i) (u i)))-e N≤mass (B i)) := by
    intro N
    by_cases hN:2≤N
    · have hpos:0<(N:ℝ) := by exact_mod_cast (show 0<N by omega)
      have hx : 1≤(N:ℝ) := by exact_mod_cast (show 1≤N by omega)
      obtain ⟨B,hB⟩ := finite_profile_selection I (fun i=>primeBand N (l i) (u i)) t (e N)
        (by dsimp [e]; positivity) (fun i hi=>(ht i hi).1)
        (fun i hi a ha=>(band_prime N (l i) (u i) a ha).pos) (by
          intro i hi a ha
          have H := Real.rpow_le_rpow_of_exponent_le hx (hlu i hi).1
          exact inv_anti₀ (Real.rpow_pos_of_pos hpos _) (H.trans (mem_filter.1 ha).2.2.1.le))
      exact ⟨B,fun i hi=>⟨(hB i hi).1,(hB i hi).2.1⟩,fun _ i hi=>(hB i hi).2.2⟩
    · refine ⟨fun _=>∅,?_ ,fun H=>(hN H).elim⟩
      intro i hi
      exact ⟨empty_subset _,by simpa [mass] using (ht i hi).1⟩
  choose B hB using H
  refine ⟨B,fun N=>(hB N).1,?_⟩
  intro i hi
  have hM := hMer (l i) (u i) (by linarith [(hlu i hi).1]) (hlu i hi).2.1 (hlu i hi).2.2
  have hConst : Tendsto (fun _ : ℕ=>t i) atTop (𝓝 (t i)) := tendsto_const_nhds
  have hLow : Tendsto (fun N=>min (t i) (mass (primeBand N (l i) (u i)))-e N) atTop (𝓝 (t i)) := by
    have H := (hConst.min hM).sub he
    simpa [min_eq_left (ht i hi).2] using H
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le' hLow hConst
    (by filter_upwards [eventually_ge_atTop (2:ℕ)] with N hN; exact (hB N).2 hN i hi)
    (Filter.Eventually.of_forall fun N=>(hB N).1 i hi |>.2)
theorem finite_profile_realization {ι:Type*} [DecidableEq ι] (I:Finset ι)
    (l u t:ι→ℝ) (C:ℝ) (hMer:FixedPrimeBandMertens)
    (hlu:∀ i∈I, 1/2≤l i ∧ l i<u i ∧ u i≤1)
    (ht:∀ i∈I,0≤t i ∧ t i≤Real.log (u i/l i))
    (hdis:∀ i∈I,∀ j∈I,i≠j→u i≤l j ∨ u j≤l i)
    (hC : ∑ i∈I,t i=C) :
    ∃ A:ℕ→Finset ℕ,
      (∀ᶠ N in atTop,Admissible (A N) N C ∧ A N=primeTail (A N) N) ∧
      Tendsto (fun N=>mass (A N)) atTop (𝓝 C) ∧
      (∀ i∈I,Tendsto (fun N=>mass ((A N)∩primeBand N (l i) (u i))) atTop (𝓝 (t i))) := by
  obtain ⟨B,hB,hLim⟩ := profile_cells_from_mertens I l u t hMer hlu ht
  let A := fun N=>I.biUnion (B N)
  have hDis : ∀ N:ℕ, 1<N → ∀ i∈I,∀ j∈I,i≠j→
      Disjoint (primeBand N (l i) (u i)) (primeBand N (l j) (u j)) := by
    intro N hN i hi j hj hij
    apply disjoint_left.2
    intro a ha hb
    have hx : 1≤(N:ℝ) := by exact_mod_cast hN.le
    rcases hdis i hi j hj hij with h|h
    · exact not_lt_of_ge ((mem_filter.1 ha).2.2.2.trans (Real.rpow_le_rpow_of_exponent_le hx h)) (mem_filter.1 hb).2.2.1
    · exact not_lt_of_ge ((mem_filter.1 hb).2.2.2.trans (Real.rpow_le_rpow_of_exponent_le hx h)) (mem_filter.1 ha).2.2.1
  have hMass : ∀ N:ℕ,1<N→mass (A N)=∑ i∈I,mass (B N i) := by
    intro N hN
    unfold mass A
    rw [sum_biUnion]
    intro i hi j hj hij
    exact (hDis N hN i hi j hj hij).mono ((hB N i hi).1) ((hB N j hj).1)
  have hprime : ∀ N:ℕ,∀ a∈A N,Nat.Prime a := by
    intro N a ha
    obtain ⟨i,hi,ha'⟩ := mem_biUnion.1 ha
    exact band_prime N (l i) (u i) a ((hB N i hi).1 ha')
  have hsam : ∀ N:ℕ,A N⊆sample N := by
    intro N a ha
    obtain ⟨i,hi,ha'⟩ := mem_biUnion.1 ha
    exact (mem_filter.1 ((hB N i hi).1 ha')).1
  refine ⟨A,?_,?_,?_⟩
  · filter_upwards [eventually_ge_atTop (2:ℕ)] with N hN
    have hNx : 1<N := by omega
    have hx : 1≤(N:ℝ) := by exact_mod_cast hNx.le
    have hbudget : mass (A N)≤C := by
      rw [hMass N hNx,←hC]
      exact sum_le_sum fun i hi=>(hB N i hi).2
    refine ⟨⟨(fun a ha=>⟨(hprime N a ha).two_le,(mem_Ioc.1 (hsam N ha)).2⟩),?_,hbudget⟩,?_⟩
    · exact fun a ha b hb hne=>(Nat.coprime_primes (hprime N a ha) (hprime N b hb)).2 hne
    · symm
      apply filter_eq_self.2
      intro a ha
      obtain ⟨i,hi,ha'⟩ := mem_biUnion.1 ha
      have H := (mem_filter.1 ((hB N i hi).1 ha')).2.2.1
      have H' := (Real.rpow_le_rpow_of_exponent_le hx (hlu i hi).1).trans_lt H
      rw [←Real.sqrt_eq_rpow] at H'
      have Hsq : (N:ℝ)<(a:ℝ)^2 := by
        nlinarith [Real.sq_sqrt (show 0≤(N:ℝ) by positivity),Real.sqrt_nonneg (N:ℝ)]
      exact ⟨hprime N a ha,by exact_mod_cast (show (N:ℝ)<(a:ℝ)*(a:ℝ) by simpa [pow_two] using Hsq)⟩
  · have H := tendsto_finset_sum I (fun i hi=>hLim i hi)
    rw [hC] at H
    exact (tendsto_congr' (by filter_upwards [eventually_ge_atTop (2:ℕ)] with N hN; exact hMass N (by omega))).2 H
  · intro i hi
    have he : ∀ᶠ N in atTop, A N∩primeBand N (l i) (u i)=B N i := by
      filter_upwards [eventually_ge_atTop (2:ℕ)] with N hN
      ext a
      simp only [mem_inter]
      constructor
      · rintro ⟨ha,hband⟩
        obtain ⟨j,hj,ha'⟩ := mem_biUnion.1 ha
        by_cases hij:i=j
        · simpa [hij] using ha'
        · exact ((disjoint_left.1 (hDis N (by omega) i hi j hj hij)) hband ((hB N j hj).1 ha')).elim
      · intro ha
        exact ⟨mem_biUnion.2 ⟨i,hi,ha⟩,(hB N i hi).1 ha⟩
    exact (tendsto_congr' (he.mono fun N h=>congrArg mass h)).2 (hLim i hi)
theorem mass_sdiff_decomposition (A B:Finset ℕ) (h:B⊆A) :
    mass (A\B)+mass B=mass A := by unfold mass; exact sum_sdiff h
theorem mass_inter_difference_bound (A B T:Finset ℕ) (h:B⊆A) :
    0≤mass (A∩T)-mass (B∩T) ∧ mass (A∩T)-mass (B∩T)≤mass (A\B) := by
  have hsub : B∩T⊆A∩T := by intro a ha; exact mem_inter.2 ⟨h (mem_inter.1 ha).1,(mem_inter.1 ha).2⟩
  have he := mass_sdiff_decomposition (A∩T) (B∩T) hsub
  have hsmall : (A∩T)\(B∩T)⊆A\B := by
    intro a ha
    obtain ⟨h1,h2⟩ := mem_sdiff.1 ha
    exact mem_sdiff.2 ⟨(mem_inter.1 h1).1,fun hb=>h2 (mem_inter.2 ⟨hb,(mem_inter.1 h1).2⟩)⟩
  have hm:=mass_mono _ _ hsub
  have hm' := mass_mono _ _ hsmall
  exact ⟨by linarith,by linarith⟩
theorem strict_profile_realization {ι:Type*} [DecidableEq ι] (I:Finset ι)
    (l u t:ι→ℝ) (C:ℝ) (hC0:0<C) (hMer:FixedPrimeBandMertens)
    (hlu:∀ i∈I, 1/2≤l i ∧ l i<u i ∧ u i≤1)
    (ht:∀ i∈I,0≤t i ∧ t i≤Real.log (u i/l i))
    (hdis:∀ i∈I,∀ j∈I,i≠j→u i≤l j ∨ u j≤l i)
    (hC : ∑ i∈I,t i=C) :
    ∃ A:ℕ→Finset ℕ,
      (∀ᶠ N in atTop,Admissible (A N) N C ∧ mass (A N)<C ∧ A N=primeTail (A N) N) ∧
      Tendsto (fun N=>mass (A N)) atTop (𝓝 C) ∧
      (∀ i∈I,Tendsto (fun N=>mass ((A N)∩primeBand N (l i) (u i))) atTop (𝓝 (t i))) := by
  obtain ⟨B,hB,hBm,hBi⟩ := finite_profile_realization I l u t C hMer hlu ht hdis hC
  let e := fun N:ℕ=>(Real.sqrt (N:ℝ))⁻¹
  have hE : Tendsto e atTop (𝓝 0) :=
    tendsto_inv_atTop_zero.comp (Real.tendsto_sqrt_atTop.comp tendsto_natCast_atTop_atTop)
  obtain ⟨N0,hN0⟩ := eventually_atTop.1 (show ∀ᶠ N in atTop,2≤N ∧ Admissible (B N) N C ∧
      B N=primeTail (B N) N by filter_upwards [eventually_ge_atTop (2:ℕ),hB] with n hn h; exact ⟨hn,h⟩)
  have H : ∀ N:ℕ,∃ A:Finset ℕ,N0≤N→A⊆B N ∧ mass A<C ∧ mass (B N)-2*e N≤mass A := by
    intro N
    by_cases hN:N0≤N
    · obtain ⟨hn,hAd,hTail⟩ := hN0 N hN
      have hp : ∀ a∈B N,0<a := fun a ha=>by have := (hAd.1 a ha).1; omega
      have he : ∀ a∈B N,(a:ℝ)⁻¹≤e N := by
        intro a ha
        have H : a∈primeTail (B N) N := hTail ▸ ha
        have H' := (mem_filter.1 H).2.2
        have Hsq : (N:ℝ)<(a:ℝ)^2 := by rw [pow_two]; exact_mod_cast H'
        have Hroot : Real.sqrt (N:ℝ)≤(a:ℝ) := by nlinarith [Real.sq_sqrt (show 0≤(N:ℝ) by positivity),Real.sqrt_nonneg (N:ℝ)]
        exact inv_anti₀ (Real.sqrt_pos.2 (by exact_mod_cast (show 0<N by omega))) Hroot
      obtain ⟨A,h1,h2,h3⟩ := strict_mass_selection (B N) C (e N) hC0 (by dsimp[e]; positivity) hp he
      exact ⟨A,fun _=>⟨h1,h2,by simpa [min_eq_right hAd.2.2] using h3⟩⟩
    · exact ⟨∅,fun H=>(hN H).elim⟩
  choose A hA using H
  have hProps : ∀ᶠ N in atTop, Admissible (A N) N C ∧ mass (A N)<C ∧
      A N=primeTail (A N) N ∧ A N⊆B N ∧ mass (B N)-2*e N≤mass (A N) := by
    filter_upwards [eventually_ge_atTop N0] with N hn
    obtain ⟨hN,hAd,hTail⟩ := hN0 N hn
    obtain ⟨hsub,hstrict,hclose⟩ := hA N hn
    refine ⟨⟨fun a ha=>hAd.1 a (hsub ha),fun a ha b hb=>hAd.2.1 a (hsub ha) b (hsub hb),hstrict.le⟩,
      hstrict,?_,hsub,hclose⟩
    symm
    apply filter_eq_self.2
    intro a ha
    have H : a∈primeTail (B N) N := hTail ▸ hsub ha
    exact (mem_filter.1 H).2
  have hAupper : ∀ᶠ N in atTop,mass (A N)≤mass (B N) :=
    hProps.mono fun N h=>mass_mono _ _ h.2.2.2.1
  have h2 : Tendsto (fun _ : ℕ=>(2:ℝ)) atTop (𝓝 2) := tendsto_const_nhds
  have h2E : Tendsto (fun N=>2*e N) atTop (𝓝 0) := by simpa using h2.mul hE
  have hLow : Tendsto (fun N=>mass (B N)-2*e N) atTop (𝓝 C) := by simpa using hBm.sub h2E
  have hm := tendsto_of_tendsto_of_tendsto_of_le_of_le' hLow hBm
    (hProps.mono fun _ h=>h.2.2.2.2) hAupper
  refine ⟨A,hProps.mono (fun _ h=>⟨h.1,h.2.1,h.2.2.1⟩),hm,?_⟩
  intro i hi
  let T := fun N=>primeBand N (l i) (u i)
  have Hlow : Tendsto (fun N=>mass (B N∩T N)-2*e N) atTop (𝓝 (t i)) := by simpa [T] using (hBi i hi).sub h2E
  have HH : ∀ᶠ N in atTop,mass (B N∩T N)-2*e N≤mass (A N∩T N) ∧ mass (A N∩T N)≤mass (B N∩T N) := by
    filter_upwards [hProps] with N h
    have H := mass_inter_difference_bound (B N) (A N) (T N) h.2.2.2.1
    have he := mass_sdiff_decomposition (B N) (A N) h.2.2.2.1
    exact ⟨by linarith [H.2,h.2.2.2.2],by linarith [H.1]⟩
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le' Hlow (hBi i hi)
    (HH.mono fun _ h=>h.1) (HH.mono fun _ h=>h.2)
end
end Erdos783

#print axioms Erdos783.profile_cells_from_mertens
#print axioms Erdos783.finite_profile_realization
#print axioms Erdos783.mass_sdiff_decomposition
#print axioms Erdos783.mass_inter_difference_bound
#print axioms Erdos783.strict_profile_realization
