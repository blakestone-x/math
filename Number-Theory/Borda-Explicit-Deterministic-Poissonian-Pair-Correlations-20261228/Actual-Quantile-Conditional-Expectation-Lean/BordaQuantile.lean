import Mathlib.Data.Rat.Defs
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Tactic
open scoped BigOperators
namespace BordaQuantile

abbrev Bins := ℕ → Finset ℕ

def Legal (B : Bins) (p : List ℕ) : Prop :=
  ∀ i : Fin p.length, p.get i ∈ B i.val

def avg (S : Finset ℕ) (f : ℕ → ℚ) : ℚ :=
  (∑ x ∈ S, f x) / S.card

def extendExpect (B : Bins) (f : List ℕ → ℚ) : ℕ → List ℕ → ℚ
  | 0, p => f p
  | k+1, p => avg (B p.length) (fun x => extendExpect B f k (p ++ [x]))

def condExpect (B : Bins) (N : ℕ) (f : List ℕ → ℚ) (p : List ℕ) : ℚ :=
  extendExpect B (fun q => f (q.take N)) (N - p.length) p

theorem avg_nonneg {S : Finset ℕ} {f : ℕ → ℚ} (h : ∀ x ∈ S, 0 ≤ f x) :
    0 ≤ avg S f := by
  unfold avg
  exact div_nonneg (Finset.sum_nonneg h) (by positivity)

theorem avg_const (S : Finset ℕ) (hS : S.Nonempty) (a : ℚ) :
    avg S (fun _ => a) = a := by
  unfold avg
  rw [Finset.sum_const, nsmul_eq_mul]
  have hs : (S.card : ℚ) ≠ 0 := by exact_mod_cast hS.card_ne_zero
  field_simp

theorem avg_add (S : Finset ℕ) (f g : ℕ → ℚ) :
    avg S (fun x => f x + g x) = avg S f + avg S g := by
  simp [avg, Finset.sum_add_distrib, add_div]

theorem extendExpect_nonneg (B : Bins) (f : List ℕ → ℚ) (hf : ∀ p, 0 ≤ f p)
    (k : ℕ) (p : List ℕ) : 0 ≤ extendExpect B f k p := by
  induction k generalizing p with
  | zero => exact hf p
  | succ k ih =>
    apply avg_nonneg
    intro x hx
    exact ih _

theorem condExpect_nonneg (B : Bins) (N : ℕ) (f : List ℕ → ℚ)
    (hf : ∀ p, 0 ≤ f p) (p : List ℕ) : 0 ≤ condExpect B N f p :=
  extendExpect_nonneg B _ (fun _ => hf _) _ _

theorem condExpect_tower (B : Bins) (hB : ∀ i, (B i).Nonempty)
    (N : ℕ) (f : List ℕ → ℚ) (p : List ℕ) :
    condExpect B N f p = avg (B p.length) (fun x => condExpect B N f (p ++ [x])) := by
  by_cases h : p.length < N
  · have he : N - p.length = (N - (p.length + 1)) + 1 := by omega
    unfold condExpect
    rw [he, extendExpect]
    simp
  · have hN : N ≤ p.length := by omega
    have hzero : N - p.length = 0 := by omega
    unfold condExpect
    rw [hzero, extendExpect]
    have hj : ∀ x : ℕ, N - (p ++ [x]).length = 0 := by intro x; simp; omega
    have ht : ∀ x : ℕ, (p ++ [x]).take N = p.take N := by
      intro x
      rw [List.take_append_of_le_length hN]
    simp_rw [hj, extendExpect, ht]
    rw [avg_const _ (hB _)]

theorem avg_sum {ι : Type*} (S : Finset ℕ) (T : Finset ι)
    (f : ι → ℕ → ℚ) :
    avg S (fun x => ∑ i ∈ T, f i x) = ∑ i ∈ T, avg S (f i) := by
  classical
  induction T using Finset.induction_on with
  | empty => simp [avg]
  | @insert i T hi ih =>
      simp only [Finset.sum_insert hi]
      rw [avg_add, ih]

theorem avg_lower {S : Finset ℕ} (hS : S.Nonempty) (f : ℕ → ℚ)
    (a : ℚ) (h : ∀ x ∈ S, a ≤ f x) : a ≤ avg S f := by
  unfold avg
  have hs : 0 < (S.card : ℚ) := by exact_mod_cast hS.card_pos
  apply (le_div_iff₀ hs).2
  calc
    a * (S.card : ℚ) = ∑ x ∈ S, a := by rw [Finset.sum_const, nsmul_eq_mul, mul_comm]
    _ ≤ ∑ x ∈ S, f x := Finset.sum_le_sum h

def minSet (S : Finset ℕ) (f : ℕ → ℚ) : Finset ℕ :=
  S.filter (fun x => ∀ y ∈ S, f x ≤ f y)

theorem minSet_nonempty (S : Finset ℕ) (hS : S.Nonempty) (f : ℕ → ℚ) :
    (minSet S f).Nonempty := by
  obtain ⟨x,hx,hmin⟩ := S.exists_min_image f hS
  exact ⟨x, Finset.mem_filter.mpr ⟨hx,hmin⟩⟩

