import Mathlib.Tactic.LinearCombination
import Mathlib.Data.Int.Interval
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
namespace PinwheelDyadic

def clockAt (z : ℤ) (h : ℕ) : Prop := z%(2:ℤ)^(h+1)=(2:ℤ)^h

theorem pow_pos (h : ℕ) : 0<(2:ℤ)^h := by positivity

theorem pow_dvd (h k : ℕ) (hk : h≤k) : (2:ℤ)^h∣(2:ℤ)^k := ⟨2^(k-h),by rw [←pow_add]; congr 1; omega⟩

theorem clockAt_iff (z : ℤ) (h : ℕ) : clockAt z h ↔ (2:ℤ)^h∣z ∧ ¬(2:ℤ)^(h+1)∣z := by
  unfold clockAt
  let p := (2:ℤ)^h
  have hp : 0<p := pow_pos h
  change z%(2:ℤ)^(h+1)=p ↔ p∣z ∧ ¬(2:ℤ)^(h+1)∣z
  rw [pow_succ]
  change z%(p*2)=p ↔ p∣z ∧ ¬p*2∣z
  constructor
  · intro he
    have hz := Int.emod_add_mul_ediv z (p*2)
    rw [he] at hz
    refine ⟨⟨1+2*(z/(p*2)),by nlinarith⟩,?_⟩
    intro hd
    have hzero := Int.emod_eq_zero_of_dvd hd
    linarith
  · rintro ⟨⟨a,ha⟩,hnd⟩
    have hdiv : a%2=1 := by
      have h0 : a%2≠0 := fun e=>hnd ⟨a/2,by have hh:=Int.emod_add_mul_ediv a 2; rw [e,zero_add] at hh; nlinarith⟩
      omega
    have ha' : a=1+2*(a/2) := by have hh:=Int.emod_add_mul_ediv a 2; omega
    have hz : z=p+(a/2)*(p*2) := by linear_combination ha+p*ha'
    rw [hz,Int.add_mul_emod_self_right,Int.emod_eq_of_lt (le_of_lt hp) (by omega)]

theorem clockAt_disjoint {z : ℤ} {h k : ℕ} (hk : h<k) (hh : clockAt z h) (hkk : clockAt z k) : False := by
  exact ((clockAt_iff z h).mp hh).2 ((pow_dvd (h+1) k (by omega)).trans ((clockAt_iff z k).mp hkk).1)

theorem dyadic_partition (z : ℤ) (k : ℕ) : (2:ℤ)^k∣z ∨ ∃ h<k,clockAt z h := by
  induction k with
  | zero => simp
  | succ k ih =>
    rcases ih with hd|⟨h,hk,hh⟩
    · by_cases he : (2:ℤ)^(k+1)∣z
      · exact Or.inl he
      · exact Or.inr ⟨k,by omega,(clockAt_iff z k).mpr ⟨hd,he⟩⟩
    · exact Or.inr ⟨h,by omega,hh⟩

theorem dyadic_unique (z : ℤ) (k : ℕ) (hn : ¬(2:ℤ)^k∣z) : ∃! h : ℕ,h<k ∧ clockAt z h := by
  obtain hd|⟨h,hk,hh⟩ := dyadic_partition z k
  · exact (hn hd).elim
  · refine ⟨h,⟨hk,hh⟩,?_⟩
    intro j hj
    by_contra hne
    rcases lt_or_gt_of_ne hne with he|he
    · exact clockAt_disjoint he hj.2 hh
    · exact clockAt_disjoint he hh hj.2

theorem clockAt_not_payload {z : ℤ} {h k : ℕ} (hk : h<k) (hh : clockAt z h) : ¬(2:ℤ)^k∣z := by
  exact fun hd=>((clockAt_iff z h).mp hh).2 ((pow_dvd (h+1) k (by omega)).trans hd)

theorem same_clock_multiple {z z' : ℤ} {h : ℕ} (hz : clockAt z h) (hz' : clockAt z' h) : (2:ℤ)^(h+1)∣z'-z := by
  apply Int.dvd_of_emod_eq_zero
  unfold clockAt at hz hz'
  rw [Int.sub_emod,hz,hz',sub_self,Int.zero_emod]

theorem same_clock_gap {z z' : ℤ} {h : ℕ} (hz : clockAt z h) (hz' : clockAt z' h) (hlt : z<z') : (2:ℤ)^(h+1)≤z'-z := by
  obtain ⟨a,ha⟩ := same_clock_multiple hz hz'
  have hp := pow_pos (h+1)
  have ha0 : 0<a := by
    by_contra! h; have hh:=mul_nonpos_of_nonneg_of_nonpos (le_of_lt hp) h; omega
  have hm := mul_le_mul_of_nonneg_left (show 1≤a by omega) (le_of_lt hp)
  nlinarith
end PinwheelDyadic

#print axioms PinwheelDyadic.clockAt
#print axioms PinwheelDyadic.pow_pos
#print axioms PinwheelDyadic.pow_dvd
#print axioms PinwheelDyadic.clockAt_iff
#print axioms PinwheelDyadic.clockAt_disjoint
#print axioms PinwheelDyadic.dyadic_partition
#print axioms PinwheelDyadic.dyadic_unique
#print axioms PinwheelDyadic.clockAt_not_payload
#print axioms PinwheelDyadic.same_clock_multiple
#print axioms PinwheelDyadic.same_clock_gap
