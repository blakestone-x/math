import OMAReductions.R_OeisA245211_conjecture_R2_H3_R1_H2_R1_H2_R1_H2_R1_H4_R3_H3_R2_H3_R1_H2_R1_H1_R1
import Mathlib
import Mathlib.Dynamics.PeriodicPts.Lemmas
import Mathlib.Algebra.Group.Fin.Basic
import Mathlib.Data.List.OfFn
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots

/-
# A prime power times three in a squarefree A245211 cycle

Extends the one-prime case to all positive exponents. The order of
minus eight is a power of l at every other factor of the multiplier
product. The valuation at three is still two, and the gap estimates
only need a lower bound on the length.

The ordinary cycle construction, neutral arcs and two-exception split
are adapted from the earlier one-prime proof by @MBimrose.
-- Source: https://github.com/lefttosolve2/open-math-agents/blob/d3a41218aaf8b754737caa667dd4f548372877df/proofs/OeisA245211.conjecture.R2.H3.R1.H2.R1.H2.R1.H2.R1.H4.R3.H1.lean
Prime-power extension and formal target proposed by @TheLittleOne1234.
-- Source: https://github.com/lefttosolve2/open-math-agents/blob/d3a41218aaf8b754737caa667dd4f548372877df/reductions/OeisA245211.conjecture.R2.H3.R1.H2.R1.H2.R1.H2.R1.H4.R3.H3.R2.H3.R1.H2.R1.H1.R1.lean
Related cycle method in the November A245211 research note by B. Stone.
https://github.com/blakestone-x/math/blob/948d890882b880915411a5cea3e7a2dc0aff0da7/A245211/A245211-research.tex
-/

namespace PrimePowerArc

/-- The multiplier product has exactly two factors of three. -/
theorem valuation {l a : ℕ} (hl : l.Prime) (h : 3 < l) :
    (2 ^ (3 * l ^ a) + 1 : ℕ).factorization 3 = 2 := by
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have ho : Odd (l ^ a) := (hl.odd_of_ne_two (by omega)).pow
  have h3 : ¬ 3 ∣ l ^ a :=
    Nat.prime_three.coprime_iff_not_dvd.mp
      (((Nat.coprime_primes Nat.prime_three hl).mpr (by omega)).pow_right a)
  have h9 : padicValNat 3 (8 + 1) = 2 := by
    rw [← Nat.factorization_def _ Nat.prime_three]
    exact Nat.factorization_pow_self (n := 2) Nat.prime_three
  have hx := padicValNat.pow_add_pow (p := 3) (x := 8) (y := 1)
    (by decide) (by decide) (by decide) ho
  rw [one_pow, h9, padicValNat.eq_zero_of_not_dvd h3, add_zero] at hx
  rw [Nat.factorization_def _ Nat.prime_three, pow_mul]
  exact hx

/-- The order of minus eight divides l^a. Unless q is three this order
is nontrivial, so l divides q-1. -/
theorem other_factor {l a q : ℕ} (hl : l.Prime) (h : 3 < l)
    (hq : q.Prime) (hd : q ∣ 2 ^ (3 * l ^ a) + 1) (h3 : q ≠ 3) :
    l ∣ q - 1 := by
  have : Fact q.Prime := ⟨hq⟩
  have ho : Odd (l ^ a) := (hl.odd_of_ne_two (by omega)).pow
  have hz : ((2 ^ (3 * l ^ a) + 1 : ℕ) : ZMod q) = 0 :=
    (ZMod.natCast_eq_zero_iff _ _).mpr hd
  rw [Nat.cast_add, Nat.cast_pow, Nat.cast_ofNat, Nat.cast_one, pow_mul] at hz
  have he : (-8 : ZMod q) ^ (l ^ a) = 1 := by
    rw [ho.neg_pow]
    have h8 : (2 : ZMod q) ^ 3 = 8 := by norm_num
    rw [h8] at hz
    linear_combination -hz
  have hne : (-8 : ZMod q) ≠ 0 := by
    intro h0
    rw [h0, zero_pow (by positivity : l ^ a ≠ 0)] at he
    exact zero_ne_one he
  have ho1 : orderOf (-8 : ZMod q) ∣ l ^ a := orderOf_dvd_of_pow_eq_one he
  have ho2 := ZMod.orderOf_dvd_card_sub_one hne
  by_contra hn
  have hc : (l ^ a).Coprime (q - 1) :=
    (hl.coprime_iff_not_dvd.mpr hn).pow_left a
  have hle := (hc.of_dvd_left ho1).eq_one_of_dvd ho2
  have h8 := orderOf_eq_one_iff.mp hle
  have h9 : ((3 ^ 2 : ℕ) : ZMod q) = 0 := by
    push_cast
    linear_combination -h8
  exact h3 ((Nat.prime_dvd_prime_iff_eq hq Nat.prime_three).mp
    (hq.dvd_of_dvd_pow ((ZMod.natCast_eq_zero_iff _ _).mp h9)))

end PrimePowerArc

open Finset Function
open OMA.R_OeisA245211_conjecture_R2 (baseProduct_lt large_prime squarefree_fixed_point_product)

namespace PrimeCycle

def cycleNext {r : ℕ} (i : Fin r) : Fin r :=
  ⟨(i.val + 1) % r, Nat.mod_lt _ (by have hi := i.isLt; omega)⟩

/-- The cyclic successor is `(· + 1)` in `Fin r`. -/
theorem cycleNext_eq_add_one {r : ℕ} [NeZero r] (i : Fin r) : cycleNext i = i + 1 := by
  apply Fin.ext
  simp [cycleNext, Fin.val_add, Nat.add_mod]

/-- The cyclic successor is bijective. -/
theorem cycleNext_bijective {r : ℕ} [NeZero r] : Function.Bijective (@cycleNext r) := by
  have hinj : Function.Injective (@cycleNext r) := by
    intro i j hij
    rw [cycleNext_eq_add_one, cycleNext_eq_add_one] at hij
    exact add_right_cancel hij
  exact Finite.injective_iff_bijective.mp hinj

/-- The cyclic successor commutes with transporting the index type. -/
theorem cycleNext_cast {a b : ℕ} [NeZero a] [NeZero b] (h : a = b) (i : Fin a) :
    cycleNext (Fin.cast h i) = Fin.cast h (cycleNext i) := by
  subst h
  apply Fin.ext
  rfl

section Core

variable {ι : Type*} [DecidableEq ι]

/-- The product of `2 * p + 1` is invariant under a map that injects and
preserves a finite set. -/
theorem prod_step_of_inj (p : ι → ℕ) (f : ι → ι) (S : Finset ι)
    (hmap : ∀ i ∈ S, f i ∈ S)
    (hinj : ∀ i ∈ S, ∀ j ∈ S, f i = f j → i = j) :
    (∏ i ∈ S, (2 * p (f i) + 1)) = ∏ i ∈ S, (2 * p i + 1) := by
  have hsub : S.image f ⊆ S := by
    intro j hj
    obtain ⟨i, hi, rfl⟩ := mem_image.mp hj
    exact hmap i hi
  have hcard : (S.image f).card = S.card := card_image_of_injOn hinj
  have himg : S.image f = S := eq_of_subset_of_card_le hsub (le_of_eq hcard.symm)
  refine Finset.prod_bij (fun i _ => f i) (fun i hi => hmap i hi) ?_ ?_ (fun i hi => rfl)
  · exact fun a1 ha1 a2 ha2 heq => hinj a1 ha1 a2 ha2 heq
  · intro b hb
    rw [← himg] at hb
    obtain ⟨a, ha, rfl⟩ := mem_image.mp hb
    exact ⟨a, ha, rfl⟩

variable [Fintype ι]

