-- Exact finite prepaid active queue, stopping drift and adaptive Bernoulli probe budgeting.
-- Finite-history expectation algebra; infinite branching termination, embedding and BKT asymptotics are prose.
import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Tactic
noncomputable section
namespace PrepaidQueue

structure Trial where
  prob : ℝ
  weight : ℝ

def Trial.prepay (t : Trial) : ℝ := t.prob*t.weight

structure State where
  active : List ℝ
  pending : List Trial

def activeMass (s : State) : ℝ := s.active.sum
def prepaidMass (s : State) : ℝ := (s.pending.map Trial.prepay).sum
def potential (s : State) : ℝ := activeMass s + prepaidMass s

def idle (a : List ℝ) : State := ⟨a, []⟩
def processing (a : List ℝ) (trials : List Trial) : State := ⟨a,trials⟩

theorem potential_idle (a : List ℝ) : potential (idle a)=a.sum := by
  simp [potential,activeMass,prepaidMass,idle]

theorem potential_start (lam w : ℝ) (a : List ℝ) (ts : List Trial)
    (h : (ts.map Trial.prepay).sum=lam*w) :
    potential (processing a ts) = potential (idle (w::a))+(lam-1)*w := by
  simp [potential,activeMass,prepaidMass,idle,processing,h]
  ring

theorem potential_yes (a : List ℝ) (t : Trial) (ts : List Trial) :
    potential (processing (a++[t.weight]) ts) =
      potential (processing a (t::ts))+(1-t.prob)*t.weight := by
  simp [potential,activeMass,prepaidMass,processing,Trial.prepay]
  ring

theorem potential_no (a : List ℝ) (t : Trial) (ts : List Trial) :
    potential (processing a ts) =
      potential (processing a (t::ts))-t.prob*t.weight := by
  simp [potential,activeMass,prepaidMass,processing,Trial.prepay]
  ring

theorem reveal_mean (a : List ℝ) (t : Trial) (ts : List Trial) :
    t.prob*potential (processing (a++[t.weight]) ts) +
      (1-t.prob)*potential (processing a ts) =
      potential (processing a (t::ts)) := by
  rw [potential_yes a t ts,potential_no a t ts]
  ring

inductive StopReason
  | hit | extinct | cutoff
  deriving DecidableEq

/-- Finite adaptive queue tree. Each parent start prepays all its Bernoulli trials; a reveal visits
exactly one trial, with independent Bernoulli probabilities conditional on its history. -/
inductive Run (lam : ℝ) : State → Type
  | stop (s : State) (reason : StopReason) : Run lam s
  | start (w : ℝ) (a : List ℝ) (ts : List Trial)
      (hmean : (ts.map Trial.prepay).sum=lam*w)
      (cont : Run lam (processing a ts)) : Run lam (idle (w::a))
  | reveal (a : List ℝ) (t : Trial) (ts : List Trial)
      (yes : Run lam (processing (a++[t.weight]) ts))
      (no : Run lam (processing a ts)) : Run lam (processing a (t::ts))

def Run.expect {lam : ℝ} {s : State} (r : Run lam s) (f : State → StopReason → ℝ) : ℝ :=
  match r with
  | .stop s reason => f s reason
  | .start _ _ _ _ cont => cont.expect f
  | .reveal _ t _ yes no => t.prob*yes.expect f+(1-t.prob)*no.expect f

def Run.charge {lam : ℝ} {s : State} (r : Run lam s) : ℝ :=
  match r with
  | .stop _ _ => 0
  | .start w _ _ _ cont => w+cont.charge
  | .reveal _ t _ yes no => t.prob*yes.charge+(1-t.prob)*no.charge

def Run.newMass {lam : ℝ} {s : State} (r : Run lam s) : ℝ :=
  match r with
  | .stop _ _ => 0
  | .start _ _ _ _ cont => cont.newMass
  | .reveal _ t _ yes no => t.prob*(t.weight+yes.newMass)+(1-t.prob)*no.newMass

theorem expected_prepay_drift {lam : ℝ} {s : State} (r : Run lam s) :
    r.expect (fun s _ => potential s)=potential s+(lam-1)*r.charge := by
  induction r with
  | stop s reason => simp [Run.expect,Run.charge]
  | start w a ts hmean cont ih =>
    simp only [Run.expect,Run.charge]
    rw [ih,potential_start lam w a ts hmean]
    ring
  | reveal a t ts yes no ihy ihn =>
    simp only [Run.expect,Run.charge]
    rw [ihy,ihn]
    calc
      _ = t.prob*potential (processing (a++[t.weight]) ts) +
        (1-t.prob)*potential (processing a ts) +
        (lam-1)*(t.prob*yes.charge+(1-t.prob)*no.charge) := by ring
      _ = _ := by rw [reveal_mean]

theorem activeMass_start (w : ℝ) (a : List ℝ) (ts : List Trial) :
    activeMass (idle (w::a)) = w+activeMass (processing a ts) := by
  simp [activeMass,idle,processing]

