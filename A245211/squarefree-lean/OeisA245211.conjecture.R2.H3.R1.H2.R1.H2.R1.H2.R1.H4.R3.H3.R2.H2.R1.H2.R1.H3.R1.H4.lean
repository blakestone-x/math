import OMAReductions.R_OeisA245211_conjecture_R2_H3_R1_H2_R1_H2_R1_H2_R1_H4_R3_H3_R2_H2_R1_H2_R1_H3_R1
import Mathlib
import Mathlib.Dynamics.PeriodicPts.Lemmas

/-
# Three breaks in a squarefree A245211 cycle

Prime counts 297. A run of 27 unit steps fixes the residue at minus one
modulo 1181895. The last multiplier returning to this residue must be a unit.
So at the second break we check only the possible remaining products coprime
to the modulus, including 1. Other products are excluded symbolically.

The finite orbit after the first break is computed internally. Checking closure
under unit transitions removes any dependence on the chosen cutoff. Splitting
the first divisor by its early exponents keeps kernel evaluation local.
Each block is a proof in PLift so that its computation is checked before
moving to the next block, bounding the peak memory during elaboration.

Cycle method: B. Stone, A245211, squarefree enumeration, 26 November 2026.
https://github.com/blakestone-x/math/blob/948d890882b880915411a5cea3e7a2dc0aff0da7/A245211/A245211-research.tex
Cycle extraction, Lucas checker and walk invariant adapted from the merged proof
for 225 and 231. Lean checks all prime certificates, divisors and transitions.
-/

-- Source: https://github.com/lefttosolve2/open-math-agents/blob/89df169101f8c1aaf8475c5df75cb340da47e1da/proofs/OeisA245211.conjecture.R2.H3.R1.H2.R1.H2.R1.H2.R1.H4.R3.H3.R2.H2.R1.H2.R1.H3.R1.H2.lean (via LTS Wiki)
namespace ThreeBreaks

open Finset Function
open OMA.R_OeisA245211_conjecture_R2
  (baseProduct_lt large_prime squarefree_fixed_point_product)

-- Cycle extraction follows the length-independent argument of reduction
-- OeisA245211.conjecture.R2.H3.R1.H2.R1.H2.R1.H2.R1.H4.R2.
section FiniteProducts

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- No nonempty proper subset can be closed under a prime-divisibility map:
its integer product quotient is already too large. -/
private theorem closed_subset_is_all (p : ι → ℕ)
    (hp : ∀ i, (p i).Prime) (hi : Injective p)
    (hbalance : (∏ i, (2 * p i + 1)) =
      (2 ^ Fintype.card ι + 1) * ∏ i, p i)
    (f : ι → ι) (hf : ∀ i, p i ∣ 2 * p (f i) + 1)
    (S : Finset ι) (hS : S.Nonempty) (hclosed : ∀ i ∈ S, f i ∈ S) :
    S = univ := by
  have hdiv : (∏ i ∈ S, p i) ∣ ∏ i ∈ S, (2 * p i + 1) := by
    apply Finset.prod_dvd_of_isRelPrime
    · intro i _ j _ hij
      apply Nat.coprime_iff_isRelPrime.mp
      exact (Nat.coprime_primes (hp i) (hp j)).mpr (fun h => hij (hi h))
    · intro i him
      exact (hf i).trans (dvd_prod_of_mem _ (hclosed i him))
  obtain ⟨k, hk⟩ := hdiv
  have hSpos : 0 < ∏ i ∈ S, p i := prod_pos fun i _ => (hp i).pos
  have hkmin : 2 ^ S.card + 1 ≤ k := by
    have hstrict := baseProduct_lt p S hS hp
    rw [hk, mul_comm (∏ i ∈ S, p i) k] at hstrict
    exact Nat.succ_le_of_lt ((Nat.mul_lt_mul_right hSpos).mp hstrict)

  let T : Finset ι := univ \ S
  have hdisj : Disjoint T S := disjoint_sdiff_self_left
  have hcover : T ∪ S = univ := sdiff_union_of_subset (subset_univ S)
  have hcard : Fintype.card ι = T.card + S.card := by
    rw [← card_union_of_disjoint hdisj, hcover, card_univ]
  have hremaining : k * (∏ i ∈ T, (2 * p i + 1)) =
      (2 ^ Fintype.card ι + 1) * ∏ i ∈ T, p i := by
    have htotal := hbalance
    rw [← hcover, prod_union hdisj, prod_union hdisj, hk] at htotal
    apply Nat.eq_of_mul_eq_mul_right hSpos
    nlinarith only [htotal]
  by_contra hproper
  have hT : T.Nonempty := by
    apply nonempty_iff_ne_empty.mpr
    intro hempty
    apply hproper
    simpa only [hempty, empty_union] using hcover
  have hTpos : 0 < ∏ i ∈ T, p i := prod_pos fun i _ => (hp i).pos
  have hTbound : 2 ^ T.card * (∏ i ∈ T, p i) ≤
      ∏ i ∈ T, (2 * p i + 1) := by
    rw [← prod_const, ← prod_mul_distrib]
    exact prod_le_prod' fun _ _ => Nat.le_succ _
  have hineq := Nat.mul_le_mul hkmin hTbound
  rw [hremaining, hcard, pow_add, ← mul_assoc] at hineq
  have hcancel : (2 ^ S.card + 1) * 2 ^ T.card ≤
      2 ^ T.card * 2 ^ S.card + 1 := le_of_mul_le_mul_right hineq hTpos
  have htwo : 2 ≤ 2 ^ T.card := by
    simpa using Nat.pow_le_pow_right (by decide : 0 < (2 : ℕ)) (card_pos.mpr hT)
  rw [add_mul, one_mul, mul_comm (2 ^ S.card)] at hcancel
  omega

