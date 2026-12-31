import QRAC.Source
namespace QRAC
open Finset Matrix
set_option linter.unusedSectionVars false
noncomputable section
variable {d ι:Type*} [Fintype d] [DecidableEq d] [Fintype ι] [DecidableEq ι]

theorem herm_sub {A B:Mat d} (hA:Herm A) (hB:Herm B) : Herm (A-B) := by
  unfold Herm at *
  rw [Matrix.conjTranspose_sub,hA,hB]

theorem qform_conj (A P:Mat d) (v:d→ℂ) :
    qform (A.conjTranspose*P*A) v=qform P (A.mulVec v) := by
  unfold qform
  rw [←Matrix.mulVec_mulVec,←Matrix.mulVec_mulVec,Matrix.dotProduct_mulVec,
    Matrix.vecMul_conjTranspose,star_star]

theorem psd_conj (A:Mat d) {P:Mat d} (hP:PSD P) :
    PSD (A.conjTranspose*P*A) := by
  refine ⟨?_,?_⟩
  · have hH:P.conjTranspose=P:=hP.1
    unfold Herm
    rw [Matrix.conjTranspose_mul,Matrix.conjTranspose_mul,Matrix.conjTranspose_conjTranspose,hH,mul_assoc]
  · intro v; rw [qform_conj]; exact hP.2 _

