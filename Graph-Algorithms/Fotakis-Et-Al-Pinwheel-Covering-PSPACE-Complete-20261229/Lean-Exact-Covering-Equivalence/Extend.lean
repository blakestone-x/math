import Combined
import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.Data.Fintype.Pi
open scoped BigOperators
namespace PinwheelDaily
open PinwheelGap
variable {I : Type*} [Fintype I] {w : ℕ}

def lastDay (p b t : ℤ) : ℤ := t-1-(t-1-p)%b

theorem last_bounds (p b t : ℤ) (hb : 0<b) : t-b≤lastDay p b t ∧ lastDay p b t<t := by
  unfold lastDay
  have h1 := Int.emod_nonneg (t-1-p) (ne_of_gt hb)
  have h2 := Int.emod_lt_of_pos (t-1-p) hb
  omega

theorem last_due (p b t : ℤ) : Pinwheel.due p b (lastDay p b t) := by
  unfold Pinwheel.due lastDay
  rw [show t-1-(t-1-p)%b-p=(t-1-p)-(t-1-p)%b from by ring,Int.sub_emod,Int.emod_emod,sub_self,Int.zero_emod]

theorem last_unique (p b t u : ℤ) (hb : 0<b) (h : Pinwheel.due p b u) (hlo : t-b≤u) (hhi : u<t) : u=lastDay p b t := by
  obtain ⟨hlo',hhi'⟩ := last_bounds p b t hb
  have hd := last_due p b t
  unfold Pinwheel.due at h hd
  have he : (u-lastDay p b t)%b=0 := by
    rw [show u-lastDay p b t=(u-p)-(lastDay p b t-p) from by ring,Int.sub_emod,h,hd,sub_self,Int.zero_emod]
  obtain ⟨q,hq⟩ := Int.dvd_of_emod_eq_zero he
  by_contra hn
  rcases lt_or_gt_of_ne hn with hlt|hlt
  · have hqneg : q≤-1 := by
      by_contra! hh
      have hm := mul_nonneg (le_of_lt hb) (show 0≤q by omega)
      omega
    have hm := mul_le_mul_of_nonneg_left hqneg (le_of_lt hb)
    omega
  · have hqpos : 1≤q := by
      by_contra! hh
      have hm := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hb) (show q≤0 by omega)
      omega
    have hm := mul_le_mul_of_nonneg_left hqpos (le_of_lt hb)
    omega

theorem last_shift (p b t L a : ℤ) (hdiv : b∣L) : lastDay p b (t+a*L)=lastDay p b t+a*L := by
  obtain ⟨q,hq⟩ := hdiv
  unfold lastDay
  rw [show t+a*L-1-p=t-1-p+a*L from by ring,hq,show t-1-p+a*(b*q)=t-1-p+(a*q)*b from by ring,Int.add_mul_emod_self_right]
  ring

-- Canonical residue representative of the repeated interval [a,a+H).
def repeatDay (a H u : ℤ) : ℤ := a+(u-a)%H

theorem repeat_bounds (a H u : ℤ) (hH : 0<H) : a≤repeatDay a H u ∧ repeatDay a H u<a+H := by
  unfold repeatDay
  have h1 := Int.emod_nonneg (u-a) (ne_of_gt hH)
  have h2 := Int.emod_lt_of_pos (u-a) hH
  omega

theorem repeat_repr (a H u : ℤ) : u=repeatDay a H u+((u-a)/H)*H := by
  unfold repeatDay
  have hh := Int.emod_add_mul_ediv (u-a) H
  nlinarith

theorem repeat_shift (a H u q : ℤ) : repeatDay a H (u+q*H)=repeatDay a H u := by
  unfold repeatDay
  rw [show u+q*H-a=u-a+q*H from by ring,Int.add_mul_emod_self_right]

theorem repeat_identity (a H u : ℤ) (hlo : a≤u) (hhi : u<a+H) : repeatDay a H u=u := by
  unfold repeatDay
  rw [Int.emod_eq_of_lt (by omega) (by omega)]; ring

theorem repeat_forward (a H u b : ℤ) (hH : 0<H) (hb : 0<b) (hbH : b≤H) :
    repeatDay a H (u+b)=repeatDay a H u+b ∨ repeatDay a H (u+b)=repeatDay a H u+b-H := by
  let r:=repeatDay a H u
  have h := repeat_repr a H u
  have hbound := repeat_bounds a H u hH
  have hh : repeatDay a H (u+b)=repeatDay a H (r+b) := by rw [h,show r+(u-a)/H*H+b=r+b+(u-a)/H*H from by ring,repeat_shift]
  rw [hh]
  by_cases hlt : r+b<a+H
  · exact Or.inl (repeat_identity _ _ _ (by omega) hlt)
  · right
    have he : r+b=(r+b-H)+1*H := by ring
    nth_rw 1 [he]
    rw [repeat_shift,repeat_identity _ _ _ (by omega) (by omega)]

theorem repeat_preserves_due (p b a H u : ℤ) (hdiv : b∣H) : Pinwheel.due p b (repeatDay a H u) ↔ Pinwheel.due p b u := by
  have h := repeat_repr a H u
  nth_rw 2 [h]
  exact (due_shift p b H (repeatDay a H u) ((u-a)/H) hdiv).symm

-- The exact finite source extension lemma as an infinite phase/rank relation.
def PerpetualProfile (b δ : I→ℕ) (p : I→ℤ) (R : ℤ→I→Fin w→Prop) : Prop :=
  (∀ t i,Pinwheel.due (p i) (b i:ℤ) t ↔ ∃ r,R t i r) ∧
  (∀ (t : ℤ) (i : I) (r q : Fin w), R t i r → R t i q → r = q) ∧
  (∀ t i j r,R t i r→R t j r→i=j) ∧
  (∀ t i r q,R t i r→R (t+b i) i q→(w:ℤ)-q.val-((w:ℤ)-r.val)≤δ i)
end PinwheelDaily

#print axioms PinwheelDaily.lastDay
#print axioms PinwheelDaily.last_bounds
#print axioms PinwheelDaily.last_due
#print axioms PinwheelDaily.last_unique
#print axioms PinwheelDaily.last_shift
#print axioms PinwheelDaily.repeatDay
#print axioms PinwheelDaily.repeat_bounds
#print axioms PinwheelDaily.repeat_repr
#print axioms PinwheelDaily.repeat_shift
#print axioms PinwheelDaily.repeat_identity
#print axioms PinwheelDaily.repeat_forward
#print axioms PinwheelDaily.repeat_preserves_due
#print axioms PinwheelDaily.PerpetualProfile