def leastMin (S : Finset ℕ) (hS : S.Nonempty) (f : ℕ → ℚ) : ℕ :=
  (minSet S f).min' (minSet_nonempty S hS f)

theorem leastMin_mem (S : Finset ℕ) (hS : S.Nonempty) (f : ℕ → ℚ) :
    leastMin S hS f ∈ minSet S f := Finset.min'_mem _ _

theorem leastMin_spec (S : Finset ℕ) (hS : S.Nonempty) (f : ℕ → ℚ) :
    leastMin S hS f ∈ S ∧ ∀ y ∈ S, f (leastMin S hS f) ≤ f y :=
  Finset.mem_filter.mp (leastMin_mem S hS f)

theorem leastMin_le_avg (S : Finset ℕ) (hS : S.Nonempty) (f : ℕ → ℚ) :
    f (leastMin S hS f) ≤ avg S f :=
  avg_lower hS f _ (leastMin_spec S hS f).2

theorem leastMin_tie (S : Finset ℕ) (hS : S.Nonempty) (f : ℕ → ℚ)
    (x : ℕ) (hx : x ∈ S) (he : f x = f (leastMin S hS f)) :
    leastMin S hS f ≤ x := by
  apply Finset.min'_le
  exact Finset.mem_filter.mpr ⟨hx, fun y hy => he ▸ (leastMin_spec S hS f).2 y hy⟩

-- The graph is indexed by its finite horizon and a finite test index.
-- Adjacency is an actual decidable relation on integer positions.
structure Family where
  tests : ℕ → Finset ℕ
  edge : ℕ → ℕ → ℕ → ℕ → Bool

def pairCount (G : Family) (N g : ℕ) (p : List ℕ) : ℚ :=
  ∑ i ∈ Finset.range N, ∑ j ∈ Finset.range N,
    if i < j ∧ G.edge N g p[i]! p[j]! = true then 1 else 0

def mean (B : Bins) (G : Family) (N g : ℕ) : ℚ :=
  condExpect B N (pairCount G N g) []

def test (B : Bins) (G : Family) (scale : ℕ → ℚ) (m N g : ℕ)
    (p : List ℕ) : ℚ :=
  ((pairCount G N g p - mean B G N g) / scale N) ^ (2*m)

theorem test_nonneg (B : Bins) (G : Family) (scale : ℕ → ℚ)
    (m N g : ℕ) (p : List ℕ) : 0 ≤ test B G scale m N g p := by
  unfold test
  rw [pow_mul]
  positivity

def term (B : Bins) (G : Family) (scale : ℕ → ℚ) (m N : ℕ)
    (p : List ℕ) : ℚ :=
  ∑ g ∈ G.tests N, condExpect B N (test B G scale m N g) p

def truncated (B : Bins) (G : Family) (scale : ℕ → ℚ) (m H : ℕ)
    (p : List ℕ) : ℚ :=
  ∑ N ∈ Finset.range (H+1), term B G scale m N p

theorem term_nonneg (B : Bins) (G : Family) (scale : ℕ → ℚ)
    (m N : ℕ) (p : List ℕ) : 0 ≤ term B G scale m N p :=
  Finset.sum_nonneg (fun g _ => condExpect_nonneg B N _ (test_nonneg B G scale m N g) p)

theorem truncated_nonneg (B : Bins) (G : Family) (scale : ℕ → ℚ)
    (m H : ℕ) (p : List ℕ) : 0 ≤ truncated B G scale m H p :=
  Finset.sum_nonneg (fun N _ => term_nonneg B G scale m N p)

theorem term_tower (B : Bins) (hB : ∀ i, (B i).Nonempty) (G : Family)
    (scale : ℕ → ℚ) (m N : ℕ) (p : List ℕ) :
    term B G scale m N p =
    avg (B p.length) (fun x => term B G scale m N (p ++ [x])) := by
  unfold term
  rw [avg_sum]
  apply Finset.sum_congr rfl
  intro g hg
  exact condExpect_tower B hB N _ p

theorem truncated_tower (B : Bins) (hB : ∀ i, (B i).Nonempty) (G : Family)
    (scale : ℕ → ℚ) (m H : ℕ) (p : List ℕ) :
    truncated B G scale m H p =
    avg (B p.length) (fun x => truncated B G scale m H (p ++ [x])) := by
  unfold truncated
  rw [avg_sum]
  apply Finset.sum_congr rfl
  intro N hN
  exact term_tower B hB G scale m N p

theorem truncated_mono (B : Bins) (G : Family) (scale : ℕ → ℚ)
    (m : ℕ) (p : List ℕ) {H K : ℕ} (h : H ≤ K) :
    truncated B G scale m H p ≤ truncated B G scale m K p := by
  apply Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_mono (by omega))
  intro N hN hnot
  exact term_nonneg B G scale m N p

def next (B : Bins) (hB : ∀ i, (B i).Nonempty) (G : Family)
    (scale : ℕ → ℚ) (m H : ℕ) (p : List ℕ) : ℕ :=
  leastMin (B p.length) (hB p.length)
    (fun x => truncated B G scale m H (p ++ [x]))

