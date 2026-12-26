import Mathlib.Data.Rat.Cast.Order
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.SplitIfs

open scoped BigOperators
namespace EnergyAutarky

structure Job (T : ℕ) where
  release : ℕ
  deadline : ℕ
  length : ℕ
  energy : ℚ
  release_pos : 1 ≤ release
  deadline_le : deadline ≤ T
  length_pos : 0 < length
  valid : release + length ≤ deadline + 1
  energy_pos : 0 < energy

variable {T : ℕ}

def flexibility (j : Job T) : ℕ :=
  j.deadline + 2 - j.release - j.length

def OneChoice (j : Job T) : Prop :=
  j.release + j.length = j.deadline + 1

def TwoChoices (j : Job T) : Prop :=
  j.release + j.length = j.deadline

def LegalStart (j : Job T) (s : ℕ) : Prop :=
  j.release ≤ s ∧ s + j.length ≤ j.deadline + 1

-- Half-open activity is the source's inclusive integer interval [s,s+length-1].
def load (j : Job T) (s t : ℕ) : ℚ :=
  if s ≤ t ∧ t < s + j.length then j.energy else 0

def interior (j : Job T) (t : ℕ) : ℚ :=
  if j.release < t ∧ t < j.deadline then j.energy else 0

def endpointLoad (j : Job T) (v t : ℕ) : ℚ :=
  if v = t then j.energy else 0

def EndpointLegal (j : Job T) (v : ℕ) : Prop :=
  v = j.release ∨ v = j.deadline

def endpointOfStart (j : Job T) (s : ℕ) : ℕ :=
  if s = j.release then j.release else j.deadline

def startOfEndpoint (j : Job T) (v : ℕ) : ℕ :=
  if v = j.release then j.release else j.release + 1

theorem one_choice_iff_flexibility (j : Job T) :
    OneChoice j ↔ flexibility j = 1 := by
  have hv := j.valid
  unfold OneChoice flexibility
  omega

theorem two_choices_iff_flexibility (j : Job T) :
    TwoChoices j ↔ flexibility j = 2 := by
  have hv := j.valid
  unfold TwoChoices flexibility
  omega

theorem at_most_two_choices (j : Job T) (h : flexibility j ≤ 2) :
    OneChoice j ∨ TwoChoices j := by
  have hv := j.valid
  unfold flexibility at h
  unfold OneChoice TwoChoices
  omega

theorem one_choice_legal (j : Job T) (h : OneChoice j) (s : ℕ) :
    LegalStart j s ↔ s = j.release := by
  unfold OneChoice at h
  unfold LegalStart
  omega

theorem two_choices_legal (j : Job T) (h : TwoChoices j) (s : ℕ) :
    LegalStart j s ↔ s = j.release ∨ s = j.release + 1 := by
  unfold TwoChoices at h
  unfold LegalStart
  omega

theorem endpoint_of_legal_start (j : Job T) (s : ℕ) :
    EndpointLegal j (endpointOfStart j s) := by
  unfold EndpointLegal endpointOfStart
  split <;> simp

theorem legal_start_of_endpoint (j : Job T) (h : TwoChoices j) (v : ℕ) :
    LegalStart j (startOfEndpoint j v) := by
  rw [two_choices_legal j h]
  unfold startOfEndpoint
  split <;> simp

theorem endpoint_start_inverse (j : Job T) (h : TwoChoices j)
    (v : ℕ) (hv : EndpointLegal j v) :
    endpointOfStart j (startOfEndpoint j v) = v := by
  unfold EndpointLegal at hv
  unfold TwoChoices at h
  have hl := j.length_pos
  have hn : j.deadline ≠ j.release := by omega
  rcases hv with rfl | rfl
  · simp [endpointOfStart, startOfEndpoint]
  · simp [endpointOfStart, startOfEndpoint, hn]

theorem delayed_job_endpoint_identity (j : Job T) (h : TwoChoices j)
    (s t : ℕ) (hs : LegalStart j s) :
    load j s t = interior j t + endpointLoad j (endpointOfStart j s) t := by
  have hstarts := (two_choices_legal j h s).mp hs
  unfold TwoChoices at h
  have hl := j.length_pos
  rcases hstarts with rfl | rfl
  · simp only [load, interior, endpointLoad, endpointOfStart]
    split_ifs
    all_goals try simp
    all_goals exfalso
    all_goals omega
  · have hn : j.release + 1 ≠ j.release := by omega
    simp only [load, interior, endpointLoad, endpointOfStart, if_neg hn]
    split_ifs
    all_goals try simp
    all_goals exfalso
    all_goals omega

