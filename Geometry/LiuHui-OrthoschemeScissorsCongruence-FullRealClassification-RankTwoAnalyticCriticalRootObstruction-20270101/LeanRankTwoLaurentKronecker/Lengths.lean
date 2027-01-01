import RankTwo
noncomputable section
namespace Orthoscheme
theorem rational_denominator_clear (p q : ℚ) :
    ∃ (L : ℕ) (P Q : ℤ), 0 < L ∧ (p:ℝ)=(P:ℝ)/L ∧ (q:ℝ)=(Q:ℝ)/L := by
  refine ⟨p.den*q.den,p.num*q.den,q.num*p.den,Nat.mul_pos p.den_pos q.den_pos,?_,?_⟩
  · have hp : (p:ℝ)=(p.num:ℝ)/p.den := by exact_mod_cast p.num_div_den.symm
    push_cast
    rw [hp]
    field_simp
  · have hq : (q:ℝ)=(q.num:ℝ)/q.den := by exact_mod_cast q.num_div_den.symm
    push_cast
    rw [hq]
    field_simp
theorem rank_two_trigonometric_rationality
    {A C D : ℝ} {p q : ℚ} (hp : p ≠ 0) (hq : q ≠ 0)
    (hm : 1 < |(p:ℝ)|+|(q:ℝ)|)
    (hA : rationalPi (A+(p:ℝ)*D)) (hC : rationalPi (C+(q:ℝ)*D))
    (hcos : Real.cos D=Real.sin A*Real.sin C)
    (hsin : Real.sin D=(p:ℝ)*Real.cos A*Real.sin C +
        (q:ℝ)*Real.sin A*Real.cos C) :
    rationalPi A ∧ rationalPi C ∧ rationalPi D := by
  obtain ⟨L,P,Q,hL,hp',hq'⟩ := rational_denominator_clear p q
  have hLr : (0:ℝ)<L := by exact_mod_cast hL
  have hP : P ≠ 0 := by
    intro he
    simp [he] at hp'
    exact hp (by exact_mod_cast hp')
  have hQ : Q ≠ 0 := by
    intro he
    simp [he] at hq'
    exact hq (by exact_mod_cast hq')
  have hM' : (L:ℝ) < |(P:ℝ)|+|(Q:ℝ)| := by
    rw [hp',hq',abs_div,abs_div,abs_of_pos hLr,← add_div,lt_div_iff₀ hLr,one_mul] at hm
    exact hm
  have hM : L < P.natAbs+Q.natAbs := by
    have h : (L:ℝ) < (P.natAbs:ℝ)+(Q.natAbs:ℝ) := by simpa only [Nat.cast_natAbs,Int.cast_abs] using hM'
    exact_mod_cast h
  apply rank_two_trigonometric_rationality_cleared hL hP hQ hM
  · simpa only [← hp'] using hA
  · simpa only [← hq'] using hC
  · exact hcos
  · simpa only [← hp',← hq'] using hsin
theorem rank_two_length_relation_rationality
    {a c d A C D : ℝ} {p q : ℚ} (ha : 0 < a) (hc : 0 < c)
    (had : a<d) (hcd : c<d) (hp : p ≠ 0) (hq : q ≠ 0)
    (hd : d=(p:ℝ)*a+(q:ℝ)*c)
    (hA : rationalPi (A+(p:ℝ)*D)) (hC : rationalPi (C+(q:ℝ)*D))
    (hcos : Real.cos D=Real.sin A*Real.sin C)
    (hgeomA : a*Real.sin D=d*Real.cos A*Real.sin C)
    (hgeomC : c*Real.sin D=d*Real.sin A*Real.cos C) :
    rationalPi A ∧ rationalPi C ∧ rationalPi D := by
  have hm : 1 < |(p:ℝ)|+|(q:ℝ)| := by
    by_contra! h
    have h1 : (p:ℝ)*a ≤ |(p:ℝ)| * a := mul_le_mul_of_nonneg_right (le_abs_self _) ha.le
    have h2 : (q:ℝ)*c ≤ |(q:ℝ)| * c := mul_le_mul_of_nonneg_right (le_abs_self _) hc.le
    have h3 : |(p:ℝ)| * a < |(p:ℝ)| * d := mul_lt_mul_of_pos_left had (abs_pos.mpr (by exact_mod_cast hp))
    have h4 : |(q:ℝ)| * c < |(q:ℝ)| * d := mul_lt_mul_of_pos_left hcd (abs_pos.mpr (by exact_mod_cast hq))
    have h5 := mul_le_mul_of_nonneg_right h (lt_trans ha had).le
    linarith
  have hsin : Real.sin D=(p:ℝ)*Real.cos A*Real.sin C +
        (q:ℝ)*Real.sin A*Real.cos C := by
    apply (mul_left_inj' (lt_trans ha had).ne').mp
    linear_combination Real.sin D*hd + (p:ℝ)*hgeomA + (q:ℝ)*hgeomC
  exact rank_two_trigonometric_rationality hp hq hm hA hC hcos hsin
end Orthoscheme

#print axioms Orthoscheme.rational_denominator_clear
#print axioms Orthoscheme.rank_two_trigonometric_rationality
#print axioms Orthoscheme.rank_two_length_relation_rationality
