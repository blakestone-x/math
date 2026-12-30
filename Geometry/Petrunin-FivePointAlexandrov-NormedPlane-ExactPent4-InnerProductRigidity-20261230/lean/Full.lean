import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Data.Matrix.Basic
import Mathlib.Tactic
open Finset
namespace PentFour

def deltaMat (S f0 f1 fm f2 : ℝ) : Matrix (Fin 5) (Fin 5) ℝ :=
  !![0,S,4*S,f1,f2; S,0,S,f0,f1; 4*S,S,0,fm,f0; f1,f0,fm,0,S; f2,f1,f0,S,0]

noncomputable def form (M : Matrix (Fin 5) (Fin 5) ℝ) (a b : Fin 5 → ℝ) : ℝ :=
  - (∑ i, ∑ j, a i * b j * M i j) / 2

def z (d : ℝ) : Fin 5 → ℝ := ![1,-2-d,1,d,0]
def xi : Fin 5 → ℝ := ![0,-1,1,1,-1]

theorem form_z (S f0 f1 fm f2 D d : ℝ)
    (h0 : f1+fm-2*f0 = 2*(S+D)) :
    form (deltaMat S f0 f1 fm f2) (z d) (z d) = -2*d*D+d^2*f0 := by
  simp [form,deltaMat,z,Fin.sum_univ_succ]
  nlinarith [congrArg (fun x : ℝ => d*x) h0]

theorem form_xi (S f0 f1 fm f2 D : ℝ) (h0 : f1+fm-2*f0 = 2*(S+D)) :
    form (deltaMat S f0 f1 fm f2) xi xi = -2*D := by
  simp [form,deltaMat,xi,Fin.sum_univ_succ]
  linarith

theorem form_cross (S f0 f1 fm f2 D d : ℝ)
    (h0 : f1+fm-2*f0 = 2*(S+D)) (h1 : f2+f0-2*f1 = 2*(S+D)) :
    form (deltaMat S f0 f1 fm f2) (z d) xi = -d*D := by
  simp [form,deltaMat,z,xi,Fin.sum_univ_succ]
  nlinarith [congrArg (fun x : ℝ => d*x) h0]


def combo (d a b : ℝ) : Fin 5 → ℝ := fun i => a*z d i+b*xi i

theorem combo_sum (d a b : ℝ) : ∑ i, combo d a b i = 0 := by
  simp [combo,z,xi,Fin.sum_univ_succ]
  ring

theorem combo_injective (d a b : ℝ) (h : combo d a b = 0) : a=0 ∧ b=0 := by
  have h0 := congrFun h (0 : Fin 5)
  have h4 := congrFun h (4 : Fin 5)
  simp [combo,z,xi] at h0 h4
  exact ⟨h0,h4⟩

theorem form_combo (S f0 f1 fm f2 D d a b : ℝ)
    (h0 : f1+fm-2*f0 = 2*(S+D)) (h1 : f2+f0-2*f1 = 2*(S+D)) :
    form (deltaMat S f0 f1 fm f2) (combo d a b) (combo d a b) =
      (-2*d*D+d^2*f0)*a^2 - 2*d*D*a*b - 2*D*b^2 := by
  simp [form,deltaMat,combo,z,xi,Fin.sum_univ_succ]
  have h2 := congrArg (fun x : ℝ => a^2*d*x) h0
  have h3 := congrArg (fun x : ℝ => a*b*x) h0
  have h4 := congrArg (fun x : ℝ => a*b*x) h1
  have h5 := congrArg (fun x : ℝ => a*b*d*x) h0
  have h6 := congrArg (fun x : ℝ => b^2*x) h0
  nlinarith only [h2,h3,h4,h5,h6]

