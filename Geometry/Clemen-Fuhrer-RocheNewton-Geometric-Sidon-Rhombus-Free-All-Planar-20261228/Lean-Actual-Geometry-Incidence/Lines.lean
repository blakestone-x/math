import Count
namespace Rhombus

-- Canonical real affine lines (vertical or a graph of an affine function).
inductive Line where
  | vertical (c : ℝ)
  | slope (m c : ℝ)


def on : Line → Pt → Prop
  | .vertical c, p => p.1=c
  | .slope m c, p => p.2=m*p.1+c

theorem two_points_line {l k : Line} {p q : Pt} (hpq : p ≠ q) (hp : on l p) (hq : on l q) (hp' : on k p) (hq' : on k q) : l=k := by
  cases l with
  | vertical c =>
    cases k with
    | vertical c' => simp [on] at hp hp'; congr 1; linarith
    | slope m c' =>
      simp [on] at hp hq hp' hq'
      exfalso
      have hx : p.1=q.1 := hp.trans hq.symm
      exact hpq (Prod.ext hx (by rw [hx] at hp'; exact hp'.trans hq'.symm))
  | slope m c =>
    cases k with
    | vertical c' =>
      simp [on] at hp hq hp' hq'
      exfalso
      have hx : p.1=q.1 := hp'.trans hq'.symm
      exact hpq (Prod.ext hx (by rw [hx] at hp; exact hp.trans hq.symm))
    | slope m' c' =>
      simp [on] at hp hq hp' hq'
      have hne : p.1 ≠ q.1 := fun he => hpq (Prod.ext he (by rw [he] at hp; linarith))
      have hh : (m-m')*(p.1-q.1)=0 := by linear_combination -hp+hq+hp'-hq'
      have hm : m=m' := sub_eq_zero.mp ((mul_eq_zero.mp hh).resolve_right (sub_ne_zero.mpr hne))
      subst m'; congr 1; linarith

-- The second intersection of a line with a circle is unique.
theorem line_circle_unique {l : Line} {a b c e : Pt} (ha : on l a) (hc : on l c) (he : on l e)
    (hac : a ≠ c) (hae : a ≠ e) (h1 : d2 b a = d2 b c) (h2 : d2 b a = d2 b e) : c=e := by
  cases l with
  | vertical s =>
    simp [on] at ha hc he
    have hne : c.2 ≠ a.2 := fun hh => hac (Prod.ext (by linarith) hh.symm)
    have hne' : e.2 ≠ a.2 := fun hh => hae (Prod.ext (by linarith) hh.symm)
    unfold d2 sq at h1 h2; simp only [Prod.fst_sub,Prod.snd_sub] at h1 h2
    rw [ha,hc] at h1; rw [ha,he] at h2
    have hh : (c.2-a.2)*(c.2+a.2-2*b.2)=0 := by linear_combination -h1
    have hh' : (e.2-a.2)*(e.2+a.2-2*b.2)=0 := by linear_combination -h2
    have h3 := (mul_eq_zero.mp hh).resolve_left (sub_ne_zero.mpr hne)
    have h4 := (mul_eq_zero.mp hh').resolve_left (sub_ne_zero.mpr hne')
    exact Prod.ext (by linarith) (by linarith)
  | slope m s =>
    simp [on] at ha hc he
    have hne : c.1 ≠ a.1 := fun hh => hac (Prod.ext hh.symm (by rw [hh] at hc; linarith))
    have hne' : e.1 ≠ a.1 := fun hh => hae (Prod.ext hh.symm (by rw [hh] at he; linarith))
    unfold d2 sq at h1 h2; simp only [Prod.fst_sub,Prod.snd_sub] at h1 h2
    rw [ha,hc] at h1; rw [ha,he] at h2
    have hh : (c.1-a.1)*((1+m^2)*(c.1+a.1)+2*m*(s-b.2)-2*b.1)=0 := by linear_combination -h1
    have hh' : (e.1-a.1)*((1+m^2)*(e.1+a.1)+2*m*(s-b.2)-2*b.1)=0 := by linear_combination -h2
    have h3 := (mul_eq_zero.mp hh).resolve_left (sub_ne_zero.mpr hne)
    have h4 := (mul_eq_zero.mp hh').resolve_left (sub_ne_zero.mpr hne')
    have hz : (1+m^2)*(c.1-e.1)=0 := by linear_combination h3-h4
    have hpos : 1+m^2 ≠ 0 := by nlinarith [sq_nonneg m]
    have hf := sub_eq_zero.mp ((mul_eq_zero.mp hz).resolve_left hpos)
    exact Prod.ext hf (by rw [hf] at hc; linarith)

-- With a fixed diagonal line and adjacent pair, exactly one rhombus can occur.
theorem fixed_diagonal_unique {l : Line} {a b c d e f : Pt} (h1 : Cyclic a b c d) (h2 : Cyclic a b e f)
    (ha : on l a) (hc : on l c) (he : on l e) : c=e ∧ d=f := by
  have hba : d2 b a = d2 b c := (d2_symm b a).trans h1.2.2.2.2.2.2.1
  have hba' : d2 b a = d2 b e := (d2_symm b a).trans h2.2.2.2.2.2.2.1
  have hce := line_circle_unique ha hc he h1.2.1 h2.2.1 hba hba'
  exact ⟨hce,(cyclic_parallelogram h1).trans (by rw [hce]; exact (cyclic_parallelogram h2).symm)⟩
end Rhombus

#print axioms Rhombus.Line
#print axioms Rhombus.on
#print axioms Rhombus.two_points_line
#print axioms Rhombus.line_circle_unique
#print axioms Rhombus.fixed_diagonal_unique
#print axioms Rhombus.Line.vertical
#print axioms Rhombus.Line.slope
