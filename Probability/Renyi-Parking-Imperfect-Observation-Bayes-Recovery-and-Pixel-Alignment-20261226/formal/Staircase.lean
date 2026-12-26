import Std

/-!
# Counting distinct costs of nonconstant ordered triples

The alphabet is indexed from zero. The arithmetic argument works for
any strictly increasing sequence in the naturals such that later values
are at least three times earlier ones. It uses order bounds on the
largest index, without a choice of numeral representation.
-/

namespace Staircase

abbrev Triple := Nat × Nat × Nat

def Eligible (t : Triple) : Prop :=
  t.1 ≤ t.2.1 ∧ t.2.1 ≤ t.2.2 ∧ t.1 < t.2.2

def cost (f : Nat → Nat) (t : Triple) : Nat :=
  f t.1 + f t.2.1 + f t.2.2

def differences (f : Nat → Nat) (t : Triple) : Nat × Nat :=
  (f t.2.1 - f t.1, f t.2.2 - f t.2.1)

def Sparse (f : Nat → Nat) : Prop :=
  ∀ i j, i < j → f i < f j ∧ 3 * f i ≤ f j

def h : Nat → Nat
  | 0 => 0
  | n+1 => 3^n

theorem powers_sparse : Sparse h := by
  intro i j ij
  cases i with
  | zero =>
    cases j with
    | zero => omega
    | succ j => exact ⟨Nat.pow_pos (by decide : 0 < 3), Nat.zero_le _⟩
  | succ i =>
    cases j with
    | zero => omega
    | succ j =>
      have pos : 0 < 3^i := Nat.pow_pos (by decide)
      have step : 3^(i+1) ≤ 3^j := Nat.pow_le_pow_right (by decide) (by omega)
      rw [Nat.pow_succ, Nat.mul_comm] at step
      simp only [h]
      omega

variable {f : Nat → Nat} {i j k a b : Nat} {t u : Triple}

theorem Sparse.mono (hf : Sparse f) (ij : i ≤ j) : f i ≤ f j := by
  by_cases e : i = j
  · exact e ▸ Nat.le_refl _
  · exact Nat.le_of_lt (hf i j (by omega)).1

theorem Sparse.inj (hf : Sparse f) (e : f i = f j) : i = j := by
  rcases Nat.lt_trichotomy i j with lt | eq | gt
  · have := (hf i j lt).1
    omega
  · exact eq
  · have := (hf j i gt).1
    omega

theorem positive (hf : Sparse f) (ht : Eligible t) :
    0 < cost f t ∧ 0 < (differences f t).1 + (differences f t).2 := by
  have := (hf _ _ ht.2.2).1
  simp only [cost, differences]
  omega

private theorem pair_separated (hf : Sparse f) (ij : i ≤ j) (jb : j < b) :
    f i + f j < f a + f b := by
  have := hf.mono ij
  have := hf _ _ jb
  omega

theorem pair_unique (hf : Sparse f) (ij : i ≤ j) (ab : a ≤ b)
    (e : f i + f j = f a + f b) : i = a ∧ j = b := by
  rcases Nat.lt_trichotomy j b with lt | eq | gt
  · have := pair_separated (a := a) hf ij lt
    omega
  · subst b
    exact ⟨hf.inj (by omega), rfl⟩
  · have := pair_separated (a := i) hf ab gt
    omega

/-- The largest symbol in an eligible triple determines a band of
    sums. The exclusion of constants makes the upper inequality strict. -/
theorem cost_separated (hf : Sparse f) (ht : Eligible t)
    (lt : t.2.2 < u.2.2) : cost f t < cost f u := by
  have := (hf _ _ ht.2.2).1
  have := hf.mono ht.2.1
  have := (hf _ _ lt).2
  unfold cost
  omega

theorem cost_unique (hf : Sparse f) (ht : Eligible t) (hu : Eligible u)
    (e : cost f t = cost f u) : t = u := by
  rcases Nat.lt_trichotomy t.2.2 u.2.2 with lt | eq | gt
  · have := cost_separated hf ht lt
    omega
  · unfold cost at e
    rw [eq] at e
    obtain ⟨p,q⟩ := pair_unique hf ht.1 hu.1 (Nat.add_right_cancel e)
    exact Prod.ext p (Prod.ext q eq)
  · have := cost_separated hf hu gt
    omega

private theorem difference_separated (hf : Sparse f) (ab : a < b) (jb : j < b) :
    f j - f i < f b - f a := by
  have := hf _ _ ab
  have := hf _ _ jb
  omega