theorem activeMass_yes (a : List ℝ) (t : Trial) (ts : List Trial) :
    activeMass (processing (a++[t.weight]) ts)=
      activeMass (processing a (t::ts))+t.weight := by
  simp [activeMass,processing]

theorem activeMass_no (a : List ℝ) (t : Trial) (ts : List Trial) :
    activeMass (processing a ts)=activeMass (processing a (t::ts)) := rfl

theorem expected_discovered_accounting {lam : ℝ} {s : State} (r : Run lam s) :
    activeMass s+r.newMass = r.charge+r.expect (fun s _ => activeMass s) := by
  induction r with
  | stop s reason => simp [Run.expect,Run.charge,Run.newMass]
  | start w a ts hmean cont ih =>
    simp only [Run.expect,Run.charge,Run.newMass]
    rw [activeMass_start w a ts]
    linarith
  | reveal a t ts yes no ihy ihn =>
    simp only [Run.expect,Run.charge,Run.newMass]
    rw [activeMass_yes a t ts] at ihy
    rw [activeMass_no a t ts] at ihn
    linear_combination t.prob*ihy+(1-t.prob)*ihn

def Trial.good (C : ℝ) (t : Trial) : Prop :=
  0≤t.prob ∧ t.prob≤1 ∧ 0≤t.weight ∧ t.weight≤C

def State.good (C : ℝ) (s : State) : Prop :=
  (∀ w ∈ s.active, 0≤w ∧ w≤C) ∧ (∀ t ∈ s.pending, t.good C)

theorem activeMass_nonneg {C : ℝ} {s : State} (h : s.good C) : 0≤activeMass s := by
  unfold activeMass
  exact List.sum_nonneg (fun w hw => (h.1 w hw).1)

theorem prepaidMass_nonneg {C : ℝ} {s : State} (h : s.good C) : 0≤prepaidMass s := by
  unfold prepaidMass
  apply List.sum_nonneg
  intro z hz
  obtain ⟨t,ht,rfl⟩ := List.mem_map.mp hz
  exact mul_nonneg (h.2 t ht).1 (h.2 t ht).2.2.1

theorem potential_nonneg {C : ℝ} {s : State} (h : s.good C) : 0≤potential s :=
  add_nonneg (activeMass_nonneg h) (prepaidMass_nonneg h)

theorem activeMass_le_potential {C : ℝ} {s : State} (h : s.good C) : activeMass s≤potential s := by
  unfold potential
  linarith [prepaidMass_nonneg h]

def Run.Valid {lam : ℝ} {s : State} (r : Run lam s) (H C : ℝ) : Prop :=
  match r with
  | .stop s reason => match reason with
      | .hit => H≤potential s
      | .extinct => s.active=[] ∧ s.pending=[]
      | .cutoff => True
  | .start w a ts _ cont =>
      potential (idle (w::a)) < H ∧ 0≤w ∧ w≤C ∧
        (∀ t ∈ ts, t.good C) ∧ cont.Valid H C
  | .reveal a t ts yes no =>
      potential (processing a (t::ts)) < H ∧ t.good C ∧
        yes.Valid H C ∧ no.Valid H C

def Run.AllLeaves {lam : ℝ} {s : State} (r : Run lam s)
    (P : State → StopReason → Prop) : Prop :=
  match r with
  | .stop s reason => P s reason
  | .start _ _ _ _ cont => cont.AllLeaves P
  | .reveal _ _ _ yes no => yes.AllLeaves P ∧ no.AllLeaves P

theorem allLeaves_imp {lam : ℝ} {s : State} (r : Run lam s)
    {P Q : State → StopReason → Prop} (h : r.AllLeaves P)
    (hp : ∀ s k, P s k → Q s k) :
    r.AllLeaves Q := by
  induction r with
  | stop s reason => exact hp s reason h
  | start w a ts hm cont ih => exact ih h
  | reveal a t ts yes no ihy ihn => exact ⟨ihy h.1,ihn h.2⟩

theorem allLeaves_and {lam : ℝ} {s : State} (r : Run lam s)
    {P Q : State → StopReason → Prop} (hP : r.AllLeaves P) (hQ : r.AllLeaves Q) :
    r.AllLeaves (fun s k => P s k ∧ Q s k) := by
  induction r with
  | stop s reason => exact ⟨hP,hQ⟩
  | start w a ts hm cont ih => exact ih hP hQ
  | reveal a t ts yes no ihy ihn => exact ⟨ihy hP.1 hQ.1, ihn hP.2 hQ.2⟩

theorem expected_le_of_leaves {lam : ℝ} {s : State} (r : Run lam s) {H C : ℝ}
    (hv : r.Valid H C) (f g : State → StopReason → ℝ)
    (h : r.AllLeaves (fun s k => f s k≤g s k)) :
    r.expect f≤r.expect g := by
  induction r with
  | stop s reason => exact h
  | start w a ts hm cont ih => exact ih hv.2.2.2.2 h
  | reveal a t ts yes no ihy ihn =>
    simp only [Run.expect]
    exact add_le_add (mul_le_mul_of_nonneg_left (ihy hv.2.2.1 h.1) hv.2.1.1)
      (mul_le_mul_of_nonneg_left (ihn hv.2.2.2 h.2) (sub_nonneg.mpr hv.2.1.2.1))

