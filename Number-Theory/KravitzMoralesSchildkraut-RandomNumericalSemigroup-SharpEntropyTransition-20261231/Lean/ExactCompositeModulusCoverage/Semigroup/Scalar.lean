import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Int.GCD
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Tactic
namespace SemigroupCover
variable {q : ℕ} [NeZero q]

theorem scalar_nat_fiber (k : ℕ) (hk : 0<k) (y : ZMod q) :
    Nat.card {x : ZMod q // (k:ZMod q)*x=y} ≤ k := by
  classical
  have hq : 0<q := Nat.pos_of_ne_zero (NeZero.ne q)
  let f : {x : ZMod q // (k:ZMod q)*x=y}→Fin k := fun x=>
    ⟨k*x.val.val/q,(Nat.div_lt_iff_lt_mul hq).mpr (Nat.mul_lt_mul_of_pos_left (ZMod.val_lt x.val) hk)⟩
  have hi : Function.Injective f := by
    intro x z h
    have hdiv : k*x.val.val/q=k*z.val.val/q := congrArg Fin.val h
    have hmod (v : {x : ZMod q // (k:ZMod q)*x=y}) : (k*v.val.val)%q=y.val := by
      have he : ((k*v.val.val:ℕ):ZMod q)=y := by
        push_cast
        rw [ZMod.natCast_zmod_val]
        exact v.property
      exact (ZMod.val_natCast q (k*v.val.val)).symm.trans (congrArg ZMod.val he)
    have he : k*x.val.val=k*z.val.val := by
      calc _=q*(k*x.val.val/q)+(k*x.val.val)%q := (Nat.div_add_mod _ _).symm
        _=q*(k*z.val.val/q)+(k*z.val.val)%q := by rw [hdiv,hmod,hmod]
        _=_:=Nat.div_add_mod _ _
    have hv : x.val.val=z.val.val := Nat.eq_of_mul_eq_mul_left hk he
    apply Subtype.ext
    calc x.val=(x.val.val:ZMod q) := (ZMod.natCast_zmod_val _).symm
      _=(z.val.val:ZMod q) := congrArg Nat.cast hv
      _=z.val := ZMod.natCast_zmod_val _
  simpa using Nat.card_le_card_of_injective f hi

theorem scalar_int_fiber (k : ℤ) (hk : k≠0) (y : ZMod q) :
    Nat.card {x : ZMod q // (k:ZMod q)*x=y} ≤ k.natAbs := by
  rcases le_or_gt 0 k with h|h
  · have hk' : 0<k.natAbs := Int.natAbs_pos.mpr hk
    have he : ((k.natAbs:ℕ):ZMod q)=(k:ZMod q) := by simpa only [Int.cast_natCast] using congrArg (fun n : ℤ=>(n:ZMod q)) (Int.natAbs_of_nonneg h)
    rw [←he]
    exact scalar_nat_fiber k.natAbs hk' y
  · have hneg : 0≤-k := by omega
    have hn : 0<(-k).natAbs := Int.natAbs_pos.mpr (neg_ne_zero.mpr hk)
    have he : (((-k).natAbs:ℕ):ZMod q)=-(k:ZMod q) := by simpa only [Int.cast_natCast,Int.cast_neg] using congrArg (fun n : ℤ=>(n:ZMod q)) (Int.natAbs_of_nonneg hneg)
    let f : {x : ZMod q // (k:ZMod q)*x=y}→{x : ZMod q // (((-k).natAbs:ℕ):ZMod q)*x=(-y)} :=
      fun x=>⟨x.val,by rw [he,neg_mul,x.property]⟩
    have hi : Function.Injective f := fun x z hh=>Subtype.ext (congrArg (fun t : {x : ZMod q // (((-k).natAbs:ℕ):ZMod q)*x=(-y)}=>t.val) hh)
    exact (Nat.card_le_card_of_injective f hi).trans (by simpa using scalar_nat_fiber (-k).natAbs hn (-y))

end SemigroupCover

#print axioms SemigroupCover.scalar_nat_fiber
#print axioms SemigroupCover.scalar_int_fiber
