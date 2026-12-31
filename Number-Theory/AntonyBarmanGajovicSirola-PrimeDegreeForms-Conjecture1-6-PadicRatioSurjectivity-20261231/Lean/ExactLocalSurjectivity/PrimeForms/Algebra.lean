import Mathlib.Tactic
import Mathlib.RingTheory.MvPolynomial.Homogeneous
import Mathlib.Algebra.MvPolynomial.PDeriv
import Mathlib.Algebra.Polynomial.Derivative
namespace PrimeForms
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
open scoped BigOperators
open MvPolynomial
variable {K : Type*} [Field K] [CharZero K]
variable {n : ℕ}
abbrev Form (K : Type*) [Field K] (n : ℕ) := MvPolynomial (Fin n) K

noncomputable def directional (F : Form K n) (v : Fin n→K) : Form K n :=
  ∑ i, C (v i)*pderiv i F

noncomputable def radical (F : Form K n) : Submodule K (Fin n→K) where
  carrier := {v | directional F v=0}
  zero_mem' := by simp [directional]
  add_mem' := by
    intro u v hu hv
    change directional F u=0 at hu
    change directional F v=0 at hv
    change directional F (u+v)=0
    simp only [directional,Pi.add_apply,map_add,add_mul,Finset.sum_add_distrib] at hu hv ⊢
    rw [hu,hv,add_zero]
  smul_mem' := by
    intro a v hv
    change directional F v=0 at hv
    change directional F (a • v)=0
    simp only [directional,Pi.smul_apply,smul_eq_mul,map_mul,mul_assoc,←Finset.mul_sum] at hv ⊢
    rw [hv,mul_zero]

@[simp] theorem mem_radical (F : Form K n) (v : Fin n→K) : v∈radical F ↔ directional F v=0 := Iff.rfl

noncomputable def slice (F : Form K n) (v w : Fin n→K) : Polynomial K :=
  eval₂Hom Polynomial.C (fun i=>Polynomial.C (v i)+Polynomial.X*Polynomial.C (w i)) F

