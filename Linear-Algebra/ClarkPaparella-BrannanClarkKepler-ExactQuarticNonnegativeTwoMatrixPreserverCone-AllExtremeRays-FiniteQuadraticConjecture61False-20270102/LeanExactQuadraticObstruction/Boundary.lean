import Numerical
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Algebra.Polynomial.Coeff
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Algebra.Order.Field
import Mathlib.Tactic.FunProp
import Mathlib.Order.Interval.Set.Infinite
import Mathlib.Algebra.MvPolynomial.Degrees
import Mathlib.Algebra.MvPolynomial.Eval
import Mathlib.Data.Finsupp.Multiset
import Mathlib.Data.Multiset.ZeroCons

noncomputable section


namespace Quartic
open Polynomial
open Filter
open scoped Topology

def arcA (r : ℝ) := 3*r^2+8*r^3
def arcB (r : ℝ) := 3*r+6*r^2

def sectionCoeff (a b : ℝ) : Coeff :=
  ![10000,a,b,1,1]

theorem arc_mem (r : ℝ) (hr : 1 < r) (hr2 : r < 2) :
    MatrixCone (sectionCoeff (arcA r) (arcB r)) := by
  apply (matrix_scalar_iff _).mpr
  let p := sectionCoeff (arcA r) (arcB r)
  have h0 : p 0=10000 := rfl
  have h1 : p 1=arcA r := rfl
  have hb : p 2=arcB r := rfl
  have hc : p 3=1 := rfl
  have hd : p 4=1 := rfl
  have hr0 : 0 < r := by linarith
  have hg : 0 < p 2 := by rw [hb]; unfold arcB; positivity
  have hdd : 0 < p 4 := by rw [hd]; norm_num
  have hrel : p 2=3*p 3*r+6*p 4*r^2 := by rw [hb,hc,hd]; unfold arcB; ring
  refine ⟨(even_iff p hg).mpr ⟨hdd,?_⟩,?_,(deriv_iff p r hr0 (by rw [hc]; norm_num) hdd.le hrel).mpr ?_⟩
  · rw [hb,hd,h0]
    unfold arcB
    have hB : 0 ≤ 3*r+6*r^2 := by positivity
    have hB2 : 3*r+6*r^2 ≤ 40 := by nlinarith [mul_nonneg (show 0 ≤ r by linarith) (show 0 ≤ 2-r by linarith)]
    nlinarith [sq_nonneg (40-(3*r+6*r^2)),mul_nonneg hB (by linarith : 0 ≤ 40-(3*r+6*r^2))]
  · intro x hx
    change 0 ≤ p 1*x+p 3*x^3
    rw [h1,hc]
    unfold arcA
    positivity
  · rw [h1,hc,hd]
    unfold arcA
    linarith

theorem arc_down_not_mem (r e : ℝ) (hp : 0 < r) (he : 0 < e) :
    ¬ MatrixCone (sectionCoeff (arcA r-e) (arcB r)) := by
  intro h
  have hd := (matrix_scalar_iff _).mp h
  have hd' := hd.2.2 r hp.le
  unfold derivPart at hd'
  change 0 ≤ arcA r-e-2*arcB r*r+3*1*r^2+4*1*r^3 at hd'
  have hid : arcA r-e-2*arcB r*r+3*1*r^2+4*1*r^3 = -e := by unfold arcA arcB; ring
  rw [hid] at hd'
  linarith

structure Quad where
  A : ℝ
  B : ℝ
  C : ℝ
  D : ℝ
  E : ℝ
  F : ℝ

def quadEval (q : Quad) (a b : ℝ) :=
  q.A*a^2+q.B*a*b+q.C*b^2+q.D*a+q.E*b+q.F

def quadArcPoly (q : Quad) : ℝ[X] :=
  C q.A*(C 3*X^2+C 8*X^3)^2+C q.B*(C 3*X^2+C 8*X^3)*(C 3*X+C 6*X^2)+
    C q.C*(C 3*X+C 6*X^2)^2+C q.D*(C 3*X^2+C 8*X^3)+C q.E*(C 3*X+C 6*X^2)+C q.F

