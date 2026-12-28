import Mathlib.Data.Nat.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
Integer criteria for the variance theorem. All dimensions are natural numbers.
The descent and construction tests below name inequalities only.
-/

namespace Variance

def ceilQuot (x a : ℕ) : ℕ := (x + a - 1) / a

theorem lt_ceilQuot_iff {x a t : ℕ} (ha : 0 < a) :
    t < ceilQuot x a ↔ a * t < x := by
  unfold ceilQuot
  rw [← Nat.succ_le_iff, Nat.le_div_iff_mul_le ha, Nat.succ_mul, Nat.mul_comm t a]
  omega

theorem ceilQuot_le_iff {x a t : ℕ} (ha : 0 < a) :
    ceilQuot x a ≤ t ↔ x ≤ a * t := by
  rw [← not_lt, lt_ceilQuot_iff ha, not_lt]

theorem ceilQuot_shift (x a t : ℕ) (ha : 0 < a) :
    ceilQuot (x + a * t) a = t + ceilQuot x a := by
  unfold ceilQuot
  rw [show x + a * t + a - 1 = x + a - 1 + a * t by omega,
    Nat.add_mul_div_left _ _ ha, Nat.add_comm]

/-- Formula for the critical deficiency b(D,k). -/
def critical (D k : ℕ) : ℕ :=
  if k ≤ D.sqrt then ceilQuot (D + k ^ 2) (2 * k)
  else if k = D.sqrt + 1 ∧ D ≤ k ^ 2 - 2 then min k (ceilQuot D D.sqrt)
  else ceilQuot D D.sqrt

/-- The numerical hypotheses of the basic, cross and boundary lemmas, in that order. -/
def descentTest (D k s r : ℕ) : Prop :=
  r * (2 * s - r) < D ∨
  (r < k ∧ ((s < k ∧ r * s ≤ D - 1) ∨ r * s + s - r ≤ D - 1)) ∨
  (r = s ∧ ((r < k ∧ r ^ 2 - r ≤ D - 1 ∧ D - 1 ≤ r ^ 2 - 2) ∨
    (r = k ∧ D - 1 = k ^ 2 - 2)))

def covered (D k s : ℕ) : Prop :=
  ∀ r, 2 ≤ r → r ≤ k → r ≤ s → descentTest D k s r

/-- Extra labels D-r² split into s-r groups of capacity a. -/
def groupRange (D s r a : ℕ) : Prop :=
  r ^ 2 ≤ D ∧ r ≤ s ∧ s - r = ceilQuot (D - r ^ 2) a ∧
    s - r ≤ D - r ^ 2 ∧ D - r ^ 2 ≤ a * (s - r)

/-- The extra construction at the change of rank. Here m = D-1. -/
def transition (D k s : ℕ) : Prop :=
  k = D.sqrt + 1 ∧ s = k ∧ k * (k - 1) < D ∧ D ≤ k ^ 2 - 2 ∧
    4 ≤ k ∧ 3 ≤ k ^ 2 - (D - 1) ∧ k ^ 2 - (D - 1) ≤ k

theorem sqrt_bound {D : ℕ} (hD : 9 ≤ D) : 3 ≤ D.sqrt := Nat.le_sqrt'.2 hD

private theorem groupRange_of_shift {D s r a : ℕ} (hr : r ^ 2 ≤ D)
    (ha : 0 < a) (hs : s = r + ceilQuot (D - r ^ 2) a) : groupRange D s r a := by
  subst s
  refine ⟨hr, Nat.le_add_right _ _, ?_⟩
  rw [Nat.add_sub_cancel_left]
  exact ⟨rfl, (ceilQuot_le_iff ha).2 (Nat.le_mul_of_pos_left _ ha),
    (ceilQuot_le_iff ha).1 le_rfl⟩

