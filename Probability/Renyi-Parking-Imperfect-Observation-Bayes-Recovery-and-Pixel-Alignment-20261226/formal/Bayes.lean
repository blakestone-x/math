import Std

/-!
# Exact decisions under deterministic coarsening

A finite list of states carries nonnegative integer masses and class
labels. The value of an observation is the largest total mass of correct
decisions. State, label and observation types need not themselves be finite.
-/

namespace Bayes

universe u v w z

structure Sample (Ω : Type u) (A : Type v) where
  states : List Ω
  weight : Ω → Nat
  label : Ω → A

variable {Ω : Type u} {A : Type v} {X : Type w} {Y : Type z}
variable [DecidableEq A]

def score (S : Sample Ω A) (o : Ω → X) (d : X → A) : Nat :=
  (S.states.map fun t => if d (o t) = S.label t then S.weight t else 0).sum

theorem score_bound (S : Sample Ω A) (o : Ω → X) (d : X → A) :
    score S o d ≤ (S.states.map S.weight).sum := by
  unfold score
  induction S.states with
  | nil => simp
  | cons t ts ih =>
    simp only [List.map_cons, List.sum_cons]
    split <;> omega

/-- Every coarse rule pulls back with exactly the same success mass. -/
theorem pullback (S : Sample Ω A) (o : Ω → X) (π : X → Y) (e : Y → A) :
    score S (π ∘ o) e = score S o (e ∘ π) := by rfl

private theorem exists_maximum {Z : Type u} [Nonempty Z] (f : Z → Nat)
    (M : Nat) (h : ∀ t, f t ≤ M) : ∃ t, ∀ r, f r ≤ f t := by
  induction M with
  | zero =>
    obtain ⟨t⟩ := (inferInstance : Nonempty Z)
    exact ⟨t, fun r => by have := h r; omega⟩
  | succ M ih =>
    by_cases hit : ∃ t, f t = M+1
    · obtain ⟨t, ht⟩ := hit
      exact ⟨t, fun r => by have := h r; omega⟩
    · apply ih
      intro r
      have ne : f r ≠ M+1 := fun e => hit ⟨r,e⟩
      have := h r
      omega

variable [Nonempty A]

theorem attainable (S : Sample Ω A) (o : Ω → X) :
    ∃ d, ∀ e, score S o e ≤ score S o d :=
  exists_maximum (score S o) _ (score_bound S o)

noncomputable def optimal (S : Sample Ω A) (o : Ω → X) : X → A :=
  Classical.choose (attainable S o)

noncomputable def value (S : Sample Ω A) (o : Ω → X) : Nat :=
  score S o (optimal S o)

theorem score_le (S : Sample Ω A) (o : Ω → X) (d : X → A) :
    score S o d ≤ value S o :=
  Classical.choose_spec (attainable S o) d

theorem value_mono (S : Sample Ω A) (o : Ω → X) (π : X → Y) :
    value S (π ∘ o) ≤ value S o :=
  score_le S o (optimal S (π ∘ o) ∘ π)

variable [DecidableEq X]

/-- Total mass with observation x and true label a. -/
def votes (S : Sample Ω A) (o : Ω → X) (x : X) (a : A) : Nat :=
  (S.states.map fun t =>
    if o t = x then (if a = S.label t then S.weight t else 0) else 0).sum

def changeAt (d : X → A) (x : X) (a : A) : X → A :=
  fun y => if y = x then a else d y

omit [Nonempty A] in
theorem change_score (S : Sample Ω A) (o : Ω → X) (d : X → A) (x : X) (a : A) :
    score S o (changeAt d x a) + votes S o x (d x) =
    score S o d + votes S o x a := by
  unfold score votes
  induction S.states with
  | nil => simp
  | cons t ts ih =>
    simp only [List.map_cons, List.sum_cons]
    by_cases h : o t = x
    · simp only [changeAt, h, if_true] at *
      omega
    · simp only [changeAt, h, if_false] at *
      omega

omit [Nonempty A] in
private theorem local_suffices (S : Sample Ω A) (o : Ω → X) (d : X → A)
    (best : ∀ x a, votes S o x a ≤ votes S o x (d x))
    (keys : List X) (e : X → A)
    (covers : ∀ t, t ∈ S.states → o t ∈ keys ∨ e (o t) = d (o t)) :
    score S o e ≤ score S o d := by
  induction keys generalizing e with
  | nil =>
    have agree : ∀ t, t ∈ S.states → e (o t) = d (o t) := by
      intro t ht
      simpa using covers t ht
    apply Nat.le_of_eq
    unfold score
    apply congrArg List.sum
    apply List.map_congr_left
    intro t ht
    rw [agree t ht]
  | cons x xs ih =>
    have h := change_score S o e x (d x)
    have b := best x (e x)
    apply Nat.le_trans (show score S o e ≤ score S o (changeAt e x (d x)) by omega)
    apply ih
    intro t ht
    by_cases eq : o t = x
    · exact Or.inr (by simp [changeAt, eq])
    · have c := covers t ht
      simpa [changeAt, eq] using c

/-- A rule attains the maximum exactly when it chooses a label of
    maximum conditional mass at every observation. Ties are allowed. -/
