import CBUCycle
namespace CBUBox

open Set

variable {V D : Type*}

def box (L R : V → D → ℝ) (v : V) : Set (D → ℝ) :=
  {x | ∀ k, L v k ≤ x k ∧ x k ≤ R v k}

def openBox (L R : V → D → ℝ) (v : V) : Set (D → ℝ) :=
  {x | ∀ k, L v k < x k ∧ x k < R v k}

def AxisTouch (l r : V → ℝ) (u v : V) : Prop :=
  r u = l v ∨ l u = r v

def IntervalRep (adj : V → V → Prop) (l r : V → ℝ) : Prop :=
  (∀ v, l v < r v) ∧ ∀ u v, adj u v → AxisTouch l r u v

def BoxRep (adj : V → V → Prop) (axis : D) (L R : V → D → ℝ) : Prop :=
  (∀ v k, L v k < R v k) ∧
  (∀ u v, u ≠ v → ((box L R u ∩ box L R v).Nonempty ↔ adj u v)) ∧
  (∀ u v, u ≠ v → Disjoint (openBox L R u) (openBox L R v)) ∧
  (∀ u v, adj u v → AxisTouch (fun w => L w axis) (fun w => R w axis) u v ∧
    ∀ k, k ≠ axis → L u k < R v k ∧ L v k < R u k)

theorem intersection_iff (L R : V → D → ℝ) (u v : V)
    (h : ∀ w k, L w k < R w k) :
    (box L R u ∩ box L R v).Nonempty ↔ ∀ k, L u k ≤ R v k ∧ L v k ≤ R u k := by
  constructor
  · rintro ⟨x,hx⟩ k
    have hu := hx.1 k
    have hv := hx.2 k
    exact ⟨hu.1.trans hv.2,hv.1.trans hu.2⟩
  · intro hh
    refine ⟨fun k => max (L u k) (L v k), ?_, ?_⟩
    · intro k
      exact ⟨le_max_left _ _, max_le (h u k).le (hh k).2⟩
    · intro k
      exact ⟨le_max_right _ _, max_le (hh k).1 (h v k).le⟩

theorem disjoint_open_of_touch (L R : V → D → ℝ) (u v : V) (axis : D)
    (h : AxisTouch (fun w => L w axis) (fun w => R w axis) u v) :
    Disjoint (openBox L R u) (openBox L R v) := by
  rw [Set.disjoint_left]
  intro x hu hv
  have h₁ := hu axis
  have h₂ := hv axis
  rcases h with h|h <;> dsimp at h <;> linarith

theorem box_implies_interval (adj : V → V → Prop) (axis : D) (L R : V → D → ℝ)
    (h : BoxRep adj axis L R) :
    IntervalRep adj (fun v => L v axis) (fun v => R v axis) :=
  ⟨fun v => h.1 v axis, fun u v hA => (h.2.2.2 u v hA).1⟩

noncomputable def transverseL (adj : V → V → Prop) (v a b : V) : ℝ := by
  classical
  exact if a ≠ b ∧ ¬adj a b then (if v = b then 2 else 0) else 0

noncomputable def transverseR (adj : V → V → Prop) (v a b : V) : ℝ := by
  classical
  exact if a ≠ b ∧ ¬adj a b then (if v = a then 1 else 3) else 3

theorem transverse_positive (adj : V → V → Prop) (v a b : V) :
    transverseL adj v a b < transverseR adj v a b := by
  classical
  by_cases h : a ≠ b ∧ ¬adj a b
  · by_cases h₁ : v=a <;> by_cases h₂ : v=b
    · exact (h.1 (h₁.symm.trans h₂)).elim
    · norm_num [transverseL,transverseR,h,h.1.symm,h₁,h₂]
    · norm_num [transverseL,transverseR,h,h.1.symm,h₁,h₂]
    · norm_num [transverseL,transverseR,h,h.1.symm,h₁,h₂]
  · norm_num [transverseL,transverseR,h]

theorem transverse_edge (adj : V → V → Prop) (hs : Symmetric adj) (u v a b : V)
    (he : adj u v) :
    transverseL adj u a b < transverseR adj v a b := by
  classical
  by_cases h : a ≠ b ∧ ¬adj a b
  · by_cases h₁ : u=b <;> by_cases h₂ : v=a
    · exact (h.2 (by simpa [h₁,h₂] using hs he)).elim
    · norm_num [transverseL,transverseR,h,h.1.symm,h₁,h₂]
    · norm_num [transverseL,transverseR,h,h.1.symm,h₁,h₂]
    · norm_num [transverseL,transverseR,h,h.1.symm,h₁,h₂]
  · norm_num [transverseL,transverseR,h]