theorem expect_const_mul {lam : ℝ} {s : State} (r : Run lam s)
    (a : ℝ) (f : State → StopReason → ℝ) :
    r.expect (fun s k => a*f s k)=a*r.expect f := by
  induction r with
  | stop s reason => rfl
  | start w a ts hm cont ih => exact ih
  | reveal a t ts yes no ihy ihn => simp only [Run.expect,ihy,ihn]; ring

theorem expect_congr {lam : ℝ} {s : State} (r : Run lam s)
    (f g : State → StopReason → ℝ) (h : r.AllLeaves (fun s k => f s k=g s k)) :
    r.expect f=r.expect g := by
  induction r with
  | stop s reason => exact h
  | start w a ts hm cont ih => exact ih h
  | reveal a t ts yes no ihy ihn => simp only [Run.expect,ihy h.1,ihn h.2]

theorem allLeaves_good {lam : ℝ} {s : State} (r : Run lam s) {H C : ℝ}
    (hv : r.Valid H C) (hg : s.good C) :
    r.AllLeaves (fun s _ => s.good C) := by
  induction r with
  | stop s reason => exact hg
  | start w a ts hm cont ih =>
    apply ih hv.2.2.2.2
    refine ⟨?_,hv.2.2.2.1⟩
    intro x hx
    exact hg.1 x (List.mem_cons_of_mem _ hx)
  | reveal a t ts yes no ihy ihn =>
    have hrest : ∀ u∈ts, u.good C := by
      intro u hu; exact hg.2 u (List.mem_cons_of_mem _ hu)
    refine ⟨ihy hv.2.2.1 ⟨?_,hrest⟩,ihn hv.2.2.2 ⟨hg.1,hrest⟩⟩
    intro w hw
    rcases List.mem_append.mp hw with ha | hw
    · exact hg.1 w ha
    · have he := List.mem_singleton.mp hw
      subst w
      exact hv.2.1.2.2

theorem allLeaves_valid_stop {lam : ℝ} {s : State} (r : Run lam s) {H C : ℝ}
    (hv : r.Valid H C) :
    r.AllLeaves (fun s reason => match reason with
      | .hit => H≤potential s
      | .extinct => s.active=[] ∧ s.pending=[]
      | .cutoff => True) := by
  induction r with
  | stop s reason => exact hv
  | start w a ts hm cont ih => exact ih hv.2.2.2.2
  | reveal a t ts yes no ihy ihn => exact ⟨ihy hv.2.2.1, ihn hv.2.2.2⟩

theorem allLeaves_cap {lam : ℝ} {s : State} (r : Run lam s) {H C : ℝ}
    (hlam : 1≤lam) (hC : 0≤C) (hv : r.Valid H C) (hs : potential s≤H+lam*C) :
    r.AllLeaves (fun s _ => potential s≤H+lam*C) := by
  induction r with
  | stop s reason => exact hs
  | start w a ts hm cont ih =>
    apply ih hv.2.2.2.2
    rw [potential_start lam w a ts hm]
    have h := mul_le_mul_of_nonneg_left hv.2.2.1 (sub_nonneg.mpr hlam)
    linarith [hv.1]
  | reveal a t ts yes no ihy ihn =>
    refine ⟨ihy hv.2.2.1 ?_, ihn hv.2.2.2 ?_⟩
    · rw [potential_yes a t ts]
      have h := mul_le_mul_of_nonneg_right (show 1-t.prob≤1 by linarith [hv.2.1.1]) hv.2.1.2.2.1
      have hh := mul_le_mul_of_nonneg_right hlam hC
      linarith [hv.1,hv.2.1.2.2.2]
    · rw [potential_no a t ts]
      have h := mul_nonneg hv.2.1.1 hv.2.1.2.2.1
      have hh := mul_nonneg (show 0≤lam by linarith) hC
      linarith [hv.1]

theorem allLeaves_prepay_cap {lam : ℝ} {s : State} (r : Run lam s) {H C : ℝ}
    (hlam : 0≤lam) (hv : r.Valid H C) (hs : prepaidMass s≤lam*C) :
    r.AllLeaves (fun s _ => prepaidMass s≤lam*C) := by
  induction r with
  | stop s reason => exact hs
  | start w a ts hm cont ih =>
    apply ih hv.2.2.2.2
    simp only [prepaidMass,processing,hm]
    exact mul_le_mul_of_nonneg_left hv.2.2.1 hlam
  | reveal a t ts yes no ihy ihn =>
    have h : (ts.map Trial.prepay).sum ≤ lam*C := by
      simp only [prepaidMass,processing,List.map_cons,List.sum_cons] at hs
      have hnon := mul_nonneg hv.2.1.1 hv.2.1.2.2.1
      unfold Trial.prepay at hs ⊢
      linarith
    exact ⟨ihy hv.2.2.1 h, ihn hv.2.2.2 h⟩

