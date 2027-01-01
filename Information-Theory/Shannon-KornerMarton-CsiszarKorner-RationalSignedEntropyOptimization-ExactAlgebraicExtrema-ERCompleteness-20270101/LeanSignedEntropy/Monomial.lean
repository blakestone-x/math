import Algebra
namespace SignedEntropy
open scoped BigOperators

theorem clear_denominator {A:Type*} [Fintype A] (q:A→ℚ) :
    ∃D:ℕ,0<D ∧ ∃e:A→ℤ,∀i,(D:ℝ)*(q i:ℝ)=(e i:ℝ) := by
  classical
  let D:ℕ:=∏i,(q i).den
  have hD:0<D:=Finset.prod_pos (fun i _=>(q i).den_pos)
  have H (i:A):∃e:ℤ,(D:ℝ)*(q i:ℝ)=(e:ℝ) := by
    have hd:(q i).den∣D:=Finset.dvd_prod_of_mem _ (Finset.mem_univ i)
    obtain ⟨k,hk⟩:=hd
    refine ⟨(k:ℤ)*(q i).num,?_⟩
    rw [hk,Nat.cast_mul,Int.cast_mul,Int.cast_natCast,mul_comm ((q i).den:ℝ),mul_assoc,denominator_mul]
  exact ⟨D,hD,fun i=>Classical.choose (H i),fun i=>Classical.choose_spec (H i)⟩

variable {J I L:Type*} [Fintype J] [Fintype I] [Fintype L]

noncomputable def logFamily (S:J→Finset I) (z:J→I→ℝ) (α:L→ℝ)
    (c:J→I→ℝ) (d:L→ℝ):ℝ :=
  (∑j,∑i∈S j,c j i*Real.log (z j i))+(∑l,d l*Real.log (α l))

omit [Fintype I] in
theorem scaled_log_family (S:J→Finset I) (z:J→I→ℝ) (α:L→ℝ) (c:J→I→ℝ) (d:L→ℝ)
    (D:ℕ) (e:J→I→ℤ) (f:L→ℤ)
    (hp:∀j i,i∈S j→0<z j i) (hα:∀l,0<α l)
    (he:∀j i,i∈S j→(D:ℝ)*c j i=(e j i:ℝ)) (hf:∀l,(D:ℝ)*d l=(f l:ℝ)):
    Real.exp ((D:ℝ)*logFamily S z α c d)=
      (∏j,∏i∈S j,z j i^e j i)*(∏l,α l^f l) := by
  unfold logFamily
  rw [mul_add,Real.exp_add,Finset.mul_sum,Finset.mul_sum]
  congr 1
  · rw [Real.exp_sum]
    apply Finset.prod_congr rfl
    intro j _
    rw [Finset.mul_sum]
    have H:(∑i∈S j,(D:ℝ)*(c j i*Real.log (z j i)))=
      ∑i∈S j,(e j i:ℝ)*Real.log (z j i) := by
      apply Finset.sum_congr rfl
      intro i hi
      rw [←mul_assoc,he j i hi]
    rw [H,exp_integer_logsum _ _ _ (hp j)]
  · have H:(∑l,(D:ℝ)*(d l*Real.log (α l)))=∑l,(f l:ℝ)*Real.log (α l) := by
      apply Finset.sum_congr rfl
      intro l _
      rw [←mul_assoc,hf l]
    rw [H,exp_integer_logsum _ _ _ (fun l _=>hα l)]

omit [Fintype I] in
theorem log_family_zero_iff (S:J→Finset I) (z:J→I→ℝ) (α:L→ℝ) (c:J→I→ℝ) (d:L→ℝ)
    (D:ℕ) (e:J→I→ℤ) (f:L→ℤ) (hD:0<D)
    (hp:∀j i,i∈S j→0<z j i) (hα:∀l,0<α l)
    (he:∀j i,i∈S j→(D:ℝ)*c j i=(e j i:ℝ)) (hf:∀l,(D:ℝ)*d l=(f l:ℝ)) :
    logFamily S z α c d=0 ↔
      (∏j,∏i∈S j,z j i^e j i)*(∏l,α l^f l)=1 := by
  rw [←scaled_log_family S z α c d D e f hp hα he hf]
  rw [←Real.exp_zero,Real.exp_eq_exp]
  have hD':(D:ℝ)≠0:=by positivity
  exact ⟨fun hz=>by rw [hz,mul_zero],fun hz=>(mul_eq_zero.mp hz).resolve_left hD'⟩

