import PrimeForms.Padic
namespace PrimeForms
open Polynomial
open scoped BigOperators
set_option linter.unusedSectionVars false
variable (p : ℕ) [Fact (Nat.Prime p)]
local notation "Q" => Padic p
local notation "Z" => PadicInt p

theorem norm_add_dom {a b : Z} (h : ‖b‖<‖a‖) : ‖a+b‖=‖a‖ := by
  rw [PadicInt.norm_add_eq_max_of_ne (ne_of_gt h),max_eq_left h.le]

theorem norm_natCast_pos (m : ℕ) (hm : 0<m) : 0<‖(m:Z)‖ := by
  apply norm_pos_iff.mpr
  intro he
  have h := congrArg (fun x : Z => (x:Q)) he
  simp at h
  omega

theorem hensel_at_one (G : Polynomial Z)
    (h : ‖G.eval 1‖<‖G.derivative.eval 1‖^2) : ∃ r : Z,G.eval r=0 := by
  have hh : ‖G.aeval (1:Z)‖<‖G.derivative.aeval (1:Z)‖^2 := by simpa using h
  obtain ⟨r,hr,_,_,_⟩ := hensels_lemma hh
  exact ⟨r,by simpa using hr⟩

theorem near_one_root (m : ℕ) (u : Z) (h : ‖u‖<‖(m:Z)‖^2) :
    ∃ r : Z,r^m=1+u := by
  let G : Polynomial Z := Polynomial.X^m-Polynomial.C (1+u)
  have hG : G.eval 1= -u := by simp [G]
  have hder : G.derivative.eval 1=(m:Z) := by simp [G,Polynomial.derivative_X_pow]
  have hh : ‖G.eval 1‖<‖G.derivative.eval 1‖^2 := by simpa [hG,hder] using h
  obtain ⟨r,hr⟩ := hensel_at_one p G hh
  have hr' : r^m-(1+u)=0 := by simpa [G] using hr
  exact ⟨r,sub_eq_zero.mp hr'⟩

