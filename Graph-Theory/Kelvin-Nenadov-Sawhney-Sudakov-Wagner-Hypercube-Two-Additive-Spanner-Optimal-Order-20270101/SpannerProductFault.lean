import SpannerFault

namespace KelvinSpanner

universe u v w
variable {I : Type u} {Factor : I → Type v}

/-- Each control factor has a single fixed simple path. Progress is
the number of elementary edges already executed in that factor. -/
def ProgressState (path : (i : I) → Nat → Factor i)
    (progress : I → Nat) : (i : I) → Factor i :=
  fun i => path i (progress i)

/-- An elementary move is encoded by its factor and its zero-based
position in that factor path. The executed set consists of the
moves before the current progress in their respective factors. -/
def Executed (stepFactor : Nat → I) (stepPosition : Nat → Nat)
    (progress : I → Nat) (e : Nat) : Prop :=
  stepPosition e < progress (stepFactor e)

/-- Equality of control states uniquely determines the progress
vector in any collection of fixed simple factor paths. The factors
may have unrelated vertex types and lengths. -/
theorem progress_state_injective
    (path : (i : I) → Nat → Factor i) (length : I → Nat)
    (hsimple : ∀ i a b, a ≤ length i → b ≤ length i →
      path i a = path i b → a = b)
    (p q : I → Nat)
    (hp : ∀ i, p i ≤ length i) (hq : ∀ i, q i ≤ length i)
    (heq : ProgressState path p = ProgressState path q) : p = q := by
  funext i
  apply hsimple i (p i) (q i) (hp i) (hq i)
  exact congrFun heq i

/-- In particular, equal control states have identical executed
elementary-move sets, regardless of the ordering of moves. -/
theorem equal_control_states_equal_executed
    (path : (i : I) → Nat → Factor i) (length : I → Nat)
    (hsimple : ∀ i a b, a ≤ length i → b ≤ length i →
      path i a = path i b → a = b)
    (p q : I → Nat)
    (hp : ∀ i, p i ≤ length i) (hq : ∀ i, q i ≤ length i)
    (stepFactor : Nat → I) (stepPosition : Nat → Nat)
    (heq : ProgressState path p = ProgressState path q) :
    ∀ e, Executed stepFactor stepPosition p e ↔
      Executed stepFactor stepPosition q e := by
  have h := progress_state_injective path length hsimple p q hp hq heq
  subst q
  intro e
  rfl

/-- Bridge from the cyclic-control prefix lemma to actual product
states. Each cyclic executed-prefix set is encoded by its progress
vector; the two proper positive prefix lengths may be unequal. -/
theorem product_cyclic_control_disjoint
    (path : (i : I) → Nat → Factor i) (length : I → Nat)
    (hsimple : ∀ i a b, a ≤ length i → b ≤ length i →
      path i a = path i b → a = b)
    (p q : I → Nat)
    (hp : ∀ i, p i ≤ length i) (hq : ∀ i, q i ≤ length i)
    (stepFactor : Nat → I) (stepPosition : Nat → Nat)
    (m e e' len len' : Nat)
    (he : e < m) (he' : e' < m) (hl : 0 < len) (hh : len < m)
    (hl' : 0 < len') (hh' : len' < m) (hne : e ≠ e')
    (hP : ∀ i, i < m →
      (Executed stepFactor stepPosition p i ↔
        ∃ j, j < len ∧ (cyclicSucc m e+j) % m = i))
    (hQ : ∀ i, i < m →
      (Executed stepFactor stepPosition q i ↔
        ∃ j, j < len' ∧ (cyclicSucc m e'+j) % m = i)) :
    ProgressState path p ≠ ProgressState path q := by
  intro heq
  have hx := equal_control_states_equal_executed path length hsimple
    p q hp hq stepFactor stepPosition heq
  apply cyclic_control_interior_disjoint m e e' len len' he he' hl hh hl' hh' hne
  intro i hi
  exact (hP i hi).symm.trans ((hx i).trans (hQ i hi))

/-- A control tuple lies on the chosen path in a given factor. -/
def OnFactorPath (path : (i : I) → Nat → Factor i) (length : I → Nat)
    (i : I) (x : (i : I) → Factor i) : Prop :=
  ∃ a, a ≤ length i ∧ x i = path i a

