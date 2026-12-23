import Mathlib.Data.ZMod.ValMinAbs
import Quartic
import Lines
import Mathlib.Data.ZMod.QuotientRing

namespace Sharp
open Finset Polynomial
set_option maxHeartbeats 1200000
variable {n q P : ℕ} [NeZero n] [NeZero q] [Fact P.Prime]

def shifts (P : ℕ) (z : ZMod n) : Finset (ZMod P) :=
  (Icc (-1:ℤ) 1).image fun j => ↑(z.valMinAbs+n*j)

omit [NeZero n] in
theorem shifts_card (P : ℕ) (z : ZMod n) : (shifts P z).card ≤ 3 := by
  apply card_image_le.trans
  rw [Int.card_Icc]
  decide

theorem shift {z : ZMod n} (P : ℕ) (w : ℤ)
    (hw : 2*w.natAbs < 3*n) (e : (w : ZMod n) = z) :
    (w : ZMod P) ∈ shifts P z := by
  have h : (↑z.valMinAbs : ZMod n) = ↑w := by rw [ZMod.coe_valMinAbs,e]
  obtain ⟨j,hj⟩ := (ZMod.intCast_eq_intCast_iff_dvd_sub _ _ _).mp h
  have g := ZMod.natAbs_valMinAbs_le z
  have p : (0:ℤ)<n := by exact_mod_cast NeZero.pos n
  refine mem_image.mpr ⟨j,mem_Icc.mpr ⟨?_,?_⟩,by rw [← hj,add_sub_cancel]⟩
  · by_contra! hn
    have := mul_le_mul_of_nonneg_left (show j ≤ -2 by omega) p.le
    omega
  · by_contra! hn
    have := mul_le_mul_of_nonneg_left (show 2 ≤ j by omega) p.le
    omega

def labelShifts (P : ℕ) (z : ZMod n) : Finset (ZMod P) :=
  (Icc (-1:ℤ) 0).image fun j => ↑((z.val:ℤ)+n*j)

omit [NeZero n] in
theorem label_card (P : ℕ) (z : ZMod n) : (labelShifts P z).card ≤ 2 := by
  apply card_image_le.trans
  rw [Int.card_Icc]
  decide

theorem label_shift {z : ZMod n} (P : ℕ) (w : ℤ)
    (hw : w.natAbs ≤ n) (e : (w : ZMod n) = z) (hz : z ≠ 0) :
    (w : ZMod P) ∈ labelShifts P z := by
  have h : (↑(z.val:ℤ) : ZMod n) = ↑w := by rw [Int.cast_natCast,ZMod.natCast_zmod_val,e]
  obtain ⟨j,hj⟩ := (ZMod.intCast_eq_intCast_iff_dvd_sub _ _ _).mp h
  have g := z.val_lt
  have nn : z.val ≠ 0 := by intro h;apply hz;apply ZMod.val_injective n;simpa using h
  have p : (0:ℤ)<n := by exact_mod_cast NeZero.pos n
  refine mem_image.mpr ⟨j,mem_Icc.mpr ⟨?_,?_⟩,by rw [← hj,add_sub_cancel]⟩
  · by_contra! hn
    have := mul_le_mul_of_nonneg_left (show j ≤ -2 by omega) p.le
    omega
  · by_contra! hn
    have := mul_le_mul_of_nonneg_left (show 1 ≤ j by omega) p.le
    omega

theorem small_nonzero (P : ℕ) {w : ℤ} (hw : w.natAbs < P) (h : w ≠ 0) :
    (w : ZMod P) ≠ 0 := by
  intro e
  have a := Int.natAbs_dvd_natAbs.mpr ((ZMod.intCast_zmod_eq_zero_iff_dvd w P).mp e)
  rw [Int.natAbs_natCast] at a
  exact (not_le.mpr hw) (Nat.le_of_dvd (by omega) a)

noncomputable def exceptional (z : ZMod n) (s : ZMod q) (t : ZMod P) : Finset (ZMod P) :=
  ((labelShifts P z ×ˢ labelShifts P z) ×ˢ (shifts P s ×ˢ shifts P s)).biUnion fun r =>
    (poly r.1.1 r.1.2 r.2.1 r.2.2 t).roots.toFinset

omit [NeZero n] [NeZero q] in
theorem exceptional_card (z : ZMod n) (s : ZMod q) (t : ZMod P) :
    (exceptional z s t).card ≤ 144 := by
  unfold exceptional
  apply (card_biUnion_le_card_mul _ _ 4 (fun _ _ => root_card _ _ _ _ _)).trans
  simp only [card_product]
  have a := label_card P z
  have b := shifts_card P s
  exact Nat.mul_le_mul_right 4 (Nat.mul_le_mul (Nat.mul_le_mul a a) (Nat.mul_le_mul b b))

noncomputable def forbidden (z : ZMod n) (s : ZMod q) (t : ZMod P) : Finset (ZMod n) :=
  univ.filter fun x => (x.valMinAbs : ZMod P) ∈ exceptional z s t

omit [NeZero q] in
theorem forbidden_card (z : ZMod n) (s : ZMod q) (t : ZMod P) (hn : 2*n < P) :
    (forbidden z s t).card ≤ 144 := by
  refine (card_le_card_of_injOn (fun x : ZMod n => (x.valMinAbs : ZMod P))
    (t:=exceptional z s t) (fun x hx => (mem_filter.mp hx).2) ?_).trans (exceptional_card _ _ _)
  intro x _ y _ e
  have h : x.valMinAbs = y.valMinAbs := by
    by_contra ne
    have a := ZMod.natAbs_valMinAbs_le x
    have b := ZMod.natAbs_valMinAbs_le y
    apply small_nonzero P (w:=x.valMinAbs-y.valMinAbs) (by omega) (sub_ne_zero.mpr ne)
    rw [Int.cast_sub,sub_eq_zero]
    exact e
  simpa only [ZMod.coe_valMinAbs] using congrArg (fun u : ℤ => (u:ZMod n)) h
end Sharp