def Run.liveProb {lam : ℝ} {s : State} (r : Run lam s) : ℝ :=
  r.expect (fun _ reason => if reason=StopReason.extinct then 0 else 1)

def Run.hitProb {lam : ℝ} {s : State} (r : Run lam s) : ℝ :=
  r.expect (fun _ reason => if reason=StopReason.hit then 1 else 0)

theorem expected_potential_cap {lam : ℝ} {s : State} (r : Run lam s) {H C : ℝ}
    (hlam : 1≤lam) (hC : 0≤C) (hv : r.Valid H C) (hs : potential s≤H+lam*C) :
    r.expect (fun s _ => potential s) ≤ (H+lam*C)*r.liveProb := by
  unfold Run.liveProb
  rw [← expect_const_mul]
  apply expected_le_of_leaves r hv
  apply allLeaves_imp r (allLeaves_and r (allLeaves_cap r hlam hC hv hs) (allLeaves_valid_stop r hv))
  intro s reason h
  rcases reason with _ | _ | _
  · simpa using h.1
  · have hz : potential s=0 := by simp [potential,activeMass,prepaidMass,h.2.1,h.2.2]
    simp [hz]
  · simpa using h.1

theorem expected_charge_cap {lam : ℝ} {s : State} (r : Run lam s) {H C : ℝ}
    (hlam : 1<lam) (hC : 0≤C) (hv : r.Valid H C) (hs : potential s≤H+lam*C)
    (hg : s.good C) :
    r.charge ≤ (H+lam*C)*r.liveProb/(lam-1) := by
  have h := expected_potential_cap r hlam.le hC hv hs
  rw [expected_prepay_drift] at h
  apply (le_div_iff₀ (sub_pos.mpr hlam)).2
  linarith [potential_nonneg hg]

theorem expected_discovered_cap {lam : ℝ} {s : State} (r : Run lam s) {H C : ℝ}
    (hlam : 1<lam) (hC : 0≤C) (hv : r.Valid H C) (hs : potential s≤H+lam*C)
    (hg : s.good C) :
    activeMass s+r.newMass ≤ ((H+lam*C)/(lam-1)+(H+lam*C))*r.liveProb := by
  rw [expected_discovered_accounting]
  have h₁ := expected_charge_cap r hlam hC hv hs hg
  have h₂ := expected_potential_cap r hlam.le hC hv hs
  have h₃ : r.expect (fun s _ => activeMass s)≤r.expect (fun s _ => potential s) :=
    expected_le_of_leaves r hv _ _
      (allLeaves_imp r (allLeaves_good r hv hg) (fun _ _ h => activeMass_le_potential h))
  calc
    _ ≤ (H+lam*C)*r.liveProb/(lam-1)+(H+lam*C)*r.liveProb := add_le_add h₁ (h₃.trans h₂)
    _ = _ := by ring

theorem complete_live_eq_hit {lam : ℝ} {s : State} (r : Run lam s)
    (hc : r.AllLeaves (fun _ reason => reason≠StopReason.cutoff)) : r.liveProb=r.hitProb := by
  unfold Run.liveProb Run.hitProb
  apply expect_congr r
  apply allLeaves_imp r hc
  intro s reason h
  cases reason <;> simp_all

theorem completed_discovered_cap {lam : ℝ} {s : State} (r : Run lam s) {H C : ℝ}
    (hlam : 1<lam) (hC : 0≤C) (hv : r.Valid H C) (hs : potential s≤H+lam*C)
    (hg : s.good C) (hc : r.AllLeaves (fun _ reason => reason≠StopReason.cutoff)) :
    activeMass s+r.newMass ≤ ((H+lam*C)/(lam-1)+(H+lam*C))*r.hitProb := by
  rw [← complete_live_eq_hit r hc]
  exact expected_discovered_cap r hlam hC hv hs hg

theorem hit_frontier_mass {lam : ℝ} {s : State} (r : Run lam s) {H C : ℝ}
    (hlam : 0≤lam) (hv : r.Valid H C) (hs : prepaidMass s≤lam*C) :
    r.AllLeaves (fun s reason => reason=StopReason.hit → H-lam*C≤activeMass s) := by
  apply allLeaves_imp r (allLeaves_and r (allLeaves_prepay_cap r hlam hv hs) (allLeaves_valid_stop r hv))
  intro s reason h he
  subst reason
  rcases h with ⟨hpre,hpot⟩
  change H≤activeMass s+prepaidMass s at hpot
  linarith

theorem expect_constant {lam : ℝ} {s : State} (r : Run lam s) (c : ℝ) :
    r.expect (fun _ _ => c)=c := by
  induction r with
  | stop s reason => rfl
  | start _ _ _ _ _ ih => exact ih
  | reveal _ t _ _ _ ihy ihn => simp only [Run.expect,ihy,ihn]; ring

theorem allLeaves_true {lam : ℝ} {s : State} (r : Run lam s)
    (P : State → StopReason → Prop) (h : ∀ s k, P s k) : r.AllLeaves P := by
  induction r with
  | stop s reason => exact h s reason
  | start _ _ _ _ _ ih => exact ih
  | reveal _ _ _ _ _ ihy ihn => exact ⟨ihy,ihn⟩

