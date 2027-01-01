import Polynomial
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Analysis.Calculus.Deriv.MeanValue
namespace SignedEntropy
open Set Filter
open scoped BigOperators Topology
variable {X J I L:Type*} [NormedAddCommGroup X] [NormedSpace ℝ X] [FiniteDimensional ℝ X]
variable [Fintype J] [Fintype I] [Fintype L]

theorem value_continuous (g:Aff X):Continuous (value g) :=
  g.1.continuous_of_finiteDimensional.add continuous_const

theorem objective_continuous (a:J→ℝ) (p:J→I→Aff X) (b:L→Aff X) (α:L→ℝ) :
    Continuous (objective a p b α) := by
  unfold objective entropy
  exact (continuous_finset_sum _ (fun j _=>continuous_const.mul
      (continuous_finset_sum _ (fun i _=>Real.continuous_mul_log.comp (value_continuous (p j i)))).neg)).add
      (continuous_finset_sum _ (fun l _=>(value_continuous (b l)).mul continuous_const))

theorem value_curve_derivative (g:Aff X) (γ:ℝ→X) (v:X) (t:ℝ) (hγ:HasDerivAt γ v t) :
    HasDerivAt (fun s=>value g (γ s)) (g.1 v) t := by
  have H:HasFDerivAt (g.1.toContinuousLinearMap) g.1.toContinuousLinearMap (γ t):=
    ContinuousLinearMap.hasFDerivAt _
  exact (H.comp_hasDerivAt t hγ).add_const g.2

omit [Fintype I] in
theorem support_curve_derivative (S:J→Finset I) (a:J→ℝ) (p:J→I→Aff X)
    (b:L→Aff X) (α:L→ℝ) (γ:ℝ→X) (v:X) (t:ℝ)
    (hγ:HasDerivAt γ v t)
    (hpos:∀j i,i∈S j→0<value (p j i) (γ t))
    (hnorm:∀j,∑i∈S j,(p j i).1 v=0) :
    HasDerivAt (fun s:ℝ=>supportObjective S a p b α (γ s)) (tangent S a p b α (γ t) v) t := by
  have hj(j:J):HasDerivAt (fun s:ℝ=>-a j*(∑i∈S j,value (p j i) (γ s)*Real.log (value (p j i) (γ s))))
      (-a j*(∑i∈S j,(p j i).1 v*Real.log (value (p j i) (γ t)))) t := by
    have H (i:I) (hi:i∈S j) :
        HasDerivAt (fun s:ℝ=>value (p j i) (γ s)*Real.log (value (p j i) (γ s)))
          ((p j i).1 v*(Real.log (value (p j i) (γ t))+1)) t := by
      convert (Real.hasDerivAt_mul_log (hpos j i hi).ne').comp t
        (value_curve_derivative (p j i) γ v t hγ) using 1
      ring
    have HH:=(HasDerivAt.fun_sum (u:=S j) H).const_mul (-a j)
    simpa only [mul_add,mul_one,Finset.sum_add_distrib,hnorm,add_zero] using HH
  exact (HasDerivAt.fun_sum (u:=Finset.univ) (fun j _=>hj j)).add
    (HasDerivAt.fun_sum (u:=Finset.univ) (fun l _=>(value_curve_derivative (b l) γ v t hγ).mul_const (Real.log (α l))))

omit [Fintype I] in
theorem support_objective_continuous (S:J→Finset I) (a:J→ℝ) (p:J→I→Aff X)
    (b:L→Aff X) (α:L→ℝ) : Continuous (supportObjective S a p b α) := by
  unfold supportObjective
  exact (continuous_finset_sum _ (fun j _=>continuous_const.mul
      (continuous_finset_sum _ (fun i _=>Real.continuous_mul_log.comp (value_continuous (p j i)))))).add
      (continuous_finset_sum _ (fun l _=>(value_continuous (b l)).mul continuous_const))

theorem critical_curve_constant (S:J→Finset I) (a:J→ℝ) (p:J→I→Aff X)
    (b:L→Aff X) (α:L→ℝ) (γ v:ℝ→X) (s t:ℝ) (hst:s<t)
    (hc:ContinuousOn γ (Icc s t))
    (hd:∀u∈Ioo s t,HasDerivAt γ (v u) u)
    (hzero:∀u∈Icc s t,∀j i,i∉S j→value (p j i) (γ u)=0)
    (hpos:∀u∈Ioo s t,∀j i,i∈S j→0<value (p j i) (γ u))
    (hnorm:∀u∈Ioo s t,∀j,∑i∈S j,(p j i).1 (v u)=0)
    (hcrit:∀u∈Ioo s t,tangent S a p b α (γ u) (v u)=0) :
    objective a p b α (γ s)=objective a p b α (γ t) := by
  let F:=fun u=>supportObjective S a p b α (γ u)
  have hF:ContinuousOn F (Icc s t):=(support_objective_continuous S a p b α).comp_continuousOn hc
  have hD (u:ℝ) (hu:u∈Ioo s t):HasDerivAt F 0 u:=by
    have H:=support_curve_derivative S a p b α γ (v u) u (hd u hu) (hpos u hu) (hnorm u hu)
    rwa [hcrit u hu] at H
  obtain ⟨u,hu,H⟩:=exists_hasDerivAt_eq_slope F (fun _=>0) hst hF hD
  have HE:F t-F s=0:=(div_eq_zero_iff.mp H.symm).resolve_right (sub_ne_zero.mpr hst.ne')
  rw [objective_eq_support S a p b α (γ s) (hzero s ⟨le_rfl,hst.le⟩),
      objective_eq_support S a p b α (γ t) (hzero t ⟨hst.le,le_rfl⟩)]
  change F s=F t
  linarith


theorem objective_attains (a:J→ℝ) (p:J→I→Aff X) (b:L→Aff X) (α:L→ℝ) (K:Set X)
    (hK:IsCompact K) (hn:K.Nonempty) :
    (∃x∈K,∀y∈K,objective a p b α y≤objective a p b α x) ∧
    (∃x∈K,∀y∈K,objective a p b α x≤objective a p b α y) := by
  have hc:ContinuousOn (objective a p b α) K:=(objective_continuous a p b α).continuousOn
  obtain ⟨x,hx,hxmax⟩:=hK.exists_isMaxOn hn hc
  obtain ⟨y,hy,hymin⟩:=hK.exists_isMinOn hn hc
  exact ⟨⟨x,hx,fun z hz=>hxmax hz⟩,⟨y,hy,fun z hz=>hymin hz⟩⟩

end SignedEntropy

#print axioms SignedEntropy.value_continuous
#print axioms SignedEntropy.objective_continuous
#print axioms SignedEntropy.value_curve_derivative
#print axioms SignedEntropy.support_curve_derivative
#print axioms SignedEntropy.support_objective_continuous
#print axioms SignedEntropy.critical_curve_constant

#print axioms SignedEntropy.objective_attains
