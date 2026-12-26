import Quantization

/-!
# How often does a span land in the smallest possible bin?

For fixed outer starts, count exactly the number of origins modulo D
that report the minimum span. Then sum this number over slack values,
counting each total slack once.
-/

namespace Quantization

def spanBins (D s A C : Int) : Int := bin D s C - bin D s A
def window (D k : Int) : Int := D - (2*k) % D

variable {D s k A B C : Int}

theorem window_range (hD : 0 < D) (k : Int) :
    0 < window D k ∧ window D k ≤ D := by
  have := Int.emod_nonneg (2*k) (show D ≠ 0 by omega)
  have := Int.emod_lt_of_pos (2*k) hD
  unfold window
  omega

theorem span_formula (hD : 0 < D) (s k A C : Int) :
    spanBins D s A C = (2*k)/D +
      (residue D s A + (2*k)%D + slack k A C)/D := by
  have h := excess_forward hD s (2*k) A C
  unfold excess gap at h
  unfold spanBins slack
  omega

theorem minimum_bound (hD : 0 < D) (s : Int) (hw : 0 ≤ slack k A C) :
    (2*k)/D ≤ spanBins D s A C := by
  have h := excess_nonneg hD s (A:=A) (B:=C) (k:=2*k) (by unfold slack at hw; omega)
  unfold excess at h
  unfold spanBins
  omega

theorem minimum_iff (hD : 0 < D) (s : Int) (hw : 0 ≤ slack k A C) :
    spanBins D s A C = (2*k)/D ↔
      residue D s A + slack k A C < window D k := by
  rw [span_formula hD s k]
  have hr := residue_range hD s A
  have hk := Int.emod_nonneg (2*k) (show D ≠ 0 by omega)
  have h0 := Int.ediv_eq_iff_of_pos (x := residue D s A + (2*k)%D + slack k A C)
    (y := 0) hD
  rw [Int.zero_mul] at h0
  unfold window
  omega

def minOrigins (D k A C : Int) : List Int :=
  (List.range (window D k - slack k A C).toNat).map fun u : Nat => (A-u)%D

theorem minOrigins_length (D k A C : Int) :
    (minOrigins D k A C).length = (window D k - slack k A C).toNat := by
  simp [minOrigins]

theorem minOrigins_nodup (hD : 0 < D) (hw : 0 ≤ slack k A C) :
    (minOrigins D k A C).Nodup := by
  have h := window_range hD k
  unfold minOrigins List.Nodup
  apply List.pairwise_map.mpr
  apply List.Pairwise.imp_of_mem _ List.nodup_range
  intro u v hu hv ne
  rw [List.mem_range] at hu hv
  change u ≠ v at ne
  change (A-(u : Int))%D ≠ (A-(v : Int))%D
  intro eq
  have eu := recover_origin A (s := u) (D := D) (by omega) (by omega)
  have ev := recover_origin A (s := v) (D := D) (by omega) (by omega)
  unfold residue at eu ev
  rw [eq] at eu
  have same : (u : Int) = v := eu.symm.trans ev
  omega

theorem mem_minOrigins (hD : 0 < D) (hw : 0 ≤ slack k A C) :
    s ∈ minOrigins D k A C ↔
      0 ≤ s ∧ s < D ∧ spanBins D s A C = (2*k)/D := by
  have h := window_range hD k
  simp only [minOrigins, List.mem_map, List.mem_range, minimum_iff hD s hw]
  constructor
  · rintro ⟨u, hu, eq⟩
    subst s
    have e : residue D ((A-(u : Int))%D) A = u :=
      recover_origin A (s := u) (by omega) (by omega)
    refine ⟨Int.emod_nonneg _ (by omega), Int.emod_lt_of_pos _ hD, ?_⟩
    rw [e]
    omega
  · rintro ⟨hs, hs', he⟩
    have hr := residue_range hD s A
    refine ⟨(residue D s A).toNat, by omega, ?_⟩
    rw [Int.toNat_of_nonneg hr.1]
    exact recover_origin A hs hs'

/-- The double phase may generate a carry in the sum of excesses. -/
theorem phase_carry (hD : 0 < D) (k : Int) :
    ((2*k)/D = 2*(k/D) ∧ window D k = D - 2*(k%D) ∧ 2*(k%D) < D) ∨
    ((2*k)/D = 2*(k/D)+1 ∧ window D k = 2*D - 2*(k%D) ∧ D ≤ 2*(k%D)) := by
  have he := Int.ediv_add_emod k D
  have ho := Int.emod_nonneg k (show D ≠ 0 by omega)
  have hi := Int.emod_lt_of_pos k hD
  unfold window
  by_cases low : 2*(k%D) < D
  · have e : (2*k)/D = 2*(k/D) ∧ (2*k)%D = 2*(k%D) := by
      apply (Int.ediv_emod_unique hD).mpr
      rw [← Int.mul_assoc D 2 (k/D), Int.mul_comm D 2, Int.mul_assoc]
      omega
    left
    omega
  · have e : (2*k)/D = 2*(k/D)+1 ∧ (2*k)%D = 2*(k%D)-D := by
      apply (Int.ediv_emod_unique hD).mpr
      rw [Int.mul_add, Int.mul_one, ← Int.mul_assoc, Int.mul_comm D 2, Int.mul_assoc]
      omega
    right
    omega

