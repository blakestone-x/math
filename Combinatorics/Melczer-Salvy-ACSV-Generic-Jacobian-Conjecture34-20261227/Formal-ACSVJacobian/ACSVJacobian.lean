import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Complex.Basic
import Mathlib.Tactic

noncomputable section
set_option linter.unusedSectionVars false
open scoped BigOperators
open Finset
namespace ACSVJacobian

variable {K : Type*} [Field K] {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- Actual product coordinate of the complex split system, Eq.(19). -/
def productEquation (u v U V : ι → K) (t : K) (j : ι) :=
  U j * V j - t * u j * v j

/-- Its degree-one coefficient under simultaneous perturbation. -/
def productDifferential (u v U V du dv dU dV : ι → K) (t dt : K) (j : ι) :=
  V j*dU j+U j*dV j-t*(v j*du j+u j*dv j)-u j*v j*dt

theorem product_expansion (u v U V du dv dU dV : ι → K)
    (t dt e : K) (j : ι) :
    productEquation (u+e • du) (v+e • dv) (U+e • dU) (V+e • dV) (t+e*dt) j =
    productEquation u v U V t j + e*productDifferential u v U V du dv dU dV t dt j +
      e^2*(dU j*dV j-t*du j*dv j-dt*(du j*v j+u j*dv j))-e^3*dt*du j*dv j := by
  simp [productEquation,productDifferential,Pi.add_apply,Pi.smul_apply,smul_eq_mul]
  ring

theorem zero_scale_row (u v U V du dv dU dV : ι → K) (dt : K) (j : ι)
    (hU : U j=0) (hV : V j=0) :
    productDifferential u v U V du dv dU dV 0 dt j = -(u j*v j*dt) := by
  simp [productDifferential,hU,hV]

/-- Two coordinates outside the union of the supports prevent surjectivity,
even allowing completely arbitrary variations of the original critical blocks. -/
theorem zero_scale_product_not_surjective (u v U V : ι → K) (i j : ι)
    (hij : i≠j) (hi : U i=0 ∧ V i=0) (hj : U j=0 ∧ V j=0)
    (hc : u j*v j≠0) :
    ¬ (∀ target : ι → K, ∃ du dv dU dV : ι → K, ∃ dt : K,
      ∀ k,productDifferential u v U V du dv dU dV 0 dt k=target k) := by
  intro h
  obtain ⟨du,dv,dU,dV,dt,he⟩ := h (fun k=> if k=i then 1 else 0)
  have h1 := he i
  have h2 := he j
  rw [zero_scale_row _ _ _ _ _ _ _ _ _ _ hi.1 hi.2] at h1
  rw [zero_scale_row _ _ _ _ _ _ _ _ _ _ hj.1 hj.2] at h2
  simp only [if_neg (Ne.symm hij),neg_eq_zero] at h1 h2
  have hd : dt=0 := (mul_eq_zero.mp h2).resolve_left hc
  simp [hd] at h1

/-- Off-axis witness really solves the split product equations. -/
theorem axis_product_witness (u v : ι → K) (i j : ι) (hij : i≠j) (xi eta : K) :
    ∀ k,productEquation u v (fun k=>if k=i then xi else 0)
      (fun k=>if k=j then eta else 0) 0 k=0 := by
  intro k
  by_cases h:k=i
  · subst k
    simp [productEquation,hij]
  · simp [productEquation,h]

/-- Raw saturated logarithmic differential. Products are scaled by U_j V_j.
The two remaining value rows are p·dlog U and q·dlog V. -/
def saturatedRows (p q x y : ι → K) (s : K) : K × K × (ι → K) :=
  (∑ j,p j*x j,∑ j,q j*y j,fun j=>x j+y j-s)

/-- The product equations solve dlog V=s-dlog U. -/
theorem saturated_elimination (p q x y : ι → K) (s : K)
    (h : ∀ j,x j+y j-s=0) :
    saturatedRows p q x y s =
      (∑ j,p j*x j,-(∑ j,q j*x j)+s*(∑ j,q j),fun _=>0) := by
  have hy : y=fun j=>s-x j := by
    funext j
    linear_combination h j
  subst y
  simp only [saturatedRows, mul_sub, Finset.sum_sub_distrib, ←Finset.sum_mul]
  congr 1
  apply Prod.ext
  · ring
  · funext j; ring

/-- Row dependence on the remaining (x,s) variables of Eq.(5). -/
def reducedRelation (p q : ι → K) (a b : K) : Prop :=
  (∀ j,a*p j-b*q j=0) ∧ b*(∑ j,q j)=0

/-- Actual linear row relation among the two reduced covectors. -/
theorem reducedRelation_iff (p q : ι → K) (a b : K) :
    reducedRelation p q a b ↔
      ∀ (x : ι → K) (s : K),
        a*(∑ j,p j*x j)+b*(-(∑ j,q j*x j)+s*(∑ j,q j))=0 := by
  constructor
  · rintro ⟨h,hs⟩ x s
    have hh : ∑ j,(a*p j-b*q j)*x j=0 := by simp [h]
    simp only [sub_mul,Finset.sum_sub_distrib,mul_assoc,←Finset.mul_sum] at hh
    linear_combination hh + s*hs
  · intro h
    constructor
    · intro j
      have he := h (fun k=>if k=j then 1 else 0) 0
      simpa [sub_eq_add_neg,mul_ite,Finset.sum_ite_eq',Finset.mem_univ] using he
    · simpa using h (fun _=>0) 1

theorem saturated_rank_defect_iff (p q : ι → K)
    (hp : ∃ j,p j≠0) (hq : ∃ j,q j≠0) :
    (∃ a b : K,(a≠0 ∨ b≠0) ∧ reducedRelation p q a b) ↔
      (∃ r : K,r≠0 ∧ (∀ j,p j=r*q j) ∧ ∑ j,q j=0) := by
  constructor
  · rintro ⟨a,b,hab,h,hs⟩
    have ha:a≠0 := by
      intro he
      obtain ⟨j,hj⟩ := hq
      have hj' := h j
      rw [he,zero_mul,zero_sub,neg_eq_zero,mul_eq_zero] at hj'
      rcases hab with ha|hb
      · exact ha he
      · exact hb (hj'.resolve_right hj)
    have hb:b≠0 := by
      intro he
      obtain ⟨j,hj⟩ := hp
      have hj' := h j
      rw [he,zero_mul,sub_zero,mul_eq_zero] at hj'
      exact ha (hj'.resolve_right hj)
    refine ⟨b/a,div_ne_zero hb ha,?_,(mul_eq_zero.mp hs).resolve_left hb⟩
    intro j
    have he := sub_eq_zero.mp (h j)
    field_simp
    linear_combination he
  · rintro ⟨r,hr,h,hs⟩
    exact ⟨1,r,Or.inl one_ne_zero,by constructor <;> simp [h,hs]⟩

/-- Actual product differential in log coordinates, at fixed original critical
vectors. All scaling factors used in the saturated system are nonzero. -/
theorem torus_product_differential (u v U V x y : ι → K) (t s : K) (j : ι)
    (hw : productEquation u v U V t j=0) :
    productDifferential u v U V 0 0 (fun j=>U j*x j) (fun j=>V j*y j) t (t*s) j =
      U j*V j*(x j+y j-s) := by
  have he : U j*V j=t*u j*v j := sub_eq_zero.mp hw
  simp only [productDifferential,Pi.zero_apply,mul_zero,add_zero,sub_zero]
  linear_combination s*he

theorem torus_product_zero_iff (u v U V x y : ι → K) (t s : K) (j : ι)
    (hw : productEquation u v U V t j=0) (hn : U j*V j≠0) :
    productDifferential u v U V 0 0 (fun j=>U j*x j) (fun j=>V j*y j) t (t*s) j=0 ↔
      x j+y j-s=0 := by
  rw [torus_product_differential _ _ _ _ _ _ _ _ _ hw,mul_eq_zero]
  simp [hn]

/-- Dependence of the augmented covectors with the projection row ds. -/
theorem augmented_projection_rank_defect_iff (p q : ι → K)
    (hp : ∃ j,p j≠0) (hq : ∃ j,q j≠0) :
    (∃ a b c : K,(a≠0 ∨ b≠0 ∨ c≠0) ∧
      (∀ x : ι → K, ∀ s : K,
        a*(∑ j,p j*x j)+b*(-(∑ j,q j*x j)+s*(∑ j,q j))+c*s=0)) ↔
      (∃ r : K,r≠0 ∧ ∀ j,p j=r*q j) := by
  constructor
  · rintro ⟨a,b,c,hn,h⟩
    have hh : ∀ j,a*p j=b*q j := by
      intro j
      have he := h (fun k=>if k=j then 1 else 0) 0
      simp [mul_ite,Finset.sum_ite_eq',Finset.mem_univ] at he
      linear_combination he
    have hs : b*(∑ j,q j)+c=0 := by simpa using h (fun _=>0) 1
    have ha:a≠0 := by
      intro he
      obtain ⟨j,hj⟩ := hq
      have hj' := (hh j).symm
      rw [he,zero_mul,mul_eq_zero] at hj'
      have hb := hj'.resolve_right hj
      have hc : c=0 := by simpa [hb] using hs
      simp [he,hb,hc] at hn
    have hb:b≠0 := by
      intro he
      obtain ⟨j,hj⟩ := hp
      have hj' := hh j
      rw [he,zero_mul,mul_eq_zero] at hj'
      exact ha (hj'.resolve_right hj)
    refine ⟨b/a,div_ne_zero hb ha,?_⟩
    intro j
    field_simp
    linear_combination hh j
  · rintro ⟨r,hr,h⟩
    refine ⟨1,r,-r*(∑ j,q j),Or.inl one_ne_zero,?_⟩
    intro x s
    simp only [h,one_mul,mul_assoc,←Finset.mul_sum]
    ring

/-- The actual split algebraic equations with supplied H and log gradient.
The latter is z_j partial_j H in the paper. -/
def SplitSolution (H : (ι → K) → K) (P : (ι → K) → ι → K)
    (u v U V : ι → K) (lam mu t : K) : Prop :=
  H u=0 ∧ H v=0 ∧ (∀ j,P u j=lam) ∧ (∀ j,P v j=mu) ∧
  H U=0 ∧ H V=0 ∧ ∀ j,productEquation u v U V t j=0

theorem actual_axis_solution (H : (ι → K) → K) (P : (ι → K) → ι → K)
    (u : ι → K) (lam : K) (i j : ι) (hij : i≠j)
    (xi eta : K) (hHu : H u=0) (hPu : ∀ k,P u k=lam)
    (h1 : H (fun k=>if k=i then xi else 0)=0)
    (h2 : H (fun k=>if k=j then eta else 0)=0) :
    SplitSolution H P u u (fun k=>if k=i then xi else 0)
      (fun k=>if k=j then eta else 0) lam lam 0 :=
  ⟨hHu,hHu,hPu,hPu,h1,h2,axis_product_witness u u i j hij xi eta⟩

def affineH (h0 : K) (h : ι → K) (z : ι → K) : K :=
  h0+∑ j,h j*z j

def affineLogGradient (h z : ι → K) (j : ι) : K := z j*h j

def affineCritical (h0 : K) (h : ι → K) (j : ι) : K :=
  -h0/((Fintype.card ι : K)*h j)

theorem affine_critical_exact (h0 : K) (h : ι → K)
    (hc : (Fintype.card ι : K)≠0) (hh : ∀ j,h j≠0) :
    affineH h0 h (affineCritical h0 h)=0 ∧
      ∀ j,affineLogGradient h (affineCritical h0 h) j= -h0/(Fintype.card ι : K) := by
  have he : ∀ j,h j*affineCritical h0 h j= -h0/(Fintype.card ι : K) := by
    intro j
    unfold affineCritical
    field_simp [hh j,hc]
  constructor
  · simp [affineH,he]
    field_simp <;> ring
  · intro j
    unfold affineLogGradient
    rw [mul_comm,he]

theorem affine_axis_root (h0 : K) (h : ι → K) (i : ι) (hi : h i≠0) :
    affineH h0 h (fun j=>if j=i then -h0/h i else 0)=0 := by
  simp [affineH,mul_ite,Finset.sum_ite_eq',Finset.mem_univ]
  field_simp <;> ring

/-- Actual degree-one counterexample with any four distinct coordinates.
The coefficient space condition is explicit; no generic incidence formal claim. -/
theorem affine_literal_counterexample (h0 : K) (h : ι → K)
    (h0n : h0≠0) (hc : (Fintype.card ι : K)≠0) (hh : ∀ j,h j≠0)
    (i j k l : ι) (hij : i≠j) (hki : k≠i) (hkj : k≠j)
    (hli : l≠i) (hlj : l≠j) (hkl : k≠l) :
    ∃ u U V : ι → K, ∃ lam : K,
      SplitSolution (affineH h0 h) (affineLogGradient h) u u U V lam lam 0 ∧
      (∀ j,u j≠0) ∧
      ¬ (∀ target : ι → K, ∃ du dv dU dV : ι → K, ∃ dt : K,
        ∀ z,productDifferential u u U V du dv dU dV 0 dt z=target z) := by
  let u := affineCritical h0 h
  let U : ι → K := fun z=>if z=i then -h0/h i else 0
  let V : ι → K := fun z=>if z=j then -h0/h j else 0
  have hu : ∀ z,u z≠0 := by
    intro z
    exact div_ne_zero (neg_ne_zero.mpr h0n) (mul_ne_zero hc (hh z))
  refine ⟨u,U,V,-h0/(Fintype.card ι:K),?_,hu,?_⟩
  · exact actual_axis_solution _ _ _ _ _ _ hij _ _ (affine_critical_exact h0 h hc hh).1
      (affine_critical_exact h0 h hc hh).2 (affine_axis_root h0 h i (hh i))
      (affine_axis_root h0 h j (hh j))
  · apply zero_scale_product_not_surjective u u U V k l hkl
    · simp [U,V,hki,hkj]
    · simp [U,V,hli,hlj]
    · exact mul_ne_zero (hu l) (hu l)

#print axioms product_expansion
#print axioms zero_scale_row
#print axioms zero_scale_product_not_surjective
#print axioms axis_product_witness
#print axioms saturated_elimination
#print axioms reducedRelation_iff
#print axioms saturated_rank_defect_iff
#print axioms torus_product_differential
#print axioms torus_product_zero_iff
#print axioms augmented_projection_rank_defect_iff
#print axioms actual_axis_solution
#print axioms affine_critical_exact
#print axioms affine_axis_root
#print axioms affine_literal_counterexample

end ACSVJacobian