theorem delta_exists (D f0 : ℝ) (hD : 0 < D) :
    ∃ d : ℝ, 0 < d ∧ d < 1 ∧ d*f0 < D := by
  let d := D/(2*(|f0|+D+1))
  have hden : 0 < 2*(|f0|+D+1) := by positivity
  refine ⟨d,div_pos hD hden,?_,?_⟩
  · unfold d
    rw [div_lt_iff₀ hden]
    linarith [abs_nonneg f0]
  · unfold d
    rw [div_mul_eq_mul_div,div_lt_iff₀ hden]
    nlinarith [abs_nonneg f0,le_abs_self f0,mul_nonneg hD.le (sub_nonneg.mpr (le_abs_self f0))]

theorem negative_plane (S f0 f1 fm f2 D d : ℝ)
    (h0 : f1+fm-2*f0 = 2*(S+D)) (h1 : f2+f0-2*f1 = 2*(S+D))
    (hD : 0 < D) (hd : 0 < d) (hd1 : d < 1) (hdF : d*f0 < D)
    (a b : ℝ) (hne : a ≠ 0 ∨ b ≠ 0) :
    form (deltaMat S f0 f1 fm f2) (combo d a b) (combo d a b) < 0 := by
  rw [form_combo S f0 f1 fm f2 D d a b h0 h1]
  have hA : -d*D+d^2*f0 < 0 := by
    have h := mul_pos hd (sub_pos.mpr hdF)
    nlinarith
  have hB : (d-2)*D < 0 := mul_neg_of_neg_of_pos (by linarith) hD
  have hn : (-d*D+d^2*f0)*a^2 + (d-2)*D*b^2 < 0 := by
    rcases hne with ha|hb
    · exact add_neg_of_neg_of_nonpos (mul_neg_of_neg_of_pos hA (sq_pos_of_ne_zero ha))
        (mul_nonpos_of_nonpos_of_nonneg hB.le (sq_nonneg b))
    · exact add_neg_of_nonpos_of_neg (mul_nonpos_of_nonpos_of_nonneg hA.le (sq_nonneg a))
        (mul_neg_of_neg_of_pos hB (sq_pos_of_ne_zero hb))
  have hbound := mul_nonneg (mul_nonneg hd.le hD.le) (sq_nonneg (a+b))
  nlinarith only [hn,hbound]

def SoleNegative (v : Fin 5 → ℝ) (i : Fin 5) : Prop :=
  v i < 0 ∧ ∀ j ≠ i, 0 ≤ v j

theorem sole_negative_only_two (d a b : ℝ) (hd : 0 < d) (hd1 : d < 1)
    (i : Fin 5) (h : SoleNegative (combo d a b) i) : i = 1 := by
  fin_cases i
  · have h1 := h.2 2 (by decide)
    have h2 := h.2 4 (by decide)
    have h0 := h.1
    simp [combo,z,xi] at h0 h1 h2
    linarith
  · rfl
  · have ha := h.2 0 (by decide)
    have hc := h.2 3 (by decide)
    have hn := h.1
    simp [combo,z,xi] at ha hc hn
    have hadd := mul_nonneg (sub_nonneg.mpr hd1.le) ha
    nlinarith
  · have ha := h.2 0 (by decide)
    have hb := h.2 2 (by decide)
    have hc := h.2 1 (by decide)
    have hn := h.1
    simp [combo,z,xi] at ha hb hc hn
    have ha0 : a=0 := by
      have hh := mul_nonneg hd.le ha
      nlinarith
    simp [ha0] at hb hn
    linarith
  · have ha := h.2 0 (by decide)
    have hc := h.2 1 (by decide)
    have hn := h.1
    simp [combo,z,xi] at ha hc hn
    have hh := mul_nonneg hd.le ha
    nlinarith

theorem two_nonextreme (d : ℝ) (hd : 0 < d) : SoleNegative (combo d 1 0) 1 := by
  constructor
  · simp [combo,z,xi]; linarith
  · intro j hj
    fin_cases j <;> simp_all [combo,z,xi,hd.le]