/-- A finite function with no nonempty proper closed subset has an enumeration
in which it is exactly cyclic successor. -/
private theorem enumerate_cycle [Nonempty ι] (f : ι → ι)
    (hfull : ∀ S : Finset ι, S.Nonempty →
      (∀ i ∈ S, f i ∈ S) → S = univ) :
    Bijective f ∧ ∃ e : Fin (Fintype.card ι) ≃ ι,
      ∀ i, e ((⟨(i.val + 1) % _, Nat.mod_lt _ (Nat.zero_lt_of_lt i.isLt)⟩)) = f (e i) := by
  have hsurj : Surjective f := by
    have himage : univ.image f = univ := by
      apply hfull _ (univ_nonempty.image f)
      intro i _
      exact mem_image.mpr ⟨i, mem_univ i, rfl⟩
    intro y
    have hy : y ∈ univ.image f := by rw [himage]; exact mem_univ y
    obtain ⟨x, _, hxy⟩ := mem_image.mp hy
    exact ⟨x, hxy⟩
  have hinj : Injective f := Finite.injective_iff_surjective.mpr hsurj
  classical
  let x : ι := Classical.choice inferInstance
  let period : ℕ := minimalPeriod f x
  have hperiodpos : 0 < period :=
    minimalPeriod_pos_of_mem_periodicPts (hinj.mem_periodicPts x)
  let orbit : Finset ι := (range period).image (fun j => f^[j] x)
  have horbit : orbit = univ := by
    apply hfull
    · exact ⟨x, mem_image.mpr ⟨0, mem_range.mpr hperiodpos, rfl⟩⟩
    · intro y hy
      obtain ⟨j, _, rfl⟩ := mem_image.mp hy
      refine mem_image.mpr ⟨(j + 1) % period,
        mem_range.mpr (Nat.mod_lt _ hperiodpos), ?_⟩
      dsimp only [period]
      rw [iterate_mod_minimalPeriod_eq, iterate_succ_apply']
  have horbitcard : orbit.card = period := by
    dsimp only [orbit]
    rw [card_image_of_injOn, card_range]
    intro i hi j hj hij
    exact (iterate_eq_iterate_iff_of_lt_minimalPeriod
      (mem_range.mp hi) (mem_range.mp hj)).mp hij
  have hperiod : minimalPeriod f x = Fintype.card ι := by
    rw [horbit, card_univ] at horbitcard
    exact horbitcard.symm
  let enumerate : Fin (Fintype.card ι) → ι := fun i => f^[i.val] x
  have heinj : Injective enumerate := by
    intro i j hij
    apply Fin.ext
    exact (iterate_eq_iterate_iff_of_lt_minimalPeriod
      (by rw [hperiod]; exact i.isLt)
      (by rw [hperiod]; exact j.isLt)).mp hij
  have hesurj : Surjective enumerate := by
    intro y
    have hy : y ∈ orbit := by rw [horbit]; exact mem_univ y
    obtain ⟨j, hj, hjy⟩ := mem_image.mp hy
    refine ⟨⟨j, ?_⟩, hjy⟩
    have hjlt : j < minimalPeriod f x := mem_range.mp hj
    rwa [hperiod] at hjlt
  refine ⟨⟨hinj, hsurj⟩, Equiv.ofBijective enumerate ⟨heinj, hesurj⟩, ?_⟩
  intro i
  change f^[((i.val + 1) % Fintype.card ι)] x = f (f^[i.val] x)
  have hindex : (i.val + 1) % Fintype.card ι =
      (i.val + 1) % minimalPeriod f x :=
    congrArg (fun k : ℕ => (i.val + 1) % k) hperiod.symm
  rw [hindex, iterate_mod_minimalPeriod_eq, iterate_succ_apply']

end FiniteProducts


end ThreeBreaks
namespace ThreeBreaks

private def powMod (a m : ℕ) : ℕ → ℕ :=
  Nat.binaryRec (1 % m) fun b _ r =>
    let square := r * r % m
    if b then square * a % m else square

private theorem powMod_eq (a m e : ℕ) : powMod a m e = a ^ e % m := by
  induction e using Nat.binaryRec' with
  | zero => simp [powMod]
  | bit b n hb ih =>
    unfold powMod at ih ⊢
    rw [Nat.binaryRec_eq b n (Or.inr hb), ih]
    cases b
    · simp only [Nat.bit_false, Bool.false_eq_true, if_false]
      rw [Nat.mul_comm 2 n, pow_mul, pow_two]
      exact (Nat.mul_mod _ _ _).symm
    · simp only [Nat.bit_true, if_true]
      rw [Nat.mul_comm 2 n, pow_succ, pow_mul, pow_two]
      rw [← Nat.mul_mod (a ^ n) (a ^ n) m, Nat.mod_mul_mod]

private theorem powMod_eq_one_iff {a m e : ℕ} (hm : 1 < m) :
    powMod a m e = 1 ↔ (a : ZMod m) ^ e = 1 := by
  rw [powMod_eq, ← Nat.cast_pow]
  simpa only [Nat.cast_one, Nat.mod_eq_of_lt hm] using
    (ZMod.natCast_eq_natCast_iff' (a ^ e) 1 m).symm

private structure Certificate where
  prime : ℕ
  generator : ℕ
  factors : List ℕ

private def check (c : Certificate) (verified : List ℕ) : Bool :=
  decide (1 < c.prime) && decide (c.factors.prod = c.prime - 1) &&
    (c.factors.all (fun q => verified.contains q)) &&
    decide (powMod c.generator c.prime (c.prime - 1) = 1) &&
    c.factors.all (fun q => decide (powMod c.generator c.prime ((c.prime - 1) / q) ≠ 1))

private theorem check_sound {verified : List ℕ} (hv : ∀ p ∈ verified, Nat.Prime p)
    {c : Certificate} (h : check c verified = true) : c.prime.Prime := by
  simp only [check, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true,
    List.contains_eq_mem] at h
  obtain ⟨⟨⟨⟨hp, hprod⟩, hknown⟩, hg⟩, horder⟩ := h
  apply lucas_primality c.prime (c.generator : ZMod c.prime) ((powMod_eq_one_iff hp).mp hg)
  intro q hq hd
  rw [← hprod] at hd
  have hqmem := mem_list_primes_of_dvd_prod hq.prime
    (fun r hr => (hv r (hknown r hr)).prime) hd
  exact fun heq => horder q hqmem ((powMod_eq_one_iff hp).mpr heq)

private def checkAll : List Certificate → List ℕ → Bool
  | [], _ => true
  | c :: cs, verified => check c verified && checkAll cs (c.prime :: verified)

private theorem checkAll_sound (cs : List Certificate) (verified : List ℕ)
    (hv : ∀ p ∈ verified, Nat.Prime p) (h : checkAll cs verified = true) :
    ∀ p ∈ cs.map Certificate.prime, Nat.Prime p := by
  induction cs generalizing verified with
  | nil => simp
  | cons c cs ih =>
    change (check c verified && checkAll cs (c.prime :: verified)) = true at h
    rw [Bool.and_eq_true] at h
    obtain ⟨hc, hs⟩ := h
    have hp := check_sound hv hc
    intro p hmem
    rcases List.mem_cons.mp hmem with rfl | hmem
    · exact hp
    · refine ih (c.prime :: verified) (fun r hr => ?_) hs p hmem
      rcases List.mem_cons.mp hr with rfl | hr
      · exact hp
      · exact hv r hr

private def certificates : List Certificate := [
  ⟨2, 1, []⟩,
  ⟨3, 2, [2]⟩,
  ⟨5, 2, [2, 2]⟩,
  ⟨7, 3, [2, 3]⟩,
  ⟨11, 2, [2, 5]⟩,
  ⟨13, 2, [2, 2, 3]⟩,
  ⟨17, 3, [2, 2, 2, 2]⟩,
  ⟨19, 2, [2, 3, 3]⟩,
  ⟨23, 5, [2, 11]⟩,
  ⟨29, 2, [2, 2, 7]⟩,
  ⟨31, 3, [2, 3, 5]⟩,
  ⟨37, 2, [2, 2, 3, 3]⟩,
  ⟨41, 6, [2, 2, 2, 5]⟩,
  ⟨43, 3, [2, 3, 7]⟩,
  ⟨47, 5, [2, 23]⟩,
  ⟨53, 2, [2, 2, 13]⟩,
  ⟨67, 2, [2, 3, 11]⟩,
  ⟨73, 5, [2, 2, 2, 3, 3]⟩,
  ⟨79, 3, [2, 3, 13]⟩,
  ⟨83, 2, [2, 41]⟩,
  ⟨131, 2, [2, 5, 13]⟩,
  ⟨139, 2, [2, 3, 23]⟩,
  ⟨167, 5, [2, 83]⟩,
  ⟨173, 2, [2, 2, 43]⟩,
  ⟨191, 19, [2, 5, 19]⟩,
  ⟨251, 6, [2, 5, 5, 5]⟩,
  ⟨263, 5, [2, 131]⟩,
  ⟨383, 5, [2, 191]⟩,
  ⟨503, 5, [2, 251]⟩,
  ⟨683, 5, [2, 11, 31]⟩,
  ⟨953, 3, [2, 2, 2, 7, 17]⟩,
  ⟨3019, 2, [2, 3, 503]⟩,
  ⟨5347, 3, [2, 3, 3, 3, 3, 3, 11]⟩,
  ⟨20857, 10, [2, 2, 2, 3, 11, 79]⟩,
  ⟨23761, 7, [2, 2, 2, 2, 3, 3, 3, 5, 11]⟩,
  ⟨29527, 3, [2, 3, 7, 19, 37]⟩,
  ⟨81197, 2, [2, 2, 53, 383]⟩,
  ⟨87211, 13, [2, 3, 3, 3, 5, 17, 19]⟩,
  ⟨217981, 2, [2, 2, 3, 3, 5, 7, 173]⟩,
  ⟨694387, 7, [2, 3, 3, 3, 7, 11, 167]⟩,
  ⟨13078861, 2, [2, 2, 3, 5, 217981]⟩,
  ⟨363150181, 14, [2, 2, 3, 3, 5, 29, 73, 953]⟩,
  ⟨3793739233, 13, [2, 2, 2, 2, 2, 3, 23, 47, 139, 263]⟩,
  ⟨71925114571, 2, [2, 3, 5, 29527, 81197]⟩,
  ⟨6215074747201, 13, [2, 2, 2, 2, 2, 2, 3, 3, 3, 5, 5, 11, 13078861]⟩,
  ⟨76744527750731, 2, [2, 5, 7, 3019, 363150181]⟩,
  ⟨242099935645987, 3, [2, 3, 3, 11, 17, 71925114571]⟩,
  ⟨14973866897175265228063698945547, 11, [2, 3, 3, 3, 3, 7, 7, 11, 19, 31, 3793739233, 76744527750731]⟩]

set_option maxRecDepth 8192 in
set_option maxHeartbeats 8000000 in
private theorem certificates_valid : checkAll certificates [] = true := by decide +kernel
theorem certified {factors : List ℕ}
    (h : factors.all (fun p => (certificates.map Certificate.prime).contains p) = true) :
    ∀ p ∈ factors, Nat.Prime p := by
  intro p hp
  apply checkAll_sound certificates [] (by simp) certificates_valid
  simpa only [List.contains_eq_mem, decide_eq_true_eq] using (List.all_eq_true.mp h p hp)


end ThreeBreaks

namespace ThreeBreaks
open Finset

/-- The product of all prime tokens assigned to one position. -/
def tokenMultiplier {ι : Type*} [DecidableEq ι] (L : List ℕ)
    (pos : Fin L.length → ι) (i : ι) : ℕ :=
  ∏ j : Fin L.length, if pos j = i then L[j] else 1

/-- Every factorization of a finite product of prime occurrences allocates
each occurrence to exactly one factor.  Repeated primes remain distinct
because the allocation is indexed by positions in the list. -/
theorem allocate_prime_tokens {ι : Type*} [Fintype ι] [DecidableEq ι]
    (L : List ℕ) (hL : ∀ q ∈ L, Nat.Prime q)
    (d : ι → ℕ) (hprod : (∏ i, d i) = L.prod) :
    ∃ pos : Fin L.length → ι, ∀ i, d i = tokenMultiplier L pos i := by
  classical
  revert hprod
  revert d
  revert hL
  induction L with
  | nil =>
      intro hL d hprod
      refine ⟨Fin.elim0, ?_⟩
      intro i
      have hdiv : d i ∣ 1 := by
        simpa only [hprod, List.prod_nil] using
          (dvd_prod_of_mem d (mem_univ i))
      simpa [tokenMultiplier] using hdiv
  | cons q L ih =>
      intro hL d hprod
      have hq : q.Prime := hL q (by simp)
      have htailprime : ∀ t ∈ L, t.Prime := by
        intro t ht
        exact hL t (by simp [ht])
      have hqdiv : q ∣ ∏ i, d i := by
        rw [hprod, List.prod_cons]
        exact dvd_mul_right q L.prod
      obtain ⟨a, _, ha⟩ := (hq.prime.dvd_finsetProd_iff d).mp hqdiv
      obtain ⟨c, hc⟩ := ha
      let rest : ι → ℕ := fun i => if a = i then c else d i
      have hpoint (i : ι) : d i = (if a = i then q else 1) * rest i := by
        by_cases hai : a = i
        · subst i
          simpa [rest] using hc
        · simp [rest, hai]
      have hsplit : (∏ i, d i) = q * ∏ i, rest i := by
        calc
          (∏ i, d i) = ∏ i, ((if a = i then q else 1) * rest i) :=
            prod_congr rfl fun i _ => hpoint i
          _ = (∏ i : ι, if a = i then q else 1) * ∏ i, rest i :=
            prod_mul_distrib
          _ = q * ∏ i, rest i := by simp
      have hrest : (∏ i, rest i) = L.prod := by
        apply Nat.eq_of_mul_eq_mul_left hq.pos
        rw [← hsplit, hprod, List.prod_cons]
      obtain ⟨pos, hpos⟩ := ih htailprime rest hrest
      refine ⟨Fin.cons a pos, ?_⟩
      intro i
      rw [hpoint i, hpos i]
      simp [tokenMultiplier, Fin.prod_univ_succ]


open Finset Function
open OMA.R_OeisA245211_conjecture_R2
  (baseProduct_lt large_prime squarefree_fixed_point_product)

/-- As `prime_product_cycle`, but each prime that is twice another prime of the set plus one
is sent to that prime, so a step with multiplier other than one starts at a prime that is not
of the form `2q + 1` inside the set. -/
private theorem prime_product_cycle3 {ι : Type*} [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (p : ι → ℕ) (hp : ∀ i, (p i).Prime) (hi : Injective p)
    (hsize : 2 ≤ Fintype.card ι)
    (hbalance : (∏ i, (2 * p i + 1)) =
      (2 ^ Fintype.card ι + 1) * ∏ i, p i) :
    ∃ (e : Fin (Fintype.card ι) ≃ ι) (d : Fin (Fintype.card ι) → ℕ),
      (∀ i, 2 ^ (Fintype.card ι - 1) < p (e i)) ∧
      (∀ i, 2 * p (e ((⟨(i.val + 1) % _, Nat.mod_lt _ (Nat.zero_lt_of_lt i.isLt)⟩))) + 1 =
        d i * p (e i)) ∧
      (∏ i, d i) = 2 ^ Fintype.card ι + 1 ∧
      (∀ i, d i ≠ 1 → ∀ j, p (e i) ≠ 2 * p j + 1) := by
  classical
  have hfactor (i : ι) : ∃ j, p i ∣ 2 * p j + 1 ∧
      ((∃ k, p i = 2 * p k + 1) → p i = 2 * p j + 1) := by
    by_cases h : ∃ k, p i = 2 * p k + 1
    · obtain ⟨k, hk⟩ := h
      exact ⟨k, ⟨1, by rw [mul_one]; exact hk.symm⟩, fun _ => hk⟩
    · have hdiv : p i ∣ ∏ j, (2 * p j + 1) := by
        rw [hbalance]
        exact dvd_mul_of_dvd_right (dvd_prod_of_mem p (mem_univ i)) _
      obtain ⟨j, _, hj⟩ := ((hp i).prime.dvd_finsetProd_iff
        (fun j => 2 * p j + 1)).mp hdiv
      exact ⟨j, hj, fun h' => absurd h' h⟩
  choose f hf hf2 using hfactor
  obtain ⟨hbij, e, he⟩ := enumerate_cycle f
    (closed_subset_is_all p hp hi hbalance f hf)
  choose coefficient hc using hf
  have hcoeff : (∏ i, coefficient i) = 2 ^ Fintype.card ι + 1 := by
    apply Nat.eq_of_mul_eq_mul_left
      (show 0 < ∏ i, p i from prod_pos fun i _ => (hp i).pos)
    calc
      (∏ i, p i) * (∏ i, coefficient i) = ∏ i, (2 * p (f i) + 1) := by
        rw [← prod_mul_distrib]
        exact prod_congr rfl fun i _ => (hc i).symm
      _ = ∏ i, (2 * p i + 1) :=
        Fintype.prod_equiv (Equiv.ofBijective f hbij) _ _ (fun _ => rfl)
      _ = (∏ i, p i) * (2 ^ Fintype.card ι + 1) := by rw [hbalance]; ring
  refine ⟨e, fun i => coefficient (e i), ?_, ?_, ?_, ?_⟩
  · intro i
    exact large_prime p hp hsize hbalance _
  · intro i
    change 2 * p (e ((⟨(i.val + 1) % _, Nat.mod_lt _ (Nat.zero_lt_of_lt i.isLt)⟩))) + 1 =
      coefficient (e i) * p (e i)
    rw [he i, hc (e i), mul_comm]
  · calc
      (∏ i, coefficient (e i)) = ∏ i, coefficient i :=
        Fintype.prod_equiv e _ _ (fun _ => rfl)
      _ = 2 ^ Fintype.card ι + 1 := hcoeff
  · intro i hi1 j hj
    apply hi1
    have h1 := hf2 (e i) ⟨j, hj⟩
    have h2 := hc (e i)
    rw [← h1] at h2
    have h3 : p (e i) * 1 = p (e i) * coefficient (e i) := by rw [mul_one]; exact h2
    exact (Nat.eq_of_mul_eq_mul_left (hp _).pos h3).symm

/-- The cycle of `squarefree_cycle`, with at most as many multipliers other than one as there
are prime factors that are not twice another prime factor plus one. -/
theorem squarefree_cycle3 {n r : ℕ} (hs : Squarefree n)
    (ha : OeisA245211.a n = n) (hr : n.primeFactors.card = r) (hr3 : 3 ≤ r) :
    ∃ p d : Fin r → ℕ,
      (∀ i, (p i).Prime ∧ 2 ^ (r - 1) < p i) ∧
      (∀ i, 2 * p ((⟨(i.val + 1) % _, Nat.mod_lt _ (Nat.zero_lt_of_lt i.isLt)⟩)) + 1 = d i * p i) ∧
      (∏ i, d i) = 2 ^ r + 1 ∧
      (univ.filter (fun i => d i ≠ 1)).card ≤
        (n.primeFactors.filter (fun p => ∀ q ∈ n.primeFactors, p ≠ 2 * q + 1)).card := by
  classical
  let S := n.primeFactors
  have hcard : Fintype.card S = r := by simpa [S] using hr
  have hnonempty : S.Nonempty := card_pos.mp (by dsimp [S]; omega)
  let inst : Nonempty S := hnonempty.to_subtype
  have hbalance : (∏ i : S, (2 * (i : ℕ) + 1)) =
      (2 ^ Fintype.card S + 1) * ∏ i : S, (i : ℕ) := by
    calc
      (∏ i : S, (2 * (i : ℕ) + 1)) = ∏ p ∈ S, (2 * p + 1) :=
        prod_coe_sort S (fun p => 2 * p + 1)
      _ = (2 ^ S.card + 1) * ∏ p ∈ S, p := squarefree_fixed_point_product hs ha
      _ = (2 ^ Fintype.card S + 1) * ∏ i : S, (i : ℕ) := by
        rw [Fintype.card_coe]
        exact congrArg (fun v : ℕ => (2 ^ S.card + 1) * v)
          (prod_coe_sort S (fun p => p)).symm
  obtain ⟨e, d, hbig, hrec, hprod, hpref⟩ := prime_product_cycle3 (fun i : S => (i : ℕ))
    (fun i => Nat.prime_of_mem_primeFactors i.property) Subtype.val_injective
    (by omega) hbalance
  subst hcard
  refine ⟨fun i => ((e i : S) : ℕ), d,
    fun i => ⟨Nat.prime_of_mem_primeFactors (e i).property, hbig i⟩, hrec, hprod, ?_⟩
  apply Finset.card_le_card_of_injOn (fun i => ((e i : S) : ℕ))
  · intro i hi
    rw [Finset.mem_coe, Finset.mem_filter] at hi ⊢
    exact ⟨(e i).property, fun q hq => hpref i hi.2 ⟨q, hq⟩⟩
  · intro i _ j _ hij
    exact e.injective (Subtype.val_injective hij)

/-- The product of the six moduli 3, 5, 11, 13, 19, 29. -/
abbrev Mq : ℕ := 1181895

/-- A fixed point whose cycle has at most three multipliers other than one gives a cycle of
primes coprime to `Mq`. -/
def MultiplierTestM (r : ℕ) [NeZero r] : Prop :=
  ∀ P d : Fin r → ℕ, (∀ i, Nat.Coprime (P i) Mq) → (∀ i, 2 * P (i + 1) + 1 = d i * P i) →
    (∏ i, d i) = 2 ^ r + 1 → (univ.filter (fun i => d i ≠ 1)).card ≤ 3 → False

private theorem fixed_point_impossibleM {n r : ℕ} [NeZero r] (hr : 22 ≤ r)
    (test : MultiplierTestM r) (hs : Squarefree n) (hcard : n.primeFactors.card = r)
    (hK : (n.primeFactors.filter (fun p => ∀ q ∈ n.primeFactors, p ≠ 2 * q + 1)).card = 3) :
    OeisA245211.a n ≠ n := by
  intro ha
  obtain ⟨p, d, hp, hrec, hd, hc⟩ := squarefree_cycle3 hs ha hcard (by omega)
  have boundM : Mq < 2 ^ (r-1) :=
    calc
      Mq < 2 ^ 21 := by norm_num
      _ ≤ 2 ^ (r-1) := Nat.pow_le_pow_right (by norm_num) (by omega)
  refine test p d (fun i => ?_) (fun i => ?_) hd (hc.trans hK.le)
  · exact (Nat.Prime.coprime_iff_not_dvd (hp i).1).2 (fun h =>
      absurd (Nat.le_of_dvd (by norm_num) h) (Nat.not_le.mpr (boundM.trans (hp i).2)))
  · have idx : i + 1 = ⟨(i.val + 1) % r, Nat.mod_lt _ (NeZero.pos r)⟩ := by
      apply Fin.ext
      change (i.val + (1 % r)) % r = (i.val + 1) % r
      rw [Nat.mod_eq_of_lt (by omega : 1 < r)]
    rw [idx]
    exact hrec i


namespace Common

abbrev State := ℕ × ℕ × ℕ × ℕ × ℕ × ℕ

/-- One step of the residue recurrence `2 x' + 1 = d x` modulo `q`; `m` is the inverse of two. -/
def stepq (q m d x : ℕ) : ℕ := (d % q * x + (q - 1)) * m % q

def advance (d : ℕ) (s : State) : State :=
  (stepq 3 2 d s.1, stepq 5 3 d s.2.1, stepq 11 6 d s.2.2.1, stepq 13 7 d s.2.2.2.1, stepq 19 10 d s.2.2.2.2.1, stepq 29 15 d s.2.2.2.2.2)
def live (s : State) : Bool :=
  s.1 != 0 && s.2.1 != 0 && s.2.2.1 != 0 && s.2.2.2.1 != 0 && s.2.2.2.2.1 != 0 && s.2.2.2.2.2 != 0
def reduced (s : State) : Bool :=
  decide (s.1 < 3) && (decide (s.2.1 < 5) && (decide (s.2.2.1 < 11) && (decide (s.2.2.2.1 < 13) && (decide (s.2.2.2.2.1 < 19) && (decide (s.2.2.2.2.2 < 29))))))
abbrev base : State := (2,4,10,12,18,28)

/-- The position of a state in the lexicographic order used by the search trees. -/
def key (s : State) : ℕ :=
  s.1 + 3 * (s.2.1 + 5 * (s.2.2.1 + 11 * (s.2.2.2.1 + 13 * (s.2.2.2.2.1 + 19 * s.2.2.2.2.2))))
/-- The state with a given key. -/
def decode (k : ℕ) : State :=
  (k % 3, k / 3 % 5, k / 15 % 11, k / 165 % 13, k / 2145 % 19, k / 40755 % 29)

theorem decode_key (s : State) (h : reduced s = true) : decode (key s) = s := by
  obtain ⟨a, b, c, e, f, g⟩ := s
  simp only [reduced, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨ha, hb, hc, he, hf, hg⟩ := h
  simp only [decode, key, Prod.mk.injEq]
  refine ⟨by omega, by omega, by omega, by omega, by omega, by omega⟩

theorem advance_reduced (d : ℕ) (s : State) : reduced (advance d s) = true := by
  simp [reduced, advance, stepq, Nat.mod_lt]

theorem unit_ne (s : State) (hr : reduced s = true) (hs : s ≠ base) : advance 1 s ≠ base := by
  intro h
  apply hs
  obtain ⟨a, b, c, e, f, g⟩ := s
  simp only [reduced, Bool.and_eq_true, decide_eq_true_eq] at hr
  obtain ⟨ra, rb, rc, re, rf, rg⟩ := hr
  simp only [advance, Prod.mk.injEq] at h
  obtain ⟨ha, hb, hc, he, hf, hg⟩ := h
  have ka : ∀ x, x < 3 → stepq 3 2 1 x = 2 → x = 2 := by decide
  have kb : ∀ x, x < 5 → stepq 5 3 1 x = 4 → x = 4 := by decide
  have kc : ∀ x, x < 11 → stepq 11 6 1 x = 10 → x = 10 := by decide
  have ke : ∀ x, x < 13 → stepq 13 7 1 x = 12 → x = 12 := by decide
  have kf : ∀ x, x < 19 → stepq 19 10 1 x = 18 → x = 18 := by decide
  have kg : ∀ x, x < 29 → stepq 29 15 1 x = 28 → x = 28 := by decide
  rw [ka a ra ha, kb b rb hb, kc c rc hc, ke e re he, kf f rf hf, kg g rg hg]

def unitRun (k : ℕ) (s : State) : Bool :=
  match k with
  | 0 => live s
  | k+1 => live s && unitRun k (advance 1 s)

theorem unitRun_sound (f : ℕ → State) (k : ℕ)
    (hl : ∀ i, live (f i) = true) (h : ∀ j < k, f (j+1) = advance 1 (f j)) :
    unitRun k (f 0) = true := by
  induction k generalizing f with
  | zero => exact hl 0
  | succ k ih =>
    simp only [unitRun, hl, Bool.true_and]
    rw [← h 0 (by omega)]
    exact ih (fun i => f (i+1)) (fun i => hl _) (fun j hj => h (j+1) (by omega))

/-- The unit walk in one coordinate. -/
def run (q m : ℕ) : ℕ → ℕ → Bool
  | 0, x => x != 0
  | k+1, x => x != 0 && run q m k (stepq q m 1 x)

theorem unitRun_split : ∀ (k : ℕ) (s : State), unitRun k s = true →
    run 3 2 k s.1 = true ∧ run 5 3 k s.2.1 = true ∧ run 11 6 k s.2.2.1 = true ∧ run 13 7 k s.2.2.2.1 = true ∧ run 19 10 k s.2.2.2.2.1 = true ∧ run 29 15 k s.2.2.2.2.2 = true
  | 0, s, h => by
      simp only [unitRun, live, Bool.and_eq_true] at h
      simp only [run]
      tauto
  | k+1, s, h => by
      simp only [unitRun, live, Bool.and_eq_true] at h
      obtain ⟨hl, hr⟩ := h
      have ih := unitRun_split k _ hr
      simp only [advance] at ih
      simp only [run, Bool.and_eq_true]
      tauto

/-- Enough nonzero values of a unit walk force minus one in every coordinate,
since two generates the units modulo each prime of the state. -/
theorem unitRun_base : ∀ s : State, reduced s = true → unitRun 27 s = true → s = base := by
  intro s hr h
  obtain ⟨h3, h5, h11, h13, h19, h29⟩ := unitRun_split 27 s h
  obtain ⟨a, b, c, e, f, g⟩ := s
  simp only [reduced, Bool.and_eq_true, decide_eq_true_eq] at hr
  obtain ⟨ra, rb, rc, re, rf, rg⟩ := hr
  have k3 : ∀ x, x < 3 → run 3 2 27 x = true → x = 2 := by decide
  have k5 : ∀ x, x < 5 → run 5 3 27 x = true → x = 4 := by decide
  have k11 : ∀ x, x < 11 → run 11 6 27 x = true → x = 10 := by decide
  have k13 : ∀ x, x < 13 → run 13 7 27 x = true → x = 12 := by decide
  have k19 : ∀ x, x < 19 → run 19 10 27 x = true → x = 18 := by decide
  have k29 : ∀ x, x < 29 → run 29 15 27 x = true → x = 28 := by decide
  simp only at h3 h5 h11 h13 h19 h29
  rw [k3 a ra h3, k5 b rb h5, k11 c rc h11, k13 e re h13, k19 f rf h19, k29 g rg h29]

theorem step_val {q : ℕ} [NeZero q] (m : ℕ) (hm : (2 * m : ZMod q) = 1) (d : ℕ) (x x' : ZMod q)
    (h : 2 * x' + 1 = (d : ZMod q) * x) : stepq q m d x.val = x'.val := by
  have e1 : (((d % q * x.val + (q - 1)) * m : ℕ) : ZMod q) = ((d : ZMod q) * x - 1) * m := by
    rw [Nat.cast_mul, Nat.cast_add, Nat.cast_mul, ZMod.natCast_mod, ZMod.natCast_zmod_val,
      Nat.cast_sub (NeZero.pos q), ZMod.natCast_self, Nat.cast_one]
    ring
  unfold stepq
  rw [← ZMod.val_natCast, e1, ← h, add_sub_cancel_right, mul_comm 2 x', mul_assoc]
  norm_cast at hm ⊢
  rw [hm, mul_one]

end Common

open Common

namespace K3

/-- Product of a list of prime powers. -/
def ppProd : List (ℕ × ℕ) → ℕ
  | [] => 1
  | (p, a) :: L => p ^ a * ppProd L


/-- All divisors of `ppProd L` with their exponent lists. -/
def genE : List (ℕ × ℕ) → List (ℕ × List ℕ)
  | [] => [(1, [])]
  | (p, a) :: L => (List.range (a + 1)).flatMap fun f =>
      (genE L).map fun m => (p ^ f * m.1, f :: m.2)

theorem not_dvd_ppProd {p : ℕ} (hp : p.Prime) :
    ∀ L : List (ℕ × ℕ), (∀ x ∈ L, x.1.Prime ∧ x.1 ≠ p) → ¬ p ∣ ppProd L
  | [], _ => by
      simp only [ppProd, Nat.dvd_one]
      exact hp.ne_one
  | (q, b) :: L, h => by
      simp only [ppProd]
      intro hd
      have hq := h (q, b) (by simp)
      rcases (Nat.Prime.dvd_mul hp).mp hd with h1 | h1
      · exact hq.2 ((Nat.prime_dvd_prime_iff_eq hp hq.1).mp (hp.dvd_of_dvd_pow h1)).symm
      · exact not_dvd_ppProd hp L (fun x hx => h x (by simp [hx])) h1

theorem split_dvd {p a : ℕ} {L : List (ℕ × ℕ)} (hp : ∀ x ∈ (p, a) :: L, x.1.Prime)
    (hnd : (((p, a) :: L).map Prod.fst).Nodup) {d : ℕ} (hd : d ∣ ppProd ((p, a) :: L)) :
    ∃ f ≤ a, d = p ^ f * Nat.gcd d (ppProd L) := by
  have hp0 : p.Prime := hp (p, a) (by simp)
  simp only [List.map_cons, List.nodup_cons] at hnd
  have hnot : ¬ p ∣ ppProd L := not_dvd_ppProd hp0 L (fun x hx =>
    ⟨hp x (by simp [hx]), fun h => hnd.1 (List.mem_map.mpr ⟨x, hx, h⟩)⟩)
  have hcop : Nat.Coprime (p ^ a) (ppProd L) :=
    Nat.Coprime.pow_left a ((Nat.Prime.coprime_iff_not_dvd hp0).mpr hnot)
  simp only [ppProd] at hd
  have hsplit : d = Nat.gcd d (p ^ a) * Nat.gcd d (ppProd L) := by
    rw [← Nat.Coprime.gcd_mul d hcop, Nat.gcd_eq_left hd]
  obtain ⟨f, hf, hfe⟩ := (Nat.dvd_prime_pow hp0).mp (Nat.gcd_dvd_right d (p ^ a))
  exact ⟨f, hf, by rw [← hfe]; exact hsplit⟩

theorem genE_complete : ∀ L : List (ℕ × ℕ), (∀ x ∈ L, x.1.Prime) → (L.map Prod.fst).Nodup →
    ∀ d, d ∣ ppProd L → ∃ fs, (d, fs) ∈ genE L
  | [], _, _, d, hd => by
      simp only [ppProd, Nat.dvd_one] at hd
      exact ⟨[], by simp [genE, hd]⟩
  | (p, a) :: L, hp, hnd, d, hd => by
      obtain ⟨f, hf, he⟩ := split_dvd hp hnd hd
      simp only [List.map_cons, List.nodup_cons] at hnd
      obtain ⟨fs, ih⟩ := genE_complete L (fun x hx => hp x (by simp [hx])) hnd.2 _
        (Nat.gcd_dvd_right d (ppProd L))
      refine ⟨f :: fs, ?_⟩
      simp only [genE, List.mem_flatMap, List.mem_range, List.mem_map]
      exact ⟨f, by omega, _, ih, by rw [← he]⟩

theorem zip_prime {ps e : List ℕ} (hps : ∀ p ∈ ps, p.Prime) : ∀ x ∈ ps.zip e, x.1.Prime :=
  fun x hx => hps x.1 (List.of_mem_zip hx).1

theorem zip_nodup {ps e : List ℕ} (hnd : ps.Nodup) (hl : ps.length ≤ e.length) :
    ((ps.zip e).map Prod.fst).Nodup := by
  rw [List.map_fst_zip hl]
  exact hnd

/- Residues modulo 3, 5, 11, 13, 19, 29 packed into one residue modulo `Mq`. -/

abbrev I2 : ℕ := 590948
abbrev bM : ℕ := 1181894

def advM (d x : ℕ) : ℕ := stepq Mq I2 d x
def liveM (x : ℕ) : Bool := Nat.gcd x Mq == 1
def tup (x : ℕ) : State := (x % 3, x % 5, x % 11, x % 13, x % 19, x % 29)

theorem stepq_mod {q M m I : ℕ} (hq : q ∣ M) (h1 : (M - 1) % q = (q - 1) % q)
    (hm : I % q = m % q) (d x : ℕ) : stepq M I d x % q = stepq q m d (x % q) := by
  unfold stepq
  rw [Nat.mod_mod_of_dvd _ hq]
  have e1 : d % M % q = d % q % q := by rw [Nat.mod_mod_of_dvd _ hq, Nat.mod_mod]
  have e2 : x % q = x % q % q := (Nat.mod_mod _ _).symm
  have H := (((Nat.ModEq.mul (e1 : Nat.ModEq q (d % M) (d % q))
    (e2 : Nat.ModEq q x (x % q))).add (h1 : Nat.ModEq q (M - 1) (q - 1))).mul
    (hm : Nat.ModEq q I m))
  exact H

theorem tup_adv (d x : ℕ) : tup (advM d x) = advance d (tup x) := by
  simp only [tup, advM, advance, Prod.mk.injEq]
  exact ⟨stepq_mod (by decide) (by decide) (by decide) d x,
    stepq_mod (by decide) (by decide) (by decide) d x,
    stepq_mod (by decide) (by decide) (by decide) d x,
    stepq_mod (by decide) (by decide) (by decide) d x,
    stepq_mod (by decide) (by decide) (by decide) d x,
    stepq_mod (by decide) (by decide) (by decide) d x⟩

theorem mod_ne_of_live {x q : ℕ} (h : liveM x = true) (hq : q ∣ Mq) (hq1 : q ≠ 1) :
    x % q ≠ 0 := by
  intro h0
  have hg : q ∣ Nat.gcd x Mq := Nat.dvd_gcd (Nat.dvd_of_mod_eq_zero h0) hq
  simp only [liveM, beq_iff_eq] at h
  rw [h] at hg
  exact hq1 (Nat.dvd_one.mp hg)

theorem live_tup {x : ℕ} (h : liveM x = true) : live (tup x) = true := by
  have h3 := mod_ne_of_live (q := 3) h (by decide) (by decide)
  have h5 := mod_ne_of_live (q := 5) h (by decide) (by decide)
  have h11 := mod_ne_of_live (q := 11) h (by decide) (by decide)
  have h13 := mod_ne_of_live (q := 13) h (by decide) (by decide)
  have h19 := mod_ne_of_live (q := 19) h (by decide) (by decide)
  have h29 := mod_ne_of_live (q := 29) h (by decide) (by decide)
  simp [live, tup, h3, h5, h11, h13, h19, h29]

theorem reduced_tup (x : ℕ) : reduced (tup x) = true := by
  dsimp only [reduced, tup]
  simp only [decide_eq_true (Nat.mod_lt x (by norm_num : (0:ℕ) < 3)),
    decide_eq_true (Nat.mod_lt x (by norm_num : (0:ℕ) < 5)),
    decide_eq_true (Nat.mod_lt x (by norm_num : (0:ℕ) < 11)),
    decide_eq_true (Nat.mod_lt x (by norm_num : (0:ℕ) < 13)),
    decide_eq_true (Nat.mod_lt x (by norm_num : (0:ℕ) < 19)),
    decide_eq_true (Nat.mod_lt x (by norm_num : (0:ℕ) < 29)), Bool.and_self]

theorem tup_base {x : ℕ} (hx : x < Mq) (h : tup x = base) : x = bM := by
  simp only [tup, base, Prod.mk.injEq] at h
  obtain ⟨h3, h5, h11, h13, h19, h29⟩ := h
  have d3 : 3 ∣ x + 1 := by rw [Nat.dvd_iff_mod_eq_zero, Nat.add_mod, h3]
  have d5 : 5 ∣ x + 1 := by rw [Nat.dvd_iff_mod_eq_zero, Nat.add_mod, h5]
  have d11 : 11 ∣ x + 1 := by rw [Nat.dvd_iff_mod_eq_zero, Nat.add_mod, h11]
  have d13 : 13 ∣ x + 1 := by rw [Nat.dvd_iff_mod_eq_zero, Nat.add_mod, h13]
  have d19 : 19 ∣ x + 1 := by rw [Nat.dvd_iff_mod_eq_zero, Nat.add_mod, h19]
  have d29 : 29 ∣ x + 1 := by rw [Nat.dvd_iff_mod_eq_zero, Nat.add_mod, h29]
  have hall : 3 * 5 * 11 * 13 * 19 * 29 ∣ x + 1 :=
    Nat.Coprime.mul_dvd_of_dvd_of_dvd (by norm_num)
      (Nat.Coprime.mul_dvd_of_dvd_of_dvd (by norm_num)
        (Nat.Coprime.mul_dvd_of_dvd_of_dvd (by norm_num)
          (Nat.Coprime.mul_dvd_of_dvd_of_dvd (by norm_num)
            (Nat.Coprime.mul_dvd_of_dvd_of_dvd (by norm_num) d3 d5) d11) d13) d19) d29
  clear h3 h5 h11 h13 h19 h29 d3 d5 d11 d13 d19 d29
  obtain ⟨c, hc⟩ := hall
  simp only [Mq] at hx
  simp only [bM]
  have : c = 1 := by omega
  omega

theorem adv_back (d x : ℕ) : ((2 * advM d x + 1 : ℕ) : ZMod Mq) = ((d * x : ℕ) : ZMod Mq) := by
  have h2 : (2 * (I2 : ZMod Mq)) = 1 := by decide
  have hM : ((Mq : ℕ) : ZMod Mq) = 0 := ZMod.natCast_self _
  unfold advM stepq
  push_cast [ZMod.natCast_mod]
  rw [Nat.cast_sub (by norm_num : 1 ≤ Mq)]
  push_cast
  linear_combination ((d : ZMod Mq) * (x : ZMod Mq) + ((Mq : ℕ) : ZMod Mq) - 1) * h2 + hM

theorem unit_neM {x : ℕ} (hx : x < Mq) (hb : x ≠ bM) : advM 1 x ≠ bM := by
  intro h
  have e := adv_back 1 x
  rw [h] at e
  have e2 := (ZMod.natCast_eq_natCast_iff' _ _ _).mp e
  simp only [Mq, bM] at e2 hx hb
  omega

theorem advM_lt (d x : ℕ) : advM d x < Mq := Nat.mod_lt _ (by norm_num)

theorem stepM {P P' d : ℕ} (h : 2 * P' + 1 = d * P) : advM d (P % Mq) = P' % Mq := by
  have : NeZero Mq := ⟨by norm_num⟩
  have H := step_val (q := Mq) I2 (by decide) d (P : ZMod Mq) (P' : ZMod Mq)
    (by exact_mod_cast congrArg (Nat.cast : ℕ → ZMod Mq) h)
  simpa [ZMod.val_natCast, advM] using H

theorem liveM_of {P : ℕ} (h : Nat.Coprime P Mq) : liveM (P % Mq) = true := by
  unfold liveM
  rw [← Nat.gcd_rec, Nat.gcd_comm, Nat.Coprime.gcd_eq_one h]
  rfl

/-- Unit steps from `x` until it dies: no state on the way has a step by `R` to `bM`. -/
def tailM (R : ℕ) : ℕ → ℕ → Bool
  | 0, x => !(liveM x) || (x == bM && !(advM R x == bM))
  | n + 1, x => !(liveM x) || (if x == bM then !(advM R x == bM)
      else (!(advM R x == bM) && tailM R n (advM 1 x)))

theorem unit_baseM : advM 1 bM = bM := by decide

theorem tail_now {R n x : ℕ} (h : tailM R n x = true) (hl : liveM x = true) :
    advM R x ≠ bM := by
  cases n with
  | zero =>
    simp [tailM, hl] at h
    exact h.2
  | succ n =>
    by_cases hb : x = bM
    · simp_all [tailM]
    · simp_all [tailM]

theorem tail_next {R n x : ℕ} (h : tailM R n x = true) (hl : liveM x = true) :
    ∃ m, tailM R m (advM 1 x) = true := by
  by_cases hb : x = bM
  · subst hb
    rw [unit_baseM]
    exact ⟨n, h⟩
  · cases n with
    | zero => simp [tailM, hl, hb] at h
    | succ n =>
      simp [tailM, hl, hb] at h
      exact ⟨n, h.2⟩

/-- Enumerate only divisors supported away from the sieve primes. -/
def possibleLast : List (ℕ × ℕ) → List ℕ
  | [] => [1]
  | (p, a) :: L =>
    if Mq % p == 0 then possibleLast L
    else (List.range (a + 1)).flatMap fun f => (possibleLast L).map fun m => p ^ f * m

theorem possibleLast_complete : ∀ L : List (ℕ × ℕ), (∀ x ∈ L, x.1.Prime) →
    (L.map Prod.fst).Nodup → ∀ d, d ∣ ppProd L → d.Coprime Mq → d ∈ possibleLast L
  | [], _, _, d, hd, _ => by
      simp only [ppProd, Nat.dvd_one] at hd
      simp [possibleLast, hd]
  | (p, a) :: L, hp, hnd, d, hd, hc => by
      obtain ⟨f, hf, he⟩ := split_dvd hp hnd hd
      simp only [List.map_cons, List.nodup_cons] at hnd
      have ih := possibleLast_complete L (fun x hx => hp x (by simp [hx])) hnd.2 _
        (Nat.gcd_dvd_right d (ppProd L)) (hc.of_dvd_left (Nat.gcd_dvd_left d _))
      by_cases hq : Mq % p = 0
      · have hzero : f = 0 := by
          by_contra h
          have hpd : p ∣ d := by
            rw [he]
            exact dvd_mul_of_dvd_left (dvd_pow_self p h) _
          exact (Nat.not_coprime_of_dvd_of_dvd (hp (p,a) (by simp)).one_lt
            hpd (Nat.dvd_of_mod_eq_zero hq)) hc
        rw [hzero, pow_zero, one_mul] at he
        simp only [possibleLast, hq, beq_self_eq_true, if_true]
        exact he.symm ▸ ih
      · simp only [possibleLast, beq_iff_eq, hq, if_false, List.mem_flatMap, List.mem_range,
          List.mem_map]
        exact ⟨f, by omega, _, ih, he.symm⟩

/-- A return to the initial residue makes the last multiplier a unit. -/
theorem return_forces_unit {R x : ℕ} (he : advM R x = bM) : R.Coprime Mq := by
  have h := adv_back R x
  rw [he] at h
  have hu : IsUnit ((R * x : ℕ) : ZMod Mq) := by
    rw [← h, ZMod.isUnit_iff_coprime]
    decide
  exact ((ZMod.isUnit_iff_coprime _ _).mp hu).of_dvd_left (dvd_mul_right R x)

def trimTail (R n x : ℕ) : Bool := !(liveM R) || tailM R n x

theorem trimTail_now {R n x : ℕ} (h : trimTail R n x = true) (hl : liveM x = true) :
    advM R x ≠ bM := by
  intro he
  have hu : liveM R = true := by
    simpa only [liveM, beq_iff_eq, Nat.coprime_iff_gcd_eq_one] using (return_forces_unit he)
  exact tail_now (by simpa only [trimTail, hu, Bool.not_true, Bool.false_or] using h :
    tailM R n x = true) hl he

theorem trimTail_next {R n x : ℕ} (h : trimTail R n x = true) (hl : liveM x = true) :
    ∃ m, trimTail R m (advM 1 x) = true := by
  cases hR : liveM R with
  | false => exact ⟨0, by simp [trimTail, hR]⟩
  | true =>
    simp only [trimTail, hR, Bool.not_true, Bool.false_or] at h ⊢
    exact tail_next h hl

/-- One step from a state with one multiplier other than one already used. -/
def transFast (R : ℕ) (t : List ℕ) (d x : ℕ) : Bool :=
  !(liveM (advM d x)) || (if d == 1 then t.contains (advM d x)
    else if R / d == 1 then !(advM d x == bM)
    else trimTail (R / d) 29 (advM d x))


def fastRow (ps : List ℕ) (e : List ℕ) (t : List ℕ) : Bool :=
  (e.length == ps.length) && (ppProd (ps.zip e) != 1) &&
    (t.all (transFast (ppProd (ps.zip e)) t 1) &&
     (possibleLast (ps.zip e)).all fun k =>
       t.all (transFast (ppProd (ps.zip e)) t (ppProd (ps.zip e) / k)))

theorem fastRow_use {ps : List ℕ} (hps : ∀ p ∈ ps, p.Prime) (hnd : ps.Nodup)
    {e : List ℕ} {t : List ℕ} (hrow : fastRow ps e t = true) {x : ℕ}
    (hm : t.contains x = true) {d : ℕ} (hdiv : d ∣ ppProd (ps.zip e)) :
    ppProd (ps.zip e) ≠ 1 ∧ transFast (ppProd (ps.zip e)) t d x = true := by
  have hm' : x ∈ t := by simpa using hm
  simp only [fastRow, Bool.and_eq_true, beq_iff_eq, bne_iff_ne] at hrow
  obtain ⟨⟨hlen, h1⟩, hunit, hall⟩ := hrow
  refine ⟨h1, ?_⟩
  by_cases hd : d = 1
  · subst d
    exact List.all_eq_true.mp hunit x hm'
  have hdp : 0 < d := by
    by_cases hz : d = 0
    · subst d
      simp only [zero_dvd_iff] at hdiv
      have hpos : 0 < ppProd (ps.zip e) := by
        suffices hh : ∀ L : List (ℕ × ℕ), (∀ x ∈ L, x.1.Prime) → 0 < ppProd L from
          hh _ (zip_prime hps)
        intro L
        induction L with
        | nil => simp [ppProd]
        | cons z L ih =>
          rcases z with ⟨p,a⟩
          intro h
          exact Nat.mul_pos (pow_pos (h (p,a) (by simp)).pos a)
            (ih (fun y hy => h y (by simp [hy])))
      omega
    · omega
  obtain ⟨R,hR⟩ := hdiv
  by_cases hc : R.Coprime Mq
  · have hrp : 0 < R := by
      by_contra! hh
      have hz : R = 0 := by omega
      subst R
      exact (by decide : ¬ Nat.Coprime 0 Mq) hc
    have hmem := possibleLast_complete (ps.zip e) (zip_prime hps)
      (zip_nodup (e := e) hnd (by omega)) R (by rw [hR]; exact dvd_mul_left R d) hc
    have hg := List.all_eq_true.mp (List.all_eq_true.mp hall R hmem) x hm'
    rwa [hR, Nat.mul_div_cancel _ hrp, ← hR] at hg
  · have hne : R ≠ 1 := by rintro rfl; simp at hc
    have hu : liveM R = false := by
      simp only [liveM, beq_eq_false_iff_ne, ne_eq]
      exact hc
    simp [transFast, hd, hR, Nat.mul_div_cancel_left _ hdp, hne, trimTail, hu]

/-- Enumerate the live residue after the first break and all of its live
unit successors. Closure is checked in fastRow, so the cutoff is not trusted. -/
def orbit : ℕ → ℕ → List ℕ
  | 0, _ => []
  | k+1, x => if liveM x then x :: (if x == bM then [] else orbit k (advM 1 x)) else []

def firstTest (ps NE : List ℕ) (N : ℕ) (df : ℕ × List ℕ) : Bool :=
  df.1 == 1 || !(liveM (advM df.1 bM)) ||
    (if N / df.1 == 1 then !(advM df.1 bM == bM)
     else
       let e := List.zipWith (· - ·) NE df.2
       let t := orbit 29 (advM df.1 bM)
       fastRow ps e t && (ppProd (ps.zip e) == N / df.1) && t.contains (advM df.1 bM))

def starts (ps NE : List ℕ) (N : ℕ) : Bool :=
  (NE.length == ps.length) && (ppProd (ps.zip NE) == N) &&
    (genE (ps.zip NE)).all (firstTest ps NE N)

/-- Fixing one early exponent makes a disjoint family of smaller finite checks. -/
def useExponent (p b : ℕ) (predicate : ℕ × List ℕ → Bool) (z : ℕ × List ℕ) : Bool :=
  predicate (p ^ b * z.1, b :: z.2)

theorem initialBlock {p a : ℕ} {L : List (ℕ × ℕ)} {predicate : ℕ × List ℕ → Bool}
    (h : ∀ b : ℕ, b ≤ a → (genE L).all (useExponent p b predicate) = true) :
    (genE ((p, a) :: L)).all predicate = true := by
  rw [List.all_eq_true]
  intro z hz
  simp only [genE, List.mem_flatMap, List.mem_range, List.mem_map] at hz
  obtain ⟨b, hb, t, ht, rfl⟩ := hz
  exact List.all_eq_true.mp (h b (by omega)) t ht


/-- The walk invariant after `c` multipliers other than one. -/
def inv (ps : List ℕ) (N : ℕ) (c R x : ℕ) : Prop :=
  if c = 0 then R = N ∧ x = bM
  else if c = 1 then (R = 1 ∧ x ≠ bM) ∨
    (∃ e t, fastRow ps e t = true ∧ ppProd (ps.zip e) = R ∧ t.contains x = true)
  else if c = 2 then (R = 1 ∧ x ≠ bM) ∨ (R ≠ 1 ∧ ∃ n, trimTail R n x = true)
  else R ≠ 1 ∨ x ≠ bM

theorem inv_step {ps NE : List ℕ} {N : ℕ}
    (hps : ∀ p ∈ ps, p.Prime) (hnd : ps.Nodup)
    (hinit : starts ps NE N = true)
    {c R d x : ℕ} (h : inv ps N c R x) (hxM : x < Mq)
    (hlx : liveM x = true) (hdiv : d ∣ R) (hdpos : 0 < d)
    (hlive : liveM (advM d x) = true)
    (hc : (c + if d = 1 then 0 else 1) ≤ 3) :
    inv ps N (c + if d = 1 then 0 else 1) (R / d) (advM d x) := by
  obtain ⟨k, rfl⟩ := hdiv
  rw [Nat.mul_div_cancel_left k hdpos]
  by_cases hd1 : d = 1
  · subst hd1
    simp only [one_mul] at h
    simp only [if_true, add_zero] at hc ⊢
    rcases c with _ | _ | _ | c
    · simp only [inv, if_true] at h ⊢
      obtain ⟨h1, rfl⟩ := h
      exact ⟨h1, unit_baseM⟩
    · simp only [inv, if_true] at h ⊢
      rcases h with ⟨h1, hb⟩ | ⟨e, t, hf, hR, hm⟩
      · exact Or.inl ⟨h1, unit_neM hxM hb⟩
      · refine Or.inr ⟨e, t, hf, hR, ?_⟩
        have H := (fastRow_use hps hnd hf hm (hR ▸ one_dvd k)).2
        simpa [transFast, hlive] using H
    · simp only [inv, if_true] at h ⊢
      rcases h with ⟨h1, hb⟩ | ⟨h1, n, hn⟩
      · exact Or.inl ⟨h1, unit_neM hxM hb⟩
      · exact Or.inr ⟨h1, trimTail_next hn hlx⟩
    · have h3 : c + 1 + 1 + 1 ≠ 0 := by omega
      have h4 : c + 1 + 1 + 1 ≠ 1 := by omega
      have h5 : c + 1 + 1 + 1 ≠ 2 := by omega
      simp only [inv, h3, h4, h5, if_false] at h ⊢
      rcases h with h1 | hb
      · exact Or.inl h1
      · exact Or.inr (unit_neM hxM hb)
  · simp only [hd1, if_false] at hc ⊢
    rcases c with _ | _ | _ | c
    · simp only [inv, if_true] at h
      obtain ⟨hN, rfl⟩ := h
      simp only [zero_add, inv, one_ne_zero, if_false, if_true]
      have hinit' := hinit
      simp only [starts, Bool.and_eq_true, beq_iff_eq] at hinit'
      obtain ⟨⟨hlen, hpp⟩, hall⟩ := hinit'
      obtain ⟨fs, hmem⟩ := genE_complete _ (zip_prime hps) (zip_nodup (e := NE) hnd (by omega)) d
        (by rw [hpp, ← hN]; exact ⟨k, rfl⟩)
      have H := List.all_eq_true.mp hall _ hmem
      simp only [firstTest] at H
      have hq : d * k / d = k := Nat.mul_div_cancel_left k hdpos
      rw [← hN, hq] at H
      by_cases hk1 : k = 1
      · simp [hd1, hlive, hk1] at H
        exact Or.inl ⟨hk1, H⟩
      · simp only [hd1, beq_iff_eq, hlive, hk1, Bool.and_eq_true, Bool.not_true,
          Bool.or_eq_true, Bool.false_eq_true, false_or, if_false] at H
        exact Or.inr ⟨_, _, H.1.1, H.1.2, H.2⟩
    · simp only [inv, if_true] at h
      have h2 : 1 + 1 = 2 := rfl
      simp only [h2, inv, OfNat.ofNat_ne_zero, OfNat.ofNat_ne_one, if_false, if_true]
      rcases h with ⟨h1, _⟩ | ⟨e, t, hf, hR, hm⟩
      · exact absurd (Nat.eq_one_of_mul_eq_one_right h1) hd1
      · have H := (fastRow_use hps hnd hf hm (hR ▸ Dvd.intro k rfl)).2
        rw [hR] at H
        have hq : d * k / d = k := Nat.mul_div_cancel_left k hdpos
        by_cases hk1 : k = 1
        · simp [transFast, hlive, hd1, hk1, Nat.div_self hdpos] at H
          exact Or.inl ⟨hk1, H⟩
        · simp [transFast, hlive, hd1, hq, hk1] at H
          exact Or.inr ⟨hk1, 29, H⟩
    · simp only [inv, if_true] at h
      have h3 : 0 + 1 + 1 + 1 = 3 := rfl
      simp only [h3, inv, OfNat.ofNat_ne_zero, OfNat.ofNat_ne_one, if_false]
      have h32 : (3 : ℕ) ≠ 2 := by decide
      simp only [h32, if_false]
      rcases h with ⟨h1, _⟩ | ⟨_, n, hn⟩
      · exact absurd (Nat.eq_one_of_mul_eq_one_right h1) hd1
      · by_cases hk1 : k = 1
        · subst hk1
          rw [mul_one] at hn
          exact Or.inr (trimTail_now hn hlx)
        · exact Or.inl hk1
    · omega

theorem inv_final {ps : List ℕ} {N : ℕ} {c : ℕ} (hN : N ≠ 1) (hc : c ≤ 3)
    : ¬ inv ps N c 1 bM := by
  intro h
  rcases c with _ | _ | _ | _ | c
  · simp only [inv, if_true] at h
    exact hN h.1.symm
  · simp only [inv, if_true] at h
    rcases h with ⟨_, h⟩ | ⟨e, t, hf, hR, _⟩
    · exact h rfl
    · have hrow := hf
      simp only [fastRow, Bool.and_eq_true, bne_iff_ne] at hrow
      exact hrow.1.2 hR
  · simp [inv] at h
  · simp [inv] at h
  · omega

theorem total_ne_one (r : ℕ) : 2 ^ r + 1 ≠ 1 := by simp

end K3

open K3

theorem quietBlockG {r : ℕ} (d : Fin r → ℕ) (hK : (univ.filter (fun i => d i ≠ 1)).card ≤ 3) :
    ∃ t : ℕ, t < 4 ∧ ∀ i : Fin r, d i ≠ 1 → i.val / 27 ≠ t := by
  let used := (univ.filter (fun i : Fin r => d i ≠ 1)).image (fun i => i.val / 27)
  have size : used.card ≤ 3 := Finset.card_image_le.trans hK
  by_contra! h
  have sub : Finset.range 4 ⊆ used := by
    intro t ht
    obtain ⟨i, hi, hit⟩ := h t (Finset.mem_range.mp ht)
    exact Finset.mem_image.mpr ⟨i, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hi⟩, hit⟩
  have := Finset.card_le_card sub
  simp at this
  omega

theorem obstruction {r : ℕ} [NeZero r] (hr : 108 ≤ r) (ps NE : List ℕ)
    (hps : ∀ p ∈ ps, p.Prime) (hnd : ps.Nodup) (hinit : starts ps NE (2 ^ r + 1) = true)
    : MultiplierTestM r := by
  intro P d hcop hrec hprod hK
  obtain ⟨t, ht, hquiet⟩ := quietBlockG d hK
  let s : Fin r := ⟨27*t, by omega⟩
  let idx (j : ℕ) : Fin r := ⟨(27*t+j)%r, Nat.mod_lt _ (NeZero.pos r)⟩
  have quiet (j : ℕ) (hj : j < 27) : d (idx j) = 1 := by
    by_contra hne
    have hh := hquiet (idx j) hne
    have v : (idx j).val = 27*t+j := Nat.mod_eq_of_lt (by omega)
    rw [v] at hh
    omega
  let X (i : ℕ) : ℕ := P (idx i) % Mq
  have hl (i : ℕ) : liveM (X i) = true := liveM_of (hcop _)
  have hxM (i : ℕ) : X i < Mq := Nat.mod_lt _ (by norm_num)
  have step (i : ℕ) : X (i+1) = advM (d (idx i)) (X i) := by
    have succ_idx : idx (i+1) = idx i + 1 := by
      apply Fin.ext
      show (27*t+(i+1))%r = (idx i + 1).val
      rw [Fin.val_add, Fin.val_one']
      show _ = ((27*t+i)%r + 1 % r) % r
      rw [← Nat.add_mod, Nat.add_assoc]
    simp only [X, succ_idx]
    exact (stepM (hrec (idx i))).symm
  have seed : X 0 = bM := by
    apply tup_base (hxM 0)
    apply unitRun_base _ (reduced_tup _)
    apply unitRun_sound (fun i => tup (X i)) 27 (fun i => live_tup (hl i))
    intro j hj
    show tup (X (j+1)) = advance 1 (tup (X j))
    rw [step j, quiet j hj, tup_adv]
  let rem (k : ℕ) := ∏ j ∈ Finset.Ico k r, d (idx j)
  have rzero : rem 0 = 2 ^ r + 1 := by
    change (∏ j ∈ Finset.Ico 0 r, d (idx j)) = _
    rw [Nat.Ico_zero_eq_range, ← Fin.prod_univ_eq_prod_range]
    calc
      _ = ∏ j : Fin r, d (s+j) := by rfl
      _ = _ := (Fintype.prod_equiv (Equiv.addLeft s) _ d (fun _ => rfl)).trans hprod
  let cnt (k : ℕ) := ((Finset.range k).filter (fun j => d (idx j) ≠ 1)).card
  have cnt_succ (k : ℕ) : cnt (k+1) = cnt k + if d (idx k) = 1 then 0 else 1 := by
    simp only [cnt, Finset.range_add_one, Finset.filter_insert]
    by_cases h1 : d (idx k) = 1
    · simp [h1]
    · rw [if_pos h1, Finset.card_insert_of_notMem (by simp)]
      simp [h1]
  have cnt_le (k : ℕ) (hk : k ≤ r) : cnt k ≤ 3 := by
    refine le_trans (Finset.card_le_card_of_injOn idx ?_ ?_) hK
    · intro j hj
      rw [Finset.mem_coe, Finset.mem_filter] at hj ⊢
      exact ⟨Finset.mem_univ _, hj.2⟩
    · intro j hj j' hj' h
      rw [Finset.mem_coe, Finset.mem_filter, Finset.mem_range] at hj hj'
      have hv := congrArg Fin.val h
      change (27*t+j)%r = (27*t+j')%r at hv
      have hm := Nat.ModEq.add_left_cancel' (27*t) (hv : Nat.ModEq r (27*t+j) (27*t+j'))
      have hk1 : j < r := by omega
      have hk2 : j' < r := by omega
      unfold Nat.ModEq at hm
      rwa [Nat.mod_eq_of_lt hk1, Nat.mod_eq_of_lt hk2] at hm
  have trace (k : ℕ) (hk : k ≤ r) : inv ps (2 ^ r + 1) (cnt k) (rem k) (X k) := by
    induction k with
    | zero =>
      have h0 : cnt 0 = 0 := by simp [cnt]
      rw [h0, rzero, seed]
      simp [inv]
    | succ k ih =>
      have hk' : k < r := by omega
      have eq : rem k = d (idx k) * rem (k+1) := Finset.prod_eq_prod_Ico_succ_bot hk' _
      have dpos : 0 < d (idx k) := by
        by_contra! hz
        have hzero := Finset.prod_eq_zero (Finset.mem_univ (idx k)) (Nat.eq_zero_of_le_zero hz)
        rw [hprod] at hzero
        exact (Nat.add_one_ne_zero _ : 2 ^ r + 1 ≠ 0) hzero
      have hd : d (idx k) ∣ rem k := ⟨_,eq⟩
      have hl' : liveM (advM (d (idx k)) (X k)) = true := by rw [← step k]; exact hl _
      have hc : cnt k + (if d (idx k) = 1 then 0 else 1) ≤ 3 := by
        rw [← cnt_succ]; exact cnt_le _ hk
      have h := inv_step hps hnd hinit (ih (by omega)) (hxM k) (hl k)
        hd dpos hl' hc
      rwa [← cnt_succ, eq, Nat.mul_div_cancel_left _ dpos, ← step k] at h
  have last := trace r (by omega)
  have endx : X r = X 0 := by simp [X, idx, Nat.add_mod_right]
  have endr : rem r = 1 := by simp [rem]
  rw [endx,seed,endr] at last
  exact inv_final (total_ne_one r) (cnt_le r le_rfl) last



theorem combine1 {p : ℕ} {L : List (ℕ × ℕ)} {f : ℕ × List ℕ → Bool}
    (h0 : (genE L).all (useExponent p 0 f) = true)
    (h1 : (genE L).all (useExponent p 1 f) = true)
    : (genE ((p, 1) :: L)).all f = true := by
  apply initialBlock
  intro i hi
  interval_cases i
  · exact h0
  · exact h1

theorem combine4 {p : ℕ} {L : List (ℕ × ℕ)} {f : ℕ × List ℕ → Bool}
    (h0 : (genE L).all (useExponent p 0 f) = true)
    (h1 : (genE L).all (useExponent p 1 f) = true)
    (h2 : (genE L).all (useExponent p 2 f) = true)
    (h3 : (genE L).all (useExponent p 3 f) = true)
    (h4 : (genE L).all (useExponent p 4 f) = true)
    : (genE ((p, 4) :: L)).all f = true := by
  apply initialBlock
  intro i hi
  interval_cases i
  · exact h0
  · exact h1
  · exact h2
  · exact h3
  · exact h4

namespace Case297

private abbrev ps : List ℕ := [3, 19, 67, 683, 5347, 20857, 23761, 87211, 694387, 6215074747201, 242099935645987, 14973866897175265228063698945547]
private abbrev NE : List ℕ := [4, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
private abbrev total : ℕ := 2^297+1

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part0 : PLift ((genE [(6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 694387 0 (useExponent 87211 0 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total)))))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part1 : PLift ((genE [(6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 694387 1 (useExponent 87211 0 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total)))))))))) = true) := ⟨by decide +kernel⟩

private theorem group0 : (genE [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 87211 0 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total))))))))) = true :=
  @combine1 694387 [(6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 87211 0 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total))))))))) part0.down part1.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part2 : PLift ((genE [(242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 6215074747201 0 (useExponent 694387 0 (useExponent 87211 1 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total))))))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part3 : PLift ((genE [(242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 6215074747201 1 (useExponent 694387 0 (useExponent 87211 1 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total))))))))))) = true) := ⟨by decide +kernel⟩

