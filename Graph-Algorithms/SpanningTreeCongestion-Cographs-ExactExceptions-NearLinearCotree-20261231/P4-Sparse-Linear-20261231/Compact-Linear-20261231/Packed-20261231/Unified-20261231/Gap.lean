import Std
/- The prefix algebra for ordered color gaps in Compact-STC, Sections 4 and 5.
p is the initially red part of a prefix of length i. f counts fills since
entry. x is the current total red count in the gap. -/
namespace Compact
def pref (p i f x : Nat) : Nat := min (p + f) (min x i)

theorem start (p i x : Nat) (hi : p ≤ i) (hx : p ≤ x) : pref p i 0 x = p := by
  unfold pref
  omega

theorem erase (p i f x : Nat) :
    pref p i f x = min (pref p i f (x+1)) x := by
  unfold pref
  omega

theorem fill (p i f x : Nat) :
    pref p i (f+1) (x+1) = min (pref p i f x + 1) i := by
  unfold pref
  omega

theorem compose (p i f x g y : Nat) (legal : y ≤ x + g) :
    pref (pref p i f x) i g y = pref p i (f+g) y := by
  unfold pref
  omega

/-- Restriction to the interval (a,b], evaluated at k in [a,b].
A, M, B are the original red counts in the prefixes a, k, b. -/
theorem restrict (a k b A M B f x : Nat) (ak : a ≤ k) (kb : k ≤ b)
    (am : A ≤ M) (mb : M ≤ B) (left : M - A ≤ k - a) (right : B - M ≤ b - k) :
    let a' := pref A a f x
    let k' := pref M k f x
    let b' := pref B b f x
    a' ≤ A + f ∧ b' - a' ≤ (B - A) + (f + A - a') ∧
      k' - a' = pref (M - A) (k - a) (f + A - a') (b' - a') := by
  dsimp only [pref]
  omega

theorem delta (i p f x old : Nat) :
    (pref p i f x : Int) - p =
      min (f : Int) (min (((x:Int)-old) + ((old:Int)-p)) ((i:Int)-p)) := by
  unfold pref
  omega

/-- Pair error from scaling two endpoints. -/
theorem pair_bound (u v a b e : Int)
    (ha : -2*e ≤ a-u ∧ a-u ≤ e) (hb : -2*e ≤ b-v ∧ b-v ≤ e) :
    a+b-2*e ≤ u+v ∧ u+v ≤ a+b+4*e := by omega

/-- If gP lies in the error window around a value known to lie in [l,h],
dividing the endpoints gives the claimed next search bracket. -/
theorem bracket (g P l h x : Int) (pos : 1 ≤ g) (xl : l ≤ x) (xh : x ≤ h)
    (lo : g*P-2*(g-1) ≤ x) (hi : x ≤ g*P+4*(g-1)) :
    l / g - 4 ≤ P ∧ P ≤ h / g + 2 := by
  have a : l < (P+5)*g := by rw [Int.add_mul,Int.mul_comm P]; omega
  have b : (P-2)*g ≤ h := by rw [Int.sub_mul,Int.mul_comm P]; omega
  have u := (Int.ediv_lt_of_lt_mul (by omega : 0 < g) a)
  have v := (Int.le_ediv_iff_mul_le (by omega : 0 < g)).mpr b
  omega
end Compact
#print axioms Compact.start
#print axioms Compact.erase
#print axioms Compact.fill
#print axioms Compact.compose
#print axioms Compact.restrict
#print axioms Compact.delta
#print axioms Compact.pair_bound
#print axioms Compact.bracket
