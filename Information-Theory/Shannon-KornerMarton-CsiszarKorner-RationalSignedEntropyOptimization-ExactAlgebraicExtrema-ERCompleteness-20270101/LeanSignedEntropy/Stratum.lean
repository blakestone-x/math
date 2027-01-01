import Rational
import Mathlib.Analysis.Calculus.LocalExtr.Basic
import Mathlib.Order.Filter.Finite
namespace SignedEntropy
open Filter Set
open scoped BigOperators Topology
variable {X J I L A B:Type*} [AddCommGroup X] [Module ℝ X]
variable [Fintype J] [Fintype I] [Fintype L] [Fintype B]

def affineStratum (eq:A→Aff X) (ineq:B→Aff X) (active:Finset B):Set X :=
  {x|(∀i,value (eq i) x=0) ∧ (∀i∈active,value (ineq i) x=0) ∧
    (∀i∉active,value (ineq i) x<0)}

def tangentTo (eq:A→Aff X) (ineq:B→Aff X) (active:Finset B) (v:X):Prop :=
  (∀i,(eq i).1 v=0) ∧ (∀i∈active,(ineq i).1 v=0)

theorem stratum_line_eventually (eq:A→Aff X) (ineq:B→Aff X) (active:Finset B)
    (x v:X) (hx:x∈affineStratum eq ineq active) (hv:tangentTo eq ineq active v) :
    ∀ᶠ t:ℝ in 𝓝 0,x+t•v∈affineStratum eq ineq active := by
  have H:∀ᶠ t:ℝ in 𝓝 0,∀i:B,i∉active→value (ineq i) (x+t•v)<0 := by
    apply eventually_all.mpr
    intro i
    by_cases hi:i∈active
    · exact Eventually.of_forall (fun _ h=>False.elim (h hi))
    · have hc:ContinuousAt (fun t:ℝ=>value (ineq i) (x+t•v)) 0:=
        (affine_derivative (ineq i) x v).continuousAt
      have hlt:value (ineq i) (x+(0:ℝ)•v)<(0:ℝ):=by simpa using hx.2.2 i hi
      filter_upwards [hc.eventually_lt continuousAt_const hlt] with t hh
      exact fun _=>hh
  filter_upwards [H] with t ht
  refine ⟨?_,?_,ht⟩
  · intro i
    rw [value_line,hx.1 i,hv.1 i,mul_zero,add_zero]
  · intro i hi
    rw [value_line,hx.2.1 i hi,hv.2 i hi,mul_zero,add_zero]

noncomputable def supportAt (p:J→I→Aff X) (x:X) (j:J):Finset I := by
  classical
  exact Finset.univ.filter (fun i=>0<value (p j i) x)

omit [Fintype J] in
theorem supportAt_mem (p:J→I→Aff X) (x:X) (j:J) (i:I) :
    i∈supportAt p x j ↔ 0<value (p j i) x := by
  classical
  simp [supportAt]

omit [Fintype J] in
theorem stratum_directional_data (eq:A→Aff X) (ineq:B→Aff X) (active:Finset B)
    (p:J→I→Aff X) (x v:X) (hx:x∈affineStratum eq ineq active) (hv:tangentTo eq ineq active v)
    (hprob:∀y∈affineStratum eq ineq active,∀j,(∀i,0≤value (p j i) y) ∧ (∑i,value (p j i) y)=1) :
    (∀j i,i∈supportAt p x j→0<value (p j i) x) ∧
    (∀j i,i∉supportAt p x j→value (p j i) x=0) ∧
    (∀j i,i∉supportAt p x j→(p j i).1 v=0) ∧
    (∀j,∑i∈supportAt p x j,(p j i).1 v=0) := by
  let S:=supportAt p x
  have hpos:∀j i,i∈S j→0<value (p j i) x:=fun j i hi=>(supportAt_mem p x j i).1 hi
  have hz:∀j i,i∉S j→value (p j i) x=0 := by
    intro j i hi
    exact le_antisymm (le_of_not_gt (fun h=>hi ((supportAt_mem p x j i).2 h))) ((hprob x hx j).1 i)
  have hline:=stratum_line_eventually eq ineq active x v hx hv
  have hvanish:∀j i,i∉S j→(p j i).1 v=0 := by
    intro j i hi
    have hlocal:IsLocalMin (fun t:ℝ=>value (p j i) (x+t•v)) 0 := by
      filter_upwards [hline] with t ht
      change value (p j i) (x+(0:ℝ)•v)≤value (p j i) (x+t•v)
      rw [zero_smul,add_zero,hz j i hi]
      exact (hprob _ ht j).1 i
    exact hlocal.hasDerivAt_eq_zero (affine_derivative (p j i) x v)
  have hnorm (j:J):(∑i∈S j,(p j i).1 v)=0 := by
    have H:HasDerivAt (fun t:ℝ=>∑i,value (p j i) (x+t•v)) (∑i,(p j i).1 v) 0 :=
      HasDerivAt.fun_sum (u:=Finset.univ) (fun i _=>affine_derivative (p j i) x v)
    have Hconst:HasDerivAt (fun t:ℝ=>∑i,value (p j i) (x+t•v)) 0 0 := by
      apply (hasDerivAt_const (0:ℝ) (1:ℝ)).congr_of_eventuallyEq
      filter_upwards [hline] with t ht
      exact (hprob _ ht j).2
    have Hsum:(∑i,(p j i).1 v)=0:=H.unique Hconst
    rw [←Hsum]
    apply Finset.sum_subset (Finset.subset_univ _)
    exact fun i _ hi=>hvanish j i hi
  exact ⟨hpos,hz,hvanish,hnorm⟩

theorem stratum_critical (eq:A→Aff X) (ineq:B→Aff X) (active:Finset B)
    (a:J→ℝ) (p:J→I→Aff X) (b:L→Aff X) (α:L→ℝ) (x v:X)
    (hx:x∈affineStratum eq ineq active) (hv:tangentTo eq ineq active v)
    (hprob:∀y∈affineStratum eq ineq active,∀j,(∀i,0≤value (p j i) y) ∧ (∑i,value (p j i) y)=1)
    (hext:(∀y∈affineStratum eq ineq active,objective a p b α y≤objective a p b α x) ∨
      (∀y∈affineStratum eq ineq active,objective a p b α x≤objective a p b α y)) :
    tangent (supportAt p x) a p b α x v=0 := by
  obtain ⟨hp,hz,hvanish,hnorm⟩:=stratum_directional_data eq ineq active p x v hx hv hprob
  have hd:=objective_derivative (supportAt p x) a p b α x v hp hz hvanish hnorm
  have hline:=stratum_line_eventually eq ineq active x v hx hv
  rcases hext with hmax|hmin
  · have H:IsLocalMax (fun t:ℝ=>objective a p b α (x+t•v)) 0 := by
      filter_upwards [hline] with t ht
      change objective a p b α (x+t•v)≤objective a p b α (x+(0:ℝ)•v)
      simpa using hmax _ ht
    exact H.hasDerivAt_eq_zero hd
  · have H:IsLocalMin (fun t:ℝ=>objective a p b α (x+t•v)) 0 := by
      filter_upwards [hline] with t ht
      change objective a p b α (x+(0:ℝ)•v)≤objective a p b α (x+t•v)
      simpa using hmin _ ht
    exact H.hasDerivAt_eq_zero hd

end SignedEntropy

#print axioms SignedEntropy.stratum_line_eventually
#print axioms SignedEntropy.supportAt_mem
#print axioms SignedEntropy.stratum_directional_data
#print axioms SignedEntropy.stratum_critical
