import Std

/-!
# Signed windows and cyclic modular survival

All indices start at zero. A periodic sign stream e represents a word of length k.
Its prefix products t satisfy t (i + k) = q * t i, with q the product of one block.
The sum at a cut i is the sum of the k+1 successive prefix products starting at i.
The proof uses integers throughout and does not assume primality of any modulus.
-/

namespace Rotations

def IsSigned (t : Nat → Int) : Prop := ∀ i, t i = 1 ∨ t i = -1

def Periodic (e : Nat → Int) (k : Nat) : Prop := ∀ i, e (i + k) = e i

def IsTwisted (t : Nat → Int) (k : Nat) (q : Int) : Prop :=
  ∀ i, t (i + k) = q * t i

def Mixed (t : Nat → Int) (k : Nat) : Prop :=
  (∃ i, i < k ∧ t i = 1) ∧ (∃ j, j < k ∧ t j = -1)

/-- Prefix products beginning at the first sign. -/
def pref (e : Nat → Int) : Nat → Int
  | 0 => 1
  | i+1 => pref e i * e i

/-- The sum 1 + eᵢ + eᵢeᵢ₊₁ + ... up to a product of n factors. -/
def raw (e : Nat → Int) (i : Nat) : Nat → Int
  | 0 => 1
  | n+1 => 1 + e i * raw e (i+1) n

/-- A sum of n consecutive entries of t, beginning at i. -/
def window (t : Nat → Int) (i : Nat) : Nat → Int
  | 0 => 0
  | n+1 => t i + window t (i+1) n

def W (t : Nat → Int) (k i : Nat) : Int := window t i (k+1)

def S (t : Nat → Int) (k i : Nat) : Int := t i * W t k i

def Survives (t : Nat → Int) (k : Nat) (F : Int) : Prop :=
  ∀ i, i < k → ¬ F ∣ S t k i

def AvoidsZero (t : Nat → Int) (k : Nat) : Prop :=
  ∀ i, i < k → S t k i ≠ 0

def InBand (t : Nat → Int) (k : Nat) (F : Int) : Prop :=
  ∀ i, i < k → -F < W t k i ∧ W t k i < F

variable {t e : Nat → Int} {k : Nat} {F : Int}

theorem pref_signed (he : IsSigned e) : IsSigned (pref e) := by
  intro i
  induction i with
  | zero => exact Or.inl rfl
  | succ i ih =>
    rcases he i with h | h <;> rcases ih with g | g <;> simp [pref, h, g]

theorem pref_twist (h : Periodic e k) : IsTwisted (pref e) k (pref e k) := by
  intro i
  induction i with
  | zero => simp [pref]
  | succ i ih =>
    rw [show i.succ + k = (i+k)+1 by omega, pref, ih, h, pref, Int.mul_assoc]

theorem pref_mixed (he : IsSigned e) (hq : pref e k = 1)
    (hn : ∃ i, i < k ∧ e i = -1) : Mixed (pref e) k := by
  obtain ⟨i, hi, hneg⟩ := hn
  refine ⟨⟨0, by omega, rfl⟩, ?_⟩
  rcases pref_signed he i with hp | hp
  · have hs : pref e (i+1) = -1 := by simp [pref, hp, hneg]
    have hj : i+1 ≠ k := by intro eq; rw [eq, hq] at hs; omega
    exact ⟨i+1, by omega, hs⟩
  · exact ⟨i, hi, hp⟩

theorem raw_eq_S (he : IsSigned e) (k i : Nat) :
    raw e i k = S (pref e) k i := by
  unfold S W
  induction k generalizing i with
  | zero =>
    rcases pref_signed he i with h | h <;> simp [raw, window, h]
  | succ k ih =>
    rw [raw, window, ih, Int.mul_add (pref e i)]
    have sq : pref e i * pref e i = 1 := by
      rcases pref_signed he i with h | h <;> simp [h]
    have rel : e i * pref e (i+1) = pref e i := by
      rcases he i with h | h <;> simp [pref, h]
    rw [sq, ← Int.mul_assoc, rel]

theorem raw_survives (he : IsSigned e) :
    (∀ i, i < k → ¬ F ∣ raw e i k) ↔ Survives (pref e) k F := by
  simp only [Survives, raw_eq_S he]

theorem unit_dvd_iff (hs : IsSigned t) (i : Nat) :
    F ∣ S t k i ↔ F ∣ W t k i := by
  rcases hs i with h | h <;> simp [S, h]