-- With b0=bc=bl=0 and unit efficiencies, the source recurrence
-- at charge 0 has a nonnegative next charge iff the slot load fits.
def noBatteryUpdate (b forecast energy : ℚ) : ℚ :=
  min 0 (b + min 0 (max 0 (forecast - energy) + min 0 (forecast - energy)))

theorem no_battery_zero_step (f e : ℚ) :
    0 ≤ noBatteryUpdate 0 f e ↔ e ≤ f := by
  unfold noBatteryUpdate
  by_cases h : 0 ≤ f - e
  · have hfe : e ≤ f := by linarith
    simp [hfe]
  · have hn : f - e ≤ 0 := le_of_not_ge h
    have hfe : ¬ e ≤ f := by intro he; apply h; linarith
    simp [max_eq_left hn, min_eq_right hn, hfe]

variable {F J : Type*} [Fintype F] [Fintype J]

def scheduleLoad (fixed : F → Job T) (flex : J → Job T)
    (s : F → ℕ) (u : J → ℕ) (t : ℕ) : ℚ :=
  (∑ i, load (fixed i) (s i) t) + ∑ i, load (flex i) (u i) t

def baseline (fixed : F → Job T) (flex : J → Job T) (t : ℕ) : ℚ :=
  (∑ i, load (fixed i) (fixed i).release t) + ∑ i, interior (flex i) t

def orientationLoad (flex : J → Job T) (v : J → ℕ) (t : ℕ) : ℚ :=
  ∑ i, endpointLoad (flex i) (v i) t

