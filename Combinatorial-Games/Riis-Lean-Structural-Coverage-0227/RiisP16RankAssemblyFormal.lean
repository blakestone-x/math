import RiisP16ActualRankFormal
import Mathlib
namespace RiisP16RankAssembly
open RiisUnequal RiisKernelIdentity RiisRenewalMean RiisActualRank RiisP16Normalization
open RiisProfile Finset
open scoped BigOperators

theorem actual_mean_positive (w : Bits) (n : Nat) (hn : 0 < n) : 0 < mean (lawOf hp hq w n) :=
  (one_div_pos.mpr (RiisRenewalMean.coin_pos hp hq w n)).trans_le (actual_mean_ge_inv hp hq w n hn)

theorem actual_K_bound (w : Bits) (n : Nat) (hn : 0 < n) :
    0 ≤ K (lawOf hp hq w n) ∧ K (lawOf hp hq w n) ≤ n :=
  K_bounds _ (actual_mean_positive w n hn) (fun d _=>actual_h_nonneg hp hq w n d)

theorem actual_mean_inv (w : Bits) (n : Nat) (hn : 0 < n) :
    1/mean (lawOf hp hq w n) ≤ (lawOf hp hq w n).prob := by
  have hμ := actual_mean_positive w n hn
  apply (div_le_iff₀ hμ).2
  rw [mul_comm]
  exact (div_le_iff₀ (RiisRenewalMean.coin_pos hp hq w n)).1 (actual_mean_ge_inv hp hq w n hn)

theorem actual_mean_gt_n (w : Bits) (n : Nat) (ho : 2 ≤ ones w n) :
    (n:Real) < mean (lawOf hp hq w n) := by
  have hn : 0 < n := by have := ones_le w n;omega
  have hu := RiisRenewalMean.coin_pos hp hq w n
  have H := (P16.probability_bounds w n ho).2
  have h : (n:Real) < 1/coin p w n := (lt_div_iff₀ hu).2 (by linarith)
  exact h.trans_le (actual_mean_ge_inv hp hq w n hn)

theorem mean_gap_accepts_rank (a b : Bits) (n : Nat) (ho : 2 ≤ ones a n) (he : ones a n=ones b n) :
    let A := lawOf hp hq a n
    let B := lawOf hp hq b n
    2*(n:Real)*A.prob*S A B < |mean B-mean A| →
    ((1/2 < W p n n a b ↔ rank A < rank B) ∧ (W p n n a b < 1/2 ↔ rank B < rank A)) := by
  dsimp only
  let A := lawOf hp hq a n
  let B := lawOf hp hq b n
  intro H
  have hn : 0 < n := by have := ones_le a n;omega
  have HA := p16_constant_gate_actual a b n ho he H
  have HK := deltaK_bound A B (actual_mean_positive a n hn) (actual_mean_positive b n hn)
    (actual_mean_inv a n hn) (fun d _=>actual_h_nonneg hp hq b n d)
  have Hnon : 0≤ (n:Real)*A.prob*S A B := mul_nonneg (mul_nonneg (by positivity) (RiisRenewalMean.coin_pos hp hq a n).le) (S_nonneg A B)
  have Hdiff : |(rank B-rank A)-(mean B-mean A)|≤(n:Real)*A.prob*S A B := by
    convert HK using 2 <;> unfold rank <;> ring
  have HS := RiisP16Pruning.sign_error Hdiff (show (n:Real)*A.prob*S A B < |mean B-mean A| by linarith)
  exact ⟨HA.1.trans (sub_pos.symm.trans (HS.1.symm.trans sub_pos)),HA.2.trans (sub_neg.symm.trans (HS.2.symm.trans sub_neg))⟩