theorem hitProb_bounds {lam : ℝ} {s : State} (r : Run lam s) {H C : ℝ}
    (hv : r.Valid H C) : 0≤r.hitProb ∧ r.hitProb≤1 := by
  unfold Run.hitProb
  have h₁ := expected_le_of_leaves r hv (fun _ _ => 0)
    (fun _ reason => if reason=StopReason.hit then 1 else 0)
    (allLeaves_true r _ (by intro s k; change (0:ℝ) ≤ (if k=StopReason.hit then 1 else 0); split_ifs <;> norm_num))
  have h₂ := expected_le_of_leaves r hv (fun _ reason => if reason=StopReason.hit then 1 else 0)
    (fun _ _ => 1) (allLeaves_true r _ (by intro s k; change (if k=StopReason.hit then 1 else 0) ≤ (1:ℝ); split_ifs <;> norm_num))
  rw [expect_constant] at h₁ h₂
  exact ⟨h₁,h₂⟩

section BinomialTrialList

variable {ι : Type*}

/-- One independent Bernoulli trial per available trial target of each type j. -/
def binomialTrials (types : List ι) (N : ι → ℕ) (p w : ι → ℝ) : List Trial :=
  types.flatMap fun j => List.replicate (N j) ⟨p j,w j⟩

theorem binomialTrials_prepay (types : List ι) (N : ι → ℕ) (p w : ι → ℝ) :
    ((binomialTrials types N p w).map Trial.prepay).sum =
      (types.map fun j => (N j:ℝ)*p j*w j).sum := by
  induction types with
  | nil => rfl
  | cons j js ih =>
    simp only [binomialTrials,List.flatMap_cons,List.map_append,List.sum_append]
    rw [show (List.map Trial.prepay (List.replicate (N j) ⟨p j,w j⟩)) =
      List.replicate (N j) (p j*w j) by simp [Trial.prepay], List.sum_replicate, nsmul_eq_mul]
    change (N j:ℝ)*(p j*w j) + ((binomialTrials js N p w).map Trial.prepay).sum = _
    rw [ih]
    simp only [List.map_cons,List.sum_cons]
    ring

theorem binomialTrials_good (types : List ι) (N : ι → ℕ) (p w : ι → ℝ) (C : ℝ)
    (hp : ∀ j∈types, 0≤p j ∧ p j≤1) (hw : ∀ j∈types, 0≤w j ∧ w j≤C)
    (t : Trial) (ht : t∈binomialTrials types N p w) : t.good C := by
  unfold binomialTrials at ht
  obtain ⟨j,hj,ht'⟩ := List.mem_flatMap.mp ht
  have he := List.eq_of_mem_replicate ht'
  subst t
  exact ⟨(hp j hj).1,(hp j hj).2,(hw j hj).1,(hw j hj).2⟩

theorem binomial_prepay_eigen (types : List ι) (N : ι → ℕ) (p w : ι → ℝ)
    (lam rootWeight : ℝ) (he : (types.map fun j => (N j:ℝ)*p j*w j).sum = lam*rootWeight) :
    ((binomialTrials types N p w).map Trial.prepay).sum = lam*rootWeight := by
  rw [binomialTrials_prepay,he]

end BinomialTrialList

end PrepaidQueue

namespace AdaptiveProbe

/-- Binary conditional-history tree for the probe budget. Silent observations can refine
the history without charging a probe or a hit. The charge at a probe is its conditional
expected discovered mass; branches describe its arbitrary subsequent observed history. -/
inductive Run
  | stop
  | observe (p : ℝ) (yes no : Run)
  | probe (p cost : ℝ) (yes no : Run)

def Run.expectedHits : Run → ℝ
  | .stop => 0
  | .observe p yes no => p*yes.expectedHits+(1-p)*no.expectedHits
  | .probe p _ yes no => p*(1+yes.expectedHits)+(1-p)*no.expectedHits

def Run.expectedCost : Run → ℝ
  | .stop => 0
  | .observe p yes no => p*yes.expectedCost+(1-p)*no.expectedCost
  | .probe p cost yes no => cost+p*yes.expectedCost+(1-p)*no.expectedCost

def Run.Valid (A : ℝ) : Run → Prop
  | .stop => True
  | .observe p yes no => 0≤p ∧ p≤1 ∧ yes.Valid A ∧ no.Valid A
  | .probe p cost yes no => 0≤p ∧ p≤1 ∧ cost≤A*p ∧ yes.Valid A ∧ no.Valid A

def Run.within : Run → ℕ → Prop
  | .stop, _ => True
  | .observe _ yes no, k => yes.within k ∧ no.within k
  | .probe _ _ yes no, k => 0<k ∧ yes.within (k-1) ∧ no.within k

