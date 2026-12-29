import Mathlib.Tactic
namespace NearEllipse

noncomputable def norm2 (x y : ℝ) : ℝ := Real.sqrt (x^2+y^2)

theorem norm2_nonneg (x y : ℝ) : 0 ≤ norm2 x y := Real.sqrt_nonneg _

theorem norm2_sq (x y : ℝ) : norm2 x y ^ 2 = x^2+y^2 :=
  Real.sq_sqrt (by positivity)

theorem norm2_smul (a x y : ℝ) :
    norm2 (a*x) (a*y) = |a| *norm2 x y := by
  have h1 := norm2_sq (a*x) (a*y)
  have h2 := norm2_sq x y
  have h3 : |a|^2 = a^2 := sq_abs a
  have h4 : (|a| *norm2 x y)^2 = norm2 (a*x) (a*y)^2 := by
    rw [mul_pow,h3,h2,h1]
    ring
  nlinarith [norm2_nonneg (a*x) (a*y),mul_nonneg (abs_nonneg a) (norm2_nonneg x y)]

theorem norm2_rotate (x y : ℝ) : norm2 (-y) x = norm2 x y := by
  unfold norm2
  congr 1
  ring

theorem dot_le_norm (x y z w : ℝ) :
    x*z+y*w ≤ norm2 x y * norm2 z w := by
  have h1 := norm2_sq x y
  have h2 := norm2_sq z w
  have h3 : (norm2 x y * norm2 z w)^2 = (x*x+y*y)*(z*z+w*w) := by
    rw [mul_pow,h1,h2]
    ring
  have hn : 0 ≤ norm2 x y * norm2 z w :=
    mul_nonneg (norm2_nonneg x y) (norm2_nonneg z w)
  by_contra! h
  have hs : (norm2 x y * norm2 z w)^2 < (x*z+y*w)^2 :=
    (sq_lt_sq₀ hn (hn.trans h.le)).mpr h
  nlinarith [sq_nonneg (x*w-y*z)]

theorem norm2_triangle (x y z w : ℝ) :
    norm2 (x+z) (y+w) ≤ norm2 x y + norm2 z w := by
  have h1 := norm2_sq (x+z) (y+w)
  have h2 := norm2_sq x y
  have h3 := norm2_sq z w
  have h4 := dot_le_norm x y z w
  have hp := add_nonneg (norm2_nonneg x y) (norm2_nonneg z w)
  by_contra! h
  have hs := (sq_lt_sq₀ hp (norm2_nonneg (x+z) (y+w))).mpr h
  nlinarith

theorem inverse_bound (a b c d x y : ℝ) :
    |a*d-b*c| * norm2 x y ≤
      norm2 c d * |a*x+b*y| + norm2 a b * |c*x+d*y| := by
  have e1 : (a*d-b*c)*x = (a*x+b*y)*d + (c*x+d*y)*(-b) := by ring
  have e2 : (a*d-b*c)*y = (a*x+b*y)*(-c) + (c*x+d*y)*a := by ring
  rw [← norm2_smul,e1,e2]
  calc
    _ ≤ norm2 ((a*x+b*y)*d) ((a*x+b*y)*(-c)) +
      norm2 ((c*x+d*y)*(-b)) ((c*x+d*y)*a) := norm2_triangle _ _ _ _
    _ = _ := by
      rw [norm2_smul,norm2_smul,norm2_rotate]
      have hc : norm2 d (-c) = norm2 c d := by unfold norm2; congr 1; ring
      rw [hc]
      ring