theorem next_mem (B : Bins) (hB : ∀ i, (B i).Nonempty) (G : Family)
    (scale : ℕ → ℚ) (m H : ℕ) (p : List ℕ) :
    next B hB G scale m H p ∈ B p.length :=
  (leastMin_spec _ _ _).1

theorem next_bound (B : Bins) (hB : ∀ i, (B i).Nonempty) (G : Family)
    (scale : ℕ → ℚ) (m H : ℕ) (p : List ℕ) :
    truncated B G scale m H (p ++ [next B hB G scale m H p]) ≤
      truncated B G scale m H p := by
  rw [truncated_tower B hB G scale m H p]
  exact leastMin_le_avg _ _ _


theorem legal_nil (B : Bins) : Legal B [] := by
  intro i
  exact Fin.elim0 i

theorem legal_append (B : Bins) (p : List ℕ) (hp : Legal B p)
    (x : ℕ) (hx : x ∈ B p.length) : Legal B (p ++ [x]) := by
  intro i
  by_cases hi : i.val < p.length
  · have he := hp ⟨i.val,hi⟩
    simpa [List.get_eq_getElem, List.getElem_append_left hi] using he
  · have hv : i.val = p.length := by have := i.isLt; simp at this; omega
    simpa [List.get_eq_getElem, List.getElem_append_right (by omega : p.length ≤ i.val), hv] using hx

def prefixes (B : Bins) (hB : ∀ i, (B i).Nonempty) (G : Family)
    (scale : ℕ → ℚ) (m : ℕ) (H : ℕ → ℕ) : ℕ → List ℕ
  | 0 => []
  | n+1 =>
    let p := prefixes B hB G scale m H n
    p ++ [next B hB G scale m (H (n+1)) p]

theorem prefixes_length (B : Bins) (hB : ∀ i, (B i).Nonempty) (G : Family)
    (scale : ℕ → ℚ) (m : ℕ) (H : ℕ → ℕ) (n : ℕ) :
    (prefixes B hB G scale m H n).length = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [prefixes, ih]

theorem prefixes_legal (B : Bins) (hB : ∀ i, (B i).Nonempty) (G : Family)
    (scale : ℕ → ℚ) (m : ℕ) (H : ℕ → ℕ) (n : ℕ) :
    Legal B (prefixes B hB G scale m H n) := by
  induction n with
  | zero => exact legal_nil B
  | succ n ih =>
    unfold prefixes
    exact legal_append B _ ih _ (next_mem _ _ _ _ _ _ _)

def output (B : Bins) (hB : ∀ i, (B i).Nonempty) (G : Family)
    (scale : ℕ → ℚ) (m : ℕ) (H : ℕ → ℕ) (n : ℕ) : ℕ :=
  next B hB G scale m (H (n+1)) (prefixes B hB G scale m H n)

theorem output_mem (B : Bins) (hB : ∀ i, (B i).Nonempty) (G : Family)
    (scale : ℕ → ℚ) (m : ℕ) (H : ℕ → ℕ) (n : ℕ) :
    output B hB G scale m H n ∈ B n := by
  have he := next_mem B hB G scale m (H (n+1)) (prefixes B hB G scale m H n)
  simpa [output, prefixes_length] using he

theorem prefixes_eq_ofFn (B : Bins) (hB : ∀ i, (B i).Nonempty) (G : Family)
    (scale : ℕ → ℚ) (m : ℕ) (H : ℕ → ℕ) (n : ℕ) :
    prefixes B hB G scale m H n =
      List.ofFn (fun i : Fin n => output B hB G scale m H i.val) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [prefixes, List.ofFn_succ_last]
    change prefixes B hB G scale m H n ++ [output B hB G scale m H n] = _
    rw [ih]
    rfl

theorem output_strictMono (B : Bins) (hB : ∀ i, (B i).Nonempty) (G : Family)
    (scale : ℕ → ℚ) (m : ℕ) (H : ℕ → ℕ)
    (horder : ∀ i j, i < j → ∀ x ∈ B i, ∀ y ∈ B j, x < y) :
    StrictMono (output B hB G scale m H) := by
  intro i j hij
  exact horder i j hij _ (output_mem _ _ _ _ _ _ _) _ (output_mem _ _ _ _ _ _ _)

noncomputable def potential (B : Bins) (G : Family) (scale : ℕ → ℚ)
    (m : ℕ) (p : List ℕ) : ℝ :=
  sSup (Set.range (fun H : ℕ => (truncated B G scale m H p : ℝ)))

def TailBound (B : Bins) (G : Family) (scale : ℕ → ℚ) (m : ℕ)
    (H : ℕ → ℕ) (δ : ℕ → ℝ) : Prop :=
  ∀ p : List ℕ, Legal B p → ∀ K : ℕ,
    (truncated B G scale m K p : ℝ) ≤
    (truncated B G scale m (H p.length) p : ℝ) + δ p.length

