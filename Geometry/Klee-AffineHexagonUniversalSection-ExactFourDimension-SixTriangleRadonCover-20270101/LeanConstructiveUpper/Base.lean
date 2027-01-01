import Mathlib.Tactic
import Mathlib.Analysis.Convex.Combination
noncomputable section
namespace KleeHexagon
abbrev V := ℝ × ℝ
def cross (a b:V):ℝ := a.1*b.2-a.2*b.1
def orient (a b c:V):ℝ := cross (b-a) (c-a)
theorem cross_anti (a b:V) : cross a b = -cross b a := by unfold cross; ring
@[simp] theorem cross_self (a:V) : cross a a=0 := by unfold cross; ring
@[simp] theorem cross_zero_left (a:V) : cross 0 a=0 := by simp [cross]
@[simp] theorem cross_zero_right (a:V) : cross a 0=0 := by simp [cross]
theorem cross_add_left (a b c:V) : cross (a+b) c=cross a c+cross b c := by simp [cross];ring
theorem cross_add_right (a b c:V) : cross a (b+c)=cross a b+cross a c := by simp [cross];ring
theorem cross_smul_left (t:ℝ) (a b:V) : cross (t•a) b=t*cross a b := by simp [cross];ring
theorem cross_smul_right (t:ℝ) (a b:V) : cross a (t•b)=t*cross a b := by simp [cross];ring
theorem cross_sub_left (a b c:V) : cross (a-b) c=cross a c-cross b c := by simp [cross];ring
theorem cross_sub_right (a b c:V) : cross a (b-c)=cross a b-cross a c := by simp [cross];ring
theorem orient_cyclic (a b c:V) : orient a b c=orient b c a := by simp [orient,cross];ring
theorem orient_anti (a b c:V) : orient a b c= -orient a c b := by simp [orient,cross];ring
theorem orient_expand (a b c:V) : orient a b c=cross a b+cross b c+cross c a := by simp [orient,cross];ring
theorem orient_combo_right (a b c d:V) (t:ℝ) :
    orient a b ((1-t)•c+t•d)=(1-t)*orient a b c+t*orient a b d := by simp [orient,cross];ring
theorem orient_combo_middle (a b c d:V) (t:ℝ) :
    orient a ((1-t)•b+t•c) d=(1-t)*orient a b d+t*orient a c d := by simp [orient,cross];ring
theorem cross_combo_left (a b c:V) (t:ℝ) :
    cross ((1-t)•a+t•b) c=(1-t)*cross a c+t*cross b c := by rw [cross_add_left,cross_smul_left,cross_smul_left]
theorem cross_combo_right (a b c:V) (t:ℝ) :
    cross a ((1-t)•b+t•c)=(1-t)*cross a b+t*cross a c := by rw [cross_add_right,cross_smul_right,cross_smul_right]
theorem cross_plucker (a b c d:V) :
    cross a b*cross c d=cross a c*cross b d-cross a d*cross b c := by simp [cross];ring
theorem cross_barycentric (a b c:V) :
    cross b c • a + cross c a • b + cross a b • c=0 := by
  apply Prod.ext <;> simp [cross] <;> ring
theorem orient_weighted_origin (a b c r s:V) :
    cross b c*orient a r s+cross c a*orient b r s+cross a b*orient c r s =
      (cross b c+cross c a+cross a b)*cross r s := by simp [orient,cross];ring
def Between (a b r:V):Prop := ∃ t:ℝ,0<t ∧ t<1 ∧ r=(1-t)•a+t•b
def PositiveTriangle (a b c:V):Prop :=
    ∃ p q r:ℝ, 0<p ∧ 0<q ∧ 0<r ∧ p+q+r=1 ∧ p•a+q•b+r•c=0
theorem positive_triangle_of_cross {a b c:V} (h1:0<cross a b) (h2:0<cross b c) (h3:0<cross c a) :
    PositiveTriangle a b c := by
  let s:=cross b c+cross c a+cross a b
  have hs:0<s:=by dsimp[s];linarith
  refine ⟨cross b c/s,cross c a/s,cross a b/s,by positivity,by positivity,by positivity,?_,?_⟩
  · field_simp
    rfl
  · apply Prod.ext <;> simp [cross] <;> field_simp [hs.ne'] <;> ring
theorem cross_coords {a b r:V} (h:cross a b≠0) :
    r=(cross r b/cross a b)•a+(cross a r/cross a b)•b := by
  simp [cross] at h
  have h' : b.2*a.1-b.1*a.2≠0 := by simpa only [mul_comm b.2 a.1,mul_comm b.1 a.2] using h
  apply Prod.ext <;> simp [cross] <;> field_simp [h,h'] <;> ring
theorem diagonal_crossing {a b c d:V}
    (habc:0<orient a b c) (habd:0<orient a b d)
    (hacd:0<orient a c d) (hbcd:0<orient b c d) :
    ∃ r:V,Between a c r ∧ Between b d r := by
  let den:=cross (c-a) (d-b)
  let u:=orient a b d/den
  let v:=orient a b c/den
  have hden1: den-orient a b d=orient b c d:=by simp[den,orient,cross];ring
  have hden2: den-orient a b c=orient a c d:=by simp[den,orient,cross];ring
  have hden:0<den:=by linarith
  have hu:0<u:=div_pos habd hden
  have hv:0<v:=div_pos habc hden
  have hu1:u<1:= (div_lt_one hden).mpr (by linarith)
  have hv1:v<1:= (div_lt_one hden).mpr (by linarith)
  let r:V:=(1-u)•a+u•c
  refine ⟨r,⟨u,hu,hu1,rfl⟩,⟨v,hv,hv1,?_⟩⟩
  have hden' : (c.1-a.1)*(d.2-b.2)-(c.2-a.2)*(d.1-b.1)≠0 := by simpa [den,cross] using hden.ne'
  apply Prod.ext <;> simp [r,u,v,orient,den,cross] <;> field_simp [hden'] <;> ring
end KleeHexagon

#print axioms KleeHexagon.V
#print axioms KleeHexagon.cross
#print axioms KleeHexagon.orient
#print axioms KleeHexagon.cross_anti
#print axioms KleeHexagon.cross_self
#print axioms KleeHexagon.cross_zero_left
#print axioms KleeHexagon.cross_add_left
#print axioms KleeHexagon.cross_add_right
#print axioms KleeHexagon.cross_smul_left
#print axioms KleeHexagon.cross_smul_right
#print axioms KleeHexagon.cross_sub_left
#print axioms KleeHexagon.cross_sub_right
#print axioms KleeHexagon.orient_cyclic
#print axioms KleeHexagon.orient_anti
#print axioms KleeHexagon.orient_expand
#print axioms KleeHexagon.orient_combo_right
#print axioms KleeHexagon.orient_combo_middle
#print axioms KleeHexagon.cross_combo_left
#print axioms KleeHexagon.cross_combo_right
#print axioms KleeHexagon.cross_plucker
#print axioms KleeHexagon.cross_barycentric
#print axioms KleeHexagon.orient_weighted_origin
#print axioms KleeHexagon.Between
#print axioms KleeHexagon.PositiveTriangle
#print axioms KleeHexagon.positive_triangle_of_cross
#print axioms KleeHexagon.cross_coords
#print axioms KleeHexagon.diagonal_crossing
