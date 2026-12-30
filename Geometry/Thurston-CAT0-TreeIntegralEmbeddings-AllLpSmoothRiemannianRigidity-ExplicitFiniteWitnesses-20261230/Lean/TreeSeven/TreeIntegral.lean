import TreeHyperbolic
import Mathlib.MeasureTheory.Integral.Bochner.Basic
open MeasureTheory Filter
noncomputable section
namespace TreeSeven
universe u v
variable {X:Type u} {Ω:Type v} [MeasurableSpace Ω]

def intMoment (μ:Measure Ω) (d:Ω→X→X→ℝ) (a b:X):ℝ :=
  ∫ i,d i a b^2 ∂μ

theorem integral_fraction (μ:Measure Ω) (d:Ω→X→X→ℝ)
    (hI:∀ a b,Integrable (fun i=>d i a b^2) μ)
    (hd:∀ᵐ i ∂μ,TreePseudo (d i)) (a b o:X) (t s:ℝ)
    (ht:0<t) (ht':t<1)
    (h1:intMoment μ d a o=(t*s)^2) (h2:intMoment μ d b o=((1-t)*s)^2)
    (h3:intMoment μ d a b=s^2) :
    ∀ᵐ i ∂μ,Fraction (d i) a b o t := by
  let P:Ω→ℝ:=fun i=>(1-t)*d i a o^2+t*d i b o^2-t*(1-t)*d i a b^2
  have hA:Integrable (fun i=>(1-t)*d i a o^2) μ:=(hI a o).const_mul _
  have hB:Integrable (fun i=>t*d i b o^2) μ:=(hI b o).const_mul _
  have hC:Integrable (fun i=>t*(1-t)*d i a b^2) μ:=(hI a b).const_mul _
  have hP:Integrable P μ:=(hA.add hB).sub hC
  have hnon:0≤ᵐ[μ] P:=by
    filter_upwards [hd] with i h
    exact scalar_split_nonneg (h.nonneg _ _) (h.nonneg _ _) (h.nonneg _ _) ht.le ht'.le
      (by simpa only [h.symm o b] using h.triangle a o b)
  have hzero:∫ i,P i ∂μ=0:=by
    change ∫ i,(1-t)*d i a o^2+t*d i b o^2-t*(1-t)*d i a b^2 ∂μ=0
    have e:=integral_sub (hA.add hB) hC
    simp only [Pi.add_apply] at e
    rw [e,integral_add hA hB,
      integral_const_mul,integral_const_mul,integral_const_mul]
    change (1-t)*intMoment μ d a o+t*intMoment μ d b o-t*(1-t)*intMoment μ d a b=0
    rw [h1,h2,h3]
    ring
  have hP0:= (integral_eq_zero_iff_of_nonneg_ae hnon hP).1 hzero
  filter_upwards [hd,hP0] with i h hz
  exact scalar_split_eq (h.nonneg _ _) (h.nonneg _ _) (h.nonneg _ _) ht ht'
    (by simpa only [h.symm o b] using h.triangle a o b) hz

theorem integral_midpoint (μ:Measure Ω) (d:Ω→X→X→ℝ)
    (hI:∀ a b,Integrable (fun i=>d i a b^2) μ)
    (hd:∀ᵐ i ∂μ,TreePseudo (d i)) (a b m:X) (s:ℝ)
    (h1:intMoment μ d a m=(s/2)^2) (h2:intMoment μ d b m=(s/2)^2)
    (h3:intMoment μ d a b=s^2) :
    ∀ᵐ i ∂μ,Mid (d i) a b m := by
  have hh:=integral_fraction μ d hI hd a b m (1/2) s (by norm_num) (by norm_num)
    (by rw [h1]; ring) (by rw [h2]; ring) h3
  filter_upwards [hh] with i h
  exact ⟨by rw [h.1]; ring,by rw [h.2]; ring⟩

structure IntegralSevenMoments (μ:Measure Ω) (d:Ω→X→X→ℝ) (a b c ma mb mc o:X) (s h q:ℝ) : Prop where
  ab : intMoment μ d a b=s^2
  ac : intMoment μ d a c=s^2
  bc : intMoment μ d b c=s^2
  bma : intMoment μ d b ma=(s/2)^2
  cma : intMoment μ d c ma=(s/2)^2
  amb : intMoment μ d a mb=(s/2)^2
  cmb : intMoment μ d c mb=(s/2)^2
  amc : intMoment μ d a mc=(s/2)^2
  bmc : intMoment μ d b mc=(s/2)^2
  ama : intMoment μ d a ma=h^2
  bmb : intMoment μ d b mb=h^2
  cmc : intMoment μ d c mc=h^2
  ao : intMoment μ d a o=(q*h)^2
  bo : intMoment μ d b o=(q*h)^2
  co : intMoment μ d c o=(q*h)^2
  mao : intMoment μ d ma o=((1-q)*h)^2
  mbo : intMoment μ d mb o=((1-q)*h)^2
  mco : intMoment μ d mc o=((1-q)*h)^2

theorem integral_seven_identity (μ:Measure Ω) (d:Ω→X→X→ℝ)
    (hI:∀ a b,Integrable (fun i=>d i a b^2) μ)
    (hd:∀ᵐ i ∂μ,TreePseudo (d i)) (a b c ma mb mc o:X) (s h q:ℝ)
    (hq:2/3<q) (hq':q<1) (hm:IntegralSevenMoments μ d a b c ma mb mc o s h q) :
    let r:=(3*q-2)/(2-q)
    (4+8*r+12*r^2)*h^2=(3+2*r+r^2)*s^2 := by
  dsimp only
  let r:=(3*q-2)/(2-q)
  let M:=4+8*r+12*r^2
  let N:=3+2*r+r^2
  have hq0:0<q:=by linarith
  have hma:=integral_midpoint μ d hI hd b c ma s hm.bma hm.cma hm.bc
  have hmb:=integral_midpoint μ d hI hd a c mb s hm.amb hm.cmb hm.ac
  have hmc:=integral_midpoint μ d hI hd a b mc s hm.amc hm.bmc hm.ab
  have hfa:=integral_fraction μ d hI hd a ma o q h hq0 hq' hm.ao hm.mao hm.ama
  have hfb:=integral_fraction μ d hI hd b mb o q h hq0 hq' hm.bo hm.mbo hm.bmb
  have hfc:=integral_fraction μ d hI hd c mc o q h hq0 hq' hm.co hm.mco hm.cmc
  have he: (fun i=>M*(d i a ma^2+d i b mb^2+d i c mc^2)) =ᵐ[μ]
      (fun i=>N*(d i a b^2+d i a c^2+d i b c^2)):=by
    filter_upwards [hd,hma,hmb,hmc,hfa,hfb,hfc] with i hi ha hb hc fa fb fc
    exact coordinate_identity hi a b c ma mb mc o q hq hq' ha hb hc fa fb fc
  have hs:=integral_congr_ae he
  have e1:=integral_add ((hI a ma).add (hI b mb)) (hI c mc)
  have e2:=integral_add ((hI a b).add (hI a c)) (hI b c)
  simp only [Pi.add_apply] at e1 e2
  rw [integral_const_mul,integral_const_mul,e1,integral_add (hI a ma) (hI b mb),
    e2,integral_add (hI a b) (hI a c)] at hs
  change M*(intMoment μ d a ma+intMoment μ d b mb+intMoment μ d c mc)=
      N*(intMoment μ d a b+intMoment μ d a c+intMoment μ d b c) at hs
  rw [hm.ama,hm.bmb,hm.cmc,hm.ab,hm.ac,hm.bc] at hs
  change M*h^2=N*s^2
  linarith only [hs]

theorem seven_point_no_tree_integral (μ:Measure Ω) (d:Ω→X→X→ℝ)
    (hI:∀ a b,Integrable (fun i=>d i a b^2) μ)
    (hd:∀ᵐ i ∂μ,TreePseudo (d i)) (a b c ma mb mc o:X) (s h R:ℝ)
    (hs:1316/1000<s) (hhlo:1072/1000<h) (hhhi:h<1074/1000)
    (hRlo:745/1000<R) (hRhi:R<746/1000) :
    ¬ IntegralSevenMoments μ d a b c ma mb mc o s h (R/h) := by
  intro hm
  obtain ⟨hq,hq',hr,hr'⟩:=concrete_parameter_bounds h R hhlo hhhi hRlo hRhi
  have he:=integral_seven_identity μ d hI hd a b c ma mb mc o s h (R/h) hq hq' hm
  have hh:=concrete_ratio_contradiction s h ((3*(R/h)-2)/(2-R/h)) hs hhlo hhhi hr hr'
  exact (ne_of_lt hh) he

theorem cosine_laws_squared (s h R:ℝ) (hcs:Real.cosh s=2)
    (hch:Real.cosh h=Real.cosh s/Real.cosh (s/2))
    (hsR:Real.cosh s=1+3/2*Real.sinh R^2) :
    Real.cosh h^2=8/3 ∧ Real.sinh R^2=2/3 := by
  have ha:=Real.cosh_two_mul (s/2)
  rw [show 2*(s/2)=s by ring,hcs] at ha
  have hb:=Real.cosh_sq_sub_sinh_sq (s/2)
  have hc:Real.cosh (s/2)^2=3/2:=by linarith only [ha,hb]
  constructor
  · rw [hch,hcs,div_pow,hc]
    norm_num
  · linarith only [hcs,hsR]

/-- Full measure-theoretic seven-point obstruction at side arcosh(2).
    Distances satisfy the source hyperbolic cosine-law equations; `d i`
    can be any measurable squared-distance family of tree pseudometrics,
    including infinite and nonatomic measures. -/
theorem hyperbolic_no_tree_integral (μ:Measure Ω) (d:Ω→X→X→ℝ)
    (hI:∀ a b,Integrable (fun i=>d i a b^2) μ)
    (hd:∀ᵐ i ∂μ,TreePseudo (d i)) (a b c ma mb mc o:X) (s h R:ℝ)
    (hs:0≤s) (hh:0≤h) (hR:0≤R) (hcs:Real.cosh s=2)
    (hch:Real.cosh h=Real.cosh s/Real.cosh (s/2))
    (hsR:Real.cosh s=1+3/2*Real.sinh R^2) :
    ¬ IntegralSevenMoments μ d a b c ma mb mc o s h (R/h) := by
  obtain ⟨hc,hR'⟩:=cosine_laws_squared s h R hcs hch hsR
  obtain ⟨h1,h2,h3,h4,h5⟩:=hyperbolic_length_enclosures s h R hs hh hR hcs hc hR'
  exact seven_point_no_tree_integral μ d hI hd a b c ma mb mc o s h R h1 h2 h3 h4 h5

end TreeSeven

#print axioms TreeSeven.integral_fraction
#print axioms TreeSeven.integral_midpoint
#print axioms TreeSeven.integral_seven_identity
#print axioms TreeSeven.seven_point_no_tree_integral
#print axioms TreeSeven.cosine_laws_squared
#print axioms TreeSeven.hyperbolic_no_tree_integral