theorem transverse_nonedge (adj : V → V → Prop) (u v : V) (hne : u≠v)
    (he : ¬adj u v) :
    transverseR adj u u v < transverseL adj v u v := by
  classical
  norm_num [transverseL,transverseR, hne, he]

noncomputable def boxL (adj : V → V → Prop) (l : V → ℝ) (v : V) :
    Option (V × V) → ℝ
  | none => l v
  | some (a,b) => transverseL adj v a b

noncomputable def boxR (adj : V → V → Prop) (r : V → ℝ) (v : V) :
    Option (V × V) → ℝ
  | none => r v
  | some (a,b) => transverseR adj v a b

theorem positive_box_coords (adj : V → V → Prop) (l r : V → ℝ)
    (hp : ∀ v, l v < r v) :
    ∀ v k, boxL adj l v k < boxR adj r v k := by
  intro v k
  cases k with
  | none => exact hp v
  | some ab => exact transverse_positive adj v ab.1 ab.2

theorem interval_implies_box (adj : V → V → Prop) (hs : Symmetric adj)
    (l r : V → ℝ) (h : IntervalRep adj l r) :
    BoxRep adj none (boxL adj l) (boxR adj r) := by
  have hp := positive_box_coords adj l r h.1
  refine ⟨hp, ?_, ?_, ?_⟩
  · intro u v hne
    rw [intersection_iff _ _ _ _ hp]
    constructor
    · intro hi
      by_contra he
      have hh := (hi (some (u,v))).2
      have hlt := transverse_nonedge adj u v hne he
      exact (not_lt_of_ge hh) hlt
    · intro he k
      cases k with
      | none =>
        have ht := h.2 u v he
        change l u ≤ r v ∧ l v ≤ r u
        rcases ht with ht|ht <;> unfold AxisTouch at * <;>
          have hu := h.1 u <;> have hv := h.1 v <;> constructor <;> linarith
      | some ab =>
        exact ⟨(transverse_edge adj hs u v ab.1 ab.2 he).le,(transverse_edge adj hs v u ab.1 ab.2 (hs he)).le⟩
  · intro u v hne
    by_cases he : adj u v
    · exact disjoint_open_of_touch _ _ _ _ none (h.2 u v he)
    · rw [Set.disjoint_left]
      intro x hu hv
      have h₁ := (hu (some (u,v))).2
      have h₂ := (hv (some (u,v))).1
      have hlt := transverse_nonedge adj u v hne he
      change x (some (u,v)) < transverseR adj u u v at h₁
      change transverseL adj v u v < x (some (u,v)) at h₂
      linarith
  · intro u v he
    refine ⟨h.2 u v he, ?_⟩
    intro k hk
    cases k with
    | none => contradiction
    | some ab => exact ⟨transverse_edge adj hs u v ab.1 ab.2 he,transverse_edge adj hs v u ab.1 ab.2 (hs he)⟩

theorem interval_iff_boxes (adj : V → V → Prop) (hs : Symmetric adj) :
    (∃ l r, IntervalRep adj l r) ↔
    (∃ L R, BoxRep adj (none : Option (V × V)) L R) := by
  constructor
  · rintro ⟨l,r,h⟩
    exact ⟨_,_,interval_implies_box adj hs l r h⟩
  · rintro ⟨L,R,h⟩
    exact ⟨_,_,box_implies_interval adj none L R h⟩

theorem intersection_product (L R : V → D → ℝ) (u v : V) :
    box L R u ∩ box L R v =
      {x | ∀ k, max (L u k) (L v k) ≤ x k ∧ x k ≤ min (R u k) (R v k)} := by
  ext x
  constructor
  · intro h k
    exact ⟨max_le (h.1 k).1 (h.2 k).1, le_min (h.1 k).2 (h.2 k).2⟩
  · intro h
    refine ⟨?_,?_⟩
    · intro k
      exact ⟨(le_max_left _ _).trans (h k).1,(h k).2.trans (min_le_left _ _)⟩
    · intro k
      exact ⟨(le_max_right _ _).trans (h k).1,(h k).2.trans (min_le_right _ _)⟩

