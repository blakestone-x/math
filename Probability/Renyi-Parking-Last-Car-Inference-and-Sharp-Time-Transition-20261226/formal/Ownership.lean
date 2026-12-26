import Std

/-!
# Private and shared attempts in a jammed one-dimensional layout

Independent of Parking.lean. S contains real car starts only. Framed S k N
adds the two virtual starts -k and N when identifying the neighbors of x.
A car occupies [x,x+k) in mesh units. All predicates concern geometry.
-/

namespace Ownership

abbrev Layout := Int → Prop

def Legal (k N z : Int) : Prop := 0 ≤ z ∧ z + k ≤ N

def Hits (k x z : Int) : Prop := x < z + k ∧ z < x + k

structure Jammed (S : Layout) (k N : Int) : Prop where
  pos : 0 < k
  legal : ∀ x, S x → Legal k N x
  sep : ∀ x y, S x → S y → x < y → x + k ≤ y
  full : ∀ z, Legal k N z → ∃ x, S x ∧ Hits k x z

def Framed (S : Layout) (k N x : Int) : Prop :=
  x = -k ∨ S x ∨ x = N

structure Adj (S : Layout) (x y : Int) : Prop where
  left : S x
  right : S y
  lt : x < y
  empty : ∀ u, x < u → u < y → ¬ S u

def Private (S : Layout) (k N x z : Int) : Prop :=
  Legal k N z ∧ S x ∧ Hits k x z ∧
    ∀ u, S u → Hits k u z → u = x

def Shared (S : Layout) (k N x y z : Int) : Prop :=
  Legal k N z ∧ x < y ∧ S x ∧ S y ∧ Hits k x z ∧ Hits k y z ∧
    ∀ u, S u → Hits k u z → u = x ∨ u = y

variable {S : Layout} {k N z x y p n : Int}

theorem two_hits (h : Jammed S k N) (hz : Legal k N z)
    (hx : S x) (hy : S y) (ord : x < y)
    (cx : Hits k x z) (cy : Hits k y z) :
    Adj S x y ∧ Shared S k N x y z := by
  unfold Hits at cx cy
  refine ⟨⟨hx, hy, ord, ?_⟩, hz, ord, hx, hy, cx, cy, ?_⟩
  · intro u xu uy hu
    have := h.sep x u hx hu xu
    have := h.sep u y hu hy uy
    omega
  · intro u hu cu
    unfold Hits at cu
    rcases Int.lt_trichotomy u x with ux | eq | xu
    · have := h.sep u x hu hx ux
      have := h.sep x y hx hy ord
      omega
    · exact Or.inl eq
    · rcases Int.lt_trichotomy u y with uy | eq | yu
      · have := h.sep x u hx hu xu
        have := h.sep u y hu hy uy
        omega
      · exact Or.inr eq
      · have := h.sep x y hx hy ord
        have := h.sep y u hy hu yu
        omega

/-- Every legal attempted start conflicts with one car or two consecutive
    cars. The alternatives are mutually exclusive. -/
theorem partition (h : Jammed S k N) (hz : Legal k N z) :
    ((∃ a, Private S k N a z) ∨ (∃ a b, Adj S a b ∧ Shared S k N a b z)) ∧
    ¬ ((∃ a, Private S k N a z) ∧ (∃ a b, Shared S k N a b z)) := by
  constructor
  · obtain ⟨a, ha, ca⟩ := h.full z hz
    by_cases other : ∃ b, S b ∧ Hits k b z ∧ b ≠ a
    · right
      obtain ⟨b, hb, cb, ne⟩ := other
      rcases Int.lt_or_gt_of_ne ne with ba | ab
      · exact ⟨b, a, two_hits h hz hb ha ba cb ca⟩
      · exact ⟨a, b, two_hits h hz ha hb ab ca cb⟩
    · left
      refine ⟨a, hz, ha, ca, ?_⟩
      intro b hb cb
      by_cases e : b = a
      · exact e
      · exact False.elim (other ⟨b, hb, cb, e⟩)
  · rintro ⟨⟨a, _, _, _, onlyA⟩, ⟨b, c, _, bc, hb, hc, cb, cc, _⟩⟩
    have := onlyA b hb cb
    have := onlyA c hc cc
    omega

