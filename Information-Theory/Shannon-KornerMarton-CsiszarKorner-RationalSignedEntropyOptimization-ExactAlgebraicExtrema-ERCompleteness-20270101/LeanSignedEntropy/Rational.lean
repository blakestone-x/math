import Monomial
namespace SignedEntropy
open scoped BigOperators
variable {M:Type*} [Fintype M]

structure RationalAffine (M:Type*) where
  coeff:M→ℚ
  bias:ℚ

noncomputable def RationalAffine.linear (g:RationalAffine M) : (M→ℝ)→ₗ[ℝ]ℝ where
  toFun x:=∑i,(g.coeff i:ℝ)*x i
  map_add' x y:=by
    simp only [Pi.add_apply,mul_add,Finset.sum_add_distrib]
  map_smul' r x:=by
    simp only [Pi.smul_apply,smul_eq_mul,RingHom.id_apply]
    simp_rw [show ∀z w:ℝ,z*(r*w)=r*(z*w) from fun z w=>by ring,←Finset.mul_sum]

noncomputable def RationalAffine.toAff (g:RationalAffine M) : Aff (M→ℝ) := ⟨g.linear,(g.bias:ℝ)⟩

def RationalAffine.ratValue (g:RationalAffine M) (x:M→ℚ):ℚ := (∑i,g.coeff i*x i)+g.bias
def RationalAffine.ratLinear (g:RationalAffine M) (x:M→ℚ):ℚ := ∑i,g.coeff i*x i

theorem rational_value (g:RationalAffine M) (x:M→ℚ) :
    value g.toAff (fun i=>(x i:ℝ))=(g.ratValue x:ℝ) := by
  unfold value RationalAffine.toAff RationalAffine.ratValue RationalAffine.linear
  push_cast
  rfl

theorem rational_line (g:RationalAffine M) (v:M→ℚ) :
    g.toAff.1 (fun i=>(v i:ℝ))=(g.ratLinear v:ℝ) := by
  unfold RationalAffine.toAff RationalAffine.ratLinear RationalAffine.linear
  push_cast
  rfl

theorem algebraic_sum {A:Type*} (s:Finset A) (z:A→ℝ) (h:∀i∈s,IsAlgebraic ℚ (z i)) :
    IsAlgebraic ℚ (∑i∈s,z i) := by
  classical
  induction s using Finset.induction_on with
  | empty=>simpa using (isAlgebraic_zero : IsAlgebraic ℚ (0:ℝ))
  | insert i s hi ih=>
    rw [Finset.sum_insert hi]
    exact (h i (Finset.mem_insert_self _ _)).add (ih (fun j hj=>h j (Finset.mem_insert_of_mem hj)))

theorem algebraic_rat (q:ℚ):IsAlgebraic ℚ (q:ℝ):=isAlgebraic_algebraMap q

theorem rational_affine_algebraic (g:RationalAffine M) (x:M→ℝ)
    (hx:∀i,IsAlgebraic ℚ (x i)) : IsAlgebraic ℚ (value g.toAff x) := by
  change IsAlgebraic ℚ ((∑i,(g.coeff i:ℝ)*x i)+(g.bias:ℝ))
  exact (algebraic_sum _ _ (fun i _=>(algebraic_rat (g.coeff i)).mul (hx i))).add (algebraic_rat g.bias)

variable {J I L:Type*} [Fintype J] [Fintype I] [Fintype L]