private theorem group1 : (genE [(6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 694387 0 (useExponent 87211 1 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total)))))))))) = true :=
  @combine1 6215074747201 [(242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 694387 0 (useExponent 87211 1 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total)))))))))) part2.down part3.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part4 : PLift ((genE [(6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 694387 1 (useExponent 87211 1 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total)))))))))) = true) := ⟨by decide +kernel⟩

private theorem group2 : (genE [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 87211 1 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total))))))))) = true :=
  @combine1 694387 [(6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 87211 1 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total))))))))) group1 part4.down

private theorem group3 : (genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total)))))))) = true :=
  @combine1 87211 [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total)))))))) group0 group2

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part5 : PLift ((genE [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 87211 0 (useExponent 23761 1 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total))))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part6 : PLift ((genE [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 87211 1 (useExponent 23761 1 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total))))))))) = true) := ⟨by decide +kernel⟩

private theorem group4 : (genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 1 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total)))))))) = true :=
  @combine1 87211 [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 23761 1 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total)))))))) part5.down part6.down

private theorem group5 : (genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total))))))) = true :=
  @combine1 23761 [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total))))))) group3 group4

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part7 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 0 (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part8 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 1 (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

private theorem group6 : (genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total))))))) = true :=
  @combine1 23761 [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total))))))) part7.down part8.down

