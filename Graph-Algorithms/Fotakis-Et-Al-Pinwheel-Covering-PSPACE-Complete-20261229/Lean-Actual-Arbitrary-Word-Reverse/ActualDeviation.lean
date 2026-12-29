import Extract
open scoped BigOperators
namespace PinwheelGap
variable {I : Type*} [Fintype I] [DecidableEq I] {w k : ℕ}

theorem actual_deviation_bound (word : ℤ→Labels I w k) (P : ℕ) (hP : 0<P) (hp : Function.Periodic word (P:ℤ)) (hw : 0<w)
    (b δ : I→ℕ) (Δ bmax : ℕ) (hcov : covering word (fun i=>(b i:ℤ)) (fun i=>(δ i:ℤ)))
    (hb : ∀ i,1≤b i) (hbmax : ∀ i,b i≤bmax) (hδΔ : ∀ i,δ i≤Δ)
    (hΔ : 2*Δ<PinwheelDyadic.frame w k) (hsat : ∑ i,(1:ℚ)/(b i:ℚ)=(w:ℚ))
    (hlarge : 2*(Fintype.card I:ℤ)*Δ*bmax<PinwheelDyadic.frame w k) :
    (PinwheelDyadic.frame w k).toNat*(∑ s:Fin P,deviationAt word P hP hp (PinwheelDyadic.frame w k).toNat b s)≤2*Δ*(Fintype.card I*bmax+w)*P := by
  let T : ℚ := (w:ℚ)*2^k
  have hframe : (PinwheelDyadic.frame w k:ℚ)=T := by simp [PinwheelDyadic.frame,T]
  have hT : 0<T := by dsimp [T]; positivity
  have hTcast : ((PinwheelDyadic.frame w k).toNat:ℚ)=T := by
    rw [show ((PinwheelDyadic.frame w k).toNat:ℚ)=(PinwheelDyadic.frame w k:ℚ) from by exact_mod_cast Int.toNat_of_nonneg (le_of_lt (PinwheelDyadic.frame_pos hw k))]
    simp [PinwheelDyadic.frame,T]
  have hΔq : 2*(Δ:ℚ)<T := by rw [←hframe]; exact_mod_cast hΔ
  have hbq : ∀ i,1≤(b i:ℚ) := fun i=>by exact_mod_cast hb i
  have hδq : ∀ i,0≤(δ i:ℚ) := fun _=>by positivity
  have hδΔq : ∀ i,(δ i:ℚ)≤Δ := fun i=>by exact_mod_cast hδΔ i
  have hmin : ∀ i : I,∀ n m,n<m→word n=Sum.inl i→word m=Sum.inl i→PinwheelDyadic.frame w k*(b i:ℤ)-δ i≤m-n := by
    intro i n m hnm hn hm
    have hh := hcov n m hnm (hn.trans hm.symm)
    rw [hn] at hh
    exact hh
  have hpos : ∀ i,(Occ word P (Sum.inl i)).Nonempty := actual_presence word P hP hp hw _ _ hcov Δ bmax (fun i=>by exact_mod_cast hb i) (fun i=>by exact_mod_cast hbmax i) (fun _=>by positivity) (fun i=>by exact_mod_cast hδΔ i) hΔ (by simpa [one_div] using hsat) hlarge
  have hfup : ∀ i,payloadFreq word P i≤1/(T*(b i:ℚ)-δ i) := by
    intro i
    have hd : 0<PinwheelDyadic.frame w k*(b i:ℤ)-(δ i:ℤ) := by
      have hh := mul_le_mul_of_nonneg_left (show (1:ℤ)≤b i by exact_mod_cast hb i) (le_of_lt (PinwheelDyadic.frame_pos hw k))
      have hd' : (δ i:ℤ)≤Δ := by exact_mod_cast hδΔ i
      have hd0 : (0:ℤ)≤δ i := by positivity
      simp only [mul_one] at hh; linarith
    have hh := frequency_cap word P hP hp (Sum.inl i) _ hd (hmin i)
    simpa [payloadFreq,T,PinwheelDyadic.frame] using hh
  have hJ : ∑ i,((∑ r∈Occ word P (Sum.inl i),|(gap word P hP hp (Sum.inl i) r:ℚ)-T*b i|)/P)≤
      ∑ i,(1-payloadFreq word P i*(T*b i-δ i)+(δ i:ℚ)*payloadFreq word P i) := by
    apply Finset.sum_le_sum
    intro i _
    apply period_deviation word P hP hp (Sum.inl i) (T*(b i:ℚ)) (δ i:ℚ) (hδq i) _ (hpos i)
    intro r hr
    have hh := gap_minimum word P hP hp (Sum.inl i) _ (hmin i) r hr
    rw [←hframe]
    exact_mod_cast hh
  have hJ2 := hJ.trans (PinwheelDyadic.deviation_density_bound T w Δ bmax (fun i=>(b i:ℚ)) (fun i=>(δ i:ℚ)) (payloadFreq word P) hT hbq
    (fun i=>by change (b i:ℚ)≤bmax; exact_mod_cast hbmax i) hδq hδΔq hΔq hsat
    (payload_frequency_lower word P hP hp hw _ _ hcov) (fun i=>freq_nonneg _ _ _) hfup (by positivity) (by positivity))
  have hsum : ((∑ s:Fin P,(deviationAt word P hP hp (PinwheelDyadic.frame w k).toNat b s:ℚ))/P)≤2*(Δ:ℚ)*((Fintype.card I:ℚ)*bmax+w)/T := by
    rw [deviation_array_sum,hTcast]
    simp_rw [div_eq_mul_inv] at hJ2 ⊢
    rw [Finset.sum_mul]
    exact hJ2
  have hPq : 0<(P:ℚ) := by exact_mod_cast hP
  have hfinal := (div_le_div_iff₀ hPq hT).mp hsum
  rw [←hTcast] at hfinal
  exact_mod_cast (by simpa [mul_comm] using hfinal : ((PinwheelDyadic.frame w k).toNat:ℚ)*(∑ s:Fin P,(deviationAt word P hP hp (PinwheelDyadic.frame w k).toNat b s:ℚ))≤2*(Δ:ℚ)*((Fintype.card I:ℚ)*bmax+w)*P)
end PinwheelGap

#print axioms PinwheelGap.actual_deviation_bound
