import Mathlib.Tactic
import Mathlib.Data.Fintype.Pi
import Mathlib.Order.Interval.Finset.Fin

namespace OptionalFlow
open scoped BigOperators
abbrev Q := ℚ
abbrev Orientation (k : ℕ) := Fin k → Bool
def flip {k : ℕ} (i : Fin k) (o : Orientation k) : Orientation k :=
  fun j => if j=i then !o j else o j

theorem flip_self {k : ℕ} (i : Fin k) (o : Orientation k) :
    flip i o i = !o i := by simp [flip]

theorem flip_twice {k : ℕ} (i : Fin k) (o : Orientation k) :
    flip i (flip i o) = o := by
  funext j
  by_cases h : j=i <;> simp [flip,h]

def flipEquiv {k : ℕ} (i : Fin k) : Equiv.Perm (Orientation k) where
  toFun := flip i
  invFun := flip i
  left_inv := flip_twice i
  right_inv := flip_twice i

-- o i is the label of the short member of pair i.
def actual (short job : Bool) : Q := if job=short then 0 else 2
def work (short job test : Bool) : Q :=
  if test then 1+actual short job else 2
def best (short job : Bool) : Q := if job=short then 1 else 2
def wrong (short job test : Bool) : Q :=
  if test = (job == short) then 0 else 1

theorem work_split (short job test : Bool) :
    work short job test = best short job + wrong short job test := by
  cases short <;> cases job <;> cases test <;> norm_num [work,actual,best,wrong]

theorem work_bounds (short job test : Bool) :
    0 ≤ work short job test ∧ work short job test ≤ 3 := by
  cases short <;> cases job <;> cases test <;> norm_num [work,actual,best,wrong]

theorem wrong_nonneg (short job test : Bool) : 0 ≤ wrong short job test := by
  cases short <;> cases job <;> cases test <;> norm_num [work,actual,best,wrong]

theorem wrong_flip (short job test : Bool) :
    wrong short job test + wrong (!short) job test = 1 := by
  cases short <;> cases job <;> cases test <;> norm_num [work,actual,best,wrong]

theorem best_pair (short : Bool) : ∑ j : Bool, best short j = 3 := by
  rw [Fintype.sum_bool]
  cases short <;> norm_num [work,actual,best,wrong]

theorem offline_pair (short : Bool) :
    work short short true = 1 ∧ work short (!short) false = 2 := by
  cases short <;> norm_num [work,actual,best,wrong]

abbrev Modes (k : ℕ) := Orientation k → Fin k → Bool → Bool
abbrev First (k : ℕ) := Orientation k → Fin k → Bool

def Causal {k : ℕ} (m : Modes k) (f : First k) : Prop :=
  ∀ o i, f (flip i o) i = f o i ∧
    m (flip i o) i (f (flip i o) i) = m o i (f o i)

def firstWrong {k : ℕ} (m : Modes k) (f : First k) (o : Orientation k) (i : Fin k) : Q :=
  wrong (o i) (f o i) (m o i (f o i))
def waste {k : ℕ} (m : Modes k) (o : Orientation k) (i : Fin k) : Q :=
  ∑ j : Bool, wrong (o i) j (m o i j)

theorem firstWrong_pair {k : ℕ} {m : Modes k} {f : First k} (h : Causal m f)
    (o : Orientation k) (i : Fin k) :
    firstWrong m f o i + firstWrong m f (flip i o) i = 1 := by
  unfold firstWrong
  rw [flip_self,(h o i).2,(h o i).1]
  exact wrong_flip _ _ _

theorem waste_ge_first {k : ℕ} (m : Modes k) (f : First k)
    (o : Orientation k) (i : Fin k) : firstWrong m f o i ≤ waste m o i := by
  apply Finset.single_le_sum (fun j _ => wrong_nonneg (o i) j (m o i j))
  exact Finset.mem_univ _

theorem first_expectation {k : ℕ} {m : Modes k} {f : First k} (h : Causal m f)
    (i : Fin k) : ∑ o : Orientation k, firstWrong m f o i = (2:Q)^k/2 := by
  have hs := Equiv.sum_comp (flipEquiv i) (fun o => firstWrong m f o i)
  change ∑ o : Orientation k, firstWrong m f (flip i o) i = _ at hs
  have hsum : ∑ o : Orientation k, (firstWrong m f o i + firstWrong m f (flip i o) i) =
      ∑ _o : Orientation k, (1:Q) := Finset.sum_congr rfl (fun o _ => firstWrong_pair h o i)
  rw [Finset.sum_add_distrib,hs] at hsum
  simp at hsum
  linarith