theorem rational_critical_exp_algebraic {κ:Type*} (S:J→Finset I) (a:J→ℚ)
    (p:J→I→RationalAffine M) (b:L→RationalAffine M) (α:L→ℝ) (x:M→ℝ) (x₀:M→ℚ) (basis:κ→(M→ℝ))
    (hzero:∀j i,i∉S j→value (p j i).toAff x=0)
    (href:x-(fun i=>(x₀ i:ℝ))∈Submodule.span ℝ (Set.range basis))
    (hcrit:∀k,tangent S (fun j=>(a j:ℝ)) (fun j i=>(p j i).toAff) (fun l=>(b l).toAff) α x (basis k)=0)
    (hpos:∀j i,i∈S j→0<value (p j i).toAff x) (hα:∀l,0<α l)
    (hx:∀i,IsAlgebraic ℚ (x i)) (hAlgα:∀l,IsAlgebraic ℚ (α l)) :
    IsAlgebraic ℚ (Real.exp (objective (fun j=>(a j:ℝ)) (fun j i=>(p j i).toAff) (fun l=>(b l).toAff) α x)) := by
  apply critical_exp_algebraic S _ _ _ α x (fun i=>(x₀ i:ℝ)) basis
    (fun j i=>-a j*(p j i).ratValue x₀) (fun l=>(b l).ratValue x₀) hzero href hcrit hpos hα
  · exact fun j i _=>rational_affine_algebraic (p j i) x hx
  · exact hAlgα
  · intro j i _
    rw [rational_value]
    push_cast
    rfl
  · intro l
    exact rational_value (b l) x₀

theorem rational_tangent_exponents (a:J→ℚ) (p:J→I→RationalAffine M) (b:L→RationalAffine M) (v:M→ℚ) :
    ∃D:ℕ,0<D ∧ ∃e:J→I→ℤ,∃f:L→ℤ,
      (∀j i,(D:ℝ)*(-(a j:ℝ)*(p j i).toAff.1 (fun k=>(v k:ℝ)))=(e j i:ℝ)) ∧
      (∀l,(D:ℝ)*(b l).toAff.1 (fun k=>(v k:ℝ))=(f l:ℝ)) := by
  let q:Sum (J×I) L→ℚ:=Sum.elim (fun z=>-a z.1*(p z.1 z.2).ratLinear v) (fun l=>(b l).ratLinear v)
  obtain ⟨D,hD,e,H⟩:=clear_denominator q
  refine ⟨D,hD,(fun j i=>e (Sum.inl (j,i))),(fun l=>e (Sum.inr l)),?_,?_⟩
  · intro j i
    have H':=(H (Sum.inl (j,i)))
    change (D:ℝ)*((-a j*(p j i).ratLinear v:ℚ):ℝ)=_ at H'
    rw [rational_line]
    push_cast at H'
    exact H'
  · intro l
    rw [rational_line]
    exact H (Sum.inr l)

theorem rational_reference_exponents (a:J→ℚ) (p:J→I→RationalAffine M) (b:L→RationalAffine M) (x₀:M→ℚ) :
    ∃D:ℕ,0<D ∧ ∃e:J→I→ℤ,∃f:L→ℤ,
      (∀j i,(D:ℝ)*(-(a j:ℝ)*value (p j i).toAff (fun k=>(x₀ k:ℝ)))=(e j i:ℝ)) ∧
      (∀l,(D:ℝ)*value (b l).toAff (fun k=>(x₀ k:ℝ))=(f l:ℝ)) := by
  let q:Sum (J×I) L→ℚ:=Sum.elim (fun z=>-a z.1*(p z.1 z.2).ratValue x₀) (fun l=>(b l).ratValue x₀)
  obtain ⟨D,hD,e,H⟩:=clear_denominator q
  refine ⟨D,hD,(fun j i=>e (Sum.inl (j,i))),(fun l=>e (Sum.inr l)),?_,?_⟩
  · intro j i
    have H':=(H (Sum.inl (j,i)))
    change (D:ℝ)*((-a j*(p j i).ratValue x₀:ℚ):ℝ)=_ at H'
    rw [rational_value]
    push_cast at H'
    exact H'
  · intro l
    rw [rational_value]
    exact H (Sum.inr l)

end SignedEntropy

#print axioms SignedEntropy.rational_value
#print axioms SignedEntropy.rational_line
#print axioms SignedEntropy.algebraic_sum
#print axioms SignedEntropy.algebraic_rat
#print axioms SignedEntropy.rational_affine_algebraic
#print axioms SignedEntropy.rational_critical_exp_algebraic
#print axioms SignedEntropy.rational_tangent_exponents
#print axioms SignedEntropy.rational_reference_exponents
