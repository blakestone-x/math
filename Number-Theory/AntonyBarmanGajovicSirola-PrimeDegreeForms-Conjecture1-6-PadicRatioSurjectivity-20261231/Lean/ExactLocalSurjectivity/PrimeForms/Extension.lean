import PrimeForms.Local
import Mathlib.RingTheory.MvPolynomial.Basic
namespace PrimeForms
open MvPolynomial
open scoped BigOperators
set_option linter.unusedSectionVars false
variable {K E : Type*} [Field K] [CharZero K] [Field E] [CharZero E] {n q : ℕ}

noncomputable def dirLinear (F : Form K n) : (Fin n→K)→ₗ[K] Form K n where
  toFun := directional F
  map_add' u v := by simp [directional,Pi.add_apply,map_add,add_mul,Finset.sum_add_distrib]
  map_smul' a v := by
    simp only [directional,Pi.smul_apply,smul_eq_mul,map_mul,mul_assoc,←Finset.mul_sum,RingHom.id_apply]
    rw [Algebra.smul_def]
    rfl

theorem dirLinear_single (F : Form K n) (i : Fin n) :
    dirLinear F (Pi.single i 1)=pderiv i F := by
  change directional F (Pi.single i 1)=_
  unfold directional
  rw [Finset.sum_eq_single i]
  · simp
  · intro j hj hji; simp [hji]
  · simp

theorem dir_ker (F : Form K n) : LinearMap.ker (dirLinear F)=radical F := by rfl

noncomputable def liftLinear (f : K→+*E) (A : Form K n→ₗ[K] (Fin n→K)) :
    Form E n→ₗ[E] (Fin n→E) :=
  (basisMonomials (Fin n) E).constr E (fun d j=>f (A (monomial d 1) j))

theorem liftLinear_on_map (f : K→+*E) (A : Form K n→ₗ[K] (Fin n→K)) (G : Form K n) :
    liftLinear f A (map f G)=fun j=>f (A G j) := by
  classical
  rw [←G.support_sum_monomial_coeff]
  simp only [map_sum, map_monomial]
  funext j
  simp only [Finset.sum_apply,map_sum]
  apply Finset.sum_congr rfl
  intro d hd
  have h1 : monomial d (coeff d G)=coeff d G • monomial d 1 := by simp [MvPolynomial.smul_monomial]
  have h2 : monomial d (f (coeff d G))=f (coeff d G) • monomial d 1 := by simp [MvPolynomial.smul_monomial]
  rw [h1,h2,map_smul,map_smul]
  have he : liftLinear f A (monomial d 1)=fun j=>f (A (monomial d 1) j) := by
    unfold liftLinear
    simpa only [coe_basisMonomials] using (basisMonomials (Fin n) E).constr_basis E (fun d j=>f (A (monomial d 1) j)) d
  rw [he]
  simp

theorem source_full_radical_scalar_extension (F : Form K n) (f : K→+*E)
    (hF : radical F=⊥) : radical (map f F)=⊥ := by
  classical
  have hk : LinearMap.ker (dirLinear F)=⊥ := (dir_ker F).trans hF
  obtain ⟨A,hA⟩ := (dirLinear F).exists_leftInverse_of_injective hk
  have hA' (i : Fin n) : A (pderiv i F)=Pi.single i 1 := by
    have h := congrArg (fun l : (Fin n→K)→ₗ[K] (Fin n→K)=>l (Pi.single i 1)) hA
    change A (dirLinear F (Pi.single i 1))=Pi.single i 1 at h
    rwa [dirLinear_single] at h
  apply le_antisymm _ bot_le
  intro v hv
  rw [Submodule.mem_bot]
  have hd : directional (map f F) v=0 := hv
  have hdir : directional (map f F) v=∑ i,v i • map f (pderiv i F) := by
    unfold directional
    apply Finset.sum_congr rfl
    intro i hi
    rw [pderiv_map]
    simp [Algebra.smul_def]
  rw [hdir] at hd
  have he := congrArg (liftLinear f A) hd
  simp only [map_sum,map_smul,map_zero,liftLinear_on_map,hA'] at he
  funext j
  have hh := congrFun he j
  simp only [Finset.sum_apply,Pi.smul_apply,smul_eq_mul,Pi.zero_apply] at hh
  rw [Finset.sum_eq_single j] at hh
  · simpa using hh
  · intro i hi hij; simp [Ne.symm hij]
  · simp

theorem source_nonradical_lift {r : ℕ} (F : Form K n) (G : Form K r)
    (L : (Fin n→K)→ₗ[K] (Fin r→K)) (hL : Function.Surjective L)
    (hrep : ∀ x,eval x F=eval (L x) G) (y : Fin r→K)
    (hy : eval y G=0) (hn : y∉radical G) :
    ∃ v : Fin n→K,eval v F=0 ∧ v∉radical F := by
  obtain ⟨v,hv⟩ := hL y
  refine ⟨v,by rw [hrep,hv,hy],?_⟩
  intro h
  apply hn
  apply (source_radical_translation G y).mpr
  intro z t
  obtain ⟨x,hx⟩ := hL z
  have hh := (source_radical_translation F v).mp h x t
  rw [hrep,hrep] at hh
  change eval (L (x+t • v)) G=eval (L x) G at hh
  rw [map_add,map_smul,hv,hx] at hh
  exact hh

end PrimeForms

#print axioms PrimeForms.dirLinear_single
#print axioms PrimeForms.dir_ker
#print axioms PrimeForms.liftLinear_on_map
#print axioms PrimeForms.source_full_radical_scalar_extension
#print axioms PrimeForms.source_nonradical_lift