theorem source_hensel_target (m : ℕ) (hm : 0<m) (U : Polynomial Z) (δ : ℝ)
    (hδ : 0≤δ) (hsmall : δ<‖(m:Z)‖^2) (hcoeff : ∀ i,‖U.coeff i‖≤δ) (z : Z) :
    ∃ r : Z,r^m*(1+U.eval (z*r))=1 := by
  have hm1 : ‖(m:Z)‖≤1 := PadicInt.norm_le_one _
  have hm0 : 0<‖(m:Z)‖ := norm_natCast_pos p m hm
  have hsq : ‖(m:Z)‖^2≤‖(m:Z)‖ := by nlinarith
  have hδm := hsmall.trans_le hsq
  have hδ1 := hδm.trans_le hm1
  let T : Polynomial Z := U.comp (Polynomial.C z*Polynomial.X)
  let G : Polynomial Z := Polynomial.X^m*(1+T)-1
  have hT : T.eval 1=U.eval z := by simp [T,Polynomial.eval_comp]
  have hT' : T.derivative.eval 1=z*U.derivative.eval z := by
    simp [T,Polynomial.derivative_comp,Polynomial.derivative_mul,Polynomial.eval_comp]
  have hG : G.eval 1=U.eval z := by simp [G,hT]
  have hG' : G.derivative.eval 1=(m:Z)*(1+U.eval z)+z*U.derivative.eval z := by
    simp [G,Polynomial.derivative_mul,Polynomial.derivative_X_pow,hT,hT']
  have hu := poly_eval_norm_le p U δ hδ hcoeff z
  have hud := poly_deriv_eval_norm_le p U δ hδ hcoeff z
  have hone : ‖1+U.eval z‖=1 := by
    rw [norm_add_dom p (show ‖U.eval z‖<‖(1:Z)‖ from by rw [norm_one]; exact hu.trans_lt hδ1),norm_one]
  have hmain : ‖(m:Z)*(1+U.eval z)‖=‖(m:Z)‖ := by simp [norm_mul,hone]
  have hpert : ‖z*U.derivative.eval z‖<‖(m:Z)‖ := by
    rw [norm_mul]
    exact ((mul_le_mul_of_nonneg_right (PadicInt.norm_le_one z) (norm_nonneg _)).trans (by simpa using hud)).trans_lt hδm
  have hnG : ‖G.derivative.eval 1‖=‖(m:Z)‖ := by
    rw [hG',norm_add_dom p (hpert.trans_le hmain.symm.le),hmain]
  have hh : ‖G.eval 1‖<‖G.derivative.eval 1‖^2 := by rw [hG,hnG]; exact hu.trans_lt hsmall
  obtain ⟨r,hr⟩ := hensel_at_one p G hh
  have hr' : r^m*(1+U.eval (z*r))-1=0 := by simpa [G,T,Polynomial.eval_comp] using hr
  exact ⟨r,sub_eq_zero.mp hr'⟩

theorem source_monomial_image (m : ℕ) (hm : 0<m) (a : Q) (u : Polynomial Q) (h0 : u.eval 0=0) :
    ∃ c : Q,c≠0 ∧ ‖c‖≤1 ∧
      (∀ z : Z,∃ s : Z,a*(c*(s:Q))^m*(1+u.eval (c*(s:Q)))=a*c^m*(z:Q)^m) ∧
      (∀ s : Z,∃ z : Z,a*(c*(s:Q))^m*(1+u.eval (c*(s:Q)))=a*c^m*(z:Q)^m) := by
  let δ : ℝ := ‖(m:Z)‖^2/2
  have hm0 := norm_natCast_pos p m hm
  have hm1 := PadicInt.norm_le_one (m:Z)
  have hδ0 : 0<δ := by dsimp [δ]; positivity
  have hδ1 : δ≤1 := by dsimp [δ]; nlinarith
  have hsmall : δ<‖(m:Z)‖^2 := by dsimp [δ]; nlinarith [sq_pos_of_ne_zero hm0.ne']
  obtain ⟨c,hc,hc1,hco⟩ := scaled_coeff_small p u h0 δ hδ0
  let g := u.comp (Polynomial.C c*Polynomial.X)
  have hg : ∀ i,‖g.coeff i‖≤1 := fun i=>(hco i).trans hδ1
  let U := integralPoly p g hg
  have hU : ∀ i,‖U.coeff i‖≤δ := by
    intro i
    rw [PadicInt.norm_def]
    change ‖((integralPoly p g hg).coeff i : Q)‖≤δ
    rw [integralPoly_coeff]
    exact hco i
  have hEval (s : Z) : ((U.eval s : Z):Q)=u.eval (c*(s:Q)) := by
    rw [show ((U.eval s:Z):Q)=g.eval (s:Q) from integralPoly_eval p g hg s]
    simp [g,Polynomial.eval_comp]
  refine ⟨c,hc,hc1,?_,?_⟩
  · intro z
    obtain ⟨r,hr⟩ := source_hensel_target p m hm U δ hδ0.le hsmall hU z
    refine ⟨z*r,?_⟩
    have he := congrArg (fun x : Z=>(x:Q)) hr
    push_cast at he
    rw [hEval] at he
    rw [PadicInt.coe_mul] at he
    rw [PadicInt.coe_mul,mul_pow,mul_pow]
    calc
      _ = a*c^m*(z:Q)^m*((r:Q)^m*(1+u.eval (c*((z:Q)*(r:Q))))) := by ring
      _ = _ := by rw [he,mul_one]
  · intro s
    have hu := (poly_eval_norm_le p U δ hδ0.le hU s).trans_lt hsmall
    obtain ⟨r,hr⟩ := near_one_root p m (U.eval s) hu
    refine ⟨s*r,?_⟩
    have he := congrArg (fun x : Z=>(x:Q)) hr
    push_cast at he
    rw [hEval] at he
    rw [←he,PadicInt.coe_mul,mul_pow,mul_pow]
    ring

end PrimeForms

#print axioms PrimeForms.norm_add_dom
#print axioms PrimeForms.norm_natCast_pos
#print axioms PrimeForms.hensel_at_one
#print axioms PrimeForms.near_one_root
#print axioms PrimeForms.source_hensel_target
#print axioms PrimeForms.source_monomial_image
