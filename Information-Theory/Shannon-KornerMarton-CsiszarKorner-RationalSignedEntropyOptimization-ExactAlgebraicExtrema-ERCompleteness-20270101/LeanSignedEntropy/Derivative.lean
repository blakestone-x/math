import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog
import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Mathlib.Tactic
namespace SignedEntropy
open scoped BigOperators
variable {X J I L:Type*} [AddCommGroup X] [Module ℝ X]
variable [Fintype J] [Fintype I] [Fintype L]

abbrev Aff (X:Type*) [AddCommGroup X] [Module ℝ X] := (X→ₗ[ℝ]ℝ)×ℝ

noncomputable def value (g:Aff X) (x:X):ℝ := g.1 x+g.2

noncomputable def entropy (p:I→ℝ):ℝ := -(∑i,p i*Real.log (p i))

noncomputable def objective (a:J→ℝ) (p:J→I→Aff X) (b:L→Aff X) (α:L→ℝ) (x:X):ℝ :=
  (∑j,a j*entropy (fun i=>value (p j i) x)) + (∑l,value (b l) x*Real.log (α l))

noncomputable def supportObjective (S:J→Finset I) (a:J→ℝ) (p:J→I→Aff X)
    (b:L→Aff X) (α:L→ℝ) (x:X):ℝ :=
  (∑j,-a j*(∑i∈S j,value (p j i) x*Real.log (value (p j i) x)))+
    (∑l,value (b l) x*Real.log (α l))

noncomputable def tangent (S:J→Finset I) (a:J→ℝ) (p:J→I→Aff X)
    (b:L→Aff X) (α:L→ℝ) (x v:X):ℝ :=
  (∑j,-a j*(∑i∈S j,(p j i).1 v*Real.log (value (p j i) x)))+
    (∑l,(b l).1 v*Real.log (α l))

theorem value_line (g:Aff X) (x v:X) (t:ℝ) :
    value g (x+t•v)=value g x+t*g.1 v := by
  unfold value
  rw [map_add,map_smul]
  simp [smul_eq_mul]
  ring

theorem affine_derivative (g:Aff X) (x v:X) :
    HasDerivAt (fun t:ℝ=>value g (x+t•v)) (g.1 v) 0 := by
  have H:=((hasDerivAt_id (0:ℝ)).mul_const (g.1 v)).const_add (value g x)
  convert H using 1
  · funext t; exact value_line g x v t
  · simp

theorem active_term_derivative (g:Aff X) (x v:X) (hp:0<value g x) :
    HasDerivAt (fun t:ℝ=>value g (x+t•v)*Real.log (value g (x+t•v)))
      (g.1 v*(Real.log (value g x)+1)) 0 := by
  have h0:value g (x+(0:ℝ)•v)=value g x:=by simp
  have H:HasDerivAt (fun z:ℝ=>z*Real.log z) (Real.log (value g (x+(0:ℝ)•v))+1)
      (value g (x+(0:ℝ)•v)) := Real.hasDerivAt_mul_log (by rw [h0]; exact hp.ne')
  convert H.comp 0 (affine_derivative g x v) using 1
  rw [h0]; ring

omit [Fintype I] in
theorem support_derivative (S:J→Finset I) (a:J→ℝ) (p:J→I→Aff X)
    (b:L→Aff X) (α:L→ℝ) (x v:X)
    (hpos:∀j i,i∈S j→0<value (p j i) x)
    (hnorm:∀j,∑i∈S j,(p j i).1 v=0) :
    HasDerivAt (fun t:ℝ=>supportObjective S a p b α (x+t•v)) (tangent S a p b α x v) 0 := by
  have hj (j:J) : HasDerivAt (fun t:ℝ=>-a j*(∑i∈S j,value (p j i) (x+t•v)*Real.log (value (p j i) (x+t•v))))
      (-a j*(∑i∈S j,(p j i).1 v*Real.log (value (p j i) x))) 0 := by
    have H:=(HasDerivAt.fun_sum (u:=S j) (fun i hi=>active_term_derivative (p j i) x v (hpos j i hi))).const_mul (-a j)
    simpa only [mul_add,mul_one,Finset.sum_add_distrib,hnorm,add_zero] using H
  have hb (l:L) := (affine_derivative (b l) x v).mul_const (Real.log (α l))
  exact (HasDerivAt.fun_sum (u:=Finset.univ) (fun j _=>hj j)).add
    (HasDerivAt.fun_sum (u:=Finset.univ) (fun l _=>hb l))

theorem objective_eq_support (S:J→Finset I) (a:J→ℝ) (p:J→I→Aff X)
    (b:L→Aff X) (α:L→ℝ) (x:X)
    (hzero:∀j i,i∉S j→value (p j i) x=0) :
    objective a p b α x=supportObjective S a p b α x := by
  unfold objective supportObjective entropy
  congr 1
  apply Finset.sum_congr rfl
  intro j _
  have H:(∑i∈S j,value (p j i) x*Real.log (value (p j i) x))=
      ∑i,value (p j i) x*Real.log (value (p j i) x) := by
    apply Finset.sum_subset (Finset.subset_univ _)
    intro i _ hi
    rw [hzero j i hi,zero_mul]
  rw [H,mul_neg,neg_mul]

theorem objective_derivative (S:J→Finset I) (a:J→ℝ) (p:J→I→Aff X)
    (b:L→Aff X) (α:L→ℝ) (x v:X)
    (hpos:∀j i,i∈S j→0<value (p j i) x)
    (hzero:∀j i,i∉S j→value (p j i) x=0)
    (hvanish:∀j i,i∉S j→(p j i).1 v=0)
    (hnorm:∀j,∑i∈S j,(p j i).1 v=0) :
    HasDerivAt (fun t:ℝ=>objective a p b α (x+t•v)) (tangent S a p b α x v) 0 := by
  have H (t:ℝ) : objective a p b α (x+t•v)=supportObjective S a p b α (x+t•v) :=
    objective_eq_support S a p b α _ (fun j i hi=>by rw [value_line,hzero j i hi,hvanish j i hi,mul_zero,add_zero])
  rw [show (fun t:ℝ=>objective a p b α (x+t•v))=_
     from funext H]
  exact support_derivative S a p b α x v hpos hnorm

end SignedEntropy

#print axioms SignedEntropy.value_line
#print axioms SignedEntropy.affine_derivative
#print axioms SignedEntropy.active_term_derivative
#print axioms SignedEntropy.support_derivative
#print axioms SignedEntropy.objective_eq_support
#print axioms SignedEntropy.objective_derivative
