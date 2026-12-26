import AldousStationary
import AldousProb
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Fintype.Pi
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
open scoped BigOperators Topology
open Filter
namespace AldousSamples
open AldousFourPoint
noncomputable section
set_option maxHeartbeats 1000000
set_option maxRecDepth 4096
set_option linter.unusedVariables false

def mass (x : Vec) (S : Finset (Fin 4)) : ℝ := ∑ v ∈ S, x v
def hitSet {k : ℕ} (S : Finset (Fin 4)) (f : Fin k → Fin 4) : Finset (Fin k) :=
  Finset.univ.filter fun i => f i ∈ S
def sampleWeight {k : ℕ} (x : Vec) (f : Fin k → Fin 4) : ℝ := ∏ i, x (f i)

theorem complement_mass (x : Vec) (S : Finset (Fin 4)) (hx : sum4 x=1) :
    mass x (Finset.univ \ S) = 1-mass x S := by
  classical
  unfold mass
  have h := Finset.sum_sdiff (f:=x) (Finset.subset_univ S)
  rw [sum_univ4, hx] at h
  linarith

theorem hit_fiber_pi {k : ℕ} (S : Finset (Fin 4)) (T : Finset (Fin k)) :
    (Finset.univ.filter (fun f : Fin k → Fin 4 => hitSet S f=T)) =
      Fintype.piFinset (fun i : Fin k => if i ∈ T then S else Finset.univ \ S) := by
  classical
  ext f
  simp only [Finset.mem_filter,Finset.mem_univ,true_and,Fintype.mem_piFinset]
  constructor
  · intro h i
    have he : (i ∈ hitSet S f) ↔ i ∈ T := by rw [h]
    simp only [hitSet,Finset.mem_filter,Finset.mem_univ,true_and] at he
    by_cases hi : i ∈ T
    · simp [hi,he.mpr hi]
    · have hnot : f i ∉ S := fun hs => hi (he.mp hs)
      simp [hi,hnot]
  · intro h
    ext i
    simp only [hitSet,Finset.mem_filter,Finset.mem_univ,true_and]
    by_cases hi : i ∈ T
    · have hh := h i
      simpa [hi] using hh
    · have hh := h i
      simpa [hi] using hh

theorem hit_fiber_weight {k : ℕ} (x : Vec) (S : Finset (Fin 4)) (T : Finset (Fin k))
    (hx : sum4 x=1) :
    (∑ f ∈ Finset.univ.filter (fun f : Fin k → Fin 4 => hitSet S f=T), sampleWeight x f) =
      (mass x S)^T.card*(1-mass x S)^(k-T.card) := by
  classical
  rw [hit_fiber_pi]
  unfold sampleWeight
  rw [← Finset.prod_univ_sum (fun i : Fin k => if i ∈ T then S else Finset.univ \ S) (fun _ v => x v)]
  have he : ∀ i : Fin k, (∑ v ∈ (if i ∈ T then S else Finset.univ \ S), x v) =
      if i ∈ T then mass x S else 1-mass x S := by
    intro i
    split
    · rfl
    · exact complement_mass x S hx
  simp_rw [he]
  rw [← Finset.prod_filter_mul_prod_filter_not (Finset.univ : Finset (Fin k)) (fun i => i∈T)]
  have h1 : (∏ i ∈ Finset.univ.filter (fun i : Fin k => i∈T),
      if i∈T then mass x S else 1-mass x S) = (mass x S)^T.card := by
    calc
      _ = ∏ _i ∈ T, mass x S := by
        apply Finset.prod_congr
        · ext i; simp
        · intro i hi; simp [hi]
      _ = _ := Finset.prod_const _
  have hc : (Finset.univ.filter fun i : Fin k => i∉T).card=k-T.card := by
    have hh := Finset.card_filter_add_card_filter_not (s:=(Finset.univ:Finset (Fin k))) (fun i => i∈T)
    have hT : (Finset.univ.filter fun i : Fin k => i∈T)=T := by ext i; simp
    rw [hT] at hh
    simp only [Finset.card_univ,Fintype.card_fin] at hh
    omega
  have h2 : (∏ i ∈ Finset.univ.filter (fun i : Fin k => i∉T),
      if i∈T then mass x S else 1-mass x S) = (1-mass x S)^(k-T.card) := by
    calc
      _ = ∏ _i ∈ Finset.univ.filter (fun i : Fin k => i∉T), (1-mass x S) := by
        apply Finset.prod_congr rfl
        intro i hi
        simp only [Finset.mem_filter,Finset.mem_univ,true_and] at hi
        simp [hi]
      _ = _ := by rw [Finset.prod_const,hc]
  rw [h1,h2]

