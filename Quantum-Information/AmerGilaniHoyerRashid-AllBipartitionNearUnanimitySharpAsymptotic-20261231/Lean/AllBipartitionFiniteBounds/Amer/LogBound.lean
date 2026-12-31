import Amer.AllSplits
import Mathlib.Analysis.SpecialFunctions.Log.Basic

namespace Amer
open scoped BigOperators
set_option linter.unusedSectionVars false
variable {V K : Type*} [Fintype V] [DecidableEq V] [Fintype K]

theorem log2_gap_bound (n z : ℕ) (hz : 0<z) (hzn : z≤n) :
    ((n.log2-z.log2:ℕ):ℝ) ≤ Real.log ((n:ℝ)/z)/Real.log 2 + 1 := by
  have hn : 0<n := hz.trans_le hzn
  have hlogn : (n.log2:ℝ)*Real.log 2 ≤ Real.log n := by
    rw [← Real.log_pow]
    exact Real.log_le_log (by positivity) (by exact_mod_cast Nat.log2_self_le hn.ne')
  have hlogz : Real.log z ≤ (z.log2+1:ℕ)*Real.log 2 := by
    rw [← Real.log_pow]
    exact Real.log_le_log (by positivity) (by exact_mod_cast Nat.lt_log2_self.le)
  have hmono : z.log2≤n.log2 := (Nat.le_log2 hn.ne').mpr ((Nat.log2_self_le hz.ne').trans hzn)
  rw [Nat.cast_sub hmono,Real.log_div (by positivity) (by positivity)]
  have hpos : 0<Real.log 2 := Real.log_pos (by norm_num)
  apply (sub_le_iff_le_add).mp
  apply (le_div_iff₀ hpos).mpr
  push_cast at hlogz ⊢
  nlinarith

theorem source_real_log_bound (n d : ℕ) (hn : d+1≤n) :
    ((hardLevels n d).card:ℝ) ≤ 8+2*Real.log ((n:ℝ)/(d+1))/Real.log 2 := by
  have hc := source_logarithmic_count n d (by omega)
  have hc' : ((hardLevels n d).card:ℝ) ≤ ((6+2*(n.log2-(d+1).log2):ℕ):ℝ) := by exact_mod_cast hc
  have h := log2_gap_bound n (d+1) (by omega) hn
  push_cast at hc' h
  rw [mul_div_assoc]
  linarith

theorem source_real_finite_bound (seed : Law K) (S : K → Finset V)
    (a b : K → Finset V → Bool) (d : ℕ) (hn : 4≤Fintype.card V)
    (hk : ∀ k,(S k).Nonempty) (hl : ∀ k,(S k)ᶜ.Nonempty)
    (hd : 32*(d+1)≤Fintype.card V) :
    let n := Fintype.card V
    let eta : ℝ := ((d+1:ℕ):ℝ)/n
    ∃ D : Finset V,
      eta*(1-(800+200/Real.log 2)*eta*(1+Real.log (1/eta))) ≤
        ∑ k,seed.mass k*err d (S k) (a k) (b k) D := by
  dsimp
  obtain ⟨D,hD⟩ := source_finite_strategy_lower_unconditional seed S a b d hn hk hl hd
  refine ⟨D,?_⟩
  let n := Fintype.card V
  let eta : ℝ := ((d+1:ℕ):ℝ)/n
  have hn' : 0 < (n:ℝ) := by positivity
  have hz : 0 < ((d+1:ℕ):ℝ) := by positivity
  have he : 0<eta := div_pos hz hn'
  have hc := source_real_log_bound n d (by omega)
  have heq : (n:ℝ)/(d+1) = 1/eta := by dsimp [eta]; field_simp [hn'.ne',hz.ne']; push_cast; rfl
  rw [heq] at hc
  have heta : eta≤1 := by
    dsimp [eta]
    apply (div_le_iff₀ hn').mpr
    simpa using (show ((d+1:ℕ):ℝ)≤n by exact_mod_cast (show d+1≤n by omega))
  have hlog : 0≤Real.log (1/eta) := Real.log_nonneg ((le_div_iff₀ he).mpr (by simpa using heta))
  have hlog2 : 0<Real.log 2 := Real.log_pos (by norm_num)
  have Cpos : 0≤200/Real.log 2 := by positivity
  have hbound : (100:ℝ)*(hardLevels n d).card ≤ (800+200/Real.log 2)*(1+Real.log (1/eta)) := by
    have hh : (100:ℝ)*(hardLevels n d).card ≤ 800+(200/Real.log 2)*Real.log (1/eta) := by
      calc
        _ ≤ 100*(8+2*Real.log (1/eta)/Real.log 2) := by linarith
        _ = _ := by ring
    nlinarith
  change eta*(1-(800+200/Real.log 2)*eta*(1+Real.log (1/eta))) ≤ _
  change wz (hardLevels n d) eta*eta ≤ _ at hD
  apply le_trans _ hD
  unfold wz
  have hh := mul_nonneg (sub_nonneg.mpr hbound) (show 0≤eta*eta by positivity)
  nlinarith


theorem source_complement_threshold (d : ℕ) (D : Finset V) (hd : d<Fintype.card V) :
    target d D = !target (Fintype.card V-d-1) Dᶜ := by
  unfold target
  rw [Finset.card_compl]
  by_cases h : D.card≤d
  · have hh : ¬ Fintype.card V-D.card≤Fintype.card V-d-1 := by
      have hc := Finset.card_le_univ D
      omega
    simp [h,hh]
  · have hh : Fintype.card V-D.card≤Fintype.card V-d-1 := by
      have hc := Finset.card_le_univ D
      omega
    simp [h,hh]

end Amer
#print axioms Amer.log2_gap_bound
#print axioms Amer.source_real_log_bound
#print axioms Amer.source_real_finite_bound
#print axioms Amer.source_complement_threshold