theorem potential_bdd (B : Bins) (G : Family) (scale : ℕ → ℚ) (m : ℕ)
    (H : ℕ → ℕ) (δ : ℕ → ℝ) (ht : TailBound B G scale m H δ)
    (p : List ℕ) (hp : Legal B p) :
    BddAbove (Set.range (fun K : ℕ => (truncated B G scale m K p : ℝ))) := by
  refine ⟨(truncated B G scale m (H p.length) p : ℝ) + δ p.length, ?_⟩
  rintro _ ⟨K,rfl⟩
  exact ht p hp K

theorem truncated_le_potential (B : Bins) (G : Family) (scale : ℕ → ℚ) (m : ℕ)
    (H : ℕ → ℕ) (δ : ℕ → ℝ) (ht : TailBound B G scale m H δ)
    (p : List ℕ) (hp : Legal B p) (K : ℕ) :
    (truncated B G scale m K p : ℝ) ≤ potential B G scale m p :=
  le_csSup (potential_bdd B G scale m H δ ht p hp) ⟨K,rfl⟩

theorem potential_upper (B : Bins) (G : Family) (scale : ℕ → ℚ) (m : ℕ)
    (H : ℕ → ℕ) (δ : ℕ → ℝ) (ht : TailBound B G scale m H δ)
    (p : List ℕ) (hp : Legal B p) :
    potential B G scale m p ≤
      (truncated B G scale m (H p.length) p : ℝ) + δ p.length := by
  apply csSup_le (Set.range_nonempty _)
  rintro _ ⟨K,rfl⟩
  exact ht p hp K

theorem potential_step (B : Bins) (hB : ∀ i, (B i).Nonempty)
    (G : Family) (scale : ℕ → ℚ) (m : ℕ) (H : ℕ → ℕ) (δ : ℕ → ℝ)
    (ht : TailBound B G scale m H δ) (n : ℕ) :
    potential B G scale m (prefixes B hB G scale m H (n+1)) ≤
      potential B G scale m (prefixes B hB G scale m H n) + δ (n+1) := by
  have hu := potential_upper B G scale m H δ ht
    (prefixes B hB G scale m H (n+1)) (prefixes_legal _ _ _ _ _ _ _)
  rw [prefixes_length] at hu
  have hn := next_bound B hB G scale m (H (n+1)) (prefixes B hB G scale m H n)
  have hcast : (truncated B G scale m (H (n+1))
      (prefixes B hB G scale m H (n+1)) : ℝ) ≤
      (truncated B G scale m (H (n+1)) (prefixes B hB G scale m H n) : ℝ) := by
    exact_mod_cast hn
  have hl := truncated_le_potential B G scale m H δ ht
    (prefixes B hB G scale m H n) (prefixes_legal _ _ _ _ _ _ _) (H (n+1))
  linarith


theorem potential_budget (B : Bins) (hB : ∀ i, (B i).Nonempty)
    (G : Family) (scale : ℕ → ℚ) (m : ℕ) (H : ℕ → ℕ) (δ : ℕ → ℝ)
    (ht : TailBound B G scale m H δ) (n : ℕ) :
    potential B G scale m (prefixes B hB G scale m H n) ≤
      potential B G scale m [] + ∑ i ∈ Finset.range n, δ (i+1) := by
  induction n with
  | zero => simp [prefixes]
  | succ n ih =>
    rw [Finset.sum_range_succ]
    have hs := potential_step B hB G scale m H δ ht n
    linarith

theorem test_le_truncated (B : Bins) (G : Family) (scale : ℕ → ℚ) (m N g : ℕ)
    (hg : g ∈ G.tests N) (p : List ℕ) (hp : p.length = N) :
    test B G scale m N g p ≤ truncated B G scale m N p := by
  have ht : condExpect B N (test B G scale m N g) p = test B G scale m N g p := by
    unfold condExpect
    simp [hp, extendExpect, List.take_of_length_le (by omega : p.length ≤ N)]
  rw [← ht]
  calc
    condExpect B N (test B G scale m N g) p ≤ term B G scale m N p := by
      apply Finset.single_le_sum (fun i _ => condExpect_nonneg B N _ (test_nonneg B G scale m N i) p) hg
    _ ≤ truncated B G scale m N p := by
      apply Finset.single_le_sum (fun i _ => term_nonneg B G scale m i p)
      simp

theorem test_lt_one (B : Bins) (hB : ∀ i, (B i).Nonempty)
    (G : Family) (scale : ℕ → ℚ) (m : ℕ) (H : ℕ → ℕ) (δ : ℕ → ℝ)
    (ht : TailBound B G scale m H δ)
    (hinit : ∀ K : ℕ, (truncated B G scale m K [] : ℝ) ≤ 1/4)
    (hbudget : ∀ n : ℕ, (∑ i ∈ Finset.range n, δ (i+1)) ≤ 1/4)
    (N g : ℕ) (hg : g ∈ G.tests N) :
    test B G scale m N g (prefixes B hB G scale m H N) < 1 := by
  have hi : potential B G scale m [] ≤ 1/4 := by
    apply csSup_le (Set.range_nonempty _)
    rintro _ ⟨K,rfl⟩
    exact hinit K
  have hpb := potential_budget B hB G scale m H δ ht N
  have ht1 := test_le_truncated B G scale m N g hg
    (prefixes B hB G scale m H N) (prefixes_length _ _ _ _ _ _ _)
  have ht2 : (test B G scale m N g (prefixes B hB G scale m H N) : ℝ) ≤
      (truncated B G scale m N (prefixes B hB G scale m H N) : ℝ) := by
    exact_mod_cast ht1
  have ht3 := truncated_le_potential B G scale m H δ ht
    (prefixes B hB G scale m H N) (prefixes_legal _ _ _ _ _ _ _) N
  have hl : (test B G scale m N g (prefixes B hB G scale m H N) : ℝ) < 1 := by
    linarith [hbudget N]
  exact_mod_cast hl