theorem exact_count_weight {k : ℕ} (x : Vec) (S : Finset (Fin 4)) (m : ℕ) (hx : sum4 x=1) :
    (∑ f ∈ Finset.univ.filter (fun f : Fin k → Fin 4 => (hitSet S f).card=m), sampleWeight x f) =
    (Nat.choose k m:ℝ)*(mass x S)^m*(1-mass x S)^(k-m) := by
  classical
  rw [← Finset.sum_fiberwise _ (fun f : Fin k → Fin 4 => hitSet S f) (sampleWeight x)]
  have hT : ∀ T : Finset (Fin k),
      (∑ f ∈ (Finset.univ.filter (fun f : Fin k → Fin 4 => (hitSet S f).card=m)).filter
            (fun f => hitSet S f=T), sampleWeight x f) =
      if T.card=m then (mass x S)^m*(1-mass x S)^(k-m) else 0 := by
    intro T
    by_cases hc : T.card=m
    · have he : (Finset.univ.filter (fun f : Fin k → Fin 4 => (hitSet S f).card=m)).filter (fun f => hitSet S f=T) =
          Finset.univ.filter (fun f : Fin k → Fin 4 => hitSet S f=T) := by
        ext f
        simp only [Finset.mem_filter,Finset.mem_univ,true_and]
        constructor
        · exact And.right
        · intro hf; exact ⟨by rw [hf,hc],hf⟩
      rw [he,hit_fiber_weight x S T hx,hc,if_pos rfl]
    · have he : (Finset.univ.filter (fun f : Fin k → Fin 4 => (hitSet S f).card=m)).filter (fun f => hitSet S f=T) = ∅ := by
        ext f
        simp only [Finset.mem_filter,Finset.mem_univ,true_and,Finset.notMem_empty,iff_false]
        intro h
        exact hc (h.2 ▸ h.1)
      simp [he,hc]
  simp_rw [hT]
  rw [← Finset.sum_filter]
  have he : (Finset.univ.filter fun T : Finset (Fin k) => T.card=m) = (Finset.univ : Finset (Fin k)).powersetCard m := by
    ext T
    simp [Finset.mem_powersetCard]
  rw [he,Finset.sum_const,Finset.card_powersetCard,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul]
  ring

theorem at_least40_weight (x : Vec) (S : Finset (Fin 4)) (hx : sum4 x=1) :
    (∑ f ∈ Finset.univ.filter (fun f : Fin 66 → Fin 4 => 40≤(hitSet S f).card), sampleWeight x f) =
    F66 (mass x S) := by
  classical
  let T := Finset.univ.filter (fun f : Fin 66 → Fin 4 => 40≤(hitSet S f).card)
  have hmap : ∀ f ∈ T, (hitSet S f).card-40 ∈ Finset.range 27 := by
    intro f hf
    have hlarge : 40≤(hitSet S f).card := by simpa [T] using hf
    have hsmall : (hitSet S f).card≤66 := by
      simpa using Finset.card_le_card (Finset.subset_univ (hitSet S f))
    simp only [Finset.mem_range]
    omega
  change (∑ f ∈ T,sampleWeight x f)=_
  rw [← Finset.sum_fiberwise_of_maps_to hmap]
  unfold F66
  apply Finset.sum_congr rfl
  intro i hi
  have he : T.filter (fun f => (hitSet S f).card-40=i) =
      Finset.univ.filter (fun f : Fin 66 → Fin 4 => (hitSet S f).card=i+40) := by
    ext f
    simp only [T,Finset.mem_filter,Finset.mem_univ,true_and]
    omega
  rw [he,exact_count_weight x S (i+40) hx]

def nearSet (s : Fin 4) (i : Fin 5) : Finset (Fin 4) :=
  Finset.univ.filter fun t => (rankXor s t).val < i.val