theorem quadArcPoly_eval (q : Quad) (r : ℝ) :
    (quadArcPoly q).eval r=quadEval q (arcA r) (arcB r) := by
  simp [quadArcPoly,quadEval,arcA,arcB]

theorem quadArcPoly_expanded (q : Quad) :
    quadArcPoly q =
      C (64*q.A)*X^6 + C (48*q.A+48*q.B)*X^5 +
      C (9*q.A+42*q.B+36*q.C)*X^4 +
      C (9*q.B+36*q.C+8*q.D)*X^3 +
      C (9*q.C+3*q.D+6*q.E)*X^2 + C (3*q.E)*X + C q.F := by
  unfold quadArcPoly
  -- distributivity and ring normalization in ℝ[X]
  simp only [map_add,map_mul,C_ofNat]
  ring

theorem quadArcPoly_zero (q : Quad) (h : quadArcPoly q=0) :
    q.A=0 ∧ q.B=0 ∧ q.C=0 ∧ q.D=0 ∧ q.E=0 ∧ q.F=0 := by
  rw [quadArcPoly_expanded] at h
  have h6 := congrArg (fun p : ℝ[X] => p.coeff 6) h
  have h5 := congrArg (fun p : ℝ[X] => p.coeff 5) h
  have h4 := congrArg (fun p : ℝ[X] => p.coeff 4) h
  have h3 := congrArg (fun p : ℝ[X] => p.coeff 3) h
  have h2 := congrArg (fun p : ℝ[X] => p.coeff 2) h
  have h0 := congrArg (fun p : ℝ[X] => p.coeff 0) h
  change (C (64*q.A)*X^6 + C (48*q.A+48*q.B)*X^5 + C (9*q.A+42*q.B+36*q.C)*X^4 + C (9*q.B+36*q.C+8*q.D)*X^3 + C (9*q.C+3*q.D+6*q.E)*X^2 + C (3*q.E)*X + C q.F : ℝ[X]).coeff 6 = 0 at h6
  simp only [coeff_add,coeff_C_mul,coeff_X_pow,coeff_X,coeff_C,coeff_zero] at h6 h5 h4 h3 h2 h0
  norm_num at h6 h5 h4 h3 h2 h0
  exact ⟨by linarith,by linarith,by linarith,by linarith,by linarith,by linarith⟩

theorem quadArcPoly_zero_eval (q : Quad) (h : quadArcPoly q=0) (a b : ℝ) :
    quadEval q a b=0 := by
  obtain ⟨hA,hB,hC,hD,hE,hF⟩ := quadArcPoly_zero q h
  simp [quadEval,hA,hB,hC,hD,hE,hF]

end Quartic
#print axioms Quartic.arc_mem
#print axioms Quartic.arc_down_not_mem
#print axioms Quartic.quadArcPoly_eval
#print axioms Quartic.quadArcPoly_expanded
#print axioms Quartic.quadArcPoly_zero
#print axioms Quartic.quadArcPoly_zero_eval

namespace Quartic
open Polynomial Filter
open scoped Topology

def signClass (x : ℝ) : ℤ := if x<0 then -1 else if x=0 then 0 else 1

theorem quad_sign_eventual (q : Quad) (a b : ℝ) (hne : quadEval q a b ≠ 0) :
    ∀ᶠ x in 𝓝 a, signClass (quadEval q x b)=signClass (quadEval q a b) := by
  have hc : ContinuousAt (fun x => quadEval q x b) a := by unfold quadEval; fun_prop
  have hconst : ContinuousAt (fun _ : ℝ => (0:ℝ)) a := continuousAt_const
  rcases lt_or_gt_of_ne hne with h|h
  · have hh := hc.eventually_lt hconst h
    filter_upwards [hh] with x hx
    simp [signClass,h,hx]
  · have hh := hconst.eventually_lt hc h
    filter_upwards [hh] with x hx
    simp [signClass,h.not_gt,h.ne',hx.not_gt,hx.ne']