def projX (d : ℝ) : Fin 5 → ℝ := ![d,0,0,-1,-1]
def projY (d : ℝ) : Fin 5 → ℝ := ![0,0,d,-1,d-1]

def AffineKernel (d : ℝ) (v : Fin 5 → ℝ) : Prop :=
  (∑ i, v i)=0 ∧ (∑ i, v i*projX d i)=0 ∧ (∑ i, v i*projY d i)=0

theorem kernel_iff_combo (d : ℝ) (hd : 0 < d) (v : Fin 5 → ℝ) :
    AffineKernel d v ↔ ∃ a b, v = combo d a b := by
  constructor
  · rintro ⟨hs,hx,hy⟩
    simp [Fin.sum_univ_succ,projX,projY] at hs hx hy
    have hh : v 2 = v 0 - v 4 := by
      apply (mul_left_cancel₀ hd.ne' (b := v 2) (c := v 0-v 4))
      linarith
    refine ⟨v 0,-v 4,?_⟩
    funext i
    fin_cases i <;> simp [combo,z,xi] <;> linarith
  · rintro ⟨a,b,rfl⟩
    refine ⟨combo_sum d a b,?_,?_⟩ <;>
      simp [combo,z,xi,projX,projY,Fin.sum_univ_succ]; ring

def NonExtreme (d : ℝ) (i : Fin 5) : Prop :=
  ∃ w : Fin 5 → ℝ, w i=0 ∧ (∀ j, 0 ≤ w j) ∧ (∑ j,w j)=1 ∧
    (∑ j,w j*projX d j)=projX d i ∧ (∑ j,w j*projY d j)=projY d i

theorem nonextreme_iff_sign (d : ℝ) (i : Fin 5) :
    NonExtreme d i ↔ ∃ v, AffineKernel d v ∧ SoleNegative v i := by
  classical
  constructor
  · rintro ⟨w,hi,hn,hs,hx,hy⟩
    let v : Fin 5 → ℝ := fun j => w j - if j=i then 1 else 0
    refine ⟨v,?_,?_⟩
    · refine ⟨?_,?_,?_⟩
      · simp [v,Finset.sum_sub_distrib,hs]
      · simp [v,sub_mul,Finset.sum_sub_distrib,hx,ite_mul]
      · simp [v,sub_mul,Finset.sum_sub_distrib,hy,ite_mul]
    · refine ⟨?_,?_⟩
      · simp [v,hi]
      · intro j hj
        simpa [v,hj] using hn j
  · rintro ⟨v,⟨hs,hx,hy⟩,hi,hn⟩
    let w : Fin 5 → ℝ := fun j => v j/(-v i) + if j=i then 1 else 0
    have hden : 0 < -v i := neg_pos.mpr hi
    have hwi : w i = 0 := by
      unfold w
      simp [div_neg,div_self hi.ne]
    refine ⟨w,hwi,?_,?_,?_,?_⟩
    · intro j
      by_cases hj : j=i
      · rw [hj,hwi]
      · simpa [w,hj] using div_nonneg (hn j hj) hden.le
    · simp [w,Finset.sum_add_distrib,← Finset.sum_div,hs]
    · simp [w,add_mul,Finset.sum_add_distrib,ite_mul,div_mul_eq_mul_div,← Finset.sum_div,hx]
    · simp [w,add_mul,Finset.sum_add_distrib,ite_mul,div_mul_eq_mul_div,← Finset.sum_div,hy]

theorem precise_nonextreme (d : ℝ) (hd : 0 < d) (hd1 : d < 1) (i : Fin 5) :
    NonExtreme d i ↔ i=1 := by
  rw [nonextreme_iff_sign]
  constructor
  · rintro ⟨v,hk,hs⟩
    obtain ⟨a,b,rfl⟩ := (kernel_iff_combo d hd v).mp hk
    exact sole_negative_only_two d a b hd hd1 i hs
  · rintro rfl
    exact ⟨combo d 1 0,(kernel_iff_combo d hd _).mpr ⟨1,0,rfl⟩,two_nonextreme d hd⟩


def det3 (d : ℝ) (i j k : Fin 5) : ℝ :=
  (projX d j-projX d i)*(projY d k-projY d i) -
  (projX d k-projX d i)*(projY d j-projY d i)

theorem projected_noncollinear_ordered (d : ℝ) (hd : 0 < d) (hd1 : d < 1)
    (i j k : Fin 5) (hij : i < j) (hjk : j < k) : det3 d i j k ≠ 0 := by
  fin_cases i <;> fin_cases j <;> fin_cases k <;>
    norm_num at hij <;> norm_num at hjk <;> norm_num [det3,projX,projY]
  all_goals
    first
    | (constructor <;> intro h <;> linarith)
    | (intro h; nlinarith [mul_pos hd hd, mul_pos hd (sub_pos.mpr hd1)])

section Norm
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

def points (u v : E) : Fin 5 → E := ![-v,0,v,u,u+v]

def sqDist (p : Fin 5 → E) : Matrix (Fin 5) (Fin 5) ℝ := fun i j => ‖p i - p j‖^2

theorem sqDist_eq (u v : E) :
    sqDist (points u v) = deltaMat (‖v‖^2) (‖u‖^2) (‖u+v‖^2) (‖u-v‖^2) (‖u+v+v‖^2) := by
  have htw : ‖v+v‖^2 = 4*‖v‖^2 := by
    rw [← two_smul ℝ v,norm_smul]
    norm_num
    ring
  ext i j
  fin_cases i <;> fin_cases j <;> simp [sqDist,points,deltaMat,norm_neg]
  all_goals
    first
    | (rw [← htw]; congr 2 <;> abel; done)
    | (congr 2 <;> abel; done)
    | (rw [← norm_neg (_ : E),← htw]; congr 2; abel)
    | (rw [← norm_neg (_ : E)]; congr 2; abel)


theorem points_injective (u v : E) (hv : v ≠ 0) (hu : ∀ r : ℝ, u ≠ r • v) :
    Function.Injective (points u v) := by
  intro i j hij
  fin_cases i <;> fin_cases j <;> simp [points] at hij ⊢
  all_goals
    first
    | exact hv hij
    | exact hv hij.symm
    | (have he : (2 : ℝ) • v = 0 := by
         rw [two_smul]
         calc v+v = -v+v := congrArg (fun x : E => x+v) hij.symm
              _ = 0 := neg_add_cancel v
       exact hv ((smul_eq_zero.mp he).resolve_left (by norm_num)))
    | (have he : (2 : ℝ) • v = 0 := by
         rw [two_smul]
         calc v+v = -v+v := congrArg (fun x : E => x+v) hij
              _ = 0 := neg_add_cancel v
       exact hv ((smul_eq_zero.mp he).resolve_left (by norm_num)))

    | (apply hu 0; simpa using hij)
    | (apply hu 0; simpa using hij.symm)
    | (apply hu 1; simpa using hij)
    | (apply hu 1; simpa using hij.symm)
    | (apply hu (-1); simpa using hij)
    | (apply hu (-1); simpa using hij.symm)
    | (apply hu (-1); rw [neg_smul,one_smul]; exact eq_neg_of_add_eq_zero_left hij)
    | (apply hu (-1); rw [neg_smul,one_smul]; exact eq_neg_of_add_eq_zero_left hij.symm)
    | (apply hu (-2); rw [show (-2 : ℝ) = -(1+1) by norm_num,neg_smul,add_smul,one_smul];
       calc u = u+v-v := by abel
            _ = -v-v := by rw [hij]
            _ = -(v+v) := by abel)


/-- Zero-sum coefficient form induced by squared distances. -/
theorem repeated_positive_witness (u v : E) (D : ℝ)
    (hD : 0 < D)
    (h0 : ‖u+v‖^2+‖u-v‖^2-2*‖u‖^2 = 2*(‖v‖^2+D))
    (h1 : ‖u+v+v‖^2+‖u‖^2-2*‖u+v‖^2 = 2*(‖v‖^2+D)) :
    ∃ d : ℝ, 0 < d ∧ d < 1 ∧
      (∀ a b : ℝ, a ≠ 0 ∨ b ≠ 0 →
        form (sqDist (points u v)) (combo d a b) (combo d a b) < 0) ∧
      (∀ w, AffineKernel d w ↔ ∃ a b, w = combo d a b) ∧
      (∀ i, NonExtreme d i ↔ i=1) := by
  obtain ⟨d,hd,hd1,hdF⟩ := delta_exists D (‖u‖^2) hD
  refine ⟨d,hd,hd1,?_,kernel_iff_combo d hd,precise_nonextreme d hd hd1⟩
  intro a b hab
  rw [sqDist_eq]
  exact negative_plane _ _ _ _ _ _ _ h0 h1 hD hd hd1 hdF a b hab


theorem positive_defect_distinct (u v : E) (D : ℝ) (hD : 0 < D)
    (h0 : ‖u+v‖^2+‖u-v‖^2-2*‖u‖^2 = 2*(‖v‖^2+D)) :
    Function.Injective (points u v) := by
  apply points_injective
  · intro hv
    subst v
    simp at h0
    linarith
  · intro r hr
    subst u
    have hp : r • v+v = (r+1) • v := by rw [add_smul,one_smul]
    have hm : r • v-v = (r-1) • v := by rw [sub_smul,one_smul]
    rw [hp,hm] at h0
    simp only [norm_smul,Real.norm_eq_abs,mul_pow,sq_abs] at h0
    ring_nf at h0
    linarith

theorem exact_pent_four_witness (u v : E) (D : ℝ)
    (hD : 0 < D)
    (h0 : ‖u+v‖^2+‖u-v‖^2-2*‖u‖^2 = 2*(‖v‖^2+D))
    (h1 : ‖u+v+v‖^2+‖u‖^2-2*‖u+v‖^2 = 2*(‖v‖^2+D)) :
    Function.Injective (points u v) ∧
    ∃ d : ℝ, 0 < d ∧ d < 1 ∧
      (∀ w, AffineKernel d w ↔ ∃ a b, w = combo d a b) ∧
      (∀ w, AffineKernel d w → w ≠ 0 → form (sqDist (points u v)) w w < 0) ∧
      (∀ i j k, i < j → j < k → det3 d i j k ≠ 0) ∧
      (∀ i, NonExtreme d i ↔ i=1) := by
  obtain ⟨d,hd,hd1,hn,hk,hEx⟩ := repeated_positive_witness u v D hD h0 h1
  refine ⟨positive_defect_distinct u v D hD h0,d,hd,hd1,hk,?_,projected_noncollinear_ordered d hd hd1,hEx⟩
  intro w hw hne
  obtain ⟨a,b,rfl⟩ := (hk w).mp hw
  apply hn
  by_contra! hh
  apply hne
  funext i
  simp [combo,hh.1,hh.2]

end Norm

end PentFour
#print axioms PentFour.form_z
#print axioms PentFour.form_xi
#print axioms PentFour.form_cross
#print axioms PentFour.combo_sum
#print axioms PentFour.combo_injective
#print axioms PentFour.form_combo
#print axioms PentFour.delta_exists
#print axioms PentFour.negative_plane
#print axioms PentFour.sole_negative_only_two
#print axioms PentFour.two_nonextreme
#print axioms PentFour.sqDist_eq
#print axioms PentFour.kernel_iff_combo
#print axioms PentFour.nonextreme_iff_sign
#print axioms PentFour.precise_nonextreme
#print axioms PentFour.points_injective
#print axioms PentFour.repeated_positive_witness
#print axioms PentFour.projected_noncollinear_ordered
#print axioms PentFour.positive_defect_distinct
#print axioms PentFour.exact_pent_four_witness