/-- Two complementary positive effects give an exact positive slack without spectral calculus. -/
theorem binary_slack (E F:Mat d) (hE:PSD E) (hF:PSD F) (hEF:E+F=1) :
    PSD (1-(E-F)*(E-F)) := by
  have hE':E.conjTranspose=E:=hE.1
  have hF':F.conjTranspose=F:=hF.1
  have ha:=psd_conj F hE
  have hb:=psd_conj E hF
  rw [hF'] at ha
  rw [hE'] at hb
  have hc:=psd_add ha hb
  have hF0:F=1-E:=eq_sub_of_add_eq' hEF
  have he:1-(E-F)*(E-F)=
      ((F*E*F+E*F*E)+(F*E*F+E*F*E))+((F*E*F+E*F*E)+(F*E*F+E*F*E)) := by
    rw [hF0]
    noncomm_ring
  rw [he]
  exact psd_add (psd_add hc hc) (psd_add hc hc)

def BinaryPOVM (E F:Mat d):Prop := PSD E ∧ PSD F ∧ E+F=1

theorem binary_observable_contraction (E F:Mat d) (h:BinaryPOVM E F) : Contraction (E-F) := by
  have hH:=herm_sub h.1.1 h.2.1.1
  have hC:=binary_slack E F h.1 h.2.1 h.2.2
  refine ⟨hH,?_⟩
  intro v
  have hv:=hC.2 v
  rw [qform_sub,qform_one,←show (E-F).conjTranspose*(E-F)=(E-F)*(E-F) by rw [show (E-F).conjTranspose=E-F from hH],qform_gram] at hv
  exact sub_nonneg.mp hv

/-- The source's universal joint-bias lower bound from actual binary POVMs.
    The constructed word POVM acts on the same finite complex vector space. -/
theorem source_binary_pure_lower (E F:ι→Mat d) (hEF:∀ i,BinaryPOVM (E i) (F i))
    (hn:0<Fintype.card ι) (states:Word ι→d→ℂ) (b:ℝ)
    (h:∀ x i,b≤eps x i*(qform (E i) (states x)-qform (F i) (states x))) :
    ∃ Q:Word ι→Mat d,POVM Q ∧
      ∀ x i,b/Real.sqrt (Fintype.card ι)≤
      eps x i*∑ y,eps y i*qform (Q y) (states x) := by
  let B:ι→Mat d:=fun i=>E i-F i
  apply pure_lower_for_contractions B (fun i=>binary_observable_contraction _ _ (hEF i)) hn states b
  intro x i
  simp only [B,qform_sub]
  exact h x i

/-- Finite probability mixtures of encoded unit vectors, with arbitrary ensemble size. -/
def mixed_expect {β:Type*} [Fintype β] (A:Mat d) (p:β→ℝ) (v:β→d→ℂ):ℝ :=
  ∑ z,p z*qform A (v z)

theorem mixed_sub {β:Type*} [Fintype β] (A B:Mat d) (p:β→ℝ) (v:β→d→ℂ) :
    mixed_expect (A-B) p v=mixed_expect A p v-mixed_expect B p v := by
  simp [mixed_expect,qform_sub,mul_sub,Finset.sum_sub_distrib]

theorem mixed_effect_marginal {β:Type*} [Fintype β] (B:ι→Mat d) (t:ℝ) (i:ι)
    (p:β→ℝ) (v:β→d→ℂ) :
    ∑ y:Word ι,eps y i*mixed_expect (effect B t y) p v =
      (2*t/(1+(Fintype.card ι:ℝ)*t^2))*mixed_expect (B i) p v := by
  unfold mixed_expect
  simp only [Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro z _
  simp_rw [←mul_assoc, mul_comm (eps _ _) (p z),mul_assoc]
  rw [←Finset.mul_sum,effect_signed_marginal]
  ring

theorem mixed_probability {β:Type*} [Fintype β] (A:Mat d) (hA:PSD A)
    (p:β→ℝ) (v:β→d→ℂ) (hp:∀ z,0≤p z) : 0≤mixed_expect A p v :=
  Finset.sum_nonneg (fun z _=>mul_nonneg (hp z) (hA.2 (v z)))

theorem mixed_total_probability {β:Type*} [Fintype β] (Q:Word ι→Mat d) (hQ:POVM Q)
    (p:β→ℝ) (v:β→d→ℂ) (hp:∑ z,p z=1)
    (hv:∀ z,∑ i,Complex.normSq (v z i)=1) :
    ∑ y,mixed_expect (Q y) p v=1 := by
  unfold mixed_expect
  rw [Finset.sum_comm]
  simp_rw [← Finset.mul_sum,povm_total_probability Q hQ _ (hv _),mul_one]
  exact hp

theorem source_binary_mixed_lower {β:Type*} [Fintype β] (E F:ι→Mat d)
    (hEF:∀ i,BinaryPOVM (E i) (F i)) (hn:0<Fintype.card ι)
    (p:Word ι→β→ℝ) (states:Word ι→β→d→ℂ) (b:ℝ)
    (h:∀ x i,b≤eps x i*(mixed_expect (E i) (p x) (states x)-
      mixed_expect (F i) (p x) (states x))) :
    ∃ Q:Word ι→Mat d,POVM Q ∧ ∀ x i,b/Real.sqrt (Fintype.card ι)≤
      eps x i*∑ y,eps y i*mixed_expect (Q y) (p x) (states x) := by
  let t:ℝ:=(Real.sqrt (Fintype.card ι))⁻¹
  let B:ι→Mat d:=fun i=>E i-F i
  have hB:∀ i,Herm (B i):=fun i=>herm_sub (hEF i).1.1 (hEF i).2.1.1
  have hC:∀ i,PSD (1-B i*B i):=fun i=>binary_slack _ _ (hEF i).1 (hEF i).2.1 (hEF i).2.2
  refine ⟨effect B t,squared_povm B hB hC t,?_⟩
  intro x i
  rw [mixed_effect_marginal,show 2*t/(1+(Fintype.card ι:ℝ)*t^2)=t from sharp_factor _ hn]
  rw [div_eq_mul_inv,show (Real.sqrt (Fintype.card ι))⁻¹=t from rfl]
  have hs:0≤t:=inv_nonneg.mpr (Real.sqrt_nonneg _)
  have h' : b≤eps x i*mixed_expect (B i) (p x) (states x) := by
    simp only [B,mixed_sub]
    exact h x i
  calc
    b*t ≤ (eps x i*mixed_expect (B i) (p x) (states x))*t := mul_le_mul_of_nonneg_right h' hs
    _ = eps x i*(t*mixed_expect (B i) (p x) (states x)) := by ring

end
end QRAC

#print axioms QRAC.herm_sub
#print axioms QRAC.qform_conj
#print axioms QRAC.psd_conj
#print axioms QRAC.binary_slack
#print axioms QRAC.binary_observable_contraction
#print axioms QRAC.source_binary_pure_lower
#print axioms QRAC.mixed_sub
#print axioms QRAC.mixed_effect_marginal
#print axioms QRAC.mixed_probability
#print axioms QRAC.mixed_total_probability
#print axioms QRAC.source_binary_mixed_lower