theorem adaptive_cost_le_hits (A : ℝ) (r : Run) (h : r.Valid A) :
    r.expectedCost≤A*r.expectedHits := by
  induction r with
  | stop => simp [Run.expectedCost,Run.expectedHits]
  | observe p yes no ihy ihn =>
    simp only [Run.expectedCost,Run.expectedHits]
    rw [mul_add]
    nlinarith [mul_nonneg h.1 (sub_nonneg.mpr (ihy h.2.2.1)),
      mul_nonneg (sub_nonneg.mpr h.2.1) (sub_nonneg.mpr (ihn h.2.2.2))]
  | probe p cost yes no ihy ihn =>
    simp only [Run.expectedCost,Run.expectedHits]
    nlinarith [h.2.2.1, mul_nonneg h.1 (sub_nonneg.mpr (ihy h.2.2.2.1)),
      mul_nonneg (sub_nonneg.mpr h.2.1) (sub_nonneg.mpr (ihn h.2.2.2.2))]

theorem expected_hits_cap (A : ℝ) (r : Run) (h : r.Valid A) (k : ℕ) (hk : r.within k) :
    r.expectedHits≤(k:ℝ) := by
  induction r generalizing k with
  | stop => simp [Run.expectedHits]
  | observe p yes no ihy ihn =>
    simp only [Run.expectedHits]
    nlinarith [mul_nonneg h.1 (sub_nonneg.mpr (ihy h.2.2.1 k hk.1)),
      mul_nonneg (sub_nonneg.mpr h.2.1) (sub_nonneg.mpr (ihn h.2.2.2 k hk.2))]
  | probe p cost yes no ihy ihn =>
    simp only [Run.expectedHits]
    have hy := ihy h.2.2.2.1 (k-1) hk.2.1
    have hn := ihn h.2.2.2.2 k hk.2.2
    rw [Nat.cast_sub (show 1≤k from hk.1), Nat.cast_one] at hy
    nlinarith [mul_nonneg h.1 (sub_nonneg.mpr hy),
      mul_nonneg (sub_nonneg.mpr h.2.1) (sub_nonneg.mpr hn)]

theorem adaptive_budget (A : ℝ) (hA : 0≤A) (r : Run) (h : r.Valid A)
    (k : ℕ) (hk : r.within k) : r.expectedCost≤A*k :=
  (adaptive_cost_le_hits A r h).trans (mul_le_mul_of_nonneg_left (expected_hits_cap A r h k hk) hA)

inductive HitTree : ℕ → Type
  | nil : HitTree 0
  | step {n : ℕ} (p : ℝ) (yes no : HitTree n) : HitTree (n+1)

def HitTree.tail {n : ℕ} (r : HitTree n) (k : ℕ) : ℝ :=
  match r,k with
  | _,0 => 1
  | .nil, _+1 => 0
  | .step p yes no, k+1 => p*yes.tail k+(1-p)*no.tail (k+1)

def HitTree.Lower (q : ℝ) {n : ℕ} (r : HitTree n) : Prop :=
  match r with
  | .nil => True
  | .step p yes no => q≤p ∧ p≤1 ∧ yes.Lower q ∧ no.Lower q

def iidTree (q : ℝ) : (n : ℕ) → HitTree n
  | 0 => .nil
  | n+1 => .step q (iidTree q n) (iidTree q n)

theorem iidTree_lower (q : ℝ) (hq : q≤1) (n : ℕ) : (iidTree q n).Lower q := by
  induction n with
  | zero => trivial
  | succ n ih => exact ⟨le_rfl,hq,ih,ih⟩

