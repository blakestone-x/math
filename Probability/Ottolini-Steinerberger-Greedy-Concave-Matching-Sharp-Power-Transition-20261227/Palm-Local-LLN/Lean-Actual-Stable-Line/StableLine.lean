import Mathlib.Data.Finset.Max
import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.Tactic

open Finset
open scoped BigOperators
open MeasureTheory Set

namespace StableLine

noncomputable section
set_option linter.unusedSectionVars false

variable {R B : Type*} [Fintype R] [DecidableEq R] [Fintype B] [DecidableEq B]

def Stable (r : R → ℝ) (b : B → ℝ) (σ : R ≃ B) : Prop :=
  ∀ i j, ¬ (|r i-b j| < |r i-b (σ i)| ∧
            |r i-b j| < |r (σ.symm j)-b j|)

def redWithin (r : R → ℝ) (a z : ℝ) : Finset R :=
  univ.filter fun i => a≤r i ∧ r i≤z

def blueWithin (b : B → ℝ) (a z : ℝ) : Finset B :=
  univ.filter fun j => a≤b j ∧ b j≤z

def badWithin (r : R → ℝ) (b : B → ℝ) (σ : R ≃ B) (u v l : ℝ) : Finset R :=
  (redWithin r u v).filter fun i => l < |r i-b (σ i)|

theorem mem_redWithin (r : R → ℝ) (a z : ℝ) (i : R) :
    i∈redWithin r a z ↔ a≤r i ∧ r i≤z := by simp [redWithin]

theorem mem_blueWithin (b : B → ℝ) (a z : ℝ) (j : B) :
    j∈blueWithin b a z ↔ a≤b j ∧ b j≤z := by simp [blueWithin]

theorem mem_badWithin (r : R → ℝ) (b : B → ℝ) (σ : R ≃ B) (u v l : ℝ) (i : R) :
    i∈badWithin r b σ u v l ↔
      (u≤r i ∧ r i≤v) ∧ l< |r i-b (σ i)| := by simp [badWithin,mem_redWithin]

/-- If endpoints are both badly matched, every intervening blue partner
lies between them, by actual blocking-pair stability. -/
theorem intervening_blue_partner (r : R → ℝ) (b : B → ℝ) (σ : R ≃ B)
    (hs : Stable r b σ) (a z : R) (l : ℝ) (j : B)
    (hab : r a≤b j) (hbz : b j≤r z) (hwidth : r z-r a≤l)
    (ha : l< |r a-b (σ a)|) (hz : l< |r z-b (σ z)|) :
    r a≤r (σ.symm j) ∧ r (σ.symm j)≤r z := by
  constructor
  · by_contra! h
    apply hs a j
    rw [abs_of_nonpos (sub_nonpos.mpr hab),
      abs_of_nonpos (sub_nonpos.mpr (by linarith : r (σ.symm j)≤b j))]
    constructor <;> linarith
  · by_contra! h
    apply hs z j
    rw [abs_of_nonneg (sub_nonneg.mpr hbz),
      abs_of_nonneg (sub_nonneg.mpr (by linarith : b j≤r (σ.symm j)))]
    constructor <;> linarith

/-- A blue point between the bad extremes has a nonbad inner red partner. -/
theorem intervening_partner_not_bad (r : R → ℝ) (b : B → ℝ) (σ : R ≃ B)
    (hs : Stable r b σ) (a z : R) (l : ℝ) (j : B)
    (hab : r a≤b j) (hbz : b j≤r z) (hwidth : r z-r a≤l)
    (ha : l< |r a-b (σ a)|) (hz : l< |r z-b (σ z)|) :
    |r (σ.symm j)-b (σ (σ.symm j))|≤l := by
  obtain ⟨h1,h2⟩ := intervening_blue_partner r b σ hs a z l j hab hbz hwidth ha hz
  rw [σ.apply_symm_apply]
  exact abs_sub_le_iff.mpr ⟨by linarith,by linarith⟩

