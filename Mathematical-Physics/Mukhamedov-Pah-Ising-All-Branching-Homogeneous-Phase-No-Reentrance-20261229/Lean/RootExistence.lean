import SingleCross
import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.Topology.Order.IntermediateValue
namespace Ising
open Real Set Filter Finset
open scoped BigOperators Topology
variable {I:Type*} [DecidableEq I]

omit [DecidableEq I] in theorem D_positive_near_zero (s:Finset I) (r d:I→ℝ) (h:firstMoment s r d>0) :
    ∃ t:ℝ,0<t ∧ 0<D s r d t := by
  have ht: Tendsto (fun t:ℝ=>D s r d t / t) (𝓝[>] 0) (𝓝 (firstMoment s r d)):=by
    have hh:=(D_deriv_zero s r d).tendsto_slope_zero_right
    simpa [D_zero,div_eq_inv_mul,smul_eq_mul] using hh
  have he:∀ᶠ t:ℝ in 𝓝[>] 0,0<D s r d t/t:=ht.eventually_const_lt h
  have hp:∀ᶠ t:ℝ in 𝓝[>] 0,0<t:=self_mem_nhdsWithin
  obtain ⟨t,ht,hD⟩:=(hp.and he).exists
  exact ⟨t,ht,(div_pos_iff.mp hD).elim (fun h=>h.1) (fun h=>False.elim (not_lt_of_ge ht.le h.2))⟩

theorem exp_neg_rate (a:ℝ) (ha:a<0):
    Tendsto (fun t:ℝ=>exp (a*t)) atTop (𝓝 0):=
  Real.tendsto_exp_atBot.comp (tendsto_id.const_mul_atTop_of_neg ha)

theorem D_largest_limit (s:Finset I) (r d:I→ℝ) (i:I) (hi:i∈s) (hr:∀ j∈s,0<r j)
    (hmax:∀ j∈s,j ≠ i → r j<r i):
    Tendsto (fun t:ℝ=>D s r d t*exp (-r i*t)) atTop (𝓝 (d i/2)) := by
  let g (j:I) (t:ℝ):ℝ:=d j/2*(exp ((r j-r i)*t)-exp ((-r j-r i)*t))
  have hlim (j:I) (hj:j∈s):Tendsto (g j) atTop (𝓝 (if j=i then d i/2 else 0)) := by
    have hn: -r j-r i<0:=by linarith [hr j hj,hr i hi]
    have hneg:=exp_neg_rate (-r j-r i) hn
    by_cases he:j=i
    · subst j
      simp only [if_true,g,sub_self,zero_mul,exp_zero]
      simpa using ((tendsto_const_nhds (x:=1)).sub hneg).const_mul (d i/2)
    · simp only [if_neg he,g]
      have hpos:=exp_neg_rate (r j-r i) (sub_neg.mpr (hmax j hj he))
      simpa using (hpos.sub hneg).const_mul (d j/2)
  have hsum:=tendsto_finset_sum s hlim
  have hsum' : Tendsto (fun t:ℝ=>∑ j∈s,g j t) atTop (𝓝 (d i/2)):=by
    simpa [hi] using hsum
  apply hsum'.congr
  intro t
  unfold D
  rw [Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro j hj
  dsimp [g]
  rw [sinh_eq]
  have hA:exp ((r j-r i)*t)=exp (r j*t)*exp (-r i*t):=by rw [sub_mul,sub_eq_add_neg,Real.exp_add,neg_mul]
  have hB:exp ((-r j-r i)*t)=exp (-(r j*t))*exp (-r i*t):=by rw [sub_mul,sub_eq_add_neg,Real.exp_add,neg_mul,neg_mul]
  rw [hA,hB]
  ring

theorem D_eventually_negative (s:Finset I) (r d:I→ℝ) (i:I) (hi:i∈s) (hr:∀ j∈s,0<r j)
    (hmax:∀ j∈s,j ≠ i → r j<r i) (hd:d i<0) (T:ℝ):
    ∃ t:ℝ,T<t ∧ D s r d t<0 := by
  have hlim:=D_largest_limit s r d i hi hr hmax
  have he:∀ᶠ t:ℝ in atTop,D s r d t*exp (-r i*t)<0:=hlim.eventually_lt_const (by linarith)
  obtain ⟨t,ht,hD⟩:=((eventually_gt_atTop T).and he).exists
  exact ⟨t,ht,neg_of_mul_neg_left hD (Real.exp_nonneg _)⟩

theorem D_positive_root (s:Finset I) (r d:I→ℝ) (c:ℝ) (h:Separated s r d c)
    (i:I) (hi:i∈s) (hmax:∀ j∈s,j ≠ i → r j<r i) (hd:d i<0)
    (hD:0<firstMoment s r d):
    ∃! t:ℝ,0<t ∧ D s r d t=0 := by
  obtain ⟨t1,ht1,h1⟩:=D_positive_near_zero s r d hD
  obtain ⟨t2,ht2,h2⟩:=D_eventually_negative s r d i hi h.2.1 hmax hd t1
  have hc:Continuous (D s r d):=by
    apply continuous_iff_continuousAt.mpr
    intro x; exact (D_deriv s r d x).continuousAt
  have hm:0∈(D s r d) '' Icc t1 t2 :=
    (intermediate_value_Icc' ht2.le hc.continuousOn) ⟨h2.le,h1.le⟩
  obtain ⟨t,ht,hz⟩:=hm
  refine ⟨t,⟨ht1.trans_le ht.1,hz⟩,?_⟩
  intro u hu
  exact D_unique_positive_zero s r d c h u t hu.1 (ht1.trans_le ht.1) hu.2 hz

end Ising

#print axioms Ising.D_positive_near_zero
#print axioms Ising.exp_neg_rate
#print axioms Ising.D_largest_limit
#print axioms Ising.D_eventually_negative
#print axioms Ising.D_positive_root
