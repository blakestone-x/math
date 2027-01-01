import Gap
namespace Compact
-- Extrema of a common family of assignments. Maxima include the zero
-- score (no pair). The order of the optimizing assignments may change.
variable {A J : Type}
def Greatest (f : J → Int) (v : Int) :=
  (∃ i, f i = v) ∧ ∀ i, f i ≤ v
def Least (f : A → Int) (v : Int) :=
  (∃ a, f a = v) ∧ ∀ a, v ≤ f a

theorem maximum_error {x y : J → Int} {e v w : Int}
    (hx : Greatest x v) (hy : Greatest y w)
    (h : ∀ i, y i - 2*e ≤ x i ∧ x i ≤ y i + 4*e) :
    w - 2*e ≤ v ∧ v ≤ w + 4*e := by
  obtain ⟨i,hi⟩ := hx.1
  obtain ⟨j,hj⟩ := hy.1
  have := h i
  have := h j
  have := hx.2 j
  have := hy.2 i
  omega

theorem minimum_error {x y : A → Int} {e v w : Int}
    (hx : Least x v) (hy : Least y w)
    (h : ∀ i, y i - 2*e ≤ x i ∧ x i ≤ y i + 4*e) :
    w - 2*e ≤ v ∧ v ≤ w + 4*e := by
  obtain ⟨i,hi⟩ := hx.1
  obtain ⟨j,hj⟩ := hy.1
  have := h i
  have := h j
  have := hx.2 j
  have := hy.2 i
  omega

theorem precision {x y : A → J → Int} {f k : A → Int} {g p coarse : Int}
    (hf : ∀ a, Greatest (x a) (f a)) (hk : ∀ a, Greatest (y a) (k a))
    (hp : Least f p) (hc : Least k (g*coarse))
    (err : ∀ a i, y a i - 2*(g-1) ≤ x a i ∧ x a i ≤ y a i + 4*(g-1)) :
    g*coarse - 2*(g-1) ≤ p ∧ p ≤ g*coarse + 4*(g-1) :=
  minimum_error hp hc (fun a => maximum_error (hf a) (hk a) (err a))

theorem bracket_width {l h g : Int} (pos : 1 ≤ g) (prev : h-l ≤ 6*(2*g-1)) :
    h / g + 2 - (l / g - 4) ≤ 18 := by
  have e := Int.emod_lt l (show g ≠ 0 by omega)
  have a := Int.emod_add_ediv l g
  have b : h < (l/g + 13)*g := by
    rw [Int.add_mul, Int.mul_comm (l/g)]
    rw [Int.natAbs_of_nonneg (show 0 ≤ g by omega)] at e
    omega
  have := Int.ediv_lt_of_lt_mul (show 0 < g by omega) b
  omega

/-- Local saturation in the prefix delta formula. -/
theorem clip_change (f d r w k : Int) (nonnegative : 0 ≤ k) (small : f ≤ k) (down : -k ≤ d) :
    min f (min (d+r) w) = min f (min (d+min r (2*k)) (min w (2*k))) := by
  omega

theorem clip_spend (x b k : Nat) (small : b ≤ k) :
    min b (min x k) = min b x ∧ (min x k - b) + (x-k) = x-b := by
  omega

/-- A lazy update on a prefix is the result of first filling up to f
leftmost whites (possibly saturating), then retaining the leftmost t reds. -/
theorem two_pass (p i f t : Nat) (ok : p ≤ i) :
    pref p i f t = min (p + min f (i-p)) t := by
  unfold pref; omega

/-- Charging along light descent, using integral rank drops. -/
inductive Drops : Nat → List Nat → Prop
| stop (s) : Drops s []
| next {s l rest} : 0 < l → 2*l ≤ s → Drops l rest → Drops s (l::rest)

def charge (r : Nat → Nat) (k : Nat) : Nat → List Nat → Nat
| _,[] => 0
| s,l::xs => (r s - r l) + k + charge r k l xs

theorem telescope {s : Nat} {xs : List Nat} {r : Nat → Nat}
    (drop : ∀ s l, 0 < l → 2*l ≤ s → r l < r s)
    (k : Nat) (h : Drops s xs) :
    charge r k s xs ≤ (k+1)*r s ∧ xs.length ≤ r s := by
  induction h with
  | stop => simp [charge]
  | @next s l rest hl le _ ih =>
    have d := drop s l hl le
    have m := Nat.mul_le_mul_left k (show r l + 1 ≤ r s from d)
    rw [Nat.mul_add,Nat.mul_one] at m
    simp only [charge,List.length_cons,Nat.add_mul,Nat.one_mul] at *
    omega
end Compact
#print axioms Compact.precision
#print axioms Compact.bracket_width
#print axioms Compact.clip_change
#print axioms Compact.clip_spend
#print axioms Compact.two_pass
#print axioms Compact.telescope