/-- Exact finite extremal-bad-point discrepancy certificate. Actual labelled
red/blue points, arbitrary coincident positions and any stable bijection. -/
theorem bad_count_certificate (r : R → ℝ) (b : B → ℝ) (σ : R ≃ B)
    (hs : Stable r b σ) (u v l : ℝ) (hl : v-u≤l)
    (hne : (badWithin r b σ u v l).Nonempty) :
    ∃ a z : R, a∈badWithin r b σ u v l ∧ z∈badWithin r b σ u v l ∧
      r a≤r z ∧
      (badWithin r b σ u v l).card+(blueWithin b (r a) (r z)).card ≤
        (redWithin r (r a) (r z)).card := by
  classical
  obtain ⟨a,ha1,hmin⟩ := exists_min_image _ r hne
  obtain ⟨z,hz1,hmax⟩ := exists_max_image _ r hne
  have ha := (mem_badWithin r b σ u v l a).mp ha1
  have hz := (mem_badWithin r b σ u v l z).mp hz1
  have haw : r z-r a≤l := by linarith [ha.1.1,hz.1.2]
  let redBlue := (blueWithin b (r a) (r z)).image σ.symm
  have hsub1 : badWithin r b σ u v l ⊆ redWithin r (r a) (r z) := by
    intro i hi
    exact (mem_redWithin r _ _ i).mpr ⟨hmin i hi,hmax i hi⟩
  have hsub2 : redBlue⊆redWithin r (r a) (r z) := by
    intro i hi
    obtain ⟨j,hj,he⟩ := mem_image.mp hi
    subst i
    obtain ⟨h1,h2⟩ := (mem_blueWithin b _ _ j).mp hj
    exact (mem_redWithin r _ _ _).mpr
      (intervening_blue_partner r b σ hs a z l j h1 h2 haw ha.2 hz.2)
  have hdis : Disjoint (badWithin r b σ u v l) redBlue := by
    apply Finset.disjoint_left.mpr
    intro i hi hj0
    change i ∈ (blueWithin b (r a) (r z)).image σ.symm at hj0
    obtain ⟨j,hj,he⟩ := mem_image.mp hj0
    subst i
    obtain ⟨h1,h2⟩ := (mem_blueWithin b _ _ j).mp hj
    have hnot := intervening_partner_not_bad r b σ hs a z l j h1 h2 haw ha.2 hz.2
    exact (not_lt_of_ge hnot) ((mem_badWithin r b σ u v l _).mp hi).2
  have hcount := card_le_card (union_subset hsub1 hsub2)
  rw [card_union_of_disjoint hdis] at hcount
  have hc : redBlue.card = (blueWithin b (r a) (r z)).card :=
    card_image_of_injective _ σ.symm.injective
  rw [hc] at hcount
  exact ⟨a,z,ha1,hz1,hmin z hz1,hcount⟩

/-- Greedy chronological choice encoded by deletion ranks. At the first
endpoint's removal, the other was available; its edge was no shorter than
the chosen one. This condition includes equal-length ties. -/
def ChronologicalGreedy (r : R → ℝ) (b : B → ℝ) (σ : R ≃ B)
    (time : R → ℕ) : Prop :=
  Function.Injective time ∧
    (∀ i j, time i≤time (σ.symm j) → |r i-b (σ i)|≤|r i-b j|) ∧
    (∀ i j, time (σ.symm j)≤time i → |r (σ.symm j)-b j|≤|r i-b j|)

theorem greedy_is_stable (r : R → ℝ) (b : B → ℝ) (σ : R ≃ B) (time : R → ℕ)
    (hg : ChronologicalGreedy r b σ time) : Stable r b σ := by
  intro i j hh
  rcases le_total (time i) (time (σ.symm j)) with h|h
  · exact (not_lt_of_ge (hg.2.1 i j h)) hh.1
  · exact (not_lt_of_ge (hg.2.2 i j h)) hh.2

/-- Genuine chronological greedy minimality among every available pair:
when edge i is removed, any red k and blue j whose matching times are not
earlier are still available. -/
def FullGreedy (r : R → ℝ) (b : B → ℝ) (σ : R ≃ B) (time : R → ℕ) : Prop :=
  Function.Injective time ∧
    ∀ i k j, time i≤time k → time i≤time (σ.symm j) →
      |r i-b (σ i)|≤|r k-b j|

theorem fullGreedy_stable (r : R → ℝ) (b : B → ℝ) (σ : R ≃ B) (time : R → ℕ)
    (hg : FullGreedy r b σ time) : Stable r b σ := by
  apply greedy_is_stable r b σ time
  refine ⟨hg.1,?_,?_⟩
  · intro i j h
    exact hg.2 i i j le_rfl h
  · intro i j h
    simpa using hg.2 (σ.symm j) i j h le_rfl

