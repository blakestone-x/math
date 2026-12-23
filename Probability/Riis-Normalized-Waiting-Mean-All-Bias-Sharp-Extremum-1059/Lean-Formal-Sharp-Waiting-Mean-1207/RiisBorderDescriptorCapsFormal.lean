import RiisBorderPeriodsFormal
namespace RiisBorderPeriods
open RiisUnequal RiisProfile RiisBorderGeometry RiisBorderCounts
open Finset

theorem least_period_exists (w : Bits) (n : Nat) (hn : 0<n) :
    ∃ d, leastPeriod w n d := by
  classical
  have H : ∃ d,0<d ∧ period w n d := ⟨n,hn,⟨le_rfl,fun i hi=>False.elim (by omega)⟩⟩
  exact ⟨Nat.find H,(Nat.find_spec H).1,(Nat.find_spec H).2,fun p hp hper=>Nat.find_min' H ⟨hp,hper⟩⟩

theorem all_proper_disjoint (w : Bits) (n d j : Nat) (hd : leastPeriod w n d)
    (hdis : n ≤ 2*d) (hj : j<n) (hb : border w n j) :
    2*j≤n ∧ 2*ones w j≤ones w n ∧ 2*(j-ones w j)≤n-ones w n := by
  have H := hd.2.2 (n-j) (by omega) ((border_iff_period w n j hj.le).mp hb)
  exact ⟨by omega,disjoint_border_counts w n j (by omega) hb⟩

theorem remainder_counts (w : Bits) (n d : Nat) (hd : period w n d) (hpos : 0<d) :
    ones w (n%d)≤ones w d ∧ (n%d)-ones w (n%d)≤d-ones w d := by
  exact ⟨ones_mono w (Nat.mod_lt n hpos).le,zeros_mono w (Nat.mod_lt n hpos).le⟩

theorem overlap_period_counts (w : Bits) (n d : Nat) (hd : leastPeriod w n d)
    (hover : 2*d<n) (hmixed1 : 0<ones w n) (hmixed0 : 0<n-ones w n) :
    0<ones w d ∧ 0<d-ones w d ∧
    2*ones w d≤ones w n ∧ 2*(d-ones w d)≤n-ones w n := by
  have H := period_full_count w n d hd.2.1
  have Hrem := remainder_counts w n d hd.2.1 hd.1
  have Hlen : (n/d)*d+n%d=n := by simpa [Nat.mul_comm] using Nat.div_add_mod n d
  have H2 : 2≤n/d := (Nat.le_div_iff_mul_le hd.1).2 (by omega)
  have H3 := ones_le w d
  have H4 := ones_le w (n%d)
  have H5 : (n/d)*(d-ones w d)=(n/d)*d-(n/d)*ones w d := Nat.mul_sub_left_distrib _ _ _
  have H6 : n-ones w n=(n/d)*(d-ones w d)+(n%d-ones w (n%d)) := by
    have Hp : (n/d)*ones w d≤(n/d)*d := Nat.mul_le_mul_left _ H3
    omega
  refine ⟨?_,?_,?_,?_⟩
  · by_contra! h; have E : ones w d=0 := by omega
    rw [E,mul_zero,zero_add] at H
    omega
  · by_contra! h; have E : d-ones w d=0 := by omega
    rw [E,mul_zero,zero_add] at H6
    omega
  · have K := Nat.mul_le_mul_right (ones w d) H2
    omega
  · have K := Nat.mul_le_mul_right (d-ones w d) H2
    omega


theorem complement_ones (w : Bits) (t : Nat) :
    ones (fun i=> !(w i)) t=t-ones w t := by
  induction t with
  | zero => simp [ones]
  | succ t ih =>
    have H := ones_le w t
    unfold ones at ih H ⊢
    rw [sum_range_succ,sum_range_succ,ih]
    cases h : w t <;> simp only [h,Bool.not_true,Bool.not_false,Bool.false_eq_true,if_true,if_false] <;> omega

theorem short_border_caps (w : Bits) (n d j : Nat) (hd : leastPeriod w n d)
    (hover : 2*d<n) (hj : j<d) (hb : border w n j)
    (hmixed1 : 0<ones w n) (hmixed0 : 0<n-ones w n) :
    ones w j ≤ min (ones w d) (ones w (n%d)+ones w d-1) ∧
    j-ones w j ≤ min (d-ones w d) ((n%d-ones w (n%d))+(d-ones w d)-1) := by
  have Hmix := overlap_period_counts w n d hd hover hmixed1 hmixed0
  have H1 := ones_mono w hj.le
  have H2 := zeros_mono w hj.le
  have Hq : 1≤n/d := (Nat.le_div_iff_mul_le hd.1).2 (by omega)
  have Hlen : (n/d)*d+n%d=n := by simpa [Nat.mul_comm] using Nat.div_add_mod n d
  have Hmul : (n/d-1)*d+d=(n/d)*d := by
    have E := congrArg (fun x:Nat=>x*d) (Nat.sub_add_cancel Hq)
    simpa [Nat.add_mul] using E
  have HK : border w n (d+n%d) := (border_iff_period w n (d+n%d) (by omega)).2 (by
    rw [show n-(d+n%d)=(n/d-1)*d by omega]
    exact period_multiple w n d hd.2.1 _ (by omega))
  have HB := borderNested w n j (d+n%d) (by omega) hb HK
  have Hcnt := ones_period_prefix w n d hd.2.1 1 (n%d) (by omega)
  simp only [one_mul] at Hcnt
  have Hld := ones_le w d
  have Hlr := ones_le w (n%d)
  constructor
  · apply le_min H1
    by_cases hpos : 0<ones w j
    · have Hstrict := proper_border_positive_strict w (show j< d+n%d by omega) HB hpos
      omega
    · omega
  · apply le_min H2
    have HC : border (fun i=> !(w i)) (d+n%d) j := ⟨HB.1,fun i hi=>congrArg (!·) (HB.2 i hi)⟩
    by_cases hpos : 0<j-ones w j
    · have Hstrict := proper_border_positive_strict (fun i=> !(w i)) (show j< d+n%d by omega) HC (by rw [complement_ones]; exact hpos)
      rw [complement_ones,complement_ones] at Hstrict
      omega
    · omega

end RiisBorderPeriods
#print axioms RiisBorderPeriods.short_border_caps
#print axioms RiisBorderPeriods.all_proper_disjoint