theorem near_mass (x : Vec) (s : Fin 4) (i : Fin 5) : mass x (nearSet s i) = pref x s i := by
  unfold mass nearSet
  rw [Finset.sum_filter,sum_univ4]
  unfold sum4
  fin_cases s <;> fin_cases i
  · change 0+0+0+0 = (0:ℝ)
    ring
  · change x 0+0+0+0 = (x 0:ℝ)
    ring
  · change x 0+x 1+0+0 = (x 0+x 1:ℝ)
    ring
  · change x 0+x 1+x 2+0 = (x 0+x 1+x 2:ℝ)
    ring
  · change x 0+x 1+x 2+x 3 = (x 0+x 1+x 2+x 3:ℝ)
    ring
  · change 0+0+0+0 = (0:ℝ)
    ring
  · change 0+x 1+0+0 = (x 1:ℝ)
    ring
  · change x 0+x 1+0+0 = (x 1+x 0:ℝ)
    ring
  · change x 0+x 1+0+x 3 = (x 1+x 0+x 3:ℝ)
    ring
  · change x 0+x 1+x 2+x 3 = (x 1+x 0+x 3+x 2:ℝ)
    ring
  · change 0+0+0+0 = (0:ℝ)
    ring
  · change 0+0+x 2+0 = (x 2:ℝ)
    ring
  · change 0+0+x 2+x 3 = (x 2+x 3:ℝ)
    ring
  · change x 0+0+x 2+x 3 = (x 2+x 3+x 0:ℝ)
    ring
  · change x 0+x 1+x 2+x 3 = (x 2+x 3+x 0+x 1:ℝ)
    ring
  · change 0+0+0+0 = (0:ℝ)
    ring
  · change 0+0+0+x 3 = (x 3:ℝ)
    ring
  · change 0+0+x 2+x 3 = (x 3+x 2:ℝ)
    ring
  · change 0+x 1+x 2+x 3 = (x 3+x 2+x 1:ℝ)
    ring
  · change x 0+x 1+x 2+x 3 = (x 3+x 2+x 1+x 0:ℝ)
    ring

theorem nearSet_mono (s : Fin 4) {i j : Fin 5} (h : i≤j) : nearSet s i ⊆ nearSet s j := by
  intro t ht
  simp only [nearSet,Finset.mem_filter,Finset.mem_univ,true_and] at ht ⊢
  exact Nat.lt_of_lt_of_le ht h

theorem hitSet_mono {k : ℕ} {S T : Finset (Fin 4)} (h : S ⊆ T) (f : Fin k → Fin 4) :
    hitSet S f ⊆ hitSet T f := by
  intro i hi
  simp only [hitSet,Finset.mem_filter,Finset.mem_univ,true_and] at hi ⊢
  exact h hi

theorem hit_count_mono {k : ℕ} (s : Fin 4) {i j : Fin 5} (h : i≤j) (f : Fin k → Fin 4) :
    (hitSet (nearSet s i) f).card≤(hitSet (nearSet s j) f).card :=
  Finset.card_le_card (hitSet_mono (nearSet_mono s h) f)

theorem nearSet_zero (s : Fin 4) : nearSet s 0=∅ := by
  ext t
  simp [nearSet]

theorem nearSet_four (s : Fin 4) : nearSet s 4=Finset.univ := by
  ext t
  simp only [nearSet,Finset.mem_filter,Finset.mem_univ,true_and,iff_true]
  exact (rankXor s t).isLt

theorem hit_count_zero (s : Fin 4) (f : Fin 66 → Fin 4) : (hitSet (nearSet s 0) f).card=0 := by
  simp [nearSet_zero,hitSet]

theorem hit_count_four (s : Fin 4) (f : Fin 66 → Fin 4) : (hitSet (nearSet s 4) f).card=66 := by
  simp [nearSet_four,hitSet]

def countNear (s : Fin 4) (i : Fin 5) (f : Fin 66 → Fin 4) : ℕ := (hitSet (nearSet s i) f).card

/-- The 40th closest sample's rank: first cumulative count reaching 40.
    Multiple copies of one vertex are counted separately. -/
def selectedRank (s : Fin 4) (f : Fin 66 → Fin 4) : Fin 4 :=
  if 40≤countNear s 1 f then 0 else
  if 40≤countNear s 2 f then 1 else
  if 40≤countNear s 3 f then 2 else 3

def selectedPoint (s : Fin 4) (f : Fin 66 → Fin 4) : Fin 4 :=
  rankXor s (selectedRank s f)

