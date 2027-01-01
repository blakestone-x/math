import Modulus
namespace Polyharmonic
open Complex Real Polynomial
noncomputable section
def originalFactor (m:ℕ) (D:ℤ) (y:ℝ) : ℂ :=
  ((y^2+(D:ℝ)/4):ℝ)+((2*m*y:ℝ):ℂ)*Complex.I
def originalFactors (m:ℕ) (Ds:List ℤ) (y:ℝ) : List ℂ :=
  Ds.map (fun D=>originalFactor m D y)
def zeroRadius (Ds:List ℤ) : ℝ := |(Ds.map (fun D:ℤ=>(D:ℝ)/4)).prod|
theorem sqrt_four_sq {y:ℝ} (hy:0≤y) : Real.sqrt (4*y^2)=2*y := by
  rw [show 4*y^2=(2*y)^2 by ring,Real.sqrt_sq (by linarith)]
theorem scaled_original_factor (m:ℕ) (D:ℤ) {y:ℝ} (hy:0≤y) :
    scaledFactor m D (4*y^2)=4*originalFactor m D y := by
  unfold scaledFactor originalFactor
  rw [sqrt_four_sq hy]
  apply Complex.ext <;> simp [Complex.mul_re,Complex.mul_im] <;> ring
theorem scaled_original_product (m:ℕ) (Ds:List ℤ) {y:ℝ} (hy:0≤y) :
    (scaledFactors m Ds (4*y^2)).prod=(4:ℂ)^Ds.length*(originalFactors m Ds y).prod := by
  induction Ds with
  | nil=>simp [scaledFactors,originalFactors]
  | cons D Ds ih=>
    change scaledFactor m D (4*y^2)*(scaledFactors m Ds (4*y^2)).prod=(4:ℂ)^(Ds.length+1)*(originalFactor m D y*(originalFactors m Ds y).prod)
    rw [scaled_original_factor _ _ hy,ih,pow_succ]
    ring
theorem scaled_original_phase (m:ℕ) (Ds:List ℤ) {y:ℝ} (hy:0≤y) :
    phase (scaledFactors m Ds (4*y^2))=phase (originalFactors m Ds y) := by
  induction Ds with
  | nil=>simp [phase,scaledFactors,originalFactors]
  | cons D Ds ih=>
    change Complex.arg (scaledFactor m D (4*y^2))+phase (scaledFactors m Ds (4*y^2))=Complex.arg (originalFactor m D y)+phase (originalFactors m Ds y)
    rw [scaled_original_factor _ _ hy,ih]
    exact congrArg (fun x=>x+phase (originalFactors m Ds y)) (Complex.arg_real_mul (originalFactor m D y) (show (0:ℝ)<4 by norm_num))
theorem original_zero_product (m:ℕ) (Ds:List ℤ) :
    (originalFactors m Ds 0).prod=(((Ds.map (fun D:ℤ=>(D:ℝ)/4)).prod:ℝ):ℂ) := by
  induction Ds with
  | nil=>simp [originalFactors]
  | cons D Ds ih=>
    change originalFactor m D 0*(originalFactors m Ds 0).prod=(((D:ℝ)/4)*(Ds.map (fun d:ℤ=>(d:ℝ)/4)).prod:ℝ)
    rw [ih,Complex.ofReal_mul]
    simp [originalFactor]
theorem modulus_zero_radius (m:ℕ) (Ds:List ℤ) :
    modulusVal m Ds 0=((4:ℝ)^Ds.length*zeroRadius Ds)^2 := by
  rw [← scaledProduct_norm_sq m Ds (show (0:ℝ)≥0 by norm_num)]
  have H:=scaled_original_product m Ds (y:=0) (by norm_num)
  norm_num at H
  rw [H,norm_mul,norm_pow,show ‖(4:ℂ)‖=(4:ℝ) by norm_num,original_zero_product,Complex.norm_real]
  rfl
theorem modulus_scaled_original (m:ℕ) (Ds:List ℤ) {y:ℝ} (hy:0≤y) :
    modulusVal m Ds (4*y^2)=((4:ℝ)^Ds.length*‖(originalFactors m Ds y).prod‖)^2 := by
  rw [← scaledProduct_norm_sq m Ds (by positivity),scaled_original_product m Ds hy,norm_mul,norm_pow,show ‖(4:ℂ)‖=(4:ℝ) by norm_num]
theorem scaled_positive_phase_iff {m:ℕ} (hm:0<m) {Ds:List ℤ} (hne:Ds≠[]) {y:ℝ} (hy:0<y) :
    phase (originalFactors m Ds y)≤π ↔
      (∀ j:ℕ,0<j→j<Ds.length→0<evalIntPoly (polyRec m (Ds.take j)).2 (4*y^2))∧
      0≤evalIntPoly (polyRec m Ds).2 (4*y^2) := by
  rw [← scaled_original_phase m Ds hy.le]
  exact scaled_sign_criterion hm Ds hne (by positivity)