theorem survives_iff (hs : IsSigned t) :
    Survives t k F ↔ ∀ i, i < k → ¬ F ∣ W t k i := by
  simp only [Survives, unit_dvd_iff hs]

theorem avoids_iff (hs : IsSigned t) :
    AvoidsZero t k ↔ ∀ i, i < k → W t k i ≠ 0 := by
  have h : ∀ i, S t k i = 0 ↔ W t k i = 0 := by
    intro i
    rcases hs i with a | a <;> simp [S, a]
  simp only [AvoidsZero, Ne, h]

theorem avoids_of_survives (h : Survives t k F) : AvoidsZero t k := by
  intro i hi e0
  apply h i hi
  rw [e0]
  exact ⟨0, by simp⟩

theorem window_right (t : Nat → Int) (i n : Nat) :
    window t i (n+1) = window t i n + t (i+n) := by
  induction n generalizing i with
  | zero => simp [window]
  | succ n ih =>
    rw [window, show window t i (n+1) = t i + window t (i+1) n by rfl, ih,
       show i+1+n = i+(n+1) by omega]
    omega

theorem window_bounds (hs : IsSigned t) (i n : Nat) :
    -(n : Int) ≤ window t i n ∧ window t i n ≤ (n : Int) := by
  induction n generalizing i with
  | zero => simp [window]
  | succ n ih =>
    rw [window]
    have h := ih (i+1)
    rcases hs i with a | a <;> omega

theorem window_parity (hs : IsSigned t) (i n : Nat) :
    window t i n % 2 = (n : Int) % 2 := by
  induction n generalizing i with
  | zero => simp [window]
  | succ n ih =>
    rw [window]
    have h := ih (i+1)
    rcases hs i with a | a <;> omega

theorem W_parity (hs : IsSigned t) (k i : Nat) :
    W t k i % 2 = ((k : Int) + 1) % 2 := by
  simpa [W] using window_parity hs i (k+1)

/-! ## Positive product -/

theorem constant_sum (ht : IsTwisted t k 1) (i : Nat) :
    window t i k = window t 0 k := by
  induction i with
  | zero => rfl
  | succ i ih =>
    have h := window_right t i k
    rw [window, ht, Int.one_mul] at h
    omega

theorem positive_window (ht : IsTwisted t k 1) (i : Nat) :
    W t k i = window t 0 k + t i := by
  rw [W, window_right, constant_sum ht i, ht, Int.one_mul]

theorem positive_criterion (hs : IsSigned t) (ht : IsTwisted t k 1) (hm : Mixed t k) :
    Survives t k F ↔ ¬ F ∣ window t 0 k + 1 ∧ ¬ F ∣ window t 0 k - 1 := by
  rw [survives_iff hs]
  obtain ⟨⟨i, hi, hp⟩, ⟨j, hj, hn⟩⟩ := hm
  constructor
  · intro h
    constructor
    · simpa only [positive_window ht, hp] using h i hi
    · simpa only [positive_window ht, hn, Int.sub_eq_add_neg] using h j hj
  · intro h l _
    rw [positive_window ht]
    rcases hs l with a | a
    · rw [a]; exact h.1
    · rw [a, ← Int.sub_eq_add_neg]; exact h.2

/-! ## Negative product -/

theorem anti_window (ht : IsTwisted t k (-1)) (i n : Nat) :
    window t (i+k) n = - window t i n := by
  induction n generalizing i with
  | zero => simp [window]
  | succ n ih =>
    rw [window, window, ht, show i+k+1 = i+1+k by omega, ih, Int.neg_one_mul]
    omega

theorem anti_W (ht : IsTwisted t k (-1)) (i : Nat) :
    W t k (i+k) = - W t k i := anti_window ht i _

theorem anti_step (ht : IsTwisted t k (-1)) (i : Nat) :
    W t k (i+1) = W t k i - t i - t (i+1) := by
  rw [W, window_right, W, window, ht, Int.neg_one_mul]
  omega

theorem anti_step_bounds (hs : IsSigned t) (ht : IsTwisted t k (-1)) (i : Nat) :
    W t k i - 2 ≤ W t k (i+1) ∧ W t k (i+1) ≤ W t k i + 2 := by
  rw [anti_step ht]
  rcases hs i with h | h <;> rcases hs (i+1) with g | g <;> omega

