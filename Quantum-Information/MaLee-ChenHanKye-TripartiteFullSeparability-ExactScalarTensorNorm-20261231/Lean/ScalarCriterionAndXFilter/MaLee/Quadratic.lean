import Mathlib.Tactic
namespace MaLee
noncomputable section

def pol (A B C x:ℝ):ℝ := A*x^2+B*x+C
def vertex (A B:ℝ):ℝ := -B/(2*A)

def FiniteTest (A B C:ℝ):Prop :=
  0≤pol A B C (-1) ∧ 0≤pol A B C 1 ∧
    (0<A→-1<vertex A B→vertex A B<1→0≤pol A B C (vertex A B))

theorem quadratic_complete_square (A B C x:ℝ) (hA:0<A) :
    pol A B C x=pol A B C (vertex A B)+A*(x-vertex A B)^2 := by
  unfold pol vertex
  field_simp
  ring

theorem sq_mono_nonneg {a b:ℝ} (ha:0≤a) (hab:a≤b) : a^2≤b^2 := by
  nlinarith [mul_nonneg (sub_nonneg.mpr hab) (show 0≤a+b by linarith)]

theorem quadratic_finite_iff (A B C:ℝ) :
    (∀ x:ℝ,-1≤x→x≤1→0≤pol A B C x) ↔ FiniteTest A B C := by
  constructor
  · intro h
    exact ⟨h (-1) (by norm_num) (by norm_num),h 1 (by norm_num) (by norm_num),
      fun _ hl hr=>h _ hl.le hr.le⟩
  · rintro ⟨hl,hr,hv⟩ x hx hx'
    by_cases hA:0<A
    · by_cases hv0:-1<vertex A B
      · by_cases hv1:vertex A B<1
        · rw [quadratic_complete_square A B C x hA]
          exact add_nonneg (hv hA hv0 hv1) (mul_nonneg hA.le (sq_nonneg _))
        · have hsq : (1-vertex A B)^2≤(x-vertex A B)^2 := by
            have hh:=sq_mono_nonneg (a:=vertex A B-1) (b:=vertex A B-x) (by linarith) (by linarith)
            nlinarith
          rw [quadratic_complete_square A B C x hA]
          rw [quadratic_complete_square A B C 1 hA] at hr
          exact le_trans hr (add_le_add_right (mul_le_mul_of_nonneg_left hsq hA.le) _)
      · have hsq : ((-1)-vertex A B)^2≤(x-vertex A B)^2 :=
          sq_mono_nonneg (by linarith) (by linarith)
        rw [quadratic_complete_square A B C x hA]
        rw [quadratic_complete_square A B C (-1) hA] at hl
        exact le_trans hl (add_le_add_right (mul_le_mul_of_nonneg_left hsq hA.le) _)
    · have he:pol A B C x=((1-x)/2)*pol A B C (-1)+((1+x)/2)*pol A B C 1+
          (-A)*(1-x^2) := by unfold pol; ring
      rw [he]
      have hh:0≤1-x^2:=by nlinarith [mul_nonneg (show 0≤1-x by linarith) (show 0≤1+x by linarith)]
      exact add_nonneg (add_nonneg (mul_nonneg (by linarith) hl) (mul_nonneg (by linarith) hr))
        (mul_nonneg (by linarith) hh)

theorem affine_endpoint_iff (t0 t1 g:ℝ) :
    (∀ x:ℝ,-1≤x→x≤1→t0+t1*x≤g) ↔ t0-t1≤g ∧ t0+t1≤g := by
  constructor
  · intro h; constructor
    · simpa using h (-1) (by norm_num) (by norm_num)
    · simpa using h 1 (by norm_num) (by norm_num)
  · rintro ⟨hl,hr⟩ x hx hx'
    have h1:=mul_nonneg (show 0≤(1-x)/2 by linarith) (sub_nonneg.mpr hl)
    have h2:=mul_nonneg (show 0≤(1+x)/2 by linarith) (sub_nonneg.mpr hr)
    nlinarith

end
end MaLee

#print axioms MaLee.quadratic_complete_square
#print axioms MaLee.sq_mono_nonneg
#print axioms MaLee.quadratic_finite_iff
#print axioms MaLee.affine_endpoint_iff
