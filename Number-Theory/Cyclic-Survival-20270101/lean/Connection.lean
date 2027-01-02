import Characters
import Lifts

/-!
# From the character face of a binary word to the joint counting gate

The interior bits are ordered from least to most significant, so the first
bit is at exponent 1. The fixed endpoints are the ones at exponents 0 and
a = length + 1. The main theorem is `MirrorConnection.face_iff_gate`.
-/

namespace MirrorConnection

open MirrorCharacters MirrorLifts

/-- The pair (n₀−n₂, n₁−n₃), counting interior one positions by exponent
modulo four. Prepending a bit moves all existing positions up by one,
rotating (u,v) into (−v,u). A new one contributes to class 1. -/
def imbalance : List Bool → Int × Int
  | [] => (0,0)
  | b::bs => (-(imbalance bs).2, digit b + (imbalance bs).1)

def U (bs : List Bool) : Int := (imbalance bs).1
def V (bs : List Bool) : Int := (imbalance bs).2

theorem stepU (b : Bool) (bs : List Bool) : U (b::bs) = -V bs := rfl
theorem stepV (b : Bool) (bs : List Bool) : V (b::bs) = digit b + U bs := rfl

theorem forward (bs : List Bool) : (2*val bs)%5 = (U bs+2*V bs)%5 := by
  induction bs with
  | nil => rfl
  | cons b bs ih =>
    rw [stepU, stepV, val]
    omega

theorem backward (bs : List Bool) :
    (2*val bs.reverse)%5 = (power bs*(U bs-2*V bs))%5 := by
  induction bs with
  | nil => rfl
  | cons b bs ih =>
    have a : 2 * val (b::bs).reverse = 2 * val bs.reverse + power bs * digit b := by
      rw [List.reverse_cons, val_last, List.length_reverse, power, Int.pow_succ]
      grind
    have z : power (b::bs) * (U (b::bs)-2*V (b::bs)) =
        power bs*(U bs-2*V bs) + power bs*digit b - 5*(power bs*(U bs+digit b)) := by
      rw [stepU, stepV, show power (b::bs) = power bs * 2 by
        unfold power; rw [List.length_cons, Int.pow_succ]]
      grind
    rw [a,z]
    omega

theorem powers (a : Nat) :
    (a%4=0 ∧ (2:Int)^a%5=1) ∨ (a%4=1 ∧ (2:Int)^a%5=2) ∨
    (a%4=2 ∧ (2:Int)^a%5=4) ∨ (a%4=3 ∧ (2:Int)^a%5=3) := by
  induction a with
  | zero => decide
  | succ a ih =>
    rw [Int.pow_succ]
    omega

def inverse (a : Nat) : Int := if a%4 = 1 then 3 else 2

theorem classes (bs : List Bool) (ho : (bs.length+1)%2 = 1) :
    (inverse (bs.length+1) = 3 ∧ power bs % 5 = 2) ∨
    (inverse (bs.length+1) = 2 ∧ power bs % 5 = 3) := by
  have hp := powers (bs.length+1)
  unfold inverse power
  split <;> omega

theorem normalize (p x y d : Int) (hc : (d = 3 ∧ p%5 = 2) ∨ (d = 2 ∧ p%5 = 3))
    (hx : y%5 = (d*x)%5) : good5 p x ↔ allowed y = true := by
  simp [allowed,good5]
  rcases hc with ⟨rfl,hp⟩|⟨rfl,hp⟩ <;> omega

theorem normalized (bs : List Bool) (d : Int)
    (hc : (d = 3 ∧ power bs%5 = 2) ∨ (d = 2 ∧ power bs%5 = 3)) :
    (1+d+d*(U bs+2*V bs))%5 = (d*word bs)%5 ∧
    (1+d+U bs-2*V bs)%5 = (d*word bs.reverse)%5 := by
  have h := forward bs
  have hr := backward bs
  rw [Int.mul_emod (power bs) (U bs-2*V bs)] at hr
  have he : power bs.reverse = power bs := by simp [power]
  unfold word
  rw [he]
  rcases hc with ⟨rfl,hp⟩|⟨rfl,hp⟩ <;> rw [hp] at hr <;> omega

theorem good_iff_gate (bs : List Bool) (ho : (bs.length+1)%2 = 1) :
    (good5 (power bs) (word bs) ∧ good5 (power bs) (word bs.reverse)) ↔
    gate (inverse (bs.length+1)) (U bs) (V bs) = 1 := by
  have hc := classes bs ho
  obtain ⟨hx,hy⟩ := normalized bs _ hc
  rw [normalize _ _ _ _ hc hx, normalize _ _ _ _ hc hy]
  unfold gate
  simp

/-- With both outer gaps at least three, odd total exponent and a nonzero
residue modulo three, the positive character face is exactly the gate
used in the lift enumeration. -/
theorem face_iff_gate (bs : List Bool) (hlen : 2 ≤ bs.length)
    (h₁ : lo bs = 0) (h₂ : hi bs = 0)
    (h₃ : lo bs.reverse = 0) (h₄ : hi bs.reverse = 0)
    (ho : (bs.length+1)%2 = 1) (hn : word bs%3 ≠ 0) :
    face (word bs) (word bs.reverse) (power bs) ↔
      gate (inverse (bs.length+1)) (U bs) (V bs) = 1 := by
  rw [(binary_criterion bs hlen 0 0 0 0).2, ← good_iff_gate bs ho]
  have hp : ((bs.length:Int)+1)%2 = 1 := by omega
  simp [criterion,h₁,h₂,h₃,h₄,hp,hn]

end MirrorConnection
