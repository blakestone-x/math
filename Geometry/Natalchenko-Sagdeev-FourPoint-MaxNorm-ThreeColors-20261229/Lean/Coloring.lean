import Geometry
namespace FourPoint

abbrev Color := Fin 3
def Poly (c:ℝ→Color) (S:Set ℝ):Prop :=
  ∀ p ε:ℝ, (ε=1 ∨ ε= -1) → ∀ k:Color, ∃ t∈S,c (p+ε*t)=k

noncomputable def planeColor (c:ℝ→Color) (p:Point):Color:=
  if c p.1≠0 ∧ c p.2≠0 then 0 else
  if c p.1≠1 ∧ c p.2≠1 then 1 else 2

theorem plane_avoids (c:ℝ→Color) (p:Point):
    planeColor c p≠c p.1 ∧ planeColor c p≠c p.2:=by
  unfold planeColor
  split
  · rename_i h
    exact ⟨Ne.symm h.1,Ne.symm h.2⟩
  · rename_i h0
    split
    · rename_i h
      exact ⟨Ne.symm h.1,Ne.symm h.2⟩
    · rename_i h1
      generalize c p.1=x at *
      generalize c p.2=y at *
      fin_cases x <;> fin_cases y <;> simp_all

theorem plane_avoids_coord (c:ℝ→Color) (p:Point) (i:Fin 2):
    planeColor c p≠c (coord p i):=by
  fin_cases i
  · exact (plane_avoids c p).1
  · exact (plane_avoids c p).2

theorem projected_poly_obstruction (c:ℝ→Color) (S:Set ℝ) (hp:Poly c S)
    (points:Fin 4→Point) (i:Fin 2) (p ε:ℝ) (hε:ε=1 ∨ ε= -1)
    (hproj:∀ t∈S,∃ j:Fin 4,coord (points j) i=p+ε*t):
    ¬∃ k:Color,∀ j:Fin 4,planeColor c (points j)=k:=by
  rintro ⟨k,hk⟩
  obtain ⟨t,ht,hct⟩:=hp p ε hε k
  obtain ⟨j,hj⟩:=hproj t ht
  exact plane_avoids_coord c (points j) i ((hk j).trans (by rw [hj,hct]))

def S4 (a b L:ℝ):Set ℝ:={0,a,b,L}
def S3 (a L:ℝ):Set ℝ:={0,a,L}
def points4 (P Q X Y:Point):Fin 4→Point:=![P,Q,X,Y]

theorem projected_four_obstruction (c:ℝ→Color) (a b L:ℝ) (P Q X Y:Point)
    (hp:Poly c (S4 a b L)) (i:Fin 2) (ε:ℝ) (hε:ε=1 ∨ ε= -1)
    (hq:coord Q i=coord P i+ε*L) (hx:coord X i=coord P i+ε*a)
    (hy:coord Y i=coord P i+ε*b):
    ¬∃ k:Color,∀ j:Fin 4,planeColor c (points4 P Q X Y j)=k:=by
  apply projected_poly_obstruction c (S4 a b L) hp _ i (coord P i) ε hε
  intro t ht
  simp [S4] at ht
  rcases ht with h|h|h|h
  · subst t; exact ⟨0,by simp [points4]⟩
  · subst t; exact ⟨2,by simpa [points4] using hx⟩
  · subst t; exact ⟨3,by simpa [points4] using hy⟩
  · subst t; exact ⟨1,by simpa [points4] using hq⟩

theorem projected_three_obstruction (c:ℝ→Color) (a L:ℝ) (P Q X Y:Point)
    (hp:Poly c (S3 a L)) (i:Fin 2) (ε:ℝ) (hε:ε=1 ∨ ε= -1)
    (hq:coord Q i=coord P i+ε*L) (hx:coord X i=coord P i+ε*a):
    ¬∃ k:Color,∀ j:Fin 4,planeColor c (points4 P Q X Y j)=k:=by
  apply projected_poly_obstruction c (S3 a L) hp _ i (coord P i) ε hε
  intro t ht
  simp [S3] at ht
  rcases ht with h|h|h
  · subst t; exact ⟨0,by simp [points4]⟩
  · subst t; exact ⟨2,by simpa [points4] using hx⟩
  · subst t; exact ⟨1,by simpa [points4] using hq⟩

-- Fixed metric shape: the same one-dimensional coloring forbids every
-- possible max-norm realization of the distance data.
theorem degenerate_four_color (L a b d:ℝ) (hL:0<L) (ha:0<a) (hb:0<b) (hd:0<d)
    (ha':a<L) (hb':b<L)
    (hP:Degenerate a b d) (hQ:Degenerate (L-a) (L-b) d)
    (four: a≠b → ∃ c:ℝ→Color,Poly c (S4 a b L))
    (three: a=L/2 → ∃ c:ℝ→Color,Poly c (S3 a L)):
    ∃ c:Point→Color,∀ P Q X Y:Point,
      dist P Q=L → dist P X=a → dist P Y=b →
      dist Q X=L-a → dist Q Y=L-b → dist X Y=d →
      ¬∃ k:Color,∀ j:Fin 4,c (points4 P Q X Y j)=k:=by
  by_cases he:a=b
  · have hm:a=L/2:=by
      rw [←he] at hP hQ
      exact equal_offset_midpoint L a d ha hd hP hQ
    obtain ⟨c,hc⟩:=three hm
    refine ⟨planeColor c,?_⟩
    intro P Q X Y h1 h2 h3 h4 h5 h6
    obtain ⟨i,ε,hε,hq,hx,hy⟩:=four_coords P Q X Y L a b hL ha hb h1 h2 h3 h4 h5 ha'.le hb'.le
    exact projected_three_obstruction c a L P Q X Y hc i ε hε hq hx
  · obtain ⟨c,hc⟩:=four he
    refine ⟨planeColor c,?_⟩
    intro P Q X Y h1 h2 h3 h4 h5 h6
    obtain ⟨i,ε,hε,hq,hx,hy⟩:=four_coords P Q X Y L a b hL ha hb h1 h2 h3 h4 h5 ha'.le hb'.le
    exact projected_four_obstruction c a b L P Q X Y hc i ε hε hq hx hy

end FourPoint

#print axioms FourPoint.plane_avoids
#print axioms FourPoint.plane_avoids_coord
#print axioms FourPoint.projected_poly_obstruction
#print axioms FourPoint.projected_four_obstruction
#print axioms FourPoint.projected_three_obstruction
#print axioms FourPoint.degenerate_four_color