theorem avoid_quadratics {ι : Type*} [Finite ι] (Q : ι → Quad) :
    ∃ r : ℝ, 1 < r ∧ r < 2 ∧ ∀ i, quadArcPoly (Q i)≠0 →
      quadEval (Q i) (arcA r) (arcB r)≠0 := by
  classical
  let Z : ι → Set ℝ := fun i => if quadArcPoly (Q i)=0 then ∅
    else {r : ℝ | Polynomial.IsRoot (quadArcPoly (Q i)) r}
  have hZ : ∀ i, (Z i).Finite := by
    intro i
    unfold Z
    split
    · exact Set.finite_empty
    · exact Polynomial.finite_setOf_isRoot (by assumption)
  obtain ⟨r,hr⟩ := ((Set.Ioo_infinite (show (1:ℝ)<2 by norm_num)).diff (Set.finite_iUnion hZ)).nonempty
  refine ⟨r,hr.1.1,hr.1.2,?_⟩
  intro i hi he
  apply hr.2
  apply Set.mem_iUnion.2
  refine ⟨i,?_⟩
  simp [Z,hi,Polynomial.IsRoot,quadArcPoly_eval,he]

theorem no_finite_quadratic_section {ι : Type*} [Finite ι] (Q : ι → Quad)
    (F : (ι → ℤ) → Prop) :
    ¬ ∀ a b : ℝ, MatrixCone (sectionCoeff a b) ↔ F (fun i => signClass (quadEval (Q i) a b)) := by
  intro h
  obtain ⟨r,hr,hr2,havoid⟩ := avoid_quadratics Q
  have hcond : ∀ᶠ a in 𝓝 (arcA r), ∀ i,
      signClass (quadEval (Q i) a (arcB r))=signClass (quadEval (Q i) (arcA r) (arcB r)) := by
    rw [Filter.eventually_all]
    intro i
    by_cases hi : quadArcPoly (Q i)=0
    · exact Filter.Eventually.of_forall (fun x => by rw [quadArcPoly_zero_eval _ hi,quadArcPoly_zero_eval _ hi])
    · exact quad_sign_eventual (Q i) (arcA r) (arcB r) (havoid i hi)
  obtain ⟨e,he,hnear⟩ := Metric.eventually_nhds_iff.mp hcond
  let a := arcA r-e/2
  have had : dist a (arcA r) < e := by
    rw [Real.dist_eq]
    dsimp [a]
    rw [abs_of_neg (by linarith)]
    linarith
  have hs := funext (hnear had)
  have hmem := arc_mem r hr hr2
  have hF := (h (arcA r) (arcB r)).mp hmem
  have hF' : F (fun i => signClass (quadEval (Q i) a (arcB r))) := hs.symm ▸ hF
  have hbad := (h a (arcB r)).mpr hF'
  exact arc_down_not_mem r (e/2) (by linarith) (by positivity) hbad

open scoped BigOperators
structure FullQuadratic where
  constant : ℝ
  linear : Fin 5 → ℝ
  quadratic : Fin 5 → Fin 5 → ℝ

def fullEval (q : FullQuadratic) (p : Coeff) :=
  q.constant + (∑ i, q.linear i*p i) + ∑ i, ∑ j, q.quadratic i j*p i*p j

def restrictQuad (q : FullQuadratic) : Quad where
  A := q.quadratic 1 1
  B := q.quadratic 1 2 + q.quadratic 2 1
  C := q.quadratic 2 2
  D := q.linear 1 + (∑ j, q.quadratic 1 j*sectionCoeff 0 0 j) +
        (∑ i, q.quadratic i 1*sectionCoeff 0 0 i)
  E := q.linear 2 + (∑ j, q.quadratic 2 j*sectionCoeff 0 0 j) +
        (∑ i, q.quadratic i 2*sectionCoeff 0 0 i)
  F := fullEval q (sectionCoeff 0 0)

theorem restrictQuad_eq (q : FullQuadratic) (a b : ℝ) :
    fullEval q (sectionCoeff a b)=quadEval (restrictQuad q) a b := by
  unfold quadEval restrictQuad
  simp [fullEval,sectionCoeff,Fin.sum_univ_succ]
  ring

theorem no_finite_quadratic_description {ι : Type*} [Finite ι]
    (Q : ι → FullQuadratic) (F : (ι → ℤ) → Prop) :
    ¬ ∀ p : Coeff, MatrixCone p ↔ F (fun i => signClass (fullEval (Q i) p)) := by
  intro h
  apply no_finite_quadratic_section (fun i => restrictQuad (Q i)) F
  intro a b
  simpa only [restrictQuad_eq] using h (sectionCoeff a b)

