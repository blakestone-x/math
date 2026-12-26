/- Exact finite residual-edge parity and conditional geometric stage mechanism.
   Orenshtein–Shinkar, Greedy random walk, arXiv:1101.5711v4,
   even-order clique companion. Actual simple undirected edge set, maximal
   greedy trails, all degree-parity transitions, complete graph degree,
   exhausted uniform neighbor counts and stage-preserving continuations.
   Geometric survival recurrence (deterministic and finite randomized
   continuations) and mean tail sum are checked. The probability space for
   the whole history, cross-stage independence and Gumbel limit remain prose. -/
import Mathlib.Data.ZMod.Basic
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Tactic

open Finset BigOperators
noncomputable section
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
set_option linter.unreachableTactic false
set_option linter.unusedTactic false
set_option linter.unnecessarySeqFocus false
namespace GreedyOddClock

variable {V : Type*} [DecidableEq V]

abbrev Edges := Finset (Finset V)

def edge (x y : V) : Finset V := {x,y}

def Simple (E : Edges (V:=V)) : Prop := ∀ e ∈ E, e.card=2

def degree (E : Edges (V:=V)) (v : V) : ℕ := (E.filter fun e => v ∈ e).card

def parity (E : Edges (V:=V)) (v : V) : ZMod 2 := degree E v

def indicator (x v : V) : ZMod 2 := if v=x then 1 else 0

inductive Trail : Edges (V:=V) → V → V → Edges (V:=V) → Prop
  | nil (E) (v) : Trail E v v E
  | cons {E F : Edges (V:=V)} {x y z : V} :
      x ≠ y → edge x y ∈ E → Trail (E.erase (edge x y)) y z F → Trail E x z F

def Maximal (E : Edges (V:=V)) (s t : V) (F : Edges (V:=V)) : Prop :=
    Trail E s t F ∧ degree F t = 0

