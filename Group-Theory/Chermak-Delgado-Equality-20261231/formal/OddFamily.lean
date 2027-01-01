import Unrestricted

open Subgroup CD
namespace Spectrum
noncomputable section

abbrev Cyc (n : ℕ) := Multiplicative (ZMod n)

theorem cardC (n : ℕ) : Nat.card (Cyc n) = n :=
  (Nat.card_congr Multiplicative.toAdd).trans (Nat.card_zmod n)

def Occurs (k : ℕ) (π : ℕ → Prop) : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : Finite G), ¬ IsMulCommutative G ∧ delta G = k ∧
    ∀ p : ℕ, p.Prime → p ∣ Nat.card G → π p

def small (p : ℕ) : Prop := p = 2 ∨ p = 3

section Odd
variable (a : ℕ)
local notation "N" => (2^(a+1) : ℕ)

def parity : ZMod N →+* ZMod 2 := ZMod.castHom (dvd_pow_self 2 (Nat.succ_ne_zero a)) _

def sgn (z : ZMod 2) : ZMod 3 := if z = 0 then 1 else -1

theorem sign_add : ∀ x y : ZMod 2, sgn (x+y) = sgn x * sgn y := by decide


@[ext] structure Flip where
  t : ZMod N
  u : ZMod 3

instance : Finite (Flip a) :=
  Finite.of_injective (fun x : Flip a => (x.t,x.u)) (by
    intro x y h; exact Flip.ext (congrArg Prod.fst h) (congrArg Prod.snd h))

instance : Group (Flip a) where
  one := ⟨0,0⟩
  mul x y := ⟨x.t+y.t,x.u+sgn (parity a x.t)*y.u⟩
  inv x := ⟨-x.t,-(sgn (parity a (-x.t))*x.u)⟩
  mul_assoc x y z := by
    apply Flip.ext (add_assoc _ _ _)
    change x.u+sgn (parity a x.t)*y.u+sgn (parity a (x.t+y.t))*z.u =
      x.u+sgn (parity a x.t)*(y.u+sgn (parity a y.t)*z.u)
    rw [map_add,sign_add,mul_add,mul_assoc,add_assoc]
  one_mul x := by
    apply Flip.ext (zero_add _)
    change 0+sgn (parity a 0)*x.u = x.u
    simp [sgn]
  mul_one x := by
    apply Flip.ext (add_zero _)
    change x.u+sgn (parity a x.t)*0 = x.u
    simp
  inv_mul_cancel x := by
    apply Flip.ext (neg_add_cancel _)
    exact neg_add_cancel _

theorem odd_family : Occurs (2*(a+1)+3) small := by
  let f : Cyc 3 →* Flip a := {
    toFun z := ⟨0,z.toAdd⟩
    map_one' := rfl
    map_mul' := by
      intro x y
      apply Flip.ext (zero_add _).symm
      change x.toAdd+y.toAdd = x.toAdd+sgn (parity a 0)*y.toAdd
      simp [sgn] }
  let g : Flip a →* Cyc N := {
    toFun x := Multiplicative.ofAdd x.t
    map_one' := rfl
    map_mul' := fun _ _ => rfl }
  have s : Nat.card (Flip a) = N * 3 := by
    let e : Flip a ≃ ZMod N × ZMod 3 := ⟨fun x => (x.t,x.u),fun x => ⟨x.1,x.2⟩,
      fun _ => rfl,fun _ => rfl⟩
    rw [Nat.card_congr e,Nat.card_prod,Nat.card_zmod,Nat.card_zmod]
  have nc : ¬ IsMulCommutative (Flip a) := by
    intro h
    have eq := congrArg Flip.u (mul_comm (⟨1,0⟩ : Flip a) ⟨0,1⟩)
    change 0+sgn (parity a 1)*1 = 1+sgn (parity a 0)*0 at eq
    rw [map_one,map_zero] at eq
    exact (by decide : (0:ZMod 3)+sgn 1*1 ≠ 1+sgn 0*0) eq
  have cp : Nat.Coprime N 3 := Nat.Coprime.pow_left _ (by decide)
  have kr : g.ker ≤ f.range := by
    rintro ⟨x,y⟩ hx
    change x = 0 at hx
    exact ⟨Multiplicative.ofAdd y,Flip.ext hx.symm rfl⟩
  haveI : IsZGroup (Flip a) := isZGroup_of_coprime kr (by rw [cardC,cardC]; exact cp.symm)
  refine ⟨Flip a,inferInstance,inferInstance,nc,?_,?_⟩
  · have cl := z_classification (G := Flip a) (fun _ => nc ⟨IsCyclic.commutative⟩)
    rw [cl.2 (cl.1.mpr ⟨a+1,Nat.succ_pos _,s⟩),target,tau,s,cp.card_divisors_mul]
    change tau N * 2 + 1 = _
    rw [tau_prime_pow Nat.prime_two]
    omega
  · intro p hp dv
    rw [s] at dv
    rcases hp.dvd_mul.mp dv with h|h
    · exact Or.inl ((Nat.prime_dvd_prime_iff_eq hp Nat.prime_two).mp (hp.dvd_of_dvd_pow h))
    exact Or.inr ((Nat.prime_dvd_prime_iff_eq hp (by decide : Nat.Prime 3)).mp h)
end Odd
end
end Spectrum
