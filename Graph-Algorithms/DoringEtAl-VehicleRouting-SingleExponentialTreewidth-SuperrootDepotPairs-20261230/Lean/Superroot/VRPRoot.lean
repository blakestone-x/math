namespace VRPRoot
universe u
variable {V : Type u}

inductive Reach (E : V → V → Prop) : V → V → Prop
  | refl (v) : Reach E v v
  | snoc {u v w} : Reach E u v → E v w → Reach E u w

theorem reach_edge {E : V → V → Prop} {v w : V} (h : E v w) :
    Reach E v w := .snoc (.refl _) h

theorem reach_trans {E : V → V → Prop} {u v w : V}
    (h : Reach E u v) (g : Reach E v w) : Reach E u w := by
  induction g with
  | refl => exact h
  | snoc _ he ih => exact .snoc ih he

theorem reach_symm {E : V → V → Prop} (hs : ∀ u v, E u v → E v u)
    {v w : V} (h : Reach E v w) : Reach E w v := by
  induction h with
  | refl => exact .refl _
  | snoc _ he ih => exact reach_trans (reach_edge (hs _ _ he)) ih

def componentSetoid (E : V → V → Prop) (hs : ∀ u v, E u v → E v u) : Setoid V :=
  ⟨Reach E, ⟨Reach.refl, fun h => reach_symm hs h, reach_trans⟩⟩

abbrev Component (E : V → V → Prop) (hs : ∀ u v, E u v → E v u) :=
  Quotient (componentSetoid E hs)

def comp (E : V → V → Prop) (hs : ∀ u v, E u v → E v u) (v : V) :
    Component E hs := Quotient.mk (componentSetoid E hs) v

theorem comp_eq_iff {E : V → V → Prop} {hs : ∀ u v, E u v → E v u} {v w : V} :
    comp E hs v = comp E hs w ↔ Reach E v w :=
  ⟨Quotient.exact, fun h => @Quotient.sound V (componentSetoid E hs) v w h⟩

inductive Aug (E : V → V → Prop) (S : V → Prop) : Option V → Option V → Prop
  | real {u v} : E u v → Aug E S (some u) (some v)
  | out {v} : S v → Aug E S none (some v)
  | back {v} : S v → Aug E S (some v) none

theorem aug_symm {E : V → V → Prop} (hs : ∀ u v, E u v → E v u)
    {S : V → Prop} {u v : Option V} (h : Aug E S u v) : Aug E S v u := by
  cases h with
  | real he => exact .real (hs _ _ he)
  | out he => exact .back he
  | back he => exact .out he

theorem lift_real {E : V → V → Prop} {S : V → Prop} {u v : V}
    (h : Reach E u v) : Reach (Aug E S) (some u) (some v) := by
  induction h with
  | refl => exact .refl _
  | snoc _ he ih => exact .snoc ih (.real he)

def covered (E : V → V → Prop) (S : V → Prop) : Option V → Prop
  | none => True
  | some v => ∃ d, S d ∧ Reach E d v

theorem covered_step {E : V → V → Prop} {S : V → Prop} {a b : Option V}
    (hab : Aug E S a b) (ha : covered E S a) : covered E S b := by
  cases hab with
  | real he =>
    obtain ⟨d, hd, hr⟩ := ha
    exact ⟨d,hd,.snoc hr he⟩
  | out he => exact ⟨_,he,.refl _⟩
  | back _ => exact True.intro

theorem covered_reach {E : V → V → Prop} {S : V → Prop} {a b : Option V}
    (h : Reach (Aug E S) a b) (ha : covered E S a) : covered E S b := by
  induction h with
  | refl => exact ha
  | snoc _ he ih => exact covered_step he ih

theorem superroot_reach_iff {E : V → V → Prop} {S : V → Prop} (v : V) :
    Reach (Aug E S) none (some v) ↔ ∃ d, S d ∧ Reach E d v := by
  constructor
  · intro h
    exact covered_reach h True.intro
  · rintro ⟨d,hd,h⟩
    exact reach_trans (reach_edge (.out hd)) (lift_real h)

theorem superroot_connected_iff {E : V → V → Prop} (hs : ∀ u v, E u v → E v u)
    {S : V → Prop} :
    (∀ u v, Reach (Aug E S) u v) ↔ ∀ v, ∃ d, S d ∧ Reach E d v := by
  constructor
  · intro h v
    exact (superroot_reach_iff v).1 (h none (some v))
  · intro h
    have root (x : Option V) : Reach (Aug E S) none x := by
      cases x with
      | none => exact .refl _
      | some v => exact (superroot_reach_iff v).2 (h v)
    intro u v
    exact reach_trans (reach_symm (fun _ _ => aug_symm hs) (root u)) (root v)

