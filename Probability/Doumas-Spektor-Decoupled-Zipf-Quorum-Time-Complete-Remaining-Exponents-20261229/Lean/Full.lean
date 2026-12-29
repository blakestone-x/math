import Mathlib.Tactic
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Data.Finset.Max
import Mathlib.Topology.Algebra.InfiniteSum.Real

namespace ZipfQuorum
open scoped BigOperators Topology
open Filter Set
noncomputable section
variable {ι : Type*}

def mass (s : Finset ι) (w t : ι → ℝ) (a : ℝ) : ℝ :=
  ∑ i ∈ s, if t i ≤ a then w i else 0

theorem mass_mono (s : Finset ι) (w t : ι → ℝ)
    (hw : ∀ i ∈ s, 0 ≤ w i) : Monotone (mass s w t) := by
  intro a b hab
  apply Finset.sum_le_sum
  intro i hi
  by_cases ha : t i ≤ a
  · simp [ha,ha.trans hab]
  · by_cases hb : t i ≤ b
    · simp [ha,hb,hw i hi]
    · simp [ha,hb]

theorem mass_all (s : Finset ι) (w t : ι → ℝ) (a : ℝ)
    (h : ∀ i ∈ s, t i ≤ a) : mass s w t a = ∑ i ∈ s, w i := by
  apply Finset.sum_congr rfl
  intro i hi
  simp [h i hi]

theorem mass_at_discovery (s : Finset ι) (w t : ι → ℝ) (a q : ℝ)
    (hq : 0 ≤ q) (h : q < mass s w t a) :
    ∃ i ∈ s, t i ≤ a ∧ mass s w t (t i) = mass s w t a := by
  classical
  let d := s.filter (fun i => t i ≤ a)
  have hd : d.Nonempty := by
    by_contra he
    have h0 : mass s w t a = 0 := by
      apply Finset.sum_eq_zero
      intro i hi
      have hn : ¬ t i ≤ a := fun hle => he ⟨i,Finset.mem_filter.mpr ⟨hi,hle⟩⟩
      simp [hn]
    linarith
  let b := (d.image t).max' (Finset.image_nonempty.mpr hd)
  have hb : b ∈ d.image t := Finset.max'_mem _ _
  obtain ⟨i,hi,hti⟩ := Finset.mem_image.mp hb
  obtain ⟨his,hia⟩ := Finset.mem_filter.mp hi
  refine ⟨i,his,hia,?_⟩
  apply Finset.sum_congr rfl
  intro j hj
  by_cases hja : t j ≤ a
  · have hmem : t j ∈ d.image t := Finset.mem_image.mpr ⟨j,Finset.mem_filter.mpr ⟨hj,hja⟩,rfl⟩
    have hle : t j ≤ b := Finset.le_max' _ _ hmem
    rw [← hti] at hle
    simp [hle,hja]
  · have hn : ¬ t j ≤ t i := fun he => hja (he.trans hia)
    simp [hn,hja]

def crossingTimes (s : Finset ι) (w t : ι → ℝ) (q : ℝ) : Finset ℝ :=
  (s.filter fun i => q < mass s w t (t i)).image t