theorem contact_exact_axis (adj : V → V → Prop) (axis : D) (L R : V → D → ℝ)
    (h : BoxRep adj axis L R) (u v : V) (he : adj u v) :
    max (L u axis) (L v axis) = min (R u axis) (R v axis) ∧
    ∀ k, k≠axis → max (L u k) (L v k) < min (R u k) (R v k) := by
  have ht := h.2.2.2 u v he
  constructor
  · rcases ht.1 with ht'|ht'
    · change R u axis = L v axis at ht'
      have hu := h.1 u axis
      have hv := h.1 v axis
      rw [max_eq_right (by linarith), min_eq_left (by linarith), ht']
    · change L u axis = R v axis at ht'
      have hu := h.1 u axis
      have hv := h.1 v axis
      rw [max_eq_left (by linarith), min_eq_right (by linarith), ht']
  · intro k hk
    have hh := ht.2 k hk
    exact lt_min (max_lt (h.1 u k) hh.2) (max_lt hh.1 (h.1 v k))

theorem circular_adj_symm (p q : ℕ) (hq : 0 < q) (hp : 2*q ≤ p) :
    Symmetric (CBUCycle.CircularAdj p q) := by
  intro i j h
  rcases h with ⟨d,h1,h2,he⟩
  refine ⟨p-d,by omega,by omega,?_⟩
  rw [he]
  simp only [Nat.mod_add_mod]
  have hh : i.val+d+(p-d) = i.val+p := by omega
  rw [hh, Nat.add_mod_right, Nat.mod_eq_of_lt i.isLt]

theorem circular_interval_iff (p q : ℕ) (L R : Fin p → ℝ) :
    IntervalRep (CBUCycle.CircularAdj p q) L R ↔ CBUCycle.FiniteCircular p q L R := Iff.rfl

theorem circular_box_necessary (p q : ℕ) (hq : 0 < q) (hp : 2*q ≤ p)
    (axis : D) (L R : Fin p → D → ℝ)
    (h : BoxRep (CBUCycle.CircularAdj p q) axis L R) :
    2*p ≤ 5*q := by
  exact (CBUCycle.finite_circular_exact p q hq hp).1
    ⟨_,_,(circular_interval_iff p q _ _).1 (box_implies_interval _ _ _ _ h)⟩

theorem circular_box_exact (p q : ℕ) (hq : 0 < q) (hp : 2*q ≤ p) :
    (∃ L R, BoxRep (CBUCycle.CircularAdj p q) (none : Option (Fin p × Fin p)) L R) ↔
      2*p ≤ 5*q := by
  rw [← interval_iff_boxes _ (circular_adj_symm p q hq hp)]
  exact CBUCycle.finite_circular_exact p q hq hp

theorem interval_hom (G : V → V → Prop) (H : D → D → Prop)
    (f : V → D) (hf : ∀ u v, G u v → H (f u) (f v))
    (l r : D → ℝ) (h : IntervalRep H l r) :
    IntervalRep G (fun v => l (f v)) (fun v => r (f v)) :=
  ⟨fun _ => h.1 _, fun u v he => h.2 _ _ (hf u v he)⟩

theorem box_hom (G : V → V → Prop) (H : D → D → Prop) (hs : Symmetric G)
    (f : V → D) (hf : ∀ u v, G u v → H (f u) (f v))
    {E : Type*} (axis : E) (L R : D → E → ℝ) (h : BoxRep H axis L R) :
    ∃ L' R', BoxRep G (none : Option (V × V)) L' R' := by
  let hi := interval_hom G H f hf _ _ (box_implies_interval H axis L R h)
  exact ⟨_,_,interval_implies_box G hs _ _ hi⟩

theorem circular_coloring_guarantee (G : V → V → Prop) (hs : Symmetric G)
    (p q : ℕ) (hq : 0 < q) (hp : 2*q ≤ p) (hr : 2*p ≤ 5*q)
    (f : V → Fin p) (hf : ∀ u v, G u v → CBUCycle.CircularAdj p q (f u) (f v)) :
    ∃ L R, BoxRep G (none : Option (V × V)) L R := by
  obtain ⟨L,R,h⟩ := (circular_box_exact p q hq hp).2 hr
  exact box_hom G _ hs f hf none L R h

def CircularColorable (G : V → V → Prop) (p q : ℕ) : Prop :=
  ∃ f : V → Fin p, ∀ u v, G u v → CBUCycle.CircularAdj p q (f u) (f v)

def BoxRepresentable (G : V → V → Prop) : Prop :=
  ∃ L R, BoxRep G (none : Option (V × V)) L R

def UniversalClosed (c : ℝ) : Prop :=
  ∀ n (G : Fin n → Fin n → Prop), Symmetric G →
    (∃ p q : ℕ, 0 < q ∧ 2*q≤p ∧ (p:ℝ)/(q:ℝ) ≤ c ∧ CircularColorable G p q) →
      BoxRepresentable G

def UniversalStrict (c : ℝ) : Prop :=
  ∀ n (G : Fin n → Fin n → Prop), Symmetric G →
    (∃ p q : ℕ, 0 < q ∧ 2*q≤p ∧ (p:ℝ)/(q:ℝ) < c ∧ CircularColorable G p q) →
      BoxRepresentable G

theorem universal_closed_lower (c : ℝ) (hc : c ≤ 5/2) : UniversalClosed c := by
  intro n G hs hh
  rcases hh with ⟨p,q,hq,hpq,hr,f,hf⟩
  have hqR : (0:ℝ) < q := by exact_mod_cast hq
  have hR := (div_le_iff₀ hqR).1 (hr.trans hc)
  have hi : 2*p ≤ 5*q := by
    have h' : (2:ℝ)*p ≤ 5*q := by linarith
    exact_mod_cast h'
  exact circular_coloring_guarantee G hs p q hq hpq hi f hf

theorem universal_strict_lower (c : ℝ) (hc : c ≤ 5/2) : UniversalStrict c := by
  intro n G hs hh
  rcases hh with ⟨p,q,hq,hpq,hr,hf⟩
  exact universal_closed_lower c hc n G hs ⟨p,q,hq,hpq,hr.le,hf⟩

theorem universal_strict_upper (c : ℝ) (hc : 5/2 < c) : ¬ UniversalStrict c := by
  intro h
  obtain ⟨r,hr,hratio⟩ := CBUCycle.witnesses_arbitrarily_close c hc
  let p := 5*r+3
  let q := 2*r+1
  let G := CBUCycle.CircularAdj p q
  have hq : 0 < q := by dsimp [q]; omega
  have hp : 2*q ≤ p := by dsimp [p,q]; omega
  have hh : BoxRepresentable G := h p G (circular_adj_symm p q hq hp)
    ⟨p,q,hq,hp,hratio, id,fun _ _ he => he⟩
  have hbad := (circular_box_exact p q hq hp).1 hh
  dsimp [p,q] at hbad
  omega

theorem universal_closed_upper (c : ℝ) (hc : 5/2 < c) : ¬ UniversalClosed c := by
  intro h
  apply universal_strict_upper c hc
  intro n G hs hh
  rcases hh with ⟨p,q,hq,hpq,hr,hf⟩
  exact h n G hs ⟨p,q,hq,hpq,hr.le,hf⟩

theorem universal_closed_exact (c : ℝ) : UniversalClosed c ↔ c ≤ 5/2 := by
  exact ⟨fun h => le_of_not_gt (fun hc => universal_closed_upper c hc h), universal_closed_lower c⟩

theorem universal_strict_exact (c : ℝ) : UniversalStrict c ↔ c ≤ 5/2 := by
  exact ⟨fun h => le_of_not_gt (fun hc => universal_strict_upper c hc h), universal_strict_lower c⟩

end CBUBox

#print axioms CBUBox.intersection_iff
#print axioms CBUBox.disjoint_open_of_touch
#print axioms CBUBox.box_implies_interval
#print axioms CBUBox.transverse_positive
#print axioms CBUBox.transverse_edge
#print axioms CBUBox.transverse_nonedge
#print axioms CBUBox.positive_box_coords
#print axioms CBUBox.interval_implies_box
#print axioms CBUBox.interval_iff_boxes
#print axioms CBUBox.intersection_product
#print axioms CBUBox.contact_exact_axis
#print axioms CBUBox.circular_adj_symm
#print axioms CBUBox.circular_interval_iff
#print axioms CBUBox.circular_box_necessary
#print axioms CBUBox.circular_box_exact
#print axioms CBUBox.interval_hom
#print axioms CBUBox.box_hom
#print axioms CBUBox.circular_coloring_guarantee
#print axioms CBUBox.universal_closed_lower
#print axioms CBUBox.universal_strict_lower
#print axioms CBUBox.universal_strict_upper
#print axioms CBUBox.universal_closed_upper
#print axioms CBUBox.universal_closed_exact
#print axioms CBUBox.universal_strict_exact
