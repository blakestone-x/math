import BPS.Core
open scoped BigOperators
namespace BPS

def N (x y z : ℝ) := q x*q y*q z
def H (t x y z : ℝ) := 1+t*(x*y+x*z+y*z)

theorem N_pos (x y z : ℝ) : 0<N x y z := by unfold N; exact mul_pos (mul_pos (q_pos _) (q_pos _)) (q_pos _)
theorem H_abs_le_N {t : ℝ} (ht : 0≤t) (ht1 : t≤1) (x y z : ℝ) :
    |H t x y z|≤N x y z := by
  have h1 : |x*y|≤(x^2+y^2)/2 := by nlinarith [sq_nonneg (|x|-|y|),sq_abs x,sq_abs y,abs_mul x y]
  have h2 : |x*z|≤(x^2+z^2)/2 := by nlinarith [sq_nonneg (|x|-|z|),sq_abs x,sq_abs z,abs_mul x z]
  have h3 : |y*z|≤(y^2+z^2)/2 := by nlinarith [sq_nonneg (|y|-|z|),sq_abs y,sq_abs z,abs_mul y z]
  have hsum : |x*y+x*z+y*z|≤x^2+y^2+z^2 := by
    calc
      _ ≤ |x*y+x*z|+|y*z| := abs_add_le _ _
      _ ≤ |x*y|+|x*z|+|y*z| := add_le_add (abs_add_le _ _) (le_refl _)
      _ ≤ _ := by linarith
  have hn : 1+x^2+y^2+z^2 ≤ N x y z := by
    unfold N q
    nlinarith [sq_nonneg (x*y),sq_nonneg (x*z),sq_nonneg (y*z),sq_nonneg (x*y*z)]
  unfold H
  calc
    _ ≤ |(1:ℝ)|+|t*(x*y+x*z+y*z)| := abs_add_le _ _
    _ = 1+t*|x*y+x*z+y*z| := by rw [abs_one,abs_mul,abs_of_nonneg ht]
    _ ≤ 1+t*(x^2+y^2+z^2) := add_le_add (le_refl _) (mul_le_mul_of_nonneg_left hsum ht)
    _ ≤ 1+x^2+y^2+z^2 := by nlinarith [mul_nonneg (sub_nonneg.mpr ht1) (show 0≤x^2+y^2+z^2 by positivity)]
    _ ≤ _ := hn

theorem coordinate_bound_abs {t x y z : ℝ} (h : x*q y*q z=t*(y+z)) : |x|≤|t| := by
  by_cases ht : 0≤t
  · rw [abs_of_nonneg ht]; exact coordinate_bound ht h
  · rw [abs_of_neg (lt_of_not_ge ht)]
    have H : (-x)*q y*q z=(-t)*(y+z) := by linarith
    have hb := coordinate_bound (show 0≤ -t by linarith) H
    rwa [abs_neg] at hb

theorem H_pos_small {t x y z : ℝ} (ht : 0<t) (ht2 : t<2/3)
    (hx : |x|≤t) (hy : |y|≤t) (hz : |z|≤t) : 0<H t x y z := by
  have hx2 : x^2≤t^2 := by nlinarith [sq_nonneg (t-|x|),sq_abs x,mul_nonneg (sub_nonneg.mpr hx) (add_nonneg ht.le (abs_nonneg x))]
  have hy2 : y^2≤t^2 := by nlinarith [sq_nonneg (t-|y|),sq_abs y,mul_nonneg (sub_nonneg.mpr hy) (add_nonneg ht.le (abs_nonneg y))]
  have hz2 : z^2≤t^2 := by nlinarith [sq_nonneg (t-|z|),sq_abs z,mul_nonneg (sub_nonneg.mpr hz) (add_nonneg ht.le (abs_nonneg z))]
  have h1 : -(x^2+y^2+z^2)/2≤x*y+x*z+y*z := by nlinarith [sq_nonneg (x+y+z)]
  have h2 := mul_le_mul_of_nonneg_left h1 ht.le
  have h3 := mul_le_mul_of_nonneg_left (show x^2+y^2+z^2≤3*t^2 by linarith) ht.le
  have h4 : t^3<8/27 := by
    have H := mul_pos (sub_pos.mpr ht2) (show 0<t^2+t*(2/3)+(2/3)^2 by positivity)
    nlinarith
  unfold H
  linarith

variable {ι : Type*} [Fintype ι] [DecidableEq ι]
noncomputable def effective (t : ℝ) (x y z : ι→ℝ) (i : ι) :=
  t*∏ j∈Finset.univ.erase i, H t (x j) (y j) (z j)/N (x j) (y j) (z j)

noncomputable def groupStationary (t : ℝ) (x y z : ι→ℝ) : Prop :=
  ∀i,tripleStationary (effective t x y z i) (x i) (y i) (z i)

theorem effective_bounded {t : ℝ} (ht : 0<t) (ht2 : t<2/3)
    (x y z : ι→ℝ) (i : ι) : |effective t x y z i|≤t := by
  unfold effective
  rw [abs_mul,abs_of_pos ht,Finset.abs_prod]
  have hp : (∏ j∈Finset.univ.erase i,|H t (x j) (y j) (z j)/N (x j) (y j) (z j)|)≤1 := by
    apply Finset.prod_le_one
    · intro j _; positivity
    · intro j _
      rw [abs_div,abs_of_pos (N_pos _ _ _)]
      exact (div_le_one (N_pos _ _ _)).2 (H_abs_le_N ht.le (by linarith) _ _ _)
  nlinarith [mul_le_mul_of_nonneg_left hp ht.le]