theorem private_unique {a : Int} (u : Private S k N x z)
    (v : Private S k N a z) : x = a := by
  exact v.2.2.2 x u.2.1 u.2.2.1

theorem shared_unique {a b : Int} (u : Shared S k N x y z)
    (v : Shared S k N a b z) : x = a ∧ y = b := by
  obtain ⟨_, xy, hx, hy, cx, cy, _⟩ := u
  obtain ⟨_, ab, _, _, _, _, onlyAB⟩ := v
  have := onlyAB x hx cx
  have := onlyAB y hy cy
  omega

/-- If the start x-k is legal, some car must occupy it or conflict with
    it, and the spacing rule makes that car the predecessor. Otherwise
    the predecessor is the left wall. -/
theorem predecessor (h : Jammed S k N) (hx : S x) :
    ∃ p, Adj (Framed S k N) p x := by
  have hk := h.pos
  have leg := h.legal x hx
  unfold Legal at leg
  by_cases room : k ≤ x
  · obtain ⟨a, ha, hit⟩ := h.full (x-k) (by unfold Legal; omega)
    unfold Hits at hit
    have la := h.legal a ha
    unfold Legal at la
    refine ⟨a, Or.inr (Or.inl ha), Or.inr (Or.inl hx), by omega, ?_⟩
    intro u au ux hu
    rcases hu with e | real | e
    · omega
    · have := h.sep a u ha real au
      have := h.sep u x real hx ux
      omega
    · omega
  · refine ⟨-k, Or.inl rfl, Or.inr (Or.inl hx), by omega, ?_⟩
    intro u au ux hu
    rcases hu with e | real | e
    · omega
    · have := h.sep u x real hx ux
      have := (h.legal u real).1
      omega
    · omega

theorem successor (h : Jammed S k N) (hx : S x) :
    ∃ n, Adj (Framed S k N) x n := by
  have hk := h.pos
  have leg := h.legal x hx
  unfold Legal at leg
  by_cases room : x + 2*k ≤ N
  · obtain ⟨a, ha, hit⟩ := h.full (x+k) (by unfold Legal; omega)
    unfold Hits at hit
    have la := h.legal a ha
    unfold Legal at la
    refine ⟨a, Or.inr (Or.inl hx), Or.inr (Or.inl ha), by omega, ?_⟩
    intro u xu ua hu
    rcases hu with e | real | e
    · omega
    · have := h.sep x u hx real xu
      have := h.sep u a real ha ua
      omega
    · omega
  · refine ⟨N, Or.inr (Or.inl hx), Or.inr (Or.inr rfl), by omega, ?_⟩
    intro u xu ua hu
    rcases hu with e | real | e
    · omega
    · have := h.sep x u hx real xu
      have := (h.legal u real).2
      omega
    · omega

theorem frame_bounds (h : Jammed S k N) (hx : S x)
    (l : Adj (Framed S k N) p x) (r : Adj (Framed S k N) x n) :
    -k ≤ p ∧ p + k ≤ x ∧ x + k ≤ n ∧ n ≤ N := by
  have hk := h.pos
  have leg := h.legal x hx
  unfold Legal at leg
  have px := l.lt
  have xn := r.lt
  have left : -k ≤ p ∧ p + k ≤ x := by
    rcases l.left with e | real | e
    · omega
    · have := h.sep p x real hx px
      have := (h.legal p real).1
      omega
    · omega
  rcases r.right with e | real | e
  · omega
  · have := h.sep x n hx real xn
    have := (h.legal n real).2
    omega
  · omega