theorem selectedRank_spec (s : Fin 4) (f : Fin 66 → Fin 4) (r : Fin 4) :
    selectedRank s f=r ↔ 40≤countNear s (next r) f ∧ countNear s (prev r) f<40 := by
  have h01 : countNear s 0 f≤countNear s 1 f := hit_count_mono s (by decide) f
  have h12 : countNear s 1 f≤countNear s 2 f := hit_count_mono s (by decide) f
  have h23 : countNear s 2 f≤countNear s 3 f := hit_count_mono s (by decide) f
  have h34 : countNear s 3 f≤countNear s 4 f := hit_count_mono s (by decide) f
  have h0 : countNear s 0 f=0 := hit_count_zero s f
  have h4 : countNear s 4 f=66 := hit_count_four s f
  unfold selectedRank
  by_cases h1 : 40≤countNear s 1 f
  · rw [if_pos h1]
    fin_cases r
    · change (0:Fin 4)=0 ↔ 40≤countNear s 1 f ∧ countNear s 0 f<40
      simp [h1,h0]
    · change (0:Fin 4)=1 ↔ 40≤countNear s 2 f ∧ countNear s 1 f<40
      simp [show ¬ countNear s 1 f<40 by omega]
    · change (0:Fin 4)=2 ↔ 40≤countNear s 3 f ∧ countNear s 2 f<40
      simp [show ¬ countNear s 2 f<40 by omega]
    · change (0:Fin 4)=3 ↔ 40≤countNear s 4 f ∧ countNear s 3 f<40
      simp [show ¬ countNear s 3 f<40 by omega]
  · rw [if_neg h1]
    by_cases h2 : 40≤countNear s 2 f
    · rw [if_pos h2]
      fin_cases r
      · change (1:Fin 4)=0 ↔ 40≤countNear s 1 f ∧ countNear s 0 f<40
        simp [h1]
      · change (1:Fin 4)=1 ↔ 40≤countNear s 2 f ∧ countNear s 1 f<40
        simp [h2,show countNear s 1 f<40 by omega]
      · change (1:Fin 4)=2 ↔ 40≤countNear s 3 f ∧ countNear s 2 f<40
        simp [show ¬ countNear s 2 f<40 by omega]
      · change (1:Fin 4)=3 ↔ 40≤countNear s 4 f ∧ countNear s 3 f<40
        simp [show ¬ countNear s 3 f<40 by omega]
    · rw [if_neg h2]
      by_cases h3 : 40≤countNear s 3 f
      · rw [if_pos h3]
        fin_cases r
        · change (2:Fin 4)=0 ↔ 40≤countNear s 1 f ∧ countNear s 0 f<40
          simp [h1]
        · change (2:Fin 4)=1 ↔ 40≤countNear s 2 f ∧ countNear s 1 f<40
          simp [h2]
        · change (2:Fin 4)=2 ↔ 40≤countNear s 3 f ∧ countNear s 2 f<40
          simp [h3,show countNear s 2 f<40 by omega]
        · change (2:Fin 4)=3 ↔ 40≤countNear s 4 f ∧ countNear s 3 f<40
          simp [show ¬ countNear s 3 f<40 by omega]
      · rw [if_neg h3]
        fin_cases r
        · change (3:Fin 4)=0 ↔ 40≤countNear s 1 f ∧ countNear s 0 f<40
          simp [h1]
        · change (3:Fin 4)=1 ↔ 40≤countNear s 2 f ∧ countNear s 1 f<40
          simp [h2]
        · change (3:Fin 4)=2 ↔ 40≤countNear s 3 f ∧ countNear s 2 f<40
          simp [h3]
        · change (3:Fin 4)=3 ↔ 40≤countNear s 4 f ∧ countNear s 3 f<40
          simp [h4,show countNear s 3 f<40 by omega]

theorem selectedPoint_spec (s t : Fin 4) (f : Fin 66 → Fin 4) :
    selectedPoint s f=t ↔ 40≤countNear s (next (rankXor s t)) f ∧ countNear s (prev (rankXor s t)) f<40 := by
  rw [← selectedRank_spec]
  unfold selectedPoint
  constructor
  · intro h
    rw [← h,rank_involution]
  · intro h
    rw [h,rank_involution]

def actualJumpWeight (x : Vec) (s t : Fin 4) : ℝ :=
  ∑ f ∈ Finset.univ.filter (fun f : Fin 66 → Fin 4 => selectedPoint s f=t), sampleWeight x f

theorem rank_prev_next_mono (r : Fin 4) : prev r≤next r := by fin_cases r <;> decide

