import Deficit
namespace Conformal
open Set Finset Filter
open scoped BigOperators Topology
variable {I:Type*}

noncomputable def twoValue (d a b t:ℝ):ℝ:=if t<a then 1 else if t<b then d else 0

noncomputable def twoLayer (d a b:ℝ) (hd:0<d) (hd1:d<1) (ha:0<a) (hab:a<b) (hb:b<1):LossPath where
  loss:=twoValue d a b
  bounds:=by
    intro t ht
    unfold twoValue
    split
    · norm_num
    · split
      · exact ⟨hd.le,hd1.le⟩
      · norm_num
  mono:=by
    intro u hu v hv huv
    unfold twoValue
    by_cases hau:u<a
    · rw [if_pos hau]
      split
      · norm_num
      · split <;> linarith
    · have hav:¬v<a:=by linarith
      rw [if_neg hau,if_neg hav]
      by_cases hbu:u<b
      · rw [if_pos hbu]
        split <;> linarith
      · have hbv:¬v<b:=by linarith
        rw [if_neg hbu,if_neg hbv]
  right:=by
    intro t ht
    by_cases hta:t<a
    · have he:∀ᶠ u:ℝ in 𝓝[Ici t] t,twoValue d a b u=1:=by
        filter_upwards [mem_nhdsWithin_of_mem_nhds (Iio_mem_nhds hta)] with u hu
        exact if_pos hu
      exact continuousWithinAt_const.congr_of_eventuallyEq he (if_pos hta)
    · by_cases htb:t<b
      · have he:∀ᶠ u:ℝ in 𝓝[Ici t] t,twoValue d a b u=d:=by
          filter_upwards [self_mem_nhdsWithin,mem_nhdsWithin_of_mem_nhds (Iio_mem_nhds htb)] with u hu huv
          have hu':¬u<a:=by have hh:t≤u:=hu; linarith
          have huv':u<b:=huv
          simp [twoValue,hu',huv']
        exact continuousWithinAt_const.congr_of_eventuallyEq he (by simp [twoValue,hta,htb])
      · have he:∀ᶠ u:ℝ in 𝓝[Ici t] t,twoValue d a b u=0:=by
          filter_upwards [self_mem_nhdsWithin] with u hu
          have hu':¬u<a:=by have hh:t≤u:=hu; linarith
          have hu'':¬u<b:=by have hh:t≤u:=hu; linarith
          simp [twoValue,hu',hu'']
        exact continuousWithinAt_const.congr_of_eventuallyEq he (by simp [twoValue,hta,htb])
  endpoint:=by simp [twoValue,show ¬(1:ℝ)<a by linarith,show ¬(1:ℝ)<b by linarith]

theorem two_before_first (d a b:ℝ) (hd:0<d) (hd1:d<1) (ha:0<a) (hab:a<b) (hb:b<1)
    (t:ℝ) (ht:t<a): (twoLayer d a b hd hd1 ha hab hb).loss t=1:=by simp [twoLayer,twoValue,ht]
theorem two_middle (d a b:ℝ) (hd:0<d) (hd1:d<1) (ha:0<a) (hab:a<b) (hb:b<1)
    (t:ℝ) (ht:a≤t) (ht':t<b): (twoLayer d a b hd hd1 ha hab hb).loss t=d:=by
  simp [twoLayer,twoValue,not_lt.mpr ht,ht']
theorem two_after_second (d a b:ℝ) (hd:0<d) (hd1:d<1) (ha:0<a) (hab:a<b) (hb:b<1)
    (t:ℝ) (ht:b≤t): (twoLayer d a b hd hd1 ha hab hb).loss t=0:=by
  simp [twoLayer,twoValue,show ¬t<a by linarith,not_lt.mpr ht]
theorem two_before_second_lower (d a b:ℝ) (hd:0<d) (hd1:d<1) (ha:0<a) (hab:a<b) (hb:b<1)
    (t:ℝ) (ht:t<b):d≤(twoLayer d a b hd hd1 ha hab hb).loss t:=by
  by_cases h:t<a
  · rw [two_before_first d a b hd hd1 ha hab hb t h]; exact hd1.le
  · rw [two_middle d a b hd hd1 ha hab hb t (le_of_not_gt h) ht]

noncomputable def sampleTwo (d:ℝ) (a b:I→ℝ) (hd:0<d) (hd1:d<1)
    (ha:∀ i,0<a i) (hab:∀ i,a i<b i) (hb:∀ i,b i<1):I→LossPath:=
  fun i=>twoLayer d (a i) (b i) hd hd1 (ha i) (hab i) (hb i)

variable [DecidableEq I]
omit [DecidableEq I] in theorem single_two_threshold (d:ℝ) (a b:I→ℝ) (hd:0<d) (hd1:d<1)
    (ha:∀ i,0<a i) (hab:∀ i,a i<b i) (hb:∀ i,b i<1) (i:I):
    threshold (sampleTwo d a b hd hd1 ha hab hb) {i} d=a i:=by
  let L:=sampleTwo d a b hd hd1 ha hab hb
  have hle:threshold L {i} d≤a i:=by
    apply threshold_le L {i} d (a i) ⟨(ha i).le,by linarith [hab i,hb i]⟩
    rw [singleton_loss]
    exact (two_middle d (a i) (b i) hd hd1 (ha i) (hab i) (hb i) (a i) le_rfl (hab i)).le
  have hge:a i≤threshold L {i} d:=by
    by_contra h
    have ht:threshold L {i} d<a i:=by linarith
    have hv:=threshold_value L {i} d hd.le
    rw [singleton_loss] at hv
    change (twoLayer d (a i) (b i) hd hd1 (ha i) (hab i) (hb i)).loss (threshold L {i} d)≤d at hv
    rw [two_before_first d (a i) (b i) hd hd1 (ha i) (hab i) (hb i) _ ht] at hv 
    -- The value at a threshold before the first jump is one.
    linarith
  exact le_antisymm hle hge

end Conformal

#print axioms Conformal.two_before_first
#print axioms Conformal.two_middle
#print axioms Conformal.two_after_second
#print axioms Conformal.two_before_second_lower
#print axioms Conformal.single_two_threshold
