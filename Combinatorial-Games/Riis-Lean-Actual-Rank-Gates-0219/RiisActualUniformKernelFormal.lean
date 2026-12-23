import Mathlib
import RiisSourceLowerFormal
import RiisSourceIncrementFormal
import RiisKernelVariationFormal
import RiisP16NormalizationFormal
/-! Actual source p16 kernel numeric bounds, with no unproved source
    renewal identity, monotonicity or increment assumption. -/
noncomputable section
open Finset
open scoped BigOperators
namespace RiisActualUniformKernel
open RiisUnequal RiisKernelIdentity RiisKernelReindex RiisRenewalMean RiisRenewalRaceLower
open RiisSourceLower RiisSourceIncrement RiisKernelError RiisKernelShift

set_option maxHeartbeats 2000000

theorem G_mono_bounded {n : Nat} (A B : Law n) (hmono : Antitone A.mass)
    (b c : Nat) (hbc : b ≤ c) (hc : c ≤ n) : G A B b ≤ G A B c := by
  apply (G_summable A B b).tsum_le_tsum _ (G_summable A B c)
  intro t
  by_cases H : n+n ≤ t
  · apply mul_le_mul_of_nonneg_left _ (pi_nonneg A B t)
    exact add_le_add (full_decreasing_after A hmono (t-c) (t-b) (by omega) (by omega))
      (full_decreasing_after A hmono (t-c+1) (t-b+1) (by omega) (by omega))
  · rw [pi_zero A B t (by omega : t < n+n),zero_mul,zero_mul]