end Quartic
#print axioms Quartic.quad_sign_eventual
#print axioms Quartic.avoid_quadratics
#print axioms Quartic.no_finite_quadratic_section
#print axioms Quartic.restrictQuad_eq
#print axioms Quartic.no_finite_quadratic_description


namespace Quartic
open scoped BigOperators
open Finset
open MvPolynomial

theorem small_exponent (d : Fin 5 →₀ ℕ) (h : d.sum (fun _ n => n)≤2) :
    d=0 ∨ (∃ i : Fin 5, d=Finsupp.single i 1) ∨
      ∃ i j : Fin 5, d=Finsupp.single i 1+Finsupp.single j 1 := by
  have hc : (Finsupp.toMultiset d).card ≤ 2 := by simpa [Finsupp.card_toMultiset] using h
  have ht : (Finsupp.toMultiset d).card=0 ∨ (Finsupp.toMultiset d).card=1 ∨
      (Finsupp.toMultiset d).card=2 := by omega
  rcases ht with hz|ho|ht
  · left
    have he : Finsupp.toMultiset d=0 := Multiset.card_eq_zero.mp hz
    have hh := congrArg Multiset.toFinsupp he
    simpa [Multiset.toFinsupp_zero] using hh
  · right; left
    obtain ⟨i,hi⟩ := Multiset.card_eq_one.mp ho
    exact ⟨i,by have hh := congrArg Multiset.toFinsupp hi; simpa using hh⟩
  · right; right
    obtain ⟨i,j,hij⟩ := Multiset.card_eq_two.mp ht
    refine ⟨i,j,?_⟩
    have hh := congrArg Multiset.toFinsupp hij
    have hm : ({i,j}:Multiset (Fin 5)) = {i}+{j} := by simp [Multiset.singleton_add]
    rw [hm,Multiset.toFinsupp_add,Multiset.toFinsupp_singleton,Multiset.toFinsupp_singleton,Finsupp.toMultiset_toFinsupp] at hh
    exact hh

def addQuadratic (q r : FullQuadratic) : FullQuadratic :=
  ⟨q.constant+r.constant,fun i=>q.linear i+r.linear i,fun i j=>q.quadratic i j+r.quadratic i j⟩

theorem fullEval_add (q r : FullQuadratic) (p : Coeff) :
    fullEval (addQuadratic q r) p = fullEval q p + fullEval r p := by
  unfold fullEval addQuadratic
  simp [add_mul,sum_add_distrib]
  ring

