import Mathlib.Tactic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
open Finset
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
namespace LangevinContact
noncomputable section
variable {ι κ : Type*} [Fintype ι] [Fintype κ]

def total (g : ι → ℝ) : ℝ := ∑ i, g i
def temp (g θ : ι → ℝ) : ℝ := (∑ i, g i*θ i)/total g
def fisher (g θ D : ι → ℝ) (T : ℝ) : ℝ :=
  ∑ i, (g i*T*(1/θ i+D i)-g i)
def surplus (g D : ι → ℝ) (T : ℝ) : ℝ := ∑ i, g i*T*D i

theorem total_pos [Nonempty ι] (g : ι → ℝ) (hg : ∀ i, 0 < g i) : 0 < total g := by
  classical
  exact sum_pos (fun i _ => hg i) univ_nonempty

theorem temp_pos [Nonempty ι] (g θ : ι → ℝ) (hg : ∀ i, 0 < g i)
    (ht : ∀ i, 0 < θ i) : 0 < temp g θ := by
  classical
  unfold temp
  exact div_pos (sum_pos (fun i _ => mul_pos (hg i) (ht i)) univ_nonempty) (total_pos g hg)

theorem reciprocal_jensen [Nonempty ι] (g θ : ι → ℝ) (hg : ∀ i, 0 < g i)
    (ht : ∀ i, 0 < θ i) :
    total g/temp g θ ≤ ∑ i, g i/θ i := by
  classical
  let a := temp g θ
  have ha : 0 < a := temp_pos g θ hg ht
  have hG := total_pos g hg
  have hsum : ∑ i, g i*θ i = a*total g := by
    dsimp [a,temp]
    field_simp
  have H : 0 ≤ ∑ i, g i*(θ i-a)^2/θ i := sum_nonneg (fun i _ =>
    div_nonneg (mul_nonneg (hg i).le (sq_nonneg _)) (ht i).le)
  have he (i : ι) : g i*(θ i-a)^2/θ i = g i*θ i-2*a*g i+a^2*(g i/θ i) := by
    field_simp [(ht i).ne']
    <;> ring
  simp_rw [he,sum_add_distrib,sum_sub_distrib,←mul_sum] at H
  rw [hsum] at H
  change total g/a ≤ _
  apply (div_le_iff₀ ha).mpr
  have H' : 0 ≤ a*(a*(∑ i, g i/θ i)-total g) := by
    unfold total at *
    linarith only [H, show a*(a*(∑ i, g i/θ i)-(∑ i,g i)) =
      a*(∑ i,g i)-2*a*(∑ i,g i)+a^2*(∑ i,g i/θ i) by ring]
  have K := (mul_nonneg_iff_of_pos_left ha).mp H'
  linarith

theorem fisher_lower [Nonempty ι] (g θ D : ι → ℝ) (T : ℝ) (hT : 0 < T)
    (hg : ∀ i, 0 < g i) (ht : ∀ i, 0 < θ i) :
    total g*T/temp g θ-total g+surplus g D T ≤ fisher g θ D T := by
  classical
  have h := mul_le_mul_of_nonneg_left (reciprocal_jensen g θ hg ht) hT.le
  have he (i : ι) : g i*T*(1/θ i+D i)-g i = T*(g i/θ i)-g i+g i*T*D i := by ring
  unfold fisher surplus
  simp_rw [he,sum_add_distrib,sum_sub_distrib,←mul_sum]
  unfold total at *
  have H : T*((∑ i,g i)/temp g θ)=(∑ i,g i)*T/temp g θ := by ring
  linarith only [h,H]

theorem two_contact_cap [Nonempty ι] [Nonempty κ]
    (gH θH DH : ι → ℝ) (gC θC DC : κ → ℝ) (TH TC J : ℝ)
    (hT : 0 < TC) (hTC : TC < TH)
    (hgH : ∀ i, 0 < gH i) (hgC : ∀ i, 0 < gC i)
    (htH : ∀ i, 0 < θH i) (htC : ∀ i, 0 < θC i)
    (hdH : ∀ i, 0 ≤ DH i) (hdC : ∀ i, 0 ≤ DC i)
    (heatH : J=total gH*(TH-temp gH θH))
    (heatC : -J=total gC*(TC-temp gC θC))
    (hF : fisher gH θH DH TH+fisher gC θC DC TC=0) :
    0 ≤ J ∧ J*(1/total gH+1/total gC) ≤ TH-TC ∧
    (0 < J → temp gC θC ≤ temp gH θH) ∧
    (J*(1/total gH+1/total gC)=TH-TC →
      (∀ i, DH i=0) ∧ (∀ i, DC i=0)) := by
  classical
  let a := temp gH θH
  let b := temp gC θC
  let GH := total gH
  let GC := total gC
  let SH := surplus gH DH TH
  let SC := surplus gC DC TC
  have hTH : 0 < TH := hT.trans hTC
  have ha : 0 < a := temp_pos gH θH hgH htH
  have hb : 0 < b := temp_pos gC θC hgC htC
  have hGH : 0 < GH := total_pos gH hgH
  have hGC : 0 < GC := total_pos gC hgC
  have hSH : 0 ≤ SH := sum_nonneg (fun i _ => mul_nonneg (mul_pos (hgH i) hTH).le (hdH i))
  have hSC : 0 ≤ SC := sum_nonneg (fun i _ => mul_nonneg (mul_pos (hgC i) hT).le (hdC i))
  have h1 := fisher_lower gH θH DH TH hTH hgH htH
  have h2 := fisher_lower gC θC DC TC hT hgC htC
  change J=GH*(TH-a) at heatH
  change -J=GC*(TC-b) at heatC
  change GH*TH/a-GH+SH ≤ _ at h1
  change GC*TC/b-GC+SC ≤ _ at h2
  have e1 : GH*TH/a-GH=J/a := by rw [heatH]; field_simp <;> ring
  have e2 : GC*TC/b-GC=-J/b := by rw [heatC]; field_simp <;> ring
  rw [e1] at h1
  rw [e2, neg_div] at h2
  have hineq : J/a-J/b+SH+SC ≤ 0 := by linarith only [h1,h2,hF]
  have hprod : J*(b-a) ≤ 0 := by
    have h : J/a-J/b ≤ 0 := by linarith
    have e : (J/a-J/b)*(a*b)=J*(b-a) := by field_simp <;> ring
    rw [←e]
    exact mul_nonpos_of_nonpos_of_nonneg h (mul_pos ha hb).le
  have hJ : 0 ≤ J := by
    by_contra hh
    have hj : J<0 := lt_of_not_ge hh
    have ha' : TH < a := by
      by_contra h
      have hz := mul_nonneg hGH.le (sub_nonneg.mpr (le_of_not_gt h))
      linarith
    have hb' : b < TC := by
      by_contra h
      have hz := mul_nonpos_of_nonneg_of_nonpos hGC.le (sub_nonpos.mpr (le_of_not_gt h))
      linarith
    have hba : b-a<0 := by linarith [hb',hTC,ha']
    exact (not_lt_of_ge hprod) (mul_pos_of_neg_of_neg hj hba)
  have horder (hj : 0 < J) : b ≤ a := by
    by_contra hn
    have hp := mul_pos hj (sub_pos.mpr (lt_of_not_ge hn))
    exact (not_lt_of_ge hprod) hp
  have resist : TH-TC=J*(1/GH+1/GC)+(a-b) := by
    have q1 : J/GH=TH-a := (div_eq_iff hGH.ne').mpr (by rw [heatH];ring)
    have q2 : -J/GC=TC-b := (div_eq_iff hGC.ne').mpr (by rw [heatC];ring)
    have e : J*(1/GH+1/GC)=J/GH-(-J/GC) := by ring
    linarith only [q1,q2,e]
  have bound : J*(1/GH+1/GC) ≤ TH-TC := by
    rcases hJ.eq_or_lt with hj | hj
    · rw [←hj,zero_mul]; linarith
    · linarith [horder hj]
  refine ⟨hJ,bound,horder,?_⟩
  intro he
  change J*(1/GH+1/GC)=TH-TC at he
  have hab : a=b := by linarith only [resist,he]
  have hzero : SH=0 ∧ SC=0 := by rw [hab,sub_self] at hineq; constructor <;> linarith
  constructor
  · intro i
    have H := (sum_eq_zero_iff_of_nonneg (fun j _ => mul_nonneg (mul_pos (hgH j) hTH).le (hdH j))).mp hzero.1 i (mem_univ i)
    exact (mul_eq_zero.mp H).resolve_left (mul_pos (hgH i) hTH).ne'
  · intro i
    have H := (sum_eq_zero_iff_of_nonneg (fun j _ => mul_nonneg (mul_pos (hgC j) hT).le (hdC j))).mp hzero.2 i (mem_univ i)
    exact (mul_eq_zero.mp H).resolve_left (mul_pos (hgC i) hT).ne'

theorem force_resistance (gH gC TH TC a b J DH DC FH FC : ℝ)
    (hGH : 0 < gH) (hGC : 0 < gC) (hTH : 0 < TH) (hTC : 0 < TC)
    (ha : 0 < a) (hb : 0 < b) (hJ : 0 < J) (hFH : 0 < FH) (hFC : 0 < FC)
    (heatH : J=gH*(TH-a)) (heatC : -J=gC*(TC-b))
    (hF : J*(a-b)/(a*b)=gH*TH*DH+gC*TC*DC)
    (hDH : J^2/(a^2*FH) ≤ DH) (hDC : J^2/(b^2*FC) ≤ DC) :
    1/gH+1/gC+gH*TH*b/(a*FH)+gC*TC*a/(b*FC) ≤ (TH-TC)/J := by
  have H := mul_le_mul_of_nonneg_left hDH (mul_pos hGH hTH).le
  have C := mul_le_mul_of_nonneg_left hDC (mul_pos hGC hTC).le
  have hh : gH*TH*(J^2/(a^2*FH))+gC*TC*(J^2/(b^2*FC)) ≤ J*(a-b)/(a*b) := by
    linarith only [H,C,hF]
  have hk : 0 < a*b/J^2 := by positivity
  have H' := mul_le_mul_of_nonneg_right hh hk.le
  have e1 : (gH*TH*(J^2/(a^2*FH))+gC*TC*(J^2/(b^2*FC)))*(a*b/J^2) =
    gH*TH*b/(a*FH)+gC*TC*a/(b*FC) := by
    field_simp [ha.ne',hb.ne',hJ.ne',hFH.ne',hFC.ne'] <;> ring
  have e2 : J*(a-b)/(a*b)*(a*b/J^2)=(a-b)/J := by
    field_simp [ha.ne',hb.ne',hJ.ne'] <;> ring
  rw [e1,e2] at H'
  have resist : (TH-TC)/J=1/gH+1/gC+(a-b)/J := by
    have q1 : J/gH=TH-a := (div_eq_iff hGH.ne').mpr (by rw [heatH]; ring)
    have q2 : -J/gC=TC-b := (div_eq_iff hGC.ne').mpr (by rw [heatC]; ring)
    have e : J*(1/gH+1/gC)=J/gH-(-J/gC) := by ring
    have H : TH-TC=J*(1/gH+1/gC)+(a-b) := by linarith only [q1,q2,e]
    rw [H]
    field_simp [hJ.ne'] <;> ring
  linarith only [resist,H']

noncomputable def harmonicConductance (a κ gH gC : ℝ) : ℝ :=
  (1/gH+1/gC+(a+κ)*(gH+gC)/κ^2)⁻¹

theorem harmonic_covariance (a κ gH gC TH TC P11 P22 Q11 Q22 Q12 z J : ℝ)
    (ha : 0 < a) (hk : 0 < κ) (hGH : 0 < gH) (hGC : 0 < gC)
    (hT : TC<TH)
    (heatH : J=gH*(TH-P11)) (heatC : J=gC*(P22-TC))
    (hz : J=κ*z)
    (hp1 : P11=(a+κ)*Q11-κ*Q12) (hp2 : P22=(a+κ)*Q22-κ*Q12)
    (hq1 : κ*Q11-(a+κ)*Q12=gC*z) (hq2 : κ*Q22-(a+κ)*Q12=-gH*z) :
    J/(TH-TC)=harmonicConductance a κ gH gC := by
  have hkq : κ*(Q11-Q22)=(gH+gC)*z := by linarith only [hq1,hq2]
  have hh : P11-P22=(a+κ)*(Q11-Q22) := by linarith only [hp1,hp2]
  have he : P11-P22=(a+κ)*(gH+gC)*J/κ^2 := by
    have hq : Q11-Q22=(gH+gC)*z/κ := (eq_div_iff hk.ne').mpr (by linarith only [hkq])
    rw [hh,hq,hz]
    field_simp [hk.ne'] <;> ring
  have E1 : P11=TH-J/gH := by
    apply (eq_sub_iff_add_eq).mpr
    have h := (div_eq_iff hGH.ne').mpr (by rw [heatH];ring : J=(TH-P11)*gH)
    linarith
  have E2 : P22=TC+J/gC := by
    have h := (div_eq_iff hGC.ne').mpr (by rw [heatC];ring : J=(P22-TC)*gC)
    linarith
  have D : TH-TC=J*(1/gH+1/gC+(a+κ)*(gH+gC)/κ^2) := by
    rw [E1,E2] at he
    ring_nf at he ⊢
    linarith only [he]
  have hd : 0 < 1/gH+1/gC+(a+κ)*(gH+gC)/κ^2 := by positivity
  unfold harmonicConductance
  rw [←one_div]
  apply (div_eq_div_iff (sub_pos.mpr hT).ne' hd.ne').mpr
  linarith only [D]

theorem harmonic_approaches_cap (a gH gC ε : ℝ)
    (ha : 0 < a) (hGH : 0 < gH) (hGC : 0 < gC) (hε : 0 < ε) :
    ∃ κ > 0, 0 < (1/gH+1/gC)⁻¹-harmonicConductance a κ gH gC ∧
      (1/gH+1/gC)⁻¹-harmonicConductance a κ gH gC < ε := by
  let R := 1/gH+1/gC
  have hR : 0 < R := by dsimp [R]; positivity
  let B := gH+gC
  have hB : 0 < B := add_pos hGH hGC
  let κ := a+1+2*B/(ε*R^2)
  have hk : 0 < κ := by dsimp [κ]; positivity
  have hka : a ≤ κ := by
    have h : 0 ≤ 2*B/(ε*R^2) := by positivity
    dsimp [κ]; linarith
  have hkbig : 2*B/(ε*R^2) < κ := by
    dsimp [κ]; linarith
  let S := (a+κ)*B/κ^2
  have hS : 0 < S := by dsimp [S]; positivity
  have hSbound : S ≤ 2*B/κ := by
    dsimp [S]
    apply (div_le_iff₀ (sq_pos_of_pos hk)).mpr
    have H : (a+κ)*B ≤ 2*κ*B := by nlinarith [mul_nonneg (sub_nonneg.mpr hka) hB.le]
    calc
      _ ≤ 2*κ*B := H
      _ = 2*B/κ*κ^2 := by field_simp [hk.ne'] <;> ring
  have ht : 2*B/κ < ε*R^2 := by
    apply (div_lt_iff₀ hk).mpr
    have hp : 0 < ε*R^2 := by positivity
    have H := (div_lt_iff₀ hp).mp hkbig
    linarith only [H]
  have hSmall : S < ε*R^2 := hSbound.trans_lt ht
  refine ⟨κ,hk,?_⟩
  change 0 < R⁻¹-(R+S)⁻¹ ∧ R⁻¹-(R+S)⁻¹ < ε
  have hRS : 0 < R+S := add_pos hR hS
  have e : R⁻¹-(R+S)⁻¹=S/(R*(R+S)) := by field_simp [hR.ne',hRS.ne'] <;> ring
  rw [e]
  constructor
  · positivity
  · apply (div_lt_iff₀ (mul_pos hR hRS)).mpr
    have H : ε*R^2 ≤ ε*(R*(R+S)) := by nlinarith [mul_nonneg hε.le (mul_nonneg hR.le hS.le)]
    exact hSmall.trans_le H

#print axioms harmonic_approaches_cap
#print axioms harmonic_covariance
#print axioms force_resistance
#print axioms reciprocal_jensen
#print axioms fisher_lower
#print axioms two_contact_cap
end
end LangevinContact
