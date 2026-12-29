import Output
open scoped BigOperators
namespace PinwheelDyadic
variable {w : ℕ}
def frame (w k : ℕ) : ℤ := (w:ℤ)*2^k

def clockGap (w k : ℕ) (j : Fin k×Fin w) : ℤ := (w:ℤ)*2^(j.1.val+1)

theorem frame_pos (hw : 0<w) (k : ℕ) : 0<frame w k := mul_pos (by exact_mod_cast hw) (pow_pos k)

theorem clockGap_pos (hw : 0<w) (k : ℕ) (j : Fin k×Fin w) : 0<clockGap w k j := mul_pos (by exact_mod_cast hw) (pow_pos (j.1.val+1))

theorem clockGap_dvd (k : ℕ) (j : Fin k×Fin w) : clockGap w k j∣frame w k := by
  obtain ⟨q,hq⟩ := pow_dvd (j.1.val+1) k (by have h:=j.1.isLt; omega)
  exact ⟨q,by unfold clockGap frame; rw [hq]; ring⟩

theorem quotient_cast (T d : ℤ) (hT : 0≤T) (hd : 0<d) (hdiv : d∣T) :
    ((T/d).toNat:ℚ)=(T:ℚ)/(d:ℚ) := by
  have hq : 0≤T/d := Int.ediv_nonneg hT (le_of_lt hd)
  rw [show ((T/d).toNat:ℚ)=((T/d:ℤ):ℚ) from by exact_mod_cast Int.toNat_of_nonneg hq]
  apply (eq_div_iff (by exact_mod_cast hd.ne')).mpr
  exact_mod_cast Int.ediv_mul_cancel hdiv

theorem clock_quota (hw : 0<w) (k : ℕ) :
    (∑ j : Fin k×Fin w,(frame w k/clockGap w k j).toNat)+w=(frame w k).toNat := by
  have hT : 0<frame w k := frame_pos hw k
  have hcast : (∑ j : Fin k×Fin w,((frame w k/clockGap w k j).toNat:ℚ))=(frame w k:ℚ)*(1-1/(2:ℚ)^k) := by
    simp_rw [quotient_cast _ _ (le_of_lt hT) (clockGap_pos hw k _) (clockGap_dvd k _)]
    have he : ∀ j : Fin k×Fin w,(frame w k:ℚ)/(clockGap w k j:ℚ)=(frame w k:ℚ)*(1/((w:ℚ)*2^(j.1.val+1))) := by intro j; simp [clockGap,div_eq_mul_inv]
    simp_rw [he,←Finset.mul_sum]
    rw [exact_clock_density w k hw]
  have heq : (∑ j : Fin k×Fin w,((frame w k/clockGap w k j).toNat:ℚ))+(w:ℚ)=((frame w k).toNat:ℚ) := by
    rw [hcast,show ((frame w k).toNat:ℚ)=(frame w k:ℚ) from by exact_mod_cast Int.toNat_of_nonneg (le_of_lt hT)]
    simp only [frame,Int.cast_mul,Int.cast_natCast,Int.cast_pow,Int.cast_ofNat]
    field_simp [pow_ne_zero _ (by decide : (2:ℚ)≠0)]
    ring
  exact_mod_cast heq
end PinwheelDyadic

#print axioms PinwheelDyadic.frame
#print axioms PinwheelDyadic.clockGap
#print axioms PinwheelDyadic.frame_pos
#print axioms PinwheelDyadic.clockGap_pos
#print axioms PinwheelDyadic.clockGap_dvd
#print axioms PinwheelDyadic.quotient_cast
#print axioms PinwheelDyadic.clock_quota
