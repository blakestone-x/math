import Std

/-!
# Reporting positions on an integer grid

Lengths are measured in fine units. A bin of width D and origin s
contains X if its half-open interval contains X. Reports retain the
ordered sequence of bin indices, including multiplicities.
-/

namespace Quantization

def bin (D s X : Int) : Int := (X - s) / D
def residue (D s X : Int) : Int := (X - s) % D
def gap (k A B : Int) : Int := B - A - k
def slack (k A C : Int) : Int := C - A - 2*k
def estimate (D s k A C : Int) : Int := D * (bin D s C - bin D s A) - 2*k

/-- A consecutive bin difference with the integer part of the car length
    in bins subtracted. -/
def excess (D s k A B : Int) : Int := bin D s B - bin D s A - k / D
def report (D s k A B C : Int) : Int × Int :=
  (excess D s k A B, excess D s k B C)

/-- Given the phase θ = k % D and the central residue r, the two free
    gaps x,y determine the two excesses. -/
def code (D θ r x y : Int) : Int × Int :=
  (-((r - θ - x) / D), (r + θ + y) / D)

variable {D s k A B C P Q R x y θ r j l : Int}

theorem residue_range (hD : 0 < D) (s X : Int) :
    0 ≤ residue D s X ∧ residue D s X < D :=
  ⟨Int.emod_nonneg _ (by omega), Int.emod_lt_of_pos _ hD⟩

theorem decomposition (D s X : Int) :
    D * bin D s X + residue D s X = X - s := Int.ediv_add_emod _ _

theorem slack_eq (k A B C : Int) :
    slack k A C = gap k A B + gap k B C := by
  unfold slack gap
  omega

theorem residual_error (D s k A C : Int) :
    estimate D s k A C - slack k A C = residue D s A - residue D s C := by
  have := decomposition D s A
  have := decomposition D s C
  unfold estimate slack
  rw [Int.mul_sub]
  omega

/-- The middle car cancels. There is less than one bin of error in total. -/
theorem error_lt (hD : 0 < D) (s k A C : Int) :
    ((estimate D s k A C - slack k A C).natAbs : Int) < D := by
  rw [residual_error]
  have := residue_range hD s A
  have := residue_range hD s C
  omega

theorem excess_balance (D s k A B : Int) :
    D * excess D s k A B + residue D s B =
      residue D s A + k % D + gap k A B := by
  have := decomposition D s A
  have := decomposition D s B
  have := Int.ediv_add_emod k D
  unfold excess gap
  rw [Int.mul_sub, Int.mul_sub]
  omega

theorem excess_forward (hD : 0 < D) (s k A B : Int) :
    excess D s k A B = (residue D s A + k % D + gap k A B) / D := by
  have e := excess_balance D s k A B
  have hr := residue_range hD s B
  exact ((Int.ediv_emod_unique hD (r := residue D s B)).mpr
    ⟨by omega, hr⟩).1.symm

theorem excess_backward (hD : 0 < D) (s k A B : Int) :
    excess D s k A B = -((residue D s B - k % D - gap k A B) / D) := by
  have e := excess_balance D s k A B
  have hr := residue_range hD s A
  have t : (residue D s B - k % D - gap k A B) / D = -excess D s k A B :=
    ((Int.ediv_emod_unique hD (r := residue D s A)).mpr
      ⟨by rw [Int.mul_neg]; omega, hr⟩).1
  omega

theorem excess_nonneg (hD : 0 < D) (s : Int) (separated : A + k ≤ B) :
    0 ≤ excess D s k A B := by
  rw [excess_forward hD]
  have := residue_range hD s A
  have := Int.emod_nonneg k (show D ≠ 0 by omega)
  apply Int.ediv_nonneg _ (by omega)
  unfold gap
  omega

theorem report_eq_code (hD : 0 < D) (s k A B C : Int) :
    report D s k A B C =
      code D (k % D) (residue D s B) (gap k A B) (gap k B C) := by
  unfold report code
  rw [excess_backward hD s k A B, excess_forward hD s k B C]