/-- Indicator for the sliding interval [t,t+l] containing position x. -/
def window (x l : ℝ) : ℝ → ℝ := (Set.Icc (x-l) x).indicator (fun _ => 1)

theorem window_membership (x l t : ℝ) :
    window x l t = if t≤x ∧ x≤t+l then 1 else 0 := by
  unfold window
  have hh : t ∈ Set.Icc (x-l) x ↔ t≤x ∧ x≤t+l := by
    change x-l≤t ∧ t≤x ↔ _
    constructor
    · rintro ⟨h1,h2⟩; exact ⟨h2,by linarith⟩
    · rintro ⟨h1,h2⟩; exact ⟨by linarith,h1⟩
  simp [Set.indicator,hh]

theorem window_integrable (x l : ℝ) : Integrable (window x l) := by
  unfold window
  rw [integrable_indicator_iff measurableSet_Icc]
  exact integrableOn_const (hs := by rw [Real.volume_Icc]; exact ENNReal.ofReal_ne_top)

theorem integral_window (x l : ℝ) (hl : 0≤l) :
    (∫ t,window x l t)=l := by
  unfold window
  rw [integral_indicator_const 1 measurableSet_Icc,smul_eq_mul,mul_one,
    Real.volume_real_Icc_of_le (by linarith)]
  ring

theorem window_abs_diff (x y l t : ℝ) :
    |window x l t-window y l t| =
      window x l t+window y l t-
        2*((Set.Icc (x-l) x ∩ Set.Icc (y-l) y).indicator (fun _ => (1:ℝ)) t) := by
  unfold window
  by_cases hx : t∈Set.Icc (x-l) x <;> by_cases hy : t∈Set.Icc (y-l) y <;>
    norm_num [Set.indicator,hx,hy]

theorem window_inter_integrable (x y l : ℝ) :
    Integrable ((Set.Icc (x-l) x ∩ Set.Icc (y-l) y).indicator (fun _ => (1:ℝ))) := by
  rw [integrable_indicator_iff (measurableSet_Icc.inter measurableSet_Icc)]
  exact integrableOn_const (hs := ne_top_of_le_ne_top (by rw [Real.volume_Icc]; exact ENNReal.ofReal_ne_top)
    (measure_mono inter_subset_left))

theorem window_inter_integral (x y l : ℝ) :
    (∫ t,(Set.Icc (x-l) x ∩ Set.Icc (y-l) y).indicator (fun _ => (1:ℝ)) t)
      = max (l-|x-y|) 0 := by
  rw [integral_indicator_const 1 (measurableSet_Icc.inter measurableSet_Icc),
    smul_eq_mul,mul_one,Icc_inter_Icc,Real.volume_real_Icc]
  change max (min x y - max (x-l) (y-l)) 0 = _
  rcases le_total x y with h|h
  · rw [min_eq_left h,max_eq_right (by linarith : x-l≤y-l),abs_of_nonpos (by linarith : x-y≤0)]
    congr 1
    ring
  · rw [min_eq_right h,max_eq_left (by linarith : y-l≤x-l),abs_of_nonneg (by linarith : 0≤x-y)]
    congr 1
    ring

/-- Exact per-pair sliding-window integral, with coincident endpoints allowed. -/
theorem pair_sliding_integral (x y l : ℝ) (hl : 0≤l) :
    (∫ t,|window x l t-window y l t|)=2*min (|x-y|) l := by
  simp_rw [window_abs_diff]
  rw [integral_sub (f:=fun t => window x l t+window y l t)
    (g:=fun t => 2*((Set.Icc (x-l) x ∩ Set.Icc (y-l) y).indicator (fun _ => (1:ℝ)) t))
    ((window_integrable x l).add (window_integrable y l))
    ((window_inter_integrable x y l).const_mul 2),
    integral_add (window_integrable x l) (window_integrable y l),
    integral_const_mul,integral_window x l hl,integral_window y l hl,
    window_inter_integral]
  rcases le_total l |x-y| with h|h
  · rw [min_eq_right h,max_eq_right (by linarith : l-|x-y|≤0)]
    ring
  · rw [min_eq_left h,max_eq_left (by linarith : 0≤l-|x-y|)]
    ring

