import Nested
namespace Compact.Hidden
/- A summary may be composed before or after projection. X,Y always
describe a prefix curve capped at its true length. The budget charges
elementary color changes, even if a change later cancels. -/
def Bounded (x y : Curve) (f b : Nat) :=
  ∀ i, y i ≤ f + x i ∧ f + x i ≤ b + y i

inductive History : Curve → Curve → Nat → Nat → Prop
| idle {x} : Good x → History x x 0 0
| fill {x} (good : Good x) (d : Nat) :
    History x (fun i => min (x i+d) i) d d
| erase {x} (good : Good x) (d t : Nat) (enough : ∀ i, x i ≤ t+d) :
    History x (fun i => min (x i) t) 0 d
| seq {x y z f g b c} : History x y f b → History y z g c →
    History x z (f+g) (b+c)
| split {x y f b} : History x y f b → (l r : Nat) → l ≤ r →
    History (piece x l r) (piece y l r) (f+x l-y l) b

variable {x y : Curve} {f b : Nat}
theorem history (h : History x y f b) :
    Good x ∧ Good y ∧ Bounded x y f b := by
  have main : Good x ∧ Good y ∧ Bounded x y f b := by
    induction h with
    | idle h => exact ⟨h,h,by intro i;omega⟩
    | fill good d =>
      refine ⟨good,⟨by simp,?_⟩,?_⟩
      · intro i j ij
        have := good.2 i j ij
        dsimp;omega
      · intro i
        have := good.2 0 i (by omega)
        have := good.1
        dsimp;omega
    | erase good d t enough =>
      refine ⟨good,⟨by simp [good.1],?_⟩,?_⟩
      · intro i j ij
        have := good.2 i j ij
        dsimp;omega
      · intro i
        have := enough i
        dsimp;omega
    | seq _ _ a c =>
      refine ⟨a.1,c.2.1,?_⟩
      intro i
      have := a.2.2 i
      have := c.2.2 i
      omega
    | split _ l r lr ih =>
      refine ⟨piece_good ih.1 l r lr,piece_good ih.2.1 l r lr,?_⟩
      intro i
      have a := ih.2.2 l
      have d := ih.2.2 (min (l+i) r)
      have := ih.1.2 l (min (l+i) r) (by omega)
      have := ih.2.1.2 l (min (l+i) r) (by omega)
      unfold piece;omega
  exact main


/-- Arbitrary interleaving. The end of a local observation m acts as a
cap even when a larger portion of the curve is retained. -/
theorem realize (h : History x y f b) (i m : Nat) (im : i ≤ m) :
    y i = pref (x i) i f (y m) := by
  induction h generalizing i m with
  | idle g =>
    have := g.1
    have := g.2 0 i (by omega)
    have := g.2 i m im
    unfold pref;omega
  | fill g d =>
    have := g.2 i m im
    dsimp only [pref];omega
  | erase g d t h =>
    have := g.1
    have := g.2 0 i (by omega)
    have := g.2 i m im
    dsimp only [pref];omega
  | @seq x y z f g b c _ h2 a k =>
    rw [k i m im,a i m im]
    exact compose _ _ _ _ _ _ (by have := (history h2).2.2 m;omega)
  | @split x y f b h l r lr ih =>
    let j := min (l+i) r
    let k := min (l+m) r
    have lj : l ≤ j := by unfold j;omega
    have jk : j ≤ k := by unfold j k;omega
    have u := (history h).1.2 l j lj
    have v := (history h).1.2 j k jk
    have z := (restrict l j k (x l) (x j) (x k) f (y k) lj jk u.1 v.1 u.2 v.2).2.2
    rw [←ih j k jk,←ih l k (by omega),←ih k k (by omega)] at z
    change y j-y l = pref (x j-x l) i (f+x l-y l) (y k-y l)
    have := (history h).2.1.2 l k (by omega)
    unfold pref at *
    unfold j k at *
    omega

theorem size (h : History x y f b) (m : Nat) :
    f ≤ b ∧ f+x m-y m ≤ b := by
  obtain ⟨a,c,k⟩ := history h
  have p := k 0
  rw [a.1,c.1] at p
  have := k m
  omega
end Compact.Hidden
#print axioms Compact.Hidden.realize
#print axioms Compact.Hidden.size