theorem slice_eval (F : Form K n) (v w : Fin n→K) (t : K) :
    (slice F v w).eval t=eval (fun i=>v i+t*w i) F := by
  unfold slice
  induction F using MvPolynomial.induction_on with
  | C a => simp
  | add f g ihf ihg => rw [map_add,Polynomial.eval_add,ihf,ihg,map_add]
  | mul_X f i ih =>
    rw [map_mul,Polynomial.eval_mul,ih,eval₂Hom_X',map_mul,eval_X]
    simp only [Polynomial.eval_add,Polynomial.eval_C,Polynomial.eval_mul,Polynomial.eval_X]

theorem derivative_slice (F : Form K n) (v w : Fin n→K) :
    Polynomial.derivative (slice F v w)=slice (directional F w) v w := by
  classical
  induction F using MvPolynomial.induction_on with
  | C a => simp [slice,directional,pderiv_C]
  | add f g ihf ihg =>
    simp only [slice,map_add,Polynomial.derivative_add] at ihf ihg ⊢
    rw [ihf,ihg,←map_add]
    congr 1
    simp [directional,map_add,mul_add,Finset.sum_add_distrib]
  | mul_X f j ih =>
    have hd : directional (f*X j) w=directional f w*X j+f*C (w j) := by
      unfold directional
      simp only [pderiv_mul,pderiv_X,Pi.single_apply,smul_eq_mul,mul_add,Finset.sum_add_distrib]
      rw [Finset.sum_mul]
      congr 1
      · apply Finset.sum_congr rfl; intro i hi; ring
      · rw [Finset.sum_eq_single j]
        · simp; ring
        · intro i hi hij; simp [Ne.symm hij]
        · simp
    rw [hd]
    simp only [slice,map_add,map_mul,eval₂Hom_X,eval₂Hom_C,Polynomial.derivative_mul,Polynomial.derivative_add,
      Polynomial.derivative_C,Polynomial.derivative_X,one_mul,mul_zero,add_zero] at ih ⊢
    rw [ih,eval₂Hom_X']
    simp

theorem directional_eval_coeff_one (F : Form K n) (v w : Fin n→K) :
    (slice F v w).coeff 1=eval v (directional F w) := by
  have h := congrArg (fun p : Polynomial K=>p.eval 0) (derivative_slice F v w)
  change (Polynomial.derivative (slice F v w)).eval 0=(slice (directional F w) v w).eval 0 at h
  rw [slice_eval] at h
  simpa [←Polynomial.coeff_zero_eq_eval_zero,Polynomial.coeff_derivative] using h

theorem univariate_nonzero_on (p : Polynomial K) (hp : p≠0) (S : Set K) (hS : S.Infinite) :
    ∃ x∈S,p.eval x≠0 := by
  classical
  by_contra! h
  apply hS
  apply Set.Finite.subset (Set.toFinite (↑p.roots.toFinset : Set K))
  intro x hx
  exact Multiset.mem_toFinset.mpr ((Polynomial.mem_roots hp).mpr (h x hx))

theorem source_nonzero_on_grid (F : Form K n) (hF : F≠0) (S : Set K) (hS : S.Infinite) :
    ∃ w : Fin n→K,(∀ i,w i∈S) ∧ eval w F≠0 := by
  classical
  induction n with
  | zero =>
    let w : Fin 0→K := fun i=>Fin.elim0 i
    refine ⟨w,fun i=>Fin.elim0 i,?_⟩
    intro h
    apply hF
    ext d
    have hd : d=0 := Subsingleton.elim _ _
    subst d
    have he : w=0 := Subsingleton.elim _ _
    rw [he,eval_zero,constantCoeff_eq] at h
    simpa using h
  | succ n ih =>
    let g := finSuccEquiv K n F
    have hg : g≠0 := fun h=>hF ((finSuccEquiv K n).injective (h.trans (map_zero _).symm))
    have hex : ∃ i : ℕ,g.coeff i≠0 := by
      by_contra! h
      apply hg; ext i; simp [h]
    obtain ⟨i,hi⟩ := hex
    obtain ⟨v,hv,hv0⟩ := ih (g.coeff i) hi
    let h := Polynomial.map (eval v) g
    have hh : h≠0 := by
      intro he
      apply hv0
      rw [←Polynomial.coeff_map,show Polynomial.map (eval v) g=h from rfl,he,Polynomial.coeff_zero]
    obtain ⟨x,hx,hx0⟩ := univariate_nonzero_on h hh S hS
    refine ⟨Fin.cons x v,?_,?_⟩
    · intro j; exact Fin.cases hx hv j
    · rw [eval_eq_eval_mv_eval' v x F]
      exact hx0

theorem source_radical_translation (F : Form K n) (v : Fin n→K) :
    v∈radical F ↔ ∀ x : Fin n→K,∀ t : K,eval (fun i=>x i+t*v i) F=eval x F := by
  constructor
  · intro hv x t
    have h : Polynomial.derivative (slice F x v)=0 := by rw [derivative_slice,(mem_radical F v).mp hv,slice,map_zero]
    have he := Polynomial.eq_C_of_derivative_eq_zero h
    rw [←slice_eval,he,Polynomial.eval_C]
    have hh := slice_eval F x v 0
    simpa [←Polynomial.coeff_zero_eq_eval_zero] using hh
  · intro h
    by_contra! hn
    have hainf : (Set.univ : Set K).Infinite := Set.infinite_univ
    obtain ⟨w,_,hw⟩ := source_nonzero_on_grid (directional F v) (by simpa using hn) Set.univ hainf
    have he : slice F w v=Polynomial.C (eval w F) := by
      apply Polynomial.funext
      intro t
      rw [slice_eval,Polynomial.eval_C,h]
    have hh := directional_eval_coeff_one F w v
    rw [he,Polynomial.coeff_C] at hh
    simp at hh
    exact hw hh.symm

end PrimeForms

#print axioms PrimeForms.mem_radical
#print axioms PrimeForms.slice_eval
#print axioms PrimeForms.derivative_slice
#print axioms PrimeForms.directional_eval_coeff_one
#print axioms PrimeForms.univariate_nonzero_on
#print axioms PrimeForms.source_nonzero_on_grid
#print axioms PrimeForms.source_radical_translation