theorem total_load_identity (fixed : F → Job T) (flex : J → Job T)
    (hf : ∀ i, OneChoice (fixed i)) (hg : ∀ i, TwoChoices (flex i))
    (s : F → ℕ) (u : J → ℕ)
    (hs : ∀ i, LegalStart (fixed i) (s i))
    (hu : ∀ i, LegalStart (flex i) (u i)) (t : ℕ) :
    scheduleLoad fixed flex s u t =
      baseline fixed flex t + orientationLoad flex (fun i => endpointOfStart (flex i) (u i)) t := by
  classical
  have ef : (∑ i, load (fixed i) (s i) t) =
      ∑ i, load (fixed i) (fixed i).release t := by
    apply Finset.sum_congr rfl
    intro i hi
    rw [(one_choice_legal (fixed i) (hf i) (s i)).mp (hs i)]
  have eg : (∑ i, load (flex i) (u i) t) =
      (∑ i, interior (flex i) t) +
      ∑ i, endpointLoad (flex i) (endpointOfStart (flex i) (u i)) t := by
    rw [← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i hi
    exact delayed_job_endpoint_identity (flex i) (hg i) (u i) t (hu i)
  unfold scheduleLoad baseline orientationLoad
  rw [ef, eg]
  ring

def ScheduleFeasible (fixed : F → Job T) (flex : J → Job T)
    (forecast : ℕ → ℚ) : Prop :=
  ∃ (s : F → ℕ) (u : J → ℕ),
    (∀ i, LegalStart (fixed i) (s i)) ∧
    (∀ i, LegalStart (flex i) (u i)) ∧
    ∀ t, 1 ≤ t → t ≤ T → scheduleLoad fixed flex s u t ≤ forecast t

def OrientationFeasible (flex : J → Job T) (capacity : ℕ → ℚ) : Prop :=
  ∃ v : J → ℕ, (∀ i, EndpointLegal (flex i) (v i)) ∧
    ∀ t, 1 ≤ t → t ≤ T → orientationLoad flex v t ≤ capacity t

theorem schedule_iff_orientation (fixed : F → Job T) (flex : J → Job T)
    (hf : ∀ i, OneChoice (fixed i)) (hg : ∀ i, TwoChoices (flex i))
    (forecast : ℕ → ℚ) :
    ScheduleFeasible fixed flex forecast ↔
      OrientationFeasible flex (fun t => forecast t - baseline fixed flex t) := by
  constructor
  · rintro ⟨s, u, hs, hu, hcap⟩
    refine ⟨fun i => endpointOfStart (flex i) (u i),
      fun i => endpoint_of_legal_start (flex i) (u i), ?_⟩
    intro t ht hT
    have h := hcap t ht hT
    rw [total_load_identity fixed flex hf hg s u hs hu t] at h
    linarith
  · rintro ⟨v, hv, hcap⟩
    let s : F → ℕ := fun i => (fixed i).release
    let u : J → ℕ := fun i => startOfEndpoint (flex i) (v i)
    have hs : ∀ i, LegalStart (fixed i) (s i) :=
      fun i => (one_choice_legal (fixed i) (hf i) (s i)).mpr rfl
    have hu : ∀ i, LegalStart (flex i) (u i) :=
      fun i => legal_start_of_endpoint (flex i) (hg i) (v i)
    have heq : (fun i => endpointOfStart (flex i) (u i)) = v := by
      funext i
      exact endpoint_start_inverse (flex i) (hg i) (v i) (hv i)
    refine ⟨s, u, hs, hu, ?_⟩
    intro t ht hT
    have h := hcap t ht hT
    rw [total_load_identity fixed flex hf hg s u hs hu t, heq]
    linarith

-- The converse graph-to-job construction; vertices are the time slots
-- and an arbitrary finite edge index type allows parallel weighted edges.
def edgeJob (a b : ℕ) (w : ℚ) (ha : 1 ≤ a) (hab : a < b)
    (hb : b ≤ T) (hw : 0 < w) : Job T where
  release := a
  deadline := b
  length := b - a
  energy := w
  release_pos := ha
  deadline_le := hb
  length_pos := by omega
  valid := by omega
  energy_pos := hw

theorem edge_job_two_choices (a b : ℕ) (w : ℚ) (ha : 1 ≤ a)
    (hab : a < b) (hb : b ≤ T) (hw : 0 < w) :
    TwoChoices (edgeJob a b w ha hab hb hw) := by
  simp only [TwoChoices, edgeJob]
  omega

abbrev noFixed (T : ℕ) : Empty → Job T := fun e => nomatch e

def edgeJobs (a b : J → ℕ) (w : J → ℚ)
    (ha : ∀ i, 1 ≤ a i) (hab : ∀ i, a i < b i)
    (hb : ∀ i, b i ≤ T) (hw : ∀ i, 0 < w i) : J → Job T :=
  fun i => edgeJob (a i) (b i) (w i) (ha i) (hab i) (hb i) (hw i)

theorem graph_to_schedule_iff (a b : J → ℕ) (w : J → ℚ)
    (ha : ∀ i, 1 ≤ a i) (hab : ∀ i, a i < b i)
    (hb : ∀ i, b i ≤ T) (hw : ∀ i, 0 < w i) (capacity : ℕ → ℚ) :
    let jobs := edgeJobs a b w ha hab hb hw
    let fixed := noFixed T
    ScheduleFeasible fixed jobs (fun t => baseline fixed jobs t + capacity t) ↔
      ∃ v : J → ℕ, (∀ i, v i = a i ∨ v i = b i) ∧
        ∀ (t : ℕ), 1 ≤ t → t ≤ T →
          (∑ i, if v i = t then w i else 0) ≤ capacity t := by
  dsimp only
  let jobs := edgeJobs a b w ha hab hb hw
  let fixed := noFixed T
  have hf : ∀ i, OneChoice (fixed i) := fun i => nomatch i
  have hg : ∀ i, TwoChoices (jobs i) :=
    fun i => edge_job_two_choices (a i) (b i) (w i) (ha i) (hab i) (hb i) (hw i)
  rw [schedule_iff_orientation fixed jobs hf hg]
  have hc : (fun t => baseline fixed jobs t + capacity t - baseline fixed jobs t) = capacity := by
    funext t
    ring
  rw [hc]
  rfl

#print axioms one_choice_iff_flexibility
#print axioms two_choices_iff_flexibility
#print axioms at_most_two_choices
#print axioms delayed_job_endpoint_identity
#print axioms no_battery_zero_step
#print axioms total_load_identity
#print axioms schedule_iff_orientation
#print axioms graph_to_schedule_iff

end EnergyAutarky