theorem estimate_eq (h : report D s k A B C = (j,l)) :
    estimate D s k A C = D * (j+l) - 2*(k % D) := by
  have e₁ := congrArg Prod.fst h
  have e₂ := congrArg Prod.snd h
  simp only [report, excess] at e₁ e₂
  have e : bin D s C - bin D s A = (j+l) + (k/D + k/D) := by omega
  unfold estimate
  rw [e, Int.mul_add, Int.mul_add D (k/D)]
  have := Int.ediv_add_emod k D
  omega

/-- Open band containing the true slack for excess sum n. -/
def Band (D θ n w : Int) : Prop := D*n - 2*θ - D < w ∧ w < D*n - 2*θ + D

theorem in_band (hD : 0 < D) (h : report D s k A B C = (j,l)) :
    Band D (k % D) (j+l) (slack k A C) := by
  have e := estimate_eq h
  have := error_lt hD s k A C
  unfold Band
  omega

theorem band_separation {n m u v : Int} (hD : 0 < D) (apart : n + 2 ≤ m)
    (hu : Band D θ n u) (hv : Band D θ m v) : u < v := by
  have e := Int.mul_le_mul_of_nonneg_left apart (Int.le_of_lt hD)
  rw [Int.mul_add, Int.mul_comm D 2] at e
  unfold Band at hu hv
  omega