/-- In the minimum span, the only possible pairs are (0,0) before
    the carry, and (0,1) or (1,0) after it. -/
theorem minimum_split (hD : 0 < D) (h₁ : A+k ≤ B) (h₂ : B+k ≤ C)
    (hit : spanBins D s A C = (2*k)/D) :
    (2*(k%D) < D ∧ report D s k A B C = (0,0)) ∨
    (D ≤ 2*(k%D) ∧ (report D s k A B C = (0,1) ∨ report D s k A B C = (1,0))) := by
  have l := excess_nonneg hD s h₁
  have r := excess_nonneg hD s h₂
  have e := phase_carry hD k
  unfold spanBins at hit
  simp only [report, Prod.mk.injEq]
  unfold excess at *
  omega

private theorem triangle (m : Nat) :
    2 * ((List.range m).map fun i => m-i).sum = m*(m+1) := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [List.range_succ_eq_map, List.map_cons, List.map_map, List.sum_cons]
    have eq : (fun i => m+1-i) ∘ Nat.succ = (fun i => m-i) := by
      funext i
      simp
    rw [eq, Nat.mul_succ (m+1) (m+1), Nat.succ_mul m (m+1)]
    omega

/-- Exact area in discrete slack and origin coordinates. The support
    ends at window-1. Each total slack occurs once, independent of the
    split of that slack between the left and right sides. -/
theorem minimum_mass (D k : Int) :
    let m := (window D k).toNat
    2 * ((List.range m).map fun w : Nat => (minOrigins D k 0 (2*k+w)).length).sum =
      m*(m+1) := by
  intro m
  have eq : (fun w : Nat => (minOrigins D k 0 (2*k+w)).length) =
      (fun w => m-w) := by
    funext w
    rw [minOrigins_length]
    unfold slack m
    omega
  rw [eq]
  exact triangle _


/-! ## Averaging over all splits of one total slack -/

/-- Number of origins for a pair of gaps x,y and a reported pair j,l.
    The dependence on the absolute location cancels. -/
def multiplicity (D k x y j l : Int) : Nat :=
  (compatible D (leftShift D (k%D) x j) (rightShift D (k%D) y l)).length

theorem origins_eq_multiplicity (D k A B C j l : Int) :
    (origins D k A B C j l).length =
      multiplicity D k (gap k A B) (gap k B C) j l := by
  simp only [origins, List.length_map, multiplicity]

theorem before_carry {x y : Int} (hD : 0 < D) (low : 2*(k%D) < D)
    (hx : 0 ≤ x) (hy : 0 ≤ y) :
    multiplicity D k x y 0 0 = (window D k - x - y).toNat := by
  have := phase_carry hD k
  have := Int.emod_nonneg k (show D ≠ 0 by omega)
  simp only [multiplicity, compatible_length, spread, largest, smallest,
    leftShift, rightShift, Int.mul_zero]
  omega

theorem after_carry {x y : Int} (hD : 0 < D) (high : D ≤ 2*(k%D))
    (hx : 0 ≤ x) (hy : 0 ≤ y) :
    multiplicity D k x y 0 1 + multiplicity D k x y 1 0 =
      (window D k - x - y).toNat := by
  have := phase_carry hD k
  have := Int.emod_lt_of_pos k hD
  simp only [multiplicity, compatible_length, spread, largest, smallest,
    leftShift, rightShift, Int.mul_zero, Int.mul_one]
  omega

/-- Sum over all w+1 fine splits. Each term already counts the origins. -/
def splitTotal (D k : Int) (w : Nat) (j l : Int) : Nat :=
  ((List.range (w+1)).map fun i : Nat =>
    multiplicity D k i (w-i : Nat) j l).sum

private theorem sum_last (xs : List Nat) (z : Nat) :
    (xs ++ [z]).sum = xs.sum + z := by
  induction xs with
  | nil => simp
  | cons a xs ih => simp [ih, Nat.add_assoc]