/-- A nonempty set that a prime-divisibility map injects into itself must be
everything: the multiplier of the restricted product would otherwise exceed
`2 ^ card + 1`. -/
theorem invariant_eq_univ (p : ι → ℕ) (hp : ∀ i, (p i).Prime) (_hi : Injective p)
    (hbalance : (∏ i, (2 * p i + 1)) = (2 ^ Fintype.card ι + 1) * ∏ i, p i)
    (f : ι → ι) (hf : ∀ i, p i ∣ 2 * p (f i) + 1)
    (S : Finset ι) (hS : S.Nonempty) (hmap : ∀ i ∈ S, f i ∈ S)
    (hinj : ∀ i ∈ S, ∀ j ∈ S, f i = f j → i = j) : S = univ := by
  classical
  have hSpos : 0 < ∏ i ∈ S, p i := prod_pos fun i _ => (hp i).pos
  have hdiv : (∏ i ∈ S, p i) ∣ ∏ i ∈ S, (2 * p (f i) + 1) :=
    Finset.prod_dvd_prod_of_dvd _ _ fun i _ => hf i
  obtain ⟨k, hk⟩ := hdiv
  have hper := prod_step_of_inj p f S hmap hinj
  have hk' : (∏ i ∈ S, (2 * p i + 1)) = k * ∏ i ∈ S, p i := by
    rw [← hper, hk, mul_comm]
  have hkmin : 2 ^ S.card + 1 ≤ k := by
    have hstrict := baseProduct_lt p S hS hp
    rw [hk'] at hstrict
    exact Nat.succ_le_of_lt ((Nat.mul_lt_mul_right hSpos).mp hstrict)
  let T : Finset ι := univ \ S
  have hcover : T ∪ S = univ := sdiff_union_of_subset (subset_univ S)
  have hdisj : Disjoint T S := disjoint_sdiff_self_left
  have hcard : Fintype.card ι = T.card + S.card := by
    rw [← card_union_of_disjoint hdisj, hcover, card_univ]
  have hremaining : (2 ^ Fintype.card ι + 1) * ∏ i ∈ T, p i =
      k * ∏ i ∈ T, (2 * p i + 1) := by
    have htotal := hbalance
    rw [← hcover, prod_union hdisj, prod_union hdisj, hk'] at htotal
    -- htotal : k * ∏_S p * ∏_T (2p+1) = (2^r+1) * (∏_S p * ∏_T p)
    apply Nat.eq_of_mul_eq_mul_right hSpos
    nlinarith only [htotal]
  by_contra hproper
  have hTne : T.Nonempty := by
    rcases T.eq_empty_or_nonempty with h | h
    · exfalso
      exact hproper (by rw [← hcover, h, empty_union])
    · exact h
  have hTpos : 0 < ∏ i ∈ T, p i := prod_pos fun i _ => (hp i).pos
  have hTbound : 2 ^ T.card * (∏ i ∈ T, p i) ≤ ∏ i ∈ T, (2 * p i + 1) := by
    rw [← prod_const, ← prod_mul_distrib]
    exact prod_le_prod' fun _ _ => Nat.le_succ _
  have htwo : 2 ≤ 2 ^ T.card := by
    simpa using Nat.pow_le_pow_right (by decide : 0 < (2 : ℕ)) (card_pos.mpr hTne)
  have hcancel : k * 2 ^ T.card ≤ 2 ^ Fintype.card ι + 1 := by
    have hineq : k * (2 ^ T.card * (∏ i ∈ T, p i)) ≤
        (2 ^ Fintype.card ι + 1) * ∏ i ∈ T, p i := by
      rw [hremaining]
      exact Nat.mul_le_mul_left k hTbound
    rw [← mul_assoc] at hineq
    exact Nat.le_of_mul_le_mul_right hineq hTpos
  have hlow : 2 ^ Fintype.card ι + 2 ≤ k * 2 ^ T.card := by
    have h1 : (2 ^ S.card + 1) * 2 ^ T.card ≤ k * 2 ^ T.card :=
      Nat.mul_le_mul_right _ hkmin
    have h2 : (2 ^ S.card + 1) * 2 ^ T.card = 2 ^ Fintype.card ι + 2 ^ T.card := by
      rw [add_mul, one_mul, ← pow_add, Nat.add_comm S.card T.card, ← hcard]
    rw [h2] at h1
    omega
  omega

/-- Pigeonhole plus a minimal-gap choice turn the successor map into a single
`cycleNext`-orbit on `Fin (card ι)`. -/
theorem successor_equiv (p : ι → ℕ) (hp : ∀ i, (p i).Prime) (hi : Injective p)
    (hbalance : (∏ i, (2 * p i + 1)) = (2 ^ Fintype.card ι + 1) * ∏ i, p i)
    (f : ι → ι) (hf : ∀ i, p i ∣ 2 * p (f i) + 1) (x : ι) :
    ∃ e : Fin (Fintype.card ι) → ι, Function.Bijective e ∧
      ∀ i, f (e i) = e (cycleNext i) := by
  classical
  obtain ⟨k1, k2, hne, heq⟩ := Fintype.exists_ne_map_eq_of_card_lt
    (fun k : Fin (Fintype.card ι + 1) => f^[k.val] x) (by simp)
  have hvne : k1.val ≠ k2.val := fun hv => hne (Fin.ext hv)
  have hex : ∃ g, 0 < g ∧ ∃ a, f^[a] x = f^[a + g] x := by
    rcases Nat.lt_or_gt_of_ne hvne with h | h
    · refine ⟨k2.val - k1.val, by omega, k1.val, ?_⟩
      rw [show k1.val + (k2.val - k1.val) = k2.val by omega]
      exact heq
    · refine ⟨k1.val - k2.val, by omega, k2.val, ?_⟩
      rw [show k2.val + (k1.val - k2.val) = k1.val by omega]
      exact heq.symm
  set g' := Nat.find hex with hgdef
  have hg'pos : 0 < g' := (Nat.find_spec hex).1
  obtain ⟨a', ha'⟩ := (Nat.find_spec hex).2
  have hmin : ∀ m, m < g' → ¬ (0 < m ∧ ∃ a'', f^[a''] x = f^[a'' + m] x) :=
    fun m hm => Nat.find_min hex hm
  -- all iterates of the gap are distinct up to the exceptional shift
  have hiter : ∀ u v : ℕ, u ≤ g' → v ≤ g' → f^[a' + u] x = f^[a' + v] x →
      u = v ∨ (u = 0 ∧ v = g') ∨ (u = g' ∧ v = 0) := by
    intro u v hu hv he
    rcases le_total u v with h | h
    · rcases Nat.eq_or_lt_of_le h with heq0 | hlt0
      · left; omega
      · rcases Nat.lt_or_ge (v - u) g' with hlt | hge
        · exfalso
          exact hmin (v - u) hlt ⟨by omega, a' + u, by
            rw [show a' + u + (v - u) = a' + v by omega]; exact he⟩
        · right; left; omega
    · rcases Nat.eq_or_lt_of_le h with heq0 | hlt0
      · left; omega
      · rcases Nat.lt_or_ge (u - v) g' with hlt | hge
        · exfalso
          exact hmin (u - v) hlt ⟨by omega, a' + v, by
            rw [show a' + v + (u - v) = a' + u by omega]; exact he.symm⟩
        · right; right; omega
  let S : Finset ι := (Finset.range g').image (fun k => f^[a' + k] x)
  have hSmem : ∀ k, k < g' → f^[a' + k] x ∈ S := fun k hk =>
    mem_image_of_mem _ (mem_range.mpr hk)
  have hSne : S.Nonempty := ⟨_, hSmem 0 hg'pos⟩
  have hstep : ∀ k, f (f^[a' + k] x) = f^[a' + (k + 1)] x := by
    intro k
    rw [show a' + (k + 1) = (a' + k) + 1 by omega, Function.iterate_succ_apply']
  have hSmap : ∀ i ∈ S, f i ∈ S := by
    intro i hi
    obtain ⟨k, hk, rfl⟩ := mem_image.mp hi
    have hk' : k < g' := mem_range.mp hk
    rcases Nat.lt_or_eq_of_le (show k + 1 ≤ g' by omega) with hlt | heq'
    · rw [hstep k]; exact hSmem (k + 1) hlt
    · rw [hstep k, heq', ← ha']
      exact hSmem 0 hg'pos
  have hSinj : ∀ i ∈ S, ∀ j ∈ S, f i = f j → i = j := by
    intro i hi j hj hfij
    obtain ⟨k, hk, rfl⟩ := mem_image.mp hi
    obtain ⟨l, hl, rfl⟩ := mem_image.mp hj
    have hk' : k < g' := mem_range.mp hk
    have hl' : l < g' := mem_range.mp hl
    have hle1 : k + 1 ≤ g' := by omega
    have hle2 : l + 1 ≤ g' := by omega
    have heq2 : f^[a' + (k + 1)] x = f^[a' + (l + 1)] x := by
      rw [← hstep k, ← hstep l]; exact hfij
    have hkl : k = l := by
      rcases hiter (k + 1) (l + 1) hle1 hle2 heq2 with h | ⟨h1, h2⟩ | ⟨h1, h2⟩
      · omega
      · omega
      · omega
    rw [hkl]
  have hS : S = univ := invariant_eq_univ p hp hi hbalance f hf S hSne hSmap hSinj
  have hcardg : Fintype.card ι = g' := by
    have h1 : S.card = g' := by
      rw [Finset.card_image_of_injOn]
      · simp
      · intro u hu v hv he
        have hu' : u < g' := mem_range.mp hu
        have hv' : v < g' := mem_range.mp hv
        rcases hiter u v (by omega) (by omega) he with h | ⟨h1, h2⟩ | ⟨h1, h2⟩
        · exact h
        · omega
        · omega
    rw [← h1, hS, Finset.card_univ]
  refine ⟨fun i : Fin (Fintype.card ι) => f^[a' + i.val] x, ?_, ?_⟩
  · constructor
    · intro i j hij
      have hi' : i.val < g' := by have := i.isLt; omega
      have hj' : j.val < g' := by have := j.isLt; omega
      have hle1 : i.val ≤ g' := by omega
      have hle2 : j.val ≤ g' := by omega
      have hij' : i.val = j.val := by
        rcases hiter i.val j.val hle1 hle2 hij with h | ⟨h1, h2⟩ | ⟨h1, h2⟩
        · exact h
        · omega
        · omega
      exact Fin.ext hij'
    · intro y
      have hy : y ∈ S := by rw [hS]; exact mem_univ y
      obtain ⟨k, hk, hky⟩ := mem_image.mp hy
      have hk' : k < g' := mem_range.mp hk
      exact ⟨⟨k, by rw [hcardg]; exact hk'⟩, hky⟩
  · intro i
    show f (f^[a' + i.val] x) = f^[a' + (cycleNext i).val] x
    rw [hstep i.val]
    rcases Nat.lt_or_ge (i.val + 1) g' with hlt | hge
    · have hmod : (cycleNext i).val = i.val + 1 := by
        simp only [cycleNext, hcardg, Nat.mod_eq_of_lt hlt]
      rw [hmod]
    · have hnat : i.val + 1 = Fintype.card ι := by have := i.isLt; omega
      have hzero : (cycleNext i).val = 0 := by
        show (i.val + 1) % Fintype.card ι = 0
        rw [hnat, Nat.mod_self]
      rw [hzero, Nat.add_zero]
      rw [show a' + (i.val + 1) = a' + g' by omega]
      exact (ha').symm

/-- The Fin-form prime product cycle: every prime of the product equation sits on
one `cycleNext`-orbit with multipliers whose product is the RHS. -/
theorem cycle_fin [Nonempty ι] (p : ι → ℕ) (hp : ∀ i, (p i).Prime) (hi : Injective p)
    (hsize : 2 ≤ Fintype.card ι)
    (hbalance : (∏ i, (2 * p i + 1)) = (2 ^ Fintype.card ι + 1) * ∏ i, p i) :
    ∃ P d : Fin (Fintype.card ι) → ℕ,
      (∀ i, (P i).Prime ∧ 2 ^ (Fintype.card ι - 1) < P i) ∧
      (∀ i, 2 * P (cycleNext i) + 1 = d i * P i) ∧
      (∏ i, d i) = 2 ^ Fintype.card ι + 1 := by
  classical
  have : NeZero (Fintype.card ι) := ⟨by omega⟩
  have hfactor : ∀ i, ∃ j, p i ∣ 2 * p j + 1 := by
    intro i
    have hdiv : p i ∣ ∏ j, (2 * p j + 1) := by
      rw [hbalance]
      exact dvd_mul_of_dvd_right (dvd_prod_of_mem p (mem_univ i)) _
    obtain ⟨j, -, hj⟩ := ((hp i).prime.dvd_finsetProd_iff
      (fun j => 2 * p j + 1)).mp hdiv
    exact ⟨j, hj⟩
  choose f hf using hfactor
  obtain ⟨e, hbij, he⟩ := successor_equiv p hp hi hbalance f hf (Classical.arbitrary ι)
  choose d hd using hf
  have hbalance' : (∏ i : Fin (Fintype.card ι), (2 * p (e i) + 1)) =
      (2 ^ Fintype.card ι + 1) * ∏ i : Fin (Fintype.card ι), p (e i) := by
    rw [hbij.prod_comp (fun i => 2 * p i + 1), hbij.prod_comp p]
    exact hbalance
  refine ⟨fun i => p (e i), fun i => d (e i), ?_, ?_, ?_⟩
  · intro i
    exact ⟨hp _, large_prime p hp hsize hbalance _⟩
  · intro i
    change 2 * p (e (cycleNext i)) + 1 = d (e i) * p (e i)
    rw [← he i, hd (e i), mul_comm]
  · have hmul : (∏ i : Fin (Fintype.card ι), (2 * p (e (cycleNext i)) + 1)) =
        (∏ i, d (e i)) * ∏ i, p (e i) := by
      rw [← prod_mul_distrib]
      apply prod_congr rfl
      intro i _
      rw [← he i, hd (e i), mul_comm]
    rw [cycleNext_bijective.prod_comp (fun i => 2 * p (e i) + 1)] at hmul
    rw [hbalance'] at hmul
    exact (Nat.eq_of_mul_eq_mul_right
      (show 0 < ∏ i, p (e i) from prod_pos fun i _ => (hp (e i)).pos) hmul).symm

/-- The same cycle, extracted from a squarefree fixed point. -/
theorem squarefree_cycle' {n r : ℕ} (hs : Squarefree n)
    (ha : OeisA245211.a n = n) (hr : n.primeFactors.card = r) (hr3 : 3 ≤ r) :
    ∃ p d : Fin r → ℕ,
      (∀ i, (p i).Prime ∧ 2 ^ (r - 1) < p i) ∧
      (∀ i, 2 * p (cycleNext i) + 1 = d i * p i) ∧
      (∏ i, d i) = 2 ^ r + 1 := by
  classical
  have hne : n.primeFactors.Nonempty := Finset.card_pos.mp (by rw [hr]; omega)
  let : Nonempty ↥(n.primeFactors) := hne.to_subtype
  have hcp : Fintype.card ↥(n.primeFactors) = r := by simpa using hr
  have : NeZero r := ⟨by omega⟩
  have : NeZero (Fintype.card ↥(n.primeFactors)) := ⟨by omega⟩
  have hsize : 2 ≤ Fintype.card ↥(n.primeFactors) := by omega
  have hbalance : (∏ i : ↥(n.primeFactors), (2 * ((i : ℕ)) + 1)) =
      (2 ^ Fintype.card ↥(n.primeFactors) + 1) *
        ∏ i : ↥(n.primeFactors), ((i : ℕ)) := by
    calc
      (∏ i : ↥(n.primeFactors), (2 * ((i : ℕ)) + 1)) =
          ∏ q ∈ n.primeFactors, (2 * q + 1) :=
        Finset.prod_coe_sort _ (fun q => 2 * q + 1)
      _ = (2 ^ n.primeFactors.card + 1) * ∏ q ∈ n.primeFactors, q :=
        squarefree_fixed_point_product hs ha
      _ = (2 ^ Fintype.card ↥(n.primeFactors) + 1) *
          ∏ i : ↥(n.primeFactors), ((i : ℕ)) := by
        rw [Fintype.card_coe]
        exact congrArg (fun v : ℕ => (2 ^ n.primeFactors.card + 1) * v)
          (Finset.prod_coe_sort _ (fun q => q)).symm
  obtain ⟨P, d, hP, hrec, hprod⟩ := cycle_fin
    (fun i : ↥(n.primeFactors) => (i : ℕ))
    (fun i => Nat.prime_of_mem_primeFactors i.property) Subtype.val_injective hsize hbalance
  have hτbij : Function.Bijective (Fin.cast hcp.symm) := by
    constructor
    · intro i j hij
      exact Fin.ext (by simpa using congrArg Fin.val hij)
    · intro j
      refine ⟨Fin.cast hcp j, ?_⟩
      apply Fin.ext
      rfl
  refine ⟨fun i => P (Fin.cast hcp.symm i), fun i => d (Fin.cast hcp.symm i), ?_, ?_, ?_⟩
  · intro i
    have h := hP (Fin.cast hcp.symm i)
    rw [show Fintype.card ↥(n.primeFactors) - 1 = r - 1 by omega] at h
    exact h
  · intro i
    have h := hrec (Fin.cast hcp.symm i)
    rw [cycleNext_cast hcp.symm i] at h
    exact h
  · calc
      (∏ i, d (Fin.cast hcp.symm i)) = ∏ j, d j := hτbij.prod_comp d
      _ = 2 ^ Fintype.card ↥(n.primeFactors) + 1 := hprod
      _ = 2 ^ r + 1 := by rw [hcp]

end Core

end PrimeCycle

namespace CountTwo

/-- `n ≡ k (mod l)` implies the same residue in `ZMod l` (`k` need not be reduced). -/
theorem cast_mod' {l : ℕ} (n k : ℕ) (h : n % l = k % l) : ((n : ℕ) : ZMod l) = k := by
  have h1 : ((n : ℕ) : ZMod l) = ((n % l : ℕ) : ZMod l) := (ZMod.natCast_mod n l).symm
  have h2 : ((k : ℕ) : ZMod l) = ((k % l : ℕ) : ZMod l) := (ZMod.natCast_mod k l).symm
  rw [h1, h]
  exact h2.symm

/-- A function on a finite type with total sum `2` is either `2` at one point and
`0` elsewhere, or `1` at two distinct points and `0` elsewhere. -/
theorem sum_two_dichotomy {ι : Type*} [Fintype ι] (f : ι → ℕ) (hsum : ∑ i, f i = 2) :
    (∃ i, f i = 2 ∧ ∀ j, j ≠ i → f j = 0) ∨
      (∃ i j, i ≠ j ∧ f i = 1 ∧ f j = 1 ∧ ∀ k, k ≠ i → k ≠ j → f k = 0) := by
  classical
  have hle : ∀ i, f i ≤ 2 := by
    intro i
    have h := Finset.single_le_sum (f := f) (fun j _ => Nat.zero_le (f j)) (Finset.mem_univ i)
    rw [hsum] at h
    exact h
  by_cases h2 : ∃ i, f i = 2
  · obtain ⟨i, hi⟩ := h2
    refine Or.inl ⟨i, hi, fun j hj => ?_⟩
    have hsplit : f i + ∑ k ∈ Finset.univ.erase i, f k = 2 := by
      rw [← hsum]
      exact Finset.add_sum_erase Finset.univ f (Finset.mem_univ i)
    have hzero : ∑ k ∈ Finset.univ.erase i, f k = 0 := by rw [hi] at hsplit; omega
    have := (Finset.sum_eq_zero_iff_of_nonneg (fun k _ => Nat.zero_le (f k))).mp hzero j
      (Finset.mem_erase.mpr ⟨hj, Finset.mem_univ j⟩)
    exact this
  · push Not at h2
    have hle1 : ∀ i, f i ≤ 1 := fun i => by have := hle i; have := h2 i; omega
    have hterm : ∀ i, f i = if f i = 1 then 1 else 0 := by
      intro i; have := hle1 i; split_ifs with h <;> omega
    have hcard : (Finset.univ.filter (fun i => f i = 1)).card = 2 := by
      have h1 : ∑ i, (if f i = 1 then (1 : ℕ) else 0) = 2 := by
        rw [← hsum]
        exact Finset.sum_congr rfl (fun i _ => (hterm i).symm)
      rw [← Finset.sum_filter] at h1
      simpa using h1
    obtain ⟨i, j, hij, hset⟩ := Finset.card_eq_two.mp hcard
    refine Or.inr ⟨i, j, hij, ?_, ?_, ?_⟩
    · have : i ∈ Finset.univ.filter (fun k => f k = 1) := by rw [hset]; simp
      simpa using this
    · have : j ∈ Finset.univ.filter (fun k => f k = 1) := by rw [hset]; simp
      simpa using this
    · intro k hki hkj
      have hk : k ∉ Finset.univ.filter (fun m => f m = 1) := by
        rw [hset]; simp [hki, hkj]
      simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hk
      have := hle1 k; omega

end CountTwo

namespace NeutralArcs

/-- Successor on the cycle `Fin r`. -/
def cycleNext {r : ℕ} (i : Fin r) : Fin r :=
  ⟨(i.val + 1) % r, Nat.mod_lt _ (by have := i.isLt; omega)⟩

/-- The `k`-th successor of `s` on the cycle `Fin r`. -/
def cycIdx {r : ℕ} (s : Fin r) (k : ℕ) : Fin r :=
  ⟨(s.val + k) % r, Nat.mod_lt _ (by have := s.isLt; omega)⟩

/-- The vertex value `y i = p i + 1` in `ZMod l`. -/
def yseq {r l : ℕ} (p : Fin r → ℕ) (i : Fin r) : ZMod l := ((p i : ℕ) : ZMod l) + 1

/- ### Index arithmetic on the cycle -/

@[simp] theorem cycIdx_zero {r : ℕ} (s : Fin r) : cycIdx s 0 = s := by
  apply Fin.ext
  show (s.val + 0) % r = s.val
  rw [Nat.add_zero, Nat.mod_eq_of_lt s.isLt]

theorem cycIdx_val {r : ℕ} (s : Fin r) (k : ℕ) : (cycIdx s k).val = (s.val + k) % r := rfl

theorem cycIdx_succ {r : ℕ} (s : Fin r) (k : ℕ) :
    cycIdx s (k + 1) = cycleNext (cycIdx s k) := by
  apply Fin.ext
  show (s.val + (k + 1)) % r = ((s.val + k) % r + 1) % r
  rw [show s.val + (k + 1) = (s.val + k) + 1 by omega, Nat.add_mod (s.val + k) 1 r,
    Nat.add_mod ((s.val + k) % r) 1 r, Nat.mod_mod]

theorem cycIdx_cycleNext {r : ℕ} (s : Fin r) (k : ℕ) :
    cycIdx (cycleNext s) k = cycIdx s (k + 1) := by
  apply Fin.ext
  show ((s.val + 1) % r + k) % r = (s.val + (k + 1)) % r
  rw [show s.val + (k + 1) = (s.val + 1) + k by omega, Nat.add_mod (s.val + 1) k r,
    Nat.add_mod ((s.val + 1) % r) k r, Nat.mod_mod]

theorem cycIdx_ne_self {r : ℕ} (s : Fin r) {j : ℕ} (hj0 : 0 < j) (hjr : j < r) :
    cycIdx s j ≠ s := by
  intro h
  have hval : (s.val + j) % r = s.val := by
    have h' := congrArg Fin.val h
    simpa [cycIdx] using h'
  have hmod : Nat.ModEq r s.val (s.val + j) := by
    show s.val % r = (s.val + j) % r
    rw [Nat.mod_eq_of_lt s.isLt, hval]
  have hdvd : r ∣ (s.val + j) - s.val := hmod.dvd'
  rw [Nat.add_sub_cancel_left] at hdvd
  exact absurd (Nat.le_of_dvd hj0 hdvd) (by omega)

theorem cycIdx_inj {r : ℕ} (s : Fin r) {i j : ℕ} (hi : i < r) (hj : j < r)
    (h : cycIdx s i = cycIdx s j) : i = j := by
  have hval : (s.val + i) % r = (s.val + j) % r := by
    have h' := congrArg Fin.val h
    simpa [cycIdx] using h'
  rcases lt_trichotomy i j with hlt | heq | hgt
  · exfalso
    have hmod : Nat.ModEq r (s.val + i) (s.val + j) := hval
    have hdvd : r ∣ (s.val + j) - (s.val + i) := hmod.dvd'
    have hpos : 0 < (s.val + j) - (s.val + i) := by omega
    have hlt' : (s.val + j) - (s.val + i) < r := by omega
    exact absurd (Nat.le_of_dvd hpos hdvd) (by omega)
  · exact heq
  · exfalso
    have hmod : Nat.ModEq r (s.val + j) (s.val + i) := hval.symm
    have hdvd : r ∣ (s.val + i) - (s.val + j) := hmod.dvd'
    have hpos : 0 < (s.val + i) - (s.val + j) := by omega
    have hlt' : (s.val + i) - (s.val + j) < r := by omega
    exact absurd (Nat.le_of_dvd hpos hdvd) (by omega)

/-- The vertex just after `x` never comes back to `x` before a full turn. -/
theorem cycleNext_idx_ne_self {r : ℕ} (x : Fin r) {j : ℕ} (hj : j + 1 < r) :
    cycIdx (cycleNext x) j ≠ x := by
  rw [cycIdx_cycleNext]
  exact cycIdx_ne_self x (by omega) (by omega)

/- ### Powers of `2` modulo `l`, and the power sequence -/

theorem zmod_two_ne_zero {l : ℕ} (hl : l.Prime) (hl3 : 3 < l) : (2 : ZMod l) ≠ 0 := by
  have : Fact l.Prime := ⟨hl⟩
  intro h
  have hdvd : l ∣ 2 := (CharP.cast_eq_zero_iff (ZMod l) l 2).mp h
  have h2 : l = 2 := (Nat.prime_dvd_prime_iff_eq hl Nat.prime_two).mp hdvd
  omega

theorem zmod_three_ne_zero {l : ℕ} (hl : l.Prime) (hl3 : 3 < l) : (3 : ZMod l) ≠ 0 := by
  have : Fact l.Prime := ⟨hl⟩
  intro h
  have hdvd : l ∣ 3 := (CharP.cast_eq_zero_iff (ZMod l) l 3).mp h
  have h3 : l = 3 := (Nat.prime_dvd_prime_iff_eq hl (by norm_num)).mp hdvd
  omega

/-- If `2` is a primitive root modulo `l`, its powers exhaust all nonzero residues. -/
theorem two_pow_surj {l : ℕ} (hl : l.Prime) (hl3 : 3 < l)
    (hprim : IsPrimitiveRoot (2 : ZMod l) (l - 1)) :
    ∀ u : ZMod l, u ≠ 0 → ∃ j : ℕ, j < l - 1 ∧ (2 : ZMod l) ^ j = u := by
  have : Fact l.Prime := ⟨hl⟩
  have : NeZero l := ⟨hl.ne_zero⟩
  have h2ne : (2 : ZMod l) ≠ 0 := zmod_two_ne_zero hl hl3
  intro u hu
  have hsub : (Finset.range (l - 1)).image (fun j => (2 : ZMod l) ^ j) ⊆
      Finset.univ.erase (0 : ZMod l) := by
    intro x hx
    simp only [Finset.mem_image, Finset.mem_range] at hx
    obtain ⟨j, hj, rfl⟩ := hx
    exact Finset.mem_erase.mpr ⟨pow_ne_zero j h2ne, Finset.mem_univ _⟩
  have hcard : ((Finset.range (l - 1)).image (fun j => (2 : ZMod l) ^ j)).card =
      (Finset.univ.erase (0 : ZMod l)).card := by
    rw [Finset.card_image_of_injOn hprim.injOn_pow, Finset.card_range,
      Finset.card_erase_of_mem (Finset.mem_univ (0 : ZMod l)), Finset.card_univ, ZMod.card]
  have heq := Finset.eq_of_subset_of_card_le hsub (le_of_eq hcard.symm)
  have hu' : u ∈ (Finset.range (l - 1)).image (fun j => (2 : ZMod l) ^ j) := by
    rw [heq]
    exact Finset.mem_erase.mpr ⟨hu, Finset.mem_univ _⟩
  simp only [Finset.mem_image, Finset.mem_range] at hu'
  obtain ⟨j, hj, hju⟩ := hu'
  exact ⟨j, hj, hju⟩

/-- Iterating a multiplicative step: `2 ^ k * v k = v 0`. -/
theorem run_pow {l : ℕ} (v : ℕ → ZMod l) (k : ℕ)
    (hstep : ∀ j < k, 2 * v (j + 1) = v j) : (2 : ZMod l) ^ k * v k = v 0 := by
  induction k with
  | zero => simp
  | succ n ih =>
    have h1 : (2 : ZMod l) ^ n * v n = v 0 :=
      ih (fun j hj => hstep j (Nat.lt_trans hj (Nat.lt_succ_self n)))
    have h2 : 2 * v (n + 1) = v n := hstep n (Nat.lt_succ_self n)
    rw [pow_succ, mul_assoc, h2]
    exact h1

/-- A neutral run of length `≥ l - 2` avoiding `1` consists entirely of zeros. -/
theorem zero_run {l : ℕ} (hl : l.Prime) (hl3 : 3 < l)
    (hprim : IsPrimitiveRoot (2 : ZMod l) (l - 1))
    (v : ℕ → ZMod l) (k : ℕ) (hk : l - 2 ≤ k)
    (hstep : ∀ j < k, 2 * v (j + 1) = v j)
    (hne1 : ∀ j ≤ k, v j ≠ 1) : ∀ j ≤ k, v j = 0 := by
  have : Fact l.Prime := ⟨hl⟩
  have h2ne : (2 : ZMod l) ≠ 0 := zmod_two_ne_zero hl hl3
  have hrun : ∀ m ≤ k, (2 : ZMod l) ^ m * v m = v 0 := by
    intro m hm
    exact run_pow v m (fun j hj => hstep j (lt_of_lt_of_le hj hm))
  by_cases h0 : v 0 = 0
  · intro j hj
    have h := hrun j hj
    rw [h0] at h
    exact (mul_eq_zero.mp h).resolve_left (pow_ne_zero j h2ne)
  · exfalso
    obtain ⟨j, hj, hju⟩ := two_pow_surj hl hl3 hprim (v 0) h0
    have hjle : j ≤ k := by omega
    refine hne1 j hjle ?_
    refine mul_left_cancel₀ (pow_ne_zero j h2ne) ?_
    rw [mul_one, hrun j hjle, hju]

/-- Since `2` has order `l - 1`, its `(l-1)/2`-th power is `-1`. -/
theorem two_half_pow {l : ℕ} (hl : l.Prime) (hl3 : 3 < l)
    (hprim : IsPrimitiveRoot (2 : ZMod l) (l - 1)) :
    (2 : ZMod l) ^ ((l - 1) / 2) = -1 := by
  have : Fact l.Prime := ⟨hl⟩
  obtain ⟨n, hn⟩ : ∃ n, l = 2 * n + 1 := hl.odd_of_ne_two (by omega)
  have hm : (l - 1) / 2 = n := by omega
  rw [hm]
  have hsq : ((2 : ZMod l) ^ n) ^ 2 = 1 := by
    rw [← pow_mul, show n * 2 = l - 1 by omega, hprim.pow_eq_one]
  have hne : (2 : ZMod l) ^ n ≠ 1 := by
    intro h
    have hdvd : orderOf (2 : ZMod l) ∣ n := orderOf_dvd_iff_pow_eq_one.mpr h
    have ho : l - 1 = orderOf (2 : ZMod l) := hprim.eq_orderOf
    rw [← ho] at hdvd
    have hle : l - 1 ≤ n := Nat.le_of_dvd (by omega) hdvd
    omega
  rcases sq_eq_one_iff.mp hsq with h | h
  · exact absurd h hne
  · exact h

/- ### The vertex values `y i = p i + 1` -/

/-- The recursion, transported to `ZMod l` and to the values `y i = p i + 1`. -/
theorem step_rel {r l : ℕ} (hl : l.Prime) (p c : Fin r → ℕ)
    (hrec : ∀ i, 2 * p (cycleNext i) + 1 = c i * p i) (i : Fin r) :
    (2 : ZMod l) * yseq (l := l) p (cycleNext i) + ((c i : ZMod l) - 1) =
      (c i : ZMod l) * yseq (l := l) p i := by
  have : Fact l.Prime := ⟨hl⟩
  have h := congrArg (fun n : ℕ => (n : ZMod l)) (hrec i)
  push_cast at h
  simp only [yseq]
  linear_combination h

/-- A neutral multiplier (`c i ≡ 1 mod l`) gives a purely multiplicative step. -/
theorem step_neutral {r l : ℕ} (hl : l.Prime) (p c : Fin r → ℕ)
    (hrec : ∀ i, 2 * p (cycleNext i) + 1 = c i * p i) (i : Fin r)
    (h : c i % l = 1) : (2 : ZMod l) * yseq (l := l) p (cycleNext i) = yseq (l := l) p i := by
  have : Fact l.Prime := ⟨hl⟩
  have hs := step_rel hl p c hrec i
  have hc : ((c i : ℕ) : ZMod l) = 1 := by
    have h' := ZMod.natCast_mod (c i) l
    rw [h] at h'
    simpa using h'.symm
  simpa [hc] using hs

/-- `y i = 1` is impossible: it would force `l ∣ p i`. -/
theorem y_ne_one {r l : ℕ} (hl : l.Prime) (p : Fin r → ℕ) (hp : ∀ i, (p i).Prime)
    (hlarge : ∀ i, l < p i) (i : Fin r) : yseq (l := l) p i ≠ (1 : ZMod l) := by
  have : Fact l.Prime := ⟨hl⟩
  intro h
  have hcast : ((p i : ℕ) : ZMod l) = 0 := by
    simp only [yseq] at h
    linear_combination h
  have hdvd : l ∣ p i := (CharP.cast_eq_zero_iff (ZMod l) l (p i)).mp hcast
  have hpeq : l = p i := (Nat.prime_dvd_prime_iff_eq hl (hp i)).mp hdvd
  have hgt := hlarge i
  omega

/-- A neutral run of length `≥ l - 2` starting at `s` is identically zero. -/
theorem gap_zero {r l : ℕ} (hl : l.Prime) (hl3 : 3 < l)
    (hprim : IsPrimitiveRoot (2 : ZMod l) (l - 1))
    (p c : Fin r → ℕ) (hp : ∀ i, (p i).Prime) (hlarge : ∀ i, l < p i)
    (hrec : ∀ i, 2 * p (cycleNext i) + 1 = c i * p i)
    (s : Fin r) (k : ℕ) (hk : l - 2 ≤ k)
    (hstep : ∀ j < k, c (cycIdx s j) % l = 1) :
    ∀ j ≤ k, yseq (l := l) p (cycIdx s j) = (0 : ZMod l) := by
  refine zero_run hl hl3 hprim (fun j => yseq (l := l) p (cycIdx s j)) k hk ?_
    (fun j _ => y_ne_one hl p hp hlarge _)
  intro j hj
  rw [cycIdx_succ]
  exact step_neutral hl p c hrec _ (hstep j hj)

/-- Casting a residue class into `ZMod l`. -/
theorem cast_mod {l : ℕ} (n k : ℕ) (h : n % l = k) : ((n : ℕ) : ZMod l) = k := by
  have h' := ZMod.natCast_mod n l
  rw [h] at h'
  simpa using h'.symm

/-- `(y + r) % r = y % r`. -/
theorem add_r_mod (y r : ℕ) : (y + r) % r = y % r := by
  simp

/-- `(A % r + k) % r = (A + k) % r`. -/
theorem mod_add_mod (A k r : ℕ) : (A % r + k) % r = (A + k) % r := by
  rw [Nat.add_mod A k r, Nat.add_mod (A % r) k r, Nat.mod_mod]

/-- The value of the `k`-th vertex after `s`, without any case analysis on
whether the first increment wraps around. -/
theorem cycIdx_cycleNext_val {r : ℕ} (s : Fin r) (k : ℕ) :
    (cycIdx (cycleNext s) k).val = (s.val + 1 + k) % r := by
  show ((s.val + 1) % r + k) % r = (s.val + 1 + k) % r
  rw [mod_add_mod, show s.val + 1 + k = (s.val + 1) + k by omega]

/-- For two distinct vertices there are gap lengths `g` (from `x+1` to `z`) and
`h` (from `z+1` to `x`) adding up to `r - 2`. -/
theorem exists_gap {r : ℕ} (x z : Fin r) (hne : x ≠ z) :
    ∃ g h : ℕ, g + h = r - 2 ∧ cycIdx (cycleNext x) g = z ∧ cycIdx (cycleNext z) h = x := by
  have hvalne : x.val ≠ z.val := fun h => hne (Fin.ext h)
  rcases lt_or_gt_of_ne hvalne with hlt | hgt
  · refine ⟨z.val - x.val - 1, r - z.val + x.val - 1, by omega, ?_, ?_⟩
    · apply Fin.ext
      rw [cycIdx_cycleNext_val, show x.val + 1 + (z.val - x.val - 1) = z.val by omega,
        Nat.mod_eq_of_lt z.isLt]
    · apply Fin.ext
      rw [cycIdx_cycleNext_val, show z.val + 1 + (r - z.val + x.val - 1) = x.val + r by omega,
        add_r_mod, Nat.mod_eq_of_lt x.isLt]
  · refine ⟨r - x.val + z.val - 1, x.val - z.val - 1, by omega, ?_, ?_⟩
    · apply Fin.ext
      rw [cycIdx_cycleNext_val, show x.val + 1 + (r - x.val + z.val - 1) = z.val + r by omega,
        add_r_mod, Nat.mod_eq_of_lt z.isLt]
    · apply Fin.ext
      rw [cycIdx_cycleNext_val, show z.val + 1 + (x.val - z.val - 1) = x.val by omega,
        Nat.mod_eq_of_lt x.isLt]

/- ### The two branch-2 lemmas -/

/-- **Branch 2, degenerate case.** The multiplier `9` at vertex `0` and `1` at
every other vertex is impossible. -/
theorem one_nine {r l : ℕ} (hl : l.Prime) (hl3 : 3 < l) (hr : 3 * l ≤ r)
    (hprim : IsPrimitiveRoot (2 : ZMod l) (l - 1))
    (p c : Fin r → ℕ) (hp : ∀ i, (p i).Prime) (hlarge : ∀ i, l < p i)
    (hrec : ∀ i, 2 * p (cycleNext i) + 1 = c i * p i)
    (h9 : c ⟨0, by omega⟩ % l = 9 % l)
    (h1 : ∀ i, i ≠ ⟨0, by omega⟩ → c i % l = 1) : False := by
  have : Fact l.Prime := ⟨hl⟩
  -- the cycle from the vertex `1` back to `0` has `r - 1 ≥ l - 2` neutral steps
  have hcyc : cycIdx (⟨1, by omega⟩ : Fin r) (r - 1) = ⟨0, by omega⟩ := by
    apply Fin.ext
    show (1 + (r - 1)) % r = 0
    rw [show 1 + (r - 1) = r by omega, Nat.mod_self]
  have hnext : cycleNext (⟨0, by omega⟩ : Fin r) = ⟨1, by omega⟩ := by
    apply Fin.ext
    show (0 + 1) % r = 1
    rw [Nat.zero_add, Nat.mod_eq_of_lt (by omega)]
  have hstep : ∀ j < r - 1, c (cycIdx (⟨1, by omega⟩ : Fin r) j) % l = 1 := by
    intro j hj
    refine h1 _ ?_
    intro hcontra
    have hv : (cycIdx (⟨1, by omega⟩ : Fin r) j).val = 1 + j := by
      show (1 + j) % r = 1 + j
      rw [Nat.mod_eq_of_lt (by omega)]
    have h0 : (cycIdx (⟨1, by omega⟩ : Fin r) j).val = 0 := by rw [hcontra]
    omega
  have hz := gap_zero hl hl3 hprim p c hp hlarge hrec (⟨1, by omega⟩ : Fin r) (r - 1)
    (by omega) hstep
  have hy0 : yseq (l := l) p (⟨0, by omega⟩ : Fin r) = 0 := by
    have h := hz (r - 1) (le_refl _)
    rwa [hcyc] at h
  have hy1 : yseq (l := l) p (⟨1, by omega⟩ : Fin r) = 0 := by
    have h := hz 0 (Nat.zero_le _)
    simpa using h
  -- the exceptional relation at `0` becomes `8 = 0` in `ZMod l`
  have hrel := step_rel hl p c hrec (⟨0, by omega⟩ : Fin r)
  have hc0 : ((c ⟨0, by omega⟩ : ℕ) : ZMod l) = 9 := CountTwo.cast_mod' _ _ h9
  rw [hnext, hy1, hy0, mul_zero, hc0] at hrel
  have h8 : ((8 : ℕ) : ZMod l) = 0 := by
    have h := hrel
    rw [mul_zero, zero_add] at h
    push_cast
    linear_combination h
  have hdvd : l ∣ 8 := (CharP.cast_eq_zero_iff (ZMod l) l 8).mp h8
  have hdvd2 : l ∣ 2 ^ 3 := by
    rw [show (2 : ℕ) ^ 3 = 8 by norm_num]
    exact hdvd
  have h2 : l = 2 := (Nat.prime_dvd_prime_iff_eq hl Nat.prime_two).mp (hl.dvd_of_dvd_pow hdvd2)
  omega

/-- Auxiliary core of the distinct-vertices case: if the run from `z+1` back to
`x` is neutral and has length `≥ l - 2`, then `2^(g+1) = -3` where `g` is the
length of the other (neutral) run, hence `g + 1 = d`, contradicting `g + 1 < d`. -/
theorem distinct_core {r l : ℕ} (hl : l.Prime) (hl3 : 3 < l)
    (hprim : IsPrimitiveRoot (2 : ZMod l) (l - 1))
    (p c : Fin r → ℕ) (hp : ∀ i, (p i).Prime) (hlarge : ∀ i, l < p i)
    (hrec : ∀ i, 2 * p (cycleNext i) + 1 = c i * p i)
    (x z : Fin r) (hx : c x % l = 3 % l) (hz : c z % l = 3 % l)
    (d : ℕ) (hd1 : (l - 1) / 2 < d) (hd2 : d < l - 1) (hd3 : (2 : ZMod l) ^ d = -3)
    (g h : ℕ) (hgapH : cycIdx (cycleNext z) h = x) (hH : l - 2 ≤ h)
    (hstepH : ∀ j < h, c (cycIdx (cycleNext z) j) % l = 1)
    (hgapG : cycIdx (cycleNext x) g = z)
    (hstepG : ∀ j < g, c (cycIdx (cycleNext x) j) % l = 1) : False := by
  have : Fact l.Prime := ⟨hl⟩
  have h2ne : (2 : ZMod l) ≠ 0 := zmod_two_ne_zero hl hl3
  have h3ne : (3 : ZMod l) ≠ 0 := zmod_three_ne_zero hl hl3
  -- the `h`-run is neutral and long, so it is identically zero
  have hZH := gap_zero hl hl3 hprim p c hp hlarge hrec (cycleNext z) h hH hstepH
  have hyz1 : yseq (l := l) p (cycleNext z) = 0 := by
    have h := hZH 0 (Nat.zero_le h)
    simpa using h
  have hyx : yseq (l := l) p x = 0 := by
    have h := hZH h (le_refl h)
    rw [hgapH] at h
    exact h
  -- the step at `x` gives `y (x+1) = -1`
  have h3x : ((c x : ℕ) : ZMod l) = 3 := CountTwo.cast_mod' _ _ hx
  have hrelx := step_rel hl p c hrec x
  rw [h3x, hyx, mul_zero] at hrelx
  have hynextx : yseq (l := l) p (cycleNext x) = -1 := by
    refine mul_left_cancel₀ h2ne ?_
    rw [mul_neg, mul_one]
    linear_combination hrelx
  -- the step at `z` gives `3 * y z = 2`
  have h3z : ((c z : ℕ) : ZMod l) = 3 := CountTwo.cast_mod' _ _ hz
  have hrelz := step_rel hl p c hrec z
  rw [h3z, hyz1, mul_zero] at hrelz
  have h3yz : (3 : ZMod l) * yseq (l := l) p z = 2 := by
    linear_combination hrelz.symm
  have hyz : yseq (l := l) p z = 2 * (3 : ZMod l)⁻¹ := by
    calc yseq (l := l) p z
        = (3 : ZMod l)⁻¹ * ((3 : ZMod l) * yseq (l := l) p z) := by
          rw [← mul_assoc, inv_mul_cancel₀ h3ne, one_mul]
      _ = (3 : ZMod l)⁻¹ * 2 := by rw [h3yz]
      _ = 2 * (3 : ZMod l)⁻¹ := by ring
  -- running the neutral steps from `x+1` to `z`
  have hrunG := run_pow (fun j => yseq (l := l) p (cycIdx (cycleNext x) j)) g (fun j hj => by
    rw [cycIdx_succ]
    exact step_neutral hl p c hrec _ (hstepG j hj))
  rw [hgapG, hyz, cycIdx_zero, hynextx] at hrunG
  -- hence `2^(g+1) = -3`
  have hpow : (2 : ZMod l) ^ (g + 1) = -3 := by
    have h1 : (2 : ZMod l) ^ (g + 1) * (3 : ZMod l)⁻¹ = -1 := by
      calc (2 : ZMod l) ^ (g + 1) * (3 : ZMod l)⁻¹
          = (2 : ZMod l) ^ g * 2 * (3 : ZMod l)⁻¹ := by rw [pow_succ]
        _ = (2 : ZMod l) ^ g * (2 * (3 : ZMod l)⁻¹) := by ring
        _ = -1 := hrunG
    calc (2 : ZMod l) ^ (g + 1)
        = (2 : ZMod l) ^ (g + 1) * (3 : ZMod l)⁻¹ * 3 := by
          rw [mul_assoc, inv_mul_cancel₀ h3ne, mul_one]
      _ = -1 * 3 := by rw [h1]
      _ = -3 := by ring
  -- the `g`-run must be shorter than `(l-1)/2`, because `2^((l-1)/2) = -1`
  have hg_lt : g < (l - 1) / 2 := by
    by_contra hcon
    have hcon' : (l - 1) / 2 ≤ g := by omega
    have hrunM := run_pow (fun j => yseq (l := l) p (cycIdx (cycleNext x) j)) ((l - 1) / 2)
      (fun j hj => by
        rw [cycIdx_succ]
        exact step_neutral hl p c hrec _ (hstepG j (lt_of_lt_of_le hj hcon')))
    rw [cycIdx_zero, hynextx, two_half_pow hl hl3 hprim] at hrunM
    have h1 : yseq (l := l) p (cycIdx (cycleNext x) ((l - 1) / 2)) = 1 := by
      linear_combination -hrunM
    exact y_ne_one hl p hp hlarge _ h1
  -- but then `g + 1 < d` while `2^(g+1) = 2^d = -3` forces `g + 1 = d`
  have hlt1 : g + 1 < d := by omega
  have hlt2 : g + 1 < l - 1 := by omega
  have heq : g + 1 = d := hprim.pow_inj hlt2 hd2 (by rw [hpow, hd3])
  omega

/-- **Branch 2, distinct vertices.** The multiplier `3` at two distinct vertices
`a ≠ b` and `1` at every other vertex is impossible. -/
theorem two_threes {r l : ℕ} (hl : l.Prime) (hl3 : 3 < l) (hr : 3 * l ≤ r)
    (hprim : IsPrimitiveRoot (2 : ZMod l) (l - 1))
    (hd : ∃ d : ℕ, (l - 1) / 2 < d ∧ d < l - 1 ∧ (2 : ZMod l) ^ d = -3)
    (p c : Fin r → ℕ) (hp : ∀ i, (p i).Prime) (hlarge : ∀ i, l < p i)
    (hrec : ∀ i, 2 * p (cycleNext i) + 1 = c i * p i)
    (a b : Fin r) (hab : a ≠ b) (h3a : c a % l = 3 % l) (h3b : c b % l = 3 % l)
    (h1 : ∀ i, i ≠ a → i ≠ b → c i % l = 1) : False := by
  obtain ⟨d, hd1, hd2, hd3⟩ := hd
  obtain ⟨g, h, hsum, hgapG, hgapH⟩ := exists_gap a b hab
  -- every vertex strictly between `a+1` and `b` (the `g`-gap) is neutral
  have hstepG : ∀ j < g, c (cycIdx (cycleNext a) j) % l = 1 := by
    intro j hj
    refine h1 _ ?_ ?_
    · exact cycleNext_idx_ne_self a (by omega)
    · intro hcontra
      have hjr : j < r := by omega
      have hgr : g < r := by omega
      have := cycIdx_inj (cycleNext a) hjr hgr (by rw [hcontra, hgapG])
      omega
  -- every vertex strictly between `b+1` and `a` (the `h`-gap) is neutral
  have hstepH : ∀ j < h, c (cycIdx (cycleNext b) j) % l = 1 := by
    intro j hj
    refine h1 _ ?_ ?_
    · intro hcontra
      have hjr : j < r := by omega
      have hhr : h < r := by omega
      have := cycIdx_inj (cycleNext b) hjr hhr (by rw [hcontra, hgapH])
      omega
    · exact cycleNext_idx_ne_self b (by omega)
  -- the two gaps add up to `r - 2 ≥ 3l - 2`, so one of them is `≥ l - 2`
  by_cases hlong : l - 2 ≤ h
  · exact distinct_core hl hl3 hprim p c hp hlarge hrec a b h3a h3b d hd1 hd2 hd3
      g h hgapH hlong hstepH hgapG hstepG
  · have hlong : l - 2 ≤ g := by omega
    exact distinct_core hl hl3 hprim p c hp hlarge hrec b a h3b h3a d hd1 hd2 hd3
      h g hgapG hlong hstepG hgapH hstepH

end NeutralArcs

namespace RotateCycle

open Function

/-- Cyclic successor on `Fin r`, defined also for the empty domain. -/
def cycleNext {r : ℕ} (i : Fin r) : Fin r :=
  ⟨(i.val + 1) % r, Nat.mod_lt _ (by have hi := i.isLt; omega)⟩

/-- The explicit modular successor agrees with addition in `Fin r`. -/
theorem cycleNext_eq_add_one {r : ℕ} [NeZero r] (i : Fin r) :
    cycleNext i = i + 1 := by
  apply Fin.ext
  simp [cycleNext, Fin.val_add, Nat.add_mod]

/-- Moving the origin of a finite cycle commutes with cyclic successor. -/
theorem cycleNext_add {r : ℕ} [NeZero r] (i s : Fin r) :
    cycleNext i + s = cycleNext (i + s) := by
  simp only [cycleNext_eq_add_one]
  abel

/-- **The rotation lemma.**  If the multiplier `c` is `9` modulo `l` at a single
position `i0` and `1` modulo `l` everywhere else, then the cyclic rotation by `i0`
puts the `9` at position `0`, keeps the exact recurrence `2 p (next ·) + 1 = c · p`,
and preserves primality and any lower bound on the tokens. -/
theorem rotate_nine {r : ℕ} [NeZero r] (p c : Fin r → ℕ) (l : ℕ) (i0 : Fin r)
    (hrec : ∀ i, 2 * p (cycleNext i) + 1 = c i * p i)
    (h9 : c i0 % l = 9 % l)
    (h1 : ∀ i, i ≠ i0 → c i % l = 1)
    (hprime : ∀ i, (p i).Prime)
    (hbig : ∀ i, l < p i) :
    ∃ p' c' : Fin r → ℕ,
      (∀ i, 2 * p' (cycleNext i) + 1 = c' i * p' i) ∧
      c' 0 % l = 9 % l ∧
      (∀ i, i ≠ 0 → c' i % l = 1) ∧
      (∀ i, (p' i).Prime) ∧
      (∀ i, l < p' i) := by
  refine ⟨fun i => p (i + i0), fun i => c (i + i0), ?_, ?_, ?_, ?_, ?_⟩
  · intro i
    have h := hrec (i + i0)
    rw [← cycleNext_add] at h
    exact h
  · simpa using h9
  · intro i hi
    exact h1 _ (by
      intro h
      have h' : i + i0 = 0 + i0 := by rw [h]; simp
      exact hi (add_right_cancel h'))
  · intro i
    exact hprime (i + i0)
  · intro i
    exact hbig (i + i0)

end RotateCycle

namespace MultiplierResidue

open Finset

theorem cast_factorization_three {l r : ℕ}
    (hF2 : ∀ q : ℕ, q.Prime → q ∣ 2 ^ r + 1 → q ≠ 3 → ((q : ℕ) : ZMod l) = 1)
    (d : ℕ) (hdpos : 0 < d) (hdvd : d ∣ 2 ^ r + 1) :
    ((d : ℕ) : ZMod l) = (3 : ZMod l) ^ (d.factorization 3) := by
  have hne : d ≠ 0 := hdpos.ne'
  have hcast : ((∏ p ∈ d.primeFactors, p ^ d.factorization p : ℕ) : ZMod l)
      = ∏ p ∈ d.primeFactors, (p : ZMod l) ^ (d.factorization p) := by
    push_cast
    rfl
  calc ((d : ℕ) : ZMod l)
      = ((∏ p ∈ d.primeFactors, p ^ d.factorization p : ℕ) : ZMod l) := by
        conv_lhs => rw [Nat.prod_primeFactors_pow_factorization hne]
    _ = ∏ p ∈ d.primeFactors, (p : ZMod l) ^ (d.factorization p) := hcast
    _ = ∏ p ∈ d.primeFactors,
          (if 3 = p then (3 : ZMod l) ^ (d.factorization 3) else 1) := by
        refine Finset.prod_congr rfl ?_
        intro p hp
        have hpp : p.Prime := Nat.prime_of_mem_primeFactors hp
        have hpd : p ∣ d := Nat.dvd_of_mem_primeFactors hp
        by_cases h3 : p = 3
        · subst h3
          simp
        · have hq : (p : ZMod l) = 1 := hF2 p hpp (hpd.trans hdvd) h3
          rw [hq, one_pow]
          simp only [if_neg (fun h : 3 = p => h3 h.symm)]
    _ = (3 : ZMod l) ^ (d.factorization 3) := by
        rw [Finset.prod_ite_eq]
        by_cases hmem : 3 ∈ d.primeFactors
        · rw [if_pos hmem]
        · rw [if_neg hmem]
          have hzero : d.factorization 3 = 0 := by
            rw [Nat.factorization_eq_zero_of_not_dvd]
            intro h3d
            exact hmem ((Nat.mem_primeFactors).mpr
              ⟨Nat.prime_three, h3d, hne⟩)
          rw [hzero, pow_zero]

end MultiplierResidue

namespace TwoExceptions

theorem eliminate {r l : ℕ} [NeZero r] (hl : l.Prime) (hl3 : 3 < l) (hr : 3 * l ≤ r)
    (hprim : IsPrimitiveRoot (2 : ZMod l) (l - 1))
    (hd : ∃ d : ℕ, (l - 1) / 2 < d ∧ d < l - 1 ∧ (2 : ZMod l) ^ d = -3)
    (p c : Fin r → ℕ) (hp : ∀ i, (p i).Prime) (hlarge : ∀ i, l < p i)
    (hrec : ∀ i, 2 * p (PrimeCycle.cycleNext i) + 1 = c i * p i)
    (hprod : (∏ i, c i) = 2 ^ r + 1)
    (hval : (2 ^ r + 1 : ℕ).factorization 3 = 2)
    (hcast : ∀ i, ((c i : ℕ) : ZMod l) = (3 : ZMod l) ^ ((c i).factorization 3)) : False := by
  classical
  have hl1 : 1 < l := by have := hl.two_le; omega
  -- every multiplier is positive, hence nonzero
  have hprodpos : 0 < ∏ i, c i := by rw [hprod]; positivity
  have hcpos : ∀ i, 0 < c i := fun i =>
    Nat.pos_of_dvd_of_pos (Finset.dvd_prod_of_mem c (Finset.mem_univ i)) hprodpos
  have hv3 : (∏ i, c i).factorization 3 = 2 := by rw [hprod, hval]
  have hsum : ∑ i, (c i).factorization 3 = 2 := by
    rw [← hv3, Nat.factorization_prod_apply (p := 3) (S := Finset.univ) (g := c)
      (fun i _ => (hcpos i).ne')]
  rcases CountTwo.sum_two_dichotomy (fun i => (c i).factorization 3) hsum with
      ⟨i0, hi0, hrest⟩ | ⟨i, j, hij, hi1, hj1, hrest⟩
  · -- Case A: a single `9 = 3^2`, `1 = 3^0` elsewhere
    have h9mod : c i0 % l = 9 % l := by
      refine (ZMod.natCast_eq_natCast_iff' (c i0) 9 l).mp ?_
      rw [hcast i0, hi0]
      norm_num
    have h1 : ∀ k, k ≠ i0 → c k % l = 1 := by
      intro k hk
      have h : ((c k : ℕ) : ZMod l) = ((1 : ℕ) : ZMod l) := by
        rw [hcast k, hrest k hk]
        norm_num
      have hmod := (ZMod.natCast_eq_natCast_iff' (c k) 1 l).mp h
      rwa [Nat.mod_eq_of_lt hl1] at hmod
    obtain ⟨p', c', hrec', h9', h1', hp', hbig'⟩ :=
      RotateCycle.rotate_nine p c l i0 hrec h9mod h1 hp hlarge
    exact NeutralArcs.one_nine hl hl3 hr hprim p' c' hp' hbig' hrec' h9' h1'
  · -- Case B: two `3`s and `1` elsewhere
    have h3i : c i % l = 3 % l := by
      refine (ZMod.natCast_eq_natCast_iff' (c i) 3 l).mp ?_
      rw [hcast i, hi1]
      norm_num
    have h3j : c j % l = 3 % l := by
      refine (ZMod.natCast_eq_natCast_iff' (c j) 3 l).mp ?_
      rw [hcast j, hj1]
      norm_num
    have h1 : ∀ k, k ≠ i → k ≠ j → c k % l = 1 := by
      intro k hki hkj
      have h : ((c k : ℕ) : ZMod l) = ((1 : ℕ) : ZMod l) := by
        rw [hcast k, hrest k hki hkj]
        norm_num
      have hmod := (ZMod.natCast_eq_natCast_iff' (c k) 1 l).mp h
      rwa [Nat.mod_eq_of_lt hl1] at hmod
    exact NeutralArcs.two_threes hl hl3 hr hprim hd p c hp hlarge hrec i j hij h3i h3j h1

end TwoExceptions

theorem OMA.solution : OMA.R_OeisA245211_conjecture_R2_H3_R1_H2_R1_H2_R1_H2_R1_H4_R3_H3_R2_H3_R1_H2_R1_H1_R1.H1 := by
  intro n hn h ha
  obtain ⟨l, a, hl, hl3, ha0, hcard, hprim, hd⟩ := h
  set r : ℕ := n.primeFactors.card with hrdef
  have hr : r = 3 * l ^ a := hcard
  have hrge : 3 * l ≤ r := by
    rw [hr]
    exact Nat.mul_le_mul_left 3 (Nat.le_self_pow ha0.ne' l)
  have hval : (2 ^ r + 1 : ℕ).factorization 3 = 2 := by
    rw [hr]
    exact PrimePowerArc.valuation hl hl3
  have hr3 : 3 ≤ r := by omega
  have : NeZero r := ⟨by omega⟩
  obtain ⟨p, c, hp2, hrec, hprod⟩ := PrimeCycle.squarefree_cycle' hn ha hrdef.symm hr3
  have hlarge : ∀ i, l < p i := by
    intro i
    have h1 : l ≤ 2 ^ (r - 1) := by
      have hle : l ≤ r - 1 := by omega
      calc l ≤ 2 ^ l := le_of_lt l.lt_two_pow_self
        _ ≤ 2 ^ (r - 1) := Nat.pow_le_pow_right (by norm_num) hle
    exact lt_of_le_of_lt h1 (hp2 i).2
  have hF2 : ∀ q : ℕ, q.Prime → q ∣ 2 ^ r + 1 → q ≠ 3 → ((q : ℕ) : ZMod l) = 1 := by
    intro q hq hdvd hq3
    have hdiv : l ∣ q - 1 := by
      rw [hr] at hdvd
      exact PrimePowerArc.other_factor hl hl3 hq hdvd hq3
    obtain ⟨k, hk⟩ := hdiv
    have hk' : q - 1 = k * l := by rw [hk, Nat.mul_comm]
    have hq1 : 1 ≤ q := hq.one_le
    have hq' : q = k * l + 1 := by omega
    have hqcast : ((q : ℕ) : ZMod l) = ((k * l + 1 : ℕ) : ZMod l) := by rw [hq']
    rw [hqcast, Nat.cast_add, Nat.cast_mul, Nat.cast_one, ZMod.natCast_self]
    ring
  have hcpos : ∀ i, 0 < c i := by
    have hprodpos : 0 < ∏ i, c i := by rw [hprod]; positivity
    intro i
    exact Nat.pos_of_dvd_of_pos (Finset.dvd_prod_of_mem c (Finset.mem_univ i)) hprodpos
  have hcdvd : ∀ i, c i ∣ 2 ^ r + 1 := by
    intro i
    have h : c i ∣ ∏ j, c j := Finset.dvd_prod_of_mem c (Finset.mem_univ i)
    rw [hprod] at h
    exact h
  have hcast : ∀ i, ((c i : ℕ) : ZMod l) = (3 : ZMod l) ^ ((c i).factorization 3) :=
    fun i => MultiplierResidue.cast_factorization_three hF2 (c i) (hcpos i) (hcdvd i)
  exact TwoExceptions.eliminate hl hl3 hrge hprim hd p c (fun i => (hp2 i).1) hlarge hrec hprod hval hcast
