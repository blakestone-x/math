import Mathlib.Data.Real.Basic
import Mathlib.Tactic
namespace FourPoint

abbrev Point := ℝ × ℝ
def coord (p:Point) (i:Fin 2):ℝ := if i=0 then p.1 else p.2
noncomputable def dist (p q:Point):ℝ := max |p.1-q.1| |p.2-q.2|

def Degenerate (a b c:ℝ):Prop := a=b+c ∨ b=a+c ∨ c=a+b

theorem diameter_add (L a b:ℝ) (ha:0<a) (hb:0<b) (hA:a≤L) (hB:b≤L)
    (h:Degenerate L a b):L=a+b:=by
  rcases h with h|h|h <;> linarith

theorem squeezed_coordinate (P Q X L a:ℝ) (hL:0<L) (_ha:0≤a) (_hb:a≤L)
    (hPQ:|Q-P|=L) (hPX:|X-P|≤a) (hQX:|Q-X|≤L-a):
    ∃ ε:ℝ,(ε=1 ∨ ε= -1) ∧ Q=P+ε*L ∧ X=P+ε*a:=by
  have hq:=abs_eq_abs.mp (show |Q-P|=|L| by simpa [abs_of_pos hL] using hPQ)
  have hx:=abs_le.mp hPX
  have hy:=abs_le.mp hQX
  rcases hq with h|h
  · refine ⟨1,Or.inl rfl,?_,?_⟩ <;> linarith
  · refine ⟨-1,Or.inr rfl,?_,?_⟩ <;> linarith

theorem dist_coord_le (p q:Point) (i:Fin 2):|coord p i-coord q i|≤dist p q:=by
  fin_cases i <;> simp [coord,dist]

theorem diameter_coordinate (P Q:Point) : ∃ i:Fin 2,|coord Q i-coord P i|=dist P Q:=by
  unfold dist
  rcases le_total |P.1-Q.1| |P.2-Q.2| with h|h
  · refine ⟨1,?_⟩
    simp [coord,max_eq_right h,abs_sub_comm]
  · refine ⟨0,?_⟩
    simp [coord,max_eq_left h,abs_sub_comm]

theorem dist_symm (p q:Point):dist p q=dist q p:=by simp [dist,abs_sub_comm]

theorem four_coords (P Q X Y:Point) (L a b:ℝ) (hL:0<L) (ha:0<a) (hb:0<b)
    (hPQ:dist P Q=L) (hPX:dist P X=a) (hPY:dist P Y=b)
    (hQX:dist Q X=L-a) (hQY:dist Q Y=L-b) (hA:a≤L) (hB:b≤L):
    ∃ i:Fin 2,∃ ε:ℝ,(ε=1 ∨ ε= -1) ∧ coord Q i=coord P i+ε*L ∧
      coord X i=coord P i+ε*a ∧ coord Y i=coord P i+ε*b:=by
  obtain ⟨i,hi⟩:=diameter_coordinate P Q
  rw [hPQ] at hi
  have hxP:=dist_coord_le X P i
  rw [dist_symm X P,hPX] at hxP
  have hxQ:=dist_coord_le Q X i
  rw [hQX] at hxQ
  have hyP:=dist_coord_le Y P i
  rw [dist_symm Y P,hPY] at hyP
  have hyQ:=dist_coord_le Q Y i
  rw [hQY] at hyQ
  obtain ⟨ε,hε,hq,hx⟩:=squeezed_coordinate _ _ _ L a hL ha.le hA hi hxP hxQ
  obtain ⟨δ,hδ,hq',hy⟩:=squeezed_coordinate _ _ _ L b hL hb.le hB hi hyP hyQ
  have he:ε=δ:=by
    have h:(ε-δ)*L=0:=by linarith
    exact sub_eq_zero.mp ((mul_eq_zero.mp h).resolve_right hL.ne')
  refine ⟨i,ε,hε,hq,hx,?_⟩
  simpa [he] using hy

theorem equal_offset_midpoint (L a d:ℝ) (ha:0<a) (hd:0<d)
    (hPX:Degenerate a a d) (hQX:Degenerate (L-a) (L-a) d):a=L/2:=by
  rcases hPX with h|h|h <;> rcases hQX with h'|h'|h' <;> linarith

theorem four_degenerate_projection (P Q X Y:Point) (L a b d:ℝ)
    (hL:0<L) (ha:0<a) (hb:0<b) (hd:0<d) (ha' : a<L) (hb' : b<L)
    (hPQ:dist P Q=L) (hPX:dist P X=a) (hPY:dist P Y=b)
    (hQX:dist Q X=L-a) (hQY:dist Q Y=L-b) (_hXY:dist X Y=d)
    (hP:Degenerate a b d) (hQ:Degenerate (L-a) (L-b) d):
    ∃ i:Fin 2,∃ ε:ℝ,(ε=1 ∨ ε= -1) ∧ coord Q i=coord P i+ε*L ∧
      coord X i=coord P i+ε*a ∧ coord Y i=coord P i+ε*b ∧
      (a≠b ∨ a=b ∧ a=L/2):=by
  obtain ⟨i,ε,hε,hq,hx,hy⟩:=four_coords P Q X Y L a b hL ha hb hPQ hPX hPY hQX hQY ha'.le hb'.le
  refine ⟨i,ε,hε,hq,hx,hy,?_⟩
  by_cases he:a=b
  · right
    refine ⟨he,?_⟩
    rw [←he] at hP hQ
    exact equal_offset_midpoint L a d ha hd hP hQ
  · exact Or.inl he
end FourPoint

#print axioms FourPoint.diameter_add
#print axioms FourPoint.squeezed_coordinate
#print axioms FourPoint.dist_coord_le
#print axioms FourPoint.diameter_coordinate
#print axioms FourPoint.dist_symm
#print axioms FourPoint.four_coords
#print axioms FourPoint.equal_offset_midpoint
#print axioms FourPoint.four_degenerate_projection
