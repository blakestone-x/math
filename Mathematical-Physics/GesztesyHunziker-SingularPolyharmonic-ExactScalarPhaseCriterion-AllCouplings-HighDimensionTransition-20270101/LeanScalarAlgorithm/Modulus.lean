import PolynomialRecurrence
namespace Polyharmonic
open Complex Real Polynomial
noncomputable section
def modulusFactor (m:ℕ) (D:ℤ) (X:ℝ) : ℝ := (X+D)^2+16*m^2*X
def modulusVal (m:ℕ) (Ds:List ℤ) (X:ℝ) : ℝ :=
  (Ds.map (fun D=>modulusFactor m D X)).prod
def modulusPolynomial (m:ℕ) (Ds:List ℤ) : ℤ[X] :=
  (Ds.map (fun D=>(Polynomial.X+Polynomial.C D)^2+Polynomial.C (16*(m:ℤ)^2)*Polynomial.X)).prod
theorem modulusPolynomial_eval (m:ℕ) (Ds:List ℤ) (X:ℝ) :
    evalIntPoly (modulusPolynomial m Ds) X=modulusVal m Ds X := by
  induction Ds with
  | nil=>simp [modulusPolynomial,modulusVal,evalIntPoly]
  | cons D Ds ih=>
    change evalIntPoly (((Polynomial.X+Polynomial.C D)^2+Polynomial.C (16*(m:ℤ)^2)*Polynomial.X)*modulusPolynomial m Ds) X =
      modulusFactor m D X*modulusVal m Ds X
    unfold evalIntPoly at *
    rw [Polynomial.eval₂_mul,ih]
    simp only [Polynomial.eval₂_add,Polynomial.eval₂_mul,Polynomial.eval₂_pow,Polynomial.eval₂_X,Polynomial.eval₂_C,
      Int.coe_castRingHom,Int.cast_mul,Int.cast_pow,Int.cast_ofNat,Int.cast_natCast,modulusFactor]
theorem scaledFactor_norm_sq (m:ℕ) (D:ℤ) {X:ℝ} (hX:0≤X) :
    ‖scaledFactor m D X‖^2=modulusFactor m D X := by
  rw [Complex.sq_norm,Complex.normSq_apply]
  unfold scaledFactor modulusFactor
  simp
  have hs:=Real.sq_sqrt hX
  linear_combination (16*(m:ℝ)^2)*hs
theorem scaledProduct_norm_sq (m:ℕ) (Ds:List ℤ) {X:ℝ} (hX:0≤X) :
    ‖(scaledFactors m Ds X).prod‖^2=modulusVal m Ds X := by
  induction Ds with
  | nil=>simp [scaledFactors,modulusVal]
  | cons D Ds ih=>
    simp only [scaledFactors,List.map_cons,List.prod_cons,norm_mul,mul_pow,modulusVal]
    change ‖scaledFactor m D X‖^2*‖(scaledFactors m Ds X).prod‖^2=modulusFactor m D X*modulusVal m Ds X
    rw [scaledFactor_norm_sq _ _ hX,ih]
theorem modulusFactor_expand (m:ℕ) (D:ℤ) (X:ℝ) :
    modulusFactor m D X=X^2+(2*(D:ℝ)+16*m^2)*X+(D:ℝ)^2 := by unfold modulusFactor; ring
def offsetBound (m:ℕ) (Ds:List ℤ) : Prop := ∀ D∈Ds,-4*(m:ℝ)^2≤(D:ℝ)
theorem modulusFactor_lower {m:ℕ} {D:ℤ} (hD:-4*(m:ℝ)^2≤(D:ℝ)) {X:ℝ} (hX:0≤X) :
    X^2≤modulusFactor m D X := by
  rw [modulusFactor_expand]
  have H:0≤2*(D:ℝ)+16*m^2 := by nlinarith [sq_nonneg (m:ℝ)]
  nlinarith [mul_nonneg H hX,sq_nonneg (D:ℝ)]