def selected {k : Nat} (roots : Fin k → Option V) (v : V) : Prop :=
  ∃ i, roots i = some v

theorem selected_component_cover {E : V → V → Prop} (hs : ∀ u v, E u v → E v u)
    {k : Nat} {roots : Fin k → Option V} (conn : ∀ u v, Reach (Aug E (selected roots)) u v) :
    ∀ q : Component E hs, ∃ i : Fin k, ∃ d : V, roots i = some d ∧ comp E hs d = q := by
  intro q
  obtain ⟨v,hv⟩ := Quotient.exists_rep q
  obtain ⟨d,⟨i,hi⟩,hr⟩ := (superroot_connected_iff hs).1 conn v
  exact ⟨i,d,hi, (comp_eq_iff.2 hr).trans hv⟩

theorem selected_at_most_k_components {E : V → V → Prop}
    (hs : ∀ u v, E u v → E v u) {k : Nat} {roots : Fin k → Option V}
    (conn : ∀ u v, Reach (Aug E (selected roots)) u v) :
    ∃ j : Component E hs → Fin k, ∀ q r, j q = j r → q = r := by
  let h := selected_component_cover hs conn
  let j := fun q => Classical.choose (h q)
  refine ⟨j,?_⟩
  intro q r he
  obtain ⟨d,hd,hq⟩ := Classical.choose_spec (h q)
  obtain ⟨e,he',hr⟩ := Classical.choose_spec (h r)
  change j q = j r at he
  change roots (j q) = some d at hd
  change roots (j r) = some e at he'
  rw [he] at hd
  have hde := Option.some.inj (hd.symm.trans he')
  rw [hde] at hq
  exact hq.symm.trans hr

/-- Exact connectivity reduction for a graph on the selected real vertices,
    with depot predicate D. A bounded set of connected components, each
    containing a depot, is equivalent to a connected superroot augmentation
    using at most k depot pairs. Optional slots allow fewer than k choices. -/
theorem superroot_reduction {E : V → V → Prop}
    (hs : ∀ u v, E u v → E v u) (D : V → Prop) (k : Nat) :
    ((∀ v, ∃ d, D d ∧ Reach E d v) ∧
      ∃ j : Component E hs → Fin k, ∀ q r, j q = j r → q = r) ↔
    ∃ roots : Fin k → Option V,
      (∀ v, selected roots v → D v) ∧
      (∀ i j v, roots i = some v → roots j = some v → i = j) ∧
      (∀ u v, Reach (Aug E (selected roots)) u v) := by
  constructor
  · rintro ⟨hD,j,hj⟩
    have hqd (q : Component E hs) : ∃ d, D d ∧ comp E hs d = q := by
      obtain ⟨v,hv⟩ := Quotient.exists_rep q
      obtain ⟨d,hd,hr⟩ := hD v
      exact ⟨d,hd,(comp_eq_iff.2 hr).trans hv⟩
    let dep : Component E hs → V := fun q => Classical.choose (hqd q)
    have hd (q : Component E hs) : D (dep q) ∧ comp E hs (dep q) = q :=
      Classical.choose_spec (hqd q)
    classical
    let roots : Fin k → Option V := fun i =>
      if h : ∃ q, j q = i then some (dep (Classical.choose h)) else none
    have root_spec (q : Component E hs) : roots (j q) = some (dep q) := by
      have he : ∃ r, j r = j q := ⟨q,rfl⟩
      change (if h : ∃ r, j r = j q then some (dep (Classical.choose h)) else none) = _
      rw [dif_pos he, hj _ _ (Classical.choose_spec he)]
    have roots_spec (i : Fin k) (v : V) (hv : roots i = some v) :
        ∃ q, j q = i ∧ dep q = v := by
      unfold roots at hv
      split at hv
      · exact ⟨_,Classical.choose_spec ‹∃ q, j q = i›, Option.some.inj hv⟩
      · cases hv
    refine ⟨roots,?_,?_,?_⟩
    · rintro v ⟨i,hi⟩
      obtain ⟨q,_,hde⟩ := roots_spec i v hi
      rw [← hde]
      exact (hd q).1
    · intro i l v hi hl
      obtain ⟨q,hqi,hqv⟩ := roots_spec i v hi
      obtain ⟨r,hrl,hrv⟩ := roots_spec l v hl
      have eq : q = r := by
        rw [← (hd q).2,← (hd r).2, hqv, hrv]
      exact hqi.symm.trans (eq ▸ hrl)
    · apply (superroot_connected_iff hs).2
      intro v
      let q := comp E hs v
      refine ⟨dep q,⟨j q,root_spec q⟩,?_⟩
      exact comp_eq_iff.1 (hd q).2
  · rintro ⟨roots,hD,_,hc⟩
    refine ⟨?_,selected_at_most_k_components hs hc⟩
    intro v
    obtain ⟨d,hd,hr⟩ := (superroot_connected_iff hs).1 hc v
    exact ⟨d,hD d hd,hr⟩

/-- Real edge multiplicities can be clipped to two without changing support
    or parity. Zero multiplicities stay zero. -/
def cap2 (m : Nat) : Nat := if m = 0 then 0 else if m % 2 = 0 then 2 else 1

theorem cap2_bounds (m : Nat) : cap2 m ≤ m ∧ cap2 m ≤ 2 := by
  unfold cap2
  split <;> try omega
  split <;> omega

theorem cap2_support (m : Nat) : 0 < cap2 m ↔ 0 < m := by
  unfold cap2
  split <;> try omega
  split <;> omega

theorem cap2_parity (m : Nat) : cap2 m % 2 = m % 2 := by
  unfold cap2
  split <;> try omega
  split <;> omega

theorem cap2_capacity {m c : Nat} (h : m ≤ c) :
    cap2 m ≤ c ∧ cap2 m ≤ 2 := by
  obtain ⟨h1,h2⟩ := cap2_bounds m
  exact ⟨Nat.le_trans h1 h,h2⟩

/-- At each vertex, the sum of incident real edge multiplicities retains its
    parity after clipping. Repeated occurrences, including loops, allowed. -/
theorem cap2_degree_parity {E : Type u} (inc : List E) (f : E → Nat) :
    (inc.map (fun e => cap2 (f e))).sum % 2 = (inc.map f).sum % 2 := by
  induction inc with
  | nil => rfl
  | cons e es ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [Nat.add_mod (cap2 (f e)), Nat.add_mod (f e), cap2_parity, ih]

/-- Total nonnegative integral cost cannot grow under clipping. -/
theorem cap2_cost {E : Type u} (edges : List E) (f cost : E → Nat) :
    (edges.map (fun e => cap2 (f e) * cost e)).sum ≤
    (edges.map (fun e => f e * cost e)).sum := by
  induction edges with
  | nil => exact Nat.le_refl _
  | cons e es ih =>
    simp only [List.map_cons, List.sum_cons]
    have h := Nat.mul_le_mul_right (cost e) (cap2_bounds (f e)).1
    omega

theorem depot_pair_parity (degree : Nat) (chosen : Bool) :
    (degree + (if chosen then 2 else 0)) % 2 = degree % 2 := by
  cases chosen <;> simp <;> omega

theorem superroot_degree_even (slots : List Bool) :
    (slots.map (fun b => if b then 2 else 0)).sum % 2 = 0 := by
  induction slots with
  | nil => rfl
  | cons b bs ih =>
    simp only [List.map_cons,List.sum_cons]
    cases b <;> simp_all <;> omega

end VRPRoot

#print axioms VRPRoot.reach_edge
#print axioms VRPRoot.reach_trans
#print axioms VRPRoot.reach_symm
#print axioms VRPRoot.comp_eq_iff
#print axioms VRPRoot.aug_symm
#print axioms VRPRoot.lift_real
#print axioms VRPRoot.covered_step
#print axioms VRPRoot.covered_reach
#print axioms VRPRoot.superroot_reach_iff
#print axioms VRPRoot.superroot_connected_iff
#print axioms VRPRoot.selected_component_cover
#print axioms VRPRoot.selected_at_most_k_components
#print axioms VRPRoot.superroot_reduction
#print axioms VRPRoot.cap2_bounds
#print axioms VRPRoot.cap2_support
#print axioms VRPRoot.cap2_parity
#print axioms VRPRoot.cap2_capacity
#print axioms VRPRoot.cap2_degree_parity
#print axioms VRPRoot.cap2_cost
#print axioms VRPRoot.depot_pair_parity
#print axioms VRPRoot.superroot_degree_even