/-- A sequence with steps down of at most two cannot skip a level of its parity. -/
theorem hit_down {u : Nat → Int} {d : Int} (start n : Nat)
    (step : ∀ i, u i - 2 ≤ u (i+1)) (par : ∀ i, u i % 2 = d % 2)
    (a : d ≤ u start) (b : u (start+n) ≤ d) :
    ∃ j, start ≤ j ∧ j ≤ start+n ∧ u j = d := by
  induction n with
  | zero => exact ⟨start, by omega, by omega, Int.le_antisymm b a⟩
  | succ n ih =>
    by_cases h : u (start+n) ≤ d
    · obtain ⟨j, hj, h', eq⟩ := ih h
      exact ⟨j, hj, by omega, eq⟩
    · have h1 := step (start+n)
      have h2 := par (start+n)
      change u (start+n+1) ≤ d at b
      exact ⟨start+n+1, by omega, by omega, by omega⟩

theorem anti_hits (hs : IsSigned t) (ht : IsTwisted t k (-1))
    {i : Nat} (hi : i < k) {d : Int} (hd : 0 ≤ d)
    (hpar : ((k : Int)+1)%2 = d%2) (hbig : d ≤ W t k i ∨ W t k i ≤ -d) :
    ∃ j, j < k ∧ (W t k j = d ∨ W t k j = -d) := by
  have hfar := anti_W ht i
  have hex : ∃ j, j ≤ i+k ∧ (W t k j = d ∨ W t k j = -d) := by
    rcases hbig with h | h
    · obtain ⟨j, _, hle, hj⟩ := hit_down (u := W t k) (d := d) i k
        (fun n => (anti_step_bounds hs ht n).1)
        (fun n => (W_parity hs k n).trans hpar) h (by omega)
      exact ⟨j, hle, Or.inl hj⟩
    · obtain ⟨j, _, hle, hj⟩ := hit_down (u := fun n => -W t k n) (d := d) i k
        (fun n => by dsimp only; have h0 := (anti_step_bounds hs ht n).2; omega)
        (fun n => by dsimp only; have h0 := W_parity hs k n; omega) (by dsimp only; omega) (by dsimp only; omega)
      change -W t k j = d at hj
      exact ⟨j, hle, Or.inr (by omega)⟩
  obtain ⟨j, hj, h⟩ := hex
  by_cases hlt : j < k
  · exact ⟨j, hlt, h⟩
  · have h0 := anti_W ht (j-k)
    rw [Nat.sub_add_cancel (by omega : k ≤ j)] at h0
    exact ⟨j-k, by omega, by omega⟩

theorem negative_odd_zero (hs : IsSigned t) (ht : IsTwisted t k (-1))
    (hk : k%2 = 1) : ∃ i, i < k ∧ S t k i = 0 := by
  obtain ⟨j, hj, hz⟩ := anti_hits hs ht (i := 0) (by omega) (d := 0) (by omega)
    (by omega) (by omega)
  have h0 : W t k j = 0 := by omega
  exact ⟨j, hj, by simp [S, h0]⟩

theorem negative_odd_fails (hs : IsSigned t) (ht : IsTwisted t k (-1))
    (hk : k%2 = 1) : ¬ Survives t k F := by
  obtain ⟨j, hj, hz⟩ := negative_odd_zero hs ht hk
  intro h
  exact avoids_of_survives h j hj hz

theorem even_modulus (hs : IsSigned t) (hk : k%2 = 0) (hf : F%2 = 0) :
    Survives t k F := by
  rw [survives_iff hs]
  intro i _ h
  obtain ⟨m, hm⟩ := h
  have h0 := W_parity hs k i
  rw [hm, Int.mul_emod, hf] at h0
  simp at h0
  omega

theorem small_not_dvd {d : Int} (hf : 0 < F)
    (lo : -F < d) (hi : d < F) (nz : d ≠ 0) : ¬ F ∣ d := by
  rintro ⟨m, hm⟩
  by_cases h : 1 ≤ m
  · have h1 := Int.mul_le_mul_of_nonneg_left h (Int.le_of_lt hf)
    rw [Int.mul_one] at h1
    omega
  · by_cases hn : m ≤ -1
    · have h1 := Int.mul_le_mul_of_nonneg_left hn (Int.le_of_lt hf)
      rw [Int.mul_neg, Int.mul_one] at h1
      omega
    · have : m = 0 := by omega
      rw [this, Int.mul_zero] at hm
      omega