private theorem group7 : (genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total)))))) = true :=
  @combine1 20857 [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total)))))) group5 group6

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part9 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part10 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 1 (useExponent 20857 0 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

private theorem group8 : (genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 0 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total))))))) = true :=
  @combine1 23761 [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 20857 0 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total))))))) part9.down part10.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part11 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 1 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

private theorem group9 : (genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total)))))) = true :=
  @combine1 20857 [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total)))))) group8 part11.down

private theorem group10 : (genE [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total))))) = true :=
  @combine1 5347 [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total))))) group7 group9

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part12 : PLift ((genE [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 683 1 (useExponent 67 0 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total))))) = true) := ⟨by decide +kernel⟩

private theorem group11 : (genE [(683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 67 0 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total)))) = true :=
  @combine1 683 [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 67 0 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total)))) group10 part12.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part13 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part14 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 1 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

private theorem group12 : (genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total))))))) = true :=
  @combine1 23761 [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total))))))) part13.down part14.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part15 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 0 (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part16 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 1 (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

private theorem group13 : (genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total))))))) = true :=
  @combine1 23761 [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total))))))) part15.down part16.down

private theorem group14 : (genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total)))))) = true :=
  @combine1 20857 [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total)))))) group12 group13

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part17 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part18 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 1 (useExponent 20857 0 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

private theorem group15 : (genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 0 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total))))))) = true :=
  @combine1 23761 [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 20857 0 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total))))))) part17.down part18.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part19 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 1 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

