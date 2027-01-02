import Std

/-!
# Character labels for all binary weights

The interior bits are listed from low to high. The two endpoint bits are 1.
The main theorem is `binary_criterion`. It handles arbitrary, independently
chosen odd multiples of 60, including negative shifts. The proof concerns
residue labels, with no primality assumption.
-/

namespace MirrorCharacters

/-- The three signs, extended by zero on nonunits. -/
def c8 (v : Int) : Int :=
  if v % 8 = 1 ∨ v % 8 = 7 then 1 else
  if v % 8 = 3 ∨ v % 8 = 5 then -1 else 0

def c12 (v : Int) : Int :=
  if v % 12 = 1 ∨ v % 12 = 11 then 1 else
  if v % 12 = 5 ∨ v % 12 = 7 then -1 else 0

def c5 (v : Int) : Int :=
  if v % 5 = 1 ∨ v % 5 = 4 then 1 else
  if v % 5 = 2 ∨ v % 5 = 3 then -1 else 0

def sign (b : Bool) : Int := if b then 1 else -1

def opposite (u v : Int) : Prop :=
  (u = 1 ∧ v = -1) ∨ (u = -1 ∧ v = 1)

def label (v : Int) (i j k : Bool) : Prop :=
  c8 v = sign i ∧ c12 v = sign j ∧ c5 v = sign k

def shift (v t : Int) : Int := v + 60 * (2*t+1)

/-- All eight targets occur among the quartet and its four translates. -/
def cube (n r p t₁ t₂ t₃ t₄ : Int) : Prop :=
  ∀ i j k : Bool,
    (label n i j k ∨ label (shift n t₁) i j k) ∨
    (label (3*p-n) i j k ∨ label (shift (3*p-n) t₂) i j k) ∨
    (label r i j k ∨ label (shift r t₃) i j k) ∨
    (label (3*p-r) i j k ∨ label (shift (3*p-r) t₄) i j k)

/-- The quartet alone covers the positive first-coordinate face. -/
def face (n r p : Int) : Prop :=
  ∀ j k : Bool, label n true j k ∨ label (3*p-n) true j k ∨
    label r true j k ∨ label (3*p-r) true j k

theorem shift_pair (v t : Int) (ho : v % 2 = 1) (i j k : Bool) :
    (label v i j k ∨ label (shift v t) i j k) ↔
      (c12 v = sign j ∧ c5 v = sign k) := by
  have h8 : c8 (shift v t) = -c8 v := by
    unfold shift c8
    repeat' split
    all_goals omega
  have h12 : c12 (shift v t) = c12 v := by
    unfold c12
    rw [show shift v t % 12 = v % 12 by unfold shift; omega]
  have h5 : c5 (shift v t) = c5 v := by
    unfold c5
    rw [show shift v t % 5 = v % 5 by unfold shift; omega]
  have hu : c8 v = 1 ∨ c8 v = -1 := by
    unfold c8
    repeat' split
    all_goals omega
  unfold label
  rw [h8,h12,h5]
  cases i <;> rcases hu with h | h <;> simp [sign, h]