theorem actual_uniform_kernel {p : Real} (hp : 0 < p) (hq : p < 1) (a b : Bits) (n : Nat)
    (hn : 0 < n) (heq : coin p a n=coin p b n)
    (huSmall : coin p a n ≤ 1/256) (hnuSmall : (n:Real)*coin p a n ≤ 1/32)
    (hCA : coin p a n*mean (lawOf hp hq a n)≤ 9/8)
    (hCB : coin p b n*mean (lawOf hp hq b n)≤ 9/8) :
    let A := lawOf hp hq a n
    let B := lawOf hp hq b n
    let u := A.prob
    0 < G A B 0 ∧
    (∀ j, j ≤ n → |G A B j/G A B 0-1| ≤ 2*(n:Real)*u) ∧
    (∀ j, j ≤ n → |G A B j/G A B 0-(1+(j:Real)/mean A)| ≤ 24*(n:Real)^2*u^2) := by
  dsimp only
  let A := lawOf hp hq a n
  let B := lawOf hp hq b n
  let u := A.prob
  let CA := mean A*u
  let CB := mean B*u
  let x := earlier B A
  change 0 < G A B 0 ∧
    (∀ j, j ≤ n → |G A B j/G A B 0-1| ≤ 2*(n:Real)*u) ∧
    (∀ j, j ≤ n → |G A B j/G A B 0-(1+(j:Real)/mean A)| ≤ 24*(n:Real)^2*u^2)
  have hprobEq : B.prob=u := heq.symm
  have hu : 0 < u := coin_pos hp hq a n
  have huS : u ≤ 1/256 := huSmall
  have hnuS : (n:Real)*u ≤ 1/32 := hnuSmall
  have hmuA : 0 < mean A := (one_div_pos.mpr hu).trans_le (actual_mean_ge_inv hp hq a n hn)
  have hmuB : 0 < mean B := (one_div_pos.mpr (coin_pos hp hq b n)).trans_le (actual_mean_ge_inv hp hq b n hn)
  have hCA0 : 1 ≤ CA := by
    have H := actual_mean_ge_inv hp hq a n hn
    change 1/u ≤ mean A at H
    exact (div_le_iff₀ hu).1 H
  have hCB0 : 1 ≤ CB := by
    have H := actual_mean_ge_inv hp hq b n hn
    change 1/B.prob ≤ mean B at H
    rw [hprobEq] at H
    exact (div_le_iff₀ hu).1 H
  have hCA' : CA ≤ 9/8 := by
    change mean A*u ≤ 9/8
    rw [mul_comm]
    exact hCA
  have hCB' : CB ≤ 9/8 := by
    change mean B*u ≤ 9/8
    rw [← hprobEq,mul_comm]
    exact hCB
  have hmuInv : 1/mean A ≤ u := by
    apply (div_le_iff₀ hmuA).2
    rw [mul_comm]
    exact hCA0
  have hx0 := actual_x_lower hp hq a b n hn
  change (mean A*(1-u)-(n:Real)*mean A*mean B*u*B.prob)/(mean A+mean B)≤ x at hx0
  rw [hprobEq] at hx0
  have hx1 := mul_le_mul_of_nonneg_left ((div_le_iff₀ (add_pos hmuA hmuB)).1 hx0) hu.le
  have hx2 : CA*(1-u)-(n:Real)*u*CA*CB ≤ x*(CA+CB) := by dsimp [CA,CB];linarith
  have hx3 : (1-u-2*((n:Real)*u)*CA*CB)/(CA+CB)≤ x := by
    apply (div_le_iff₀ (by linarith : 0 < CA+CB)).2
    have HH := mul_le_mul_of_nonneg_right hCA0 (show 0 ≤ 1-u by linarith)
    have Hpos : 0 ≤(n:Real)*u*CA*CB := mul_nonneg (mul_nonneg (mul_nonneg (by positivity) hu.le) (by linarith)) (by linarith)
    linarith
  have HM : (1-u)*x-2*((n:Real)*u)≤ mean A*G A B 0 := by
    have H := actual_G0_lower hp hq a b n
    change (1-u)*x-2*(n:Real)*u ≤ mean A*G A B 0 at H
    exact le_trans (by ring_nf; exact le_rfl) H
  have hM := RiisKernelVariation.lower_constant u ((n:Real)*u) CA CB x (mean A*G A B 0)
    hu.le huS (by positivity) hnuS hCA0 hCA' hCB0 hCB' hx3 HM
  have hg0pos : 0 < G A B 0 := by
    by_contra! H
    have HH := mul_nonpos_of_nonneg_of_nonpos hmuA.le H
    linarith
  let g : Nat→Real := fun j=> G A B (min j n)/G A B 0
  have g_eq (j : Nat) (hj : j ≤ n) : g j=G A B j/G A B 0 := by simp [g,min_eq_left hj]
  have hg0 : g 0=1 := by rw [g_eq 0 (by omega),div_self hg0pos.ne']
  have hgmono : Monotone g := by
    intro i j hij
    unfold g
    apply div_le_div_of_nonneg_right _ hg0pos.le
    exact G_mono_bounded A B (RiisRenewalMonotonic.mass_antitone hp.le hq.le a n) _ _
      (min_le_min_right n hij) (min_le_right _ _)
  have hDa : deficit A ≤ n := deficit_le_memory A hmuA (fun d _=> actual_h_nonneg hp hq a n d)
  have hinc (j : Nat) (hj : j < n) :
      |mean A*(g (j+1)-g j)-g (j+1)| ≤ 22*(n:Real)*u := by
    let E := mean A*(G A B (j+1)-G A B j)-G A B (j+1)
    have H0 := actual_source_increment_bound hp hq a b n (j+1) (by omega) (by omega)
    change |mean A*(G A B (j+1)-G A B (j+1-1))-G A B (j+1)| ≤
      (2*((n-1:Nat):Real)+4*(u*mean A)*deficit A)*u*B.prob at H0
    rw [show j+1-1=j by omega,hprobEq,mul_comm u (mean A)] at H0
    have hE : |E| ≤(2*(n:Real)+4*CA*deficit A)*u^2 := by
      have Hn : ((n-1:Nat):Real)≤ n := by exact_mod_cast Nat.sub_le n 1
      have Hc := mul_le_mul_of_nonneg_right (show 2*((n-1:Nat):Real)+4*CA*deficit A ≤ 2*(n:Real)+4*CA*deficit A by linarith) (sq_nonneg u)
      dsimp [E,CA] at *
      nlinarith
    have H := RiisKernelVariation.normalized_increment (n:Real) u (mean A) CA (deficit A) (G A B 0) E
      (by positivity) hu hmuA hg0pos hCA0 hCA' hDa rfl hM hE
    have HF : E/G A B 0=mean A*(g (j+1)-g j)-g (j+1) := by
      rw [g_eq (j+1) (by omega),g_eq j (by omega)]
      dsimp [E]
      field_simp [hg0pos.ne'] <;> ring
    rwa [← HF]
  have HV := RiisKernelVariation.variation n u (mean A) g hu hmuA hmuInv hnuS hg0 hgmono hinc
  have HA := RiisKernelVariation.affine_variation n u (mean A) g hu.le hmuA hmuInv hg0 HV.2
  refine ⟨hg0pos,?_,?_⟩
  · intro j hj
    simpa [g_eq j hj] using HV.1 j hj
  · intro j hj
    simpa [g_eq j hj] using HA j hj

end RiisActualUniformKernel
#print axioms RiisActualUniformKernel.actual_uniform_kernel