theorem trail_simple {E F : Edges (V:=V)} {s t : V} (h : Trail E s t F) (hs : Simple E) : Simple F := by
  induction h with
  | nil => exact hs
  | @cons E F x y z hxy he ht ih =>
    apply ih
    intro e he'
    exact hs e (mem_erase.mp he').2

theorem trail_subset {E F : Edges (V:=V)} {s t : V} (h : Trail E s t F) : F ⊆ E := by
  induction h with
  | nil => exact Subset.rfl
  | cons _ _ _ ih => exact ih.trans (erase_subset _ _)

theorem erase_degree {E : Edges (V:=V)} {x y v : V} (hxy : x≠y) (he : edge x y ∈ E) :
    degree (E.erase (edge x y)) v + (if v=x then 1 else 0) + (if v=y then 1 else 0) = degree E v := by
  unfold degree
  rw [filter_erase]
  by_cases hvx : v=x
  · subst v
    simp only [if_pos rfl,if_neg hxy,add_zero]
    exact card_erase_add_one (mem_filter.mpr ⟨he,by simp [edge]⟩)
  · by_cases hvy : v=y
    · subst v
      simp only [if_neg hvx,if_pos rfl,add_zero]
      exact card_erase_add_one (mem_filter.mpr ⟨he,by simp [edge]⟩)
    · have hh : edge x y ∉ E.filter (fun e => v∈e) := by simp [edge,hvx,hvy]
      simp [hh,hvx,hvy]

theorem zmod_double : ∀ u : ZMod 2, u+u=0 := by decide

theorem toggle_one : ∀ u : ZMod 2, u+1=0 ↔ u=1 := by decide

theorem toggle_zero : ∀ u : ZMod 2, u+1=1 ↔ u=0 := by decide

theorem zero_or_one : ∀ u : ZMod 2, u=0 ∨ u=1 := by decide

theorem erase_parity {E : Edges (V:=V)} {x y v : V} (hxy : x≠y) (he : edge x y∈E) :
    parity (E.erase (edge x y)) v = parity E v + indicator x v + indicator y v := by
  have hn := erase_degree (v:=v) hxy he
  have hh := congrArg (fun n : ℕ => (n:ZMod 2)) hn
  simp only [Nat.cast_add] at hh
  have hi (a : V) : (((if v=a then 1 else 0):ℕ):ZMod 2)=indicator a v := by
    by_cases hva : v=a <;> simp [indicator,hva]
  rw [hi x,hi y] at hh
  change parity (E.erase (edge x y)) v + indicator x v + indicator y v = parity E v at hh
  calc
    _ = parity (E.erase (edge x y)) v + (indicator x v+indicator y v) +
        (indicator x v+indicator y v) := by rw [add_assoc,zmod_double,add_zero]
    _ = _ := by rw [← hh]; abel

theorem trail_endpoint_parity {E F : Edges (V:=V)} {s t : V} (h : Trail E s t F) (v : V) :
    parity F v = parity E v + indicator s v + indicator t v := by
  induction h with
  | nil E x => rw [add_assoc,zmod_double,add_zero]
  | @cons E F x y z hxy he ht ih =>
    rw [ih, erase_parity hxy he]
    rw [add_assoc (parity E v + indicator x v),zmod_double,add_zero]

theorem closed_trail_parity {E F : Edges (V:=V)} {s : V} (h : Trail E s s F) (v : V) :
    parity F v=parity E v := by rw [trail_endpoint_parity h,add_assoc,zmod_double,add_zero]

theorem exhausted_even {E : Edges (V:=V)} {v : V} (h : degree E v=0) : parity E v=0 := by simp [parity,h]

theorem maximal_distinct_terminal_odd {E F : Edges (V:=V)} {s t : V}
    (h : Maximal E s t F) (hst : s≠t) : parity E t=1 := by
  have hh := trail_endpoint_parity h.1 t
  rw [exhausted_even h.2] at hh
  simp only [indicator,if_neg (Ne.symm hst),if_pos rfl,add_zero] at hh
  exact (toggle_one _).mp hh.symm

theorem maximal_odd_start_open {E F : Edges (V:=V)} {s t : V}
    (h : Maximal E s t F) (hs : parity E s=1) : s≠t := by
  intro he
  subst t
  have hh := closed_trail_parity h.1 s
  rw [exhausted_even h.2,hs] at hh
  exact zero_ne_one hh

variable [Fintype V]

def oddSet (E : Edges (V:=V)) : Finset V := univ.filter (fun v => parity E v=1)
def oddCount (E : Edges (V:=V)) : ℕ := (oddSet E).card

theorem mem_oddSet (E : Edges (V:=V)) (v : V) : v∈oddSet E ↔ parity E v=1 := by simp [oddSet]

theorem closed_oddSet {E F : Edges (V:=V)} {s : V} (h : Trail E s s F) : oddSet F=oddSet E := by
  ext v
  simp only [mem_oddSet,closed_trail_parity h]

theorem odd_start_oddSet {E F : Edges (V:=V)} {s t : V}
    (h : Maximal E s t F) (hs : parity E s=1) : oddSet F=((oddSet E).erase s).erase t := by
  have hst := maximal_odd_start_open h hs
  have ht := maximal_distinct_terminal_odd h hst
  ext v
  simp only [mem_erase,mem_oddSet,trail_endpoint_parity h.1 v,indicator]
  by_cases hvs : v=s
  · subst v
    simp [hst,hs]
  · by_cases hvt : v=t
    · subst v
      simp [hst,Ne.symm hst,ht]
    · simp [hvs,hvt]

theorem odd_start_count {E F : Edges (V:=V)} {s t : V}
    (h : Maximal E s t F) (hs : parity E s=1) : oddCount F+2=oddCount E := by
  have ht := maximal_distinct_terminal_odd h (maximal_odd_start_open h hs)
  have h1 : s∈oddSet E := (mem_oddSet E s).2 hs
  have h2 : t∈(oddSet E).erase s := mem_erase.mpr ⟨(maximal_odd_start_open h hs).symm,(mem_oddSet E t).2 ht⟩
  unfold oddCount
  rw [odd_start_oddSet h hs]
  have hc1 := card_erase_add_one h1
  have hc2 := card_erase_add_one h2
  omega

theorem even_start_open_oddSet {E F : Edges (V:=V)} {s t : V}
    (h : Maximal E s t F) (hs : parity E s=0) (hst : s≠t) :
    oddSet F=insert s ((oddSet E).erase t) := by
  have ht := maximal_distinct_terminal_odd h hst
  ext v
  simp only [mem_insert,mem_erase,mem_oddSet,trail_endpoint_parity h.1 v,indicator]
  by_cases hvs : v=s
  · subst v
    simp [hst,hs]
  · by_cases hvt : v=t
    · subst v
      simp [hst,Ne.symm hst,ht]
    · simp [hvs,hvt]

theorem even_start_count {E F : Edges (V:=V)} {s t : V}
    (h : Maximal E s t F) (hs : parity E s=0) : oddCount F=oddCount E := by
  unfold oddCount
  by_cases hst : s=t
  · subst t
    rw [closed_oddSet h.1]
  · have ht := maximal_distinct_terminal_odd h hst
    have h1 : s∉(oddSet E).erase t := by simp [mem_oddSet,hs]
    have h2 : t∈oddSet E := (mem_oddSet E t).2 ht
    rw [even_start_open_oddSet h hs hst,card_insert_of_notMem h1,card_erase_add_one h2]

section Complete

def completeEdges : Edges (V:=V) := univ.filter (fun e : Finset V => e.card=2)

theorem complete_simple : Simple (completeEdges (V:=V)) := by
  intro e h
  exact (mem_filter.mp h).2

theorem active_edge {E : Edges (V:=V)} (hs : Simple E) {x : V} (ha : 0<degree E x) :
    ∃ y, x≠y ∧ edge x y∈E := by
  obtain ⟨e,he⟩ := card_pos.mp ha
  obtain ⟨u,v,huv,huv'⟩ := card_eq_two.mp (hs e (mem_filter.mp he).1)
  have hx := (mem_filter.mp he).2
  rw [huv'] at hx
  simp only [mem_insert,mem_singleton] at hx
  rcases hx with hx | hx
  · subst u
    refine ⟨v,huv,?_⟩
    have hE := (mem_filter.mp he).1
    rw [huv'] at hE
    exact hE
  · subst v
    refine ⟨u,huv.symm,?_⟩
    have hE := (mem_filter.mp he).1
    have hh : edge x u=e := by rw [huv']; ext z; simp [edge,or_comm]
    rwa [hh]

theorem maximal_exists (E : Edges (V:=V)) (hs : Simple E) (s : V) :
    ∃ t F, Maximal E s t F := by
  induction hn : E.card using Nat.strong_induction_on generalizing E s with
  | h n ih =>
    by_cases ha : 0<degree E s
    · obtain ⟨y,hsy,he⟩ := active_edge hs ha
      have hE : (E.erase (edge s y)).card < n := by rw [← hn]; exact card_erase_lt_of_mem he
      have hs' : Simple (E.erase (edge s y)) := fun e hm => hs e (mem_erase.mp hm).2
      obtain ⟨t,F,hh⟩ := ih _ hE _ hs' y rfl
      exact ⟨t,F,Trail.cons hsy he hh.1,hh.2⟩
    · exact ⟨s,E,Trail.nil E s,by omega⟩

theorem complete_degree (x : V) : degree (completeEdges (V:=V)) x = Fintype.card V-1 := by
  have he : ((completeEdges (V:=V)).filter (fun e => x∈e)) = (univ.erase x).image (edge x) := by
    ext e
    simp only [mem_filter,completeEdges,mem_univ,true_and,mem_image,mem_erase]
    constructor
    · rintro ⟨hcard,hx⟩
      obtain ⟨u,v,huv,rfl⟩ := card_eq_two.mp hcard
      simp only [mem_insert,mem_singleton] at hx
      rcases hx with rfl | rfl
      · exact ⟨v,⟨huv.symm,trivial⟩,rfl⟩
      · exact ⟨u,⟨huv,trivial⟩,by ext z; simp [edge,or_comm]⟩
    · rintro ⟨y,⟨hy,_⟩,rfl⟩
      exact ⟨card_pair hy.symm,by simp [edge]⟩
  unfold degree
  rw [he,card_image_of_injOn]
  · simp
  · intro y hy z hz he
    have hy' : y≠x := (mem_erase.mp hy).1
    have hyin : y∈edge x y := by simp [edge]
    rw [he] at hyin
    simp [edge,hy'] at hyin
    exact hyin

theorem complete_oddCount_even_order (hn : Even (Fintype.card V)) (hpos : 0<Fintype.card V) :
    oddCount (completeEdges (V:=V))=Fintype.card V := by
  have hp : ∀ x : V, parity (completeEdges (V:=V)) x=1 := by
    intro x
    unfold parity
    rw [complete_degree]
    have hmod : (Fintype.card V-1)%2=1 := by
      have hh := Nat.even_iff.mp hn
      omega
    apply ZMod.val_injective
    rw [ZMod.val_natCast,hmod]
    decide
  unfold oddCount oddSet
  rw [filter_eq_self.mpr (fun x _ => hp x),card_univ]

theorem first_maximal_odd_count (hn : Even (Fintype.card V)) (hpos : 0<Fintype.card V)
    {s t : V} {F : Edges (V:=V)} (h : Maximal completeEdges s t F) :
    oddCount F+2=Fintype.card V := by
  have hp : parity (completeEdges (V:=V)) s=1 := by
    unfold parity
    rw [complete_degree]
    have hmod : (Fintype.card V-1)%2=1 := by have hh := Nat.even_iff.mp hn; omega
    apply ZMod.val_injective
    rw [ZMod.val_natCast,hmod]
    decide
  rw [odd_start_count h hp,complete_oddCount_even_order hn hpos]

end Complete
section Clock

def neighbors (x : V) : Finset V := univ.erase x

theorem exhausted_not_odd {E : Edges (V:=V)} {x : V} (h : degree E x=0) :
    x∉oddSet E := by simp [mem_oddSet,exhausted_even h]

theorem odd_subset_neighbors {E : Edges (V:=V)} {x : V} (h : degree E x=0) :
    oddSet E ⊆ neighbors x := by
  intro y hy
  have hyx : y≠x := fun hh => exhausted_not_odd h (hh ▸ hy)
  simp [neighbors,hyx]

theorem odd_neighbors_exact {E : Edges (V:=V)} {x : V} (h : degree E x=0) :
    (neighbors x).filter (fun y => parity E y=1) = oddSet E := by
  ext y
  simp only [mem_filter,mem_oddSet]
  exact ⟨fun hy => hy.2,fun hy => ⟨odd_subset_neighbors h ((mem_oddSet E y).2 hy),hy⟩⟩

def hazard (E : Edges (V:=V)) (x : V) : ℝ :=
  (((neighbors x).filter (fun y => parity E y=1)).card:ℝ) / ((neighbors x).card:ℝ)

theorem exact_uniform_hazard {E : Edges (V:=V)} {x : V} {j : ℕ}
    (hx : degree E x=0) (hj : oddCount E=2*j) :
    hazard E x = ((2*j:ℕ):ℝ) / ((Fintype.card V-1:ℕ):ℝ) := by
  unfold hazard
  rw [odd_neighbors_exact hx,← oddCount,hj]
  simp [neighbors]

structure AttemptState (j : ℕ) where
  E : Edges (V:=V)
  current : V
  simple : Simple E
  exhausted : degree E current=0
  count : oddCount E = 2*j

def failureNeighbors {j : ℕ} (st : AttemptState (V:=V) j) : Finset V :=
    (neighbors st.current).filter (fun y => parity st.E y≠1)

theorem failure_card {j : ℕ} (st : AttemptState (V:=V) j) :
    (failureNeighbors st).card = (Fintype.card V-1) - 2*j := by
  unfold failureNeighbors
  rw [filter_not,odd_neighbors_exact st.exhausted,card_sdiff,inter_eq_left.mpr (odd_subset_neighbors st.exhausted),
    ← oddCount,st.count]
  simp [neighbors]

theorem clock_count_le {j : ℕ} (st : AttemptState (V:=V) j) :
    2*j ≤ Fintype.card V-1 := by
  have hh := card_le_card (odd_subset_neighbors st.exhausted)
  rw [← oddCount,st.count] at hh
  simpa [neighbors] using hh

theorem failure_can_continue {j : ℕ} (st : AttemptState (V:=V) j) {y : V}
    (hy : y∈failureNeighbors st) :
    ∃ st' : AttemptState (V:=V) j, Maximal st.E y st'.current st'.E := by
  have hpar := (mem_filter.mp hy).2
  have hzero : parity st.E y=0 := (zero_or_one _).resolve_right hpar
  obtain ⟨t,F,hF⟩ := maximal_exists st.E st.simple y
  exact ⟨⟨F,t,trail_simple hF.1 st.simple,hF.2,(even_start_count hF hzero).trans st.count⟩,hF⟩

theorem success_reduces {j : ℕ} (st : AttemptState (V:=V) (j+1)) {y : V}
    (hy : parity st.E y=1) {t : V} {F : Edges (V:=V)} (h : Maximal st.E y t F) :
    oddCount F=2*j := by
  have hc := odd_start_count h hy
  have hsc := st.count
  omega

def survival {j : ℕ} (next : ℕ → AttemptState (V:=V) j → V → AttemptState (V:=V) j) :
    ℕ → AttemptState (V:=V) j → ℝ
  | 0,_ => 1
  | k+1, st => (∑ y ∈ failureNeighbors st, survival next k (next k st y)) / (Fintype.card V-1:ℕ)

theorem exact_geometric_survival {j : ℕ} (hj : 0<j)
    (next : ℕ → AttemptState (V:=V) j → V → AttemptState (V:=V) j) (k : ℕ)
    (st : AttemptState (V:=V) j) :
    survival next k st = (1-((2*j:ℕ):ℝ)/(Fintype.card V-1:ℕ))^k := by
  induction k generalizing st with
  | zero => simp [survival]
  | succ k ih =>
    have hN : (0:ℝ) < (Fintype.card V-1:ℕ) := by
      exact_mod_cast (show 0<Fintype.card V-1 by have hh := clock_count_le st; omega)
    have hle := clock_count_le st
    simp only [survival, ih,sum_const,nsmul_eq_mul,failure_card,Nat.cast_sub hle,pow_succ]
    field_simp [hN.ne']
    <;> ring

def clockTailMean {j : ℕ} (next : ℕ → AttemptState (V:=V) j → V → AttemptState (V:=V) j)
    (st : AttemptState (V:=V) j) : ℝ := ∑' k : ℕ, survival next k st

theorem exact_clock_mean {j : ℕ} (hj : 0<j)
    (next : ℕ → AttemptState (V:=V) j → V → AttemptState (V:=V) j)
    (st : AttemptState (V:=V) j) :
    clockTailMean next st = ((Fintype.card V-1:ℕ):ℝ)/(2*j:ℕ) := by
  have hN : (0:ℝ) < (Fintype.card V-1:ℕ) := by
    exact_mod_cast (show 0<Fintype.card V-1 by have hh := clock_count_le st; omega)
  have hj' : (0:ℝ) < (2*j:ℕ) := by exact_mod_cast (show 0<2*j by omega)
  have hle : ((2*j:ℕ):ℝ) ≤ (Fintype.card V-1:ℕ) := by exact_mod_cast clock_count_le st
  have hp0 : 0<((2*j:ℕ):ℝ)/(Fintype.card V-1:ℕ) := div_pos hj' hN
  have hp1 : ((2*j:ℕ):ℝ)/(Fintype.card V-1:ℕ) ≤ 1 := (div_le_one hN).2 hle
  have hn : ‖1-((2*j:ℕ):ℝ)/(Fintype.card V-1:ℕ)‖<1 := by
    rw [Real.norm_eq_abs,abs_of_nonneg (sub_nonneg.mpr hp1)]
    linarith
  unfold clockTailMean
  simp_rw [exact_geometric_survival hj next]
  rw [tsum_geometric_of_norm_lt_one hn]
  field_simp [hj'.ne',hN.ne']
  <;> ring

end Clock
section History

inductive PhaseHistory : Edges (V:=V) → Edges (V:=V) → ℕ → Prop
  | nil (E) : PhaseHistory E E 0
  | cons {E F G : Edges (V:=V)} {s t : V} {k : ℕ} :
    Maximal E s t F → PhaseHistory F G k →
      PhaseHistory E G (k + if parity E s=1 then 1 else 0)

theorem phase_history_odd_balance {E F : Edges (V:=V)} {k : ℕ}
    (h : PhaseHistory E F k) : oddCount F+2*k=oddCount E := by
  induction h with
  | nil E => simp
  | @cons E F G s t k hg hh ih =>
    by_cases hs : parity E s=1
    · have hc := odd_start_count hg hs
      simp [hs]
      omega
    · have hzero := (zero_or_one (parity E s)).resolve_right hs
      have hc := even_start_count hg hzero
      simp [hs]
      omega

theorem empty_oddCount : oddCount (∅ : Edges (V:=V)) = 0 := by
  simp [oddCount,oddSet,parity,degree]

theorem remaining_odd_phases {s t : V} {F : Edges (V:=V)}
    (hn : Even (Fintype.card V)) (hpos : 0<Fintype.card V)
    (hfirst : Maximal completeEdges s t F) {k : ℕ} (hh : PhaseHistory F ∅ k) :
    k=Fintype.card V/2-1 := by
  have hf := first_maximal_odd_count hn hpos hfirst
  have hb := phase_history_odd_balance hh
  rw [empty_oddCount,zero_add] at hb
  omega

theorem total_clock_tail_mean (m : ℕ) (states : ∀ i : Fin m, AttemptState (V:=V) (i.val+1))
    (next : ∀ i : Fin m, ℕ → AttemptState (V:=V) (i.val+1) → V → AttemptState (V:=V) (i.val+1)) :
    (∑ i : Fin m, clockTailMean (next i) (states i)) =
      ((Fintype.card V-1:ℕ):ℝ)/2 * ∑ i : Fin m, (1:ℝ)/(i.val+1:ℕ) := by
  rw [mul_sum]
  apply sum_congr rfl
  intro i _
  rw [exact_clock_mean (Nat.succ_pos _) (next i) (states i)]
  push_cast
  field_simp [show (0:ℝ) < i.val+1 by positivity |>.ne']
  <;> ring

end History
section Randomized
variable {C : Type*} [Fintype C]

structure Continuation (j : ℕ) where
  next : ℕ → AttemptState (V:=V) j → V → C → AttemptState (V:=V) j
  prob : ℕ → AttemptState (V:=V) j → V → C → ℝ
  nonneg : ∀ k st y c, 0≤prob k st y c
  norm : ∀ k st y, ∑ c, prob k st y c=1

def mixedSurvival {j : ℕ} (K : Continuation (V:=V) (C:=C) j) :
    ℕ → AttemptState (V:=V) j → ℝ
  | 0,_ => 1
  | k+1,st => (∑ y ∈ failureNeighbors st, ∑ c, K.prob k st y c *
      mixedSurvival K k (K.next k st y c))/(Fintype.card V-1:ℕ)

theorem mixed_geometric_survival {j : ℕ} (hj : 0<j)
    (K : Continuation (V:=V) (C:=C) j) (k : ℕ) (st : AttemptState (V:=V) j) :
    mixedSurvival K k st = (1-((2*j:ℕ):ℝ)/(Fintype.card V-1:ℕ))^k := by
  induction k generalizing st with
  | zero => simp [mixedSurvival]
  | succ k ih =>
    have hN : (0:ℝ) < (Fintype.card V-1:ℕ) := by
      exact_mod_cast (show 0<Fintype.card V-1 by have hh := clock_count_le st; omega)
    have hle := clock_count_le st
    simp only [mixedSurvival,ih,← sum_mul,K.norm,one_mul,sum_const,nsmul_eq_mul,
      failure_card,Nat.cast_sub hle,pow_succ]
    field_simp [hN.ne']

theorem mixed_clock_tail_mean {j : ℕ} (hj : 0<j)
    (K : Continuation (V:=V) (C:=C) j) (st : AttemptState (V:=V) j) :
    (∑' k : ℕ, mixedSurvival K k st) = ((Fintype.card V-1:ℕ):ℝ)/(2*j:ℕ) := by
  let next : ℕ → AttemptState (V:=V) j → V → AttemptState (V:=V) j := fun _ st _ => st
  rw [← exact_clock_mean hj next st]
  unfold clockTailMean
  simp_rw [mixed_geometric_survival hj K,exact_geometric_survival hj next]

end Randomized
end GreedyOddClock

#print axioms GreedyOddClock.trail_simple
#print axioms GreedyOddClock.trail_subset
#print axioms GreedyOddClock.erase_degree
#print axioms GreedyOddClock.zmod_double
#print axioms GreedyOddClock.toggle_one
#print axioms GreedyOddClock.toggle_zero
#print axioms GreedyOddClock.zero_or_one
#print axioms GreedyOddClock.erase_parity
#print axioms GreedyOddClock.trail_endpoint_parity
#print axioms GreedyOddClock.closed_trail_parity
#print axioms GreedyOddClock.exhausted_even
#print axioms GreedyOddClock.maximal_distinct_terminal_odd
#print axioms GreedyOddClock.maximal_odd_start_open
#print axioms GreedyOddClock.mem_oddSet
#print axioms GreedyOddClock.closed_oddSet
#print axioms GreedyOddClock.odd_start_oddSet
#print axioms GreedyOddClock.odd_start_count
#print axioms GreedyOddClock.even_start_open_oddSet
#print axioms GreedyOddClock.even_start_count
#print axioms GreedyOddClock.complete_simple
#print axioms GreedyOddClock.active_edge
#print axioms GreedyOddClock.maximal_exists
#print axioms GreedyOddClock.complete_degree
#print axioms GreedyOddClock.complete_oddCount_even_order
#print axioms GreedyOddClock.first_maximal_odd_count
#print axioms GreedyOddClock.exhausted_not_odd
#print axioms GreedyOddClock.odd_subset_neighbors
#print axioms GreedyOddClock.odd_neighbors_exact
#print axioms GreedyOddClock.exact_uniform_hazard
#print axioms GreedyOddClock.failure_card
#print axioms GreedyOddClock.clock_count_le
#print axioms GreedyOddClock.failure_can_continue
#print axioms GreedyOddClock.success_reduces
#print axioms GreedyOddClock.exact_geometric_survival
#print axioms GreedyOddClock.exact_clock_mean
#print axioms GreedyOddClock.phase_history_odd_balance
#print axioms GreedyOddClock.empty_oddCount
#print axioms GreedyOddClock.remaining_odd_phases
#print axioms GreedyOddClock.total_clock_tail_mean
#print axioms GreedyOddClock.mixed_geometric_survival
#print axioms GreedyOddClock.mixed_clock_tail_mean
