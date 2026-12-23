import Mathlib.NumberTheory.SumPrimeReciprocals
import Mathlib.NumberTheory.PrimeCounting
import Mathlib.Tactic.Linarith

/-! Clusters of primes in short multiplicative intervals. Only divergence
of the sum of prime reciprocals is needed, with no prime-gap estimate. -/

namespace Lewis
open Finset

private theorem bounded_by_shift (f : ℕ → ℝ) (k : ℝ) (m : ℕ)
    (hf : ∀ n, 0 ≤ f n) (hk : 0 ≤ k)
    (hs : ∀ n, (k+1)*f (m+n) ≤ k*f n) : Summable f := by
  apply summable_of_sum_range_le hf (c := (k+1)*∑ i ∈ range m, f i)
  intro n
  have hu : (k+1)*(∑ i ∈ range n, f (m+i)) ≤ k*∑ i ∈ range n, f i := by
    rw [mul_sum, mul_sum]
    exact sum_le_sum (fun i _ => hs i)
  have hl : (∑ i ∈ range n, f i) ≤ ∑ i ∈ range (m+n), f i :=
    sum_le_sum_of_subset_of_nonneg (range_mono (by omega)) (fun i _ _ => hf i)
  rw [sum_range_add] at hl
  have h := mul_le_mul_of_nonneg_left hl (show 0 ≤ k+1 by linarith)
  linarith

private theorem no_geometric_growth (K M : ℕ) :
    ¬ ∀ n : ℕ, (K+1)*Nat.nth Nat.Prime n ≤ K * Nat.nth Nat.Prime (M+n) := by
  intro h
  let q := Nat.nth Nat.Prime
  let f := fun n : ℕ => (1 : ℝ) / (q n : ℝ)
  have hs : Summable f := by
    apply bounded_by_shift f K M (by intro n; unfold f; positivity) (by positivity)
    intro n
    have hp (i : ℕ) : (0 : ℝ) < q i := by exact_mod_cast (Nat.prime_nth_prime i).pos
    unfold f
    rw [← mul_div_assoc, ← mul_div_assoc, mul_one, mul_one,
      div_le_div_iff₀ (hp _) (hp _)]
    exact_mod_cast h n
  let ind := fun p : Nat.Primes => Nat.count Nat.Prime p.val
  have left (p : Nat.Primes) : q (ind p) = p.val := Nat.nth_count p.prop
  have hi : Function.Injective ind := by
    intro a b h'
    exact Subtype.ext ((left a).symm.trans ((congrArg q h').trans (left b)))
  apply Nat.Primes.not_summable_one_div
  have he : f ∘ ind = fun p : Nat.Primes => (1 : ℝ) / p.val := by
    funext p
    simp only [Function.comp_apply, f, left]
  rw [← he]
  exact hs.comp_injective hi

theorem cluster (D K B : ℕ) (hD : 0 < D) (hK : 0 < K) :
    ∃ (x : ℕ) (p : Fin D → ℕ), B ≤ x ∧ Function.Injective p ∧
      ∀ i, Nat.Prime (p i) ∧ K*x < p i ∧ p i ≤ (K+1)*x := by
  let q := Nat.nth Nat.Prime
  have mono : StrictMono q := Nat.nth_strictMono Nat.infinite_setOfPred_prime
  let A := K*B
  let M := A + K + D
  by_contra h
  apply no_geometric_growth K M
  intro n
  let x := B + (q n / K + 1)
  have lower : q n ≤ K*x := by
    unfold x
    rw [mul_add]
    have := Nat.lt_mul_div_succ (q n) hK
    omega
  have upper : K*x ≤ K*B + q n + K := by
    unfold x
    rw [mul_add, mul_add, mul_one, ← add_assoc]
    exact Nat.add_le_add_right (Nat.add_le_add_left (Nat.mul_div_le _ _) _) _
  have split : (K+1)*x ≤ q (M+n) := by
    by_contra! hsmall
    let p := fun i : Fin D => q (A+K+1+i.val+n)
    apply h
    refine ⟨x,p,Nat.le_add_right _ _,?_,?_⟩
    · intro i j h'
      have he := mono.injective h'
      exact Fin.ext (by omega)
    intro i
    refine ⟨Nat.prime_nth_prime _, ?_, ?_⟩
    · have hg := mono.add_le_nat (A+K+1+i.val) n
      unfold p
      unfold A at *
      omega
    · have hlast : i.val + 1 ≤ D :=
        (Nat.succ_le_succ (Nat.le_pred_of_lt i.isLt)).trans_eq (Nat.sub_add_cancel hD)
      have hbound : A+K+1+i.val+n ≤ M+n := by
        rw [add_assoc (A+K) 1 i.val, add_comm 1 i.val]
        exact Nat.add_le_add_right (Nat.add_le_add_left hlast _) _
      exact (mono.monotone hbound).trans hsmall.le
  change (K+1)*q n ≤ K*q (M+n)
  calc
    _ ≤ (K+1)*(K*x) := Nat.mul_le_mul_left _ lower
    _ = K*((K+1)*x) := mul_left_comm _ _ _
    _ ≤ _ := Nat.mul_le_mul_left _ split

#print axioms cluster
end Lewis