/-- Every positive difference has unique endpoints. -/
theorem difference_unique (hf : Sparse f) (ij : i < j) (ab : a < b)
    (e : f j - f i = f b - f a) : i = a ∧ j = b := by
  rcases Nat.lt_trichotomy j b with lt | eq | gt
  · have := difference_separated (i := i) hf ab lt
    omega
  · subst b
    have := (hf _ _ ij).1
    have := (hf _ _ ab).1
    exact ⟨hf.inj (by omega), rfl⟩
  · have := difference_separated (i := a) hf ij gt
    omega

/-- The sum of the two differences determines the two extremal
    indices. The first difference then recovers the middle index. -/
theorem differences_unique (hf : Sparse f) (ht : Eligible t) (hu : Eligible u)
    (e : differences f t = differences f u) : t = u := by
  have h₁ := hf.mono ht.1
  have h₂ := hf.mono ht.2.1
  have h₃ := hf.mono hu.1
  have h₄ := hf.mono hu.2.1
  simp only [differences, Prod.mk.injEq] at e
  obtain ⟨l,r⟩ := difference_unique hf ht.2.2 hu.2.2 (by omega)
  rw [l] at h₁ e
  exact Prod.ext l (Prod.ext (hf.inj (by omega)) r)

theorem powers_unique (ht : Eligible t) (hu : Eligible u) :
    (cost h t = cost h u → t = u) ∧
    (differences h t = differences h u → t = u) :=
  ⟨cost_unique powers_sparse ht hu, differences_unique powers_sparse ht hu⟩

/-! ## An exact enumeration on the first n letters -/

/-- Fix largest index k and smallest index i. The middle index runs
    from i through k inclusive when i < k. -/
def strip (k i : Nat) : List Triple :=
  (List.range (k-i+1)).map fun r => (i, i+r, k)

def row (k : Nat) : List Triple :=
  (List.range k).flatMap (strip k)

def triples (n : Nat) : List Triple :=
  (List.range n).flatMap row

theorem mem_strip (ik : i < k) :
    t ∈ strip k i ↔ t.1 = i ∧ t.2.2 = k ∧ i ≤ t.2.1 ∧ t.2.1 ≤ k := by
  rcases t with ⟨a,b,d⟩
  simp only [strip, List.mem_map, List.mem_range, Prod.mk.injEq]
  constructor
  · rintro ⟨r, hr, e⟩
    omega
  · intro h'
    exact ⟨b-i, by omega, by omega⟩

theorem mem_row : t ∈ row k ↔ Eligible t ∧ t.2.2 = k := by
  simp only [row, List.mem_flatMap, List.mem_range]
  constructor
  · rintro ⟨a, ha, hit⟩
    rw [mem_strip ha] at hit
    unfold Eligible
    omega
  · rintro ⟨ht, e⟩
    subst k
    exact ⟨t.1, ht.2.2, (mem_strip ht.2.2).mpr ⟨rfl, rfl, ht.1, ht.2.1⟩⟩

theorem mem_triples {n : Nat} :
    t ∈ triples n ↔ Eligible t ∧ t.2.2 < n := by
  simp only [triples, List.mem_flatMap, List.mem_range, mem_row]
  constructor
  · rintro ⟨z, hz, ht, eq⟩
    exact ⟨ht, eq.symm ▸ hz⟩
  · rintro ⟨ht, hz⟩
    exact ⟨t.2.2, hz, ht, rfl⟩

theorem strip_nodup (k i : Nat) : (strip k i).Nodup := by
  unfold strip List.Nodup
  apply List.pairwise_map.mpr
  apply List.Pairwise.imp _ List.nodup_range
  intro a b ne
  change a ≠ b at ne
  change (i,i+a,k) ≠ (i,i+b,k)
  exact fun e => ne (Nat.add_left_cancel (congrArg (fun t : Triple => t.2.1) e))

theorem row_nodup (k : Nat) : (row k).Nodup := by
  unfold row List.Nodup
  apply List.pairwise_flatMap.mpr
  constructor
  · exact fun i _ => strip_nodup k i
  · apply List.Pairwise.imp_of_mem _ List.nodup_range
    intro a b ha hb ne x hx y hy eq
    rw [List.mem_range] at ha hb
    subst y
    exact ne (((mem_strip ha).mp hx).1.symm.trans ((mem_strip hb).mp hy).1)

