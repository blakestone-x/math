import CCTBridge
set_option maxRecDepth 10000
set_option maxHeartbeats 20000000
open BigOperators Matrix
namespace CCTExact
abbrev GI := ℤ × ℤ
def phase (k : Fin 4) : GI :=
  ((#[1,0,-1,0] : Array ℤ).getD k.val 0, (#[0,1,0,-1] : Array ℤ).getD k.val 0)
def gm (x y : GI) : GI := (x.1*y.1-x.2*y.2, x.1*y.2+x.2*y.1)
def gc (x : GI) : GI := (x.1,-x.2)
def toC (x : GI) : ℂ := ⟨(x.1:ℝ),(x.2:ℝ)⟩
lemma toC_gm (x y : GI) : toC (gm x y) = toC x * toC y := by
  apply Complex.ext <;> simp [toC, gm, Complex.mul_re, Complex.mul_im]
lemma toC_gc (x : GI) : toC (gc x) = star (toC x) := by
  apply Complex.ext <;> simp [toC, gc]
theorem phase_norm : ∀ k : Fin 4, (phase k).1^2+(phase k).2^2=1 := by decide
theorem phase_cross : ∀ a b c d : Fin 4,
    (gm (gm (phase a) (gc (phase b))) (gm (phase c) (gc (phase d)))).1 =
      cos4 ((a.val:ℤ)-(b.val:ℤ)+(c.val:ℤ)-(d.val:ℤ)) := by decide
def displayedE (i j : Fin 14) : ℕ := (#[#[ 0,0,0,0,0,0,0,0,0,0,0,0,0,0 ],#[ 0,0,0,2,2,0,3,2,2,1,3,2,1,0 ],#[ 0,0,1,1,1,3,0,3,2,3,2,0,2,2 ],#[ 0,0,1,3,3,3,2,1,1,2,0,1,3,2 ],#[ 0,0,3,0,2,1,2,3,0,0,1,2,2,2 ],#[ 0,1,2,3,2,2,3,1,0,3,2,0,1,0 ],#[ 0,1,3,1,0,2,2,3,3,2,3,1,0,1 ],#[ 0,2,0,0,2,1,1,1,2,3,3,3,0,2 ],#[ 0,2,0,3,1,2,0,2,3,1,1,1,3,3 ],#[ 0,2,1,2,0,0,2,2,0,0,2,3,3,1 ],#[ 0,2,2,0,1,3,2,0,2,1,0,3,2,0 ],#[ 0,2,3,2,3,0,1,3,1,2,1,0,1,3 ],#[ 0,3,2,1,0,1,0,1,0,2,3,2,2,3 ],#[ 0,3,2,2,3,2,0,0,2,0,1,2,0,1 ]].getD i.val #[]).getD j.val 0
theorem exact_displayed_exponents : ∀ i j : Fin 14, exps i.val j.val = displayedE i j := by decide
def exp4 (i j : ℕ) : Fin 4 := ⟨exps i j, exp_range i j⟩
def Hint (i j : ℕ) : GI := phase (exp4 i j)
def H (i j : ℕ) : ℂ := toC (Hint i j)
def reInner (i j : Fin 14) : ℤ :=
  ∑ k : Fin 14, (gm (Hint i.val k.val) (gc (Hint j.val k.val))).1
def imInner (i j : Fin 14) : ℤ :=
  ∑ k : Fin 14, (gm (Hint i.val k.val) (gc (Hint j.val k.val))).2
theorem realInner_exact : ∀ i j : Fin 14, reInner i j=if i=j then 14 else 0 := by decide
theorem imagInner_exact : ∀ i j : Fin 14, imInner i j=0 := by decide
theorem H_flat (i j : ℕ) : Complex.normSq (H i j)=1 := by
  unfold H toC Hint
  rw [Complex.normSq_apply]
  have hz : ((phase (exp4 i j)).1:ℝ)^2+((phase (exp4 i j)).2:ℝ)^2=1 := by
    exact_mod_cast phase_norm (exp4 i j)
  change ((phase (exp4 i j)).1:ℝ)*((phase (exp4 i j)).1:ℝ)+
    ((phase (exp4 i j)).2:ℝ)*((phase (exp4 i j)).2:ℝ)=1
  nlinarith
theorem H_row_orthogonal (i j : Fin 14) :
    (∑ k : Fin 14, H i.val k.val * star (H j.val k.val)) = if i=j then 14 else 0 := by
  simp_rw [H, ← toC_gc, ← toC_gm]
  apply Complex.ext
  · change Complex.reAddGroupHom (∑ k : Fin 14, toC (gm (Hint i.val k.val) (gc (Hint j.val k.val)))) = _
    rw [map_sum]
    change (∑ k : Fin 14, ((gm (Hint i.val k.val) (gc (Hint j.val k.val))).1:ℝ)) = _
    rw [← Int.cast_sum]
    change (reInner i j:ℝ) = _
    rw [realInner_exact]
    split_ifs <;> norm_num
  · change Complex.imAddGroupHom (∑ k : Fin 14, toC (gm (Hint i.val k.val) (gc (Hint j.val k.val)))) = _
    rw [map_sum]
    change (∑ k : Fin 14, ((gm (Hint i.val k.val) (gc (Hint j.val k.val))).2:ℝ)) = _
    rw [← Int.cast_sum]
    change (imInner i j:ℝ) = _
    rw [imagInner_exact]
    split_ifs <;> norm_num
noncomputable def U (i j : Fin 14) : ℂ := H i.val j.val / (Real.sqrt (14:ℝ):ℂ)
theorem U_flat (i j : Fin 14) : Complex.normSq (U i j)=1/14 := by
  unfold U
  rw [Complex.normSq_div, H_flat, Complex.normSq_ofReal, Real.mul_self_sqrt (by norm_num)]
theorem U_row_orthogonal (i j : Fin 14) :
    (∑ k : Fin 14, U i k * star (U j k)) = if i=j then 1 else 0 := by
  have hs : (Real.sqrt (14:ℝ):ℂ)*(Real.sqrt (14:ℝ):ℂ)=14 := by
    exact_mod_cast Real.mul_self_sqrt (x:=14) (by norm_num)
  calc
    _ = ∑ k : Fin 14, (H i.val k.val * star (H j.val k.val))/14 := by
      apply Finset.sum_congr rfl
      intro k _
      unfold U
      rw [star_div₀]
      have hstar : star (Real.sqrt (14:ℝ):ℂ)=(Real.sqrt (14:ℝ):ℂ) := by
        simp
      rw [hstar, div_mul_div_comm, hs]
    _ = (∑ k : Fin 14, H i.val k.val * star (H j.val k.val))/14 := by
      rw [Finset.sum_div]
    _ = _ := by rw [H_row_orthogonal]; split_ifs <;> norm_num
theorem Lambda_actual_cross (i j : Fin 196) :
    Lambda i j =
      (H (j.val/14) (i.val%14) * star (H (j.val/14) (j.val%14)) *
       (H (i.val/14) (j.val%14) * star (H (i.val/14) (i.val%14)))).re / 14 := by
  unfold Lambda H
  rw [← toC_gc, ← toC_gc, ← toC_gm, ← toC_gm, ← toC_gm]
  unfold toC Hint
  rw [phase_cross]
  rfl
def rowIndex (i : Fin 196) : Fin 14 := ⟨i.val/14, by have := i.isLt; omega⟩
def colIndex (i : Fin 196) : Fin 14 := ⟨i.val%14, Nat.mod_lt _ (by norm_num)⟩
theorem Lambda_normalized_cross (i j : Fin 196) :
    Lambda i j = 14 *
      (U (rowIndex j) (colIndex i) * star (U (rowIndex j) (colIndex j)) *
       (U (rowIndex i) (colIndex j) * star (U (rowIndex i) (colIndex i)))).re := by
  have hs : (Real.sqrt (14:ℝ):ℂ)*(Real.sqrt (14:ℝ):ℂ)=14 := by
    exact_mod_cast Real.mul_self_sqrt (x:=14) (by norm_num)
  have hstar : star (Real.sqrt (14:ℝ):ℂ)=(Real.sqrt (14:ℝ):ℂ) := by simp
  rw [Lambda_actual_cross]
  unfold U rowIndex colIndex
  simp only [star_div₀, hstar, div_mul_div_comm, hs]
  rw [show (14:ℂ)*14=((196:ℝ):ℂ) by norm_num, Complex.div_ofReal_re]
  ring
#print axioms exact_displayed_exponents
#print axioms phase_cross
#print axioms H_flat
#print axioms H_row_orthogonal
#print axioms U_flat
#print axioms U_row_orthogonal
#print axioms Lambda_actual_cross
#print axioms Lambda_normalized_cross
end CCTExact