theorem prefix_accepts_rank (a b : Bits) (n : Nat) (ho : 2 ≤ ones a n) (he : ones a n=ones b n) :
    let A := lawOf hp hq a n
    let B := lawOf hp hq b n
    mean A < mean B → (∀ i,i ≤ n→0 ≤ prefixMass (delta A B) i) →
    1/2 < W p n n a b ∧ rank A < rank B := by
  dsimp only
  let A := lawOf hp hq a n
  let B := lawOf hp hq b n
  intro hmean hpre
  have hn : 0 < n := by have := ones_le a n;omega
  have hμA := actual_mean_positive a n hn
  have hμB := actual_mean_positive b n hn
  have HM := actual_mean_gt_n a n ho
  have HK := actual_K_bound b n hn
  have HK' : K B < mean A := HK.2.trans_lt HM
  have hcoef : 0 < 1-K B/mean A := by have Q := (div_lt_iff₀ hμA).2 (show K B < 1*mean A by simpa); linarith
  have HJ : 0 ≤ moment B-moment A := by
    rw [← sum_moment_delta]
    have Hsum := abel_prefix (delta A B) (fun d=>((n-d:Nat):Real)) n
    -- weighted order yields nonnegative result with last weight zero.
    rw [show ((∑ i∈range n,delta A B i*((n-i:Nat):Real)))=∑ d∈range n,((n-d:Nat):Real)*delta A B d by apply sum_congr rfl;intro i hi;ring] at Hsum
    rw [Hsum]
    apply add_nonneg
    · exact mul_nonneg (hpre n le_rfl) (by positivity)
    · apply sum_nonneg
      intro i hi
      exact mul_nonneg (hpre (i+1) (by have := mem_range.mp hi;omega)) (sub_nonneg.mpr (by exact_mod_cast (show n-(i+1) ≤ n-i by omega)))
  have HE : rank B-rank A=(1-K B/mean A)*(mean B-mean A)+(moment B-moment A)/mean A := by
    rw [← mean_mul_K A hμA,← mean_mul_K B hμB]
    unfold rank
    field_simp
    ring
  have Hrank : rank A < rank B := sub_pos.mp (by rw [HE];exact add_pos_of_pos_of_nonneg (mul_pos hcoef (sub_pos.mpr hmean)) (div_nonneg HJ hμA.le))
  exact ⟨p16_positive_prefix_actual a b n ho he hmean hpre,Hrank⟩

/-- For a directed strict race triangle, a certificate consisting of any
    accepted affine, mean-gap, or dominance gate for each directed edge
    is impossible. The result applies to genuine equal-composition racers. -/
def accepted (a b : Bits) (n : Nat) : Prop :=
  let A := lawOf hp hq a n
  let B := lawOf hp hq b n
  25*(n:Real)^2*A.prob^2*S A B < |rank B-rank A| ∨
  2*(n:Real)*A.prob*S A B < |mean B-mean A| ∨
  (mean A < mean B ∧ ∀ i,i ≤ n→0 ≤ prefixMass (delta A B) i)

theorem accepted_edge_rank (a b : Bits) (n : Nat) (ho : 2 ≤ ones a n) (he : ones a n=ones b n)
    (hacc : accepted a b n) (hw : 1/2 < W p n n a b) :
    rank (lawOf hp hq a n) < rank (lawOf hp hq b n) := by
  rcases hacc with H|H|⟨H,J⟩
  · exact (P16.p16_affine_gate_actual a b n ho he H).1.mp hw
  · exact (mean_gap_accepts_rank a b n ho he H).1.mp hw
  · exact (prefix_accepts_rank a b n ho he H J).2

theorem accepted_no_cycle (a b c : Bits) (n : Nat) (ho : 2 ≤ ones a n)
    (hab : ones a n=ones b n) (hbc : ones b n=ones c n)
    (A : accepted a b n) (B : accepted b c n) (C : accepted c a n) :
    ¬ (1/2 < W p n n a b ∧ 1/2 < W p n n b c ∧ 1/2 < W p n n c a) := by
  rintro ⟨H1,H2,H3⟩
  have r1 := accepted_edge_rank a b n ho hab A H1
  have r2 := accepted_edge_rank b c n (hab ▸ ho) hbc B H2
  have r3 := accepted_edge_rank c a n ((hab.trans hbc) ▸ ho) (hab.trans hbc).symm C H3
  exact (lt_irrefl _ (r1.trans (r2.trans r3)))
end RiisP16RankAssembly
#print axioms RiisP16RankAssembly.accepted_no_cycle