theorem tail_bounds (q : ℝ) (hq : 0≤q) {n : ℕ} (r : HitTree n) (h : r.Lower q)
    (k : ℕ) : 0≤r.tail k ∧ r.tail k≤1 := by
  induction r generalizing k with
  | nil => cases k <;> simp [HitTree.tail]
  | step p yes no ihy ihn =>
    cases k with
    | zero => simp [HitTree.tail]
    | succ k =>
      simp only [HitTree.tail]
      have hy := ihy h.2.2.1 k
      have hn := ihn h.2.2.2 (k+1)
      have hp := hq.trans h.1
      have hp' := sub_nonneg.mpr h.2.1
      constructor
      · exact add_nonneg (mul_nonneg hp hy.1) (mul_nonneg hp' hn.1)
      · nlinarith [mul_nonneg hp (sub_nonneg.mpr hy.2),mul_nonneg hp' (sub_nonneg.mpr hn.2)]

theorem tail_decreasing (q : ℝ) (hq : 0≤q) {n : ℕ} (r : HitTree n) (h : r.Lower q)
    (k : ℕ) : r.tail (k+1)≤r.tail k := by
  induction r generalizing k with
  | nil => cases k <;> simp [HitTree.tail]
  | step p yes no ihy ihn =>
    cases k with
    | zero => simpa [HitTree.tail] using (tail_bounds q hq (.step p yes no) h 1).2
    | succ k =>
      simp only [HitTree.tail]
      exact add_le_add (mul_le_mul_of_nonneg_left (ihy h.2.2.1 k) (hq.trans h.1))
        (mul_le_mul_of_nonneg_left (ihn h.2.2.2 (k+1)) (sub_nonneg.mpr h.2.1))

theorem iid_tail_domination (q : ℝ) (hq₀ : 0≤q) (hq₁ : q≤1)
    {n : ℕ} (r : HitTree n) (h : r.Lower q) (k : ℕ) :
    (iidTree q n).tail k≤r.tail k := by
  induction r generalizing k with
  | nil => simp [iidTree]
  | @step n p yes no ihy ihn =>
    cases k with
    | zero => simp [HitTree.tail]
    | succ k =>
      simp only [iidTree,HitTree.tail]
      have hd := tail_decreasing q hq₀ (iidTree q n) (iidTree_lower q hq₁ n) k
      have hc := mul_nonneg (sub_nonneg.mpr h.1) (sub_nonneg.mpr hd)
      calc
        _ ≤ p*(iidTree q n).tail k+(1-p)*(iidTree q n).tail (k+1) := by nlinarith
        _ ≤ _ := add_le_add (mul_le_mul_of_nonneg_left (ihy h.2.2.1 k) (hq₀.trans h.1))
          (mul_le_mul_of_nonneg_left (ihn h.2.2.2 (k+1)) (sub_nonneg.mpr h.2.1))

def HitTree.mass {n : ℕ} (r : HitTree n) (k : ℕ) : ℝ :=
  match r,k with
  | .nil,0 => 1
  | .nil,_+1 => 0
  | .step p _ no,0 => (1-p)*no.mass 0
  | .step p yes no,k+1 => p*yes.mass k+(1-p)*no.mass (k+1)

theorem mass_above_size {n : ℕ} (r : HitTree n) (k : ℕ) (hk : n<k) : r.mass k=0 := by
  induction r generalizing k with
  | nil => cases k with
    | zero => omega
    | succ k => rfl
  | @step n p yes no ihy ihn =>
    cases k with
    | zero => omega
    | succ k =>
      simp only [HitTree.mass]
      rw [ihy k (by omega), ihn (k+1) (by omega)]
      ring

theorem tail_above_size {n : ℕ} (r : HitTree n) (k : ℕ) (hk : n<k) : r.tail k=0 := by
  induction r generalizing k with
  | nil => cases k with
    | zero => omega
    | succ k => rfl
  | @step n p yes no ihy ihn =>
    cases k with
    | zero => omega
    | succ k =>
      simp only [HitTree.tail]
      rw [ihy k (by omega), ihn (k+1) (by omega)]
      ring

theorem tail_mass_difference {n : ℕ} (r : HitTree n) (k : ℕ) :
    r.tail k = r.mass k + r.tail (k+1) := by
  induction r generalizing k with
  | nil => cases k <;> simp [HitTree.tail,HitTree.mass]
  | step p yes no ihy ihn =>
    cases k with
    | zero =>
      simp only [HitTree.tail,HitTree.mass]
      have h := ihn 0
      simp only [HitTree.tail] at h
      linarith [congrArg (fun y : ℝ => (1-p)*y) h]
    | succ k =>
      simp only [HitTree.tail,HitTree.mass]
      linear_combination p*(ihy k)+(1-p)*(ihn (k+1))

theorem iid_mass_binomial (q : ℝ) (n k : ℕ) :
    (iidTree q n).mass k = (n.choose k:ℝ)*q^k*(1-q)^(n-k) := by
  induction n generalizing k with
  | zero =>
    cases k with
    | zero => simp [iidTree,HitTree.mass]
    | succ k => simp [iidTree,HitTree.mass]
  | succ n ih =>
    cases k with
    | zero => simp [iidTree,HitTree.mass,ih,pow_succ]; ring
    | succ k =>
      simp only [iidTree,HitTree.mass]
      rcases lt_trichotomy k n with hlt | he | hgt
      · rw [ih k, ih (k+1), Nat.choose_succ_succ, Nat.cast_add,
          show n+1-(k+1)=n-k by omega, show n-k=(n-(k+1))+1 by omega]
        rw [pow_succ q k,pow_succ (1-q)]
        ring
      · subst k
        rw [ih n, mass_above_size (iidTree q n) (n+1) (by omega),
          Nat.choose_self, Nat.choose_self, Nat.cast_one, Nat.sub_self,Nat.sub_self]
        simp [pow_succ,mul_comm]
      · rw [mass_above_size (iidTree q n) k (by omega),
          mass_above_size (iidTree q n) (k+1) (by omega),
          Nat.choose_eq_zero_of_lt (by omega : n+1<k+1)]
        simp

theorem tail_eq_mass_sum {n : ℕ} (r : HitTree n) (k : ℕ) :
    r.tail k = ∑ j ∈ Finset.Ico k (n+1), r.mass j := by
  by_cases h : k<n+1
  · rw [tail_mass_difference r k, Finset.sum_eq_sum_Ico_succ_bot h, tail_eq_mass_sum r (k+1)]
  · rw [tail_above_size r k (by omega), Finset.Ico_eq_empty_of_le (by omega), Finset.sum_empty]
termination_by n+1-k
decreasing_by omega

theorem iid_tail_binomial_sum (q : ℝ) (n k : ℕ) :
    (iidTree q n).tail k = ∑ j ∈ Finset.Ico k (n+1),
      (n.choose j:ℝ)*q^j*(1-q)^(n-j) := by
  rw [tail_eq_mass_sum]
  simp_rw [iid_mass_binomial]

theorem conditional_binomial_tail (q : ℝ) (hq₀ : 0≤q) (hq₁ : q≤1)
    {n : ℕ} (r : HitTree n) (h : r.Lower q) (k : ℕ) :
    (∑ j ∈ Finset.Ico k (n+1), (n.choose j:ℝ)*q^j*(1-q)^(n-j)) ≤ r.tail k := by
  rw [← iid_tail_binomial_sum]
  exact iid_tail_domination q hq₀ hq₁ r h k

end AdaptiveProbe

#print axioms PrepaidQueue.Trial
#print axioms PrepaidQueue.Trial.prepay
#print axioms PrepaidQueue.State
#print axioms PrepaidQueue.activeMass
#print axioms PrepaidQueue.prepaidMass
#print axioms PrepaidQueue.potential
#print axioms PrepaidQueue.idle
#print axioms PrepaidQueue.processing
#print axioms PrepaidQueue.potential_idle
#print axioms PrepaidQueue.potential_start
#print axioms PrepaidQueue.potential_yes
#print axioms PrepaidQueue.potential_no
#print axioms PrepaidQueue.reveal_mean
#print axioms PrepaidQueue.StopReason
#print axioms PrepaidQueue.Run
#print axioms PrepaidQueue.Run.expect
#print axioms PrepaidQueue.Run.charge
#print axioms PrepaidQueue.Run.newMass
#print axioms PrepaidQueue.expected_prepay_drift
#print axioms PrepaidQueue.activeMass_start
#print axioms PrepaidQueue.activeMass_yes
#print axioms PrepaidQueue.activeMass_no
#print axioms PrepaidQueue.expected_discovered_accounting
#print axioms PrepaidQueue.Trial.good
#print axioms PrepaidQueue.State.good
#print axioms PrepaidQueue.activeMass_nonneg
#print axioms PrepaidQueue.prepaidMass_nonneg
#print axioms PrepaidQueue.potential_nonneg
#print axioms PrepaidQueue.activeMass_le_potential
#print axioms PrepaidQueue.Run.Valid
#print axioms PrepaidQueue.Run.AllLeaves
#print axioms PrepaidQueue.allLeaves_imp
#print axioms PrepaidQueue.allLeaves_and
#print axioms PrepaidQueue.expected_le_of_leaves
#print axioms PrepaidQueue.expect_const_mul
#print axioms PrepaidQueue.expect_congr
#print axioms PrepaidQueue.allLeaves_good
#print axioms PrepaidQueue.allLeaves_valid_stop
#print axioms PrepaidQueue.allLeaves_cap
#print axioms PrepaidQueue.allLeaves_prepay_cap
#print axioms PrepaidQueue.Run.liveProb
#print axioms PrepaidQueue.Run.hitProb
#print axioms PrepaidQueue.expected_potential_cap
#print axioms PrepaidQueue.expected_charge_cap
#print axioms PrepaidQueue.expected_discovered_cap
#print axioms PrepaidQueue.complete_live_eq_hit
#print axioms PrepaidQueue.completed_discovered_cap
#print axioms PrepaidQueue.hit_frontier_mass
#print axioms PrepaidQueue.expect_constant
#print axioms PrepaidQueue.allLeaves_true
#print axioms PrepaidQueue.hitProb_bounds
#print axioms PrepaidQueue.binomialTrials
#print axioms PrepaidQueue.binomialTrials_prepay
#print axioms PrepaidQueue.binomialTrials_good
#print axioms PrepaidQueue.binomial_prepay_eigen
#print axioms AdaptiveProbe.Run
#print axioms AdaptiveProbe.Run.expectedHits
#print axioms AdaptiveProbe.Run.expectedCost
#print axioms AdaptiveProbe.Run.Valid
#print axioms AdaptiveProbe.Run.within
#print axioms AdaptiveProbe.adaptive_cost_le_hits
#print axioms AdaptiveProbe.expected_hits_cap
#print axioms AdaptiveProbe.adaptive_budget
#print axioms AdaptiveProbe.HitTree
#print axioms AdaptiveProbe.HitTree.tail
#print axioms AdaptiveProbe.HitTree.Lower
#print axioms AdaptiveProbe.iidTree
#print axioms AdaptiveProbe.iidTree_lower
#print axioms AdaptiveProbe.tail_bounds
#print axioms AdaptiveProbe.tail_decreasing
#print axioms AdaptiveProbe.iid_tail_domination
#print axioms AdaptiveProbe.HitTree.mass
#print axioms AdaptiveProbe.mass_above_size
#print axioms AdaptiveProbe.tail_above_size
#print axioms AdaptiveProbe.tail_mass_difference
#print axioms AdaptiveProbe.iid_mass_binomial
#print axioms AdaptiveProbe.tail_eq_mass_sum
#print axioms AdaptiveProbe.iid_tail_binomial_sum
#print axioms AdaptiveProbe.conditional_binomial_tail
