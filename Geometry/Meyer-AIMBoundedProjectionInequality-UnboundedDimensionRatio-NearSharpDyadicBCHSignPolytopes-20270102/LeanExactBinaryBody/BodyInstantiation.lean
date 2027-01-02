import SignBody
noncomputable section
namespace MeyerSign
open scoped BigOperators Classical
variable (F : Type*) [Field F] [Fintype F] [CharP F 2] [Algebra (ZMod 2) F]

omit [Fintype F] [CharP F 2] in
theorem codeSign_neg_partner (c : Code F) : ∃d : Code F,∀x,codeSign F d x= -codeSign F c x := by
  let q:Param F:=(0,0,1)
  refine ⟨c+codeSurj F q,?_⟩
  intro x
  rw [codeSign_add,codeSign_surj]
  simp [sign,exponent,q,bitSign_one]

theorem restricted_code_linear_mean {I : Type*} [Fintype I] (e : I↪F)
    (v : I→ℝ) (hv:(∑ i,v i^2)=1) :
    1/Real.sqrt 3≤(∑ c:Code F,|linearSign (fun c i=>codeSign F c (e i)) v c|)/(Fintype.card (Code F):ℝ) :=
  linearSign_absolute_mean_lower _ (fun c i=>codeSign_sq F c (e i)) (punctured_orthogonal F e) v hv

theorem restricted_code_body_bounds {I : Type*} [Fintype I] [Nonempty I] (e : I↪F) :
    (∀z : I→ℝ,(∑ i,z i^2)≤1→z∈signBody (fun c i=>codeSign F c (e i))) ∧
    (∀z : I→ℝ,z∈signBody (fun c i=>codeSign F c (e i))→(∑ i,z i^2)≤(Fintype.card I:ℝ)) ∧
    (∀z : I→ℝ,z∈signBody (fun c i=>codeSign F c (e i))→ -z∈signBody (fun c i=>codeSign F c (e i))) := by
  let s : Code F→I→ℝ:=fun c i=>codeSign F c (e i)
  have hs : ∀c i,s c i^2=1:=fun c i=>codeSign_sq F c (e i)
  have ho : ProductOrthogonal s:=punctured_orthogonal F e
  have hn : ∀c,∃d,∀i,s d i= -s c i:=by
    intro c
    obtain ⟨d,hd⟩:=codeSign_neg_partner F c
    exact ⟨d,fun i=>hd (e i)⟩
  exact ⟨signBody_inner_ball s hs,signBody_outer_ball s hs ho hn,signBody_centrally_symmetric s hn⟩

theorem restricted_code_normal_mean_lower {I : Type*} [Fintype I] [Nonempty I] (e : I↪F)
    (v : I→ℝ) (hv:(∑ i,v i^2)=1) :
    1/(Real.sqrt 3*Real.sqrt (Fintype.card I:ℝ))≤
       (∑ c:Code F,|∑ i,v i*unitNormal (fun c i=>codeSign F c (e i)) c i|)/(Fintype.card (Code F):ℝ) := by
  have hn : 0<(Fintype.card I:ℝ):=by exact_mod_cast Fintype.card_pos
  have hpos : 0<Real.sqrt (Fintype.card I:ℝ):=Real.sqrt_pos.2 hn
  have he (c : Code F) :
      (∑ i,v i*unitNormal (fun c i=>codeSign F c (e i)) c i)=
      linearSign (fun c i=>codeSign F c (e i)) v c/Real.sqrt (Fintype.card I:ℝ) := by
    unfold unitNormal linearSign
    rw [Finset.sum_div]
    apply Finset.sum_congr rfl
    intro i _
    rw [mul_div_assoc]
  calc
    _ = (1/Real.sqrt 3)/Real.sqrt (Fintype.card I:ℝ) := by rw [div_div]
    _ ≤ ((∑ c:Code F,|linearSign (fun c i=>codeSign F c (e i)) v c|)/(Fintype.card (Code F):ℝ))/
        Real.sqrt (Fintype.card I:ℝ) :=
      div_le_div_of_nonneg_right (restricted_code_linear_mean F e v hv) hpos.le
    _ = _ := by
      simp_rw [he,abs_div,abs_of_pos hpos,← Finset.sum_div]
      rw [div_div,div_div,mul_comm (Fintype.card (Code F):ℝ)]

end MeyerSign

#print axioms MeyerSign.codeSign_neg_partner
#print axioms MeyerSign.restricted_code_linear_mean
#print axioms MeyerSign.restricted_code_body_bounds
#print axioms MeyerSign.restricted_code_normal_mean_lower
