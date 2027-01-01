import IntegerData
noncomputable section
namespace Orthoscheme
theorem rationalPi_nat_mul_iff {x : ℝ} {g : ℕ} (hg : 0<g) :
    rationalPi ((g:ℝ)*x) ↔ rationalPi x := by
  have hg0 : (g:ℝ)≠0 := by exact_mod_cast hg.ne'
  constructor
  · rintro ⟨q,hq⟩
    refine ⟨q/g,?_⟩
    push_cast
    apply (mul_left_inj' hg0).mp
    rw [mul_comm x,hq]
    field_simp
  · rintro ⟨q,hq⟩
    exact ⟨g*q,by rw [hq]; push_cast; ring⟩
theorem integer_slice_scale_iff {a c d g : ℕ} (ha : 0<a) (hc : 0<c)
    (hd : a^2+c^2<d^2) (hg : 0<g) :
    integerSliceAngleCondition (g*a) (g*c) (g*d) ↔ integerSliceAngleCondition a c d := by
  let B:=Real.sqrt ((d:ℝ)^2-(a:ℝ)^2-(c:ℝ)^2)
  have hd' : (a:ℝ)^2+(c:ℝ)^2<(d:ℝ)^2 := by exact_mod_cast hd
  have hB : 0<B := Real.sqrt_pos.mpr (by linarith)
  have hg' : (0:ℝ)<g := by exact_mod_cast hg
  have ha' : (a:ℝ)≠0 := by exact_mod_cast ha.ne'
  have hc' : (c:ℝ)≠0 := by exact_mod_cast hc.ne'
  have hg'' : (g:ℝ)≠0 := hg'.ne'
  have hB' : Real.sqrt (((g:ℝ)*(d:ℝ))^2-((g:ℝ)*(a:ℝ))^2-((g:ℝ)*(c:ℝ))^2)=(g:ℝ)*B := by
    rw [show ((g:ℝ)*(d:ℝ))^2-((g:ℝ)*(a:ℝ))^2-((g:ℝ)*(c:ℝ))^2=(g:ℝ)^2*((d:ℝ)^2-(a:ℝ)^2-(c:ℝ)^2) by ring,
      Real.sqrt_mul (sq_nonneg _),Real.sqrt_sq hg'.le]
  have hr1 : (g:ℝ)*(c:ℝ)/((g:ℝ)*B)=(c:ℝ)/B := by rw [mul_div_mul_left _ _ hg'']
  have hr2 : (g:ℝ)*(a:ℝ)/((g:ℝ)*B)=(a:ℝ)/B := by rw [mul_div_mul_left _ _ hg'']
  have hr3 : ((g:ℝ)*B)*((g:ℝ)*(d:ℝ))/(((g:ℝ)*(a:ℝ))*((g:ℝ)*(c:ℝ)))=B*(d:ℝ)/((a:ℝ)*(c:ℝ)) := by field_simp
  unfold integerSliceAngleCondition
  push_cast
  rw [hB',hr1,hr2,hr3]
  rw [show (g:ℝ)*(a:ℝ)*Real.arctan ((c:ℝ)/B)+(g:ℝ)*(c:ℝ)*Real.arctan ((a:ℝ)/B)+(g:ℝ)*(d:ℝ)*Real.arctan (B*(d:ℝ)/((a:ℝ)*(c:ℝ)))=
      (g:ℝ)*((a:ℝ)*Real.arctan ((c:ℝ)/B)+(c:ℝ)*Real.arctan ((a:ℝ)/B)+(d:ℝ)*Real.arctan (B*(d:ℝ)/((a:ℝ)*(c:ℝ)))) by ring]
  exact rationalPi_nat_mul_iff hg
theorem primitive_integer_slice_reduction {a c d : ℕ} (ha : 0<a) (hc : 0<c) (hd : a^2+c^2<d^2)
    (hangle : integerSliceAngleCondition a c d) :
    ∃ A C D : ℕ, 0<A ∧ 0<C ∧ A^2+C^2<D^2 ∧ Nat.gcd (Nat.gcd A D) C=1 ∧ integerSliceAngleCondition A C D := by
  let g:=Nat.gcd (Nat.gcd a d) c
  have hg : 0<g := Nat.gcd_pos_of_pos_right _ hc
  have hga : g∣a := dvd_trans (Nat.gcd_dvd_left _ _) (Nat.gcd_dvd_left a d)
  have hgc : g∣c := Nat.gcd_dvd_right _ _
  have hgd : g∣d := dvd_trans (Nat.gcd_dvd_left _ _) (Nat.gcd_dvd_right a d)
  let A:=a/g
  let C:=c/g
  let D:=d/g
  have ha' : a=g*A := by rw [mul_comm,Nat.div_mul_cancel hga]
  have hc' : c=g*C := by rw [mul_comm,Nat.div_mul_cancel hgc]
  have hd' : d=g*D := by rw [mul_comm,Nat.div_mul_cancel hgd]
  have hA : 0<A := by
    apply Nat.pos_of_ne_zero
    intro H
    rw [H,mul_zero] at ha'
    exact ha.ne' ha'
  have hC : 0<C := by
    apply Nat.pos_of_ne_zero
    intro H
    rw [H,mul_zero] at hc'
    exact hc.ne' hc'
  have hD : A^2+C^2<D^2 := by
    by_contra! H
    have H' := Nat.mul_le_mul_left (g^2) H
    rw [ha',hc',hd',mul_pow,mul_pow,mul_pow,← mul_add] at hd
    omega
  have hG : g=g*Nat.gcd (Nat.gcd A D) C := by
    conv_lhs => dsimp [g]; rw [ha',hc',hd']
    rw [Nat.gcd_mul_left,Nat.gcd_mul_left]
  have hprim : Nat.gcd (Nat.gcd A D) C=1 := by
    apply (Nat.eq_of_mul_eq_mul_left hg)
    rw [← hG,mul_one]
  refine ⟨A,C,D,hA,hC,hD,hprim,?_⟩
  rw [ha',hc',hd'] at hangle
  exact (integer_slice_scale_iff hA hC hD hg).mp hangle
end Orthoscheme
#print axioms Orthoscheme.rationalPi_nat_mul_iff
#print axioms Orthoscheme.integer_slice_scale_iff
#print axioms Orthoscheme.primitive_integer_slice_reduction