theorem ellipse_det_identity (H h r ell ell' : ℝ)
    (hH : H≠0) (he : ell≠0)
    (hs : ell^2 = 2*h^2-(r-2*h)^2) (hd : ell*ell'=2*h-r) :
    (ell/H)*Real.sqrt 2 - (Real.sqrt 2*(r-h)/H)*ell' =
      Real.sqrt 2*h*r/(H*ell) := by
  field_simp
  linear_combination hs-(r-h)*hd

theorem speed_lower (U1 U2 V1 V2 x y d : ℝ)
    (hd : d=norm2 x y) (hp : 0<d)
    (hdet : 98/100 ≤ |U1*V2-U2*V1|)
    (hU : norm2 U1 U2 ≤ 5/4)
    (hV : norm2 V1 V2 ≤ Real.sqrt 6)
    (hproj : |U1*x+U2*y| ≤ 7/100*d) :
    d/2 < |V1*x+V2*y| := by
  have hb := inverse_bound U1 U2 V1 V2 x y
  rw [← hd] at hb
  have hl : (98/100)*d ≤ |U1*V2-U2*V1| *d :=
    mul_le_mul_of_nonneg_right hdet hp.le
  have hr : norm2 V1 V2*|U1*x+U2*y| ≤ (Real.sqrt 6)*(7/100*d) :=
    mul_le_mul hV hproj (abs_nonneg _) (Real.sqrt_nonneg _)
  have hr2 : norm2 U1 U2*|V1*x+V2*y| ≤ (5/4)*|V1*x+V2*y| :=
    mul_le_mul_of_nonneg_right hU (abs_nonneg _)
  have hroot : Real.sqrt 6 < 5/2 := by
    have hs : Real.sqrt 6 ^ 2 = 6 := Real.sq_sqrt (by norm_num)
    nlinarith [Real.sqrt_nonneg 6]
  have hr3 := mul_lt_mul_of_pos_right hroot (show 0<7/100*d by positivity)
  linarith

theorem projection_bound (H d ε z : ℝ) (hH : 0<H) (hd : 0<d)
    (hclose : d≤H/10) (he : ε≤d/100)
    (hz : |2*H*z+d^2|≤4*H*ε) : |z|≤7/100*d := by
  have htriangle : |2*H*z| ≤ |2*H*z+d^2|+|d^2| := by
    calc
      _ = |(2*H*z+d^2)-d^2| := by congr 1; ring
      _ ≤ _ := abs_sub _ _
  rw [abs_mul,abs_of_pos (by positivity : 0<2*H),abs_of_nonneg (sq_nonneg d)] at htriangle
  have hbound : d^2≤H*d/10 := by
    nlinarith [mul_le_mul_of_nonneg_right hclose hd.le]
  have he' := mul_le_mul_of_nonneg_left he (show 0≤4*H by positivity)
  have hfin : 2*H*|z| ≤ 2*H*(7/100*d) := by linarith
  exact le_of_mul_le_mul_left hfin (by positivity : 0<2*H)

theorem exact_near_transversality (H h r ell ell' x y d ε : ℝ)
    (hH : 0<H) (hh : 98/100*H ≤ h)
    (hr : H ≤ r) (hr' : r ≤ 5/4*H)
    (he : 0<ell) (he' : ell≤Real.sqrt 2*H)
    (hs : ell^2=2*h^2-(r-2*h)^2) (hdell : ell*ell'=2*h-r)
    (hell' : |ell'|≤2) (hd : d=norm2 x y) (hdpos : 0<d)
    (hclose : d≤H/10) (hε : ε≤d/100)
    (hz : |2*(ell*x+Real.sqrt 2*(r-h)*y)+d^2|≤4*H*ε) :
    d < |2*(ell'*x+Real.sqrt 2*y)| := by
  let U1 := ell/H
  let U2 := Real.sqrt 2*(r-h)/H
  have hs2 : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have hQ : norm2 ell' (Real.sqrt 2) ≤ Real.sqrt 6 := by
    have hQ2 := norm2_sq ell' (Real.sqrt 2)
    rw [hs2] at hQ2
    have h6 : Real.sqrt 6 ^ 2 = 6 := Real.sq_sqrt (by norm_num)
    have hle : ell'^2≤4 := by
      rw [← sq_abs]
      nlinarith [abs_nonneg ell']
    nlinarith [norm2_nonneg ell' (Real.sqrt 2),Real.sqrt_nonneg 6]
  have hU : norm2 U1 U2 ≤ 5/4 := by
    have hu2 := norm2_sq U1 U2
    have hp2 : (norm2 U1 U2)^2*H^2 = r^2 := by
      rw [hu2]
      dsimp [U1,U2]
      field_simp
      linear_combination hs+(r-h)^2*hs2
    have hr2 : r^2≤(5/4*H)^2 := by nlinarith
    by_contra! hn
    have hm : (5/4:ℝ) ^ 2 < (norm2 U1 U2)^2 :=
      (sq_lt_sq₀ (by norm_num) (norm2_nonneg _ _)).mpr hn
    have hmult := mul_lt_mul_of_pos_right hm (show 0<H^2 by positivity)
    nlinarith
  have hdet : 98/100≤|U1*Real.sqrt 2-U2*ell'| := by
    have hid := ellipse_det_identity H h r ell ell' hH.ne' he.ne' hs hdell
    change 98/100≤|ell/H*Real.sqrt 2 - (Real.sqrt 2*(r-h)/H)*ell'|
    rw [hid]
    have hhpos : 0<h := by linarith
    have hrpos : 0<r := by linarith
    rw [abs_of_pos (by positivity)]
    apply (le_div_iff₀ (by positivity : 0<H*ell)).mpr
    have hfirst := mul_le_mul_of_nonneg_left he' (show 0≤98/100*H by positivity)
    have hsecond := mul_le_mul hh hr hH.le hhpos.le
    have hthird := mul_le_mul_of_nonneg_left hsecond (Real.sqrt_nonneg 2)
    nlinarith
  have hproj : |U1*x+U2*y|≤7/100*d := by
    apply projection_bound H d ε _ hH hdpos hclose hε
    have hrewrite : 2*H*(U1*x+U2*y)+d^2 =
        2*(ell*x+Real.sqrt 2*(r-h)*y)+d^2 := by
      dsimp [U1,U2]
      field_simp
    rwa [hrewrite]
  have hspeed := speed_lower U1 U2 ell' (Real.sqrt 2) x y d hd hdpos hdet hU hQ hproj
  rw [abs_mul,abs_of_nonneg (by norm_num : 0≤(2:ℝ))]
  linarith

theorem bad_level_budget (D H m : ℝ) (hD : 0<D) (hH : 0<H) (hm : 1≤m)
    (hDH : D<2*H) :
    let s := D/(100*m)
    let ε := D/(10^8*m^4)
    ε≤s/100 ∧ ε≤H ∧
      16*H*m^2*ε/s + 24*Real.sqrt 10*H*m^2*Real.sqrt (ε/H) < H/8 := by
  dsimp
  have hm0 : 0<m := by linarith
  have hm3 : 1≤m^3 := one_le_pow₀ hm
  have hm4 : 1≤m^4 := one_le_pow₀ hm
  have hεs : D/(10^8*m^4) ≤ D/(100*m)/100 := by
    apply (div_le_iff₀ (by positivity : 0<(10:ℝ)^8*m^4)).mpr
    have heq : D/(100*m)/100*(10^8*m^4) = D*10^4*m^3 := by
      field_simp
      ring
    rw [heq]
    nlinarith [mul_nonneg hD.le (sub_nonneg.mpr hm3)]
  have hεH : D/(10^8*m^4)≤H := by
    apply (div_le_iff₀ (by positivity : 0<(10:ℝ)^8*m^4)).mpr
    nlinarith [mul_nonneg hH.le (sub_nonneg.mpr hm4)]
  refine ⟨hεs,hεH,?_⟩
  have e1 : 16*H*m^2*(D/(10^8*m^4))/(D/(100*m)) = 16*H/(10^6*m) := by
    field_simp
    ring
  have e2 : m^2*Real.sqrt ((D/(10^8*m^4))/H) = Real.sqrt (D/H)/10^4 := by
    have h1 := Real.sq_sqrt (show 0≤(D/(10^8*m^4))/H by positivity)
    have h2 := Real.sq_sqrt (show 0≤D/H by positivity)
    have hs : (m^2*Real.sqrt ((D/(10^8*m^4))/H))^2 =
        (Real.sqrt (D/H)/10^4)^2 := by
      rw [mul_pow,h1,div_pow,h2]
      field_simp
    nlinarith [Real.sqrt_nonneg ((D/(10^8*m^4))/H),Real.sqrt_nonneg (D/H),
      mul_nonneg (sq_nonneg m) (Real.sqrt_nonneg ((D/(10^8*m^4))/H))]
  rw [e1]
  have efar : 24*Real.sqrt 10*H*m^2*Real.sqrt ((D/(10^8*m^4))/H) =
      24*Real.sqrt 10*H*(Real.sqrt (D/H)/10^4) := by
    rw [← e2]
    ring
  rw [efar]
  have h1 : 16*H/(10^6*m)≤16*H/10^6 := by
    apply div_le_div_of_nonneg_left (by positivity) (by norm_num)
    nlinarith
  have hs10 : Real.sqrt 10 < 4 := by
    have h := Real.sq_sqrt (by norm_num : 0≤(10:ℝ))
    nlinarith [Real.sqrt_nonneg 10]
  have h2 : D/H<2 := (div_lt_iff₀ hH).mpr (by linarith)
  have hs2 : Real.sqrt (D/H)<2 := by
    have h := Real.sq_sqrt (show 0≤D/H by positivity)
    nlinarith [Real.sqrt_nonneg (D/H)]
  have hf : Real.sqrt 10*Real.sqrt (D/H)≤8 := by
    have h := mul_le_mul hs10.le hs2.le (Real.sqrt_nonneg _) (by norm_num : 0≤(4:ℝ))
    linarith
  have hf' := mul_le_mul_of_nonneg_right hf (show 0≤24*H/10^4 by positivity)
  linarith

end NearEllipse
#print axioms NearEllipse.norm2_nonneg
#print axioms NearEllipse.norm2_sq
#print axioms NearEllipse.norm2_smul
#print axioms NearEllipse.norm2_rotate
#print axioms NearEllipse.dot_le_norm
#print axioms NearEllipse.norm2_triangle
#print axioms NearEllipse.inverse_bound
#print axioms NearEllipse.ellipse_det_identity
#print axioms NearEllipse.speed_lower
#print axioms NearEllipse.projection_bound
#print axioms NearEllipse.exact_near_transversality
#print axioms NearEllipse.bad_level_budget