theorem actualJumpWeight_eq_transition (x : Vec) (s t : Fin 4) (hx : sum4 x=1) :
    actualJumpWeight x s t=transition F66 x s t := by
  classical
  let r := rankXor s t
  let P := Finset.univ.filter (fun f : Fin 66 → Fin 4 => 40≤countNear s (prev r) f)
  let N := Finset.univ.filter (fun f : Fin 66 → Fin 4 => 40≤countNear s (next r) f)
  have hPN : P ⊆ N := by
    intro f hf
    simp only [P,N,Finset.mem_filter,Finset.mem_univ,true_and] at hf ⊢
    exact hf.trans (hit_count_mono s (rank_prev_next_mono r) f)
  have he : (Finset.univ.filter (fun f : Fin 66 → Fin 4 => selectedPoint s f=t))=N\P := by
    ext f
    simp only [P,N,Finset.mem_filter,Finset.mem_univ,true_and,Finset.mem_sdiff]
    rw [selectedPoint_spec]
    dsimp [r]
    omega
  unfold actualJumpWeight
  rw [he]
  have hh := Finset.sum_sdiff (f:=sampleWeight x) hPN
  have hP : (∑ f ∈ P, sampleWeight x f) = F66 (pref x s (prev r)) := by
    unfold P countNear
    rw [at_least40_weight x _ hx,near_mass]
  have hN : (∑ f ∈ N, sampleWeight x f) = F66 (pref x s (next r)) := by
    unfold N countNear
    rw [at_least40_weight x _ hx,near_mass]
  rw [hP,hN] at hh
  change (∑ f ∈ N\P,sampleWeight x f)=F66 (pref x s (next r))-F66 (pref x s (prev r))
  linarith

theorem sampleWeight_total {k : ℕ} (x : Vec) (hx : sum4 x=1) :
    (∑ f : Fin k → Fin 4, sampleWeight x f)=1 := by
  unfold sampleWeight
  rw [← Fintype.prod_sum (fun (_ : Fin k) (v : Fin 4) => x v)]
  simp [sum_univ4,hx]

theorem sampleWeight_nonneg {k : ℕ} (x : Vec) (hp : ∀ t, 0≤x t) (f : Fin k → Fin 4) :
    0≤sampleWeight x f := Finset.prod_nonneg (fun i _ => hp (f i))

theorem actualJumpWeight_stochastic (x : Vec) (hx : sum4 x=1) (hp : ∀ t, 0<x t) :
    (∀ s t, 0<actualJumpWeight x s t) ∧ (∀ s, ∑ t, actualJumpWeight x s t=1) := by
  simp_rw [actualJumpWeight_eq_transition x _ _ hx]
  exact AldousProb.transition_positive_stochastic x hx hp

open AldousStationary
open MeasureTheory

def chart (z : Coords) : Vec := U+linComb z
def openBox (r : ℝ) : Set Coords := Set.univ.pi fun _ : Fin 3 => Set.Ioo (-r/4) (r/4)

theorem chart_normalized (z : Coords) : sum4 (chart z)=1 := by
  simp [chart,sum4_add,sum4_U,sum4_linComb]

theorem chart_bijective_on_normalized :
    Function.Injective chart ∧ ∀ x : Vec, sum4 x=1 → ∃ z, chart z=x := by
  constructor
  · intro z y h
    have hh : linComb z=linComb y := add_left_cancel h
    funext i
    rw [← coeff_linComb i z,← coeff_linComb i y,hh]
  · intro x hx
    exact ⟨fun i => coeff i (x-U),(normalized_repr x hx).symm⟩

theorem box_volume_pos (r : ℝ) (hr : 0<r) : 0 < volume (openBox r) := by
  unfold openBox
  rw [volume_pi_pi]
  simp only [Real.volume_Ioo,Finset.prod_const,Finset.card_univ,Fintype.card_fin]
  exact ENNReal.pow_pos (ENNReal.ofReal_pos.mpr (by linarith)) 3

theorem box_in_euclidean_ball (r : ℝ) (hr : 0<r) (z : Coords) (hz : z∈openBox r) :
    sqNorm (chart z-U)<r^2 := by
  have he : chart z-U=linComb z := by unfold chart; abel
  rw [he,parseval _ (sum4_linComb z)]
  have h0 : aCoeff (linComb z)=z 0 := coeff_linComb 0 z
  have h1 : bCoeff (linComb z)=z 1 := coeff_linComb 1 z
  have h2 : cCoeff (linComb z)=z 2 := coeff_linComb 2 z
  rw [h0,h1,h2]
  have hb : ∀ i, -r/4<z i ∧ z i<r/4 := fun i => Set.mem_pi.mp hz i (Set.mem_univ _)
  have hs : ∀ i, (z i)^2<(r/4)^2 := by
    intro i
    obtain ⟨ha,hb⟩ := hb i
    nlinarith [mul_pos (show 0<r/4-z i by linarith) (show 0<r/4+z i by linarith)]
  nlinarith [hs 0,hs 1,hs 2,sq_nonneg r]

