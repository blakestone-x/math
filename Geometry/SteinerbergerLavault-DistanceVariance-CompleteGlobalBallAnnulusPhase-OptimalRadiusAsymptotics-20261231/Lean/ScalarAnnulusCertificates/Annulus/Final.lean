import Annulus.Mean
open Real Set MeasureTheory intervalIntegral
namespace Annulus
noncomputable section

def boundary4 (h : ℝ) : ℝ :=
  4/((1-h^4)*(1-h^2))*(∑' k : ℕ,coeff4 k*I (k:ℤ) h)

theorem d4_derivative_from_series {h b : ℝ} (hh : 0<h) (h1 : h<1) (hb : 0<b)
    {F : ℝ→ℝ} (hcont : ContinuousOn F (Icc 0 1))
    (hseries : ∀ s∈Icc (0:ℝ) 1,F s=∑' k : ℕ,coeff4 k*s^(2*k))
    (hsumm : ∀ s∈Icc (0:ℝ) 1,Summable (fun k : ℕ=>coeff4 k*s^(2*k)))
    (hint : IntervalIntegrable (fun u : ℝ=>u^4*innerMean h u F) volume h 1)
    (hbdsum : Summable (fun k : ℕ=>coeff4 k*I (k:ℤ) h))
    (hM : 0≤mean4 h F) (hq : 0≤boundary4 h) :
    0<2*b^2*(1-h^2)*(1-2*mean4 h F*boundary4 h) := by
  have hbound (s : ℝ) (hs : s∈Icc (0:ℝ) 1) : F s≤Fplus s := by
    rw [hseries s hs]
    exact hypergeom_pointwise_upper s (hsumm s hs)
  exact J4_derivative_positive hh.le h1 hb hM hq (mean4_upper hh h1 hcont hbound hint) (boundary_q_upper h hh h1 hbdsum)

def mean3Inner (h u : ℝ) : ℝ := ∫ v in h..u,v^2*(u+v^2/(3*u))

def mean3 (h : ℝ) : ℝ := 18/(1-h^3)^2*(∫ u in h..1,u^2*mean3Inner h u)

def second3 (h : ℝ) : ℝ := 6/5*(1-h^5)/(1-h^3)

theorem mean3_inner_exact (h u : ℝ) (hu : u≠0) :
    mean3Inner h u=u*(u^3-h^3)/3+(u^5-h^5)/(15*u) := by
  let P (v : ℝ) := u*v^3/3+v^5/(15*u)
  have hd (v : ℝ) : HasDerivAt P (v^2*(u+v^2/(3*u))) v := by
    unfold P
    have hv := hasDerivAt_id v
    convert (((hv.pow 3).const_mul u).div_const 3).add ((hv.pow 5).div_const (15*u)) using 1
    simp only [id_eq]
    field_simp
    ring
  have hc : Continuous (fun v : ℝ=>v^2*(u+v^2/(3*u))) := by fun_prop
  unfold mean3Inner
  rw [integral_eq_sub_of_hasDerivAt (fun v _=>hd v) (hc.intervalIntegrable h u)]
  unfold P
  ring

theorem mean3_outer_exact (h u : ℝ) (hu : u≠0) :
    u^2*mean3Inner h u=(2/5:ℝ)*u^6-h^3*u^3/3-h^5*u/15 := by
  rw [mean3_inner_exact h u hu]
  field_simp
  ring

theorem mean3_integral_exact {h : ℝ} (hh : 0<h) (h1 : h<1) :
    mean3 h=p3 h/(70*(1-h^3)^2) := by
  have he : (∫ u in h..1,u^2*mean3Inner h u)=(∫ u in h..1,(2/5:ℝ)*u^6-h^3*u^3/3-h^5*u/15) := by
    apply integral_congr
    intro u hu
    rw [uIcc_of_le h1.le] at hu
    exact mean3_outer_exact h u (hh.trans_le hu.1).ne'
  let P (u : ℝ) := (2/5:ℝ)*u^7/7-h^3*u^4/12-h^5*u^2/30
  have hd (u : ℝ) : HasDerivAt P ((2/5:ℝ)*u^6-h^3*u^3/3-h^5*u/15) u := by
    unfold P
    have hu := hasDerivAt_id u
    convert ((((hu.pow 7).const_mul (2/5)).div_const 7).sub (((hu.pow 4).const_mul (h^3)).div_const 12)).sub (((hu.pow 2).const_mul (h^5)).div_const 30) using 1
    simp only [id_eq]
    ring
  have hc : Continuous (fun u : ℝ=>(2/5:ℝ)*u^6-h^3*u^3/3-h^5*u/15) := by fun_prop
  unfold mean3
  rw [he,integral_eq_sub_of_hasDerivAt (fun u _=>hd u) (hc.intervalIntegrable h 1)]
  unfold P p3
  have hb := base3_positive hh.le h1
  field_simp
  ring

theorem normalized3_identity {h : ℝ} (h0 : 0≤h) (h1 : h<1) :
    (1-h^3)^(-2/3:ℝ)*(second3 h-(p3 h/(70*(1-h^3)^2))^2)=
    N3 h/(4900*(1-h^3)^(14/3:ℝ)) := by
  have hb := base3_positive h0 h1
  have hpow : (1-h^3)^(14/3:ℝ)=(1-h^3)^(4:ℝ)*(1-h^3)^(2/3:ℝ) := by
    rw [←Real.rpow_add hb]
    congr 1
    norm_num
  rw [hpow,show (-2/3:ℝ)=-(2/3) by ring,Real.rpow_neg hb.le]
  unfold second3 N3
  rw [show (1-h^3)^(4:ℝ)=(1-h^3)^4 by norm_num]
  have hr : 0<(1-h^3)^(2/3:ℝ) := Real.rpow_pos_of_pos hb _
  field_simp
  ring

theorem mean3_annulus_variance_strict {h : ℝ} (hh : 0<h) (h1 : h<1) :
    (174/1225:ℝ)<(1-h^3)^(-2/3:ℝ)*(second3 h-(mean3 h)^2) := by
  rw [mean3_integral_exact hh h1,normalized3_identity hh.le h1,←J3_literal hh.le h1,←J3_zero]
  exact J3_strictMono (by norm_num : (0:ℝ)∈Ico 0 1) ⟨hh.le,h1⟩ hh

end
end Annulus

#print axioms Annulus.boundary4
#print axioms Annulus.d4_derivative_from_series
#print axioms Annulus.mean3Inner
#print axioms Annulus.mean3
#print axioms Annulus.second3
#print axioms Annulus.mean3_inner_exact
#print axioms Annulus.mean3_outer_exact
#print axioms Annulus.mean3_integral_exact
#print axioms Annulus.normalized3_identity
#print axioms Annulus.mean3_annulus_variance_strict