theorem test_lt_one_imp (B : Bins) (G : Family) (scale : ℕ → ℚ) (m N g : ℕ)
    (hs : 0 < scale N) (p : List ℕ)
    (h : test B G scale m N g p < 1) :
    |pairCount G N g p - mean B G N g| < scale N := by
  by_contra! hn
  have ha : 1 ≤ |(pairCount G N g p - mean B G N g) / scale N| := by
    rw [abs_div, abs_of_pos hs]
    exact (le_div_iff₀ hs).2 (by simpa using hn)
  have hp : 1 ≤ |((pairCount G N g p - mean B G N g) / scale N)^(2*m)| := by
    rw [abs_pow]
    exact one_le_pow₀ ha
  rw [← test, abs_of_nonneg (test_nonneg B G scale m N g p)] at hp
  exact (not_le_of_gt h) hp

/-- The actual finite rational minimization procedure yields one increasing integer sequence,
with simultaneous discrepancy bounds at every horizon and every retained finite graph test.
Tail and initial potential estimates are the precise mathematical assumptions from the
probabilistic moment argument. No randomness is used by the procedure. -/
theorem exact_deterministic_pair_bound (B : Bins) (hB : ∀ i, (B i).Nonempty)
    (G : Family) (scale : ℕ → ℚ) (hs : ∀ N, 0 < scale N)
    (m : ℕ) (H : ℕ → ℕ) (δ : ℕ → ℝ)
    (ht : TailBound B G scale m H δ)
    (hinit : ∀ K : ℕ, (truncated B G scale m K [] : ℝ) ≤ 1/4)
    (hbudget : ∀ n : ℕ, (∑ i ∈ Finset.range n, δ (i+1)) ≤ 1/4)
    (horder : ∀ i j, i < j → ∀ x ∈ B i, ∀ y ∈ B j, x < y) :
    StrictMono (output B hB G scale m H) ∧
    (∀ i, output B hB G scale m H i ∈ B i) ∧
    ∀ N g, g ∈ G.tests N →
      |pairCount G N g (List.ofFn (fun i : Fin N =>
        output B hB G scale m H i.val)) - mean B G N g| < scale N := by
  refine ⟨output_strictMono B hB G scale m H horder, output_mem B hB G scale m H, ?_⟩
  intro N g hg
  rw [← prefixes_eq_ofFn]
  exact test_lt_one_imp B G scale m N g (hs N) _
    (test_lt_one B hB G scale m H δ ht hinit hbudget N g hg)


def cutSet (a b p q n : ℕ) : Finset ℕ :=
  (Finset.range (a^q*n^p+1)).filter (fun x => (x*b)^q ≤ a^q*n^p)

theorem cutSet_nonempty (a b p q n : ℕ) (hq : q ≠ 0) :
    (cutSet a b p q n).Nonempty := by
  refine ⟨0,Finset.mem_filter.mpr ⟨?_,?_⟩⟩
  · simp
  · simp [hq]

def quantileCut (a b p q n : ℕ) (hq : q ≠ 0) : ℕ :=
  (cutSet a b p q n).max' (cutSet_nonempty a b p q n hq)

theorem quantileCut_self (a b p q n : ℕ) (hq : q ≠ 0) :
    (quantileCut a b p q n hq * b)^q ≤ a^q*n^p :=
  by
    have hm : quantileCut a b p q n hq ∈ cutSet a b p q n :=
      Finset.max'_mem _ _
    exact (Finset.mem_filter.mp hm).2

theorem quantileCut_spec (a b p q n : ℕ) (hq : q ≠ 0) (hb : 0 < b) (x : ℕ) :
    x ≤ quantileCut a b p q n hq ↔ (x*b)^q ≤ a^q*n^p := by
  constructor
  · intro hx
    exact (Nat.pow_le_pow_left (Nat.mul_le_mul_right _ hx) _).trans
      (quantileCut_self a b p q n hq)
  · intro hx
    have hxM : x ≤ a^q*n^p := by
      by_cases hz : x=0
      · simp [hz]
      · have hxb : x ≤ x*b := by
          simpa using Nat.mul_le_mul_left x (show 1≤b by omega)
        have hpw : x*b ≤ (x*b)^q := by
          apply le_self_pow
          · exact Nat.one_le_iff_ne_zero.mpr (Nat.mul_ne_zero hz (by omega))
          · exact hq
        exact hxb.trans (hpw.trans hx)
    apply Finset.le_max'
    exact Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega),hx⟩