def OnAllPaths (path : (i : I) → Nat → Factor i) (length : I → Nat)
    (x : (i : I) → Factor i) : Prop :=
  ∀ i, OnFactorPath path length i x

/-- Parking in factor i is the unique off-geodesic coordinate. -/
def ParkedAt (path : (i : I) → Nat → Factor i) (length : I → Nat)
    (i : I) (x : (i : I) → Factor i) : Prop :=
  (¬ OnFactorPath path length i x) ∧
    (∀ j, j ≠ i → OnFactorPath path length j x)

/-- Before parking, only the chosen factor can differ from start. -/
def PrefixOnly (start : (i : I) → Factor i)
    (i : I) (x : (i : I) → Factor i) : Prop :=
  ∀ j, j ≠ i → x j = start j

/-- A parked control cannot meet any prefix all of whose
coordinates remain on their fixed factor paths. -/
theorem parked_not_all_paths
    (path : (i : I) → Nat → Factor i) (length : I → Nat)
    (i : I) (x : (i : I) → Factor i) (hi : ParkedAt path length i x) :
    ¬ OnAllPaths path length x := by
  intro hx
  exact hi.1 (hx i)

/-- Distinct parking coordinates cannot yield equal control
tuples, independent of data-stage progress. -/
theorem different_parked_controls_disjoint
    (path : (i : I) → Nat → Factor i) (length : I → Nat)
    (i j : I) (hij : i ≠ j) (x y : (i : I) → Factor i)
    (hx : ParkedAt path length i x) (hy : ParkedAt path length j y) :
    x ≠ y := by
  intro heq
  subst y
  exact hx.1 (hy.2 i hij)

/-- Two pre-parking prefixes confined to different single
coordinates can meet only at the common start. -/
theorem distinct_prefix_intersection_start
    (start x : (i : I) → Factor i) (i j : I) (hij : i ≠ j)
    (hi : PrefixOnly start i x) (hj : PrefixOnly start j x) :
    x = start := by
  funext a
  by_cases h : a = i
  · subst a
    exact hj i hij
  · exact hi a h

/-- When an off-path clone has zero-length control path, its
pre-parking prefix contains no changed control state. -/
theorem zero_path_prefix_is_start
    (path : (i : I) → Nat → Factor i) (length : I → Nat)
    (start x : (i : I) → Factor i) (i : I)
    (hstart : ∀ j, start j = path j 0)
    (hzero : length i = 0)
    (hprefix : PrefixOnly start i x) (hall : OnAllPaths path length x) :
    x = start := by
  funext j
  by_cases he : j = i
  · subst j
    obtain ⟨a, ha, hx⟩ := hall i
    have ha0 : a = 0 := by omega
    subst a
    exact hx.trans (hstart i).symm
  · exact hprefix j he

/-- The early-destination exceptional case necessarily has equal
data and exactly one differing control factor. -/
theorem early_destination_sole_factor
    {Data : Type w} (start finish : (i : I) → Factor i)
    (z w : Data) (i : I) (hneq : start ≠ finish ∨ z ≠ w)
    (hdata : z = w) (hprefix : PrefixOnly start i finish) :
    start i ≠ finish i ∧ (∀ j, j ≠ i → start j = finish j) := by
  constructor
  · intro he
    have hall : start = finish := by
      funext j
      by_cases hj : j = i
      · subst j
        exact he
      · exact (hprefix j hj).symm
    rcases hneq with h | h
    · exact h hall
    · exact h hdata
  · intro j hj
    exact (hprefix j hj).symm

/-- The repaired direct geodesic stays on all fixed factor paths.
Any parked control tuple is therefore different from its states. -/
theorem direct_repair_disjoint_parked
    (path : (i : I) → Nat → Factor i) (length : I → Nat)
    (i : I) (x y : (i : I) → Factor i)
    (hx : OnAllPaths path length x) (hy : ParkedAt path length i y) :
    x ≠ y := by
  intro he
  subst y
  exact parked_not_all_paths path length i x hy hx

#print axioms progress_state_injective
#print axioms equal_control_states_equal_executed
#print axioms product_cyclic_control_disjoint
#print axioms parked_not_all_paths
#print axioms different_parked_controls_disjoint
#print axioms distinct_prefix_intersection_start
#print axioms zero_path_prefix_is_start
#print axioms early_destination_sole_factor
#print axioms direct_repair_disjoint_parked

end KelvinSpanner