theorem waste_expectation {k : ℕ} {m : Modes k} {f : First k} (h : Causal m f)
    (i : Fin k) : (2:Q)^k/2 ≤ ∑ o : Orientation k, waste m o i := by
  rw [← first_expectation h i]
  exact Finset.sum_le_sum (fun o _ => waste_ge_first m f o i)

theorem work_pair {k : ℕ} (m : Modes k) (o : Orientation k) (i : Fin k) :
    ∑ j : Bool, work (o i) j (m o i j) = 3 + waste m o i := by
  simp only [work_split,Finset.sum_add_distrib,best_pair,waste]

def prefixWaste {k : ℕ} (m : Modes k) (o : Orientation k) (i : Fin k) : Q :=
  ∑ j ∈ Finset.Iic i, waste m o j

theorem prefixWork {k : ℕ} (m : Modes k) (o : Orientation k) (i : Fin k) :
    (∑ j ∈ Finset.Iic i, ∑ b : Bool, work (o j) b (m o j b)) =
      3*((i.val:Q)+1)+prefixWaste m o i := by
  simp only [work_pair,Finset.sum_add_distrib,Finset.sum_const,Fin.card_Iic,nsmul_eq_mul,Nat.cast_add,Nat.cast_one,prefixWaste]
  ring

theorem prefix_expectation {k : ℕ} {m : Modes k} {f : First k} (h : Causal m f)
    (i : Fin k) :
    (2:Q)^k/2*((i.val:Q)+1) ≤ ∑ o : Orientation k, prefixWaste m o i := by
  unfold prefixWaste
  rw [Finset.sum_comm]
  have hsum := Finset.sum_le_sum (s := Finset.Iic i)
    (f := fun _ => (2:Q)^k/2) (g := fun j => ∑ o : Orientation k, waste m o j)
    (fun j _ => waste_expectation h j)
  simp only [Finset.sum_const,Fin.card_Iic,nsmul_eq_mul,Nat.cast_add,Nat.cast_one] at hsum
  linarith

-- Credits are actual service assigned to each eventually selected mode.
-- Remaining service for a completed job vanishes.
def unfinished (done : Bool) : Q := if done then 0 else 1

theorem remaining_bound (d s : Q) (done : Bool)
    (hd : d ≤ 3) (hs : 0 ≤ s) (hc : done=true → s=d) :
    d-s ≤ 3*unfinished done := by
  cases done
  · simp [unfinished]; linarith
  · simp [unfinished] at *; linarith [hc]

def activeCount {k : ℕ} (i : Fin k) (done : Fin k → Bool → Bool) : Q :=
  ∑ j ∈ Finset.Iic i, ∑ b : Bool, unfinished (done j b)

theorem actual_backlog {k : ℕ} (m : Modes k) (o : Orientation k) (i : Fin k)
    (t : Q) (credit : Fin k → Bool → Q) (done : Fin k → Bool → Bool)
    (ht : t ≤ 3*((i.val:Q)+1))
    (hs : ∀ j b, 0 ≤ credit j b)
    (hc : ∀ j b, done j b=true → credit j b=work (o j) b (m o j b))
    (hservice : (∑ j ∈ Finset.Iic i, ∑ b : Bool, credit j b) ≤ t) :
    prefixWaste m o i ≤ 3*activeCount i done := by
  have hbound : (∑ j ∈ Finset.Iic i, ∑ b : Bool,
       (work (o j) b (m o j b)-credit j b)) ≤
       ∑ j ∈ Finset.Iic i, ∑ b : Bool, 3*unfinished (done j b) :=
    Finset.sum_le_sum (fun j _ => Finset.sum_le_sum (fun b _ =>
      remaining_bound _ _ _ (work_bounds _ _ _).2 (hs j b) (hc j b)))
  simp only [Finset.sum_sub_distrib,←Finset.mul_sum,prefixWork] at hbound
  unfold activeCount
  linarith

theorem triangular_sum (k : ℕ) : (∑ i : Fin k, ((i.val:Q)+1)) = (k:Q)*((k:Q)+1)/2 := by
  rw [Fin.sum_univ_eq_sum_range (fun n => (n:Q)+1)]
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Finset.sum_range_succ,ih]
    push_cast
    ring

