import Lens
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
namespace SpindleLens
open scoped BigOperators InnerProductSpace
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

theorem balanced_contact_radius (P:Finset E) (c:E→ℝ) (a b:ℝ) (x:E)
    (ha:0<a) (hb:0<b) (hc:a^2+b^2=1)
    (hunit:∀p∈P,‖p‖=1) (hn:∀p∈P,0≤c p) (hs:∑p∈P,c p=1)
    (hbal:∑p∈P,c p•p=0) (hx:∀p∈P,‖x-a•p‖≤1) :
    ‖x‖≤b := by
  have Hinner:∑p∈P,c p*⟪x, p⟫_ℝ=0 := by
    have H:=congrArg (fun v:E=>⟪x, v⟫_ℝ) hbal
    simpa only [inner_sum,real_inner_smul_right,inner_zero_right] using H
  have he (p:E) (hp:p∈P):‖x-a•p‖^2=‖x‖^2-2*a*⟪x, p⟫_ℝ+a^2 := by
    rw [norm_sub_sq_real,real_inner_smul_right,norm_smul,Real.norm_eq_abs,abs_of_pos ha,hunit p hp,mul_one]
    ring
  have hsum : (∑p∈P,c p*‖x-a•p‖^2)=‖x‖^2+a^2 := by
    calc
      _ = ∑p∈P,(c p*‖x‖^2-2*a*(c p*⟪x,p⟫_ℝ)+c p*a^2) := by
        apply Finset.sum_congr rfl
        intro p hp; rw [he p hp]; ring
      _ = _ := by
        rw [Finset.sum_add_distrib,Finset.sum_sub_distrib,←Finset.sum_mul,←Finset.mul_sum,←Finset.sum_mul,hs,Hinner]
        ring
  have hbound : (∑p∈P,c p*‖x-a•p‖^2)≤1 := by
    calc
      _ ≤ ∑p∈P,c p := by
        apply Finset.sum_le_sum
        intro p hp
        have h:=hx p hp
        have hN:=norm_nonneg (x-a•p)
        have hsq:‖x-a•p‖^2≤1 := by nlinarith [mul_nonneg hN (sub_nonneg.mpr h)]
        exact (mul_le_mul_of_nonneg_left hsq (hn p hp)).trans_eq (mul_one _)
      _ = 1 := hs
  rw [hsum] at hbound
  exact le_of_sq_le_sq (by linarith) hb.le

theorem balanced_contact_cap (P:Finset E) (c:E→ℝ) (a b:ℝ) (u:E)
    (ha:0<a) (hb:0<b) (hc:a^2+b^2=1)
    (hu:‖u‖=1) (hunit:∀p∈P,‖p‖=1) (hn:∀p∈P,0≤c p) (hs:∑p∈P,c p=1)
    (hbal:∑p∈P,c p•p=0) :
    ∃p∈P,∃z:ℝ,0≤z ∧ z≤1 ∧ ⟪u,p⟫_ℝ= -z ∧
      (∀q∈P,-⟪u,q⟫_ℝ≤z) ∧
      (∀x:E,(∀q∈P,‖x-a•q‖≤1)→⟪u,x⟫_ℝ≤lensValue a b z) := by
  have hP:P.Nonempty := by
    by_contra h
    rw [Finset.not_nonempty_iff_eq_empty.mp h,Finset.sum_empty] at hs
    norm_num at hs
  obtain ⟨p,hp,hmax⟩:=Finset.exists_max_image P (fun p=> -⟪u,p⟫_ℝ) hP
  let z:= -⟪u,p⟫_ℝ
  have hz1:z≤1 := by
    have H:=neg_one_le_real_inner_of_norm_eq_one hu (hunit p hp)
    linarith
  have Hinner:∑p∈P,c p*⟪u,p⟫_ℝ=0 := by
    have H:=congrArg (fun v:E=>⟪u,v⟫_ℝ) hbal
    simpa only [inner_sum,real_inner_smul_right,inner_zero_right] using H
  have hz:0≤z := by
    have H: (∑q∈P,c q*(-⟪u,q⟫_ℝ))≤∑q∈P,c q*z :=
      Finset.sum_le_sum (fun q hq=>mul_le_mul_of_nonneg_left (hmax q hq) (hn q hq))
    simp_rw [mul_neg] at H
    rw [Finset.sum_neg_distrib,Hinner,←Finset.sum_mul,hs,one_mul,neg_zero] at H
    exact H
  have hup:⟪u,p⟫_ℝ= -z := by simp [z]
  refine ⟨p,hp,z,hz,hz1,hup,hmax,?_⟩
  intro x hx
  have hxB:=balanced_contact_radius P c a b x ha hb hc hunit hn hs hbal hx
  exact (exact_lens_support a b z p u ha hb hc (hunit p hp) hu hup hz).2.1 x hxB (hx p hp)

end SpindleLens

#print axioms SpindleLens.balanced_contact_radius
#print axioms SpindleLens.balanced_contact_cap
