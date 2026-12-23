import Mathlib
import RiisKernelIdentityFormal
import RiisRenewalMonotonicFormal
import RiisRenewalMeanFormal
/-! Exact race probabilities, source renewal comparison inequality, and a
    slightly sharper equal-length bound from monotonicity. -/
noncomputable section
open Finset Filter
open scoped BigOperators
namespace RiisRenewalRaceLower
open RiisUnequal RiisKernelIdentity RiisRenewalMean

def earlier {m n : Nat} (A : Law m) (B : Law n) : Real :=
  ∑' i,A.mass i*∑' j,if i < j then B.mass j else 0
def tie {m n : Nat} (A : Law m) (B : Law n) : Real :=
  ∑' i,A.mass i*B.mass i

def basePair {m n : Nat} (A : Law m) (B : Law n) (st : Nat×Nat) : Real :=
  A.mass st.1*B.mass st.2

theorem base_pair_summable {m n : Nat} (A : Law m) (B : Law n) :
    Summable (basePair A B) := by
  have Hpos : 0 ≤ basePair A B := fun _=> mul_nonneg (A.mass_nonneg _) (B.mass_nonneg _)
  rw [summable_prod_of_nonneg Hpos]
  constructor
  · intro i; exact B.normalized.summable.mul_left (A.mass i)
  · change Summable (fun i=>∑' j,A.mass i*B.mass j)
    simp only [tsum_mul_left,B.normalized.tsum_eq,mul_one]
    exact A.normalized.summable

theorem pair_indicator_summable {m n : Nat} (A : Law m) (B : Law n)
    (P : Nat→Nat→Prop) [DecidableRel P] :
    Summable (fun st : Nat×Nat=> if P st.1 st.2 then basePair A B st else 0) := by
  apply Summable.of_nonneg_of_le _ _ (base_pair_summable A B)
  · intro st; split <;> first | exact mul_nonneg (A.mass_nonneg _) (B.mass_nonneg _) | exact le_rfl
  · intro st; split <;> first | exact le_rfl | exact mul_nonneg (A.mass_nonneg _) (B.mass_nonneg _)

theorem lag_earlier_pair {m n : Nat} (A : Law m) (B : Law n) :
    earlier A B=∑' i,∑' j,if i < j then basePair A B (i,j) else 0 := by
  unfold earlier
  simp_rw [← tsum_mul_left]
  apply tsum_congr
  intro i
  apply tsum_congr
  intro j
  unfold basePair
  split_ifs <;> ring

theorem race_partition {m n : Nat} (A : Law m) (B : Law n) :
    earlier A B+earlier B A+tie A B=1 := by
  let F (st : Nat×Nat) := if st.1 < st.2 then basePair A B st else 0
  let G (st : Nat×Nat) := if st.2 < st.1 then basePair A B st else 0
  let T (st : Nat×Nat) := if st.1=st.2 then basePair A B st else 0
  have HF := pair_indicator_summable A B (fun i j=> i < j)
  have HG := pair_indicator_summable A B (fun i j=> j < i)
  have HT := pair_indicator_summable A B (fun i j=> i=j)
  change Summable F at HF
  change Summable G at HG
  change Summable T at HT
  have HFsum : earlier A B=∑' i,∑' j,F (i,j) := lag_earlier_pair A B
  have HGsum : earlier B A=∑' i,∑' j,G (i,j) := by
    rw [lag_earlier_pair]
    have H : Summable (Function.uncurry (fun i j=> G (i,j))) := HG
    rw [← H.tsum_comm]
    apply tsum_congr
    intro j
    apply tsum_congr
    intro i
    simp [G,basePair,mul_comm]
  have HTsum : tie A B=∑' i,∑' j,T (i,j) := by
    unfold tie
    apply tsum_congr
    intro i
    rw [tsum_eq_single i]
    · simp [T,basePair]
    · intro j hj; simp [T,Ne.symm hj]
  have HFpos : 0 ≤ F := by intro st; dsimp [F,basePair]; split <;> first | exact mul_nonneg (A.mass_nonneg _) (B.mass_nonneg _) | exact le_rfl
  have HGpos : 0 ≤ G := by intro st; dsimp [G,basePair]; split <;> first | exact mul_nonneg (A.mass_nonneg _) (B.mass_nonneg _) | exact le_rfl
  have HTpos : 0 ≤ T := by intro st; dsimp [T,basePair]; split <;> first | exact mul_nonneg (A.mass_nonneg _) (B.mass_nonneg _) | exact le_rfl
  have HFa := (summable_prod_of_nonneg HFpos).1 HF
  have HGa := (summable_prod_of_nonneg HGpos).1 HG
  have HTa := (summable_prod_of_nonneg HTpos).1 HT
  rw [HFsum,HGsum,HTsum,← Summable.tsum_add HFa.2 HGa.2,← Summable.tsum_add (HFa.2.add HGa.2) HTa.2]
  have Hpoint (i : Nat) : (∑' j,F (i,j))+(∑' j,G (i,j))+(∑' j,T (i,j))=
      ∑' j,basePair A B (i,j) := by
    rw [← Summable.tsum_add (HFa.1 i) (HGa.1 i),← Summable.tsum_add ((HFa.1 i).add (HGa.1 i)) (HTa.1 i)]
    apply tsum_congr
    intro j
    unfold F G T
    split_ifs <;> try ring
    all_goals omega
  simp_rw [Hpoint,basePair,tsum_mul_left,B.normalized.tsum_eq,mul_one,A.normalized.tsum_eq]

theorem lag_tail_as_tsum {n : Nat} (A : Law n) (i : Nat) :
    tail (full A) (n+i)=∑' j,if i < j then A.mass j else 0 := by
  rw [tail_indicator]
  have H := tail_indicator_summable A (n+i)
  rw [← H.sum_add_tsum_nat_add n,sum_eq_zero (fun j hj=> if_neg (by have := mem_range.mp hj;omega)),zero_add]
  apply tsum_congr
  intro j
  rw [show j+n=n+j by omega,full_shift]
  congr 1
  apply propext;omega

theorem earlier_as_tail {n : Nat} (A B : Law n) :
    earlier B A=∑' i,B.mass i*tail (full A) (n+i) := by
  unfold earlier
  simp_rw [lag_tail_as_tsum]

def cross {m n : Nat} (A : Law m) (B : Law n) (k : Nat) : Real :=
  ∑' i,A.mass (i+k)*B.mass i

theorem cross_summable {m n : Nat} (A : Law m) (B : Law n) (hA : Antitone A.mass) (k : Nat) :
    Summable (fun i=> A.mass (i+k)*B.mass i) := by
  apply Summable.of_nonneg_of_le _ _ (B.normalized.summable.mul_left (A.mass 0))
  · intro i; exact mul_nonneg (A.mass_nonneg _) (B.mass_nonneg _)
  · intro i; exact mul_le_mul_of_nonneg_right (hA (Nat.zero_le _)) (B.mass_nonneg _)

theorem cross_zero_tie {m n : Nat} (A : Law m) (B : Law n) : cross A B 0=tie A B := by simp [cross,tie]
theorem tie_comm {m n : Nat} (A : Law m) (B : Law n) : tie A B=tie B A := by simp [tie,mul_comm]

theorem lag_sum_diff {m : Nat} (A : Law m) (k : Nat) :
    (∑' i,(A.mass i-A.mass (i+k)))=∑ i∈range k,A.mass i := by
  have HS := (summable_nat_add_iff k).2 A.normalized.summable
  rw [A.normalized.summable.tsum_sub HS]
  linarith [(A.normalized.summable).sum_add_tsum_nat_add k]

theorem cross_gap {m n : Nat} (A : Law m) (B : Law n) (hA : Antitone A.mass)
    (hB : Antitone B.mass) (k : Nat) :
    0 ≤ tie A B-cross A B k ∧ tie A B-cross A B k ≤(k:Real)*A.prob*B.prob := by
  rw [← cross_zero_tie A B]
  unfold cross
  rw [← (cross_summable A B hA 0).tsum_sub (cross_summable A B hA k)]
  simp only [Nat.add_zero,← sub_mul]
  have H0 (i : Nat) : 0 ≤ A.mass i-A.mass (i+k) := sub_nonneg.mpr (hA (by omega))
  constructor
  · exact tsum_nonneg (fun i=> mul_nonneg (H0 i) (B.mass_nonneg i))
  · have HS := (A.normalized.summable.sub ((summable_nat_add_iff k).2 A.normalized.summable)).mul_right B.prob
    have HL : Summable (fun i=>(A.mass i-A.mass (i+k))*B.mass i) := by
      simp_rw [sub_mul]
      exact (cross_summable A B hA 0).sub (cross_summable A B hA k)
    calc
      _ ≤ ∑' i,(A.mass i-A.mass (i+k))*B.prob := HL.tsum_le_tsum (fun i=> mul_le_mul_of_nonneg_left
        (by rw [← B.initial]; exact hB (Nat.zero_le i)) (H0 i)) HS
      _ = (∑ i∈range k,A.mass i)*B.prob := by rw [tsum_mul_right,lag_sum_diff]
      _ ≤ _ := by
        apply mul_le_mul_of_nonneg_right _ (by rw [← B.initial]; exact B.mass_nonneg 0)
        calc
          _ ≤ ∑ i∈range k,A.prob := by apply sum_le_sum; intro i hi; rw [← A.initial]; exact hA (Nat.zero_le i)
          _ = _ := by simp [nsmul_eq_mul]

theorem earlier_cross {n : Nat} (A B : Law n) (hp : 0 < A.prob) (hA : Antitone A.mass) :
    earlier B A=∑ d∈range n,h A d*cross A B (n-d) := by
  rw [earlier_as_tail]
  simp_rw [tail_formula A hp,Finset.mul_sum]
  have Hpoint (i : Nat) : (∑ d∈range n,B.mass i*(h A d*full A (n+i+(n-d)))) =
      ∑ d∈range n,h A d*(A.mass (i+(n-d))*B.mass i) := by
    apply sum_congr rfl
    intro d hd
    rw [show n+i+(n-d)=n+(i+(n-d)) by omega,full_shift]
    ring
  simp_rw [Hpoint]
  rw [Summable.tsum_finsetSum (fun d _=>(cross_summable A B hA (n-d)).mul_left (h A d))]
  simp_rw [tsum_mul_left,cross]

theorem earlier_deficit {n : Nat} (A B : Law n)
    (hp : 0 < A.prob) (hq : 0 < B.prob) (hA : Antitone A.mass) (hB : Antitone B.mass)
    (hh : ∀ d∈range n,0 ≤ h A d) :
    0 ≤ mean A*tie A B-earlier B A ∧
    mean A*tie A B-earlier B A ≤(n:Real)*mean A*A.prob*B.prob := by
  rw [earlier_cross A B hp hA]
  unfold mean
  rw [sum_mul,← sum_sub_distrib]
  have HE (d : Nat) : h A d*tie A B-h A d*cross A B (n-d)=
      h A d*(tie A B-cross A B (n-d)) := by ring
  simp_rw [HE]
  constructor
  · exact sum_nonneg (fun d hd=> mul_nonneg (hh d hd) (cross_gap A B hA hB (n-d)).1)
  · calc
      _ ≤ ∑ d∈range n,h A d*((n:Real)*A.prob*B.prob) := by
        apply sum_le_sum
        intro d hd
        apply mul_le_mul_of_nonneg_left _ (hh d hd)
        have Hd := (cross_gap A B hA hB (n-d)).2
        have Hn : ((n-d:Nat):Real)≤ n := by exact_mod_cast Nat.sub_le n d
        exact Hd.trans (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right Hn hp.le) hq.le)
      _ = _ := by rw [← sum_mul]; ring

theorem mean_nonneg {n : Nat} (A : Law n) (hh : ∀ d∈range n,0 ≤ h A d) :
    0 ≤ mean A := Finset.sum_nonneg hh

/-- Sharper equal-memory renewal comparison, sufficient for the source lower
    race-probability bound. -/
theorem renewal_race_bound {n : Nat} (A B : Law n)
    (hp : 0 < A.prob) (hq : 0 < B.prob) (hA : Antitone A.mass) (hB : Antitone B.mass)
    (hhA : ∀ d∈range n,0 ≤ h A d) (hhB : ∀ d∈range n,0 ≤ h B d) :
    |mean A*earlier A B-mean B*earlier B A| ≤
      (n:Real)*mean A*mean B*A.prob*B.prob := by
  have HA := earlier_deficit A B hp hq hA hB hhA
  have HB := earlier_deficit B A hq hp hB hA hhB
  rw [tie_comm B A] at HB
  have H1 := mul_le_mul_of_nonneg_left HA.2 (mean_nonneg B hhB)
  have H2 := mul_le_mul_of_nonneg_left HB.2 (mean_nonneg A hhA)
  have H3 := mul_nonneg (mean_nonneg B hhB) HA.1
  have H4 := mul_nonneg (mean_nonneg A hhA) HB.1
  exact abs_le.mpr ⟨by linarith,by linarith⟩

theorem actual_renewal_race_bound {p : Real} (hp : 0 < p) (hq : p < 1) (a b : Bits) (n : Nat) :
    let A := lawOf hp hq a n
    let B := lawOf hp hq b n
    |mean A*earlier A B-mean B*earlier B A| ≤(n:Real)*mean A*mean B*A.prob*B.prob := by
  dsimp only
  apply renewal_race_bound
  · exact coin_pos hp hq a n
  · exact coin_pos hp hq b n
  · exact RiisRenewalMonotonic.mass_antitone hp.le hq.le a n
  · exact RiisRenewalMonotonic.mass_antitone hp.le hq.le b n
  · intro d hd; exact actual_h_nonneg hp hq a n d
  · intro d hd; exact actual_h_nonneg hp hq b n d

end RiisRenewalRaceLower
#print axioms RiisRenewalRaceLower.actual_renewal_race_bound
#print axioms RiisRenewalRaceLower.race_partition

