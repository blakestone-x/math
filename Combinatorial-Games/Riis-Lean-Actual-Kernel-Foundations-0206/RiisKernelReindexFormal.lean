import Mathlib
import RiisKernelIdentityFormal
import RiisRenewalMonotonicFormal
/-! Exact reindexing and convolution bounds for Riis source kernel. -/
noncomputable section
open Finset Filter
open scoped BigOperators
namespace RiisKernelReindex
open RiisUnequal RiisKernelIdentity

def pi {m n : Nat} (A : Law m) (B : Law n) : Nat→Real := conv (full A) (full B)

theorem full_pair_summable {m n : Nat} (A : Law m) (B : Law n) :
    Summable (fun st : Nat×Nat=> full A st.1*full B st.2) := by
  have Hnon : 0 ≤(fun st : Nat×Nat=> full A st.1*full B st.2) :=
    fun st=> mul_nonneg (full_nonneg A _) (full_nonneg B _)
  rw [summable_prod_of_nonneg Hnon]
  constructor
  · intro i; exact (full_summable B).mul_left (full A i)
  · change Summable (fun i=>∑' j,full A i*full B j)
    simp_rw [tsum_mul_left,full_sum,mul_one]
    exact full_summable A

theorem pi_summable {m n : Nat} (A : Law m) (B : Law n) : Summable (pi A B) :=
  summable_sum_mul_range_of_summable_mul (full_pair_summable A B)

theorem pi_sum {m n : Nat} (A : Law m) (B : Law n) : ∑' t,pi A B t=1 := by
  have H := (full_summable A).tsum_mul_tsum_eq_tsum_sum_range (full_summable B) (full_pair_summable A B)
  rw [full_sum,full_sum,mul_one] at H
  exact H.symm

theorem pi_nonneg {m n : Nat} (A : Law m) (B : Law n) (t : Nat) : 0 ≤ pi A B t :=
  conv_full_nonneg A B t

theorem pi_le_one {m n : Nat} (A : Law m) (B : Law n) (t : Nat) : pi A B t ≤ 1 :=
  conv_full_le_one A B t

theorem pi_zero {m n : Nat} (A : Law m) (B : Law n) (t : Nat) (ht : t < m+n) :
    pi A B t=0 := by
  unfold pi conv
  apply sum_eq_zero
  intro i hi
  have hit : i ≤ t := by have := mem_range.mp hi; omega
  by_cases H : i < m
  · rw [full_zero A i H,zero_mul]
  · rw [full_zero B (t-i) (by omega),mul_zero]

theorem pi_lag {m n : Nat} (A : Law m) (B : Law n) (s : Nat) :
    pi A B (m+n+s)=RiisRenewalMonotonic.conv A.mass B.mass s := by
  unfold pi conv RiisRenewalMonotonic.conv
  rw [show m+n+s+1=m+(n+s+1) by omega,sum_range_add,
    sum_eq_zero (fun i hi=> by rw [full_zero A i (mem_range.mp hi),zero_mul]),zero_add]
  simp_rw [full_shift]
  calc
    _ = ∑ i∈range (n+s+1),if i ≤ s then A.mass i*B.mass (s-i) else 0 := by
      apply sum_congr rfl
      intro i hi
      have hi' := mem_range.mp hi
      by_cases H : i ≤ s
      · rw [if_pos H,show m+n+s-(m+i)=n+(s-i) by omega,full_shift]
      · rw [if_neg H,full_zero B (m+n+s-(m+i)) (by omega),mul_zero]
    _ = _ := by
      symm
      calc
        _ = ∑ i∈range (s+1),if i ≤ s then A.mass i*B.mass (s-i) else 0 := by
          apply sum_congr rfl
          intro i hi; rw [if_pos (by have := mem_range.mp hi; omega)]
        _ = _ := by
          apply sum_subset (range_mono (by omega))
          intro i hi hnot
          exact if_neg (by intro H;exact hnot (mem_range.mpr (by omega)))

theorem pi_lipschitz {m n : Nat} (A : Law m) (B : Law n)
    (hA : Antitone A.mass) (hB : Antitone B.mass) (t : Nat) :
    |pi A B (t+1)-pi A B t| ≤ A.prob*B.prob := by
  by_cases H : m+n ≤ t
  · let s := t-(m+n)
    have ht : t=m+n+s := by dsimp [s];omega
    rw [ht,show m+n+s+1=m+n+(s+1) by omega,pi_lag,pi_lag,← A.initial,← B.initial]
    exact RiisRenewalMonotonic.conv_lipschitz A.mass B.mass A.mass_nonneg B.mass_nonneg hA hB s
  · by_cases H' : t+1 < m+n
    · rw [pi_zero A B _ H',pi_zero A B _ (by omega),sub_zero,abs_zero,← A.initial,← B.initial]
      exact mul_nonneg (A.mass_nonneg _) (B.mass_nonneg _)
    · have he : t+1=m+n+0 := by omega
      rw [pi_zero A B t (by omega),sub_zero,he,pi_lag]
      unfold RiisRenewalMonotonic.conv
      simp [A.initial,B.initial]
      rw [← A.initial,← B.initial,abs_of_nonneg (mul_nonneg (A.mass_nonneg 0) (B.mass_nonneg 0))]

/-- Weighted Cauchy product identity. -/
theorem pi_weighted {m n : Nat} (A : Law m) (B : Law n) (g : Nat→Real)
    (hg : ∀ t,|g t| ≤ 1) :
    (∑' t,pi A B t*g t)=∑' i,full A i*(∑' j,full B j*g (i+j)) := by
  let H (st : Nat×Nat) := full A st.1*full B st.2*g (st.1+st.2)
  have HS : Summable H := by
    apply Summable.of_norm_bounded (fun st : Nat×Nat=> full A st.1*full B st.2) (full_pair_summable A B)
    intro st
    dsimp [H]
    rw [abs_mul,abs_of_nonneg (mul_nonneg (full_nonneg A _) (full_nonneg B _))]
    exact mul_le_of_le_one_right (mul_nonneg (full_nonneg A _) (full_nonneg B _)) (hg _)
  have HSigma : Summable (fun x : Σ t:Nat,antidiagonal t=> H (x.2:Nat×Nat)) :=
    (Finset.sigmaAntidiagonalEquivProd.summable_iff).mpr HS
  have HT := HSigma.tsum_sigma
  have HE := Finset.sigmaAntidiagonalEquivProd.tsum_eq H
  have HP := HS.tsum_prod
  -- use the sigma product and finite antidiagonal directly
  have HE' : (∑' x : Σ t:Nat,antidiagonal t,H (x.2:Nat×Nat))=∑' st,H st := HE
  have Hrow (t : Nat) : pi A B t*g t = ∑' (kl : ↥(antidiagonal t)), H kl.val := by
    calc
      _ = ∑ kl∈antidiagonal t,H kl := by
        unfold pi conv
        rw [← Finset.Nat.sum_antidiagonal_eq_sum_range_succ (fun i j => full A i*full B j),sum_mul]
        apply sum_congr rfl
        intro kl hkl
        have h1 := Finset.mem_antidiagonal.mp hkl
        simp [H,h1]
      _ = _ := by
        rw [← Finset.sum_finset_coe,← tsum_fintype]
        rfl
  calc
    _ = ∑' (t : Nat),∑' (kl : ↥(antidiagonal t)), H kl.val := tsum_congr Hrow
    _ = ∑' st,H st := HT.symm.trans HE'
    _ = _ := by
      rw [HP]
      apply tsum_congr
      intro i
      rw [← tsum_mul_left]
      apply tsum_congr
      intro j
      unfold H
      ring

/-- Source opponent kernel with convolution completion as summation variable. -/
def G {n : Nat} (A B : Law n) (b : Nat) : Real :=
  ∑' t,pi A B t*(full A (t-b)+full A (t-b+1))

end RiisKernelReindex
#print axioms RiisKernelReindex.pi_lipschitz
#print axioms RiisKernelReindex.pi_weighted


namespace RiisKernelReindex
open RiisUnequal RiisKernelIdentity

theorem pi_weighted_summable {m n : Nat} (A : Law m) (B : Law n)
    (g : Nat→Real) (hg : ∀ t,|g t| ≤ 1) :
    Summable (fun t=> pi A B t*g t) := by
  apply Summable.of_norm_bounded (pi A B) (pi_summable A B)
  intro t
  rw [Real.norm_eq_abs,abs_mul,abs_of_nonneg (pi_nonneg A B t)]
  exact (mul_le_mul_of_nonneg_left (hg t) (pi_nonneg A B t)).trans_eq (mul_one _)

theorem shifted_pi_product {n : Nat} (A B : Law n) (b : Nat) (hb : b ≤ n) :
    (∑' i,full A i*pi A B (i+b))=∑' t,pi A B t*full A (t-b) := by
  have H : Summable (fun t=> pi A B t*full A (t-b)) :=
    pi_weighted_summable A B _ (fun t=> by rw [abs_of_nonneg (full_nonneg A _)]; exact full_le_one A _)
  rw [← H.sum_add_tsum_nat_add b,sum_eq_zero (fun t ht=> by
    rw [pi_zero A B t (by have := mem_range.mp ht;omega),zero_mul]),zero_add]
  apply tsum_congr
  intro i
  rw [show i+b-b=i by omega,mul_comm]

theorem shifted_second_product {n : Nat} (A B : Law n) (hn : 0 < n) (b : Nat) (hb0 : 0 < b) (hb : b ≤ n) :
    (∑' i,full A i*pi A B (i-1+b))=∑' t,pi A B t*full A (t-b+1) := by
  have Hpoint (i : Nat) : full A i*pi A B (i-1+b)=full A i*pi A B (i+(b-1)) := by
    by_cases hi : i=0
    · subst i; simp [full_zero A 0 hn]
    · rw [show i-1+b=i+(b-1) by omega]
  simp_rw [Hpoint]
  rw [shifted_pi_product A B (b-1) (by omega)]
  apply tsum_congr
  intro t
  by_cases ht : b ≤ t
  · rw [show t-(b-1)=t-b+1 by omega]
  · rw [pi_zero A B t (by omega),zero_mul,zero_mul]

theorem kernel_eq_G {n : Nat} (A B : Law n) (hn : 0 < n) (d : Nat) (hd : d < n) :
    kernel A B d=G A B (n-d) := by
  have H1 : Summable (fun i=> full A i*pi A B (i+(n-d))) :=
    full_bounded_summable A _ (fun i=> by rw [abs_of_nonneg (pi_nonneg A B _)]; exact pi_le_one A B _)
  have H2 : Summable (fun i=> full A i*pi A B (i-1+(n-d))) :=
    full_bounded_summable A _ (fun i=> by rw [abs_of_nonneg (pi_nonneg A B _)]; exact pi_le_one A B _)
  have H3 : Summable (fun t=> pi A B t*full A (t-(n-d))) :=
    pi_weighted_summable A B _ (fun t=> by rw [abs_of_nonneg (full_nonneg A _)]; exact full_le_one A _)
  have H4 : Summable (fun t=> pi A B t*full A (t-(n-d)+1)) :=
    pi_weighted_summable A B _ (fun t=> by rw [abs_of_nonneg (full_nonneg A _)]; exact full_le_one A _)
  unfold kernel G pi at *
  simp_rw [mul_add]
  rw [Summable.tsum_add H1 H2,Summable.tsum_add H3 H4]
  change (∑' i,full A i*pi A B (i+(n-d)))+(∑' i,full A i*pi A B (i-1+(n-d))) =
    (∑' t,pi A B t*full A (t-(n-d)))+(∑' t,pi A B t*full A (t-(n-d)+1))
  rw [shifted_pi_product A B (n-d) (by omega),
    shifted_second_product A B hn (n-d) (by omega) (by omega)]

theorem source_score_identity {n : Nat} (A B : Law n) (hn : 0 < n) (hp : 0 < A.prob) (hq : 0 < B.prob) :
    score A B n n=∑ d∈range n,(h B d-h A d)*G A B (n-d) := by
  rw [score_kernel_identity A B hn hp hq]
  apply sum_congr rfl
  intro d hd
  rw [kernel_eq_G A B hn d (mem_range.mp hd)]

end RiisKernelReindex
#print axioms RiisKernelReindex.source_score_identity

