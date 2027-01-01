import ProductSurvival
import Conclusion
namespace AldousSemigroup
open scoped BigOperators Matrix.Norms.Operator
open NormedSpace MeasureTheory Set
variable {V : Type*} [Fintype V] [DecidableEq V]

theorem actual_tail_transfer (q : V→V→ℝ) (π : V→ℝ) (x y : V) (R b s : ℝ)
    (hq : ∀i j,0≤q i j) (hπ : ∀i,0<π i) (hπ1 : ∑i,π i=1)
    (hstat : AldousMeeting.stationary q π)
    (hR : ∀(f : V→ℝ) (i j : V),(f i-f j)^2≤R*AldousMeeting.energy (AldousMeeting.conductance q π) f)
    (hRp : 0<R) (hb : 0<b) (hs : 0≤s) :
    productSurvival q (b+s) x y≤(1+R/(2*b))*Real.exp (-(2/R)*s) := by
  apply AldousMeeting.ODE_meeting_tail_transfer q π (density q π x) (density q π y)
    (productSurvival q) (fun t=>productSurvival q t x y) x R b s hstat hπ hπ1 hR hRp hb hs
  · intro u hu i; exact density_nonneg q π x i u hq hπ hu
  · intro u hu i; exact density_nonneg q π y i u hq hπ hu
  · intro u hu; exact density_mean q π x u hq hπ hu
  · intro u hu; exact density_mean q π y u hq hπ hu
  · intro u hu i; exact density_forward_ODE q π x i u hπ hstat
  · intro u hu i; exact density_forward_ODE q π y i u hπ hstat
  · intro u hu i; exact productSurvival_diagonal q u i
  · exact productSurvival_initial q
  · intro u hu i j; exact productSurvival_ODE q u i j
  · exact productSurvival_weighted_markov q π hq hπ b s hb.le hs x y