/-- All three choices of construction at the threshold, including the lower bounds
for nonempty groups. The first two alternatives take r = k and r = floor √D. -/
theorem construction_cases {D k : ℕ} (hD : 9 ≤ D) (hk : 3 ≤ k) :
    (k ≤ D.sqrt ∧ groupRange D (critical D k) k (2 * k)) ∨
    (D.sqrt < k ∧ groupRange D (critical D k) D.sqrt D.sqrt) ∨
    transition D k (critical D k) := by
  have hh := sqrt_bound hD
  by_cases h : k ≤ D.sqrt
  · have hsq := Nat.le_sqrt'.1 h
    refine Or.inl ⟨h, groupRange_of_shift hsq (by omega) ?_⟩
    have eq : D + k ^ 2 = D - k ^ 2 + 2 * k * k := by
      rw [show 2 * k * k = k ^ 2 + k ^ 2 by ring]
      omega
    rw [critical, ite_eq_left h, eq, ceilQuot_shift _ _ _ (by omega)]
  have hc : critical D k = ceilQuot D D.sqrt ∨
      (k = D.sqrt + 1 ∧ D ≤ k ^ 2 - 2 ∧ k < ceilQuot D D.sqrt ∧ critical D k = k) := by
    unfold critical
    rw [ite_eq_right h]
    split
    · next p =>
      rcases le_or_gt (ceilQuot D D.sqrt) k with h' | h'
      · exact Or.inl (min_eq_right h')
      · exact Or.inr ⟨p.1, p.2, h', min_eq_left h'.le⟩
    · exact Or.inl rfl
  rcases hc with hq | ⟨he, hu, hl, heq⟩
  · refine Or.inr (Or.inl ⟨by omega, groupRange_of_shift (Nat.sqrt_le' _) (by omega) ?_⟩)
    rw [hq, ← ceilQuot_shift _ _ _ (by omega), ← pow_two, Nat.sub_add_cancel (Nat.sqrt_le' D)]
  · have hl' : k * (k - 1) < D := by
      rw [show k - 1 = D.sqrt by omega, Nat.mul_comm]
      exact (lt_ceilQuot_iff (by omega)).1 hl
    rw [Nat.mul_sub_left_distrib, Nat.mul_one, ← pow_two] at hl'
    refine Or.inr (Or.inr ⟨he, heq, ?_, hu, by omega, by omega, by omega⟩)
    rw [Nat.mul_sub_left_distrib, Nat.mul_one, ← pow_two]
    exact hl'

private theorem basic_iff {r s D : ℕ} (hrs : r ≤ s) :
    r * (2 * s - r) < D ↔ 2 * r * s < D + r ^ 2 := by
  rw [Nat.mul_sub_left_distrib,
    Nat.sub_lt_iff_lt_add (Nat.mul_le_mul_left r (show r ≤ 2 * s by omega)),
    pow_two, ← Nat.mul_assoc, Nat.mul_comm r 2]

private theorem basic_mono {r u s D : ℕ} (hru : r ≤ u) (hus : u ≤ s)
    (hu : 2 * u * s < D + u ^ 2) : r * (2 * s - r) < D := by
  apply (basic_iff (hru.trans hus)).2
  obtain ⟨a, rfl⟩ := Nat.exists_eq_add_of_le hru
  obtain ⟨b, rfl⟩ := Nat.exists_eq_add_of_le hus
  linarith only [hu, Nat.zero_le (a ^ 2), Nat.zero_le (a * b)]

private theorem boundary_cases {D k s r : ℕ}
    (hD : 9 ≤ D) (hs : s = D.sqrt + 1) (hsk : s ≤ k)
    (hlo : D.sqrt * s < D) (hfull : k = s → k ^ 2 - 2 < D)
    (hrs : r ≤ s) : descentTest D k s r := by
  have hh := sqrt_bound hD
  have hhi : D < s ^ 2 := hs ▸ Nat.lt_succ_sqrt' D
  have hlow : s ^ 2 - s ≤ D - 1 := by
    have eq : s ^ 2 = D.sqrt * s + s := by rw [pow_two, hs, Nat.succ_mul]
    omega
  have hf : k = s → D - 1 = k ^ 2 - 2 := by
    intro he
    subst k
    specialize hfull rfl
    omega
  right
  rcases lt_or_eq_of_le hrs with hr | rfl
  · have hrs' := Nat.mul_le_mul_right s (show r ≤ D.sqrt by omega)
    refine Or.inl ⟨by omega, ?_⟩
    rcases lt_or_eq_of_le hsk with hlt | he
    · exact Or.inl ⟨hlt, by omega⟩
    · subst k
      specialize hf rfl
      have hprod := Nat.mul_le_mul_right (s - 1) (show r ≤ s - 1 by omega)
      have hprod' : r * s + s - r ≤ s ^ 2 - 2 := by
        rw [Nat.mul_sub_left_distrib, Nat.mul_one] at hprod
        rw [Nat.sub_mul, Nat.one_mul, Nat.mul_sub_left_distrib, Nat.mul_one,
          ← pow_two] at hprod
        have hm := Nat.mul_le_mul_right s (show 2 ≤ s by omega)
        rw [← pow_two] at hm
        omega
      exact Or.inr (hprod'.trans hf.ge)
  · refine Or.inr ⟨rfl, ?_⟩
    rcases lt_or_eq_of_le hsk with hlt | he
    · exact Or.inl ⟨hlt, hlow, by omega⟩
    · exact Or.inr ⟨he, hf he.symm⟩

/-- Every feasible rank is covered at every deficiency strictly below b. -/
theorem descent_cases {D k s : ℕ} (hD : 9 ≤ D) (hk : 3 ≤ k)
    (hs : s < critical D k) : covered D k s := by
  intro r _ hrk hrs
  have hh := sqrt_bound hD
  by_cases h : k ≤ D.sqrt
  · have hsq := Nat.le_sqrt'.1 h
    rw [critical, ite_eq_left h, lt_ceilQuot_iff (by omega)] at hs
    left
    rcases le_or_gt k s with hks | hsk
    · exact basic_mono hrk hks hs
    · have hlt : s ^ 2 < k ^ 2 := by
        simpa only [pow_two] using Nat.mul_self_lt_mul_self_iff.2 hsk
      exact basic_mono hrs le_rfl (by linarith only [hlt, hsq])
  have hq : critical D k ≤ ceilQuot D D.sqrt := by
    rw [critical, ite_eq_right h]
    split
    · exact min_le_right _ _
    · exact le_rfl
  have hprod := (lt_ceilQuot_iff (by omega)).1 (hs.trans_le hq)
  have hus : s ≤ D.sqrt + 1 := by
    by_contra! hbad
    have hm := Nat.mul_le_mul_left D.sqrt (show D.sqrt + 2 ≤ s by omega)
    linarith only [hm, hprod, Nat.sqrt_le_add D]
  rcases lt_or_eq_of_le hus with ht | he
  · left
    have hm := Nat.mul_le_mul_right s (show s ≤ D.sqrt by omega)
    exact basic_mono hrs le_rfl (by linarith only [hm, hprod])
  · refine boundary_cases hD he (by omega) hprod ?_ hrs
    intro heq
    by_contra! hbad
    rw [critical, ite_eq_right h, ite_eq_left ⟨by omega, hbad⟩] at hs
    exact (not_lt_of_ge (min_le_left _ _)) (heq ▸ hs)

private theorem reject {D k s r : ℕ} (hD : 9 ≤ D) (hrs : r ≤ s)
    (hbasic : D + r ^ 2 ≤ 2 * r * s) (hcross : r = k ∨ D ≤ r * s)
    (hedge : r ^ 2 ≤ D ∨ (r = k ∧ D ≤ r ^ 2 - 2)) :
    ¬ descentTest D k s r := by
  rintro (hb | ⟨hr, hc⟩ | ⟨_, he⟩)
  · exact (not_lt_of_ge hbasic) ((basic_iff hrs).1 hb)
  · omega
  · rcases he with ⟨hr, he⟩ | ⟨rfl, he⟩ <;> omega

private theorem groupRange_capacity {D b r a s : ℕ}
    (hg : groupRange D b r a) (hs : b ≤ s) :
    D + a * r ≤ r ^ 2 + a * s := by
  obtain ⟨hsq, hr, _, _, hcap⟩ := hg
  have he := Nat.mul_le_mul_left a hr
  have hm := Nat.mul_le_mul_left a hs
  rw [Nat.mul_sub_left_distrib] at hcap
  omega

/-- A single support rank defeats all three numerical tests at and beyond b.
This is failure of the tests, without a geometric assertion. -/
theorem uncovered_rank {D k : ℕ} (hD : 9 ≤ D) (hk : 3 ≤ k) :
    ∃ r, 3 ≤ r ∧ r ≤ k ∧ r ≤ critical D k ∧
      ∀ s, critical D k ≤ s → ¬ descentTest D k s r := by
  rcases construction_cases hD hk with ⟨_, hg⟩ | ⟨hlt, hg⟩ | ht
  · refine ⟨k, hk, le_rfl, hg.2.1, fun s hs => ?_⟩
    have hcap := groupRange_capacity hg hs
    exact reject hD (hg.2.1.trans hs) (by linarith only [hcap]) (.inl rfl) (.inl hg.1)
  · refine ⟨D.sqrt, sqrt_bound hD, hlt.le, hg.2.1, fun s hs => ?_⟩
    have hcap := groupRange_capacity hg hs
    have hprod : D ≤ D.sqrt * s := by linarith only [hcap]
    exact reject hD (hg.2.1.trans hs) (by linarith only [hprod, hg.1])
      (.inr hprod) (.inl hg.1)
  · obtain ⟨_, he, _, hu, _⟩ := ht
    refine ⟨k, hk, le_rfl, he.ge, fun s hs => ?_⟩
    have hks := he.ge.trans hs
    have hbound : D ≤ k ^ 2 := hu.trans (Nat.sub_le _ _)
    exact reject hD hks (by linarith only [hbound, Nat.mul_le_mul_left k hks])
      (.inl rfl) (.inr ⟨rfl, hu⟩)

/-- Exact cutoff of the three descent criteria, with no upper bound on s. -/
theorem covered_iff {D k s : ℕ} (hD : 9 ≤ D) (hk : 3 ≤ k) :
    covered D k s ↔ s < critical D k := by
  refine ⟨fun hc => ?_, descent_cases hD hk⟩
  obtain ⟨r, hr, hrk, hrb, hw⟩ := uncovered_rank hD hk
  by_contra! hs
  exact hw s hs (hc r (by omega) hrk (hrb.trans hs))

private theorem groupRange_bounds {D b r a : ℕ} (hr : 3 ≤ r) (hg : groupRange D b r a) :
    3 ≤ b ∧ b < D := by
  obtain ⟨hsq, hb, _, hl, _⟩ := hg
  have hm := Nat.mul_le_mul_right r hr
  rw [← pow_two] at hm
  omega

theorem critical_bounds {D k : ℕ} (hD : 9 ≤ D) (hk : 3 ≤ k) :
    3 ≤ critical D k ∧ critical D k < D := by
  rcases construction_cases hD hk with ⟨_, hg⟩ | ⟨_, hg⟩ | ht
  · exact groupRange_bounds hk hg
  · exact groupRange_bounds (sqrt_bound hD) hg
  · obtain ⟨_, he, hl, _⟩ := ht
    have hm := Nat.le_mul_of_pos_right k (show 0 < k - 1 by omega)
    omega

/-- At dimensions above Dk the natural deficiency is zero and there is no admissible r. -/
theorem dimension_iff {D k n : ℕ} (hD : 9 ≤ D) (hk : 3 ≤ k) :
    covered D k (D * k - n) ↔ D * k - critical D k < n := by
  rw [covered_iff hD hk]
  have hb := critical_bounds hD hk
  have hmul := Nat.le_mul_of_pos_right D (show 0 < k by omega)
  omega

end Variance

#print axioms Variance.lt_ceilQuot_iff
#print axioms Variance.ceilQuot_le_iff
#print axioms Variance.ceilQuot_shift
#print axioms Variance.sqrt_bound
#print axioms Variance.construction_cases
#print axioms Variance.descent_cases
#print axioms Variance.uncovered_rank
#print axioms Variance.covered_iff
#print axioms Variance.critical_bounds
#print axioms Variance.dimension_iff
