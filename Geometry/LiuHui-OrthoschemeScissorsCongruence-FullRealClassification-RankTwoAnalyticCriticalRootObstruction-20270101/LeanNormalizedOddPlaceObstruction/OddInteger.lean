import OddPlace
import RankOne
noncomputable section
namespace Orthoscheme
open Complex
theorem integer_slice_odd_place_bound {A C D : ℕ} (ha : 0<A) (hc : 0<C)
    (hd : A^2+C^2<D^2)
    (hangle : let B := Real.sqrt ((D:ℝ)^2-(A:ℝ)^2-(C:ℝ)^2)
      rationalPi ((A:ℝ)*Real.arctan ((C:ℝ)/B)+(C:ℝ)*Real.arctan ((A:ℝ)/B)+
        (D:ℝ)*Real.arctan (B*D/((A:ℝ)*C))))
    (v : AddValuation ℂ (WithTop ℝ))
    (h2 : val v 2=0) (hA : val v A=0) (hD : val v D=0) (hC : 0≤val v C) :
    val v ((D:ℂ)^2-(A:ℂ)^2) ≤ 2*val v C := by
  have ha' : (0:ℝ)<A := by exact_mod_cast ha
  have hc' : (0:ℝ)<C := by exact_mod_cast hc
  have hd' : (A:ℝ)^2+(C:ℝ)^2<(D:ℝ)^2 := by exact_mod_cast hd
  have hB : 0<(D:ℝ)^2-(A:ℝ)^2-(C:ℝ)^2 := by linarith
  let B := Real.sqrt ((D:ℝ)^2-(A:ℝ)^2-(C:ℝ)^2)
  have hB0 : 0<B := Real.sqrt_pos.mpr hB
  have hB2 : B^2=(D:ℝ)^2-(A:ℝ)^2-(C:ℝ)^2 := Real.sq_sqrt hB.le
  have hd0 : (0:ℝ)<D := by
    have hd₀ : (0:ℝ)≤D := by positivity
    nlinarith
  have had : A<D := by
    have h : (A:ℝ)<D := by nlinarith
    exact_mod_cast h
  have hcd : C<D := by
    have h : (C:ℝ)<D := by nlinarith
    exact_mod_cast h
  let α := Real.arctan ((C:ℝ)/B)
  let γ := Real.arctan ((A:ℝ)/B)
  let δ := Real.arctan (B*D/((A:ℝ)*C))
  let u := (B:ℂ)*I
  have hu2 : u^2= -((D:ℂ)^2-(A:ℂ)^2-(C:ℂ)^2) := by
    dsimp [u]
    rw [mul_pow,Complex.I_sq]
    have he : ((B:ℂ))^2=(D:ℂ)^2-(A:ℂ)^2-(C:ℂ)^2 := by exact_mod_cast hB2
    rw [he]; ring
  have hu : u≠0 := mul_ne_zero (by exact_mod_cast hB0.ne') I_ne_zero
  have hNc : (D:ℂ)^2-(A:ℂ)^2≠0 := by
    have h : (D:ℝ)^2-(A:ℝ)^2>0 := by linarith [sq_nonneg (C:ℝ)]
    exact_mod_cast h.ne'
  have hNa : (D:ℂ)^2-(C:ℂ)^2≠0 := by
    have h : (D:ℝ)^2-(C:ℝ)^2>0 := by linarith [sq_nonneg (A:ℝ)]
    exact_mod_cast h.ne'
  have hx : angleExp α=(u-(C:ℂ))/(u+(C:ℂ)) := by simpa [α,u] using angleExp_outer_ratio (a:=(C:ℝ)) hB0
  have hy : angleExp γ=(u-(A:ℂ))/(u+(A:ℂ)) := by simpa [γ,u] using angleExp_outer_ratio (a:=(A:ℝ)) hB0
  have hz : angleExp δ=((A:ℂ)*(C:ℂ)+(D:ℂ)*u)/((A:ℂ)*(C:ℂ)-(D:ℂ)*u) := by
    simpa [δ,u] using angleExp_diagonal_ratio (b:=B) (d:=(D:ℝ)) ha' hc'
  have hdS : Real.sqrt ((A:ℝ)^2+B^2+(C:ℝ)^2)=(D:ℝ) := by
    rw [hB2,show (A:ℝ)^2+((D:ℝ)^2-(A:ℝ)^2-(C:ℝ)^2)+(C:ℝ)^2=(D:ℝ)^2 by ring,Real.sqrt_sq hd0.le]
  have hgeom := orthoscheme_angle_geometry ha' hB0 hc'
  dsimp at hgeom
  rw [hdS] at hgeom
  have hcos : Real.cos δ=Real.sin α*Real.sin γ := hgeom.2.2.1
  have hrel := angleExp_cos_identity hcos
  simp only [csum,hx,hy,hz] at hrel
  have hdehn := (integer_dehn_iff ha (c:=C) (d:=D) (A:=α) (C:=γ) (D:=δ)).mpr hangle
  have hr := (integer_dehn_root_phase ha).mp hdehn
  change ∃ n : ℕ, 0<n ∧ (angleExp α^A*angleExp γ^C*angleExp δ^D)^n=1 at hr
  rw [hx,hy,hz] at hr
  exact odd_place_norm_obstruction v had hcd (by exact_mod_cast ha.ne') (by exact_mod_cast hc.ne')
    (by exact_mod_cast hd0.ne') hu hu2 hNc hNa h2 hA hD hC hr (by dsimp; linear_combination hrel)
end Orthoscheme

#print axioms Orthoscheme.integer_slice_odd_place_bound