theorem private_iff (h : Jammed S k N) (hx : S x)
    (l : Adj (Framed S k N) p x) (r : Adj (Framed S k N) x n) :
    Private S k N x z ↔ p + k ≤ z ∧ z ≤ n - k := by
  have bounds := frame_bounds h hx l r
  have hk := h.pos
  have px := l.lt
  have xn := r.lt
  constructor
  · rintro ⟨hz, _, hit, onlyX⟩
    unfold Legal at hz
    unfold Hits at hit
    constructor
    · rcases l.left with e | real | e
      · omega
      · by_cases a : p + k ≤ z
        · exact a
        · have := onlyX p real (by unfold Hits; omega)
          omega
      · omega
    · rcases r.right with e | real | e
      · omega
      · by_cases a : z ≤ n - k
        · exact a
        · have := onlyX n real (by unfold Hits; omega)
          omega
      · omega
  · intro interior
    have hz : Legal k N z := by unfold Legal; omega
    have onlyX : ∀ u, S u → Hits k u z → u = x := by
      intro u hu cu
      unfold Hits at cu
      rcases Int.lt_trichotomy u x with ux | e | xu
      · exact False.elim (l.empty u (by omega) ux (Or.inr (Or.inl hu)))
      · exact e
      · exact False.elim (r.empty u xu (by omega) (Or.inr (Or.inl hu)))
    obtain ⟨u, hu, cu⟩ := h.full z hz
    have := onlyX u hu cu
    subst u
    exact ⟨hz, hx, cu, onlyX⟩

theorem shared_iff (h : Jammed S k N) (g : Adj S x y) :
    Shared S k N x y z ↔ y - k + 1 ≤ z ∧ z ≤ x + k - 1 := by
  have xy := g.lt
  constructor
  · rintro ⟨_, _, _, _, cx, cy, _⟩
    unfold Hits at cx cy
    omega
  · intro bounds
    have := h.sep x y g.left g.right xy
    have := (h.legal x g.left).1
    have := (h.legal y g.right).2
    have hz : Legal k N z := by unfold Legal; omega
    exact (two_hits h hz g.left g.right xy (by unfold Hits; omega)
      (by unfold Hits; omega)).2

theorem adjacent_short (h : Jammed S k N) (g : Adj S x y) :
    y < x + 2*k := by
  have := (h.legal x g.left).1
  have := (h.legal y g.right).2
  have := h.pos
  by_cases e : y < x + 2*k
  · exact e
  · obtain ⟨u, hu, hit⟩ := h.full (x+k) (by unfold Legal; omega)
    unfold Hits at hit
    exact False.elim (g.empty u (by omega) (by omega) hu)

/-- Enumerate a closed integer interval, possibly empty. -/
def interval (a b : Int) : List Int :=
  (List.range (b - a + 1).toNat).map fun i : Nat => a + i

theorem mem_interval {a b : Int} :
    z ∈ interval a b ↔ a ≤ z ∧ z ≤ b := by
  simp only [interval, List.mem_map, List.mem_range]
  constructor
  · rintro ⟨i, hi, hz⟩
    omega
  · intro h
    exact ⟨(z-a).toNat, by omega, by omega⟩

theorem interval_nodup (a b : Int) : (interval a b).Nodup := by
  unfold interval List.Nodup
  apply List.pairwise_map.mpr
  apply List.Pairwise.imp _ List.nodup_range
  intro i j hij
  change i ≠ j at hij
  change a + (i : Int) ≠ a + (j : Int)
  omega

theorem private_list (h : Jammed S k N) (hx : S x)
    (l : Adj (Framed S k N) p x) (r : Adj (Framed S k N) x n) :
    let L := interval (p+k) (n-k)
    L.Nodup ∧ (∀ t, t ∈ L ↔ Private S k N x t) ∧
      (L.length : Int) = n - p - 2*k + 1 := by
  refine ⟨interval_nodup _ _, fun _ => mem_interval.trans (private_iff h hx l r).symm, ?_⟩
  have := frame_bounds h hx l r
  simp only [interval, List.length_map, List.length_range]
  omega

theorem shared_list (h : Jammed S k N) (g : Adj S x y) :
    let L := interval (y-k+1) (x+k-1)
    L.Nodup ∧ (∀ t, t ∈ L ↔ Shared S k N x y t) ∧
      (L.length : Int) = 2*k - 1 - (y - x) := by
  refine ⟨interval_nodup _ _, fun _ => mem_interval.trans (shared_iff h g).symm, ?_⟩
  have := adjacent_short h g
  simp only [interval, List.length_map, List.length_range]
  omega