theorem triples_nodup (n : Nat) : (triples n).Nodup := by
  unfold triples List.Nodup
  apply List.pairwise_flatMap.mpr
  constructor
  · exact fun z _ => row_nodup z
  · apply List.Pairwise.imp _ List.nodup_range
    intro a b ne x hx y hy eq
    subst y
    exact ne ((mem_row.mp hx).2.symm.trans (mem_row.mp hy).2)

theorem row_count (k : Nat) : 2 * (row k).length = k * (k+3) := by
  simp only [row, List.length_flatMap, strip, List.length_map, List.length_range]
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [List.range_succ_eq_map, List.map_cons, List.map_map, List.sum_cons]
    have e : (fun i => k+1-i+1) ∘ Nat.succ = (fun i => k-i+1) := by
      funext i
      simp
    have step : (k+1)*(k+1+3) = k*(k+3) + 2*(k+2) := by
      rw [Nat.succ_mul, show k+1+3 = (k+3)+1 by omega, Nat.mul_succ k (k+3)]
      omega
    rw [e, step, Nat.sub_zero]
    omega

theorem exact_count (n : Nat) : 6 * ((triples n).length + n) = n*(n+1)*(n+2) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have step : (n+1)*(n+2)*(n+3) = n*(n+1)*(n+2)+3*(n*(n+3)+2) := by
      have e : (n+1)*(n+2) = n*(n+3)+2 := by
        rw [Nat.succ_mul, Nat.mul_succ n (n+2)]
        omega
      rw [Nat.mul_comm _ (n+3), Nat.add_mul, ← Nat.mul_assoc n (n+1), e]
    have grow : (triples (n+1)).length = (triples n).length + (row n).length := by
      unfold triples
      rw [List.range_succ, List.flatMap_append, List.flatMap_singleton, List.length_append]
    have := row_count n
    rw [grow, step]
    omega

theorem triple_count (n : Nat) :
    (triples n).length = n*(n+1)*(n+2)/6 - n := by
  rw [← exact_count, Nat.mul_div_cancel_left _ (by decide)]
  omega

theorem distinct_costs (hf : Sparse f) (n : Nat) :
    ((triples n).map (cost f)).Nodup := by
  apply List.pairwise_map.mpr
  apply List.Pairwise.imp_of_mem _ (triples_nodup n)
  intro x y hx hy ne eq
  exact ne (cost_unique hf (mem_triples.mp hx).1 (mem_triples.mp hy).1 eq)

theorem distinct_pairs (hf : Sparse f) (n : Nat) :
    ((triples n).map (differences f)).Nodup := by
  apply List.pairwise_map.mpr
  apply List.Pairwise.imp_of_mem _ (triples_nodup n)
  intro x y hx hy ne eq
  exact ne (differences_unique hf (mem_triples.mp hx).1 (mem_triples.mp hy).1 eq)

/-! ## Minimum costs and sharpness -/

/-- Even without the spacing hypothesis, two ordered triples for a
    strictly increasing alphabet cannot simultaneously have the same
    differences and the same cost unless the triples agree. -/
theorem joint_unique (strict : ∀ x y, x < y → f x < f y)
    (ht : Eligible t) (hu : Eligible u) (ec : cost f t = cost f u)
    (ed : differences f t = differences f u) : t = u := by
  have weak : ∀ x y, x ≤ y → f x ≤ f y := by
    intro x y xy
    by_cases eq : x = y
    · exact eq ▸ Nat.le_refl _
    · exact Nat.le_of_lt (strict x y (by omega))
  have inj : ∀ x y, f x = f y → x = y := by
    intro x y eq
    rcases Nat.lt_trichotomy x y with lt | e | gt
    · have := strict _ _ lt
      omega
    · exact e
    · have := strict _ _ gt
      omega
  have := weak _ _ ht.1
  have := weak _ _ ht.2.1
  have := weak _ _ hu.1
  have := weak _ _ hu.2.1
  unfold cost at ec
  simp only [differences, Prod.mk.injEq] at ed
  exact Prod.ext (inj _ _ (by omega)) (Prod.ext (inj _ _ (by omega)) (inj _ _ (by omega)))

variable {P V : Type} [LE V]

/-- A cost realizing the minimum within some fiber of the mark map.
    Only nonconstant ordered triples on the first n indices are used. -/
def IsMinimum (n : Nat) (mark : Triple → P) (price : Triple → V) (v : V) : Prop :=
  ∃ t, Eligible t ∧ t.2.2 < n ∧ price t = v ∧
    ∀ u, Eligible u → u.2.2 < n → mark u = mark t → v ≤ price u