private theorem sum_flip (f : Nat → Nat) (w : Nat) :
    ((List.range (w+1)).map (fun i => f (w-i))).sum =
      ((List.range (w+1)).map f).sum := by
  induction w with
  | zero => rfl
  | succ w ih =>
    conv => lhs; rw [List.range_succ_eq_map, List.map_cons, List.map_map, List.sum_cons]
    conv => rhs; rw [List.range_succ, List.map_append, List.map_singleton, sum_last]
    have e : (fun i => f (w+1-i)) ∘ Nat.succ = (fun i => f (w-i)) := by
      funext i
      simp
    rw [e, ih, Nat.sub_zero, Nat.add_comm]

theorem split_symmetry (D k : Int) (w : Nat) (j l : Int) :
    splitTotal D k w j l = splitTotal D k w l j := by
  unfold splitTotal
  rw [← sum_flip (fun i : Nat => multiplicity D k i (w-i : Nat) l j) w]
  apply congrArg List.sum
  apply List.map_congr_left
  intro i hi
  rw [List.mem_range] at hi
  rw [show w-(w-i) = i by omega]
  exact reflect_count D (k%D) (w-i : Nat) i l j

private theorem sum_pair (f g : Nat → Nat) (n c : Nat)
    (h : ∀ i, i < n → f i + g i = c) :
    ((List.range n).map f).sum + ((List.range n).map g).sum = n*c := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hn := h n (by omega)
    have sum := ih (fun i hi => h i (by omega))
    rw [List.range_succ, List.map_append, List.map_append, List.map_singleton,
      List.map_singleton, sum_last, sum_last, Nat.succ_mul]
    omega

/-- Above the carry, knowing which of the two minimum-span reports was
    seen gives no extra information about total slack when the origin
    and the split of the given total are both uniform. This is an exact
    counting statement for each total separately. -/
theorem minimum_halves (hD : 0 < D) (high : D ≤ 2*(k%D)) (w : Nat) :
    splitTotal D k w 0 1 = splitTotal D k w 1 0 ∧
    2 * splitTotal D k w 0 1 = (w+1) * (window D k - w).toNat := by
  refine ⟨split_symmetry _ _ _ _ _, ?_⟩
  rw [Nat.two_mul]
  conv => lhs; rhs; rw [split_symmetry]
  unfold splitTotal
  apply sum_pair
  intro i hi
  rw [after_carry hD high (by omega) (by omega)]
  omega


/-! ## Interior split kernels -/

private theorem count_segment (a b : Int) (n : Nat) :
    ((List.range n).map fun i : Nat =>
      if a ≤ (i : Int) ∧ (i : Int) < b then 1 else 0).sum =
      (min b (n : Int) - max a 0).toNat := by
  induction n with
  | zero => simp only [List.range_zero, List.map_nil, List.sum_nil]; omega
  | succ n ih =>
    rw [List.range_succ, List.map_append, List.map_singleton, sum_last, ih]
    split <;> omega

private theorem sum_add (n : Nat) (f g : Nat → Nat) :
    ((List.range n).map fun i => f i + g i).sum =
    ((List.range n).map f).sum + ((List.range n).map g).sum := by
  induction n with
  | zero => simp
  | succ n ih => simp only [List.range_succ, List.map_append, List.map_singleton,
      sum_last, ih]; omega

private theorem swap_sum (n m : Nat) (f : Nat → Nat → Nat) :
    ((List.range n).map fun i => ((List.range m).map (f i)).sum).sum =
    ((List.range m).map fun r => ((List.range n).map fun i => f i r).sum).sum := by
  induction n with
  | zero =>
    simp only [List.range_zero, List.map_nil, List.sum_nil]
    induction m with
    | zero => rfl
    | succ m ih => rw [List.range_succ, List.map_append, List.map_singleton, sum_last]; omega
  | succ n ih =>
    simp only [List.range_succ, List.map_append, List.map_singleton, sum_last]
    rw [ih, sum_add]

private def hit (D k : Int) (w : Nat) (j l : Int) (i r : Nat) : Nat :=
  let a := leftShift D (k%D) i j
  let b := rightShift D (k%D) ((w : Int) - i) l
  if (a ≤ (r : Int) ∧ (r : Int) < a+D) ∧
     (b ≤ (r : Int) ∧ (r : Int) < b+D) then 1 else 0

private theorem sum_residues (hD : 0 < D) (k : Int) (w : Nat) (j l : Int) :
    splitTotal D k w j l =
      ((List.range D.toNat).map fun r =>
        ((List.range (w+1)).map fun i => hit D k w j l i r).sum).sum := by
  rw [← swap_sum _ _ (hit D k w j l)]
  unfold splitTotal
  apply congrArg List.sum
  apply List.map_congr_left
  intro i hi
  rw [List.mem_range] at hi
  let a := leftShift D (k%D) i j
  let b := rightShift D (k%D) ((w : Int)-i) l
  have h : hit D k w j l i =
      (fun r : Nat =>
        if max a b ≤ (r : Int) ∧ (r : Int) < min a b + D then 1 else 0) := by
    funext r
    unfold hit
    dsimp only [a, b]
    split <;> split <;> omega
  rw [h, count_segment]
  unfold multiplicity
  rw [compatible_length, show ((w-i : Nat) : Int) = (w : Int)-i by omega]
  change (D - spread a b).toNat = _
  unfold spread largest smallest
  omega