theorem monomial_quadratic_rep (d : Fin 5 →₀ ℕ) (h : d.sum (fun _ n => n)≤2) (a : ℝ) :
    ∃ q : FullQuadratic, ∀ p : Coeff, MvPolynomial.eval p (MvPolynomial.monomial d a)=fullEval q p := by
  classical
  rcases small_exponent d h with rfl|⟨i,rfl⟩|⟨i,j,rfl⟩
  · refine ⟨⟨a,fun _=>0,fun _ _=>0⟩,?_⟩
    intro p
    simp [fullEval]
  · refine ⟨⟨0,fun k=>if k=i then a else 0,fun _ _=>0⟩,?_⟩
    intro p
    rw [← zero_add (Finsupp.single i 1),MvPolynomial.monomial_add_single]
    simp [fullEval,ite_mul,Finset.sum_ite_eq']
  · refine ⟨⟨0,fun _=>0,fun k l=> if k=i then (if l=j then a else 0) else 0⟩,?_⟩
    intro p
    rw [MvPolynomial.monomial_add_single,← zero_add (Finsupp.single i 1),MvPolynomial.monomial_add_single]
    simp [fullEval,ite_mul,Finset.sum_ite_eq']

theorem polynomial_quadratic_rep (P : MvPolynomial (Fin 5) ℝ) (h : P.totalDegree≤2) :
    ∃ q : FullQuadratic, ∀ p : Coeff, MvPolynomial.eval p P=fullEval q p := by
  classical
  have hmon (d : Fin 5 →₀ ℕ) (hd : d ∈ P.support) :
      ∃ q : FullQuadratic, ∀ p : Coeff, MvPolynomial.eval p (MvPolynomial.monomial d (P.coeff d))=fullEval q p :=
    monomial_quadratic_rep d (le_trans (MvPolynomial.le_totalDegree hd) h) (P.coeff d)
  have hsum (S : Finset (Fin 5 →₀ ℕ)) (hS : S⊆P.support) :
      ∃ q : FullQuadratic, ∀ p : Coeff,
        MvPolynomial.eval p (∑ d ∈ S, MvPolynomial.monomial d (P.coeff d))=fullEval q p := by
    induction S using Finset.induction_on with
    | empty =>
      exact ⟨⟨0,fun _=>0,fun _ _=>0⟩,by intro p; simp [fullEval]⟩
    | @insert d S hd ih =>
      obtain ⟨q,hq⟩ := hmon d (hS (mem_insert_self _ _))
      obtain ⟨r,hr⟩ := ih (fun x hx => hS (mem_insert_of_mem hx))
      refine ⟨addQuadratic q r,fun p => ?_⟩
      rw [sum_insert hd,map_add,hq,hr,fullEval_add]
  obtain ⟨q,hq⟩ := hsum P.support (by rfl)
  refine ⟨q,fun p=>?_⟩
  conv_lhs => rw [P.as_sum]
  exact hq p

theorem no_finite_polynomial_description {ι : Type*} [Finite ι]
    (Q : ι → MvPolynomial (Fin 5) ℝ) (hQ : ∀ i, (Q i).totalDegree≤2) (F : (ι→ℤ)→Prop) :
    ¬ ∀ p : Coeff, MatrixCone p ↔ F (fun i=>signClass (MvPolynomial.eval p (Q i))) := by
  classical
  choose R hR using fun i=>polynomial_quadratic_rep (Q i) (hQ i)
  intro h
  apply no_finite_quadratic_description R F
  intro p
  simpa only [hR] using h p

end Quartic
#print axioms Quartic.small_exponent
#print axioms Quartic.fullEval_add
#print axioms Quartic.monomial_quadratic_rep
#print axioms Quartic.polynomial_quadratic_rep
#print axioms Quartic.no_finite_polynomial_description

namespace Quartic
open Polynomial

def sectionSet : Set (ℝ × ℝ) := {z | MatrixCone (sectionCoeff z.1 z.2)}

theorem arc_frontier (r : ℝ) (hr : 1 < r) (hr2 : r < 2) :
    (arcA r,arcB r) ∈ frontier sectionSet := by
  rw [frontier_eq_closure_inter_closure]
  refine ⟨subset_closure (arc_mem r hr hr2),?_⟩
  rw [Metric.mem_closure_iff]
  intro e he
  refine ⟨(arcA r-e/2,arcB r),arc_down_not_mem r (e/2) (by linarith) (by positivity),?_⟩
  rw [dist_prod_same_right,Real.dist_eq,abs_of_nonneg (by linarith)]
  linarith

theorem no_finite_quadratic_boundary_cover {ι : Type*} [Finite ι] (Q : ι→Quad)
    (hQ : ∀ i, quadArcPoly (Q i)≠0) :
    ¬ ∀ z ∈ frontier sectionSet, ∃ i, quadEval (Q i) z.1 z.2=0 := by
  intro h
  obtain ⟨r,hr,hr2,ha⟩ := avoid_quadratics Q
  obtain ⟨i,hi⟩ := h _ (arc_frontier r hr hr2)
  exact ha i (hQ i) hi

end Quartic
#print axioms Quartic.arc_frontier
#print axioms Quartic.no_finite_quadratic_boundary_cover

namespace Quartic

theorem no_nonzero_quadratic_boundary_cover {ι : Type*} [Finite ι] (Q : ι→Quad)
    (hQ : ∀ i, ∃ a b : ℝ, quadEval (Q i) a b≠0) :
    ¬ ∀ z ∈ frontier sectionSet, ∃ i, quadEval (Q i) z.1 z.2=0 := by
  apply no_finite_quadratic_boundary_cover Q
  intro i h
  obtain ⟨a,b,hab⟩ := hQ i
  exact hab (quadArcPoly_zero_eval (Q i) h a b)

end Quartic
#print axioms Quartic.no_nonzero_quadratic_boundary_cover