/-! ## Finite first-attempt ranks -/

/-- At each legal site the car is accepted exactly when no earlier
    accepted site blocks it. For distinct ranks this is the greedy rule. -/
def Greedy (S : Layout) (k N : Int) (T : Int → Nat) : Prop :=
  ∀ z, Legal k N z → (S z ↔
    ¬ ∃ u, Legal k N u ∧ S u ∧ Hits k u z ∧ T u < T z)

theorem greedy_unique {R : Layout} {T : Int → Nat}
    (g : Greedy S k N T) (g' : Greedy R k N T) (hz : Legal k N z) :
    S z ↔ R z := by
  suffices aux : ∀ t : Nat, ∀ v, T v < t → Legal k N v → (S v ↔ R v) from
    aux (T z + 1) z (by omega) hz
  intro t
  induction t with
  | zero => intro v vt; omega
  | succ t ih =>
    intro v vt lv
    rw [g v lv, g' v lv]
    constructor
    · rintro nog ⟨u, lu, ru, hit, uv⟩
      exact nog ⟨u, lu, (ih u (by omega) lu).mpr ru, hit, uv⟩
    · rintro nog ⟨u, lu, su, hit, uv⟩
      exact nog ⟨u, lu, (ih u (by omega) lu).mp su, hit, uv⟩

theorem self_only (h : Jammed S k N) (hx : S x) (hy : S y)
    (hit : Hits k x y) : x = y := by
  unfold Hits at hit
  rcases Int.lt_trichotomy x y with lt | e | gt
  · have := h.sep x y hx hy lt
    omega
  · exact e
  · have := h.sep y x hy hx gt
    omega

/-- Local necessary and sufficient inequalities for a prescribed jammed
    configuration to be the greedy outcome for given first-attempt ranks. -/
theorem greedy_iff (h : Jammed S k N) (T : Int → Nat) :
    Greedy S k N T ↔
    (∀ a t, Private S k N a t → t ≠ a → T a < T t) ∧
    (∀ a b t, Shared S k N a b t → min (T a) (T b) < T t) := by
  constructor
  · intro g
    have earlier : ∀ v, Legal k N v → ¬ S v →
        ∃ u, S u ∧ Hits k u v ∧ T u < T v := by
      intro v lv absent
      by_cases e : ∃ u, S u ∧ Hits k u v ∧ T u < T v
      · exact e
      · apply False.elim
        apply absent
        apply (g v lv).mpr
        rintro ⟨u, _, su, hit, uv⟩
        exact e ⟨u, su, hit, uv⟩
    constructor
    · rintro a t ⟨lt, sa, ca, onlyA⟩ ne
      have absent : ¬ S t := fun st => ne (self_only h sa st ca).symm
      obtain ⟨u, su, hit, ut⟩ := earlier t lt absent
      have := onlyA u su hit
      subst u
      exact ut
    · rintro a b t ⟨lt, ab, sa, sb, ca, cb, onlyAB⟩
      have absent : ¬ S t := by
        intro st
        have := self_only h sa st ca
        have := self_only h sb st cb
        omega
      obtain ⟨u, su, hit, ut⟩ := earlier t lt absent
      rcases onlyAB u su hit with e | e <;> subst u <;> omega
  · rintro ⟨priv, share⟩ t lt
    constructor
    · rintro st ⟨u, _, su, hit, ut⟩
      have := self_only h su st hit
      subst u
      omega
    · intro no
      rcases (partition h lt).1 with ⟨a, onlyA⟩ | ⟨a, b, _, both⟩
      · have sa := onlyA.2.1
        by_cases e : t = a
        · exact e.symm ▸ sa
        · exact False.elim (no ⟨a, h.legal a sa, sa, onlyA.2.2.1, priv a t onlyA e⟩)
      · have mt := share a b t both
        obtain ⟨_, _, sa, sb, ca, cb, _⟩ := both
        by_cases at' : T a < T t
        · exact False.elim (no ⟨a, h.legal a sa, sa, ca, at'⟩)
        · exact False.elim (no ⟨b, h.legal b sb, sb, cb, by omega⟩)

end Ownership
