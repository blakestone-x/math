import Mathlib.Tactic
namespace MaLee
noncomputable section

def quadForm (a b c x y:ℝ):ℝ := a*x^2+2*b*x*y+c*y^2
def PSD2 (a b c:ℝ):Prop := ∀ x y:ℝ,0≤quadForm a b c x y
def det2 (a b c:ℝ):ℝ := a*c-b^2

theorem psd2_iff (a b c:ℝ) :
    PSD2 a b c ↔ 0≤a ∧ 0≤c ∧ 0≤det2 a b c := by
  constructor
  · intro h
    have ha:0≤a:=by simpa [quadForm] using h 1 0
    have hc:0≤c:=by simpa [quadForm] using h 0 1
    refine ⟨ha,hc,?_⟩
    by_cases h0:a=0
    · have hb:b=0 := by
        by_contra hn
        have h1:=h (-(c+1)/(2*b)) 1
        have he:quadForm a b c (-(c+1)/(2*b)) 1= -1 := by
          rw [h0]; unfold quadForm; field_simp; ring
        rw [he] at h1; linarith
      simp [det2,h0,hb]
    · have ha':0<a:=lt_of_le_of_ne ha (Ne.symm h0)
      have h1:=h (-b/a) 1
      have he:a*quadForm a b c (-b/a) 1=det2 a b c := by
        unfold quadForm det2; field_simp; ring
      rw [←he]
      exact mul_nonneg ha h1
  · rintro ⟨ha,hc,hd⟩ x y
    by_cases h0:a=0
    · have hb:b=0:=by
        unfold det2 at hd; rw [h0] at hd; nlinarith
      simp [quadForm,h0,hb,mul_nonneg hc (sq_nonneg y)]
    · have ha':0<a:=lt_of_le_of_ne ha (Ne.symm h0)
      have he:a*quadForm a b c x y=(a*x+b*y)^2+det2 a b c*y^2 := by
        unfold quadForm det2; ring
      have h1:0≤a*quadForm a b c x y:=by rw [he]; positivity
      exact nonneg_of_mul_nonneg_right h1 ha'