theorem finite_slot_average {k : ℕ} {m : Modes k} {f : First k} (h : Causal m f)
    (credit : Orientation k → Fin k → Fin 3 → Fin k → Bool → Q)
    (done : Orientation k → Fin k → Fin 3 → Fin k → Bool → Bool)
    (hs : ∀ o i t j b, 0 ≤ credit o i t j b)
    (hc : ∀ o i t j b, done o i t j b=true → credit o i t j b=work (o j) b (m o j b))
    (hservice : ∀ o i t, (∑ j ∈ Finset.Iic i, ∑ b : Bool, credit o i t j b) ≤
       3*(i.val:Q)+(t.val:Q))
    (flow : Orientation k → Q)
    (hflow : ∀ o, (∑ i : Fin k, ∑ t : Fin 3, activeCount i (done o i t)) ≤ flow o) :
    (2:Q)^k*((k:Q)*((k:Q)+1)/4) ≤ ∑ o : Orientation k, flow o := by
  have hslot : ∀ o i (t : Fin 3), prefixWaste m o i ≤ 3*activeCount i (done o i t) := by
    intro o i t
    apply actual_backlog m o i (3*(i.val:Q)+(t.val:Q)) (credit o i t) (done o i t) _ (hs o i t) (hc o i t) (hservice o i t)
    have ht : (t.val:Q) < 3 := by exact_mod_cast t.isLt
    linarith
  have horient : ∀ o, (∑ i : Fin k, prefixWaste m o i) ≤ flow o := by
    intro o
    apply le_trans _ (hflow o)
    apply Finset.sum_le_sum
    intro i _
    have hsum := Finset.sum_le_sum (s := (Finset.univ : Finset (Fin 3)))
      (f := fun _ => prefixWaste m o i) (g := fun t => 3*activeCount i (done o i t))
      (fun t _ => hslot o i t)
    simp only [Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul,←Finset.mul_sum] at hsum
    norm_num at hsum
    linarith
  have htot := Finset.sum_le_sum (s := (Finset.univ : Finset (Orientation k))) (fun o _ => horient o)
  rw [Finset.sum_comm] at htot
  have hp := Finset.sum_le_sum (s := (Finset.univ : Finset (Fin k))) (fun i _ => prefix_expectation h i)
  rw [← Finset.mul_sum,triangular_sum] at hp
  linarith


theorem choose_large {α : Type*} [Fintype α] [Nonempty α]
    (F : α → Q) (L : Q) (h : (Fintype.card α:Q)*L ≤ ∑ a, F a) :
    ∃ a, L ≤ F a := by
  classical
  by_contra hh
  have hlt : ∀ a, F a < L := fun a => lt_of_not_ge (fun ha => hh ⟨a,ha⟩)
  have hsum := Finset.sum_lt_sum_of_nonempty (s := (Finset.univ : Finset α))
    Finset.univ_nonempty (fun a _ => hlt a)
  simp only [Finset.sum_const,Finset.card_univ,nsmul_eq_mul] at hsum
  linarith

theorem weighted_oblivious {k : ℕ} {Seed : Type*} [Fintype Seed]
    (weight : Seed → Q) (F : Seed → Orientation k → Q)
    (hw : ∀ s, 0 ≤ weight s) (hweight : ∑ s, weight s = 1)
    (h : ∀ s, (2:Q)^k*((k:Q)*((k:Q)+1)/4) ≤ ∑ o, F s o) :
    ∃ o : Orientation k, ((k:Q)*((k:Q)+1)/4) ≤ ∑ s, weight s * F s o := by
  apply choose_large
  simp only [Fintype.card_fun,Fintype.card_bool,Fintype.card_fin,Nat.cast_pow,Nat.cast_ofNat]
  rw [Finset.sum_comm]
  simp only [←Finset.mul_sum]
  have hsum := Finset.sum_le_sum (s := (Finset.univ : Finset Seed))
    (fun s _ => mul_le_mul_of_nonneg_left (h s) (hw s))
  rw [←Finset.sum_mul,hweight,one_mul] at hsum
  exact hsum

theorem oblivious_ratio {k : ℕ} {Seed : Type*} [Fintype Seed] (hk : 0 < k)
    (weight : Seed → Q) (F : Seed → Orientation k → Q) (opt : Orientation k → Q)
    (hw : ∀ s, 0 ≤ weight s) (hweight : ∑ s, weight s = 1)
    (h : ∀ s, (2:Q)^k*((k:Q)*((k:Q)+1)/4) ≤ ∑ o, F s o)
    (hopt : ∀ o, 0 < opt o ∧ opt o ≤ 4*(k:Q)) :
    ∃ o : Orientation k, ((k:Q)+1)/16 ≤ (∑ s, weight s * F s o)/opt o := by
  obtain ⟨o,ho⟩ := weighted_oblivious weight F hw hweight h
  refine ⟨o,(le_div_iff₀ (hopt o).1).2 ?_⟩
  have hmul := mul_le_mul_of_nonneg_left (hopt o).2 (show 0 ≤ ((k:Q)+1)/16 by positivity)
  have he : ((k:Q)+1)/16*(4*(k:Q)) = (k:Q)*((k:Q)+1)/4 := by ring
  exact (hmul.trans_eq he).trans ho

