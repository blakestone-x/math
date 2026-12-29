import Density
namespace PinwheelDyadic
variable {I : Type*} {w : ℕ} [NeZero w]

theorem block_shift (n a : ℤ) : block w (n+a*w)=block w n+a := by
  have h : (w:ℤ)≠0 := by exact_mod_cast NeZero.ne w
  exact Int.add_mul_ediv_right _ _ h

theorem offset_shift (n a : ℤ) : offset (w:=w) (n+a*w)=offset n := by
  apply Fin.ext
  change ((n+a*w)%(w:ℤ)).toNat=(n%(w:ℤ)).toNat
  rw [Int.add_mul_emod_self_right]

theorem clock_shift (z : ℤ) (h k : ℕ) (hk : h<k) (a : ℤ) : clockAt (z+a*(2:ℤ)^k) h ↔ clockAt z h := by
  obtain ⟨q,hq⟩ := pow_dvd (h+1) k (by omega)
  unfold clockAt
  rw [hq,show z+a*((2:ℤ)^(h+1)*q)=z+(a*q)*(2:ℤ)^(h+1) from by ring,Int.add_mul_emod_self_right]

theorem payload_shift (z a : ℤ) (k : ℕ) : (2:ℤ)^k∣z+a*2^k ↔ (2:ℤ)^k∣z := by
  constructor
  · intro h
    exact (show (2:ℤ)^k∣z+a*2^k-a*2^k from dvd_sub h (dvd_mul_left _ _)) |> fun hh=>by simpa using hh
  · intro h; exact dvd_add h (dvd_mul_left _ _)

theorem placement_periodic (k : ℕ) (sched : ℤ→Fin w→I) (L : ℤ) (hperiod : ∀ t r,sched (t+L) r=sched t r) (n : ℤ) :
    placement k sched (n+L*2^k*w)=placement k sched n := by
  classical
  have hshift : block w (n+L*2^k*w)=block w n+L*2^k := block_shift n _
  have hofs : offset (w:=w) (n+L*2^k*w)=offset n := offset_shift n _
  by_cases h : (2:ℤ)^k∣block w n
  · have h' : (2:ℤ)^k∣block w (n+L*2^k*w) := by rw [hshift,payload_shift]; exact h
    unfold placement
    rw [dif_pos h',dif_pos h,hshift,hofs,Int.add_mul_ediv_right _ _ (ne_of_gt (pow_pos k)),hperiod]
  · have h' : ¬(2:ℤ)^k∣block w (n+L*2^k*w) := by rw [hshift,payload_shift]; exact h
    unfold placement
    rw [dif_neg h',dif_neg h,hofs]
    congr 2
    apply Fin.ext
    let j := (clockLevel (block w (n+L*2^k*w)) k h').val
    let q := (clockLevel (block w n) k h).val
    have hj : clockAt (block w n) j := by
      have he := clockLevel_spec _ _ h'
      change clockAt (block w (n+L*2^k*w)) j at he
      rw [hshift] at he
      exact (clock_shift _ _ _ (clockLevel (block w (n+L*2^k*w)) k h').isLt L).mp he
    have hq : clockAt (block w n) q := clockLevel_spec _ _ h
    by_contra he
    rcases lt_or_gt_of_ne he with hlt|hlt
    · exact clockAt_disjoint hlt hj hq
    · exact clockAt_disjoint hlt hq hj

theorem minGap_positive (k : ℕ) (b δ : I→ℤ) (hb : ∀ i,1≤b i) (hδ : ∀ i,2*δ i<(w:ℤ)*2^k) (j : I⊕(Fin k×Fin w)) :
    0<minGap (w:=w) k b δ j := by
  have hw : 0<(w:ℤ) := by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne w)
  have hT : 0<(w:ℤ)*2^k := mul_pos hw (pow_pos k)
  cases j with
  | inl i =>
    change 0<(w:ℤ)*2^k*b i-δ i
    have hh := mul_le_mul_of_nonneg_left (hb i) (le_of_lt hT)
    linarith [hδ i]
  | inr j => exact mul_pos hw (pow_pos (j.1.val+1))
end PinwheelDyadic

#print axioms PinwheelDyadic.block_shift
#print axioms PinwheelDyadic.offset_shift
#print axioms PinwheelDyadic.clock_shift
#print axioms PinwheelDyadic.payload_shift
#print axioms PinwheelDyadic.placement_periodic
#print axioms PinwheelDyadic.minGap_positive
