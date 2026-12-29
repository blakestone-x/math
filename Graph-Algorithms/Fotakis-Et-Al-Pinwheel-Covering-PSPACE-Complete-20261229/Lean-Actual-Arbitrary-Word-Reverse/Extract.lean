import Mathlib.Algebra.BigOperators.Fin
import ActualFrequency
import Average
import Endpoints
open scoped BigOperators
namespace PinwheelGap
variable {I : Type*} [Fintype I] [DecidableEq I] {w k : ℕ}
abbrev Labels (I : Type*) (w k : ℕ) := I⊕(Fin k×Fin w)

-- All payload labels occur in the actual arbitrary periodic covering word.
theorem actual_presence (word : ℤ→Labels I w k) (P : ℕ) (hP : 0<P) (hp : Function.Periodic word (P:ℤ)) (hw : 0<w)
    (b δ : I→ℤ) (hcov : covering word b δ) (Δ bmax : ℤ) (hb : ∀ i,1≤b i) (hbmax : ∀ i,b i≤bmax)
    (hδ : ∀ i,0≤δ i) (hδΔ : ∀ i,δ i≤Δ) (hΔ : 2*Δ<PinwheelDyadic.frame w k)
    (hsat : ∑ i,(1:ℚ)/(b i:ℚ)=(w:ℚ)) (hlarge : 2*(Fintype.card I:ℤ)*Δ*bmax<PinwheelDyadic.frame w k) :
    ∀ i,(Occ word P (Sum.inl i)).Nonempty := by
  let T : ℚ := (w:ℚ)*2^k
  have hT : 0<T := by dsimp [T]; positivity
  have hΔq : 2*(Δ:ℚ)<T := by dsimp [T]; exact_mod_cast hΔ
  have hbq : ∀ i,1≤(b i:ℚ) := fun i=>by exact_mod_cast hb i
  have hdq : ∀ i,0≤(δ i:ℚ) := fun i=>by exact_mod_cast hδ i
  have hdΔq : ∀ i,(δ i:ℚ)≤Δ := fun i=>by exact_mod_cast hδΔ i
  have hfup : ∀ i,payloadFreq word P i≤1/(T*(b i:ℚ)-δ i) := by
    intro i
    have hd : 0<PinwheelDyadic.frame w k*b i-δ i := by
      have hh := mul_le_mul_of_nonneg_left (hb i) (le_of_lt (PinwheelDyadic.frame_pos hw k))
      simp only [mul_one] at hh
      linarith [hδΔ i,hδ i,hΔ]
    have hh := frequency_cap word P hP hp (Sum.inl i) _ hd (fun n m hnm hn hm=>by
      have h := hcov n m hnm (hn.trans hm.symm); rw [hn] at h; exact h)
    simpa [payloadFreq,T,PinwheelDyadic.frame] using hh
  intro i
  apply freq_present
  exact PinwheelDyadic.forced_frequency T (w:ℚ) Δ bmax (fun i=>(b i:ℚ)) (fun i=>(δ i:ℚ)) (payloadFreq word P) hT hbq
    (fun i=>by change (b i:ℚ)≤(bmax:ℚ); exact_mod_cast hbmax i) hdq hdΔq hΔq hsat (payload_frequency_lower word P hP hp hw b δ hcov) hfup (by dsimp [T]; exact_mod_cast hlarge) i

-- Actual nominal payload gap and actual gap length at each period residue; clocks contribute zero.
noncomputable def nominalAt (word : ℤ→Labels I w k) (T : ℕ) (b : I→ℕ) (s : ℤ) : ℕ :=
  Sum.elim (fun i=>T*b i) (fun _=>0) (word s)

noncomputable def actualAt (word : ℤ→Labels I w k) (P : ℕ) (hP : 0<P) (hp : Function.Periodic word (P:ℤ)) (s : ℤ) : ℕ :=
  match word s with
  | Sum.inl i=>gap word P hP hp (Sum.inl i) s
  | Sum.inr _=>0

noncomputable def deviationAt (word : ℤ→Labels I w k) (P : ℕ) (hP : 0<P) (hp : Function.Periodic word (P:ℤ)) (T : ℕ) (b : I→ℕ) (s : Fin P) : ℕ :=
  (actualAt word P hP hp s.val-nominalAt word T b s.val)+(nominalAt word T b s.val-actualAt word P hP hp s.val)

theorem int_period_sum {R : Type*} [AddCommMonoid R] (P : ℕ) (f : ℤ→R) : ∑ r∈Finset.Ico (0:ℤ) P,f r = ∑ s:Fin P,f s.val := by
  rw [Int.Ico_eq_finset_map,Finset.sum_map,sub_zero,Int.toNat_natCast]
  simp only [Function.Embedding.trans_apply,Nat.castEmbedding_apply,addLeftEmbedding_apply,zero_add]
  exact (Fin.sum_univ_eq_sum_range (fun n=>f (n:ℤ)) P).symm

-- The integer array of deviations used in periodic averaging has the exact occurrence-sum total.
theorem deviation_array_sum (word : ℤ→Labels I w k) (P : ℕ) (hP : 0<P) (hp : Function.Periodic word (P:ℤ)) (T : ℕ) (b : I→ℕ) :
    (∑ s:Fin P,(deviationAt word P hP hp T b s:ℚ))=∑ i,∑ r∈Occ word P (Sum.inl i),|(gap word P hP hp (Sum.inl i) r:ℚ)-(T:ℚ)*b i| := by
  classical
  unfold deviationAt
  rw [←int_period_sum P (fun r : ℤ=>(((actualAt word P hP hp r-nominalAt word T b r)+(nominalAt word T b r-actualAt word P hP hp r):ℕ):ℚ))]
  unfold Occ
  simp_rw [Finset.sum_filter]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro r _
  cases hw : word r with
  | inl i =>
    simp [actualAt,nominalAt,hw]
    -- Both sides are the absolute difference of two nonnegative integers.
    by_cases h : gap word P hP hp (Sum.inl i) r≤T*b i
    · rw [Nat.sub_eq_zero_of_le h,Nat.cast_zero,zero_add,Nat.cast_sub h]
      have hh : (gap word P hP hp (Sum.inl i) r:ℚ)≤(T:ℚ)*b i := by exact_mod_cast h
      rw [abs_of_nonpos (by linarith)]
      push_cast; ring
    · have hh : T*b i≤gap word P hP hp (Sum.inl i) r := by omega
      rw [Nat.sub_eq_zero_of_le hh,Nat.cast_zero,add_zero,Nat.cast_sub hh]
      have hh' : (T:ℚ)*b i≤(gap word P hP hp (Sum.inl i) r:ℚ) := by exact_mod_cast hh
      rw [abs_of_nonneg (by linarith)]
      push_cast; ring
  | inr j => simp [actualAt,nominalAt,hw]
end PinwheelGap

#print axioms PinwheelGap.Labels
#print axioms PinwheelGap.actual_presence
#print axioms PinwheelGap.nominalAt
#print axioms PinwheelGap.actualAt
#print axioms PinwheelGap.deviationAt
#print axioms PinwheelGap.int_period_sum
#print axioms PinwheelGap.deviation_array_sum