theorem crossing_nonempty (s : Finset ι) (w t : ι → ℝ) (q : ℝ)
    (hq : 0 ≤ q) (h : q < ∑ i ∈ s, w i) :
    (crossingTimes s w t q).Nonempty := by
  classical
  have hs : s.Nonempty := by
    by_contra hn
    have he : s=∅ := Finset.not_nonempty_iff_eq_empty.mp hn
    simp [he] at h
    linarith
  let a := (s.image t).max' (Finset.image_nonempty.mpr hs)
  have ha : mass s w t a = ∑ i ∈ s, w i :=
    mass_all s w t a (fun i hi => Finset.le_max' _ _ (Finset.mem_image.mpr ⟨i,hi,rfl⟩))
  obtain ⟨i,hi,_,he⟩ := mass_at_discovery s w t a q hq (ha ▸ h : q < mass s w t a)
  exact ⟨t i,Finset.mem_image.mpr ⟨i,Finset.mem_filter.mpr ⟨hi,by rw [he,ha]; exact h⟩,rfl⟩⟩

def strictHit (s : Finset ι) (w t : ι → ℝ) (q : ℝ)
    (h : (crossingTimes s w t q).Nonempty) : ℝ :=
  (crossingTimes s w t q).min' h

theorem strictHit_crosses (s : Finset ι) (w t : ι → ℝ) (q : ℝ)
    (h : (crossingTimes s w t q).Nonempty) :
    q < mass s w t (strictHit s w t q h) := by
  have hm := Finset.min'_mem (crossingTimes s w t q) h
  obtain ⟨i,hi,he⟩ := Finset.mem_image.mp hm
  have hh := (Finset.mem_filter.mp hi).2
  change t i = strictHit s w t q h at he
  rwa [he] at hh

theorem strictHit_exact (s : Finset ι) (w t : ι → ℝ) (q a : ℝ)
    (hq : 0 ≤ q) (hw : ∀ i ∈ s, 0 ≤ w i)
    (h : (crossingTimes s w t q).Nonempty) :
    strictHit s w t q h ≤ a ↔ q < mass s w t a := by
  constructor
  · intro hl
    exact (strictHit_crosses s w t q h).trans_le (mass_mono s w t hw hl)
  · intro ha
    obtain ⟨i,hi,hia,he⟩ := mass_at_discovery s w t a q hq ha
    have hm : t i ∈ crossingTimes s w t q := Finset.mem_image.mpr
      ⟨i,Finset.mem_filter.mpr ⟨hi,by rw [he]; exact ha⟩,rfl⟩
    exact (Finset.min'_le _ _ hm).trans hia

theorem strictHit_tail_event (s : Finset ι) (w t : ι → ℝ) (q a : ℝ)
    (hq : 0 ≤ q) (hw : ∀ i ∈ s, 0 ≤ w i)
    (h : (crossingTimes s w t q).Nonempty) :
    a < strictHit s w t q h ↔ mass s w t a ≤ q := by
  rw [← not_le,strictHit_exact s w t q a hq hw h,not_lt]

theorem strictHit_dominated (s v : Finset ι) (w t : ι → ℝ) (q : ℝ)
    (hs : v ⊆ s) (hv : v.Nonempty) (hw : ∀ i ∈ s, 0 ≤ w i)
    (hq : 0 ≤ q) (h : q < ∑ i ∈ v, w i)
    (hh : (crossingTimes s w t q).Nonempty) :
    strictHit s w t q hh ≤ (v.image t).max' (Finset.image_nonempty.mpr hv) := by
  let a := (v.image t).max' (Finset.image_nonempty.mpr hv)
  have ha : mass v w t a = ∑ i ∈ v, w i :=
    mass_all v w t a (fun i hi => Finset.le_max' _ _ (Finset.mem_image.mpr ⟨i,hi,rfl⟩))
  have hle : mass v w t a ≤ mass s w t a := by
    unfold mass
    exact Finset.sum_le_sum_of_subset_of_nonneg hs (fun i hi _ => by split_ifs; exact hw i hi; exact le_rfl)
  apply (strictHit_exact s w t q a hq hw hh).2
  exact h.trans_le (ha ▸ hle)

-- Deterministic interpolation from any asymptotically cofinal sequence of indices
-- with a bounded consecutive tail ratio (dyadic sequence in the source).
theorem tail_interpolate (Z R : ℕ → ℝ) (L B : ℕ → ℕ) (C : ℝ)
    (hZ : ∀ n, 0 ≤ Z n) (hR : ∀ n, 0 < R n)
    (hZm : Antitone Z) (hRm : Antitone R)
    (hB : Tendsto B atTop atTop)
    (hbr : ∀ n, L (B n) ≤ n ∧ n ≤ L (B n+1))
    (hC : 0 ≤ C) (hrat : ∀ j, R (L j) ≤ C*R (L (j+1)))
    (hsub : Tendsto (fun j => Z (L j)/R (L j)) atTop (𝓝 0)) :
    Tendsto (fun n => Z n/R n) atTop (𝓝 0) := by
  have hbd : ∀ n, Z n/R n ≤ C*(Z (L (B n))/R (L (B n))) := by
    intro n
    have h1 := hZm (hbr n).1
    have h2 := hRm (hbr n).2
    have h3 := hrat (B n)
    apply (div_le_iff₀ (hR n)).2
    have h4 : Z (L (B n)) ≤ C*(Z (L (B n))/R (L (B n)))*R n := by
      have he : Z (L (B n)) = (Z (L (B n))/R (L (B n)))*R (L (B n)) := by field_simp [ne_of_gt (hR (L (B n)))]
      calc
        Z (L (B n)) = _ := he
        _ ≤ (Z (L (B n))/R (L (B n)))*(C*R n) :=
          mul_le_mul_of_nonneg_left (h3.trans (mul_le_mul_of_nonneg_left h2 hC))
            (div_nonneg (hZ _) (hR _).le)
        _ = _ := by ring
    exact h1.trans h4
  apply squeeze_zero (fun n => div_nonneg (hZ n) (hR n).le) hbd
  have h := (hsub.comp hB).const_mul C
  simpa using h

-- Actual threshold comparison at a potential tie.
theorem tie_strict (S H R Z θ : ℝ)
    (h : θ*H ≤ S) (hz : Z < θ*R) : θ*(H-R) < S-Z := by
  nlinarith

theorem below_eventual (S H θ : ℝ) (R Z : ℕ → ℝ)
    (hZ : ∀ n, 0 ≤ Z n)
    (hR : Tendsto R atTop (𝓝 0)) (h : S < θ*H) :
    ∀ᶠ n in atTop, S-Z n ≤ θ*(H-R n) := by
  have hlim : Tendsto (fun n => θ*(H-R n)) atTop (𝓝 (θ*H)) := by
    have hconst : Tendsto (fun _ : ℕ => H) atTop (𝓝 H) := tendsto_const_nhds
    have ht := (hconst.sub hR).const_mul θ
    simpa using ht
  filter_upwards [hlim.eventually_const_lt h] with n hn
  linarith [hZ n]

theorem above_eventual (S H θ : ℝ) (R Z : ℕ → ℝ)
    (hθ : 0 < θ) (hR : ∀ n, 0 < R n)
    (hZ : Tendsto (fun n => Z n/R n) atTop (𝓝 0)) (h : θ*H ≤ S) :
    ∀ᶠ n in atTop, θ*(H-R n) < S-Z n := by
  filter_upwards [hZ.eventually_lt_const hθ] with n hn
  exact tie_strict _ _ _ _ _ h ((div_lt_iff₀ (hR n)).1 hn)

def closedSet (S : ℝ → ℝ) (q : ℝ) : Set ℝ := {a | 0 ≤ a ∧ q ≤ S a}
def closedHit (S : ℝ → ℝ) (q : ℝ) : ℝ := sInf (closedSet S q)

theorem closedHit_below (S : ℝ → ℝ) (q a : ℝ)
    (ha : 0 ≤ a) (h : a < closedHit S q) : S a < q := by
  by_contra hn
  have hb : BddBelow (closedSet S q) := ⟨0,fun _ ha => ha.1⟩
  have hz : a ∈ closedSet S q := ⟨ha,le_of_not_gt hn⟩
  exact (not_lt_of_ge (csInf_le hb hz)) h

theorem closedHit_above (S : ℝ → ℝ) (q a : ℝ)
    (hm : Monotone S) (hn : (closedSet S q).Nonempty)
    (h : closedHit S q < a) : q ≤ S a := by
  obtain ⟨b,hb,hba⟩ := exists_lt_of_csInf_lt hn h
  exact hb.2.trans (hm hba.le)

-- Full deterministic convergence at closed crossing from rational-time tail convergence.
theorem closed_threshold_convergence (S : ℝ → ℝ) (H θ : ℝ)
    (R : ℕ → ℝ) (Z : ℕ → ℝ → ℝ) (U : ℕ → ℝ)
    (hθ : 0 < θ) (hm : Monotone S)
    (hn : (closedSet S (θ*H)).Nonempty)
    (hpositive : 0 < closedHit S (θ*H)) (hU : ∀ n, 0 ≤ U n)
    (hR : ∀ n, 0 < R n) (hRlim : Tendsto R atTop (𝓝 0))
    (hZ : ∀ n a, 0 ≤ Z n a)
    (hrat : ∀ a : ℚ, 0 < a → Tendsto (fun n => Z n (a:ℝ)/R n) atTop (𝓝 0))
    (hinv : ∀ n a, 0 ≤ a → (a < U n ↔ S a-Z n a ≤ θ*(H-R n))) :
    Tendsto U atTop (𝓝 (closedHit S (θ*H))) := by
  apply tendsto_order.mpr
  constructor
  · intro a ha
    by_cases hneg : a < 0
    · exact Eventually.of_forall (fun n => hneg.trans_le (hU n))
    · obtain ⟨b,hab,hbu⟩ := exists_rat_btwn ha
      have hb : 0 ≤ (b:ℝ) := (le_of_not_gt hneg).trans hab.le
      have hmass := closedHit_below S (θ*H) (b:ℝ) hb hbu
      have hbE := below_eventual (S (b:ℝ)) H θ R (fun n => Z n (b:ℝ))
        (fun n => hZ n _) hRlim hmass
      filter_upwards [hbE] with n h
      exact hab.trans ((hinv n _ hb).2 h)
  · intro a ha
    obtain ⟨b,hub,hba⟩ := exists_rat_btwn ha
    have hb : 0 < (b:ℝ) := hpositive.trans hub
    have hbr : 0 < b := by exact_mod_cast hb
    have hmass := closedHit_above S (θ*H) (b:ℝ) hm hn hub
    have hE := above_eventual (S (b:ℝ)) H θ R (fun n => Z n (b:ℝ)) hθ hR (hrat b hbr) hmass
    filter_upwards [hE] with n h
    have hnlt : ¬ (b:ℝ) < U n := fun hlt => not_le_of_gt h ((hinv n _ hb.le).1 hlt)
    exact (le_of_not_gt hnlt).trans_lt hba


theorem strictHit_nonneg (s : Finset ι) (w t : ι → ℝ) (q : ℝ)
    (ht : ∀ i ∈ s, 0 ≤ t i) (h : (crossingTimes s w t q).Nonempty) :
    0 ≤ strictHit s w t q h := by
  apply Finset.le_min'
  intro x hx
  obtain ⟨i,hi,rfl⟩ := Finset.mem_image.mp hx
  exact ht i (Finset.mem_filter.mp hi).1

def prefixSet (n : ℕ) : Finset ℕ := Finset.range (n+1)
def prefixTotal (w : ℕ → ℝ) (n : ℕ) : ℝ := ∑ i ∈ prefixSet n, w i

theorem prefixTotal_pos (w : ℕ → ℝ) (hw : ∀ i, 0 < w i) (n : ℕ) :
    0 < prefixTotal w n := by
  apply Finset.sum_pos (fun i _ => hw i)
  exact ⟨0,by simp [prefixSet]⟩

theorem couponCrossingNonempty (w t : ℕ → ℝ) (θ : ℝ)
    (hw : ∀ i, 0 < w i) (hθ : 0 < θ) (hθ' : θ < 1) (n : ℕ) :
    (crossingTimes (prefixSet n) w t (θ*prefixTotal w n)).Nonempty := by
  have hp := prefixTotal_pos w hw n
  exact crossing_nonempty _ _ _ _ (mul_nonneg hθ.le hp.le) (by
    change θ*prefixTotal w n < prefixTotal w n
    nlinarith)

def couponTime (w t : ℕ → ℝ) (θ : ℝ)
    (hw : ∀ i, 0 < w i) (hθ : 0 < θ) (hθ' : θ < 1) (n : ℕ) : ℝ :=
  strictHit (prefixSet n) w t (θ*prefixTotal w n)
    (couponCrossingNonempty w t θ hw hθ hθ' n)

theorem actual_coupon_closed_limit (w t : ℕ → ℝ) (θ H : ℝ)
    (hw : ∀ i, 0 < w i) (ht : ∀ i, 0 ≤ t i)
    (hθ : 0 < θ) (hθ' : θ < 1)
    (S : ℝ → ℝ) (R : ℕ → ℝ) (Z : ℕ → ℝ → ℝ)
    (hm : Monotone S) (hn : (closedSet S (θ*H)).Nonempty)
    (hpositive : 0 < closedHit S (θ*H))
    (hR : ∀ n, 0 < R n) (hRlim : Tendsto R atTop (𝓝 0))
    (hZ : ∀ n a, 0 ≤ Z n a)
    (hT : ∀ n, prefixTotal w n = H-R n)
    (hS : ∀ n a, mass (prefixSet n) w t a = S a-Z n a)
    (hrat : ∀ a : ℚ, 0 < a → Tendsto (fun n => Z n (a:ℝ)/R n) atTop (𝓝 0)) :
    Tendsto (couponTime w t θ hw hθ hθ') atTop (𝓝 (closedHit S (θ*H))) := by
  apply closed_threshold_convergence S H θ R Z _ hθ hm hn hpositive
    (fun n => strictHit_nonneg _ _ _ _ (fun i _ => ht i) _) hR hRlim hZ hrat
  intro n a _
  have h := strictHit_tail_event (prefixSet n) w t (θ*prefixTotal w n) a
    (mul_nonneg hθ.le (prefixTotal_pos w hw n).le) (fun i _ => (hw i).le)
    (couponCrossingNonempty w t θ hw hθ hθ' n)
  exact h.trans (by rw [hT n,hS n a])


def masked (w t : ℕ → ℝ) (a : ℝ) (i : ℕ) : ℝ := if t i ≤ a then w i else 0
def fullTotal (w : ℕ → ℝ) : ℝ := ∑' i, w i
def fullMass (w t : ℕ → ℝ) (a : ℝ) : ℝ := ∑' i, masked w t a i
def remainingTotal (w : ℕ → ℝ) (n : ℕ) : ℝ := ∑' i, w (i+(n+1))
def usedTail (w t : ℕ → ℝ) (n : ℕ) (a : ℝ) : ℝ := ∑' i, masked w t a (i+(n+1))

theorem masked_bounds (w t : ℕ → ℝ) (hw : ∀ i, 0 ≤ w i) (a : ℝ) (i : ℕ) :
    0 ≤ masked w t a i ∧ masked w t a i ≤ w i := by
  unfold masked
  split_ifs
  · exact ⟨hw i,le_rfl⟩
  · exact ⟨le_rfl,hw i⟩

theorem masked_summable (w t : ℕ → ℝ) (hw : ∀ i, 0 ≤ w i)
    (hs : Summable w) (a : ℝ) : Summable (masked w t a) :=
  Summable.of_nonneg_of_le (fun i => (masked_bounds w t hw a i).1)
    (fun i => (masked_bounds w t hw a i).2) hs

theorem fullMass_mono (w t : ℕ → ℝ) (hw : ∀ i, 0 ≤ w i) (hs : Summable w) :
    Monotone (fullMass w t) := by
  intro a b hab
  apply Summable.tsum_le_tsum _ (masked_summable w t hw hs a) (masked_summable w t hw hs b)
  intro i
  unfold masked
  by_cases h : t i ≤ a
  · simp [h,h.trans hab]
  · simp [h]
    split_ifs <;> simp [hw i]

theorem total_split (w : ℕ → ℝ) (hs : Summable w) (n : ℕ) :
    prefixTotal w n + remainingTotal w n = fullTotal w :=
  hs.sum_add_tsum_nat_add (n+1)

theorem mass_split (w t : ℕ → ℝ) (hw : ∀ i, 0 ≤ w i) (hs : Summable w)
    (n : ℕ) (a : ℝ) :
    mass (prefixSet n) w t a + usedTail w t n a = fullMass w t a :=
  (masked_summable w t hw hs a).sum_add_tsum_nat_add (n+1)

theorem remaining_pos (w : ℕ → ℝ) (hw : ∀ i, 0 < w i) (hs : Summable w)
    (n : ℕ) : 0 < remainingTotal w n := by
  have hsum : Summable (fun i => w (i+(n+1))) := (summable_nat_add_iff _).2 hs
  exact (hw (0+(n+1))).trans_le (hsum.le_tsum 0 (fun i _ => (hw _).le))

theorem usedTail_bounds (w t : ℕ → ℝ) (hw : ∀ i, 0 ≤ w i)
    (hs : Summable w) (n : ℕ) (a : ℝ) :
    0 ≤ usedTail w t n a ∧ usedTail w t n a ≤ remainingTotal w n := by
  constructor
  · exact tsum_nonneg (fun i => (masked_bounds w t hw a _).1)
  · exact Summable.tsum_le_tsum (fun i => (masked_bounds w t hw a _).2)
      ((summable_nat_add_iff _).2 (masked_summable w t hw hs a))
      ((summable_nat_add_iff _).2 hs)

theorem remaining_tendsto_zero (w : ℕ → ℝ) (hs : Summable w) :
    Tendsto (remainingTotal w) atTop (𝓝 0) := by
  have hp : Tendsto (prefixTotal w) atTop (𝓝 (fullTotal w)) :=
    (Filter.tendsto_add_atTop_iff_nat 1).2 hs.hasSum.tendsto_sum_nat
  have hconst : Tendsto (fun _ : ℕ => fullTotal w) atTop (𝓝 (fullTotal w)) := tendsto_const_nhds
  have hd : Tendsto (fun n => fullTotal w-prefixTotal w n) atTop (𝓝 0) := by simpa using hconst.sub hp
  apply hd.congr'
  exact Eventually.of_forall (fun n => by linarith [total_split w hs n])

theorem fullTotal_pos (w : ℕ → ℝ) (hw : ∀ i, 0 < w i) (hs : Summable w) :
    0 < fullTotal w := (hw 0).trans_le (hs.le_tsum 0 (fun i _ => (hw i).le))

theorem closedSet_nonempty_actual (w t : ℕ → ℝ) (hw : ∀ i, 0 < w i)
    (ht : ∀ i, 0 < t i) (hs : Summable w) (θ : ℝ) (hθ' : θ < 1) :
    (closedSet (fullMass w t) (θ*fullTotal w)).Nonempty := by
  have hH := fullTotal_pos w hw hs
  have hp : Tendsto (prefixTotal w) atTop (𝓝 (fullTotal w)) :=
    (Filter.tendsto_add_atTop_iff_nat 1).2 hs.hasSum.tendsto_sum_nat
  have he := hp.eventually_const_lt (show θ*fullTotal w < fullTotal w by nlinarith)
  obtain ⟨n,hn⟩ := Filter.eventually_atTop.mp he
  let s := prefixSet n
  have hsn : s.Nonempty := ⟨0,by simp [s,prefixSet]⟩
  let a := (s.image t).max' (Finset.image_nonempty.mpr hsn)
  have ha : a ∈ s.image t := Finset.max'_mem _ _
  obtain ⟨i,_,hi⟩ := Finset.mem_image.mp ha
  have hapos : 0 < a := hi ▸ ht i
  have hall := mass_all s w t a (fun j hj => Finset.le_max' _ _ (Finset.mem_image.mpr ⟨j,hj,rfl⟩))
  have htail := (usedTail_bounds w t (fun i => (hw i).le) hs n a).1
  have hsplit := mass_split w t (fun i => (hw i).le) hs n a
  change mass s w t a + usedTail w t n a = _ at hsplit
  rw [hall] at hsplit
  exact ⟨a,hapos.le,by
    have hz := hn n le_rfl
    change θ*fullTotal w < ∑ i ∈ s, w i at hz
    linarith⟩

theorem closedHit_positive_actual (w t : ℕ → ℝ) (hw : ∀ i, 0 < w i)
    (ht : ∀ i, 0 < t i) (hs : Summable w) (θ : ℝ) (hθ : 0 < θ) (hθ' : θ < 1) :
    0 < closedHit (fullMass w t) (θ*fullTotal w) := by
  have he := (remaining_tendsto_zero w hs).eventually_lt_const
    (show 0 < θ*fullTotal w from mul_pos hθ (fullTotal_pos w hw hs))
  obtain ⟨n,hn⟩ := Filter.eventually_atTop.mp he
  let s := prefixSet n
  have hsn : s.Nonempty := ⟨0,by simp [s,prefixSet]⟩
  let a := (s.image t).min' (Finset.image_nonempty.mpr hsn)
  have ha : a ∈ s.image t := Finset.min'_mem _ _
  obtain ⟨i,_,hi⟩ := Finset.mem_image.mp ha
  have hapos : 0 < a := hi ▸ ht i
  apply hapos.trans_le
  apply le_csInf (closedSet_nonempty_actual w t hw ht hs θ hθ')
  intro b hb
  by_contra hh
  have hlt : b < a := lt_of_not_ge hh
  have hm : mass s w t b=0 := by
    apply Finset.sum_eq_zero
    intro j hj
    have hle : a ≤ t j := Finset.min'_le _ _ (Finset.mem_image.mpr ⟨j,hj,rfl⟩)
    have hz : ¬ t j ≤ b := not_le_of_gt (hlt.trans_le hle)
    simp [hz]
  have hsplit := mass_split w t (fun i => (hw i).le) hs n b
  change mass s w t b + usedTail w t n b = _ at hsplit
  rw [hm,zero_add] at hsplit
  have htail := (usedTail_bounds w t (fun i => (hw i).le) hs n b).2
  have hbn := hb.2
  linarith [hn n le_rfl]

theorem summable_coupon_closed_limit (w t : ℕ → ℝ) (θ : ℝ)
    (hw : ∀ i, 0 < w i) (ht : ∀ i, 0 < t i) (hs : Summable w)
    (hθ : 0 < θ) (hθ' : θ < 1)
    (hrat : ∀ a : ℚ, 0 < a →
      Tendsto (fun n => usedTail w t n (a:ℝ)/remainingTotal w n) atTop (𝓝 0)) :
    Tendsto (couponTime w t θ hw hθ hθ') atTop
      (𝓝 (closedHit (fullMass w t) (θ*fullTotal w))) := by
  apply actual_coupon_closed_limit w t θ (fullTotal w) hw (fun i => (ht i).le) hθ hθ'
    (fullMass w t) (remainingTotal w) (usedTail w t)
    (fullMass_mono w t (fun i => (hw i).le) hs)
    (closedSet_nonempty_actual w t hw ht hs θ hθ')
    (closedHit_positive_actual w t hw ht hs θ hθ hθ')
    (remaining_pos w hw hs) (remaining_tendsto_zero w hs)
    (fun n a => (usedTail_bounds w t (fun i => (hw i).le) hs n a).1)
  · intro n; linarith [total_split w hs n]
  · intro n a; linarith [mass_split w t (fun i => (hw i).le) hs n a]
  · exact hrat

end
end ZipfQuorum

#print axioms ZipfQuorum.mass_mono
#print axioms ZipfQuorum.mass_all
#print axioms ZipfQuorum.mass_at_discovery
#print axioms ZipfQuorum.crossing_nonempty
#print axioms ZipfQuorum.strictHit_crosses
#print axioms ZipfQuorum.strictHit_exact
#print axioms ZipfQuorum.strictHit_tail_event
#print axioms ZipfQuorum.strictHit_dominated
#print axioms ZipfQuorum.tail_interpolate
#print axioms ZipfQuorum.tie_strict
#print axioms ZipfQuorum.below_eventual
#print axioms ZipfQuorum.above_eventual
#print axioms ZipfQuorum.closedHit_below
#print axioms ZipfQuorum.closedHit_above
#print axioms ZipfQuorum.closed_threshold_convergence
#print axioms ZipfQuorum.strictHit_nonneg
#print axioms ZipfQuorum.prefixTotal_pos
#print axioms ZipfQuorum.couponCrossingNonempty
#print axioms ZipfQuorum.actual_coupon_closed_limit
#print axioms ZipfQuorum.masked_bounds
#print axioms ZipfQuorum.masked_summable
#print axioms ZipfQuorum.fullMass_mono
#print axioms ZipfQuorum.total_split
#print axioms ZipfQuorum.mass_split
#print axioms ZipfQuorum.remaining_pos
#print axioms ZipfQuorum.usedTail_bounds
#print axioms ZipfQuorum.remaining_tendsto_zero
#print axioms ZipfQuorum.fullTotal_pos
#print axioms ZipfQuorum.closedSet_nonempty_actual
#print axioms ZipfQuorum.closedHit_positive_actual
#print axioms ZipfQuorum.summable_coupon_closed_limit
