import PrimeForms.Algebra
import Mathlib.Algebra.Polynomial.BigOperators
namespace PrimeForms
open MvPolynomial
open scoped BigOperators
set_option linter.unusedSectionVars false
variable {K : Type*} [Field K] [CharZero K] {n q : ℕ}

theorem source_homogeneous_scale (F : Form K n) (hF : F.IsHomogeneous q) (a : K) (v : Fin n→K) :
    eval (fun i=>a*v i) F=a^q*eval v F := by
  classical
  rw [←F.support_sum_monomial_coeff]
  simp only [map_sum,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro d hd
  simp only [eval_monomial,mul_pow,Finsupp.prod,Finset.prod_mul_distrib,Finset.prod_pow_eq_pow_sum]
  rw [←hF.degree_eq_sum_deg_support hd]
  ring

theorem slice_degree (F : Form K n) (hF : F.IsHomogeneous q) (v w : Fin n→K) :
    (slice F v w).natDegree≤q := by
  classical
  rw [←F.support_sum_monomial_coeff]
  unfold slice
  simp only [map_sum,eval₂Hom_monomial]
  apply Polynomial.natDegree_sum_le_of_forall_le
  intro d hd
  refine Polynomial.natDegree_mul_le.trans ?_
  rw [Polynomial.natDegree_C,zero_add]
  unfold Finsupp.prod
  refine (Polynomial.natDegree_prod_le _ _).trans ?_
  rw [hF.degree_eq_sum_deg_support hd]
  apply Finset.sum_le_sum
  intro i hi
  exact (Polynomial.natDegree_pow_le_of_le (d i)
    (show (Polynomial.C (v i)+Polynomial.X*Polynomial.C (w i)).natDegree≤1 from by
      apply (Polynomial.natDegree_add_le _ _).trans
      rw [Polynomial.natDegree_C]
      apply max_le (by omega)
      exact Polynomial.natDegree_mul_le.trans (by simp))).trans_eq (Nat.mul_one _)

theorem source_nonradical_intermediate (F : Form K n) (hF : F.IsHomogeneous q) (_hq : 0<q)
    (v : Fin n→K) (hv : eval v F=0) (hn : v∉radical F)
    (S : Set K) (hS : S.Infinite) :
    ∃ w : Fin n→K,(∀ i,w i∈S) ∧ ∃ m,0<m ∧ m<q ∧ (slice F v w).coeff m≠0 := by
  classical
  have hdir : directional F v≠0 := by simpa using hn
  obtain ⟨w,hw,hw0⟩ := source_nonzero_on_grid (directional F v) hdir S hS
  refine ⟨w,hw,?_⟩
  let h := slice F v w
  let g := slice F w v
  have h0 : h.coeff 0=0 := by
    rw [Polynomial.coeff_zero_eq_eval_zero,slice_eval]
    simpa using hv
  have hdeg : h.natDegree≤q := slice_degree F hF v w
  by_contra! hnot
  have hmono : h=Polynomial.C (h.coeff q)*Polynomial.X^q := by
    ext i
    rw [Polynomial.coeff_C_mul_X_pow]
    by_cases he : i=q
    · subst i; simp
    · rw [if_neg he]
      by_cases hi : i=0
      · simpa [hi] using h0
      · by_cases hib : i<q
        · exact hnot i (by omega) hib
        · exact Polynomial.coeff_eq_zero_of_natDegree_lt (by omega)
  have hgval (t : K) (ht : t≠0) : g.eval t=h.coeff q := by
    have hscale := source_homogeneous_scale F hF t (fun i=>v i+t⁻¹*w i)
    have he : (fun i=>t*(v i+t⁻¹*w i))=(fun i=>w i+t*v i) := by
      funext i
      field_simp
      ring
    rw [he,←slice_eval,←slice_eval] at hscale
    change g.eval t=t^q*h.eval t⁻¹ at hscale
    rw [hscale]
    conv_lhs => rw [hmono]
    simp only [Polynomial.eval_mul,Polynomial.eval_C,Polynomial.eval_pow,Polynomial.eval_X]
    rw [←mul_assoc,mul_comm (t^q) (Polynomial.coeff h q),mul_assoc,←mul_pow,mul_inv_cancel₀ ht,one_pow,mul_one]
  have hgc : g=Polynomial.C (h.coeff q) := by
    by_contra hne
    let p := g-Polynomial.C (h.coeff q)
    have hp : p≠0 := sub_ne_zero.mpr hne
    have hset : ({0}ᶜ : Set K).Infinite := by
      simpa only [Set.compl_eq_univ_diff] using (Set.infinite_univ : (Set.univ : Set K).Infinite).diff (Set.finite_singleton (0:K))
    obtain ⟨x,hx,hpx⟩ := univariate_nonzero_on p hp ({0}ᶜ) hset
    have hx0 : x≠0 := hx
    exact hpx (by simp [p,hgval x hx0])
  have hcoeff := directional_eval_coeff_one F w v
  change g.coeff 1=eval w (directional F v) at hcoeff
  rw [hgc] at hcoeff
  simp at hcoeff
  exact hw0 hcoeff.symm

theorem source_slice_factorization (h : Polynomial K) (h0 : h.coeff 0=0)
    (m₀ : ℕ) (hm₀ : h.coeff m₀≠0) :
    ∃ m a u : _, 0<m ∧ m≤m₀ ∧ (a:K)≠0 ∧ (u : Polynomial K).eval 0=0 ∧
      h=Polynomial.C a*Polynomial.X^m*(1+u) := by
  classical
  have hex : ∃ m : ℕ,h.coeff m≠0 := ⟨m₀,hm₀⟩
  let m := Nat.find hex
  have hm : h.coeff m≠0 := Nat.find_spec hex
  have hmle : m≤m₀ := Nat.find_min' hex hm₀
  have hmpos : 0<m := by
    contrapose! hm
    have he : m=0 := by omega
    simp [he,h0]
  have hd : Polynomial.X^m∣h := Polynomial.X_pow_dvd_iff.mpr (fun d hd=>by
    by_contra he
    have hh := Nat.find_min' hex he
    omega)
  obtain ⟨f,hf⟩ := hd
  let a := h.coeff m
  have ha : a≠0 := hm
  have hfc : f.coeff 0=a := by
    have he : h=f*Polynomial.X^m := by rwa [mul_comm] at hf
    rw [show a=h.coeff m from rfl,he]
    simpa only [zero_add] using (Polynomial.coeff_mul_X_pow f m 0).symm
  let u := Polynomial.C a⁻¹*f-1
  have hu : u.eval 0=0 := by
    simp [u,←Polynomial.coeff_zero_eq_eval_zero,hfc,ha]
  refine ⟨m,a,u,hmpos,hmle,ha,hu,?_⟩
  rw [hf]
  have hca : Polynomial.C a*Polynomial.C a⁻¹=1 := by rw [←map_mul,mul_inv_cancel₀ ha,map_one]
  change Polynomial.X^m*f=Polynomial.C a*Polynomial.X^m*(1+(Polynomial.C a⁻¹*f-1))
  calc
    _ = Polynomial.C a*Polynomial.C a⁻¹*(Polynomial.X^m*f) := by rw [hca,one_mul]
    _ = _ := by ring

end PrimeForms

#print axioms PrimeForms.source_homogeneous_scale
#print axioms PrimeForms.slice_degree
#print axioms PrimeForms.source_nonradical_intermediate
#print axioms PrimeForms.source_slice_factorization
