import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
open Real Set
namespace BinaryBregman
noncomputable def kl (q p : ℝ) := q*(log q-log p)+(1-q)*(log (1-q)-log (1-p))
noncomputable def B (b a : ℝ) := b*(log b-log a)-b+a
noncomputable def gap (q p : ℝ) := kl q p-B (q*(1-p)) (p*(1-q))
theorem gap_deriv (q p : ℝ) (hq : 0 < q) (hq1 : q < 1) (hp : 0 < p) (hp1 : p < 1) :
    HasDerivAt (gap q) ((p-q)/(1-p)-q*(log (p*(1-q))-log (q*(1-p)))) p := by
  have hi := hasDerivAt_id p
  have ho : HasDerivAt (fun x : ℝ => 1-x) (-1) p := by simpa using (hasDerivAt_const p (1:ℝ)).sub hi
  have hlogp := hi.log hp.ne'
  have hlogo := ho.log (show 1-p≠0 by linarith)
  have hkl := (((hasDerivAt_const p (log q)).sub hlogp).const_mul q).add
    (((hasDerivAt_const p (log (1-q))).sub hlogo).const_mul (1-q))
  have hb := ho.const_mul q
  have ha := hi.mul_const (1-q)
  have hlb := hb.log (show q*(1-p)≠0 by exact mul_ne_zero hq.ne' (by linarith))
  have hla := ha.log (show p*(1-q)≠0 by exact mul_ne_zero hp.ne' (by linarith))
  have hB := ((hb.mul (hlb.sub hla)).sub hb).add ha
  convert hkl.sub hB using 1
  dsimp
  field_simp [hp.ne',show 1-p≠0 by linarith,hq.ne',show 1-q≠0 by linarith]
  ; ring
theorem gap_nonneg (q p : ℝ) (hq : 0<q) (hqp : q≤p) (hp : p<1) :
    0≤gap q p := by
  have hq1 : q<1 := lt_of_le_of_lt hqp hp
  have hd : ∀ x ∈ Icc q p, HasDerivAt (gap q)
      ((x-q)/(1-x)-q*(log (x*(1-q))-log (q*(1-x)))) x := by
    intro x hx
    exact gap_deriv q x hq hq1 (lt_of_lt_of_le hq hx.1) (lt_of_le_of_lt hx.2 hp)
  have hmono : MonotoneOn (gap q) (Icc q p) := by
    apply monotoneOn_of_deriv_nonneg (convex_Icc q p)
      (continuousOn_of_forall_continuousAt (fun x hx => (hd x hx).continuousAt))
    · intro x hx
      exact (hd x (interior_subset hx)).differentiableAt.differentiableWithinAt
    · intro x hx
      have hm := interior_subset hx
      have hx0 : 0<x := lt_of_lt_of_le hq hm.1
      have hx1 : x<1 := lt_of_le_of_lt hm.2 hp
      have hA : 0<x*(1-q) := mul_pos hx0 (by linarith)
      have hB : 0<q*(1-x) := mul_pos hq (by linarith)
      rw [(hd x hm).deriv, ← Real.log_div hA.ne' hB.ne']
      have hlog := Real.log_le_sub_one_of_pos (div_pos hA hB)
      have he : q*(x*(1-q)/(q*(1-x))-1)=(x-q)/(1-x) := by
        field_simp [hq.ne',show 1-x≠0 by linarith]
        ring
      linarith [mul_le_mul_of_nonneg_left hlog hq.le]
  have h0 : gap q q=0 := by simp [gap,kl,B]
  rw [← h0]
  exact hmono ⟨le_rfl,hqp⟩ ⟨hqp,le_rfl⟩ hqp
theorem binary_bregman (q p : ℝ) (hq : 0<q) (hqp : q≤p) (hp : p<1) :
    B (q*(1-p)) (p*(1-q)) ≤ kl q p := sub_nonneg.mp (gap_nonneg q p hq hqp hp)
theorem binary_zero (p : ℝ) (_hp : 0≤p) (hp1 : p<1) :
    B 0 p ≤ kl 0 p := by
  have h := Real.log_le_sub_one_of_pos (show 0<1-p by linarith)
  simp [B,kl]
  linarith
noncomputable def phi (x : ℝ) := x+(1-x)*log (1-x)
theorem phi_deriv (x : ℝ) (hx : x<1) :
    HasDerivAt phi (-log (1-x)) x := by
  have ho : HasDerivAt (fun y : ℝ => 1-y) (-1) x := by
    simpa using (hasDerivAt_const x (1:ℝ)).sub (hasDerivAt_id x)
  have hh := (hasDerivAt_id x).add (ho.mul (ho.log (show 1-x≠0 by linarith)))
  convert hh using 1
  dsimp
  field_simp [show 1-x≠0 by linarith]
  ring
theorem phi_quadratic (x : ℝ) (hx : 0≤x) (hx1 : x<1) :
    x^2/2≤phi x := by
  let f := fun y : ℝ => phi y-y^2/2
  have hd : ∀ y ∈ Icc 0 x, HasDerivAt f (-log (1-y)-y) y := by
    intro y hy
    have hh := (phi_deriv y (lt_of_le_of_lt hy.2 hx1)).sub
      (((hasDerivAt_id y).pow 2).div_const 2)
    convert hh using 1
    dsimp
    ring
  have hm : MonotoneOn f (Icc 0 x) := by
    apply monotoneOn_of_deriv_nonneg (convex_Icc 0 x)
      (continuousOn_of_forall_continuousAt (fun y hy => (hd y hy).continuousAt))
    · intro y hy
      exact (hd y (interior_subset hy)).differentiableAt.differentiableWithinAt
    · intro y hy
      have hy' := interior_subset hy
      rw [(hd y hy').deriv]
      have h := Real.log_le_sub_one_of_pos (show 0<1-y by linarith [hy'.2])
      linarith
  have h := hm ⟨le_rfl,hx⟩ ⟨hx,le_rfl⟩ hx
  simpa [f,phi] using h
theorem normalize_B (a d : ℝ) (ha : 0<a) (hd : d<a) :
    B (a-d) a = a*phi (d/a) := by
  have hp : 0<a-d := by linarith
  have he : 1-d/a=(a-d)/a := by field_simp
  unfold B phi
  rw [he,Real.log_div hp.ne' ha.ne']
  field_simp
  ring
theorem B_quadratic (a d : ℝ) (ha : 0<a) (hd : 0≤d) (hd1 : d≤a) :
    d^2/(2*a)≤B (a-d) a := by
  rcases lt_or_eq_of_le hd1 with h|h
  · rw [normalize_B a d ha h]
    have hh := mul_le_mul_of_nonneg_left
      (phi_quadratic (d/a) (div_nonneg hd ha.le) ((div_lt_one ha).2 h)) ha.le
    have he : a*((d/a)^2/2)=d^2/(2*a) := by field_simp
    rwa [he] at hh
  · subst d
    simp [B]
    apply (div_le_iff₀ (show 0<2*a by positivity)).2
    nlinarith
theorem B_nonneg (b a : ℝ) (hb : 0≤b) (ha : 0<a) : 0≤B b a := by
  rcases eq_or_lt_of_le hb with h|h
  · subst b; simp [B,ha.le]
  · have hh := Real.log_le_sub_one_of_pos (div_pos ha h)
    rw [Real.log_div ha.ne' h.ne'] at hh
    have he : b*(a/b-1)=a-b := by field_simp
    unfold B
    linarith [mul_le_mul_of_nonneg_left hh hb]
theorem B_tangent (b a r : ℝ) (hb : 0≤b) (ha : 0<a) (hr : 0<r) :
    b*log r+a*(1-r) ≤ B b a := by
  have h := B_nonneg b (a*r) hb (mul_pos ha hr)
  unfold B at h ⊢
  rw [Real.log_mul ha.ne' hr.ne'] at h
  linarith
open Finset
theorem B_logsum {I : Type*} (S : Finset I) (a b : I → ℝ)
    (ha : ∀ i∈S, 0<a i) (hb : ∀ i∈S, 0≤b i)
    (hA : 0<∑ i∈S,a i) :
    B (∑ i∈S,b i) (∑ i∈S,a i) ≤ ∑ i∈S,B (b i) (a i) := by
  let A := ∑ i∈S,a i
  let C := ∑ i∈S,b i
  have hC : 0≤C := sum_nonneg hb
  change B C A≤_
  rcases eq_or_lt_of_le hC with he|he
  · have hz : ∀ i∈S, b i=0 := by
      intro i hi
      have hh : b i≤C := single_le_sum hb hi
      linarith [hb i hi]
    rw [← he]
    simp only [B,zero_mul,zero_sub,neg_zero,zero_add]
    change A≤_
    apply sum_le_sum
    intro i hi
    simp [hz i hi]
  · let r := C/A
    have hr : 0<r := div_pos he hA
    have h := sum_le_sum (fun i hi => B_tangent (b i) (a i) r (hb i hi) (ha i hi) hr)
    rw [sum_add_distrib,← sum_mul,← sum_mul] at h
    change C*log r+A*(1-r)≤_ at h
    have hf : C*log r+A*(1-r)=B C A := by
      unfold r B
      have hA' : A≠0 := ne_of_gt hA
      rw [Real.log_div he.ne' hA']
      have h1 : A*(1-C/A)=A-C := by field_simp
      rw [h1]
      ring
    rwa [hf] at h
theorem kl_nonneg (q p : ℝ) (hq : 0≤q) (hq1 : q≤1) (hp : 0<p) (hp1 : p<1) :
    0≤kl q p := by
  have h := B_nonneg q p hq hp
  have h' := B_nonneg (1-q) (1-p) (by linarith) (by linarith)
  unfold kl B at *
  linarith
theorem binary_tangent (q p r : ℝ) (hq : 0<q) (hq1 : q<1)
    (hp : 0<p) (hp1 : p<1) (hr : 0<r) (hr1 : r≤1) :
    q*(1-p)*log r+p*(1-q)*(1-r) ≤ kl q p := by
  by_cases hqp : q≤p
  · exact le_trans (B_tangent _ _ r (mul_nonneg hq.le (by linarith))
      (mul_pos hp (by linarith)) hr) (binary_bregman q p hq hqp hp1)
  · have hl := Real.log_le_sub_one_of_pos hr
    have hsign : log r≤0 := by linarith
    have h1 : p*(1-q)≤q*(1-p) := by nlinarith
    have h2 := mul_le_mul_of_nonpos_right h1 hsign
    have h3 := mul_le_mul_of_nonneg_left hl (mul_nonneg hp.le (by linarith : 0≤1-q))
    exact le_trans (by linarith) (kl_nonneg q p hq.le hq1.le hp hp1)
theorem finite_midpoint_bound {I : Type*} (S : Finset I) (w q p : I → ℝ)
    (hw : ∀ i∈S, 0≤w i) (hq : ∀ i∈S, 0<q i) (hq1 : ∀ i∈S, q i<1)
    (hp : ∀ i∈S, 0<p i) (hp1 : ∀ i∈S, p i<1)
    (hA : 0<∑ i∈S,w i*(p i*(1-q i)))
    (hC : 0<∑ i∈S,w i*(q i*(1-p i)))
    (hCA : (∑ i∈S,w i*(q i*(1-p i)))≤∑ i∈S,w i*(p i*(1-q i))) :
    B (∑ i∈S,w i*(q i*(1-p i))) (∑ i∈S,w i*(p i*(1-q i))) ≤
      ∑ i∈S,w i*kl (q i) (p i) := by
  let A := ∑ i∈S,w i*(p i*(1-q i))
  let C := ∑ i∈S,w i*(q i*(1-p i))
  let r := C/A
  have hr : 0<r := div_pos hC hA
  have hr1 : r≤1 := (div_le_one hA).2 hCA
  have h := sum_le_sum (fun i hi => mul_le_mul_of_nonneg_left
    (binary_tangent (q i) (p i) r (hq i hi) (hq1 i hi) (hp i hi) (hp1 i hi) hr hr1) (hw i hi))
  simp_rw [mul_add,← mul_assoc] at h
  rw [sum_add_distrib,← sum_mul,← sum_mul] at h
  change B C A≤_
  have hC' : C≠0 := ne_of_gt hC
  have hA' : A≠0 := ne_of_gt hA
  have he : C*log r+A*(1-r)=B C A := by
    unfold r B
    rw [Real.log_div hC' hA']
    have h1 : A*(1-C/A)=A-C := by field_simp
    rw [h1]
    ring
  have hleft : (∑ i∈S,w i*q i*(1-p i))*log r+
      (∑ i∈S,w i*p i*(1-q i))*(1-r)=C*log r+A*(1-r) := by
    simp [C,A,mul_assoc]
  rw [hleft,he] at h
  exact h
theorem finite_midpoint_quadratic {I : Type*} (S : Finset I) (w q p : I → ℝ)
    (hw : ∀ i∈S, 0≤w i) (hq : ∀ i∈S, 0<q i) (hq1 : ∀ i∈S, q i<1)
    (hp : ∀ i∈S, 0<p i) (hp1 : ∀ i∈S, p i<1)
    (hA : 0<∑ i∈S,w i*(p i*(1-q i)))
    (hC : 0<∑ i∈S,w i*(q i*(1-p i)))
    (hCA : (∑ i∈S,w i*(q i*(1-p i)))≤∑ i∈S,w i*(p i*(1-q i))) :
    (∑ i∈S,w i*(p i-q i))^2 ≤
      2*(∑ i∈S,w i*(p i*(1-q i)))*(∑ i∈S,w i*kl (q i) (p i)) := by
  let A := ∑ i∈S,w i*(p i*(1-q i))
  let C := ∑ i∈S,w i*(q i*(1-p i))
  have h := finite_midpoint_bound S w q p hw hq hq1 hp hp1 hA hC hCA
  change B C A≤_ at h
  have hB := B_quadratic A (A-C) hA (sub_nonneg.mpr hCA) (by dsimp [A,C]; linarith)
  rw [show A-(A-C)=C by ring] at hB
  have he : (∑ i∈S,w i*(p i-q i))=A-C := by
    unfold A C
    rw [← sum_sub_distrib]
    apply sum_congr rfl
    intro i _
    ring
  rw [he]
  change (A-C)^2≤2*A*_
  exact (div_le_iff₀ (by positivity : 0<2*A)).mp (le_trans hB h) |>.trans_eq (mul_comm _ _)
end BinaryBregman
#print axioms BinaryBregman.gap_deriv
#print axioms BinaryBregman.gap_nonneg
#print axioms BinaryBregman.binary_bregman
#print axioms BinaryBregman.binary_zero
#print axioms BinaryBregman.phi_deriv
#print axioms BinaryBregman.phi_quadratic
#print axioms BinaryBregman.normalize_B
#print axioms BinaryBregman.B_quadratic
#print axioms BinaryBregman.B_nonneg
#print axioms BinaryBregman.B_tangent
#print axioms BinaryBregman.B_logsum
#print axioms BinaryBregman.kl_nonneg
#print axioms BinaryBregman.binary_tangent
#print axioms BinaryBregman.finite_midpoint_bound
#print axioms BinaryBregman.finite_midpoint_quadratic
