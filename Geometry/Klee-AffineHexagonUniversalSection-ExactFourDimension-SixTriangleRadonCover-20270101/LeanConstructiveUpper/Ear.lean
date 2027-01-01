import Base
noncomputable section
namespace KleeHexagon
@[simp] theorem orient_same12 (a b:V):orient a a b=0 := by simp [orient]
@[simp] theorem orient_same23 (a b:V):orient a b b=0 := by simp [orient]
@[simp] theorem orient_same13 (a b:V):orient a b a=0 := by simp [orient]
theorem orient_zero_last (a b:V):orient a b 0=cross a b := by rw [orient_expand];simp
theorem orient_zero_middle (a b:V):orient a 0 b=cross b a := by rw [orient_expand];simp
theorem outer_ear_cover {a b c e R S:V}
    (habc:0<orient a b c) (habe:0<orient a b e)
    (hace:0<orient a c e) (hbce:0<orient b c e)
    (h1:0<cross a b) (h2:0<cross b c) (h3:0≤cross c a)
    (hR:Between c e R) (hS:Between e a S) :
    PositiveTriangle a b R ∨ PositiveTriangle b c S := by
  obtain ⟨t,ht,ht1,rfl⟩:=hR
  obtain ⟨u,hu,hu1,rfl⟩:=hS
  let R:V:=(1-t)•c+t•e
  let S:V:=(1-u)•e+u•a
  have ht':0<1-t:=by linarith
  have hu':0<1-u:=by linarith
  have hbca:0<orient b c a:=by rwa [← orient_cyclic]
  have hbea:0<orient b e a:=by rwa [← orient_cyclic]
  have hcea:0<orient c e a:=by rwa [← orient_cyclic]
  have Hbr : 0<orient b R a := by
    dsimp only [R]
    rw [orient_combo_middle]
    positivity
  have Hcr : 0<orient c R a := by
    dsimp only [R]
    rw [orient_combo_middle,orient_same12,mul_zero,zero_add]
    positivity
  have Hac : 0<orient a c S := by
    dsimp only [S]
    rw [orient_combo_right,orient_same13,mul_zero,add_zero]
    positivity
  have Hbc : 0<orient b c S := by
    dsimp only [S]
    rw [orient_combo_right]
    positivity
  have Hra : 0<cross R a := by
    have H:=orient_weighted_origin a b c R a
    rw [orient_same13,mul_zero,zero_add] at H
    have hpos : 0<cross c a*orient b R a+cross a b*orient c R a := by positivity
    have hsum : 0<cross b c+cross c a+cross a b:=by linarith
    exact pos_of_mul_pos_right (H ▸ hpos) hsum.le
  have Hcs : 0<cross c S := by
    have H:=orient_weighted_origin a b c c S
    rw [orient_same12,mul_zero,add_zero] at H
    have hpos : 0<cross b c*orient a c S+cross c a*orient b c S := by positivity
    have hsum : 0<cross b c+cross c a+cross a b:=by linarith
    exact pos_of_mul_pos_right (H ▸ hpos) hsum.le
  have HbcR:0<orient b c R := by
    dsimp only [R]
    rw [orient_combo_right,orient_same23,mul_zero,zero_add]
    positivity
  have Hbrs:0<orient b R S:=by
    dsimp only [R,S]
    rw [orient_combo_middle,orient_combo_right,orient_combo_right,orient_same23,mul_zero,zero_add]
    positivity
  have hp := cross_plucker (c-b) (-b) (R-b) (S-b)
  have Hp : orient b c 0*orient b R S=orient b c R*orient b 0 S-orient b c S*orient b 0 R := by
    simpa only [orient,zero_sub] using hp
  rw [orient_zero_last,orient_zero_middle,orient_zero_middle] at Hp
  have hchoice : 0<cross b R ∨ 0<cross S b := by
    by_contra! H
    have hRb : 0≤cross R b := by rw [cross_anti R b];linarith [H.1]
    have Hpos:0<cross b c*orient b R S := by positivity
    have Hneg:orient b c R*cross S b-orient b c S*cross R b≤0 := by
      exact sub_nonpos.mpr ((mul_nonpos_of_nonneg_of_nonpos HbcR.le H.2).trans (mul_nonneg Hbc.le hRb))
    linarith
  rcases hchoice with h|h
  · exact Or.inl (positive_triangle_of_cross h1 h Hra)
  · exact Or.inr (positive_triangle_of_cross h2 Hcs h)
theorem positive_cone_of_cross {a b r:V} (h:0<cross a b) (ha:0<cross a r) (hb:0<cross r b) :
    ∃ s t:ℝ,0<s ∧ 0<t ∧ r=s•a+t•b :=
  ⟨cross r b/cross a b,cross a r/cross a b,div_pos hb h,div_pos ha h,cross_coords h.ne'⟩
theorem inner_cone {c d e f R:V} (hce:0<cross c e) (hdf:0<cross d f) (hde:0<cross d e)
    (hR1:Between c e R) (hR2:Between d f R) :
    ∃ s t:ℝ,0<s ∧ 0<t ∧ R=s•d+t•e := by
  obtain ⟨u,hu,hu1,heu⟩:=hR1
  obtain ⟨v,hv,hv1,hev⟩:=hR2
  have h1:0<cross d R:=by rw [hev,cross_combo_right,cross_self,mul_zero,zero_add];positivity
  have h2:0<cross R e:=by rw [heu,cross_combo_left,cross_self,mul_zero,add_zero];exact mul_pos (by linarith) hce
  exact positive_cone_of_cross hde h1 h2
end KleeHexagon

#print axioms KleeHexagon.orient_same12
#print axioms KleeHexagon.orient_same23
#print axioms KleeHexagon.orient_zero_last
#print axioms KleeHexagon.orient_zero_middle
#print axioms KleeHexagon.outer_ear_cover
#print axioms KleeHexagon.positive_cone_of_cross
#print axioms KleeHexagon.inner_cone
