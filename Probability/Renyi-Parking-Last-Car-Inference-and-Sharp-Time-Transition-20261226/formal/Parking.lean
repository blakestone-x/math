import Std

/-!
# One-dimensional parking after a cutoff

All coordinates and distances are in mesh units. A car starting at x occupies
the half-open interval [x,x+k). A layout is a predicate on integers, including
the two virtual cars that bound the street. There is no stochastic hypothesis.
-/

namespace Parking

abbrev Layout := Int → Prop

/-- Consecutive starts in a layout. -/
structure Gap (S : Layout) (a b : Int) : Prop where
  left : S a
  right : S b
  lt : a < b
  empty : ∀ z, a < z → z < b → ¬ S z

/-- A start that avoids every existing car. -/
def Fits (S : Layout) (k x : Int) : Prop :=
  ∀ y, S y → y + k ≤ x ∨ x + k ≤ y

def Jammed (S : Layout) (k lo hi : Int) : Prop :=
  ∀ x, lo < x → x < hi → ¬ Fits S k x

/-- Initial layout I and an arbitrary later layout F. The hypothesis
    'short' says that every initial free interval has length < 2k. -/
structure Extension (I F : Layout) (k lo hi : Int) : Prop where
  pos : 0 < k
  walls : I lo ∧ I hi
  bounded : ∀ x, F x → lo ≤ x ∧ x ≤ hi
  keep : ∀ x, I x → F x
  sep : ∀ a b, F a → F b → a < b → a + k ≤ b
  short : ∀ a b, Gap I a b → b < a + 3 * k

variable {I F : Layout} {k lo hi a b c d x : Int}

/-- Explicit list of starts in the gap, including both legal endpoints. -/
def starts (k a b : Int) : List Int :=
  (List.range (b - a - 2*k + 1).toNat).map (fun i : Nat => a + k + i)

theorem starts_length (k a b : Int) :
    (starts k a b).length = (b - a - 2*k + 1).toNat := by
  simp [starts]

theorem starts_nodup (k a b : Int) : (starts k a b).Nodup := by
  unfold starts List.Nodup
  apply List.pairwise_map.mpr
  apply List.Pairwise.imp _ List.nodup_range
  intro i j hij
  change i ≠ j at hij
  change a + k + (i : Int) ≠ a + k + (j : Int)
  omega

theorem mem_starts : x ∈ starts k a b ↔ a + k ≤ x ∧ x + k ≤ b := by
  simp only [starts, List.mem_map, List.mem_range]
  constructor
  · rintro ⟨i, hi', hx⟩
    omega
  · intro hx
    exact ⟨(x - a - k).toNat, by omega, by omega⟩

theorem starts_correct (g : Gap I a b) (hk : 0 < k) :
    x ∈ starts k a b ↔ a < x ∧ x < b ∧ Fits I k x := by
  rw [mem_starts]
  constructor
  · intro h
    refine ⟨by omega, by omega, ?_⟩
    intro y hy
    by_cases h' : a < y ∧ y < b
    · exact False.elim (g.empty y h'.1 h'.2 hy)
    · omega
  · rintro ⟨h₁, h₂, fit⟩
    have ha := fit a g.left
    have hb := fit b g.right
    omega

