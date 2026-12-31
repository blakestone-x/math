import PrimeForms.HenselImage
namespace PrimeForms
open MvPolynomial
open scoped BigOperators
set_option linter.unusedSectionVars false
variable (p : ℕ) [Fact (Nat.Prime p)]
local notation "Q" => Padic p
local notation "Z" => PadicInt p

theorem source_local_padic_surjectivity {n q : ℕ} (hq : Nat.Prime q) (F : Form Q n)
    (hF : F.IsHomogeneous q) (v : Fin n→Q) (hv : eval v F=0) (hn : v∉radical F) :
    ∀ z : Q,Ratio F (PadicInt.subring p) z := by
  classical
  let R := PadicInt.subring p
  obtain ⟨b,hb,hbv⟩ := integral_scale_vector p v
  let v' : Fin n→Q := fun i=>b*v i
  have hv' : eval v' F=0 := by
    change eval (fun i=>b*v i) F=0
    rw [source_homogeneous_scale F hF,hv,mul_zero]
  have hn' : v'∉radical F := by
    intro h
    have hh := (radical F).smul_mem b⁻¹ h
    have he : b⁻¹ • v'=v := by
      funext i
      change b⁻¹*(b*v i)=v i
      rw [←mul_assoc,inv_mul_cancel₀ hb,one_mul]
    exact hn (he ▸ hh)
  obtain ⟨w,hw,m₀,hm₀,hlt,hcoeff⟩ := source_nonradical_intermediate F hF hq.pos v' hv' hn' (↑R : Set Q) (integral_infinite p)
  have hz0 : (slice F v' w).coeff 0=0 := by
    rw [Polynomial.coeff_zero_eq_eval_zero,slice_eval]
    simpa using hv'
  obtain ⟨m,a,u,hm,hmle,ha,hU,hfact⟩ := source_slice_factorization (slice F v' w) hz0 m₀ hcoeff
  have hmq : m.Coprime q := prime_coprime q m hq hm (hmle.trans_lt hlt)
  obtain ⟨c,hc,hc1,hi,ho⟩ := source_monomial_image p m hm a u hU
  have hC : c∈R := hc1
  let vec : Z→Fin n→Q := fun s i=>v' i+(c*(s:Q))*w i
  have hvec (s : Z) (i : Fin n) : vec s i∈R := by
    change v' i+(c*(s:Q))*w i∈R
    exact R.add_mem (hbv i) (R.mul_mem (R.mul_mem hC s.2) (hw i))
  have heval (s : Z) :
      eval (vec s) F=a*(c*(s:Q))^m*(1+u.eval (c*(s:Q))) := by
    change eval (fun i=>v' i+(c*(s:Q))*w i) F=_
    rw [←slice_eval,hfact]
    simp [Polynomial.eval_mul,Polynomial.eval_pow,Polynomial.eval_X]
  have hvalues (z : Z) : ∃ s : Z,eval (vec s) F=a*c^m*(z:Q)^m := by
    obtain ⟨s,hs⟩ := hi z
    exact ⟨s,(heval s).trans hs⟩
  have hA : a*c^m≠0 := mul_ne_zero ha (pow_ne_zero _ hc)
  have hpower (z : Q) (hz : z≠0) : Ratio F R (z^m) := by
    obtain ⟨A,B,hAint,hBint,hAz,hBz,hzAB⟩ := padic_fraction p z hz
    obtain ⟨s,hs⟩ := hvalues (⟨A,hAint⟩ : Z)
    obtain ⟨t,ht⟩ := hvalues (⟨B,hBint⟩ : Z)
    change eval (vec s) F=a*c^m*A^m at hs
    change eval (vec t) F=a*c^m*B^m at ht
    refine ⟨vec s,vec t,hvec s,hvec t,?_,?_⟩
    · rw [ht]
      exact mul_ne_zero hA (pow_ne_zero _ hBz)
    · rw [hs,ht,hzAB,div_pow]
      field_simp
  have hzero : Ratio F R 0 := by
    obtain ⟨t,ht⟩ := hvalues (1:Z)
    have ht' : eval (vec t) F=a*c^m := by simpa using ht
    exact ⟨v',vec t,hbv,hvec t,ht' ▸ hA,by rw [hv',zero_div]⟩
  exact source_coprime_ratio F hF R (padic_fraction p) m hmq hpower hzero

end PrimeForms

#print axioms PrimeForms.source_local_padic_surjectivity