theorem quantileCut_exact (a b p q n : ℕ) (hq : q ≠ 0) (hb : 0 < b) :
    (quantileCut a b p q n hq * b)^q ≤ a^q*n^p ∧
    a^q*n^p < ((quantileCut a b p q n hq+1)*b)^q := by
  refine ⟨quantileCut_self _ _ _ _ _ _, ?_⟩
  by_contra! hc
  have := (quantileCut_spec a b p q n hq hb _).mpr hc
  omega

def quantileBins (a b p q J : ℕ) (hq : q ≠ 0) : Bins :=
  fun i => Finset.Ico (quantileCut a b p q (i+J+1) hq)
    (quantileCut a b p q (i+J+2) hq)

theorem quantileBins_mem (a b p q J : ℕ) (hq : q ≠ 0) (hb : 0 < b) (i x : ℕ) :
    x ∈ quantileBins a b p q J hq i ↔
    a^q*(i+J+1)^p < ((x+1)*b)^q ∧
    ((x+1)*b)^q ≤ a^q*(i+J+2)^p := by
  rw [quantileBins, Finset.mem_Ico]
  rw [show quantileCut a b p q (i+J+1) hq ≤ x ↔
    ¬ (x+1 ≤ quantileCut a b p q (i+J+1) hq) by omega]
  rw [show x < quantileCut a b p q (i+J+2) hq ↔
    x+1 ≤ quantileCut a b p q (i+J+2) hq by omega]
  rw [quantileCut_spec a b p q _ hq hb, quantileCut_spec a b p q _ hq hb, not_le]

theorem quantileCut_mono (a b p q : ℕ) (hq : q ≠ 0) (hb : 0 < b) :
    Monotone (fun n => quantileCut a b p q n hq) := by
  intro i j hij
  apply (quantileCut_spec a b p q j hq hb _).mpr
  exact (quantileCut_self a b p q i hq).trans
    (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left hij _))

theorem quantileBins_order (a b p q J : ℕ) (hq : q ≠ 0) (hb : 0 < b) :
    ∀ i j, i < j → ∀ x ∈ quantileBins a b p q J hq i,
      ∀ y ∈ quantileBins a b p q J hq j, x < y := by
  intro i j hij x hx y hy
  have hx' := Finset.mem_Ico.mp hx
  have hy' := Finset.mem_Ico.mp hy
  have hm := quantileCut_mono a b p q hq hb (show i+J+2 ≤ j+J+1 by omega)
  exact hx'.2.trans_le (hm.trans hy'.1)


theorem quantileCut_floor (a b p q n : ℕ) (hq : q ≠ 0) (hb : 0 < b) :
    quantileCut a b p q n hq =
      ⌊((a : ℝ)/(b : ℝ)) * (n : ℝ)^((p : ℝ)/(q : ℝ))⌋₊ := by
  let y : ℝ := (a : ℝ) * (n : ℝ)^((p : ℝ)/(q : ℝ))
  have hy : 0 ≤ y := by dsimp [y]; positivity
  have hbR : (0 : ℝ) < b := by positivity
  have hqR : (q : ℝ) ≠ 0 := by exact_mod_cast hq
  have hpow : y^q = (a : ℝ)^q * (n : ℝ)^p := by
    dsimp [y]
    rw [mul_pow, ← Real.rpow_mul_natCast (by positivity : (0 : ℝ) ≤ n),
      show ((p : ℝ)/(q : ℝ)) * q = p by field_simp, Real.rpow_natCast]
  have he := quantileCut_exact a b p q n hq hb
  have h1 : (((quantileCut a b p q n hq : ℕ) : ℝ)*b)^q ≤ y^q := by
    rw [hpow]
    exact_mod_cast he.1
  have h2 : y^q < (((quantileCut a b p q n hq : ℕ) : ℝ)+1)^0 *
      ((((quantileCut a b p q n hq : ℕ) : ℝ)+1)*b)^q := by
    rw [pow_zero, one_mul, hpow]
    exact_mod_cast he.2
  simp at h2
  have hleft := le_of_pow_le_pow_left₀ hq hy h1
  have hright := lt_of_pow_lt_pow_left₀ q (by positivity : 0 ≤
    (((quantileCut a b p q n hq : ℕ) : ℝ)+1)*b) h2
  symm
  apply (Nat.floor_eq_iff (by positivity)).mpr
  constructor
  · have h := (le_div_iff₀ hbR).2 hleft
    convert h using 1
    dsimp [y]
    ring
  · have h := (div_lt_iff₀ hbR).2 hright
    convert h using 1
    dsimp [y]
    ring


