import Lines
import Mathlib.Data.ZMod.ValMinAbs

/-! Doubling the base coordinate, and the two exceptional kinds of residues. -/
namespace Parity
open Finset Transfer

noncomputable def dbl (w : ℕ) : ZMod w →+ ZMod (2*w) :=
  ZMod.lift w ⟨(2 : ℕ) • Int.castAddHom (ZMod (2*w)), by
    simp only [AddMonoidHom.smul_apply,Int.coe_castAddHom,nsmul_eq_mul,Int.cast_natCast]
    rw [← Nat.cast_mul, CharP.cast_eq_zero (ZMod (2*w)) (2*w)]⟩

theorem dbl_int (w : ℕ) (i : ℤ) : dbl w ↑i = 2*(i : ZMod (2*w)) := by
  unfold dbl
  rw [ZMod.lift_coe]
  simp [nsmul_eq_mul]

theorem parity_cases {w : ℕ} (z : ZMod (2*w)) :
    (∃ x, z = dbl w x) ∨ ∃ x, z = dbl w x + 1 := by
  obtain ⟨i,rfl⟩ := ZMod.intCast_surjective z
  have t := Int.emod_add_mul_ediv i 2
  by_cases h : i%2=0
  · left
    refine ⟨↑(i/2),?_⟩
    rw [dbl_int,← Int.cast_ofNat (R := ZMod (2*w)) (n:=2),← Int.cast_mul]
    exact congrArg Int.cast (by omega : i=2*(i/2))
  · right
    refine ⟨↑(i/2),?_⟩
    rw [dbl_int]
    have := congrArg (fun v : ℤ => (v : ZMod (2*w))) (show i=2*(i/2)+1 by omega)
    push_cast at this
    exact this

abbrev Space (w q R r U : ℕ) :=
  ZMod (2*w) × ZMod q × ZMod R × ZMod r × ZMod U

variable {w q R r U p : ℕ} [NeZero w] [NeZero q] [NeZero R] [NeZero r] [NeZero U]

-- The odd summands vary freely in the first and third coordinates
-- and contain precisely the multiples of p in the last coordinate.
omit [NeZero q] [NeZero r] in
theorem odd_set (p h : ℕ) (he : U=p*h) :
    ∃ X : Finset (Space w q R r U), X.card ≤ w*R*h ∧
      (∀ x ∈ X, -x ∈ X) ∧
      ∀ (a : ZMod w) (b : ZMod R) (c : ZMod U),
        ZMod.castHom (show p ∣ U from ⟨h,he⟩) (ZMod p) c = 0 →
        (dbl w a + 1,0,b,0,c) ∈ X := by
  let j := ZMod.castHom (show p ∣ U from ⟨h,he⟩) (ZMod p)
  let F (s : ZMod w × ZMod R × ℕ) : Space w q R r U :=
    (dbl w s.1+1,0,s.2.1,0,↑(p*s.2.2))
  let X := ((univ : Finset (ZMod w)) ×ˢ ((univ : Finset (ZMod R)) ×ˢ range h)).image F
  have incl (a : ZMod w) (b : ZMod R) (c : ZMod U) (hc : j c = 0) :
      (dbl w a+1,0,b,0,c) ∈ X := by
    have hd : p ∣ c.val := by
      apply (ZMod.natCast_eq_zero_iff _ _).mp
      rw [← map_natCast j,ZMod.natCast_zmod_val,hc]
    obtain ⟨k,hk⟩ := hd
    have hl := c.val_lt
    rw [hk,he] at hl
    have lt := Nat.lt_of_mul_lt_mul_left hl
    refine mem_image.mpr ⟨(a,b,k),by simp [lt],?_⟩
    simp only [F,← hk,ZMod.natCast_zmod_val]
  refine ⟨X,card_image_le.trans (by simp [ZMod.card,mul_assoc]),?_,incl⟩
  intro x hx
  obtain ⟨⟨a,b,k⟩,_,rfl⟩ := mem_image.mp hx
  have he' : -(dbl w a+1) = dbl w (-a-1)+1 := by
    have hi := dbl_int w 1
    norm_num at hi
    rw [map_sub,map_neg,hi]
    ring
  change (-(dbl w a+1),-(0:ZMod q),-b,-(0:ZMod r),-(↑(p*k):ZMod U)) ∈ X
  rw [he',neg_zero,neg_zero]
  apply incl
  simp

def bad (p r : ℕ) [NeZero r] : Finset (ZMod r) :=
  let B := (range (r/p+1)).image (fun i => (↑(p*i) : ZMod r))
  B ∪ B.image Neg.neg

theorem bad_card (p r : ℕ) [NeZero r] : (bad p r).card ≤ 2*(r/p+1) := by
  unfold bad
  dsimp only
  apply (card_union_le _ _).trans
  rw [two_mul]
  exact Nat.add_le_add (card_image_le.trans (card_range _).le)
    (card_image_le.trans (card_image_le.trans (card_range _).le))

theorem bad_neg (p : ℕ) (v : ZMod r) (hv : v ∉ bad p r) : -v ∉ bad p r := by
  intro h
  apply hv
  rcases mem_union.mp h with g|g
  · exact mem_union.mpr (.inr (by simpa using mem_image_of_mem Neg.neg g))
  obtain ⟨a,ha,e⟩ := mem_image.mp g
  exact mem_union.mpr (.inl ((neg_injective e) ▸ ha))

theorem not_bad (hp : 0<p) (v : ZMod r) (hv : v ∉ bad p r) :
    (v.valMinAbs : ZMod p) ≠ 0 := by
  intro h
  obtain ⟨k,hk⟩ := Int.natCast_dvd.mp ((ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp h)
  have hl := ZMod.natAbs_valMinAbs_le v
  have hle : k ≤ r/p := (Nat.le_div_iff_mul_le hp).mpr (by rw [mul_comm,← hk];omega)
  let B := (range (r/p+1)).image (fun i => (↑(p*i) : ZMod r))
  have t : (↑(v.valMinAbs.natAbs) : ZMod r) ∈ B :=
    mem_image.mpr ⟨k,mem_range.mpr (by omega),by rw [hk]⟩
  apply hv
  rw [← Int.cast_natCast (R:=ZMod r),Int.natCast_natAbs] at t
  rcases le_total 0 v.valMinAbs with g|g
  · rw [abs_of_nonneg g,ZMod.coe_valMinAbs] at t
    exact mem_union.mpr (.inl t)
  · rw [abs_of_nonpos g,Int.cast_neg,ZMod.coe_valMinAbs] at t
    exact mem_union.mpr (.inr (mem_image.mpr ⟨_,t,neg_neg v⟩))
end Parity