theorem reported_order {j' l' s' : Int} (hD : 0 < D)
    (h : report D s k A B C = (j,l)) (h' : report D s' k P Q R = (j',l'))
    (apart : j+l+2 ≤ j'+l') : slack k A C < slack k P R :=
  band_separation hD apart (in_band hD h) (in_band hD h')

theorem true_order {s' : Int} (hD : 0 < D)
    (apart : slack k A C + 2*D ≤ slack k P R) :
    estimate D s k A C < estimate D s' k P R := by
  have := error_lt hD s k A C
  have := error_lt hD s' k P R
  omega


/-! ## Exact inverse images of local codes -/

/-- Required displacements of the middle residue from its two neighbors. -/
def leftShift (D θ x j : Int) : Int := θ + x - D*j
def rightShift (D θ y l : Int) : Int := D*l - θ - y

theorem code_iff (hD : 0 < D) :
    code D θ r x y = (j,l) ↔
      (leftShift D θ x j ≤ r ∧ r < leftShift D θ x j + D) ∧
      (rightShift D θ y l ≤ r ∧ r < rightShift D θ y l + D) := by
  have e : -((r-θ-x)/D) = j ↔ (r-θ-x)/D = -j := by omega
  unfold code leftShift rightShift
  rw [Prod.mk.injEq, e, Int.ediv_eq_iff_of_pos hD, Int.ediv_eq_iff_of_pos hD,
    Int.neg_mul, Int.mul_comm j D, Int.mul_comm l D]
  omega

def largest (a b : Int) : Int := max 0 (max a b)
def smallest (a b : Int) : Int := min 0 (min a b)
def spread (a b : Int) : Int := largest a b - smallest a b

/-- Candidate central residues. In this list a and b denote the two shifts. -/
def compatible (D a b : Int) : List Int :=
  (List.range (D - spread a b).toNat).map (fun i : Nat => largest a b + i)

theorem compatible_length (D a b : Int) :
    (compatible D a b).length = (D - spread a b).toNat := by
  simp [compatible]

theorem compatible_nodup (D a b : Int) : (compatible D a b).Nodup := by
  unfold compatible List.Nodup
  apply List.pairwise_map.mpr
  apply List.Pairwise.imp _ List.nodup_range
  intro i j' hne
  change i ≠ j' at hne
  change largest a b + (i : Int) ≠ largest a b + (j' : Int)
  omega

theorem mem_compatible {a b : Int} :
    r ∈ compatible D a b ↔ largest a b ≤ r ∧ r < D + smallest a b := by
  simp only [compatible, List.mem_map, List.mem_range, spread]
  constructor
  · rintro ⟨i, hi, e⟩
    omega
  · intro h
    exact ⟨(r - largest a b).toNat, by omega, by omega⟩

theorem compatible_iff (hD : 0 < D) :
    r ∈ compatible D (leftShift D θ x j) (rightShift D θ y l) ↔
      0 ≤ r ∧ r < D ∧ code D θ r x y = (j,l) := by
  rw [mem_compatible, code_iff hD]
  unfold largest smallest
  omega

/-- Translate the triple to have central coordinate s+r. This realizes
    every compatible residue by actual bin reports and conversely. -/
theorem translated_iff (hD : 0 < D) (s : Int) :
    r ∈ compatible D (leftShift D (k%D) x j) (rightShift D (k%D) y l) ↔
      0 ≤ r ∧ r < D ∧
        report D s k (s+r-k-x) (s+r) (s+r+k+y) = (j,l) := by
  rw [compatible_iff hD, report_eq_code hD]
  have e₁ : gap k (s+r-k-x) (s+r) = x := by unfold gap; omega
  have e₂ : gap k (s+r) (s+r+k+y) = y := by unfold gap; omega
  rw [e₁, e₂]
  apply and_congr_right
  intro hr
  apply and_congr_right
  intro hr'
  have e : residue D s (s+r) = r := by
    unfold residue
    rw [show s+r-s = r by omega, Int.emod_eq_of_lt hr hr']
  rw [e]

theorem compatible_exists {a b : Int} (hD : 0 < D) :
    (∃ u, u ∈ compatible D a b) ↔
      -D < a ∧ a < D ∧ -D < b ∧ b < D ∧ -D < a-b ∧ a-b < D := by
  constructor
  · rintro ⟨u, hu⟩
    rw [mem_compatible] at hu
    unfold largest smallest at hu
    omega
  · intro h
    refine ⟨largest a b, mem_compatible.mpr ?_⟩
    unfold largest smallest
    omega

/-- Existence of some central residue is equivalent to three strict
    error bounds, one per gap and one on the sum. -/
theorem feasible_iff (hD : 0 < D) :
    (∃ u, 0 ≤ u ∧ u < D ∧ code D θ u x y = (j,l)) ↔
      ((θ + x - D*j).natAbs : Int) < D ∧
      ((θ + y - D*l).natAbs : Int) < D ∧
      ((2*θ + x + y - D*(j+l)).natAbs : Int) < D := by
  simp only [← compatible_iff hD]
  rw [compatible_exists hD, Int.mul_add]
  unfold leftShift rightShift
  omega

/-! ## Reflection of the car order -/

/-- Reflection in s-1/2 preserves the integer bins up to reversal. -/
def reflect (s X : Int) : Int := 2*s - 1 - X

theorem reflect_bin (hD : 0 < D) (s X : Int) :
    bin D s (reflect s X) = -1 - bin D s X ∧
    residue D s (reflect s X) = D - 1 - residue D s X := by
  have e := decomposition D s X
  have hr := residue_range hD s X
  change (reflect s X - s) / D = _ ∧ (reflect s X - s) % D = _
  apply (Int.ediv_emod_unique hD).mpr
  rw [Int.mul_sub, Int.mul_neg, Int.mul_one]
  unfold reflect
  omega

theorem reflect_report (hD : 0 < D) (s k A B C : Int) :
    report D s k (reflect s C) (reflect s B) (reflect s A) =
      (excess D s k B C, excess D s k A B) := by
  unfold report excess
  rw [(reflect_bin hD s C).1, (reflect_bin hD s B).1, (reflect_bin hD s A).1,
    Prod.mk.injEq]
  omega

theorem reflect_code (hD : 0 < D) :
    code D θ (D-1-r) y x = (l,j) ↔ code D θ r x y = (j,l) := by
  rw [code_iff hD, code_iff hD]
  unfold leftShift rightShift
  omega

theorem reflect_count (D θ x y j l : Int) :
    (compatible D (leftShift D θ y l) (rightShift D θ x j)).length =
    (compatible D (leftShift D θ x j) (rightShift D θ y l)).length := by
  rw [compatible_length, compatible_length]
  unfold spread largest smallest leftShift rightShift
  omega


/-! ## Offsets modulo the width -/

theorem recover_origin (B : Int) (hs : 0 ≤ s) (hs' : s < D) :
    (B - residue D s B) % D = s := by
  unfold residue
  rw [Int.sub_emod_emod, show B-(B-s) = s by omega, Int.emod_eq_of_lt hs hs']

/-- All origins in one period that produce the prescribed report on a
    fixed triple. No independent rounding of the two gaps is assumed. -/
def origins (D k A B C j l : Int) : List Int :=
  let a := leftShift D (k%D) (gap k A B) j
  let b := rightShift D (k%D) (gap k B C) l
  (compatible D a b).map fun u => (B-u)%D

theorem origins_length (D k A B C j l : Int) :
    (origins D k A B C j l).length =
      (D - spread (leftShift D (k%D) (gap k A B) j)
        (rightShift D (k%D) (gap k B C) l)).toNat := by
  simp only [origins, List.length_map, compatible_length]

theorem origins_nodup (hD : 0 < D) (k A B C j l : Int) :
    (origins D k A B C j l).Nodup := by
  unfold origins List.Nodup
  apply List.pairwise_map.mpr
  apply List.Pairwise.imp_of_mem _ (compatible_nodup _ _ _)
  intro u v hu hv ne
  obtain ⟨hu₁, hu₂, _⟩ := (compatible_iff hD).mp hu
  obtain ⟨hv₁, hv₂, _⟩ := (compatible_iff hD).mp hv
  change (B-u)%D ≠ (B-v)%D
  intro eq
  apply ne
  have e : residue D u B = residue D v B := eq
  exact (recover_origin B hu₁ hu₂).symm.trans (e ▸ recover_origin B hv₁ hv₂)

theorem mem_origins (hD : 0 < D) :
    s ∈ origins D k A B C j l ↔ 0 ≤ s ∧ s < D ∧ report D s k A B C = (j,l) := by
  simp only [origins, List.mem_map, compatible_iff hD, report_eq_code hD]
  constructor
  · rintro ⟨u, ⟨hu, hu', hc⟩, eq⟩
    subst s
    have e : residue D ((B-u)%D) B = u := recover_origin B hu hu'
    exact ⟨Int.emod_nonneg _ (by omega), Int.emod_lt_of_pos _ hD, e.symm ▸ hc⟩
  · rintro ⟨hs, hs', hc⟩
    have hr := residue_range hD s B
    exact ⟨residue D s B, ⟨hr.1, hr.2, hc⟩, recover_origin B hs hs'⟩

/-! ## Nested grids -/

/-- An arbitrary positive integer refinement factor. This uses Euclidean
    division and so also covers negative positions relative to the origin. -/
theorem nested_div (hD : 0 < D) (hj : 0 < j) (z : Int) :
    z / (D*j) = z / D / j := by
  have hz := Int.ediv_add_emod z D
  have hz' := Int.emod_nonneg z (show D ≠ 0 by omega)
  have hz'' := Int.emod_lt_of_pos z hD
  have e := congrArg (fun t : Int => D*t) (Int.ediv_add_emod (z/D) j)
  dsimp only at e
  rw [Int.mul_add, ← Int.mul_assoc] at e
  have hv := Int.emod_nonneg (z/D) (show j ≠ 0 by omega)
  have v₁ := Int.mul_nonneg (Int.le_of_lt hD) hv
  have v₂ := Int.mul_le_mul_of_nonneg_left
    (show z / D % j + 1 ≤ j by have := Int.emod_lt_of_pos (z/D) hj; omega)
    (Int.le_of_lt hD)
  rw [Int.mul_add, Int.mul_one] at v₂
  exact ((Int.ediv_emod_unique (Int.mul_pos hD hj)
    (r := z % D + D*(z / D % j))).mpr ⟨by omega, by omega, by omega⟩).1

def photograph (D s : Int) (street : List Int) : List Int :=
  street.map (bin D s)

def coarsen (j : Int) (photo : List Int) : List Int :=
  photo.map (fun z => z / j)

theorem nested_photograph (hD : 0 < D) (hj : 0 < j) (s : Int) (street : List Int) :
    photograph (D*j) s street = coarsen j (photograph D s street) := by
  unfold photograph coarsen
  rw [List.map_map]
  apply List.map_congr_left
  intro z _
  exact nested_div hD hj (z - s)

/-- A pair of local excesses can discard information needed to coarsen.
    The preceding theorem uses the complete list of bin indices. -/
theorem no_local_coarsener :
    ¬ ∃ f : Int × Int → Int × Int,
      ∀ A B C : Int, A + 3 ≤ B → B + 3 ≤ C →
        report 2 0 3 A B C = f (report 1 0 3 A B C) := by
  rintro ⟨f, hf⟩
  have e₁ : ((0, 1) : Int × Int) = f (0, 0) := hf 0 3 6 (by decide) (by decide)
  have e₂ : ((1, 0) : Int × Int) = f (0, 0) := hf 1 4 7 (by decide) (by decide)
  exact (by decide : ((0, 1) : Int × Int) ≠ (1, 0)) (e₁.trans e₂.symm)


/-! ## Exact comparison of arbitrary grids -/

/-- Every boundary of the second grid is a boundary of the first. -/
def Aligned (D s E t : Int) : Prop :=
  ∃ j m, 0 < j ∧ E = D*j ∧ t = s + D*m

theorem boundary (hD : 0 < D) (s X : Int) :
    bin D s (X-1) ≠ bin D s X ↔ residue D s X = 0 := by
  have hr := residue_range hD s X
  have hz := decomposition D s X
  constructor
  · intro ne
    by_cases zero : residue D s X = 0
    · exact zero
    · apply False.elim
      apply ne
      exact ((Int.ediv_emod_unique hD (r := residue D s X - 1)).mpr
        ⟨by omega, by omega, by omega⟩).1
  · intro zero eq
    have hz' := decomposition D s (X-1)
    have hr' := residue_range hD s (X-1)
    rw [eq] at hz'
    omega

variable {E t : Int}

/-- If all fine collisions are coarse collisions, test the two coarse
    boundaries t and t+E. Their difference forces divisibility. -/
theorem alignment_necessary (hD : 0 < D) (hE : 0 < E)
    (fibers : ∀ u v, bin D s u = bin D s v → bin E t u = bin E t v) :
    Aligned D s E t := by
  have at_edge : ∀ z, residue E t z = 0 → residue D s z = 0 := by
    intro z hz
    apply (boundary hD s z).mp
    intro eq
    exact (boundary hE t z).mpr hz (fibers _ _ eq)
  have ht := at_edge t (by simp [residue])
  have ht' := at_edge (t+E) (by unfold residue; rw [show t+E-t = E by omega]; simp)
  have a := decomposition D s t
  have b := decomposition D s (t+E)
  have e : E = D * (bin D s (t+E) - bin D s t) := by rw [Int.mul_sub]; omega
  refine ⟨_, bin D s t, ?_, e, by omega⟩
  by_cases le : bin D s (t+E) - bin D s t ≤ 0
  · have h := Int.mul_le_mul_of_nonneg_left le (Int.le_of_lt hD)
    rw [Int.mul_zero] at h
    omega
  · omega

theorem shifted_bin {m : Int} (hD : 0 < D) (hj : 0 < j) (s X : Int) :
    bin (D*j) (s+D*m) X = (bin D s X - m)/j := by
  unfold bin
  rw [nested_div hD hj, show X-(s+D*m) = X-s-D*m by omega,
    Int.sub_ediv_of_dvd _ (show D ∣ D*m from ⟨m,rfl⟩),
    Int.mul_ediv_cancel_left m (show D ≠ 0 by omega)]

theorem aligned_map (hD : 0 < D) (ha : Aligned D s E t) :
    ∃ π : List Int → List Int, photograph E t = π ∘ photograph D s := by
  obtain ⟨j', m, hj, rfl, rfl⟩ := ha
  refine ⟨fun photo => photo.map (fun i => (i-m)/j'), ?_⟩
  funext street
  simp only [Function.comp_apply, photograph, List.map_map]
  apply List.map_congr_left
  intro u _
  exact shifted_bin hD hj s u

theorem factor_iff (hD : 0 < D) (hE : 0 < E) :
    (∃ π : List Int → List Int, photograph E t = π ∘ photograph D s) ↔
      Aligned D s E t := by
  constructor
  · rintro ⟨π, eq⟩
    apply alignment_necessary hD hE
    intro u v same
    have h : photograph D s [u] = photograph D s [v] := by simp [photograph, same]
    have c : photograph E t [u] = photograph E t [v] := by rw [eq]; exact congrArg π h
    simpa [photograph] using c
  · exact aligned_map hD

end Quantization
