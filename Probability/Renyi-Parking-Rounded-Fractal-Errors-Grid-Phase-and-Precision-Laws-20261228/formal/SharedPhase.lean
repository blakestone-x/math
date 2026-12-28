import Std

/-! Integer model for a uniform common phase in a pixel of width D.
    x and y are the consecutive unquantized distances (including any
    known offsets). Quantization is by Euclidean division, also for
    negative distances. -/
namespace Pixel

def observe (D x y u : Int) : Int × Int :=
  ((u+x)/D, (u+x+y)/D - (u+x)/D)

def hits (D x y m h : Int) (u : Int) : Bool :=
  decide (observe D x y u = (m,h))

def count : Nat → (Int → Bool) → Nat
  | 0, _ => 0
  | n+1, f => count n f + if f n then 1 else 0

theorem count_list (n : Nat) (f : Int → Bool) :
    count n f = ((List.range n).filter fun i : Nat => f i).length := by
  induction n with
  | zero => simp [count]
  | succ n ih =>
    rw [count, ih, List.range_succ, List.filter_append, List.length_append]
    by_cases h : f n <;> simp [h]

theorem count_congr {n : Nat} {f g : Int → Bool}
    (e : ∀ u : Int, 0 ≤ u → u < n → f u = g u) :
    count n f = count n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [count,count,ih (fun u a b => e u a (by omega)),e n (by omega) (by omega)]

theorem count_bound (n : Nat) (f : Int → Bool) : count n f ≤ n := by
  induction n with
  | zero => exact Nat.le_refl _
  | succ n ih => rw [count]; split <;> omega

theorem count_interval (n : Nat) (l r : Int) :
    count n (fun u => decide (l ≤ u ∧ u < r)) =
      (min (n : Int) r - max 0 l).toNat := by
  induction n with
  | zero => rw [count]; omega
  | succ n ih => rw [count, ih]; simp only [decide_eq_true_eq]; split <;> omega

def diameter (a b : Int) : Int := max 0 (max a b) - min 0 (min a b)

def tent (D a b : Int) : Nat := (D - diameter a b).toNat

def mass (D x y m h : Int) : Nat :=
  tent D (x-m*D) (x+y-(m+h)*D)

theorem diameter_formula (a b : Int) :
    diameter a b = max (a.natAbs : Int) (max (b.natAbs : Int) ((a-b).natAbs : Int)) := by
  unfold diameter
  omega

theorem observe_iff {D x y u m h : Int} (hd : 0 < D) :
    observe D x y u = (m,h) ↔
    (m*D ≤ u+x ∧ u+x < m*D+D) ∧
    ((m+h)*D ≤ u+x+y ∧ u+x+y < (m+h)*D+D) := by
  rw [← Int.ediv_eq_iff_of_pos hd, ← Int.ediv_eq_iff_of_pos hd]
  simp only [observe, Prod.mk.injEq]
  omega

theorem hits_interval {D x y u m h : Int} (hd : 0 < D) :
    hits D x y m h u = decide
      (max (m*D-x) ((m+h)*D-x-y) ≤ u ∧
        u < min (m*D+D-x) ((m+h)*D+D-x-y)) := by
  apply Bool.eq_iff_iff.mpr
  simp only [hits, decide_eq_true_eq, observe_iff hd]
  omega

theorem count_eq_mass {D : Int} (hd : 0 < D) (x y m h : Int) :
    count D.toNat (hits D x y m h) = mass D x y m h := by
  have he : hits D x y m h = fun u => decide
      (max (m*D-x) ((m+h)*D-x-y) ≤ u ∧
        u < min (m*D+D-x) ((m+h)*D+D-x-y)) :=
      funext (fun _ => hits_interval hd)
  rw [he, count_interval]
  unfold mass tent diameter
  omega

theorem mass_bound {D : Int} (hd : 0 < D) (x y m h : Int) :
    mass D x y m h ≤ D.toNat := by
  rw [← count_eq_mass hd]
  exact count_bound _ _

theorem positive_iff (D x y m h : Int) :
    0 < mass D x y m h ↔ (x-m*D).natAbs < D ∧ (y-h*D).natAbs < D ∧
      (x+y-(m+h)*D).natAbs < D := by
  unfold mass tent
  rw [diameter_formula, Int.add_mul]
  omega

theorem translation (D x y m h a b : Int) :
    mass D (x+a*D) (y+b*D) (m+a) (h+b) = mass D x y m h := by
  unfold mass
  simp only [Int.add_mul]
  congr 1 <;> omega

theorem translate_observe {D : Int} (hd : D ≠ 0) (x y a b u : Int) :
    observe D (x+a*D) (y+b*D) u =
      ((observe D x y u).1+a,(observe D x y u).2+b) := by
  have e : u+(x+a*D)+(y+b*D) = (u+x+y)+(a+b)*D := by rw [Int.add_mul]; omega
  unfold observe
  rw [e, ← Int.add_assoc u x, Int.add_mul_ediv_right _ _ hd, Int.add_mul_ediv_right (u+x+y) (a+b) hd]
  simp only [Prod.mk.injEq]
  refine ⟨trivial, ?_⟩
  omega

theorem reflect (D x y m h : Int) : mass D y x h m = mass D x y m h := by
  unfold mass tent
  unfold diameter
  simp only [Int.add_mul]
  omega

theorem negate (D x y m h : Int) : mass D (-x) (-y) (-m) (-h) = mass D x y m h := by
  unfold mass tent
  unfold diameter
  simp only [Int.add_mul, Int.neg_mul]
  omega

end Pixel
