import Phase
namespace Polyharmonic
open Complex Real Polynomial
noncomputable section
def scaledFactor (m:ℕ) (D:ℤ) (X:ℝ) : ℂ :=
  (X+(D:ℝ):ℝ)+((4*m*Real.sqrt X:ℝ):ℂ)*Complex.I
def scaledFactors (m:ℕ) (Ds:List ℤ) (X:ℝ) : List ℂ :=
  Ds.map (fun D=>scaledFactor m D X)
def polyStep (m:ℕ) (p:ℤ[X] × ℤ[X]) (D:ℤ) : ℤ[X] × ℤ[X] :=
  ((Polynomial.X+Polynomial.C D)*p.1-Polynomial.C (4*(m:ℤ))*Polynomial.X*p.2,
    Polynomial.C (4*(m:ℤ))*p.1+(Polynomial.X+Polynomial.C D)*p.2)
def polyRec (m:ℕ) (Ds:List ℤ) : ℤ[X] × ℤ[X] := Ds.foldl (polyStep m) (1,0)
def evalIntPoly (p:ℤ[X]) (X:ℝ) : ℝ := p.eval₂ (Int.castRingHom ℝ) X
def evalPair (p:ℤ[X] × ℤ[X]) (X:ℝ) : ℂ :=
  (evalIntPoly p.1 X:ℂ)+((Real.sqrt X*evalIntPoly p.2 X:ℝ):ℂ)*Complex.I
theorem evalPair_step (m:ℕ) (p:ℤ[X] × ℤ[X]) (D:ℤ) {X:ℝ} (hX:0≤X) :
    evalPair (polyStep m p D) X=evalPair p X*scaledFactor m D X := by
  unfold evalPair polyStep evalIntPoly scaledFactor
  apply Complex.ext
  · simp [Complex.mul_re,Complex.mul_im,Polynomial.eval₂_add,Polynomial.eval₂_sub,Polynomial.eval₂_mul]
    rw [← Polynomial.C_eq_intCast D,Polynomial.eval₂_C,Int.coe_castRingHom]
    have hs:=Real.sq_sqrt hX
    linear_combination (4*(m:ℝ)*p.2.eval₂ (Int.castRingHom ℝ) X)*hs
  · simp [Complex.mul_re,Complex.mul_im,Polynomial.eval₂_add,Polynomial.eval₂_sub,Polynomial.eval₂_mul]
    rw [← Polynomial.C_eq_intCast D,Polynomial.eval₂_C,Int.coe_castRingHom]
    simp
    ring
theorem fold_evalPair (m:ℕ) (Ds:List ℤ) (p:ℤ[X] × ℤ[X]) {X:ℝ} (hX:0≤X) :
    evalPair (Ds.foldl (polyStep m) p) X=evalPair p X*(scaledFactors m Ds X).prod := by
  induction Ds generalizing p with
  | nil=>simp [scaledFactors]
  | cons D Ds ih=>
    rw [List.foldl_cons,ih,evalPair_step _ _ _ hX]
    simp [scaledFactors,mul_assoc]
theorem polyRec_product (m:ℕ) (Ds:List ℤ) {X:ℝ} (hX:0≤X) :
    evalPair (polyRec m Ds) X=(scaledFactors m Ds X).prod := by
  unfold polyRec
  rw [fold_evalPair m Ds _ hX]
  simp [evalPair,evalIntPoly]
theorem polyRec_append (m:ℕ) (Ds:List ℤ) (D:ℤ) :
    polyRec m (Ds++[D])=polyStep m (polyRec m Ds) D := by
  simp [polyRec,List.foldl_append]
theorem evalPair_im (p:ℤ[X] × ℤ[X]) (X:ℝ) :
    (evalPair p X).im=Real.sqrt X*evalIntPoly p.2 X := by simp [evalPair]
theorem scaledFactors_positive {m:ℕ} (hm:0<m) (Ds:List ℤ) {X:ℝ} (hX:0<X) :
    positiveFactors (scaledFactors m Ds X) := by
  intro z hz
  obtain ⟨D,hD,rfl⟩:=List.mem_map.mp hz
  simp [scaledFactor,hm,Real.sqrt_pos.2 hX]
theorem scaledFactors_take (m:ℕ) (Ds:List ℤ) (X:ℝ) (j:ℕ) : (scaledFactors m Ds X).take j=scaledFactors m (Ds.take j) X := by simp [scaledFactors,List.map_take]
theorem scaled_sign_criterion {m:ℕ} (hm:0<m) (Ds:List ℤ) (hne:Ds≠[]) {X:ℝ} (hX:0<X) :
    phase (scaledFactors m Ds X)≤π ↔
      (∀ j:ℕ,0<j→j<Ds.length→0<evalIntPoly (polyRec m (Ds.take j)).2 X)∧
      0≤evalIntPoly (polyRec m Ds).2 X := by
  rw [phase_signs_iff (scaledFactors_positive hm Ds hX) (by simpa [scaledFactors] using hne)]
  unfold prefixSigns
  have hs:0<Real.sqrt X:=Real.sqrt_pos.2 hX
  constructor
  · rintro ⟨hp,hf⟩
    refine ⟨?_,?_⟩
    · intro j hj hjD
      have H:=hp j hj (by simpa [scaledFactors] using hjD)
      rw [scaledFactors_take,← polyRec_product m (Ds.take j) hX.le,evalPair_im] at H
      exact (mul_pos_iff_of_pos_left hs).mp H
    · rw [← polyRec_product m Ds hX.le,evalPair_im] at hf
      exact (mul_nonneg_iff_of_pos_left hs).mp hf
  · rintro ⟨hp,hf⟩
    refine ⟨?_,?_⟩
    · intro j hj hjD
      rw [scaledFactors_take,← polyRec_product m (Ds.take j) hX.le,evalPair_im]
      exact mul_pos hs (hp j hj (by simpa [scaledFactors] using hjD))
    · rw [← polyRec_product m Ds hX.le,evalPair_im]
      exact mul_nonneg hs.le hf
end
end Polyharmonic

#print axioms Polyharmonic.scaledFactor
#print axioms Polyharmonic.scaledFactors
#print axioms Polyharmonic.polyStep
#print axioms Polyharmonic.polyRec
#print axioms Polyharmonic.evalIntPoly
#print axioms Polyharmonic.evalPair
#print axioms Polyharmonic.evalPair_step
#print axioms Polyharmonic.fold_evalPair
#print axioms Polyharmonic.polyRec_product
#print axioms Polyharmonic.polyRec_append
#print axioms Polyharmonic.evalPair_im
#print axioms Polyharmonic.scaledFactors_positive
#print axioms Polyharmonic.scaledFactors_take
#print axioms Polyharmonic.scaled_sign_criterion