/-- Actual signed empirical window discrepancy as red count minus blue count.
Bijection reindexing makes it the sum of differences of matched indicators. -/
def signedWindow (r : R → ℝ) (b : B → ℝ) (l t : ℝ) :=
  (∑ i,window (r i) l t)-(∑ j,window (b j) l t)

theorem signedWindow_pair_sum (r : R → ℝ) (b : B → ℝ) (σ : R ≃ B) (l t : ℝ) :
    signedWindow r b l t=∑ i, (window (r i) l t-window (b (σ i)) l t) := by
  unfold signedWindow
  rw [Finset.sum_sub_distrib]
  congr 1
  symm
  exact Fintype.sum_equiv σ _ _ (fun i => rfl)

/-- Integrated discrepancy lower constraint for every perfect matching,
including unstable assignments. -/
theorem sliding_discrepancy (r : R → ℝ) (b : B → ℝ) (σ : R ≃ B)
    (l : ℝ) (hl : 0≤l) :
    (∫ t,|signedWindow r b l t|) ≤
      2*∑ i,min (|r i-b (σ i)|) l := by
  have hi (i : R) : Integrable (fun t => window (r i) l t-window (b (σ i)) l t) :=
    (window_integrable _ _).sub (window_integrable _ _)
  have hleft : Integrable (fun t => |signedWindow r b l t|) := by
    simp_rw [signedWindow_pair_sum r b σ l]
    exact (integrable_finset_sum univ (fun i _ => hi i)).abs
  have hright : Integrable (fun t => ∑ i, |window (r i) l t-window (b (σ i)) l t|) :=
    integrable_finset_sum univ (fun i _ => (hi i).abs)
  calc
    _ ≤ ∫ t,∑ i,|window (r i) l t-window (b (σ i)) l t| := by
      apply integral_mono hleft hright
      intro t
      change |signedWindow r b l t| ≤ ∑ i,|window (r i) l t-window (b (σ i)) l t|
      rw [signedWindow_pair_sum r b σ l t]
      exact Finset.abs_sum_le_sum_abs _ _
    _ = _ := by
      rw [integral_finset_sum univ (fun i _ => (hi i).abs),Finset.mul_sum]
      apply sum_congr rfl
      intro i hi
      exact pair_sliding_integral _ _ l hl

theorem red_card_window (r : R → ℝ) (l t : ℝ) :
    (∑ i,window (r i) l t) = (redWithin r t (t+l)).card := by
  simp_rw [window_membership]
  rw [←Finset.sum_filter]
  simp [redWithin]

theorem blue_card_window (b : B → ℝ) (l t : ℝ) :
    (∑ j,window (b j) l t) = (blueWithin b t (t+l)).card := by
  simp_rw [window_membership]
  rw [←Finset.sum_filter]
  simp [blueWithin]

theorem actual_card_discrepancy (r : R → ℝ) (b : B → ℝ) (σ : R ≃ B)
    (l : ℝ) (hl : 0≤l) :
    (∫ t,|((redWithin r t (t+l)).card : ℝ)-(blueWithin b t (t+l)).card|) ≤
      2*∑ i,min (|r i-b (σ i)|) l := by
  have h (t : ℝ) : signedWindow r b l t=
      ((redWithin r t (t+l)).card : ℝ)-(blueWithin b t (t+l)).card := by
    unfold signedWindow
    rw [red_card_window,blue_card_window]
  simp_rw [←h]
  exact sliding_discrepancy r b σ l hl

#print axioms mem_redWithin
#print axioms mem_blueWithin
#print axioms mem_badWithin
#print axioms intervening_blue_partner
#print axioms intervening_partner_not_bad
#print axioms bad_count_certificate
#print axioms greedy_is_stable
#print axioms fullGreedy_stable
#print axioms window_membership
#print axioms window_integrable
#print axioms integral_window
#print axioms window_abs_diff
#print axioms window_inter_integrable
#print axioms window_inter_integral
#print axioms pair_sliding_integral
#print axioms signedWindow_pair_sum
#print axioms sliding_discrepancy
#print axioms red_card_window
#print axioms blue_card_window
#print axioms actual_card_discrepancy

end
end StableLine