theorem exact_semigroup_tail (q : V→V→ℝ) (π : V→ℝ) (x y : V) (R t : ℝ)
    (hq : ∀i j,0≤q i j) (hπ : ∀i,0<π i) (hπ1 : ∑i,π i=1)
    (hstat : AldousMeeting.stationary q π)
    (hR : ∀(f : V→ℝ) (i j : V),(f i-f j)^2≤R*AldousMeeting.energy (AldousMeeting.conductance q π) f)
    (hRp : 0<R) (ht : R/4≤t) :
    productSurvival q t x y≤min 1 (3*Real.exp (-(2/R)*(t-R/4))) := by
  have H:=actual_tail_transfer q π x y R (R/4) (t-R/4) hq hπ hπ1 hstat hR hRp
    (by positivity) (by linarith)
  have he : R/4+(t-R/4)=t := by ring
  have hB : 1+R/(2*(R/4))=3 := by field_simp [hRp.ne']; norm_num
  rw [he,hB] at H
  exact le_min (productSurvival_le_one q hq t (le_trans (by positivity) ht) x y) H

theorem survival_integrable_of_bound (q : V→V→ℝ) (x y : V) (R : ℝ)
    (hq : ∀i j,0≤q i j) (hRp : 0<R)
    (htail : ∀t≥R/4,productSurvival q t x y≤3*Real.exp (-(2/R)*(t-R/4))) :
    IntegrableOn (fun t=>productSurvival q t x y) (Ioi 0) := by
  let T:=R/4+(R/2)*Real.log 3
  have hT : 0≤T := by
    unfold T
    exact add_nonneg (by positivity) (mul_nonneg (by positivity) (Real.log_nonneg (by norm_num)))
  have hT' : R/4≤T := by
    unfold T
    have H:=mul_nonneg (show 0≤R/2 by positivity) (Real.log_nonneg (show (1:ℝ)≤3 by norm_num))
    linarith
  have hc : Continuous (fun t=>productSurvival q t x y) := continuous_iff_continuousAt.mpr
    (fun t=>(productSurvival_ODE q t x y).continuousAt)
  have hfinite : IntegrableOn (fun t=>productSurvival q t x y) (Ioc 0 T) :=
    (hc.intervalIntegrable 0 T).1
  have hfar : IntegrableOn (fun t=>productSurvival q t x y) (Ioi T) := by
    apply (AldousMeeting.shifted_exp_integrable (2/R) T (by positivity)).mono'
      (hc.aestronglyMeasurable)
    apply (ae_restrict_iff' measurableSet_Ioi).mpr
    filter_upwards [] with t ht
    have ht0 : 0≤t := hT.trans ht.le
    rw [Real.norm_of_nonneg (productSurvival_nonneg q hq t ht0 x y)]
    have H:=htail t (hT'.trans ht.le)
    rw [AldousMeeting.burnin_exponential_identity R t hRp] at H
    exact H
  rw [←Ioc_union_Ioi_eq_Ioi hT,integrableOn_union]
  exact ⟨hfinite,hfar⟩

theorem exact_semigroup_mean (q : V→V→ℝ) (π : V→ℝ) (x y : V) (R : ℝ)
    (hq : ∀i j,0≤q i j) (hπ : ∀i,0<π i) (hπ1 : ∑i,π i=1)
    (hstat : AldousMeeting.stationary q π)
    (hR : ∀(f : V→ℝ) (i j : V),(f i-f j)^2≤R*AldousMeeting.energy (AldousMeeting.conductance q π) f)
    (hRp : 0<R) :
    (∫ t in Ioi 0,productSurvival q t x y)≤(3/4+Real.log 3/2)*R := by
  have htail (t : ℝ) (ht : R/4≤t) :
      productSurvival q t x y≤3*Real.exp (-(2/R)*(t-R/4)) :=
    (exact_semigroup_tail q π x y R t hq hπ hπ1 hstat hR hRp ht).trans (min_le_right _ _)
  exact AldousMeeting.exact_tail_integral_bound _ R hRp (survival_integrable_of_bound q x y R hq hRp htail)
    (fun t ht=>productSurvival_le_one q hq t ht x y) htail

theorem NH_semigroup_mean (q : V→V→ℝ) (π : V→ℝ) (h : V→V→ℝ) (G : V→V→V→ℝ)
    (H : ℝ) (x y : V) (hN : 2≤Fintype.card V) (hHp : 0<H)
    (hq : ∀i j,0≤q i j) (hπ : ∀i,0<π i) (hπ1 : ∑i,π i=1)
    (hstat : AldousMeeting.stationary q π) (hdiag : ∀i,h i i=0)
    (hh : ∀a b,a≠b→AldousMeeting.gen q (fun i=>h i b) a= -1)
    (hG : ∀x y,G x y y=0) (hn : ∀x y i,0≤G x y i)
    (hdiv : ∀x y i,AldousMeeting.divFlow (AldousMeeting.passage q (G x y)) i=AldousMeeting.source x y i)
    (hH : ∀x y,h x y≤H) :
    (∫ t in Ioi 0,productSurvival q t x y)≤(3/2+Real.log 3)*((Fintype.card V-1:ℕ):ℝ)*H := by
  let R := 2*((Fintype.card V-1:ℕ):ℝ)*H
  have hRp : 0<R := by
    unfold R
    have HN : 0<Fintype.card V-1 := by omega
    positivity
  have hR:=AldousMeeting.all_pair_resistance q π h G H hstat hπ1 hπ hdiag hq hh hG hn hdiv hH
  calc
    _ ≤ (3/4+Real.log 3/2)*R := exact_semigroup_mean q π x y R hq hπ hπ1 hstat hR hRp
    _ = _ := by unfold R; ring

end AldousSemigroup

#print axioms AldousSemigroup.actual_tail_transfer
#print axioms AldousSemigroup.exact_semigroup_tail
#print axioms AldousSemigroup.survival_integrable_of_bound
#print axioms AldousSemigroup.exact_semigroup_mean
#print axioms AldousSemigroup.NH_semigroup_mean