private theorem per_residue (D k : Int) (w : Nat) (j l : Int) (r : Nat) :
    let u := (r : Int) - k%D + D*j
    let v := (r : Int) + k%D + (w : Int) - D*l
    ((List.range (w+1)).map fun i => hit D k w j l i r).sum =
      (min (min u v + 1) ((w : Int) + 1) - max (max u v - D + 1) 0).toNat := by
  intro u v
  have h : (fun i => hit D k w j l i r) =
      (fun i : Nat =>
        if max u v - D + 1 ≤ (i : Int) ∧ (i : Int) < min u v + 1 then 1 else 0) := by
    funext i
    unfold hit
    dsimp only [u, v, leftShift, rightShift]
    split <;> split <;> omega
  rw [h, count_segment]
  simp

/-- The triangular weight at a given total excess. -/
def triangleWeight (D k : Int) (w : Nat) (n : Int) : Nat :=
  (D - ((D*n - 2*(k%D) - (w : Int)).natAbs : Int)).toNat

private theorem sum_bound (n c : Nat) (f : Nat → Nat) (h : ∀ i, i < n → f i ≤ c) :
    ((List.range n).map f).sum ≤ n*c := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hi := ih (fun i hi => h i (by omega))
    have hn := h n (by omega)
    rw [List.range_succ, List.map_append, List.map_singleton, sum_last, Nat.succ_mul]
    omega

theorem split_bound (hD : 0 < D) (k : Int) (w : Nat) (j l : Int) :
    splitTotal D k w j l ≤ D.toNat * triangleWeight D k w (j+l) := by
  rw [sum_residues hD]
  apply sum_bound
  intro r _
  rw [per_residue]
  unfold triangleWeight
  rw [Int.mul_add]
  omega

/-- At fixed total slack, every pair of excesses at least two with a
    given sum has the same count. For each central residue, the choices
    of split form the intersection of two intervals of length D.
    Neither endpoint of the true split range cuts that intersection. -/
theorem interior_count {j l : Int} (hD : 0 < D) (k : Int) (w : Nat)
    (hj : 2 ≤ j) (hl : 2 ≤ l) :
    splitTotal D k w j l = D.toNat * triangleWeight D k w (j+l) := by
  rw [sum_residues hD]
  have h := Int.emod_lt_of_pos k hD
  have a := Int.mul_le_mul_of_nonneg_left hj (Int.le_of_lt hD)
  have b := Int.mul_le_mul_of_nonneg_left hl (Int.le_of_lt hD)
  rw [Int.mul_comm D 2] at a b
  have e := sum_pair (fun r => ((List.range (w+1)).map fun i => hit D k w j l i r).sum)
    (fun _ => 0) D.toNat (triangleWeight D k w (j+l)) (by
      intro r hr
      dsimp only
      rw [per_residue]
      unfold triangleWeight
      rw [Int.mul_add]
      omega)
  simpa [List.map_const'] using e


/-! ## Upper bound for large excesses -/

/-- Count central residues for which some reported excess is at least
    two. The two events share the central residue. -/
def largeCount (D k x y : Int) : Nat :=
  ((List.range D.toNat).map fun r : Nat =>
    if 2 ≤ (code D (k%D) r x y).1 ∨ 2 ≤ (code D (k%D) r x y).2 then 1 else 0).sum

theorem large_count_formula (hD : 0 < D) (k x y : Int) :
    largeCount D k x y +
      (min (2*D-k%D-y) D - max (k%D+x-D) 0).toNat = D.toNat := by
  have hseg := count_segment (k%D+x-D) (2*D-k%D-y) D.toNat
  rw [Int.toNat_of_nonneg (Int.le_of_lt hD)] at hseg
  rw [← hseg]
  unfold largeCount
  conv => rhs; rw [← Nat.mul_one D.toNat]
  apply sum_pair
  intro i _
  have left := Int.ediv_lt_iff_lt_mul (a := (i : Int)-k%D-x) (b := -1) hD
  have right := Int.le_ediv_iff_mul_le (a := 2) (b := (i : Int)+k%D+y) hD
  rw [Int.neg_mul, Int.one_mul] at left
  dsimp only [code]
  split <;> split <;> omega

theorem large_count_bound {x y : Int} (hD : 0 < D) (k : Int)
    (hx : 0 ≤ x) (hy : 0 ≤ y) :
    (largeCount D k x y : Int) ≤ x+y := by
  have := large_count_formula hD k x y
  have := Int.emod_lt_of_pos k hD
  omega

end Quantization