theorem modulusFactor_strict {m:ℕ} (hm:0<m) {D:ℤ} (hD:-4*(m:ℝ)^2≤(D:ℝ))
    {X Y:ℝ} (hX:0≤X) (hXY:X<Y) : modulusFactor m D X<modulusFactor m D Y := by
  rw [modulusFactor_expand,modulusFactor_expand]
  have hm':0<(m:ℝ) := by exact_mod_cast hm
  have H:0<Y+X+2*(D:ℝ)+16*m^2 := by nlinarith [sq_pos_of_pos hm']
  nlinarith [mul_pos (sub_pos.mpr hXY) H]
theorem modulusVal_nonneg {m:ℕ} {Ds:List ℤ} (hD:offsetBound m Ds) {X:ℝ} (hX:0≤X) :
    0≤modulusVal m Ds X := by
  induction Ds with
  | nil=>simp [modulusVal]
  | cons D Ds ih=>
    have hd:=modulusFactor_lower (hD D (by simp)) hX
    simp only [modulusVal,List.map_cons,List.prod_cons]
    exact mul_nonneg ((sq_nonneg X).trans hd) (ih (fun d hd=>hD d (List.mem_cons_of_mem _ hd)))
theorem modulusVal_pos {m:ℕ} {Ds:List ℤ} (hD:offsetBound m Ds) {X:ℝ} (hX:0<X) :
    0<modulusVal m Ds X := by
  induction Ds with
  | nil=>simp [modulusVal]
  | cons D Ds ih=>
    have hd:=modulusFactor_lower (hD D (by simp)) hX.le
    simp only [modulusVal,List.map_cons,List.prod_cons]
    exact mul_pos ((sq_pos_of_pos hX).trans_le hd) (ih (fun d hd=>hD d (List.mem_cons_of_mem _ hd)))
theorem modulusVal_mono {m:ℕ} (hm:0<m) {Ds:List ℤ} (hD:offsetBound m Ds) {X Y:ℝ} (hX:0≤X) (hXY:X≤Y) :
    modulusVal m Ds X≤modulusVal m Ds Y := by
  induction Ds with
  | nil=>simp [modulusVal]
  | cons D Ds ih=>
    have hd:=hD D (by simp)
    have htail:offsetBound m Ds:=fun d hd=>hD d (List.mem_cons_of_mem _ hd)
    simp only [modulusVal,List.map_cons,List.prod_cons]
    have H:modulusFactor m D X≤modulusFactor m D Y := by
      rcases lt_or_eq_of_le hXY with hh|rfl
      · exact (modulusFactor_strict hm hd hX hh).le
      · exact le_rfl
    exact mul_le_mul H (ih htail) (modulusVal_nonneg htail hX) ((sq_nonneg Y).trans (modulusFactor_lower hd (hX.trans hXY)))
theorem modulusVal_strict {m:ℕ} (hm:0<m) {Ds:List ℤ} (hne:Ds≠[]) (hD:offsetBound m Ds)
    {X Y:ℝ} (hX:0≤X) (hXY:X<Y) : modulusVal m Ds X<modulusVal m Ds Y := by
  cases Ds with
  | nil=>contradiction
  | cons D Ds=>
    have hd:=hD D (by simp)
    have htail:offsetBound m Ds:=fun d hd=>hD d (List.mem_cons_of_mem _ hd)
    simp only [modulusVal,List.map_cons,List.prod_cons]
    calc modulusFactor m D X*modulusVal m Ds X ≤ modulusFactor m D X*modulusVal m Ds Y :=
          mul_le_mul_of_nonneg_left (modulusVal_mono hm htail hX hXY.le) ((sq_nonneg X).trans (modulusFactor_lower hd hX))
      _ < modulusFactor m D Y*modulusVal m Ds Y :=
          mul_lt_mul_of_pos_right (modulusFactor_strict hm hd hX hXY) (modulusVal_pos htail (hX.trans_lt hXY))
theorem modulusVal_continuous (m:ℕ) (Ds:List ℤ) : Continuous (modulusVal m Ds) := by
  induction Ds with
  | nil=>exact continuous_const
  | cons D Ds ih=>
    have H:Continuous (modulusFactor m D) := by unfold modulusFactor; fun_prop
    exact H.mul ih
theorem modulusVal_ge_one {m:ℕ} {Ds:List ℤ} (hD:offsetBound m Ds) {X:ℝ} (hX:1≤X) :
    1≤modulusVal m Ds X := by
  induction Ds with
  | nil=>simp [modulusVal]
  | cons D Ds ih=>
    have htail:offsetBound m Ds:=fun d hd=>hD d (List.mem_cons_of_mem _ hd)
    have hd:1≤modulusFactor m D X := (show 1≤X^2 by nlinarith).trans (modulusFactor_lower (hD D (by simp)) (by linarith))
    simp only [modulusVal,List.map_cons,List.prod_cons]
    change 1≤modulusFactor m D X*modulusVal m Ds X
    simpa using mul_le_mul hd (ih htail) (by norm_num : (0:ℝ)≤1) (by linarith)
theorem modulusVal_ge_square {m:ℕ} {Ds:List ℤ} (hne:Ds≠[]) (hD:offsetBound m Ds) {X:ℝ} (hX:1≤X) :
    X^2≤modulusVal m Ds X := by
  cases Ds with
  | nil=>contradiction
  | cons D Ds=>
    have htail:offsetBound m Ds:=fun d hd=>hD d (List.mem_cons_of_mem _ hd)
    have hd:=modulusFactor_lower (hD D (by simp)) (show 0≤X by linarith)
    simp only [modulusVal,List.map_cons,List.prod_cons]
    calc X^2≤modulusFactor m D X:=hd
      _≤modulusFactor m D X*modulusVal m Ds X:=by
        simpa using mul_le_mul_of_nonneg_left (modulusVal_ge_one htail hX) ((sq_nonneg X).trans hd)
theorem unique_modulus_root {m:ℕ} (hm:0<m) {Ds:List ℤ} (hne:Ds≠[]) (hD:offsetBound m Ds)
    {target:ℝ} (htarget:modulusVal m Ds 0<target) :
    ∃! X:ℝ,0<X∧modulusVal m Ds X=target := by
  have hpos:0<target:=(modulusVal_nonneg hD (by norm_num)).trans_lt htarget
  let Y:=target+1
  have hY:1≤Y:=by dsimp [Y]; linarith
  have hlt:target<modulusVal m Ds Y :=
    (show target<Y^2 by dsimp [Y]; nlinarith).trans_le (modulusVal_ge_square hne hD hY)
  have hmem : target∈Set.Icc (modulusVal m Ds 0) (modulusVal m Ds Y) := ⟨htarget.le,hlt.le⟩
  obtain ⟨X,hX,h⟩:=intermediate_value_Icc (show 0≤Y by linarith) (modulusVal_continuous m Ds).continuousOn hmem
  have hXpos:0<X:=by
    by_contra hn
    have he:X=0:=le_antisymm (le_of_not_gt hn) hX.1
    rw [he] at h
    exact (ne_of_lt htarget) h
  refine ⟨X,⟨hXpos,h⟩,?_⟩
  intro Y hy
  by_contra hn
  rcases lt_or_gt_of_ne hn with hh|hh
  · have H:=modulusVal_strict hm hne hD hy.1.le hh
    rw [hy.2,h] at H
    exact (lt_irrefl _) H
  · have H:=modulusVal_strict hm hne hD hXpos.le hh
    rw [h,hy.2] at H
    exact (lt_irrefl _) H
end
end Polyharmonic

#print axioms Polyharmonic.modulusFactor
#print axioms Polyharmonic.modulusVal
#print axioms Polyharmonic.modulusPolynomial
#print axioms Polyharmonic.modulusPolynomial_eval
#print axioms Polyharmonic.scaledFactor_norm_sq
#print axioms Polyharmonic.scaledProduct_norm_sq
#print axioms Polyharmonic.modulusFactor_expand
#print axioms Polyharmonic.offsetBound
#print axioms Polyharmonic.modulusFactor_lower
#print axioms Polyharmonic.modulusFactor_strict
#print axioms Polyharmonic.modulusVal_nonneg
#print axioms Polyharmonic.modulusVal_pos
#print axioms Polyharmonic.modulusVal_mono
#print axioms Polyharmonic.modulusVal_strict
#print axioms Polyharmonic.modulusVal_continuous
#print axioms Polyharmonic.modulusVal_ge_one
#print axioms Polyharmonic.modulusVal_ge_square
#print axioms Polyharmonic.unique_modulus_root