theorem Gap.eq_left (g : Gap I a b) (g' : Gap I c b) : a = c := by
  rcases Int.lt_trichotomy a c with hac | hac | hca
  · exact False.elim (g.empty c hac g'.lt g'.left)
  · exact hac
  · exact False.elim (g'.empty a hca g.lt g.left)

theorem Gap.eq_right (g : Gap I a b) (g' : Gap I a d) : b = d := by
  rcases Int.lt_trichotomy b d with hbd | hbd | hdb
  · exact False.elim (g'.empty b g.lt hbd g.right)
  · exact hbd
  · exact False.elim (g.empty d g'.lt hdb g'.right)

/-- Scan downwards to the nearest earlier start. -/
private theorem prev_start (I : Layout) [DecidablePred I] (lo x : Int)
    (hlo : I lo) (hx : lo < x) :
    ∃ a, I a ∧ a < x ∧ ∀ y, a < y → y < x → ¬ I y := by
  by_cases h : I (x - 1)
  · exact ⟨x - 1, h, by omega, by intro y hy hy'; omega⟩
  · have hne : lo ≠ x - 1 := by intro e; exact h (e ▸ hlo)
    obtain ⟨a, ha, ha', emp⟩ := prev_start I lo (x - 1) hlo (by omega)
    refine ⟨a, ha, by omega, ?_⟩
    intro y hy hy'
    by_cases e : y = x - 1
    · exact e.symm ▸ h
    · exact emp y hy (by omega)
termination_by (x - lo).toNat
decreasing_by omega

/-- Scan upwards to the nearest later start. -/
private theorem next_start (I : Layout) [DecidablePred I] (hi x : Int)
    (hhi : I hi) (hx : x < hi) :
    ∃ b, I b ∧ x < b ∧ ∀ y, x < y → y < b → ¬ I y := by
  by_cases h : I (x + 1)
  · exact ⟨x + 1, h, by omega, by intro y hy hy'; omega⟩
  · have hne : hi ≠ x + 1 := by intro e; exact h (e ▸ hhi)
    obtain ⟨b, hb, hb', emp⟩ := next_start I hi (x + 1) hhi (by omega)
    refine ⟨b, hb, by omega, ?_⟩
    intro y hy hy'
    by_cases e : y = x + 1
    · exact e.symm ▸ h
    · exact emp y (by omega) hy'
termination_by (hi - x).toNat
decreasing_by omega

theorem enclosing_gap [DecidablePred I] (h : Extension I F k lo hi)
    (hx : F x) (newx : ¬ I x) : ∃ a b, Gap I a b ∧ a < x ∧ x < b := by
  have h₁ : x ≠ lo := by intro e; exact newx (e.symm ▸ h.walls.1)
  have h₂ : x ≠ hi := by intro e; exact newx (e.symm ▸ h.walls.2)
  have hbnd := h.bounded x hx
  obtain ⟨a, ha, hax, ea⟩ := prev_start I lo x h.walls.1 (by omega)
  obtain ⟨b, hb, hxb, eb⟩ := next_start I hi x h.walls.2 (by omega)
  refine ⟨a, b, ⟨ha, hb, by omega, ?_⟩, hax, hxb⟩
  intro z haz hzb
  rcases Int.lt_trichotomy z x with hzx | e | hxz
  · exact ea z haz hzx
  · exact e.symm ▸ newx
  · exact eb z hxz hzb

theorem at_most_one (h : Extension I F k lo hi) (g : Gap I a b)
    (hx : F x) (hax : a < x) (hxb : x < b) :
    ∀ y, F y → a < y → y < b → y = x := by
  intro y hy hay hyb
  have hsize := h.short a b g
  have ha := h.keep a g.left
  have hb := h.keep b g.right
  rcases Int.lt_trichotomy y x with hyx | e | hxy
  · have p := h.sep a y ha hy hay
    have q := h.sep y x hy hx hyx
    have r := h.sep x b hx hb hxb
    omega
  · exact e
  · have p := h.sep a x ha hx hax
    have q := h.sep x y hx hy hxy
    have r := h.sep y b hy hb hyb
    omega

/-- The two final spacings determine the number of initial choices, and
    the two final neighbors were both already present at the cutoff. -/
theorem insertion [DecidablePred I] (h : Extension I F k lo hi)
    (hx : F x) (newx : ¬ I x) :
    ∃ a b, Gap I a b ∧ Gap F a x ∧ Gap F x b ∧ x ∈ starts k a b ∧
      (starts k a b).length = (x - a - k).toNat + (b - x - k).toNat + 1 ∧
      ∀ y, F y → a < y → y < b → y = x := by
  obtain ⟨a, b, g, hax, hxb⟩ := enclosing_gap h hx newx
  have ha := h.keep a g.left
  have hb := h.keep b g.right
  have l := h.sep a x ha hx hax
  have r := h.sep x b hx hb hxb
  have uniq := at_most_one h g hx hax hxb
  refine ⟨a, b, g, ⟨ha, hx, hax, ?_⟩, ⟨hx, hb, hxb, ?_⟩,
    mem_starts.mpr ⟨l, r⟩, ?_, uniq⟩
  · intro y hay hyx hy
    have := uniq y hy hay (by omega)
    omega
  · intro y hxy hyb hy
    have := uniq y hy (by omega) hyb
    omega
  · rw [starts_length]
    omega

theorem new_iff [DecidablePred I] (h : Extension I F k lo hi)
    (l : Gap F a x) (r : Gap F x b) : ¬ I x ↔ Gap I a b := by
  constructor
  · intro newx
    obtain ⟨c, d, g, l', r', _⟩ := insertion h l.right newx
    have ec := l.eq_left l'
    have ed := r.eq_right r'
    subst c d
    exact g
  · exact fun g => g.empty x l.lt r.lt

/-- With a jammed final layout, each initially active gap has exactly
    one final occupant. The reverse implication excludes occupants in
    initially inactive gaps. -/
theorem filled_iff (h : Extension I F k lo hi) (jam : Jammed F k lo hi)
    (g : Gap I a b) :
    0 < (starts k a b).length ↔
      ∃ x, F x ∧ a < x ∧ x < b ∧ ∀ y, F y → a < y → y < b → y = x := by
  have ha := h.keep a g.left
  have hb := h.keep b g.right
  have hk := h.pos
  rw [starts_length]
  constructor
  · intro w
    by_cases occupied : ∃ x, F x ∧ a < x ∧ x < b
    · obtain ⟨z, hz, haz, hzb⟩ := occupied
      exact ⟨z, hz, haz, hzb, at_most_one h g hz haz hzb⟩
    · have f : Gap F a b :=
        ⟨ha, hb, g.lt, fun z haz hzb hz => occupied ⟨z, hz, haz, hzb⟩⟩
      have b₁ := h.bounded a ha
      have b₂ := h.bounded b hb
      have mem : a + k ∈ starts k a b := mem_starts.mpr (by omega)
      exact False.elim (jam (a+k) (by omega) (by omega)
        ((starts_correct f hk).mp mem).2.2)
  · rintro ⟨z, hz, haz, hzb, _⟩
    have l := h.sep a z ha hz haz
    have r := h.sep z b hz hb hzb
    omega

/-! ## Local witnesses for two narrow gaps -/

def Narrow (I : Layout) (k : Int) (m : Nat) (a b : Int) : Prop :=
  Gap I a b ∧ 0 < (starts k a b).length ∧ (starts k a b).length ≤ m

/-- Candidate right endpoints of a gap with 1 to m choices. -/
def ends (k : Int) (m : Nat) (a : Int) : List Int :=
  (List.range m).map (fun i : Nat => a + 2*k + i)

theorem ends_length (k : Int) (m : Nat) (a : Int) :
    (ends k m a).length = m := by simp [ends]

theorem mem_ends {m : Nat} :
    b ∈ ends k m a ↔ a + 2*k ≤ b ∧ b < a + 2*k + m := by
  simp only [ends, List.mem_map, List.mem_range]
  constructor
  · rintro ⟨i, hi', hb⟩
    omega
  · intro h
    exact ⟨(b - a - 2*k).toNat, by omega, by omega⟩

theorem narrow_iff {m : Nat} :
    Narrow I k m a b ↔ Gap I a b ∧ b ∈ ends k m a := by
  unfold Narrow
  rw [starts_length, mem_ends]
  exact and_congr_right fun _ => by omega

/-- Two candidates sharing an endpoint, with leftmost start a fixed. -/
def chains (k : Int) (m : Nat) (a : Int) : List (Int × Int) :=
  (ends k m a).flatMap fun b => (ends k m b).map fun d => (b, d)

/-- Candidate pairs anchored at a and c with a < c ≤ a + w. This list
    overcounts disjoint pairs by allowing invalid relative placements. -/
def pairs (k : Int) (m w : Nat) (a : Int) : List (Int × Int × Int) :=
  (List.range w).flatMap fun r : Nat =>
    let c := a + 1 + r
    (ends k m a).flatMap fun b => (ends k m c).map fun d => (b, c, d)

private theorem sum_rep (m n : Nat) :
    (List.replicate m n).sum = m * n := by
  induction m with
  | zero => simp
  | succ m ih => simp [List.replicate_succ, ih, Nat.succ_mul, Nat.add_comm]

theorem chains_length (k : Int) (m : Nat) (a : Int) :
    (chains k m a).length = m * m := by
  simp [chains, List.length_flatMap, ends_length, List.map_const', sum_rep]

theorem pairs_length (k : Int) (m w : Nat) (a : Int) :
    (pairs k m w a).length = w * (m * m) := by
  simp [pairs, List.length_flatMap, ends_length, List.map_const', sum_rep]

theorem Gap.ordered (g : Gap I a b) (g' : Gap I c d) (ord : a < c) : b ≤ c := by
  by_cases h : c < b
  · exact False.elim (g.empty c ord h g'.left)
  · omega

def Witness (I : Layout) (k : Int) (m w : Nat) (a b c d : Int) : Prop :=
  I a ∧ I b ∧ I c ∧ I d ∧ a < b ∧ c < d ∧
    ((b = c ∧ (b, d) ∈ chains k m a) ∨
     (b < c ∧ (b, c, d) ∈ pairs k m w a))

/-- Every pair of distinct nearby narrow gaps, in order, is covered
    by the above lists of three-start and four-start configurations. -/
theorem two_gaps {m w : Nat} (g : Narrow I k m a b) (g' : Narrow I k m c d)
    (ord : a < c) (near : c ≤ a + w) :
    Witness I k m w a b c d := by
  obtain ⟨l, hb⟩ := narrow_iff.mp g
  obtain ⟨r, hd⟩ := narrow_iff.mp g'
  have hbc := l.ordered r ord
  refine ⟨l.left, l.right, r.left, r.right, l.lt, r.lt, ?_⟩
  by_cases e : b = c
  · left
    subst c
    exact ⟨rfl, List.mem_flatMap.mpr ⟨b, hb, List.mem_map.mpr ⟨d, hd, rfl⟩⟩⟩
  · right
    refine ⟨by omega, ?_⟩
    let t := (c - a - 1).toNat
    have ht : t ∈ List.range w := List.mem_range.mpr (by unfold t; omega)
    have eq : a + 1 + t = c := by unfold t; omega
    unfold pairs
    apply List.mem_flatMap.mpr
    refine ⟨t, ht, ?_⟩
    dsimp only
    rw [eq]
    exact List.mem_flatMap.mpr ⟨b, hb, List.mem_map.mpr ⟨d, hd, rfl⟩⟩

/-- Apply the classification to two new cars, using only final free
    spacings and their separation to bound the candidate lists. -/
theorem two_insertions [DecidablePred I] {m w : Nat} {y : Int}
    (h : Extension I F k lo hi)
    (l : Gap F a x) (r : Gap F x b) (l' : Gap F c y) (r' : Gap F y d)
    (nx : ¬ I x) (ny : ¬ I y) (ord : x < y) (near : y ≤ x + w)
    (small : (x - a - k).toNat + (b - x - k).toNat < m)
    (small' : (y - c - k).toNat + (d - y - k).toNat < m) :
    Witness I k m (w + m - 1) a b c d := by
  have g := (new_iff h l r).mp nx
  have g' := (new_iff h l' r').mp ny
  have ax := h.sep a x l.left l.right l.lt
  have xb := h.sep x b r.left r.right r.lt
  have cy := h.sep c y l'.left l'.right l'.lt
  have yd := h.sep y d r'.left r'.right r'.lt
  apply two_gaps
  · exact narrow_iff.mpr ⟨g, mem_ends.mpr (by omega)⟩
  · exact narrow_iff.mpr ⟨g', mem_ends.mpr (by omega)⟩
  · rcases Int.lt_trichotomy a c with lt | eq | gt
    · exact lt
    · subst c
      have eb := g.eq_right g'
      subst d
      have := at_most_one h g l.right l.lt r.lt y l'.right l'.lt r'.lt
      omega
    · have := g'.ordered g gt
      have := r'.lt
      have := l.lt
      omega
  · omega

end Parking
