import Walsh.Scale
import Mathlib.NumberTheory.Padics.PadicVal.Basic
namespace Walsh
variable {p : ℕ} [Fact p.Prime]
theorem add_unique_valuation {a b : ℚ} (ha : a≠0) (hb : b≠0)
    (h : padicValRat p a < padicValRat p b) :
    a+b≠0 ∧ padicValRat p (a+b)=padicValRat p a := by
  have hn : a+b≠0 := by
    intro he
    have hab : a = -b := by linarith
    rw [hab,padicValRat.neg] at h
    exact lt_irrefl _ h
  exact ⟨hn,padicValRat.add_eq_of_lt hn ha hb h⟩
/-- The actual valuation parity assertion in the 2-isogeny descent support argument. -/
theorem rational_x_even_outside_B {A B : ℤ} {x y : ℚ} (hx : x≠0)
    (hB : ¬(p:ℤ)∣B) (heq : y^2=x^3+(A:ℚ)*x^2+(B:ℚ)*x) :
    Even (padicValRat p x) := by
  have hB0 : (B:ℚ)≠0 := by
    have h : B≠0 := by intro hh; subst B; exact hB (dvd_zero _)
    exact_mod_cast h
  have hvB : padicValRat p (B:ℚ)=0 := by
    rw [padicValRat.of_int,padicValInt.eq_zero_of_not_dvd hB]
    norm_num
  have hvA : 0≤padicValRat p (A:ℚ) := by rw [padicValRat.of_int]; exact Int.natCast_nonneg _
  have hvx2 : padicValRat p (x^2)=2*padicValRat p x := by rw [padicValRat.pow hx]; norm_num
  have hfac : y^2=x*(x^2+(A:ℚ)*x+(B:ℚ)) := by rw [heq]; ring
  rcases lt_trichotomy (padicValRat p x) 0 with hneg|hzero|hpos
  · have hAx : padicValRat p (x^2) < padicValRat p ((A:ℚ)*x) := by
      by_cases hA : (A:ℚ)=0
      · rw [hA,zero_mul,padicValRat.zero,hvx2]; omega
      · rw [padicValRat.mul hA hx,hvx2]; omega
    have hBb : padicValRat p (x^2) < padicValRat p (B:ℚ) := by rw [hvx2,hvB]; omega
    have hsum : x^2+((A:ℚ)*x+(B:ℚ))≠0 ∧
        padicValRat p (x^2+((A:ℚ)*x+(B:ℚ)))=padicValRat p (x^2) := by
      by_cases h0 : (A:ℚ)*x+(B:ℚ)=0
      · simp [h0,pow_ne_zero 2 hx]
      · exact add_unique_valuation (pow_ne_zero 2 hx) h0
          (padicValRat.lt_add_of_lt h0 hAx hBb)
    rw [← add_assoc] at hsum
    have hy : y≠0 := by
      intro hy
      rw [hy,zero_pow (by decide : 2≠0)] at hfac
      exact mul_ne_zero hx hsum.1 hfac.symm
    have hval := congrArg (padicValRat p) hfac
    rw [padicValRat.pow hy,padicValRat.mul hx hsum.1,hsum.2,hvx2] at hval
    norm_num at hval
    exact ⟨padicValRat p y-padicValRat p x,by omega⟩
  · simp [hzero]
  · have hsum : x^2+(A:ℚ)*x+(B:ℚ)≠0 ∧
        padicValRat p (x^2+(A:ℚ)*x+(B:ℚ))=padicValRat p (B:ℚ) := by
      by_cases hA : (A:ℚ)=0
      · rw [hA,zero_mul,add_zero,add_comm]
        exact add_unique_valuation hB0 (pow_ne_zero 2 hx) (by rw [hvB,hvx2]; omega)
      · by_cases h0 : x^2+(A:ℚ)*x=0
        · simp [h0,hB0]
        · have hval : padicValRat p (B:ℚ) < padicValRat p (x^2+(A:ℚ)*x) :=
            padicValRat.lt_add_of_lt h0 (by rw [hvB,hvx2]; omega)
              (by rw [hvB,padicValRat.mul hA hx]; omega)
          rw [add_comm]
          exact add_unique_valuation hB0 h0 hval
    have hy : y≠0 := by
      intro hy
      rw [hy,zero_pow (by decide : 2≠0)] at hfac
      exact mul_ne_zero hx hsum.1 hfac.symm
    have hval := congrArg (padicValRat p) hfac
    rw [padicValRat.pow hy,padicValRat.mul hx hsum.1,hsum.2,hvB] at hval
    norm_num at hval
    exact ⟨padicValRat p y,by omega⟩
end Walsh

#print axioms Walsh.add_unique_valuation
#print axioms Walsh.rational_x_even_outside_B