theorem uniform_has_four_support : (Finset.univ.filter fun i : Fin 4 => U i≠0).card=4 := by
  have h : ∀ i : Fin 4, U i≠0 := by intro i; norm_num [U]
  simp [h]

/-- Unconditional attracting four-point iid-sample stationary iteration.
    The chart is an affine bijection onto the normalized hyperplane and
    its open coordinate box has positive three-dimensional volume. -/
theorem actual_order_statistic_open_basin :
    ∃ r : ℝ, 0<r ∧ r≤1/8 ∧ 0<volume (openBox r) ∧
      ∀ z∈openBox r,
        (∀ n : ℕ, sum4 (stationaryMap^[n] (chart z))=1 ∧
          (∀ t, 0<(stationaryMap^[n] (chart z)) t) ∧
          (∀ s t, 0<actualJumpWeight (stationaryMap^[n] (chart z)) s t) ∧
          rowAction (stationaryMap (stationaryMap^[n] (chart z)))
            (actualJumpWeight (stationaryMap^[n] (chart z))) = stationaryMap (stationaryMap^[n] (chart z)) ∧
          (∀ y : Vec, sum4 y=1 → rowAction y (actualJumpWeight (stationaryMap^[n] (chart z)))=y →
            y=stationaryMap (stationaryMap^[n] (chart z)))) ∧
        Tendsto (fun n : ℕ => stationaryMap^[n] (chart z)) atTop (nhds U) := by
  obtain ⟨r,hr,hr',hmap,hattract⟩ := actual_unique_attracting_ball
  refine ⟨r,hr,hr',box_volume_pos r hr,?_⟩
  intro z hz
  obtain ⟨hit,hlim⟩ := hattract (chart z) (chart_normalized z) (box_in_euclidean_ball r hr z hz)
  refine ⟨?_,hlim⟩
  intro n
  obtain ⟨hn,hpos,hbound,hstat,huniq⟩ := hit n
  have he : actualJumpWeight (stationaryMap^[n] (chart z)) =
      transition F66 (stationaryMap^[n] (chart z)) := by
    funext s t
    exact actualJumpWeight_eq_transition _ _ _ hn
  exact ⟨hn,hpos,(actualJumpWeight_stochastic _ hn hpos).1,
    by rw [he]; exact hstat,fun y hy hh => huniq y hy (by rwa [he] at hh)⟩

def simplexCoords : Set Coords := {z | ∀ t, 0≤chart z t}

def uniformSimplex : Measure Coords :=
  (volume simplexCoords)⁻¹ • volume.restrict simplexCoords

