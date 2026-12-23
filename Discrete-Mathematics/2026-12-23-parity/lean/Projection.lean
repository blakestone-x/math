import Oriented
import Mathlib.Algebra.Field.ZMod

/-! Odd targets. The first horizontal sign chooses which half of the
symmetric set to use. The second horizontal coordinate selects a slope. -/
namespace Parity
open Finset Transfer
set_option maxHeartbeats 900000

variable {w q R r U p : ℕ} [NeZero q] [NeZero r] [Fact p.Prime]
  {f : ℕ → ZMod w} {H J : ℤ} {Y : Finset (Space w q R r U)}

theorem centered {a : ℕ} [NeZero a] (x : ZMod a) :
    |x.valMinAbs| ≤ (a:ℤ)/2 := by
  have := ZMod.natAbs_valMinAbs_le x
  rw [← Int.natCast_natAbs]
  omega

theorem project (hY : Lines f p H J Y) (hH : (q:ℤ)/2 ≤ H) (hJ : (r:ℤ)/2 ≤ J)
    (hp : p ∣ U) (s : ZMod q) (v : ZMod r) (t : ZMod p) (hv : v ∉ bad p r) :
    ∃ (a : ZMod w) (b : ZMod R) (c : ZMod U), (dbl w a,s,b,v,c) ∈ Y ∧
      ZMod.castHom hp (ZMod p) c = t := by
  let j := ZMod.castHom hp (ZMod p)
  have plus (x : ZMod q) (y : ZMod r) (z : ZMod p)
      (hx : 0 ≤ x.valMinAbs) (hy : y ∉ bad p r) :
      ∃ (a : ZMod w) (b : ZMod R) (c : ZMod U), (dbl w a,x,b,y,c) ∈ Y ∧ j c = z := by
    have hne := not_bad (Fact.out : p.Prime).pos y hy
    let k := (z / (y.valMinAbs : ZMod p)).val
    have hk : k < p := ZMod.val_lt _
    have h := hY.put k hk x.valMinAbs y.valMinAbs hx
      ((le_abs_self _).trans ((centered x).trans hH)) ((centered y).trans hJ)
    unfold pt at h
    rw [ZMod.coe_valMinAbs,ZMod.coe_valMinAbs] at h
    refine ⟨f k,_,_,h,?_⟩
    rw [map_intCast,Int.cast_mul,Int.cast_natCast]
    unfold k
    rw [ZMod.natCast_zmod_val,div_mul_cancel₀ _ hne]
  by_cases hs : 0 ≤ s.valMinAbs
  · exact plus s v t hs hv
  have hs' : 0 ≤ (-s).valMinAbs := by
    rw [ZMod.valMinAbs_nonneg_iff]
    have lt := s.val_lt
    have he : s.val ≠ 0 := by
      intro he; exact hs ((ZMod.valMinAbs_nonneg_iff _).mpr (by omega))
    have : NeZero s := ⟨by intro h; exact he (by rw [h,ZMod.val_zero])⟩
    rw [ZMod.val_neg_of_ne_zero s]
    rw [ZMod.valMinAbs_nonneg_iff] at hs
    omega
  obtain ⟨a,b,c,hc,h⟩ := plus (-s) (-v) (-t) hs' (bad_neg p v hv)
  have hy := hY.neg _ hc
  refine ⟨-a,-b,-c,?_,?_⟩
  · change (-(dbl w a),-(-s),-b,-(-v),-c) ∈ Y at hy
    rwa [map_neg,← neg_neg s,← neg_neg v]
  · change j (-c) = t
    rw [map_neg,h,neg_neg]

theorem odd_sum (hY : Lines f p H J Y) (hH : (q:ℤ)/2 ≤ H) (hJ : (r:ℤ)/2 ≤ J)
    (hp : p ∣ U) (X : Finset (Space w q R r U))
    (hx : ∀ (a : ZMod w) (b : ZMod R) (c : ZMod U),
        ZMod.castHom hp (ZMod p) c = 0 → (dbl w a + 1,0,b,0,c) ∈ X)
    (a : ZMod w) (s : ZMod q) (b : ZMod R) (v : ZMod r) (c : ZMod U)
    (hv : v ∉ bad p r) :
    ∃ i ∈ X, ∃ j ∈ Y, i+j = (dbl w a+1,s,b,v,c) := by
  let red := ZMod.castHom hp (ZMod p)
  obtain ⟨x,y,z,hh,he⟩ := project hY hH hJ hp s v (red c) hv
  have hk : red (c-z) = 0 := by rw [map_sub,show red z = red c from he,sub_self]
  refine ⟨_,hx (a-x) (b-y) (c-z) hk,_,hh,?_⟩
  refine Prod.ext ?_ (Prod.ext (zero_add _) (Prod.ext (sub_add_cancel _ _)
    (Prod.ext (zero_add _) (sub_add_cancel _ _))))
  change dbl w (a-x)+1+dbl w x = dbl w a+1
  rw [map_sub]; ring
end Parity
