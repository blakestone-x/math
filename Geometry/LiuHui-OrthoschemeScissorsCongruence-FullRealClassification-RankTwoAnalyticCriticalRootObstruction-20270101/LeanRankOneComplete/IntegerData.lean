import OddInteger
noncomputable section
namespace Orthoscheme
open Complex
structure IntegerSliceData (a c d : ℕ) where
  u : ℂ
  hu : u≠0
  hu2 : u^2= -((d:ℂ)^2-(a:ℂ)^2-(c:ℂ)^2)
  hNc : (d:ℂ)^2-(a:ℂ)^2≠0
  hNa : (d:ℂ)^2-(c:ℂ)^2≠0
  hr : ∃ n : ℕ, 0<n ∧
    (((u-(c:ℂ))/(u+(c:ℂ)))^a*((u-(a:ℂ))/(u+(a:ℂ)))^c*
      (((a:ℂ)*(c:ℂ)+(d:ℂ)*u)/((a:ℂ)*(c:ℂ)-(d:ℂ)*u))^d)^n=1
  hrel : let x:=(u-(c:ℂ))/(u+(c:ℂ)); let y:=(u-(a:ℂ))/(u+(a:ℂ)); let z:=((a:ℂ)*(c:ℂ)+(d:ℂ)*u)/((a:ℂ)*(c:ℂ)-(d:ℂ)*u)
    2+z+z⁻¹=(2-x-x⁻¹)*(2-y-y⁻¹)/4
def integerSliceAngleCondition (a c d : ℕ) : Prop :=
  let B := Real.sqrt ((d:ℝ)^2-(a:ℝ)^2-(c:ℝ)^2)
  rationalPi ((a:ℝ)*Real.arctan ((c:ℝ)/B)+(c:ℝ)*Real.arctan ((a:ℝ)/B)+
    (d:ℝ)*Real.arctan (B*d/((a:ℝ)*c)))
theorem integer_slice_data {a c d : ℕ} (ha : 0<a) (hc : 0<c)
    (hd : a^2+c^2<d^2) (hangle : integerSliceAngleCondition a c d) :
    Nonempty (IntegerSliceData a c d) := by
  have ha' : (0:ℝ)<a := by exact_mod_cast ha
  have hc' : (0:ℝ)<c := by exact_mod_cast hc
  have hd' : (a:ℝ)^2+(c:ℝ)^2<(d:ℝ)^2 := by exact_mod_cast hd
  have hB : 0<(d:ℝ)^2-(a:ℝ)^2-(c:ℝ)^2 := by linarith
  let B := Real.sqrt ((d:ℝ)^2-(a:ℝ)^2-(c:ℝ)^2)
  have hB0 : 0<B := Real.sqrt_pos.mpr hB
  have hB2 : B^2=(d:ℝ)^2-(a:ℝ)^2-(c:ℝ)^2 := Real.sq_sqrt hB.le
  have hd0 : (0:ℝ)<d := by
    have hd₀ : (0:ℝ)≤d := by positivity
    nlinarith
  let α := Real.arctan ((c:ℝ)/B)
  let γ := Real.arctan ((a:ℝ)/B)
  let δ := Real.arctan (B*d/((a:ℝ)*c))
  let u := (B:ℂ)*I
  have hu2 : u^2= -((d:ℂ)^2-(a:ℂ)^2-(c:ℂ)^2) := by
    dsimp [u]
    rw [mul_pow,Complex.I_sq]
    have he : ((B:ℂ))^2=(d:ℂ)^2-(a:ℂ)^2-(c:ℂ)^2 := by exact_mod_cast hB2
    rw [he]; ring
  have hu : u≠0 := mul_ne_zero (by exact_mod_cast hB0.ne') I_ne_zero
  have hNc : (d:ℂ)^2-(a:ℂ)^2≠0 := by
    have h : (d:ℝ)^2-(a:ℝ)^2>0 := by linarith [sq_nonneg (c:ℝ)]
    exact_mod_cast h.ne'
  have hNa : (d:ℂ)^2-(c:ℂ)^2≠0 := by
    have h : (d:ℝ)^2-(c:ℝ)^2>0 := by linarith [sq_nonneg (a:ℝ)]
    exact_mod_cast h.ne'
  have hx : angleExp α=(u-(c:ℂ))/(u+(c:ℂ)) := by simpa [α,u] using angleExp_outer_ratio (a:=(c:ℝ)) hB0
  have hy : angleExp γ=(u-(a:ℂ))/(u+(a:ℂ)) := by simpa [γ,u] using angleExp_outer_ratio (a:=(a:ℝ)) hB0
  have hz : angleExp δ=((a:ℂ)*(c:ℂ)+(d:ℂ)*u)/((a:ℂ)*(c:ℂ)-(d:ℂ)*u) := by
    simpa [δ,u] using angleExp_diagonal_ratio (b:=B) (d:=(d:ℝ)) ha' hc'
  have hdS : Real.sqrt ((a:ℝ)^2+B^2+(c:ℝ)^2)=(d:ℝ) := by
    rw [hB2,show (a:ℝ)^2+((d:ℝ)^2-(a:ℝ)^2-(c:ℝ)^2)+(c:ℝ)^2=(d:ℝ)^2 by ring,Real.sqrt_sq hd0.le]
  have hgeom := orthoscheme_angle_geometry ha' hB0 hc'
  dsimp at hgeom
  rw [hdS] at hgeom
  have hcos : Real.cos δ=Real.sin α*Real.sin γ := hgeom.2.2.1
  have hrel := angleExp_cos_identity hcos
  simp only [csum,hx,hy,hz] at hrel
  have hdehn := (integer_dehn_iff ha (c:=c) (d:=d) (A:=α) (C:=γ) (D:=δ)).mpr hangle
  have hr := (integer_dehn_root_phase ha).mp hdehn
  change ∃ n : ℕ, 0<n ∧ (angleExp α^a*angleExp γ^c*angleExp δ^d)^n=1 at hr
  rw [hx,hy,hz] at hr
  exact ⟨⟨u,hu,hu2,hNc,hNa,hr,by dsimp; linear_combination hrel⟩⟩
theorem integer_slice_swap {a c d : ℕ} (h : integerSliceAngleCondition a c d) :
    integerSliceAngleCondition c a d := by
  simpa only [integerSliceAngleCondition,sub_right_comm,mul_comm,add_comm] using h
end Orthoscheme
#print axioms Orthoscheme.IntegerSliceData
#print axioms Orthoscheme.integerSliceAngleCondition
#print axioms Orthoscheme.integer_slice_data
#print axioms Orthoscheme.integer_slice_swap
