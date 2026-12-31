import Zeiner.Embedding
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Data.Real.Sqrt
namespace Zeiner
open scoped Matrix

theorem sqrt_two_independent (a b : ℚ) (h : (a:ℝ)+(b:ℝ)*Real.sqrt 2=0) :
    a=0 ∧ b=0 := by
  by_cases hb : b=0
  · subst b
    norm_num at h
    exact ⟨by exact_mod_cast h,rfl⟩
  · have Hb : (b:ℝ)≠0 := by exact_mod_cast hb
    exfalso
    apply irrational_sqrt_two
    refine ⟨-a/b,?_⟩
    push_cast
    apply (div_eq_iff Hb).mpr
    linarith

theorem rational_square_two (a b : ℚ) (h : a^2=2*b^2) : a=0 ∧ b=0 := by
  have hreal : (a:ℝ)^2=2*(b:ℝ)^2 := by exact_mod_cast h
  have hsq := Real.sq_sqrt (show 0≤(2:ℝ) by norm_num)
  have H : ((a:ℝ)-(b:ℝ)*Real.sqrt 2)*((a:ℝ)+(b:ℝ)*Real.sqrt 2)=0 := by
    calc
      _ = (a:ℝ)^2-(b:ℝ)^2*(Real.sqrt 2)^2 := by ring
      _ = _ := by rw [hsq,hreal]; ring
  rcases mul_eq_zero.mp H with H|H
  · have hh : (a:ℝ)+((-b:ℚ):ℝ)*Real.sqrt 2=0 := by push_cast; linarith
    obtain ⟨ha,hb⟩:=sqrt_two_independent a (-b) hh
    exact ⟨ha,neg_eq_zero.mp hb⟩
  · exact sqrt_two_independent a b H

noncomputable def alpha : ℝ := Real.sqrt (Real.sqrt 2)
noncomputable def explicitGram : Fin 4→ℝ := fun i=>alpha^i.val

theorem alpha_pos : 0<alpha := Real.sqrt_pos.mpr (Real.sqrt_pos.mpr (by norm_num))

theorem alpha_sq : alpha^2=Real.sqrt 2 := Real.sq_sqrt (Real.sqrt_nonneg _)

theorem quartic_independent (a b c d : ℚ)
    (h : (a:ℝ)+(b:ℝ)*alpha+(c:ℝ)*alpha^2+(d:ℝ)*alpha^3=0) :
    a=0 ∧ b=0 ∧ c=0 ∧ d=0 := by
  have hs := Real.sq_sqrt (show 0≤(2:ℝ) by norm_num)
  have ha : (a:ℝ)+(c:ℝ)*Real.sqrt 2 = -((b:ℝ)+(d:ℝ)*Real.sqrt 2)*alpha := by
    rw [← alpha_sq]
    linear_combination h
  have H := congrArg (fun x : ℝ=>x^2) ha
  change ((a:ℝ)+(c:ℝ)*Real.sqrt 2)^2= (-((b:ℝ)+(d:ℝ)*Real.sqrt 2)*alpha)^2 at H
  have H' : ((a^2+2*c^2-4*b*d:ℚ):ℝ)+((2*a*c-b^2-2*d^2:ℚ):ℝ)*Real.sqrt 2=0 := by
    push_cast
    rw [show ((a:ℝ)+(c:ℝ)*Real.sqrt 2)^2=(a:ℝ)^2+2*(c:ℝ)^2+2*(a:ℝ)*(c:ℝ)*Real.sqrt 2 by
      calc
        _ = (a:ℝ)^2+(c:ℝ)^2*(Real.sqrt 2)^2+2*(a:ℝ)*(c:ℝ)*Real.sqrt 2 := by ring
        _ = _ := by rw [hs]; ring] at H
    rw [show (-((b:ℝ)+(d:ℝ)*Real.sqrt 2)*alpha)^2=
      ((b:ℝ)^2+2*(d:ℝ)^2)*(Real.sqrt 2)+4*(b:ℝ)*(d:ℝ) by
      calc
        _ = (((b:ℝ)^2+(d:ℝ)^2*(Real.sqrt 2)^2)+2*(b:ℝ)*(d:ℝ)*Real.sqrt 2)*alpha^2 := by ring
        _ = _ := by rw [hs,alpha_sq]; nlinarith [congrArg (fun x : ℝ=>2*(b:ℝ)*(d:ℝ)*x) hs]] at H
    linear_combination H
  obtain ⟨h1,h2⟩:=sqrt_two_independent (a^2+2*c^2-4*b*d) (2*a*c-b^2-2*d^2) H'
  have H1 : a^2+2*c^2=4*b*d := sub_eq_zero.mp h1
  have H2 : 2*a*c=b^2+2*d^2 := by linarith
  have Hnorm : (a^2-2*c^2)^2+2*(b^2-2*d^2)^2=0 := by
    calc
      _ = (a^2+2*c^2)^2-2*(2*a*c)^2+2*(b^2-2*d^2)^2 := by ring
      _ = _ := by rw [H1,H2]; ring
  have hA : a^2-2*c^2=0 := by nlinarith [sq_nonneg (a^2-2*c^2),sq_nonneg (b^2-2*d^2)]
  have hB : b^2-2*d^2=0 := by nlinarith [sq_nonneg (a^2-2*c^2),sq_nonneg (b^2-2*d^2)]
  obtain ⟨hA,hC⟩:=rational_square_two a c (sub_eq_zero.mp hA)
  obtain ⟨hB,hD⟩:=rational_square_two b d (sub_eq_zero.mp hB)
  exact ⟨hA,hB,hC,hD⟩

theorem explicitGram_independent : LinearIndependent ℚ explicitGram := by
  apply linearIndependent_iff''.mpr
  intro s g hg h
  have H : ∑ i : Fin 4, g i • explicitGram i=0 := by
    rw [← h]
    exact (Finset.sum_subset (Finset.subset_univ s) fun i hi hni=>by rw [hg i hni,zero_smul]).symm
  rw [Fin.sum_univ_four] at H
  simp only [explicitGram,Rat.smul_def]
    at H
  norm_num at H
  obtain ⟨h0,h1,h2,h3⟩:=quartic_independent (g 0) (g 1) (g 2) (g 3) H
  intro i
  fin_cases i <;> assumption

theorem explicitGram_positive (i : Fin 4) : 0<explicitGram i := pow_pos alpha_pos _

theorem explicit_real_coincidence_exact (B : Matrix (Fin 4) (Fin 4) ℝ) :
    (Bᵀ*Matrix.diagonal explicitGram*B=Matrix.diagonal explicitGram ∧
      0<(realCSL B).relIndex LR ∧ 0<(realCSL B).relIndex (BL B)) ↔
    ∃ e : Sign, B=Matrix.diagonal (fun i=>sgn (e i)) :=
  commensurate_gram_exact B explicitGram explicitGram_independent

end Zeiner

#print axioms Zeiner.sqrt_two_independent
#print axioms Zeiner.rational_square_two
#print axioms Zeiner.alpha_pos
#print axioms Zeiner.alpha_sq
#print axioms Zeiner.quartic_independent
#print axioms Zeiner.explicitGram_independent
#print axioms Zeiner.explicitGram_positive
#print axioms Zeiner.explicit_real_coincidence_exact