/-- A two-by-two grid must separate both the rows and the columns. -/
theorem grid (b b' c d c' d' : Int) :
    (∀ j k : Bool, (b = sign j ∧ c = sign k) ∨ (b = sign j ∧ d = sign k) ∨
      (b' = sign j ∧ c' = sign k) ∨ (b' = sign j ∧ d' = sign k)) ↔
      (opposite b b' ∧ opposite c d ∧ opposite c' d') := by
  simp only [Bool.forall_bool, sign, Bool.false_eq_true, if_false, if_true, opposite]
  constructor <;> intro h <;> grind (splits := 20)

theorem pos_grid (a a' b b' c d c' d' : Int) :
    (∀ j k : Bool, (a = 1 ∧ b = sign j ∧ c = sign k) ∨
      (a = 1 ∧ b = sign j ∧ d = sign k) ∨ (a' = 1 ∧ b' = sign j ∧ c' = sign k) ∨
      (a' = 1 ∧ b' = sign j ∧ d' = sign k)) ↔
      ((opposite b b' ∧ opposite c d ∧ opposite c' d') ∧ a = 1 ∧ a' = 1) := by
  simp only [Bool.forall_bool, sign, Bool.false_eq_true, if_false, if_true, opposite]
  constructor <;> intro h <;> grind (splits := 20)

theorem complement8 {p : Int} (hp : p % 8 = 0) (v : Int) :
    c8 (3*p-v) = c8 v := by
  unfold c8
  repeat' split
  all_goals omega

theorem complement12 {p : Int} (hp : p % 8 = 0) (v : Int) :
    c12 (3*p-v) = c12 v := by
  unfold c12
  repeat' split
  all_goals omega

/-- Cross-multiply by the unit p to express the normalized test 1 or 2 modulo 5. -/
def good5 (p v : Int) : Prop := v % 5 = p % 5 ∨ v % 5 = 2*p % 5

theorem split5 {p : Int} (hp : p % 5 ≠ 0) (v : Int) :
    opposite (c5 v) (c5 (3*p-v)) ↔ good5 p v := by
  -- Exhaust the 25 pairs of residues, then reduce the two integers.
  have key : ∀ a b : Fin 5,
      (a.val:Int) ≠ 0 →
      (((c5 (b.val:Int) = 1 ∧ c5 (3*(a.val:Int)-b.val) = -1) ∨
       (c5 (b.val:Int) = -1 ∧ c5 (3*(a.val:Int)-b.val) = 1)) ↔
      ((b.val:Int) = a.val ∨ (b.val:Int) = 2*a.val % 5)) := by decide
  let i : Fin 5 := ⟨(p % 5).toNat, by omega⟩
  let j : Fin 5 := ⟨(v % 5).toNat, by omega⟩
  have ei : (i.val:Int) = p % 5 := by dsimp [i]; omega
  have ej : (j.val:Int) = v % 5 := by dsimp [j]; omega
  have h := key i j
  rw [ei, ej, show 2*(p % 5) % 5 = 2*p % 5 by omega] at h
  specialize h hp
  unfold c5 at h
  rw [show (v % 5) % 5 = v % 5 by omega, show (3*(p%5)-v%5) % 5 = (3*p-v) % 5 by omega] at h
  exact h

/-- The mod-12 signs separate exactly when the mod-3 residue is a unit
and the position parity plus the two low interior bits is odd. -/
theorem split12 {n r a u v : Int} (hn : n % 4 = 1+2*u) (hr : r % 4 = 1+2*v)
    (h3 : (a % 2 = 0 ∧ (r-n) % 3 = 0) ∨
          (a % 2 = 1 ∧ (r+n) % 3 = 0)) :
    opposite (c12 n) (c12 r) ↔ n % 3 ≠ 0 ∧ (a+u+v) % 2 = 1 := by
  -- The six odd residues modulo 12 for each word, and both parities of a.
  have key : ∀ i j : Fin 6, ∀ b : Fin 2,
      let x : Int := 1+2*(i.val:Int)
      let y : Int := 1+2*(j.val:Int)
      let d : Int := b.val
      ((d = 0 ∧ (y-x)%3=0) ∨ (d = 1 ∧ (y+x)%3=0)) →
        (((c12 x = 1 ∧ c12 y = -1) ∨ (c12 x = -1 ∧ c12 y = 1)) ↔
            (x % 3 ≠ 0 ∧ (d + (x / 2) % 2 + (y / 2) % 2) % 2 = 1)) := by decide
  let i : Fin 6 := ⟨(n % 12 / 2).toNat, by omega⟩
  let j : Fin 6 := ⟨(r % 12 / 2).toNat, by omega⟩
  let b : Fin 2 := ⟨(a % 2).toNat, by omega⟩
  have ei : 1+2*(i.val:Int) = n % 12 := by dsimp [i]; omega
  have ej : 1+2*(j.val:Int) = r % 12 := by dsimp [j]; omega
  have eb : (b.val:Int) = a % 2 := by dsimp [b]; omega
  have h := key i j b
  dsimp only at h
  rw [ei, ej, eb] at h
  rw [show (r % 12 - n % 12) % 3 = (r-n) % 3 by omega,
      show (r % 12 + n % 12) % 3 = (r+n) % 3 by omega,
      show n % 12 % 3 = n % 3 by omega,
      show n % 12 / 2 % 2 = u by omega,
      show r % 12 / 2 % 2 = v by omega,
      show (a%2+u+v)%2 = (a+u+v)%2 by omega] at h
  specialize h h3
  unfold c12 at h
  rw [Int.emod_emod, Int.emod_emod] at h
  exact h

theorem first_bit {n u v : Int} (hn : n % 8 = 1+2*u+4*v)
    (hu : 0 ≤ u ∧ u ≤ 1) (hv : 0 ≤ v ∧ v ≤ 1) : c8 n = 1 ↔ u = v := by
  unfold c8
  repeat' split
  all_goals omega

theorem reduction {n r p : Int} (hn : n % 2 = 1) (hr : r % 2 = 1) (hp : p % 8 = 0)
    (h5 : p % 5 ≠ 0) (t₁ t₂ t₃ t₄ : Int) :
    (cube n r p t₁ t₂ t₃ t₄ ↔ opposite (c12 n) (c12 r) ∧ good5 p n ∧ good5 p r) ∧
    (face n r p ↔ (opposite (c12 n) (c12 r) ∧ good5 p n ∧ good5 p r) ∧
       c8 n = 1 ∧ c8 r = 1) := by
  have hn' : (3*p-n) % 2 = 1 := by omega
  have hr' : (3*p-r) % 2 = 1 := by omega
  constructor
  · simp only [cube, shift_pair _ t₁ hn, shift_pair _ t₂ hn', shift_pair _ t₃ hr,
      shift_pair _ t₄ hr', complement12 hp, forall_const]
    rw [grid, split5 h5 n, split5 h5 r]
  · simp only [face, label, complement8 hp, complement12 hp, show sign true = 1 from rfl]
    rw [pos_grid, split5 h5 n, split5 h5 r]

def digit (b : Bool) : Int := if b then 1 else 0

def val : List Bool → Int
  | [] => 0
  | b :: bs => digit b + 2 * val bs

def lo (bs : List Bool) : Int := digit (bs.headD false)
def hi (bs : List Bool) : Int := lo bs.tail

def power (bs : List Bool) : Int := 2^(bs.length+1)
def word (bs : List Bool) : Int := 1 + 2 * val bs + power bs

theorem lo_bounds (bs : List Bool) : 0 ≤ lo bs ∧ lo bs ≤ 1 := by
  unfold lo digit
  split <;> omega

theorem power8 {bs : List Bool} (hlen : 2 ≤ bs.length) : power bs % 8 = 0 := by
  unfold power
  rw [show bs.length+1 = bs.length-2+1+1+1 by omega, Int.pow_succ, Int.pow_succ,
      Int.pow_succ]
  omega

theorem power5 (a : Nat) : (2:Int)^a % 5 ≠ 0 := by
  induction a with
  | zero => decide
  | succ a ih => rw [Int.pow_succ]; omega

theorem power3 (a : Nat) :
    (a % 2 = 0 ∧ (2:Int)^a % 3 = 1) ∨ (a % 2 = 1 ∧ (2:Int)^a % 3 = 2) := by
  induction a with
  | zero => decide
  | succ a ih => rw [Int.pow_succ]; omega

theorem edge_bits {bs : List Bool} (hlen : 2 ≤ bs.length) :
    word bs % 8 = 1 + 2 * lo bs + 4 * hi bs := by
  have h8 := power8 hlen
  have h1 := lo_bounds bs
  have h2 := lo_bounds bs.tail
  match bs with
  | [] => contradiction
  | [_] => contradiction
  | b :: c :: bs =>
    simp only [word, hi, lo, List.tail_cons, List.headD_cons, val] at *
    omega

theorem val_last (bs : List Bool) (b : Bool) :
    val (bs ++ [b]) = val bs + 2^bs.length * digit b := by
  induction bs with
  | nil => simp [val]
  | cons c cs ih =>
    rw [List.cons_append, val, ih, val, List.length_cons, Int.pow_succ]
    grind

theorem reversed_val (bs : List Bool) :
    (bs.length % 2 = 0 ∧ (val bs.reverse + val bs) % 3 = 0) ∨
    (bs.length % 2 = 1 ∧ (val bs.reverse - val bs) % 3 = 0) := by
  induction bs with
  | nil => decide
  | cons c cs ih =>
    have hp := power3 cs.length
    rw [List.reverse_cons, val_last, List.length_reverse, val, List.length_cons]
    cases c <;> simp [digit] <;> omega

theorem reversed_word (bs : List Bool) :
    (((bs.length : Int)+1) % 2 = 0 ∧ (word bs.reverse - word bs) % 3 = 0) ∨
    (((bs.length : Int)+1) % 2 = 1 ∧ (word bs.reverse + word bs) % 3 = 0) := by
  have hv := reversed_val bs
  have hp := power3 (bs.length+1)
  simp only [word, power, List.length_reverse]
  omega

/-- The two modular conditions on 5 are x,y ∈ {1,2} after dividing by the
common unit 2^a. Expanding the word gives N and reversing the list gives R. -/
def criterion (bs : List Bool) : Prop :=
  word bs % 3 ≠ 0 ∧
  (((bs.length : Int)+1) + lo bs + lo bs.reverse) % 2 = 1 ∧
  good5 (power bs) (word bs) ∧ good5 (power bs) (word bs.reverse)

/-- Theorem 3. In fact a ≥ 3 suffices. With a = length bs + 1, the two low
interior bits are lo bs, hi bs and the two high ones are lo and hi after reversal. -/
theorem binary_criterion (bs : List Bool) (hlen : 2 ≤ bs.length) (t₁ t₂ t₃ t₄ : Int) :
    (cube (word bs) (word bs.reverse) (power bs) t₁ t₂ t₃ t₄ ↔ criterion bs) ∧
    (face (word bs) (word bs.reverse) (power bs) ↔
      criterion bs ∧ lo bs = hi bs ∧ lo bs.reverse = hi bs.reverse) := by
  have he := edge_bits hlen
  have hr := edge_bits (bs := bs.reverse) (by simpa)
  have h0 := lo_bounds bs
  have h1 := lo_bounds bs.reverse
  have en : word bs % 4 = 1+2*lo bs := by omega
  have er : word bs.reverse % 4 = 1+2*lo bs.reverse := by omega
  have on' : word bs % 2 = 1 := by omega
  have or' : word bs.reverse % 2 = 1 := by omega
  have mid := split12 en er (reversed_word bs)
  have left := first_bit he h0 (lo_bounds bs.tail)
  have right := first_bit hr h1 (lo_bounds bs.reverse.tail)
  have h := reduction on' or' (power8 hlen) (power5 (bs.length+1)) t₁ t₂ t₃ t₄
  rw [mid, left, right, and_assoc] at h
  simpa only [criterion, and_assoc] using h

end MirrorCharacters