theorem openBox_subset_simplex (r : ℝ) (hr : 0<r) (hr' : r≤1/8) :
    openBox r ⊆ simplexCoords := by
  intro z hz
  have hpos := positive_of_small_sqNorm (chart z) r hr hr' (box_in_euclidean_ball r hr z hz)
  exact fun t => (hpos t).le

theorem simplex_volume_pos : 0<volume simplexCoords := by
  exact (box_volume_pos (1/8) (by norm_num)).trans_le
    (measure_mono (openBox_subset_simplex (1/8) (by norm_num) le_rfl))

theorem simplex_volume_ne_top : volume simplexCoords≠⊤ := by
  let B : Set Coords := Set.univ.pi (fun _ : Fin 3 => Set.Icc (-1:ℝ) 1)
  have hsub : simplexCoords ⊆ B := by
    intro z hz
    have hn := chart_normalized z
    let x := chart z
    have h0 : 0≤x 0 := hz 0
    have h1 : 0≤x 1 := hz 1
    have h2 : 0≤x 2 := hz 2
    have h3 : 0≤x 3 := hz 3
    have hsum : x 0+x 1+x 2+x 3=1 := hn
    have hc : ∀ i, coeff i x=z i := by
      intro i
      unfold x chart
      rw [coeff_add,coeff_U,coeff_linComb,zero_add]
    apply Set.mem_pi.mpr
    intro i hi
    fin_cases i
    · have hh : aCoeff x=z 0 := hc 0
      change -1≤z 0 ∧ z 0≤1
      unfold aCoeff at hh
      constructor <;> linarith
    · have hh : bCoeff x=z 1 := hc 1
      change -1≤z 1 ∧ z 1≤1
      unfold bCoeff at hh
      constructor <;> linarith
    · have hh : cCoeff x=z 2 := hc 2
      change -1≤z 2 ∧ z 2≤1
      unfold cCoeff at hh
      constructor <;> linarith
  have hv : volume B≠⊤ := by
    unfold B
    rw [volume_pi_pi]
    simp only [Real.volume_Icc,Finset.prod_const,Finset.card_univ,Fintype.card_fin]
    exact ENNReal.pow_ne_top ENNReal.ofReal_ne_top
  exact ne_of_lt ((measure_mono hsub).trans_lt (lt_top_iff_ne_top.mpr hv))

theorem uniformSimplex_probability : IsProbabilityMeasure uniformSimplex := by
  constructor
  unfold uniformSimplex
  rw [Measure.smul_apply,Measure.restrict_apply_univ,smul_eq_mul]
  exact ENNReal.inv_mul_cancel (ne_of_gt simplex_volume_pos) simplex_volume_ne_top

theorem uniformSimplex_openBox_pos (r : ℝ) (hr : 0<r) (hr' : r≤1/8) :
    0<uniformSimplex (openBox r) := by
  have hmeas : MeasurableSet (openBox r) :=
    MeasurableSet.pi (Set.to_countable _) (fun _ _ => measurableSet_Ioo)
  unfold uniformSimplex
  rw [Measure.smul_apply,Measure.restrict_apply hmeas,
    Set.inter_eq_left.mpr (openBox_subset_simplex r hr hr'),smul_eq_mul]
  exact ENNReal.mul_pos (ne_of_gt (ENNReal.inv_pos.mpr simplex_volume_ne_top)) (ne_of_gt (box_volume_pos r hr))

def supportCount (y : Vec) : ℕ := (Finset.univ.filter fun t : Fin 4 => y t≠0).card

theorem supportCount_U : supportCount U=4 := uniform_has_four_support

def PointOrUniformPair (y : Vec) : Prop :=
  (∃ i : Fin 4, ∀ t, y t = if t=i then 1 else 0) ∨
  (∃ i j : Fin 4, i≠j ∧ ∀ t, y t = if t=i ∨ t=j then 1/2 else 0)

theorem point_or_pair_support (y : Vec) (h : PointOrUniformPair y) : supportCount y≤2 := by
  classical
  rcases h with ⟨i,hi⟩|⟨i,j,hij,hij'⟩
  · unfold supportCount
    have hs : (Finset.univ.filter fun t : Fin 4 => y t≠0) ⊆ {i} := by
      intro t ht
      simp only [Finset.mem_filter,Finset.mem_univ,true_and] at ht
      rw [hi t] at ht
      by_contra hnot
      have hne : t≠i := by simpa using hnot
      exact ht (by simp [hne])
    exact (Finset.card_le_card hs).trans (by simp)
  · unfold supportCount
    have hs : (Finset.univ.filter fun t : Fin 4 => y t≠0) ⊆ {i,j} := by
      intro t ht
      simp only [Finset.mem_filter,Finset.mem_univ,true_and] at ht
      rw [hij' t] at ht
      by_contra hnot
      have hne : ¬(t=i ∨ t=j) := by simpa using hnot
      exact ht (by simp [hne])
    exact (Finset.card_le_card hs).trans (by simp [hij])

/-- A stronger negation of the almost-everywhere conclusion: even convergence
    to any distribution with at most two nonzero coordinates fails on a
    set of positive normalized coordinate-uniform simplex measure. -/
theorem not_ae_small_support_limit :
    ¬ ∀ᵐ z ∂uniformSimplex, ∃ y : Vec, supportCount y≤2 ∧
      Tendsto (fun n : ℕ => stationaryMap^[n] (chart z)) atTop (nhds y) := by
  obtain ⟨r,hr,hr',hvol,hattract⟩ := actual_order_statistic_open_basin
  intro h
  have hz := ae_iff.mp h
  have hsub : openBox r ⊆ {z | ¬∃ y : Vec, supportCount y≤2 ∧
      Tendsto (fun n : ℕ => stationaryMap^[n] (chart z)) atTop (nhds y)} := by
    intro z hz
    obtain ⟨_,hlim⟩ := hattract z hz
    rintro ⟨y,hy,hlim'⟩
    have he := tendsto_nhds_unique hlim hlim'
    rw [← he,supportCount_U] at hy
    omega
  exact (ne_of_gt (uniformSimplex_openBox_pos r hr hr')) (measure_mono_null hsub hz)

theorem conjecture5_false :
    ¬ ∀ᵐ z ∂uniformSimplex, ∃ y : Vec, PointOrUniformPair y ∧
      Tendsto (fun n : ℕ => stationaryMap^[n] (chart z)) atTop (nhds y) := by
  intro h
  apply not_ae_small_support_limit
  exact h.mono (fun z ⟨y,hy,hlim⟩ => ⟨y,point_or_pair_support y hy,hlim⟩)

/-- Any genuine globally chosen stationary-distribution mapping for these
    iid samples agrees with the explicit Cramer map along the attracting
    trajectories. This avoids assuming anything about the Cramer expression
    outside the certified local basin. -/
theorem conjecture5_false_for_any_stationary_mapping (Γ : Vec → Vec)
    (hΓ : ∀ x : Vec, sum4 x=1 → (∀ t, 0<x t) →
      sum4 (Γ x)=1 ∧ rowAction (Γ x) (actualJumpWeight x)=Γ x) :
    ¬ ∀ᵐ z ∂uniformSimplex, ∃ y : Vec, PointOrUniformPair y ∧
      Tendsto (fun n : ℕ => Γ^[n] (chart z)) atTop (nhds y) := by
  obtain ⟨r,hr,hr',hvol,hattract⟩ := actual_order_statistic_open_basin
  intro h
  have hz := ae_iff.mp h
  have hsub : openBox r ⊆ {z | ¬∃ y : Vec, PointOrUniformPair y ∧
      Tendsto (fun n : ℕ => Γ^[n] (chart z)) atTop (nhds y)} := by
    intro z hz
    obtain ⟨hit,hlim⟩ := hattract z hz
    have he : ∀ n : ℕ, Γ^[n] (chart z)=stationaryMap^[n] (chart z) := by
      intro n
      induction n with
      | zero => rfl
      | succ n ih =>
        rw [Function.iterate_succ_apply',Function.iterate_succ_apply',ih]
        obtain ⟨hn,hpos,hstoch,hstat,huniq⟩ := hit n
        obtain ⟨hGN,hGS⟩ := hΓ _ hn hpos
        exact huniq _ hGN hGS
    rintro ⟨y,hy,hlim'⟩
    simp_rw [he] at hlim'
    have hy' := point_or_pair_support y hy
    have hlim_eq := tendsto_nhds_unique hlim hlim'
    rw [← hlim_eq,supportCount_U] at hy'
    omega
  exact (ne_of_gt (uniformSimplex_openBox_pos r hr hr')) (measure_mono_null hsub hz)

end
end AldousSamples

#print axioms AldousSamples.complement_mass
#print axioms AldousSamples.hit_fiber_pi
#print axioms AldousSamples.hit_fiber_weight
#print axioms AldousSamples.exact_count_weight
#print axioms AldousSamples.at_least40_weight
#print axioms AldousSamples.near_mass
#print axioms AldousSamples.nearSet_mono
#print axioms AldousSamples.hitSet_mono
#print axioms AldousSamples.hit_count_mono
#print axioms AldousSamples.nearSet_zero
#print axioms AldousSamples.nearSet_four
#print axioms AldousSamples.hit_count_zero
#print axioms AldousSamples.hit_count_four
#print axioms AldousSamples.selectedRank_spec
#print axioms AldousSamples.selectedPoint_spec
#print axioms AldousSamples.rank_prev_next_mono
#print axioms AldousSamples.actualJumpWeight_eq_transition
#print axioms AldousSamples.sampleWeight_total
#print axioms AldousSamples.sampleWeight_nonneg
#print axioms AldousSamples.actualJumpWeight_stochastic
#print axioms AldousSamples.chart_normalized
#print axioms AldousSamples.chart_bijective_on_normalized
#print axioms AldousSamples.box_volume_pos
#print axioms AldousSamples.box_in_euclidean_ball
#print axioms AldousSamples.uniform_has_four_support
#print axioms AldousSamples.actual_order_statistic_open_basin
#print axioms AldousSamples.openBox_subset_simplex
#print axioms AldousSamples.simplex_volume_pos
#print axioms AldousSamples.simplex_volume_ne_top
#print axioms AldousSamples.uniformSimplex_probability
#print axioms AldousSamples.uniformSimplex_openBox_pos
#print axioms AldousSamples.supportCount_U
#print axioms AldousSamples.point_or_pair_support
#print axioms AldousSamples.not_ae_small_support_limit
#print axioms AldousSamples.conjecture5_false
#print axioms AldousSamples.conjecture5_false_for_any_stationary_mapping