private theorem group16 : (genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 1 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total)))))) = true :=
  @combine1 20857 [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 5347 1 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total)))))) group15 part19.down

private theorem group17 : (genE [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total))))) = true :=
  @combine1 5347 [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total))))) group14 group16

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part20 : PLift ((genE [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 683 1 (useExponent 67 1 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total))))) = true) := ⟨by decide +kernel⟩

private theorem group18 : (genE [(683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 67 1 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total)))) = true :=
  @combine1 683 [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 67 1 (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total)))) group17 part20.down

private theorem group19 : (genE [(67, 1), (683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total))) = true :=
  @combine1 67 [(683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 19 0 (useExponent 3 0 (firstTest ps NE total))) group11 group18

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part21 : PLift ((genE [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 87211 0 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total))))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part22 : PLift ((genE [(6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 694387 0 (useExponent 87211 1 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total)))))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part23 : PLift ((genE [(6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 694387 1 (useExponent 87211 1 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total)))))))))) = true) := ⟨by decide +kernel⟩

private theorem group20 : (genE [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 87211 1 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total))))))))) = true :=
  @combine1 694387 [(6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 87211 1 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total))))))))) part22.down part23.down

private theorem group21 : (genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total)))))))) = true :=
  @combine1 87211 [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total)))))))) part21.down group20

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part24 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 1 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