private theorem subset_length {W : Type} [DecidableEq W] {xs ys : List W}
    (nd : xs.Nodup) (sub : ∀ x, x ∈ xs → x ∈ ys) : xs.length ≤ ys.length := by
  induction xs generalizing ys with
  | nil => exact Nat.zero_le _
  | cons x xs ih =>
    have hx := sub x (by simp)
    have len := List.length_erase_of_mem hx
    obtain ⟨absent, rest⟩ := List.nodup_cons.mp nd
    have sub' : ∀ z, z ∈ xs → z ∈ ys.erase x := by
      intro z hz
      have ne : z ≠ x := by intro eq; subst z; exact absent hz
      exact (List.mem_erase_of_ne ne).mpr (sub z (by simp [hz]))
    have smaller := ih rest sub'
    have nz : ys.length ≠ 0 := by
      intro eq
      have := List.eq_nil_of_length_eq_zero eq
      subst ys
      simp at hx
    rw [List.length_cons]
    omega

/-- The general bound applies to any price and mark maps, with no
    separation or injectivity hypothesis on either map. -/
theorem minimum_bound (n : Nat) (mark : Triple → P) (price : Triple → V)
    (values : List V) (nd : values.Nodup)
    (valid : ∀ v, v ∈ values → IsMinimum n mark price v) :
    values.length ≤ n*(n+1)*(n+2)/6 - n := by
  classical
  have sub : ∀ v, v ∈ values → v ∈ (triples n).map price := by
    intro v hv
    obtain ⟨x, ex, xn, eq, _⟩ := valid v hv
    exact List.mem_map.mpr ⟨x, mem_triples.mpr ⟨ex, xn⟩, eq⟩
  have le := subset_length nd sub
  rw [List.length_map, triple_count] at le
  exact le

/-- On the sparse alphabet every cost is a positive minimum for its own
    nonzero difference pair. All these costs are distinct. -/
theorem sharp_minimum_count (hf : Sparse f) (n : Nat) :
    let values := (triples n).map (cost f)
    values.Nodup ∧
    (∀ v, v ∈ values ↔ IsMinimum n (differences f) (cost f) v) ∧
    (∀ v, v ∈ values → 0 < v) ∧
    values.length = n*(n+1)*(n+2)/6 - n := by
  intro values
  refine ⟨distinct_costs hf n, ?_, ?_, ?_⟩
  · intro v
    constructor
    · intro hv
      obtain ⟨x, hx, eq⟩ := List.mem_map.mp hv
      obtain ⟨ex, xn⟩ := mem_triples.mp hx
      refine ⟨x, ex, xn, eq, ?_⟩
      intro y ey _ same
      rw [differences_unique hf ey ex same, eq]
      exact Nat.le_refl _
    · rintro ⟨x, ex, xn, eq, _⟩
      exact List.mem_map.mpr ⟨x, mem_triples.mpr ⟨ex, xn⟩, eq⟩
  · intro v hv
    obtain ⟨x, hx, eq⟩ := List.mem_map.mp hv
    rw [← eq]
    exact (positive hf (mem_triples.mp hx).1).1
  · rw [show values = (triples n).map (cost f) by rfl, List.length_map, triple_count]

theorem four_letters :
    (List.range 4).map h = [0,1,3,9] ∧
    (triples 4).length = 16 ∧
    ((triples 4).map (cost h)).Nodup ∧
    ((triples 4).map (differences h)).Nodup :=
  ⟨rfl, rfl, distinct_costs powers_sparse 4, distinct_pairs powers_sparse 4⟩

/-- With a positive rational control parameter p/q, the equality
    a * cost = 1/2 reads (2*p) * cost = q. It can occur at most once
    among the eligible triples of a sparse alphabet. -/
theorem single_boundary {p q : Nat} (hf : Sparse f) (hp : 0 < p)
    (ht : Eligible t) (hu : Eligible u)
    (et : (2*p) * cost f t = q) (eu : (2*p) * cost f u = q) : t = u :=
  cost_unique hf ht hu (Nat.mul_left_cancel (show 0 < 2*p by omega) (et.trans eu.symm))

/-- Consecutive differences and costs for the complete four-letter
    example, ordered by largest, then smallest, then middle index. -/
theorem four_table :
    (triples 4).map (fun t => (differences h t, cost h t)) =
    [((0,1),1), ((1,0),2), ((0,3),3), ((1,2),4),
     ((3,0),6), ((0,2),5), ((2,0),7), ((0,9),9),
     ((1,8),10), ((3,6),12), ((9,0),18), ((0,8),11),
     ((2,6),13), ((8,0),19), ((0,6),15), ((6,0),21)] := by rfl

end Staircase
