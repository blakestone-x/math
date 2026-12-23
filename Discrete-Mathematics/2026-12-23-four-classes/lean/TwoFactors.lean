import Sands

/-! For an inner modulus with at most two distinct prime divisors,
one of the two exact factors is confined to a single prime residue. -/
namespace Layers
open Finset
variable {m : ℕ} [NeZero m]
set_option maxHeartbeats 1000000

def TwoPrimes (m : ℕ) : Prop :=
  ∃ r s : ℕ, r.Prime ∧ s.Prime ∧ r ∣ m ∧ s ∣ m ∧
    ∀ p : ℕ, p.Prime → p ∣ m → p=r ∨ p=s

def Confined (A : Finset (ZMod m)) : Prop :=
  ∃ (r : ℕ) (h : r ∣ m), 2 ≤ r ∧ ∀ i ∈ A, ∀ j ∈ A,
    ZMod.castHom h (ZMod r) i=ZMod.castHom h (ZMod r) j

omit [NeZero m] in
private theorem grid {X Y Z : Type} (A : Finset X) (u : X → Y) (v : X → Z)
    (e : ∀ x ∈ A, ∀ y ∈ A, u x=u y ∨ v x=v y) :
    (∀ x ∈ A, ∀ y ∈ A, u x=u y) ∨ (∀ x ∈ A, ∀ y ∈ A, v x=v y) := by
  by_cases g : ∀ x ∈ A, ∀ y ∈ A, u x=u y
  · exact .inl g
  push Not at g
  obtain ⟨x,hx,y,hy,d⟩ := g
  have l := (e x hx y hy).resolve_left d
  have same (t) (ht : t ∈ A) : v t=v x := by
    by_cases k : u t=u x
    · exact ((e t ht y hy).resolve_left (fun r => d (k.symm.trans r))).trans l.symm
    exact (e t ht x hx).resolve_left k
  exact .inr (fun i hi j hj => (same i hi).trans (same j hj).symm)

private theorem maps {p : ℕ} (h : p ∣ m) {x y : ZMod m} (k : p ∣ (x-y).val) :
    ZMod.castHom h (ZMod p) x = ZMod.castHom h (ZMod p) y := by
  apply sub_eq_zero.mp
  rw [← map_sub,← ZMod.natCast_zmod_val (x-y),map_natCast,ZMod.natCast_eq_zero_iff]
  exact k

theorem confined {A : Finset (ZMod m)} (fac : TwoPrimes m) (d : Sparse A) :
    Confined A := by
  obtain ⟨r,s,pr,ps,hr,hs,both⟩ := fac
  have e (i) (hi : i ∈ A) (j) (hj : j ∈ A) :
      ZMod.castHom hr (ZMod r) i=ZMod.castHom hr (ZMod r) j ∨
      ZMod.castHom hs (ZMod s) i=ZMod.castHom hs (ZMod s) j := by
    have k : ¬ (i-j).val.Coprime m := by
      intro a
      have h := (ZMod.isUnit_iff_coprime _ _).mpr a
      rw [ZMod.natCast_zmod_val] at h
      exact d i hi j hj h
    obtain ⟨p,hp,pd,pm⟩ := Nat.Prime.not_coprime_iff_dvd.mp k
    rcases both p hp pm with rfl|rfl
    · exact .inl (maps hr pd)
    exact .inr (maps hs pd)
  rcases grid _ _ _ e with g|g
  · exact ⟨r,hr,pr.two_le,g⟩
  exact ⟨s,hs,ps.two_le,g⟩

theorem side {A B : Finset (ZMod m)} (fac : TwoPrimes m) (sz : A.card*B.card=m)
    (h : onto A B 1) : Confined A ∨ Confined B := by
  have g : 2 ≤ m := by
    obtain ⟨r,_,pr,_,hr,_⟩ := fac
    exact pr.two_le.trans (Nat.le_of_dvd (NeZero.pos m) hr)
  exact (sands g sz h).imp (confined fac) (confined fac)

#print axioms side
end Layers