private theorem group22 : (genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total))))))) = true :=
  @combine1 23761 [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total))))))) group21 part24.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part25 : PLift ((genE [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 87211 0 (useExponent 23761 0 (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total))))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part26 : PLift ((genE [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 87211 1 (useExponent 23761 0 (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total))))))))) = true) := ⟨by decide +kernel⟩

private theorem group23 : (genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 0 (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total)))))))) = true :=
  @combine1 87211 [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 23761 0 (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total)))))))) part25.down part26.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part27 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 1 (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

private theorem group24 : (genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total))))))) = true :=
  @combine1 23761 [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total))))))) group23 part27.down

private theorem group25 : (genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total)))))) = true :=
  @combine1 20857 [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total)))))) group22 group24

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part28 : PLift ((genE [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 87211 0 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total))))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part29 : PLift ((genE [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 87211 1 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total))))))))) = true) := ⟨by decide +kernel⟩

private theorem group26 : (genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total)))))))) = true :=
  @combine1 87211 [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total)))))))) part28.down part29.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part30 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 1 (useExponent 20857 0 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

private theorem group27 : (genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 0 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total))))))) = true :=
  @combine1 23761 [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 20857 0 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total))))))) group26 part30.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part31 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 1 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

private theorem group28 : (genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total)))))) = true :=
  @combine1 20857 [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total)))))) group27 part31.down

private theorem group29 : (genE [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total))))) = true :=
  @combine1 5347 [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total))))) group25 group28

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part32 : PLift ((genE [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 683 1 (useExponent 67 0 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total))))) = true) := ⟨by decide +kernel⟩

private theorem group30 : (genE [(683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 67 0 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total)))) = true :=
  @combine1 683 [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 67 0 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total)))) group29 part32.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part33 : PLift ((genE [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 87211 0 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total))))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part34 : PLift ((genE [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 87211 1 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total))))))))) = true) := ⟨by decide +kernel⟩

private theorem group31 : (genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total)))))))) = true :=
  @combine1 87211 [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total)))))))) part33.down part34.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part35 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 1 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

private theorem group32 : (genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total))))))) = true :=
  @combine1 23761 [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total))))))) group31 part35.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part36 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

private theorem group33 : (genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total)))))) = true :=
  @combine1 20857 [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total)))))) group32 part36.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part37 : PLift ((genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 1 (useExponent 683 0 (useExponent 67 1 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total)))))) = true) := ⟨by decide +kernel⟩

private theorem group34 : (genE [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 683 0 (useExponent 67 1 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total))))) = true :=
  @combine1 5347 [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 683 0 (useExponent 67 1 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total))))) group33 part37.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part38 : PLift ((genE [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 683 1 (useExponent 67 1 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total))))) = true) := ⟨by decide +kernel⟩

private theorem group35 : (genE [(683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 67 1 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total)))) = true :=
  @combine1 683 [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 67 1 (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total)))) group34 part38.down

private theorem group36 : (genE [(67, 1), (683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total))) = true :=
  @combine1 67 [(683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 19 1 (useExponent 3 0 (firstTest ps NE total))) group30 group35

private theorem group37 : (genE [(19, 1), (67, 1), (683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 3 0 (firstTest ps NE total)) = true :=
  @combine1 19 [(67, 1), (683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 3 0 (firstTest ps NE total)) group19 group36

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part39 : PLift ((genE [(6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 694387 0 (useExponent 87211 0 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total)))))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part40 : PLift ((genE [(6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 694387 1 (useExponent 87211 0 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total)))))))))) = true) := ⟨by decide +kernel⟩

private theorem group38 : (genE [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 87211 0 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total))))))))) = true :=
  @combine1 694387 [(6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 87211 0 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total))))))))) part39.down part40.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part41 : PLift ((genE [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 87211 1 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total))))))))) = true) := ⟨by decide +kernel⟩

private theorem group39 : (genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total)))))))) = true :=
  @combine1 87211 [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total)))))))) group38 part41.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part42 : PLift ((genE [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 87211 0 (useExponent 23761 1 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total))))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part43 : PLift ((genE [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 87211 1 (useExponent 23761 1 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total))))))))) = true) := ⟨by decide +kernel⟩

private theorem group40 : (genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 1 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total)))))))) = true :=
  @combine1 87211 [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 23761 1 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total)))))))) part42.down part43.down

private theorem group41 : (genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total))))))) = true :=
  @combine1 23761 [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total))))))) group39 group40

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part44 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 0 (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part45 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 1 (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

private theorem group42 : (genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total))))))) = true :=
  @combine1 23761 [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total))))))) part44.down part45.down

private theorem group43 : (genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total)))))) = true :=
  @combine1 20857 [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total)))))) group41 group42

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part46 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part47 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 1 (useExponent 20857 0 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

private theorem group44 : (genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 0 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total))))))) = true :=
  @combine1 23761 [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 20857 0 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total))))))) part46.down part47.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part48 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 1 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

private theorem group45 : (genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total)))))) = true :=
  @combine1 20857 [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total)))))) group44 part48.down

private theorem group46 : (genE [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total))))) = true :=
  @combine1 5347 [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total))))) group43 group45

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part49 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 1 (useExponent 67 0 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part50 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 1 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 1 (useExponent 67 0 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

private theorem group47 : (genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 1 (useExponent 67 0 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total))))))) = true :=
  @combine1 23761 [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 1 (useExponent 67 0 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total))))))) part49.down part50.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part51 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 1 (useExponent 67 0 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

private theorem group48 : (genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 0 (useExponent 683 1 (useExponent 67 0 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total)))))) = true :=
  @combine1 20857 [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 5347 0 (useExponent 683 1 (useExponent 67 0 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total)))))) group47 part51.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part52 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 0 (useExponent 5347 1 (useExponent 683 1 (useExponent 67 0 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part53 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 1 (useExponent 5347 1 (useExponent 683 1 (useExponent 67 0 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

private theorem group49 : (genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 1 (useExponent 683 1 (useExponent 67 0 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total)))))) = true :=
  @combine1 20857 [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 5347 1 (useExponent 683 1 (useExponent 67 0 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total)))))) part52.down part53.down

private theorem group50 : (genE [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 683 1 (useExponent 67 0 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total))))) = true :=
  @combine1 5347 [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 683 1 (useExponent 67 0 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total))))) group48 group49

private theorem group51 : (genE [(683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 67 0 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total)))) = true :=
  @combine1 683 [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 67 0 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total)))) group46 group50

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part54 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part55 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 1 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

private theorem group52 : (genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total))))))) = true :=
  @combine1 23761 [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total))))))) part54.down part55.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part56 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

private theorem group53 : (genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total)))))) = true :=
  @combine1 20857 [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total)))))) group52 part56.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part57 : PLift ((genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 1 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total)))))) = true) := ⟨by decide +kernel⟩

private theorem group54 : (genE [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total))))) = true :=
  @combine1 5347 [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total))))) group53 part57.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part58 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 1 (useExponent 67 1 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part59 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 1 (useExponent 67 1 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

private theorem group55 : (genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 0 (useExponent 683 1 (useExponent 67 1 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total)))))) = true :=
  @combine1 20857 [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 5347 0 (useExponent 683 1 (useExponent 67 1 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total)))))) part58.down part59.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part60 : PLift ((genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 1 (useExponent 683 1 (useExponent 67 1 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total)))))) = true) := ⟨by decide +kernel⟩

private theorem group56 : (genE [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 683 1 (useExponent 67 1 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total))))) = true :=
  @combine1 5347 [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 683 1 (useExponent 67 1 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total))))) group55 part60.down

private theorem group57 : (genE [(683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 67 1 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total)))) = true :=
  @combine1 683 [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 67 1 (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total)))) group54 group56

private theorem group58 : (genE [(67, 1), (683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total))) = true :=
  @combine1 67 [(683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 19 0 (useExponent 3 1 (firstTest ps NE total))) group51 group57

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part61 : PLift ((genE [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 87211 0 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total))))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part62 : PLift ((genE [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 87211 1 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total))))))))) = true) := ⟨by decide +kernel⟩

private theorem group59 : (genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total)))))))) = true :=
  @combine1 87211 [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total)))))))) part61.down part62.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part63 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 1 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

private theorem group60 : (genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total))))))) = true :=
  @combine1 23761 [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total))))))) group59 part63.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part64 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 0 (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part65 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 1 (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

private theorem group61 : (genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total))))))) = true :=
  @combine1 23761 [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total))))))) part64.down part65.down