-- General arbitrary real/rational optional testing lengths.
def chosenWork (c u p : Q) : Q := if c ≤ u then c+p else u
def minimumWork (c u p : Q) : Q := min u (c+p)

theorem chosen_at_most_twice {c u p : Q} (hc : 0 ≤ c) (hu : 0 ≤ u)
    (hp : 0 ≤ p) (hpu : p ≤ u) :
    chosenWork c u p ≤ 2*minimumWork c u p := by
  unfold chosenWork minimumWork
  split_ifs with h
  · by_cases h' : c+p ≤ u
    · rw [min_eq_right h']; linarith
    · rw [min_eq_left (le_of_not_ge h')]; linarith
  · rw [min_eq_left (by linarith)]; linarith

theorem general_upper {n : ℕ} (c u p : Fin n → Q) (ALG OPT : Q)
    (hc : ∀ j, 0 ≤ c j) (hu : ∀ j, 0 ≤ u j)
    (hp : ∀ j, 0 ≤ p j) (hpu : ∀ j, p j ≤ u j)
    (halg : ALG ≤ (n:Q)*∑ j, chosenWork (c j) (u j) (p j))
    (hopt : (∑ j, minimumWork (c j) (u j) (p j)) ≤ OPT) :
    ALG ≤ 2*(n:Q)*OPT := by
  have hsum := Finset.sum_le_sum (s := (Finset.univ : Finset (Fin n)))
    (fun j _ => chosen_at_most_twice (hc j) (hu j) (hp j) (hpu j))
  rw [←Finset.mul_sum] at hsum
  have h1 := mul_le_mul_of_nonneg_left hsum (show 0 ≤ (n:Q) by positivity)
  have h2 := mul_le_mul_of_nonneg_left hopt (show 0 ≤ 2*(n:Q) by positivity)
  linarith


theorem actual_randomized_discrete_lower {k : ℕ} {Seed : Type*} [Fintype Seed] (hk : 0 < k)
    (weight : Seed → Q) (m : Seed → Modes k) (f : Seed → First k)
    (credit : Seed → Orientation k → Fin k → Fin 3 → Fin k → Bool → Q)
    (done : Seed → Orientation k → Fin k → Fin 3 → Fin k → Bool → Bool)
    (flow : Seed → Orientation k → Q) (opt : Orientation k → Q)
    (hw : ∀ s, 0 ≤ weight s) (hweight : ∑ s, weight s = 1)
    (hcausal : ∀ s, Causal (m s) (f s))
    (hs : ∀ s o i t j b, 0 ≤ credit s o i t j b)
    (hc : ∀ s o i t j b, done s o i t j b=true → credit s o i t j b=work (o j) b (m s o j b))
    (hservice : ∀ s o i t, (∑ j ∈ Finset.Iic i, ∑ b : Bool, credit s o i t j b) ≤
       3*(i.val:Q)+(t.val:Q))
    (hflow : ∀ s o, (∑ i : Fin k, ∑ t : Fin 3, activeCount i (done s o i t)) ≤ flow s o)
    (hopt : ∀ o, 0 < opt o ∧ opt o ≤ 4*(k:Q)) :
    ∃ o : Orientation k, ((k:Q)+1)/16 ≤ (∑ s, weight s * flow s o)/opt o :=
  oblivious_ratio hk weight flow opt hw hweight
    (fun s => finite_slot_average (hcausal s) (credit s) (done s) (hs s) (hc s) (hservice s) (flow s) (hflow s)) hopt

end OptionalFlow

#print axioms OptionalFlow.flip_self
#print axioms OptionalFlow.flip_twice
#print axioms OptionalFlow.work_split
#print axioms OptionalFlow.work_bounds
#print axioms OptionalFlow.wrong_nonneg
#print axioms OptionalFlow.wrong_flip
#print axioms OptionalFlow.best_pair
#print axioms OptionalFlow.offline_pair
#print axioms OptionalFlow.firstWrong_pair
#print axioms OptionalFlow.waste_ge_first
#print axioms OptionalFlow.first_expectation
#print axioms OptionalFlow.waste_expectation
#print axioms OptionalFlow.work_pair
#print axioms OptionalFlow.prefixWork
#print axioms OptionalFlow.prefix_expectation
#print axioms OptionalFlow.remaining_bound
#print axioms OptionalFlow.actual_backlog
#print axioms OptionalFlow.triangular_sum
#print axioms OptionalFlow.finite_slot_average
#print axioms OptionalFlow.choose_large
#print axioms OptionalFlow.weighted_oblivious
#print axioms OptionalFlow.oblivious_ratio
#print axioms OptionalFlow.chosen_at_most_twice
#print axioms OptionalFlow.general_upper
#print axioms OptionalFlow.actual_randomized_discrete_lower