theorem negative_even_criterion (hs : IsSigned t) (ht : IsTwisted t k (-1))
    (hk : k%2 = 0) (hf : 0 < F) (ho : F%2 = 1) :
    Survives t k F ↔ InBand t k F := by
  rw [survives_iff hs]
  constructor
  · intro h i hi
    apply Classical.byContradiction
    intro bad
    obtain ⟨j, hj, he⟩ := anti_hits hs ht hi (d := F) (by omega)
      (by omega) (by omega)
    apply h j hj
    rcases he with e1 | e1
    · exact ⟨1, by simp [e1]⟩
    · exact ⟨-1, by simp [e1]⟩
  · intro h i hi
    have h0 := W_parity hs k i
    exact small_not_dvd hf (h i hi).1 (h i hi).2 (by omega)

/-! ## Reflected nearest-neighbor walk for even k and negative product -/

/-- A canonical height at each cut. Its next step is minus the prefix sign. -/
def height (t : Nat → Int) (k i : Nat) : Int := (W t k i + t i) / 2

def ReflectedWalk (t : Nat → Int) (k : Nat) (h : Int) (x : Nat → Int) : Prop :=
  (∀ i, i < k → x (i+1) = x i - t i) ∧ x k = -x 0 ∧
  (∀ i, i ≤ k → -h ≤ x i ∧ x i ≤ h)

theorem height_twice (hs : IsSigned t) (hk : k%2 = 0) (i : Nat) :
    2 * height t k i = W t k i + t i := by
  have hw := W_parity hs k i
  unfold height
  rcases hs i with hi | hi <;> omega

theorem height_step (hs : IsSigned t) (ht : IsTwisted t k (-1))
    (hk : k%2 = 0) (i : Nat) :
    height t k (i+1) = height t k i - t i := by
  have h0 := height_twice hs hk i
  have h1 := height_twice hs hk (i+1)
  have h2 := anti_step ht i
  omega

theorem height_sum (hs : IsSigned t) (ht : IsTwisted t k (-1))
    (hk : k%2 = 0) (i : Nat) :
    W t k i = height t k i + height t k (i+1) := by
  have h0 := height_twice hs hk i
  have h1 := height_step hs ht hk i
  omega

theorem height_ends (hs : IsSigned t) (ht : IsTwisted t k (-1))
    (hk : k%2 = 0) : height t k k = -height t k 0 := by
  have h0 := height_twice hs hk 0
  have h1 := height_twice hs hk k
  have h2 := anti_W ht 0
  have h3 := ht 0
  rw [Nat.zero_add] at h2
  rw [Nat.zero_add, Int.neg_one_mul] at h3
  omega

theorem walk_unique (hs : IsSigned t) (ht : IsTwisted t k (-1))
    (hk : k%2 = 0) {h : Int} {x : Nat → Int} (hx : ReflectedWalk t k h x)
    (i : Nat) (hi : i ≤ k) : x i = height t k i := by
  have fix : ∀ j, j ≤ k → x j - height t k j = x 0 - height t k 0 := by
    intro j hj
    induction j with
    | zero => rfl
    | succ j ih =>
      rw [hx.1 j hj, height_step hs ht hk]
      have := ih (by omega)
      omega
  have hi' := fix i hi
  have hk' := fix k (by omega)
  have hxk := hx.2.1
  have hyk := height_ends hs ht hk
  omega

/-- Equivalence with a reflected walk, unique on the time interval [0,k]. -/
theorem reflected_criterion (hs : IsSigned t) (ht : IsTwisted t k (-1))
    (hk : k%2 = 0) (hk0 : 0 < k) {h : Int} (hh : 0 ≤ h) :
    Survives t k (2*h+1) ↔ ∃ x, ReflectedWalk t k h x := by
  rw [negative_even_criterion hs ht hk (by omega) (by omega)]
  constructor
  · intro hb
    refine ⟨height t k, fun i _ => height_step hs ht hk i, height_ends hs ht hk, ?_⟩
    have small : ∀ i, i < k → -h ≤ height t k i ∧ height t k i ≤ h := by
      intro i hi
      have h0 := height_twice hs hk i
      have hw := hb i hi
      rcases hs i with a | a <;> omega
    intro i hi
    by_cases hi' : i < k
    · exact small i hi'
    · have := small 0 hk0
      rw [show i = k by omega, height_ends hs ht hk]
      omega
  · rintro ⟨x, hx⟩ i hi
    rw [height_sum hs ht hk, ← walk_unique hs ht hk hx i (by omega),
      ← walk_unique hs ht hk hx (i+1) hi]
    have h0 := hx.2.2 i (by omega)
    have h1 := hx.2.2 (i+1) hi
    omega

end Rotations