private theorem group62 : (genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total)))))) = true :=
  @combine1 20857 [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total)))))) group60 group61

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part66 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part67 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 1 (useExponent 20857 0 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

private theorem group63 : (genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 0 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total))))))) = true :=
  @combine1 23761 [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 20857 0 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total))))))) part66.down part67.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part68 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 1 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

private theorem group64 : (genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total)))))) = true :=
  @combine1 20857 [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total)))))) group63 part68.down

private theorem group65 : (genE [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total))))) = true :=
  @combine1 5347 [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total))))) group62 group64

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part69 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 1 (useExponent 67 0 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part70 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 1 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 1 (useExponent 67 0 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

private theorem group66 : (genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 1 (useExponent 67 0 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total))))))) = true :=
  @combine1 23761 [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 1 (useExponent 67 0 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total))))))) part69.down part70.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part71 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 1 (useExponent 67 0 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

private theorem group67 : (genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 0 (useExponent 683 1 (useExponent 67 0 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total)))))) = true :=
  @combine1 20857 [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 5347 0 (useExponent 683 1 (useExponent 67 0 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total)))))) group66 part71.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part72 : PLift ((genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 1 (useExponent 683 1 (useExponent 67 0 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total)))))) = true) := ⟨by decide +kernel⟩

private theorem group68 : (genE [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 683 1 (useExponent 67 0 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total))))) = true :=
  @combine1 5347 [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 683 1 (useExponent 67 0 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total))))) group67 part72.down

private theorem group69 : (genE [(683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 67 0 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total)))) = true :=
  @combine1 683 [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 67 0 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total)))) group65 group68

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part73 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part74 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 1 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

private theorem group70 : (genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total))))))) = true :=
  @combine1 23761 [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total))))))) part73.down part74.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part75 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

private theorem group71 : (genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total)))))) = true :=
  @combine1 20857 [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total)))))) group70 part75.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part76 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 0 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 1 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part77 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 1 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 1 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

private theorem group72 : (genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 1 (useExponent 683 0 (useExponent 67 1 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total)))))) = true :=
  @combine1 20857 [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 5347 1 (useExponent 683 0 (useExponent 67 1 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total)))))) part76.down part77.down

private theorem group73 : (genE [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 683 0 (useExponent 67 1 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total))))) = true :=
  @combine1 5347 [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 683 0 (useExponent 67 1 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total))))) group71 group72

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part78 : PLift ((genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 0 (useExponent 683 1 (useExponent 67 1 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total)))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part79 : PLift ((genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 1 (useExponent 683 1 (useExponent 67 1 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total)))))) = true) := ⟨by decide +kernel⟩

private theorem group74 : (genE [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 683 1 (useExponent 67 1 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total))))) = true :=
  @combine1 5347 [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 683 1 (useExponent 67 1 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total))))) part78.down part79.down

private theorem group75 : (genE [(683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 67 1 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total)))) = true :=
  @combine1 683 [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 67 1 (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total)))) group73 group74

private theorem group76 : (genE [(67, 1), (683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total))) = true :=
  @combine1 67 [(683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 19 1 (useExponent 3 1 (firstTest ps NE total))) group69 group75

private theorem group77 : (genE [(19, 1), (67, 1), (683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 3 1 (firstTest ps NE total)) = true :=
  @combine1 19 [(67, 1), (683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 3 1 (firstTest ps NE total)) group58 group76

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part80 : PLift ((genE [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 87211 0 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total))))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part81 : PLift ((genE [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 87211 1 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total))))))))) = true) := ⟨by decide +kernel⟩

private theorem group78 : (genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total)))))))) = true :=
  @combine1 87211 [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total)))))))) part80.down part81.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part82 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 1 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

private theorem group79 : (genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total))))))) = true :=
  @combine1 23761 [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total))))))) group78 part82.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part83 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 0 (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part84 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 1 (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

private theorem group80 : (genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total))))))) = true :=
  @combine1 23761 [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total))))))) part83.down part84.down

private theorem group81 : (genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total)))))) = true :=
  @combine1 20857 [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total)))))) group79 group80

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part85 : PLift ((genE [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 87211 0 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total))))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part86 : PLift ((genE [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 87211 1 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total))))))))) = true) := ⟨by decide +kernel⟩

private theorem group82 : (genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total)))))))) = true :=
  @combine1 87211 [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total)))))))) part85.down part86.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part87 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 1 (useExponent 20857 0 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

private theorem group83 : (genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 0 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total))))))) = true :=
  @combine1 23761 [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 20857 0 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total))))))) group82 part87.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part88 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 1 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

private theorem group84 : (genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total)))))) = true :=
  @combine1 20857 [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total)))))) group83 part88.down

private theorem group85 : (genE [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total))))) = true :=
  @combine1 5347 [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total))))) group81 group84

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part89 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 1 (useExponent 67 0 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part90 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 1 (useExponent 67 0 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

private theorem group86 : (genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 0 (useExponent 683 1 (useExponent 67 0 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total)))))) = true :=
  @combine1 20857 [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 5347 0 (useExponent 683 1 (useExponent 67 0 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total)))))) part89.down part90.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part91 : PLift ((genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 1 (useExponent 683 1 (useExponent 67 0 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total)))))) = true) := ⟨by decide +kernel⟩

private theorem group87 : (genE [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 683 1 (useExponent 67 0 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total))))) = true :=
  @combine1 5347 [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 683 1 (useExponent 67 0 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total))))) group86 part91.down

private theorem group88 : (genE [(683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 67 0 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total)))) = true :=
  @combine1 683 [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 67 0 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total)))) group85 group87

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part92 : PLift ((genE [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 87211 0 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total))))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part93 : PLift ((genE [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 87211 1 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total))))))))) = true) := ⟨by decide +kernel⟩

private theorem group89 : (genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total)))))))) = true :=
  @combine1 87211 [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total)))))))) part92.down part93.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part94 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 1 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

private theorem group90 : (genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total))))))) = true :=
  @combine1 23761 [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total))))))) group89 part94.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part95 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

private theorem group91 : (genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total)))))) = true :=
  @combine1 20857 [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total)))))) group90 part95.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part96 : PLift ((genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 1 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total)))))) = true) := ⟨by decide +kernel⟩

private theorem group92 : (genE [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total))))) = true :=
  @combine1 5347 [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total))))) group91 part96.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part97 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 1 (useExponent 67 1 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part98 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 1 (useExponent 67 1 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

private theorem group93 : (genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 0 (useExponent 683 1 (useExponent 67 1 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total)))))) = true :=
  @combine1 20857 [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 5347 0 (useExponent 683 1 (useExponent 67 1 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total)))))) part97.down part98.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part99 : PLift ((genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 1 (useExponent 683 1 (useExponent 67 1 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total)))))) = true) := ⟨by decide +kernel⟩

private theorem group94 : (genE [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 683 1 (useExponent 67 1 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total))))) = true :=
  @combine1 5347 [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 683 1 (useExponent 67 1 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total))))) group93 part99.down

private theorem group95 : (genE [(683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 67 1 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total)))) = true :=
  @combine1 683 [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 67 1 (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total)))) group92 group94

private theorem group96 : (genE [(67, 1), (683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total))) = true :=
  @combine1 67 [(683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 19 0 (useExponent 3 2 (firstTest ps NE total))) group88 group95

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part100 : PLift ((genE [(6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 694387 0 (useExponent 87211 0 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total)))))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part101 : PLift ((genE [(6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 694387 1 (useExponent 87211 0 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total)))))))))) = true) := ⟨by decide +kernel⟩

private theorem group97 : (genE [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 87211 0 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total))))))))) = true :=
  @combine1 694387 [(6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 87211 0 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total))))))))) part100.down part101.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part102 : PLift ((genE [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 87211 1 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total))))))))) = true) := ⟨by decide +kernel⟩

private theorem group98 : (genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total)))))))) = true :=
  @combine1 87211 [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total)))))))) group97 part102.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part103 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 1 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

private theorem group99 : (genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total))))))) = true :=
  @combine1 23761 [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total))))))) group98 part103.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part104 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 0 (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part105 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 1 (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

private theorem group100 : (genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total))))))) = true :=
  @combine1 23761 [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total))))))) part104.down part105.down

private theorem group101 : (genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total)))))) = true :=
  @combine1 20857 [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total)))))) group99 group100

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part106 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 0 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part107 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 1 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

private theorem group102 : (genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total)))))) = true :=
  @combine1 20857 [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total)))))) part106.down part107.down

private theorem group103 : (genE [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total))))) = true :=
  @combine1 5347 [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total))))) group101 group102

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part108 : PLift ((genE [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 87211 0 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 1 (useExponent 67 0 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total))))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part109 : PLift ((genE [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 87211 1 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 1 (useExponent 67 0 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total))))))))) = true) := ⟨by decide +kernel⟩

private theorem group104 : (genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 1 (useExponent 67 0 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total)))))))) = true :=
  @combine1 87211 [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 1 (useExponent 67 0 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total)))))))) part108.down part109.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part110 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 1 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 1 (useExponent 67 0 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

private theorem group105 : (genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 1 (useExponent 67 0 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total))))))) = true :=
  @combine1 23761 [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 1 (useExponent 67 0 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total))))))) group104 part110.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part111 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 1 (useExponent 67 0 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

private theorem group106 : (genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 0 (useExponent 683 1 (useExponent 67 0 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total)))))) = true :=
  @combine1 20857 [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 5347 0 (useExponent 683 1 (useExponent 67 0 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total)))))) group105 part111.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part112 : PLift ((genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 1 (useExponent 683 1 (useExponent 67 0 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total)))))) = true) := ⟨by decide +kernel⟩

private theorem group107 : (genE [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 683 1 (useExponent 67 0 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total))))) = true :=
  @combine1 5347 [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 683 1 (useExponent 67 0 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total))))) group106 part112.down

private theorem group108 : (genE [(683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 67 0 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total)))) = true :=
  @combine1 683 [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 67 0 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total)))) group103 group107

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part113 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part114 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

private theorem group109 : (genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total)))))) = true :=
  @combine1 20857 [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total)))))) part113.down part114.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part115 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 0 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 1 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part116 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 1 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 1 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

private theorem group110 : (genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 1 (useExponent 683 0 (useExponent 67 1 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total)))))) = true :=
  @combine1 20857 [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 5347 1 (useExponent 683 0 (useExponent 67 1 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total)))))) part115.down part116.down

private theorem group111 : (genE [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 683 0 (useExponent 67 1 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total))))) = true :=
  @combine1 5347 [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 683 0 (useExponent 67 1 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total))))) group109 group110

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part117 : PLift ((genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 0 (useExponent 683 1 (useExponent 67 1 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total)))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part118 : PLift ((genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 1 (useExponent 683 1 (useExponent 67 1 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total)))))) = true) := ⟨by decide +kernel⟩

private theorem group112 : (genE [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 683 1 (useExponent 67 1 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total))))) = true :=
  @combine1 5347 [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 683 1 (useExponent 67 1 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total))))) part117.down part118.down

private theorem group113 : (genE [(683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 67 1 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total)))) = true :=
  @combine1 683 [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 67 1 (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total)))) group111 group112

private theorem group114 : (genE [(67, 1), (683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total))) = true :=
  @combine1 67 [(683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 19 1 (useExponent 3 2 (firstTest ps NE total))) group108 group113

private theorem group115 : (genE [(19, 1), (67, 1), (683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 3 2 (firstTest ps NE total)) = true :=
  @combine1 19 [(67, 1), (683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 3 2 (firstTest ps NE total)) group96 group114

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part119 : PLift ((genE [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 87211 0 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total))))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part120 : PLift ((genE [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 87211 1 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total))))))))) = true) := ⟨by decide +kernel⟩

private theorem group116 : (genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total)))))))) = true :=
  @combine1 87211 [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total)))))))) part119.down part120.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part121 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 1 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

private theorem group117 : (genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total))))))) = true :=
  @combine1 23761 [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total))))))) group116 part121.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part122 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 0 (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part123 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 1 (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

private theorem group118 : (genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total))))))) = true :=
  @combine1 23761 [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total))))))) part122.down part123.down

private theorem group119 : (genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total)))))) = true :=
  @combine1 20857 [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total)))))) group117 group118

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part124 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part125 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 1 (useExponent 20857 0 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

private theorem group120 : (genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 0 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total))))))) = true :=
  @combine1 23761 [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 20857 0 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total))))))) part124.down part125.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part126 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 1 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

private theorem group121 : (genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total)))))) = true :=
  @combine1 20857 [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total)))))) group120 part126.down

private theorem group122 : (genE [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total))))) = true :=
  @combine1 5347 [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total))))) group119 group121

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part127 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 1 (useExponent 67 0 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part128 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 1 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 1 (useExponent 67 0 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

private theorem group123 : (genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 1 (useExponent 67 0 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total))))))) = true :=
  @combine1 23761 [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 1 (useExponent 67 0 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total))))))) part127.down part128.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part129 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 1 (useExponent 67 0 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

private theorem group124 : (genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 0 (useExponent 683 1 (useExponent 67 0 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total)))))) = true :=
  @combine1 20857 [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 5347 0 (useExponent 683 1 (useExponent 67 0 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total)))))) group123 part129.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part130 : PLift ((genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 1 (useExponent 683 1 (useExponent 67 0 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total)))))) = true) := ⟨by decide +kernel⟩

private theorem group125 : (genE [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 683 1 (useExponent 67 0 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total))))) = true :=
  @combine1 5347 [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 683 1 (useExponent 67 0 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total))))) group124 part130.down

private theorem group126 : (genE [(683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 67 0 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total)))) = true :=
  @combine1 683 [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 67 0 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total)))) group122 group125

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part131 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part132 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 1 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

private theorem group127 : (genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total))))))) = true :=
  @combine1 23761 [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total))))))) part131.down part132.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part133 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

private theorem group128 : (genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total)))))) = true :=
  @combine1 20857 [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total)))))) group127 part133.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part134 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 0 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part135 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 1 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

private theorem group129 : (genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 1 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total)))))) = true :=
  @combine1 20857 [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 5347 1 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total)))))) part134.down part135.down