theorem psd2_add {a b c A B C:ℝ} (h:PSD2 a b c) (h':PSD2 A B C) :
    PSD2 (a+A) (b+B) (c+C) := by
  intro x y
  have h1:=h x y
  have h2:=h' x y
  unfold quadForm at *
  linarith

theorem psd2_diag (s:ℝ) (hs:0≤s) : PSD2 s 0 s :=
  (psd2_iff s 0 s).mpr ⟨hs,hs,by unfold det2; nlinarith⟩

theorem psd2_scale {a b c:ℝ} (h:PSD2 a b c) (t:ℝ) (ht:0≤t) :
    PSD2 (t*a) (t*b) (t*c) := by
  intro x y
  have he:quadForm (t*a) (t*b) (t*c) x y=t*quadForm a b c x y := by unfold quadForm; ring
  rw [he]; exact mul_nonneg ht (h x y)

def rootTrace (a b c:ℝ):ℝ := Real.sqrt (a+c+2*Real.sqrt (det2 a b c))

def SquareOf (a b c A B C:ℝ):Prop :=
  A^2+B^2=a ∧ A*B+B*C=b ∧ B^2+C^2=c

theorem root_trace_of_square (a b c A B C:ℝ) (h:PSD2 A B C)
    (hs:SquareOf a b c A B C) : rootTrace a b c=A+C := by
  obtain ⟨hA,hC,hD⟩:=(psd2_iff A B C).mp h
  obtain ⟨ha,hb,hc⟩:=hs
  have hdet:det2 a b c=(det2 A B C)^2 := by
    unfold det2; rw [←ha,←hb,←hc]; ring
  unfold rootTrace
  rw [hdet,Real.sqrt_sq hD,←ha,←hc]
  have he:A^2+B^2+(B^2+C^2)+2*det2 A B C=(A+C)^2 := by unfold det2; ring
  rw [he,Real.sqrt_sq (add_nonneg hA hC)]

theorem psd_root_exists (a b c:ℝ) (h:PSD2 a b c) :
    ∃ A B C:ℝ,PSD2 A B C ∧ SquareOf a b c A B C ∧ A+C=rootTrace a b c := by
  obtain ⟨ha,hc,hd⟩:=(psd2_iff a b c).mp h
  let s:=Real.sqrt (det2 a b c)
  let d:=rootTrace a b c
  have hs:0≤s:=Real.sqrt_nonneg _
  have hsq:s^2=det2 a b c:=Real.sq_sqrt hd
  have hd0:0≤d:=Real.sqrt_nonneg _
  have hdq:d^2=a+c+2*s:=Real.sq_sqrt (by linarith)
  by_cases hdz:d=0
  · have ha0:a=0:=by nlinarith
    have hc0:c=0:=by nlinarith
    have hb0:b=0:=by unfold det2 at hd; rw [ha0,hc0] at hd; nlinarith
    subst a;subst b;subst c
    exact ⟨0,0,0,psd2_diag 0 le_rfl,by norm_num [SquareOf],by simpa [d] using hdz.symm⟩
  · have hd':0<d:=lt_of_le_of_ne hd0 (Ne.symm hdz)
    let A:ℝ:=(a+s)/d
    let B:ℝ:=b/d
    let C:ℝ:=(c+s)/d
    have hPSD:PSD2 A B C := by
      have hh:=psd2_scale (psd2_add h (psd2_diag s hs)) d⁻¹ (inv_nonneg.mpr hd0)
      convert hh using 1 <;> dsimp [A,B,C] <;> ring
    have h0 : (a+s)^2+b^2=a*d^2 := by
      rw [hdq]
      unfold det2 at hsq
      nlinarith
    have h1 : (a+s)*b+b*(c+s)=b*d^2 := by rw [hdq]; ring
    have h2 : b^2+(c+s)^2=c*d^2 := by
      rw [hdq]
      unfold det2 at hsq
      nlinarith
    have hS:SquareOf a b c A B C := by
      unfold SquareOf A B C
      refine ⟨?_,?_,?_⟩ <;> field_simp <;> nlinarith [h0,h1,h2]
    exact ⟨A,B,C,hPSD,hS,(root_trace_of_square a b c A B C hPSD hS).symm⟩

theorem rootTrace_sq (a b c:ℝ) (h:PSD2 a b c) :
    (rootTrace a b c)^2=a+c+2*Real.sqrt (det2 a b c) := by
  obtain ⟨ha,hc,hd⟩:=(psd2_iff a b c).mp h
  exact Real.sq_sqrt (by positivity)

theorem pointwise_test (a b c g:ℝ) (hg:0≤g) (h:PSD2 a b c) :
    rootTrace a b c≤g ↔ a+c≤g^2 ∧ 0≤(g^2-(a+c))^2-4*det2 a b c := by
  obtain ⟨ha,hc,hd⟩:=(psd2_iff a b c).mp h
  have hr:=rootTrace_sq a b c h
  have hrt:0≤rootTrace a b c:=Real.sqrt_nonneg _
  have hs:0≤Real.sqrt (det2 a b c):=Real.sqrt_nonneg _
  have hsq:=Real.sq_sqrt hd
  constructor
  · intro hle
    have hsqle:(rootTrace a b c)^2≤g^2:=by nlinarith
    have hgap:2*Real.sqrt (det2 a b c)≤g^2-(a+c):=by linarith
    refine ⟨by linarith,?_⟩
    have hmul:=mul_nonneg (sub_nonneg.mpr hgap) (show 0≤g^2-(a+c)+2*Real.sqrt (det2 a b c) by linarith)
    nlinarith
  · rintro ⟨ht,hq⟩
    have hgap:2*Real.sqrt (det2 a b c)≤g^2-(a+c) := by
      by_contra hn
      have hp:0<2*Real.sqrt (det2 a b c)-(g^2-(a+c)):=by linarith
      have hq':0<2*Real.sqrt (det2 a b c)+(g^2-(a+c)):=by linarith
      have hmul:=mul_pos hp hq'
      nlinarith
    by_contra hn
    have hp:0<rootTrace a b c-g:=by linarith
    have hq':0<rootTrace a b c+g:=by linarith
    have hmul:=mul_pos hp hq'
    nlinarith

end
end MaLee

#print axioms MaLee.psd2_iff
#print axioms MaLee.psd2_add
#print axioms MaLee.psd2_diag
#print axioms MaLee.psd2_scale
#print axioms MaLee.root_trace_of_square
#print axioms MaLee.psd_root_exists
#print axioms MaLee.rootTrace_sq
#print axioms MaLee.pointwise_test