theorem optimal_iff (S : Sample Ω A) (o : Ω → X) (d : X → A) :
    score S o d = value S o ↔ ∀ x a, votes S o x a ≤ votes S o x (d x) := by
  constructor
  · intro e x a
    have h := change_score S o d x a
    have b := score_le S o (changeAt d x a)
    omega
  · intro best
    apply Nat.le_antisymm (score_le S o d)
    apply local_suffices S o d best (S.states.map o) (optimal S o)
    intro t ht
    exact Or.inl (List.mem_map.mpr ⟨t, ht, rfl⟩)

/-- No loss is equivalent to a common maximizing decision on every
    fiber of the coarsening map. This includes zero-mass observations. -/
theorem no_loss_iff (S : Sample Ω A) (o : Ω → X) (π : X → Y) :
    value S (π ∘ o) = value S o ↔
      ∀ y, ∃ a, ∀ x, π x = y → ∀ b, votes S o x b ≤ votes S o x a := by
  constructor
  · intro eq y
    let e := optimal S (π ∘ o)
    have h : score S o (e ∘ π) = value S o := eq
    have win := (optimal_iff S o (e ∘ π)).mp h
    refine ⟨e y, ?_⟩
    intro x ex b
    subst y
    exact win x b
  · intro joint
    let e : Y → A := fun y => Classical.choose (joint y)
    have h : score S o (e ∘ π) = value S o := by
      apply (optimal_iff S o (e ∘ π)).mpr
      intro x b
      exact Classical.choose_spec (joint (π x)) x rfl b
    apply Nat.le_antisymm (value_mono S o π)
    rw [← h]
    exact score_le S (π ∘ o) e

theorem strict_loss_iff (S : Sample Ω A) (o : Ω → X) (π : X → Y) :
    value S (π ∘ o) < value S o ↔
      ∃ y, ∀ a, ∃ x b, π x = y ∧ votes S o x a < votes S o x b := by
  constructor
  · intro lt
    apply Classical.byContradiction
    intro no
    have eq : value S (π ∘ o) = value S o := by
      apply (no_loss_iff S o π).mpr
      intro y
      apply Classical.byContradiction
      intro absent
      apply no
      refine ⟨y, ?_⟩
      intro a
      apply Classical.byContradiction
      intro noPair
      apply absent
      refine ⟨a, ?_⟩
      intro x hx b
      exact Nat.le_of_not_lt (fun l => noPair ⟨x, b, hx, l⟩)
    omega
  · rintro ⟨y, defeats⟩
    have le := value_mono S o π
    by_cases eq : value S (π ∘ o) = value S o
    · obtain ⟨a, ha⟩ := (no_loss_iff S o π).mp eq y
      obtain ⟨x, b, hx, lt⟩ := defeats a
      have := ha x hx b
      omega
    · omega


/-! ## Converse for deterministic observations -/

section Comparison

variable [DecidableEq Ω] [DecidableEq Y] [Nonempty Y]

/-- On two distinct states put equal mass and opposite labels. -/
def binary (u v : Ω) : Sample Ω Bool :=
  ⟨[u,v], fun _ => 1, fun t => if t = u then false else true⟩

theorem binary_value {u v : Ω} (hne : u ≠ v) (o : Ω → X) :
    value (binary u v) o = if o u = o v then 1 else 2 := by
  have ne : v ≠ u := Ne.symm hne
  by_cases same : o u = o v
  · rw [if_pos same]
    apply Nat.le_antisymm
    · unfold value
      generalize optimal (binary u v) o = d
      simp only [score, binary, List.map_cons, List.map_nil, List.sum_cons,
        List.sum_nil, if_pos rfl, if_neg ne, same]
      cases d (o v) <;> decide
    · have h := score_le (binary u v) o (fun _ => false)
      have e : score (binary u v) o (fun _ => false) = 1 := by simp [score, binary, ne]
      exact e ▸ h
  · rw [if_neg same]
    apply Nat.le_antisymm
    · unfold value
      apply Nat.le_trans (score_bound _ _ _)
      simp [binary]
    · let d := fun x => if o u = x then false else true
      have e : score (binary u v) o d = 2 := by simp [score, binary, d, ne, same]
      exact e ▸ score_le (binary u v) o d

/-- Binary tests are sufficient to certify that a deterministic
    observation is a function of another one. -/
theorem binary_comparison (o : Ω → X) (p : Ω → Y) :
    (∀ S : Sample Ω Bool, value S p ≤ value S o) ↔
      ∀ u v, o u = o v → p u = p v := by
  constructor
  · intro test u v eq
    by_cases same : p u = p v
    · exact same
    · have ne : u ≠ v := fun e => same (congrArg p e)
      have h := test (binary u v)
      rw [binary_value ne, binary_value ne, if_neg same, if_pos eq] at h
      omega
  · intro fibers S
    classical
    let π : X → Y := fun x =>
      if hit : ∃ t, o t = x then p (Classical.choose hit)
      else Classical.choice (inferInstance : Nonempty Y)
    have eq : p = π ∘ o := by
      funext u
      have h : ∃ t, o t = o u := ⟨u,rfl⟩
      change p u = π (o u)
      unfold π
      rw [dif_pos h]
      exact fibers _ _ (Classical.choose_spec h).symm
    rw [eq]
    exact value_mono S o π

end Comparison

end Bayes