theorem unique_positive_height {m:ℕ} (hm:0<m) {Ds:List ℤ} (hne:Ds≠[]) (hD:offsetBound m Ds)
    {c:ℝ} (hc:zeroRadius Ds<c) :
    ∃! y:ℝ,0<y∧‖(originalFactors m Ds y).prod‖=c := by
  have hA:0≤zeroRadius Ds:=abs_nonneg _
  have hcpos:0<c:=hA.trans_lt hc
  have h4:0<(4:ℝ)^Ds.length:=by positivity
  let target:=((4:ℝ)^Ds.length*c)^2
  have htarget:modulusVal m Ds 0<target := by
    rw [modulus_zero_radius]
    dsimp [target]
    have H:=mul_lt_mul_of_pos_left hc h4
    have H0:=mul_nonneg h4.le hA
    nlinarith [sq_nonneg ((4:ℝ)^Ds.length*c-(4:ℝ)^Ds.length*zeroRadius Ds)]
  obtain ⟨X,hX,hunique⟩:=unique_modulus_root hm hne hD htarget
  let y:=Real.sqrt X/2
  have hy:0<y:=div_pos (Real.sqrt_pos.2 hX.1) (by norm_num)
  have hyX:4*y^2=X:=by dsimp [y]; nlinarith [Real.sq_sqrt hX.1.le]
  have H:=modulus_scaled_original m Ds hy.le
  rw [hyX,hX.2] at H
  dsimp [target] at H
  have Hn:0≤(4:ℝ)^Ds.length*‖(originalFactors m Ds y).prod‖ := mul_nonneg h4.le (norm_nonneg _)
  have Hc:0≤(4:ℝ)^Ds.length*c := mul_nonneg h4.le hcpos.le
  have Heq: (4:ℝ)^Ds.length*‖(originalFactors m Ds y).prod‖=(4:ℝ)^Ds.length*c := by nlinarith
  have hyc:‖(originalFactors m Ds y).prod‖=c:=mul_left_cancel₀ h4.ne' Heq
  refine ⟨y,⟨hy,hyc⟩,?_⟩
  intro z hz
  have Hz:modulusVal m Ds (4*z^2)=target := by rw [modulus_scaled_original m Ds hz.1.le,hz.2]
  have HZX:4*z^2=X := hunique _ ⟨mul_pos (by norm_num) (sq_pos_of_pos hz.1),Hz⟩
  nlinarith [hz.1,hy]
theorem outside_scalar_algorithm {m:ℕ} (hm:0<m) {Ds:List ℤ} (hne:Ds≠[]) (hD:offsetBound m Ds)
    {c:ℝ} (hc:zeroRadius Ds<c) :
    (∃! X:ℝ,0<X∧evalIntPoly (modulusPolynomial m Ds) X=(4:ℝ)^(2*Ds.length)*c^2) ∧
    (∃! y:ℝ,0<y∧‖(originalFactors m Ds y).prod‖=c) ∧
    (∀ y:ℝ,0<y→‖(originalFactors m Ds y).prod‖=c→
      (phase (originalFactors m Ds y)≤π ↔
        ((∀ j:ℕ,0<j→j<Ds.length→0<evalIntPoly (polyRec m (Ds.take j)).2 (4*y^2))∧
          0≤evalIntPoly (polyRec m Ds).2 (4*y^2)))) := by
  have hA:0≤zeroRadius Ds:=abs_nonneg _
  have hcpos:0<c:=hA.trans_lt hc
  have h4:0<(4:ℝ)^Ds.length:=by positivity
  have htarget:modulusVal m Ds 0<((4:ℝ)^Ds.length*c)^2 := by
    rw [modulus_zero_radius]
    have H:=mul_lt_mul_of_pos_left hc h4
    have H0:=mul_nonneg h4.le hA
    nlinarith
  have H:=unique_modulus_root hm hne hD htarget
  refine ⟨?_,unique_positive_height hm hne hD hc,?_⟩
  · convert H using 1
    funext X
    rw [modulusPolynomial_eval,show (4:ℝ)^(2*Ds.length)*c^2=((4:ℝ)^Ds.length*c)^2 by rw [Nat.mul_comm,pow_mul,mul_pow]]
  · intro y hy _
    exact scaled_positive_phase_iff hm hne hy
end
end Polyharmonic

#print axioms Polyharmonic.originalFactor
#print axioms Polyharmonic.originalFactors
#print axioms Polyharmonic.zeroRadius
#print axioms Polyharmonic.sqrt_four_sq
#print axioms Polyharmonic.scaled_original_factor
#print axioms Polyharmonic.scaled_original_product
#print axioms Polyharmonic.scaled_original_phase
#print axioms Polyharmonic.original_zero_product
#print axioms Polyharmonic.modulus_zero_radius
#print axioms Polyharmonic.modulus_scaled_original
#print axioms Polyharmonic.scaled_positive_phase_iff
#print axioms Polyharmonic.unique_positive_height
#print axioms Polyharmonic.outside_scalar_algorithm
