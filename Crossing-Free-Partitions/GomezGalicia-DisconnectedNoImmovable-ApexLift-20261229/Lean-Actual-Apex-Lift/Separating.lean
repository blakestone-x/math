import NoIsolated
import Mathlib.Algebra.Polynomial.Roots
namespace ApexLift
open scoped BigOperators
variable {C : Type*} [Fintype C] [DecidableEq C] {d : ℕ}

noncomputable def dotPoly (u : Fin d→ℝ) : Polynomial ℝ :=
  ∑ j,Polynomial.C (u j)*Polynomial.X^j.val

theorem dotPoly_coeff (u : Fin d→ℝ) (j : Fin d) :
    (dotPoly u).coeff j.val=u j := by
  classical
  rw [dotPoly,Polynomial.finset_sum_coeff]
  simp_rw [Polynomial.coeff_C_mul_X_pow]
  rw [Finset.sum_eq_single j]
  · simp
  · intro b _ hne
    rw [if_neg (fun he=>hne (Fin.ext he.symm))]
  · simp

theorem dotPoly_injective : Function.Injective (dotPoly (d:=d)) := by
  intro u v he
  funext j
  have hh:=congrArg (fun p:Polynomial ℝ=>p.coeff j.val) he
  simpa only [dotPoly_coeff] using hh

noncomputable def dotLinear (t : ℝ) : (Fin d→ℝ)→ₗ[ℝ] ℝ :=
  ∑ j:Fin d,t^j.val • LinearMap.proj j

theorem dotLinear_eval (t : ℝ) (u : Fin d→ℝ) :
    dotLinear t u=(dotPoly u).eval t := by
  rw [dotLinear,dotPoly,LinearMap.sum_apply]
  simp only [Polynomial.eval_finset_sum,LinearMap.smul_apply,LinearMap.proj_apply,smul_eq_mul,Polynomial.eval_mul,Polynomial.eval_C,Polynomial.eval_pow,Polynomial.eval_X]
  apply Finset.sum_congr rfl
  intro j _
  ring

theorem separating_linear_exists (p : C→Fin d→ℝ) (hp : Function.Injective p) :
    ∃ L : (Fin d→ℝ)→ₗ[ℝ] ℝ, Function.Injective (L∘p) := by
  classical
  let f : C×C→Polynomial ℝ:=fun a=>dotPoly (p a.1)-dotPoly (p a.2)
  let bad : Finset ℝ:=Finset.univ.biUnion (fun a:C×C=>(f a).roots.toFinset)
  obtain ⟨t,ht⟩:=Finset.exists_notMem bad
  refine ⟨dotLinear t,?_⟩
  intro a b he
  by_contra hab
  have hn : f (a,b)≠0 := sub_ne_zero.mpr (fun h=>hab (hp (dotPoly_injective h)))
  have hz : (f (a,b)).eval t=0 := by
    change dotLinear t (p a)=dotLinear t (p b) at he
    rw [dotLinear_eval,dotLinear_eval] at he
    simp [f,he]
  have hroot : t∈(f (a,b)).roots := (Polynomial.mem_roots hn).mpr hz
  exact ht (Finset.mem_biUnion.mpr ⟨(a,b),Finset.mem_univ _,Multiset.mem_toFinset.mpr hroot⟩)

end ApexLift
#print axioms ApexLift.dotPoly
#print axioms ApexLift.dotPoly_coeff
#print axioms ApexLift.dotPoly_injective
#print axioms ApexLift.dotLinear
#print axioms ApexLift.dotLinear_eval
#print axioms ApexLift.separating_linear_exists
