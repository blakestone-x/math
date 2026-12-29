import Mathlib.Topology.Order.Monotone
import Mathlib.Topology.Order.ExtrClosure
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic
namespace Conformal
open Set Finset
open scoped BigOperators Topology
variable {I:Type*}

structure LossPath where
  loss:ℝ→ℝ
  bounds:∀ t∈Icc (0:ℝ) 1,0≤loss t ∧ loss t≤1
  mono:AntitoneOn loss (Icc 0 1)
  right:∀ t∈Icc (0:ℝ) 1,ContinuousWithinAt loss (Ici t) t
  endpoint:loss 1=0

noncomputable def total (L:I→LossPath) (s:Finset I) (t:ℝ):ℝ:=∑ i∈s,(L i).loss t
def feasible (L:I→LossPath) (s:Finset I) (d:ℝ):Set ℝ:=
  {t|t∈Icc (0:ℝ) 1 ∧ total L s t≤d}
noncomputable def threshold (L:I→LossPath) (s:Finset I) (d:ℝ):ℝ:=sInf (feasible L s d)

theorem total_mono (L:I→LossPath) (s:Finset I):AntitoneOn (total L s) (Icc 0 1):=by
  intro u hu v hv huv
  exact Finset.sum_le_sum (fun i hi=>(L i).mono hu hv huv)

theorem total_right (L:I→LossPath) (s:Finset I) (t:ℝ) (ht:t∈Icc (0:ℝ) 1):
    ContinuousWithinAt (total L s) (Ici t) t:=by
  classical
  induction s using Finset.induction_on with
  | empty=>simpa [total] using (continuousWithinAt_const (b:=(0:ℝ)))
  | insert i s hi ih=>
    have he:total L (insert i s)=(fun u=>(L i).loss u+total L s u):=by
      funext u; simp [total,hi]
    rw [he]
    exact ((L i).right t ht).add ih

theorem total_endpoint (L:I→LossPath) (s:Finset I):total L s 1=0:=by simp [total,fun i=>(L i).endpoint]

theorem feasible_nonempty (L:I→LossPath) (s:Finset I) (d:ℝ) (hd:0≤d):(feasible L s d).Nonempty:=
  ⟨1,⟨⟨by norm_num,by norm_num⟩,by rw [total_endpoint]; exact hd⟩⟩
theorem feasible_bddBelow (L:I→LossPath) (s:Finset I) (d:ℝ):BddBelow (feasible L s d):=
  ⟨0,fun _t ht=>ht.1.1⟩

theorem threshold_mem (L:I→LossPath) (s:Finset I) (d:ℝ) (hd:0≤d):
    threshold L s d∈feasible L s d:=by
  let F:=feasible L s d
  let a:=threshold L s d
  have hne:F.Nonempty:=feasible_nonempty L s d hd
  have hbd:BddBelow F:=feasible_bddBelow L s d
  have hcl:a∈closure F:=csInf_mem_closure hne hbd
  have hsub:F⊆Icc (0:ℝ) 1:=fun t ht=>ht.1
  have ha:a∈Icc (0:ℝ) 1:=by
    have hh:=closure_mono hsub hcl
    rwa [IsClosed.closure_eq isClosed_Icc] at hh
  have hab:F⊆Ici a:=fun t ht=>csInf_le hbd ht
  have hc:ContinuousWithinAt (total L s) F a:=(total_right L s a ha).mono hab
  have hmap:MapsTo (total L s) F (Iic d):=fun t ht=>ht.2
  have hval:=hc.mem_closure hcl hmap
  rw [isClosed_Iic.closure_eq] at hval
  exact ⟨ha,hval⟩

theorem threshold_le (L:I→LossPath) (s:Finset I) (d t:ℝ)
    (ht:t∈Icc (0:ℝ) 1) (h:total L s t≤d):threshold L s d≤t:=
  csInf_le (feasible_bddBelow L s d) ⟨ht,h⟩

theorem threshold_bounds (L:I→LossPath) (s:Finset I) (d:ℝ) (hd:0≤d):
    threshold L s d∈Icc (0:ℝ) 1:=(threshold_mem L s d hd).1
theorem threshold_value (L:I→LossPath) (s:Finset I) (d:ℝ) (hd:0≤d):
    total L s (threshold L s d)≤d:=(threshold_mem L s d hd).2

theorem threshold_empty (L:I→LossPath) (d:ℝ) (hd:0≤d):threshold L ∅ d=0:=by
  have h1:threshold L ∅ d≤0:=threshold_le L ∅ d 0 ⟨le_refl _,by norm_num⟩ (by simpa [total] using hd)
  exact le_antisymm h1 (threshold_bounds L ∅ d hd).1

variable [DecidableEq I]
noncomputable def holdout (L:I→LossPath) (s:Finset I) (d:ℝ):ℝ:=
  ∑ i∈s,(L i).loss (threshold L (s.erase i) d)
noncomputable def deficit (L:I→LossPath) (s:Finset I) (d:ℝ):ℝ:=1+d-holdout L s d

end Conformal

#print axioms Conformal.total_mono
#print axioms Conformal.total_right
#print axioms Conformal.total_endpoint
#print axioms Conformal.feasible_nonempty
#print axioms Conformal.feasible_bddBelow
#print axioms Conformal.threshold_mem
#print axioms Conformal.threshold_le
#print axioms Conformal.threshold_bounds
#print axioms Conformal.threshold_value
#print axioms Conformal.threshold_empty