theorem group_all_equal {t : ℝ} (ht : 0<t) (ht2 : t<2/3)
    (x y z : ι→ℝ) (hs : groupStationary t x y z) :
    ∀i,x i=y i ∧ y i=z i := by
  have hsmall : ∀i,|x i|≤t ∧ |y i|≤t ∧ |z i|≤t := by
    intro i
    have h := hs i
    have hb := effective_bounded ht ht2 x y z i
    exact ⟨(coordinate_bound_abs h.1).trans hb,(coordinate_bound_abs h.2.1).trans hb,(coordinate_bound_abs h.2.2).trans hb⟩
  have hpos (i : ι) : 0<effective t x y z i := by
    unfold effective
    apply mul_pos ht
    apply Finset.prod_pos
    intro j _
    have h := hsmall j
    exact div_pos (H_pos_small ht ht2 h.1 h.2.1 h.2.2) (N_pos _ _ _)
  intro i
  exact all_equal (hpos i) (by linarith [effective_bounded ht ht2 x y z i,le_abs_self (effective t x y z i)]) (hs i)

theorem group_bound_and_positive {t : ℝ} (ht : 0<t) (ht2 : t<2/3)
    (x y z : ι→ℝ) (hs : groupStationary t x y z) :
    ∀i,|x i|≤t ∧ |y i|≤t ∧ |z i|≤t ∧ 0<H t (x i) (y i) (z i) := by
  intro i
  have h := hs i
  have hb := effective_bounded ht ht2 x y z i
  have h1 := (coordinate_bound_abs h.1).trans hb
  have h2 := (coordinate_bound_abs h.2.1).trans hb
  have h3 := (coordinate_bound_abs h.2.2).trans hb
  exact ⟨h1,h2,h3,H_pos_small ht ht2 h1 h2 h3⟩

theorem effective_total {t : ℝ} (x y z : ι→ℝ) (i : ι) :
    effective t x y z i*(H t (x i) (y i) (z i)/N (x i) (y i) (z i)) =
       t*∏ j,H t (x j) (y j) (z j)/N (x j) (y j) (z j) := by
  unfold effective
  rw [mul_assoc,Finset.prod_erase_mul _ _ (Finset.mem_univ i)]

theorem group_active_ratio {t : ℝ} (ht : 0<t) (ht2 : t<2/3)
    (x y z : ι→ℝ) (hs : groupStationary t x y z) (i : ι) (hi : x i≠0) :
    H t (x i) (y i) (z i)/q (x i) =
      2*t*(∏ j,H t (x j) (y j) (z j)/N (x j) (y j) (z j)) := by
  have he := group_all_equal ht ht2 x y z hs i
  have h1 := (hs i).1
  rw [←he.1,←he.2,←he.1] at h1
  -- remove the nonzero coordinate, then multiply by its local H/N.
  have hq : q (x i)^2=2*effective t x y z i := by
    have h : x i*(q (x i)^2-2*effective t x y z i)=0 := by nlinarith
    exact sub_eq_zero.mp ((mul_eq_zero.mp h).resolve_left hi)
  have htot := effective_total (t:=t) x y z i
  have hN : N (x i) (y i) (z i)=q (x i)^3 := by rw [←he.1,←he.2,←he.1]; unfold N; ring
  rw [hN] at htot
  have hh : q (x i)^2* (H t (x i) (y i) (z i)/q (x i)^3)=
        H t (x i) (y i) (z i)/q (x i) := by field_simp [(q_pos _).ne']
  rw [←hh,hq,mul_assoc,htot]; ring

theorem all_active_magnitudes_equal {t : ℝ} (ht : 1/2<t) (ht2 : t<2/3)
    (x y z : ι→ℝ) (hs : groupStationary t x y z) (i j : ι) (hi : x i≠0) (hj : x j≠0) :
    (x i)^2=(x j)^2 := by
  have ht0 : 0<t := by linarith
  have he := group_all_equal ht0 ht2 x y z hs
  have ha := group_active_ratio ht0 ht2 x y z hs i hi
  have hb := group_active_ratio ht0 ht2 x y z hs j hj
  have h : H t (x i) (y i) (z i)/q (x i)=H t (x j) (y j) (z j)/q (x j) := ha.trans hb.symm
  rw [←(he i).2,←(he i).1,←(he j).2,←(he j).1] at h
  have h' := (div_eq_div_iff (q_pos _).ne' (q_pos _).ne').1 h
  unfold H q at h'
  have hfac : (3*t-1)*((x i)^2-(x j)^2)=0 := by nlinarith
  exact sub_eq_zero.mp ((mul_eq_zero.mp hfac).resolve_left (by linarith))
end BPS

#print axioms BPS.N_pos
#print axioms BPS.H_abs_le_N
#print axioms BPS.coordinate_bound_abs
#print axioms BPS.H_pos_small
#print axioms BPS.effective_bounded
#print axioms BPS.group_all_equal
#print axioms BPS.group_bound_and_positive
#print axioms BPS.effective_total
#print axioms BPS.group_active_ratio
#print axioms BPS.all_active_magnitudes_equal