variable {X:Type*} [AddCommGroup X] [Module ℝ X]

omit [Fintype I] in
theorem tangent_log_family (S:J→Finset I) (a:J→ℝ) (p:J→I→Aff X)
    (b:L→Aff X) (α:L→ℝ) (x v:X) :
    tangent S a p b α x v=logFamily S (fun j i=>value (p j i) x) α
       (fun j i=>-a j*(p j i).1 v) (fun l=>(b l).1 v) := by
  unfold tangent logFamily
  simp_rw [Finset.mul_sum,mul_assoc]

omit [Fintype I] in
theorem reference_log_family (S:J→Finset I) (a:J→ℝ) (p:J→I→Aff X)
    (b:L→Aff X) (α:L→ℝ) (x x₀:X) :
    reference S a p b α x x₀=logFamily S (fun j i=>value (p j i) x) α
       (fun j i=>-a j*value (p j i) x₀) (fun l=>value (b l) x₀) := by
  unfold reference logFamily
  simp_rw [Finset.mul_sum,mul_assoc]

omit [Fintype I] in
theorem stationary_monomial (S:J→Finset I) (a:J→ℝ) (p:J→I→Aff X)
    (b:L→Aff X) (α:L→ℝ) (x v:X) (D:ℕ) (hD:0<D) (e:J→I→ℤ) (f:L→ℤ)
    (hp:∀j i,i∈S j→0<value (p j i) x) (hα:∀l,0<α l)
    (he:∀j i,i∈S j→(D:ℝ)*(-a j*(p j i).1 v)=(e j i:ℝ))
    (hf:∀l,(D:ℝ)*(b l).1 v=(f l:ℝ)) :
    tangent S a p b α x v=0 ↔ (∏j,∏i∈S j,(value (p j i) x)^e j i)*(∏l,α l^f l)=1 := by
  rw [tangent_log_family]
  exact log_family_zero_iff _ _ _ _ _ D e f hD hp hα he hf

theorem critical_value_graph {κ:Type*} (S:J→Finset I) (a:J→ℝ) (p:J→I→Aff X)
    (b:L→Aff X) (α:L→ℝ) (x x₀:X) (basis:κ→X)
    (hzero:∀j i,i∉S j→value (p j i) x=0)
    (href:x-x₀∈Submodule.span ℝ (Set.range basis))
    (hcrit:∀k,tangent S a p b α x (basis k)=0)
    (D:ℕ) (hD:0<D) (e:J→I→ℤ) (f:L→ℤ)
    (hp:∀j i,i∈S j→0<value (p j i) x) (hα:∀l,0<α l)
    (he:∀j i,i∈S j→(D:ℝ)*(-a j*value (p j i) x₀)=(e j i:ℝ))
    (hf:∀l,(D:ℝ)*value (b l) x₀=(f l:ℝ)) (u:ℝ) (hu:0<u) :
    u=Real.exp (objective a p b α x) ↔
      u^D=(∏j,∏i∈S j,(value (p j i) x)^e j i)*(∏l,α l^f l) := by
  have H:Real.exp (objective a p b α x)^D =
      (∏j,∏i∈S j,(value (p j i) x)^e j i)*(∏l,α l^f l) := by
    rw [←Real.exp_nat_mul,critical_reference S a p b α x x₀ basis hzero href hcrit,reference_log_family]
    exact scaled_log_family _ _ _ _ _ D e f hp hα he hf
  rw [←H]
  constructor
  · intro h; rw [h]
  · intro h
    have Hlog:=congrArg Real.log h
    rw [Real.log_pow,Real.log_pow,Real.log_exp] at Hlog
    have hD':(D:ℝ)≠0:=by positivity
    have HE:=mul_left_cancel₀ hD' Hlog
    rw [←HE,Real.exp_log hu]

end SignedEntropy

#print axioms SignedEntropy.clear_denominator
#print axioms SignedEntropy.scaled_log_family
#print axioms SignedEntropy.log_family_zero_iff
#print axioms SignedEntropy.tangent_log_family
#print axioms SignedEntropy.reference_log_family
#print axioms SignedEntropy.stationary_monomial
#print axioms SignedEntropy.critical_value_graph