theorem quantileBins_nonempty (a b p q J : ℕ) (hq : q ≠ 0) (hb : 0 < b)
    (hd : 1 ≤ (p : ℝ)/(q : ℝ))
    (hJ : 1 ≤ ((a : ℝ)/(b : ℝ)) * ((p : ℝ)/(q : ℝ)) *
        (J : ℝ)^((p : ℝ)/(q : ℝ)-1)) :
    ∀ i, (quantileBins a b p q J hq i).Nonempty := by
  let c : ℝ := (a : ℝ)/(b : ℝ)
  let d : ℝ := (p : ℝ)/(q : ℝ)
  let f : ℝ → ℝ := fun x => c*x^d
  have hc : 0 ≤ c := by dsimp [c]; positivity
  have hd' : 1 ≤ d := hd
  have hf : Differentiable ℝ f := (Real.differentiable_rpow_const hd').const_mul c
  have hderiv : ∀ x ∈ interior (Set.Ici (J : ℝ)), 1 ≤ deriv f x := by
    intro x hx
    rw [interior_Ici, Set.mem_Ioi] at hx
    have he : deriv f x = c*(d*x^(d-1)) :=
      ((Real.hasDerivAt_rpow_const (Or.inr hd') : HasDerivAt (fun z => z^d)
        (d*x^(d-1)) x).const_mul c).deriv
    rw [he]
    have hr : (J : ℝ)^(d-1) ≤ x^(d-1) :=
      Real.rpow_le_rpow (by positivity) hx.le (by linarith)
    have hcd : 0 ≤ c*d := mul_nonneg hc (by linarith)
    have hj := mul_le_mul_of_nonneg_left hr hcd
    have hJ' : 1 ≤ c*d*(J : ℝ)^(d-1) := hJ
    linarith [show c * (d*x^(d-1)) = c*d*x^(d-1) by ring]
  intro i
  let x : ℝ := (i+J+1 : ℕ)
  let y : ℝ := (i+J+2 : ℕ)
  have hx : x ∈ Set.Ici (J : ℝ) := by dsimp [x]; push_cast; simp; linarith [Nat.cast_nonneg (α:=ℝ) i]
  have hy : y ∈ Set.Ici (J : ℝ) := by dsimp [y]; push_cast; simp; linarith [Nat.cast_nonneg (α:=ℝ) i]
  have hxy : y=x+1 := by dsimp [x,y]; push_cast; ring
  have hgap := (convex_Ici (J : ℝ)).mul_sub_le_image_sub_of_le_deriv
    hf.continuous.continuousOn hf.differentiableOn hderiv x hx y hy (by linarith : x≤y)
  have hfg : f x + 1 ≤ f y := by linarith
  have hfx : 0 ≤ f x := mul_nonneg hc (Real.rpow_nonneg (by dsimp [x]; positivity) _)
  have hfy : 0 ≤ f y := mul_nonneg hc (Real.rpow_nonneg (by dsimp [y]; positivity) _)
  have hfl : (⌊f x⌋₊ : ℝ) ≤ f x := Nat.floor_le hfx
  have hfu : f y < (⌊f y⌋₊ : ℝ) + 1 := Nat.lt_floor_add_one _
  have hcuts : ⌊f x⌋₊ < ⌊f y⌋₊ := by
    by_contra! hh
    have hhR : (⌊f y⌋₊ : ℝ) ≤ (⌊f x⌋₊ : ℝ) := by exact_mod_cast hh
    linarith
  have hcut : quantileCut a b p q (i+J+1) hq < quantileCut a b p q (i+J+2) hq := by
    rw [quantileCut_floor _ _ _ _ _ _ hb, quantileCut_floor _ _ _ _ _ _ hb]
    exact hcuts
  exact ⟨quantileCut a b p q (i+J+1) hq, Finset.mem_Ico.mpr ⟨le_rfl,hcut⟩⟩


theorem quantile_output_sandwich (a b p q J : ℕ) (hq : q ≠ 0) (hb : 0 < b)
    (i x : ℕ) (hx : x ∈ quantileBins a b p q J hq i) :
    ((a : ℝ)/(b : ℝ)) * ((i+J+1 : ℕ) : ℝ)^((p : ℝ)/(q : ℝ)) < (x : ℝ)+1 ∧
    (x : ℝ) < ((a : ℝ)/(b : ℝ)) * ((i+J+2 : ℕ) : ℝ)^((p : ℝ)/(q : ℝ)) := by
  have hh := Finset.mem_Ico.mp hx
  rw [quantileCut_floor _ _ _ _ _ _ hb, quantileCut_floor _ _ _ _ _ _ hb] at hh
  have hl := Nat.lt_floor_add_one
    (((a : ℝ)/(b : ℝ)) * ((i+J+1 : ℕ) : ℝ)^((p : ℝ)/(q : ℝ)))
  have hu := Nat.floor_le (show 0 ≤
    ((a : ℝ)/(b : ℝ)) * ((i+J+2 : ℕ) : ℝ)^((p : ℝ)/(q : ℝ)) by positivity)
  constructor
  · have hcast : (⌊((a : ℝ)/(b : ℝ)) *
        ((i+J+1 : ℕ) : ℝ)^((p : ℝ)/(q : ℝ))⌋₊ : ℝ) ≤ (x : ℝ) := by exact_mod_cast hh.1
    linarith
  · have hcast : (x : ℝ) < (⌊((a : ℝ)/(b : ℝ)) *
        ((i+J+2 : ℕ) : ℝ)^((p : ℝ)/(q : ℝ))⌋₊ : ℝ) := by exact_mod_cast hh.2
    linarith

/-- Literal quantile bins from rational scale and exponent. The slope condition is guaranteed
by a sufficiently large integer J in the source construction. -/
theorem exact_quantile_deterministic_bound (a b p q J : ℕ) (hq : q ≠ 0) (hb : 0 < b)
    (hd : 1 ≤ (p : ℝ)/(q : ℝ))
    (hJ : 1 ≤ ((a : ℝ)/(b : ℝ)) * ((p : ℝ)/(q : ℝ)) *
        (J : ℝ)^((p : ℝ)/(q : ℝ)-1))
    (G : Family) (scale : ℕ → ℚ) (hs : ∀ N, 0 < scale N)
    (m : ℕ) (H : ℕ → ℕ) (δ : ℕ → ℝ)
    (ht : TailBound (quantileBins a b p q J hq) G scale m H δ)
    (hinit : ∀ K : ℕ, (truncated (quantileBins a b p q J hq) G scale m K [] : ℝ) ≤ 1/4)
    (hbudget : ∀ n : ℕ, (∑ i ∈ Finset.range n, δ (i+1)) ≤ 1/4) :
    let B := quantileBins a b p q J hq
    let hB := quantileBins_nonempty a b p q J hq hb hd hJ
    let W := output B hB G scale m H
    StrictMono W ∧
    (∀ i, ((a : ℝ)/(b : ℝ)) * ((i+J+1 : ℕ) : ℝ)^((p : ℝ)/(q : ℝ)) < (W i : ℝ)+1 ∧
      (W i : ℝ) < ((a : ℝ)/(b : ℝ)) * ((i+J+2 : ℕ) : ℝ)^((p : ℝ)/(q : ℝ))) ∧
    ∀ N g, g ∈ G.tests N →
      |pairCount G N g (List.ofFn (fun i : Fin N => W i.val)) -
        mean B G N g| < scale N := by
  dsimp
  obtain ⟨hmono,hmem,hbound⟩ := exact_deterministic_pair_bound
    (quantileBins a b p q J hq) (quantileBins_nonempty a b p q J hq hb hd hJ)
    G scale hs m H δ ht hinit hbudget (quantileBins_order a b p q J hq hb)
  exact ⟨hmono,fun i => quantile_output_sandwich a b p q J hq hb i _ (hmem i),hbound⟩

end BordaQuantile







#print axioms BordaQuantile.avg_nonneg
#print axioms BordaQuantile.avg_const
#print axioms BordaQuantile.avg_add
#print axioms BordaQuantile.extendExpect_nonneg
#print axioms BordaQuantile.condExpect_nonneg
#print axioms BordaQuantile.condExpect_tower
#print axioms BordaQuantile.avg_sum
#print axioms BordaQuantile.avg_lower
#print axioms BordaQuantile.minSet_nonempty
#print axioms BordaQuantile.leastMin_mem
#print axioms BordaQuantile.leastMin_spec
#print axioms BordaQuantile.leastMin_le_avg
#print axioms BordaQuantile.leastMin_tie
#print axioms BordaQuantile.test_nonneg
#print axioms BordaQuantile.term_nonneg
#print axioms BordaQuantile.truncated_nonneg
#print axioms BordaQuantile.term_tower
#print axioms BordaQuantile.truncated_tower
#print axioms BordaQuantile.truncated_mono
#print axioms BordaQuantile.next_mem
#print axioms BordaQuantile.next_bound
#print axioms BordaQuantile.legal_nil
#print axioms BordaQuantile.legal_append
#print axioms BordaQuantile.prefixes_length
#print axioms BordaQuantile.prefixes_legal
#print axioms BordaQuantile.output_mem
#print axioms BordaQuantile.prefixes_eq_ofFn
#print axioms BordaQuantile.output_strictMono
#print axioms BordaQuantile.potential_bdd
#print axioms BordaQuantile.truncated_le_potential
#print axioms BordaQuantile.potential_upper
#print axioms BordaQuantile.potential_step
#print axioms BordaQuantile.potential_budget
#print axioms BordaQuantile.test_le_truncated
#print axioms BordaQuantile.test_lt_one
#print axioms BordaQuantile.test_lt_one_imp
#print axioms BordaQuantile.exact_deterministic_pair_bound
#print axioms BordaQuantile.cutSet_nonempty
#print axioms BordaQuantile.quantileCut_self
#print axioms BordaQuantile.quantileCut_spec
#print axioms BordaQuantile.quantileCut_exact
#print axioms BordaQuantile.quantileBins_mem
#print axioms BordaQuantile.quantileCut_mono
#print axioms BordaQuantile.quantileBins_order
#print axioms BordaQuantile.quantileCut_floor
#print axioms BordaQuantile.quantileBins_nonempty
#print axioms BordaQuantile.quantile_output_sandwich
#print axioms BordaQuantile.exact_quantile_deterministic_bound