private theorem group130 : (genE [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total))))) = true :=
  @combine1 5347 [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total))))) group128 group129

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part136 : PLift ((genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 0 (useExponent 683 1 (useExponent 67 1 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total)))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part137 : PLift ((genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 1 (useExponent 683 1 (useExponent 67 1 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total)))))) = true) := ⟨by decide +kernel⟩

private theorem group131 : (genE [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 683 1 (useExponent 67 1 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total))))) = true :=
  @combine1 5347 [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 683 1 (useExponent 67 1 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total))))) part136.down part137.down

private theorem group132 : (genE [(683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 67 1 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total)))) = true :=
  @combine1 683 [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 67 1 (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total)))) group130 group131

private theorem group133 : (genE [(67, 1), (683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total))) = true :=
  @combine1 67 [(683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 19 0 (useExponent 3 3 (firstTest ps NE total))) group126 group132

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part138 : PLift ((genE [(242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 6215074747201 0 (useExponent 694387 0 (useExponent 87211 0 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 3 (firstTest ps NE total))))))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part139 : PLift ((genE [(242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 6215074747201 1 (useExponent 694387 0 (useExponent 87211 0 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 3 (firstTest ps NE total))))))))))) = true) := ⟨by decide +kernel⟩

private theorem group134 : (genE [(6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 694387 0 (useExponent 87211 0 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 3 (firstTest ps NE total)))))))))) = true :=
  @combine1 6215074747201 [(242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 694387 0 (useExponent 87211 0 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 3 (firstTest ps NE total)))))))))) part138.down part139.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part140 : PLift ((genE [(6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 694387 1 (useExponent 87211 0 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 3 (firstTest ps NE total)))))))))) = true) := ⟨by decide +kernel⟩

private theorem group135 : (genE [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 87211 0 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 3 (firstTest ps NE total))))))))) = true :=
  @combine1 694387 [(6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 87211 0 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 3 (firstTest ps NE total))))))))) group134 part140.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part141 : PLift ((genE [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 87211 1 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 3 (firstTest ps NE total))))))))) = true) := ⟨by decide +kernel⟩

private theorem group136 : (genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 3 (firstTest ps NE total)))))))) = true :=
  @combine1 87211 [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 3 (firstTest ps NE total)))))))) group135 part141.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part142 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 1 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 3 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

private theorem group137 : (genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 3 (firstTest ps NE total))))))) = true :=
  @combine1 23761 [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 3 (firstTest ps NE total))))))) group136 part142.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part143 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 3 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

private theorem group138 : (genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 3 (firstTest ps NE total)))))) = true :=
  @combine1 20857 [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 3 (firstTest ps NE total)))))) group137 part143.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part144 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 0 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 3 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part145 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 1 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 3 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

private theorem group139 : (genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 3 (firstTest ps NE total)))))) = true :=
  @combine1 20857 [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 3 (firstTest ps NE total)))))) part144.down part145.down

private theorem group140 : (genE [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 3 (firstTest ps NE total))))) = true :=
  @combine1 5347 [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 3 (firstTest ps NE total))))) group138 group139

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part146 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 1 (useExponent 67 0 (useExponent 19 1 (useExponent 3 3 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part147 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 1 (useExponent 67 0 (useExponent 19 1 (useExponent 3 3 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

private theorem group141 : (genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 0 (useExponent 683 1 (useExponent 67 0 (useExponent 19 1 (useExponent 3 3 (firstTest ps NE total)))))) = true :=
  @combine1 20857 [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 5347 0 (useExponent 683 1 (useExponent 67 0 (useExponent 19 1 (useExponent 3 3 (firstTest ps NE total)))))) part146.down part147.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part148 : PLift ((genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 1 (useExponent 683 1 (useExponent 67 0 (useExponent 19 1 (useExponent 3 3 (firstTest ps NE total)))))) = true) := ⟨by decide +kernel⟩

private theorem group142 : (genE [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 683 1 (useExponent 67 0 (useExponent 19 1 (useExponent 3 3 (firstTest ps NE total))))) = true :=
  @combine1 5347 [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 683 1 (useExponent 67 0 (useExponent 19 1 (useExponent 3 3 (firstTest ps NE total))))) group141 part148.down

private theorem group143 : (genE [(683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 67 0 (useExponent 19 1 (useExponent 3 3 (firstTest ps NE total)))) = true :=
  @combine1 683 [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 67 0 (useExponent 19 1 (useExponent 3 3 (firstTest ps NE total)))) group140 group142

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part149 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 1 (useExponent 3 3 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part150 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 1 (useExponent 3 3 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

private theorem group144 : (genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 1 (useExponent 3 3 (firstTest ps NE total)))))) = true :=
  @combine1 20857 [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 1 (useExponent 3 3 (firstTest ps NE total)))))) part149.down part150.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part151 : PLift ((genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 1 (useExponent 683 0 (useExponent 67 1 (useExponent 19 1 (useExponent 3 3 (firstTest ps NE total)))))) = true) := ⟨by decide +kernel⟩

private theorem group145 : (genE [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 683 0 (useExponent 67 1 (useExponent 19 1 (useExponent 3 3 (firstTest ps NE total))))) = true :=
  @combine1 5347 [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 683 0 (useExponent 67 1 (useExponent 19 1 (useExponent 3 3 (firstTest ps NE total))))) group144 part151.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part152 : PLift ((genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 0 (useExponent 683 1 (useExponent 67 1 (useExponent 19 1 (useExponent 3 3 (firstTest ps NE total)))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part153 : PLift ((genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 1 (useExponent 683 1 (useExponent 67 1 (useExponent 19 1 (useExponent 3 3 (firstTest ps NE total)))))) = true) := ⟨by decide +kernel⟩

private theorem group146 : (genE [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 683 1 (useExponent 67 1 (useExponent 19 1 (useExponent 3 3 (firstTest ps NE total))))) = true :=
  @combine1 5347 [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 683 1 (useExponent 67 1 (useExponent 19 1 (useExponent 3 3 (firstTest ps NE total))))) part152.down part153.down

private theorem group147 : (genE [(683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 67 1 (useExponent 19 1 (useExponent 3 3 (firstTest ps NE total)))) = true :=
  @combine1 683 [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 67 1 (useExponent 19 1 (useExponent 3 3 (firstTest ps NE total)))) group145 group146

private theorem group148 : (genE [(67, 1), (683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 19 1 (useExponent 3 3 (firstTest ps NE total))) = true :=
  @combine1 67 [(683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 19 1 (useExponent 3 3 (firstTest ps NE total))) group143 group147

private theorem group149 : (genE [(19, 1), (67, 1), (683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 3 3 (firstTest ps NE total)) = true :=
  @combine1 19 [(67, 1), (683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 3 3 (firstTest ps NE total)) group133 group148

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part154 : PLift ((genE [(242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 6215074747201 0 (useExponent 694387 0 (useExponent 87211 0 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total))))))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part155 : PLift ((genE [(242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 6215074747201 1 (useExponent 694387 0 (useExponent 87211 0 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total))))))))))) = true) := ⟨by decide +kernel⟩

private theorem group150 : (genE [(6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 694387 0 (useExponent 87211 0 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total)))))))))) = true :=
  @combine1 6215074747201 [(242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 694387 0 (useExponent 87211 0 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total)))))))))) part154.down part155.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part156 : PLift ((genE [(6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 694387 1 (useExponent 87211 0 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total)))))))))) = true) := ⟨by decide +kernel⟩

private theorem group151 : (genE [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 87211 0 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total))))))))) = true :=
  @combine1 694387 [(6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 87211 0 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total))))))))) group150 part156.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part157 : PLift ((genE [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 87211 1 (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total))))))))) = true) := ⟨by decide +kernel⟩

private theorem group152 : (genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total)))))))) = true :=
  @combine1 87211 [(694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total)))))))) group151 part157.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part158 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 1 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

private theorem group153 : (genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total))))))) = true :=
  @combine1 23761 [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total))))))) group152 part158.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part159 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

private theorem group154 : (genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total)))))) = true :=
  @combine1 20857 [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total)))))) group153 part159.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part160 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 0 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part161 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 1 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

private theorem group155 : (genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total)))))) = true :=
  @combine1 20857 [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total)))))) part160.down part161.down

private theorem group156 : (genE [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total))))) = true :=
  @combine1 5347 [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 683 0 (useExponent 67 0 (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total))))) group154 group155

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part162 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 0 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 1 (useExponent 67 0 (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part163 : PLift ((genE [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 23761 1 (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 1 (useExponent 67 0 (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total)))))))) = true) := ⟨by decide +kernel⟩

private theorem group157 : (genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 1 (useExponent 67 0 (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total))))))) = true :=
  @combine1 23761 [(87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 1 (useExponent 67 0 (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total))))))) part162.down part163.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part164 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 1 (useExponent 67 0 (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

private theorem group158 : (genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 0 (useExponent 683 1 (useExponent 67 0 (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total)))))) = true :=
  @combine1 20857 [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 5347 0 (useExponent 683 1 (useExponent 67 0 (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total)))))) group157 part164.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part165 : PLift ((genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 1 (useExponent 683 1 (useExponent 67 0 (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total)))))) = true) := ⟨by decide +kernel⟩

private theorem group159 : (genE [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 683 1 (useExponent 67 0 (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total))))) = true :=
  @combine1 5347 [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 683 1 (useExponent 67 0 (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total))))) group158 part165.down

private theorem group160 : (genE [(683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 67 0 (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total)))) = true :=
  @combine1 683 [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 67 0 (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total)))) group156 group159

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part166 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 0 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part167 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 1 (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

private theorem group161 : (genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total)))))) = true :=
  @combine1 20857 [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 5347 0 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total)))))) part166.down part167.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part168 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 0 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part169 : PLift ((genE [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 20857 1 (useExponent 5347 1 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total))))))) = true) := ⟨by decide +kernel⟩

private theorem group162 : (genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 1 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total)))))) = true :=
  @combine1 20857 [(23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 5347 1 (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total)))))) part168.down part169.down

private theorem group163 : (genE [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total))))) = true :=
  @combine1 5347 [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 683 0 (useExponent 67 1 (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total))))) group161 group162

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part170 : PLift ((genE [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 683 1 (useExponent 67 1 (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total))))) = true) := ⟨by decide +kernel⟩

private theorem group164 : (genE [(683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 67 1 (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total)))) = true :=
  @combine1 683 [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 67 1 (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total)))) group163 part170.down

private theorem group165 : (genE [(67, 1), (683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total))) = true :=
  @combine1 67 [(683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 19 0 (useExponent 3 4 (firstTest ps NE total))) group160 group164

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part171 : PLift ((genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 0 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 4 (firstTest ps NE total)))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part172 : PLift ((genE [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 5347 1 (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 4 (firstTest ps NE total)))))) = true) := ⟨by decide +kernel⟩

private theorem group166 : (genE [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 4 (firstTest ps NE total))))) = true :=
  @combine1 5347 [(20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 683 0 (useExponent 67 0 (useExponent 19 1 (useExponent 3 4 (firstTest ps NE total))))) part171.down part172.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part173 : PLift ((genE [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 683 1 (useExponent 67 0 (useExponent 19 1 (useExponent 3 4 (firstTest ps NE total))))) = true) := ⟨by decide +kernel⟩

private theorem group167 : (genE [(683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 67 0 (useExponent 19 1 (useExponent 3 4 (firstTest ps NE total)))) = true :=
  @combine1 683 [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 67 0 (useExponent 19 1 (useExponent 3 4 (firstTest ps NE total)))) group166 part173.down

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part174 : PLift ((genE [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 683 0 (useExponent 67 1 (useExponent 19 1 (useExponent 3 4 (firstTest ps NE total))))) = true) := ⟨by decide +kernel⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private def part175 : PLift ((genE [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 683 1 (useExponent 67 1 (useExponent 19 1 (useExponent 3 4 (firstTest ps NE total))))) = true) := ⟨by decide +kernel⟩

private theorem group168 : (genE [(683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 67 1 (useExponent 19 1 (useExponent 3 4 (firstTest ps NE total)))) = true :=
  @combine1 683 [(5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 67 1 (useExponent 19 1 (useExponent 3 4 (firstTest ps NE total)))) part174.down part175.down

private theorem group169 : (genE [(67, 1), (683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 19 1 (useExponent 3 4 (firstTest ps NE total))) = true :=
  @combine1 67 [(683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 19 1 (useExponent 3 4 (firstTest ps NE total))) group167 group168

private theorem group170 : (genE [(19, 1), (67, 1), (683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (useExponent 3 4 (firstTest ps NE total)) = true :=
  @combine1 19 [(67, 1), (683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (useExponent 3 4 (firstTest ps NE total)) group165 group169

private theorem group171 : (genE [(3, 4), (19, 1), (67, 1), (683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)]).all
    (firstTest ps NE total) = true :=
  @combine4 3 [(19, 1), (67, 1), (683, 1), (5347, 1), (20857, 1), (23761, 1), (87211, 1), (694387, 1), (6215074747201, 1), (242099935645987, 1), (14973866897175265228063698945547, 1)] (firstTest ps NE total) group37 group77 group115 group149 group170

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem hinit : starts ps NE total = true := by
  rw [starts, Bool.and_eq_true]
  refine ⟨by decide +kernel, ?_⟩
  exact group171

private theorem hnd : ps.Nodup := by decide

/-- No squarefree fixed point with 297 prime factors has exactly three non-doubling primes. -/
theorem family {n : ℕ} (hs : Squarefree n) (h : n.primeFactors.card = 297)
    (hK : (n.primeFactors.filter (fun p => ∀ q ∈ n.primeFactors, p ≠ 2 * q + 1)).card = 3) :
    OeisA245211.a n ≠ n :=
  fixed_point_impossibleM (by decide)
    (obstruction (by norm_num) ps NE (certified (by decide)) hnd hinit) hs h hK

end Case297


end ThreeBreaks

theorem OMA.solution : OMA.R_OeisA245211_conjecture_R2_H3_R1_H2_R1_H2_R1_H2_R1_H4_R3_H3_R2_H2_R1_H2_R1_H3_R1.H4 := by
  intro n hs h hK
  exact ThreeBreaks.Case297.family hs h hK
