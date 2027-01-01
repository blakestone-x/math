import Tail
import Integral
namespace AldousMeeting
open scoped BigOperators
open MeasureTheory Set
variable {V : Type*} [Fintype V] [DecidableEq V]

theorem exact_tail_and_mean_from_equations (q : V→V→ℝ) (π : V→ℝ)
    (g₁ g₂ : ℝ→V→ℝ) (surv : ℝ→V→V→ℝ) (tail : ℝ→ℝ) (x : V) (R : ℝ)
    (hstat : stationary q π) (hπ : ∀i,0<π i) (hπ1 : ∑ i,π i=1)
    (hR : ∀ (f : V→ℝ) (i j : V),(f i-f j)^2≤R*energy (conductance q π) f)
    (hRp : 0<R)
    (hg₁ : ∀u≥0,∀i,0≤g₁ u i) (hg₂ : ∀u≥0,∀i,0≤g₂ u i)
    (hm₁ : ∀u≥0,mean π (g₁ u)=1) (hm₂ : ∀u≥0,mean π (g₂ u)=1)
    (hd₁ : ∀u≥0,∀i,HasDerivAt (fun v=>g₁ v i) (gen (adjointRates q π) (g₁ u) i) u)
    (hd₂ : ∀u≥0,∀i,HasDerivAt (fun v=>g₂ v i) (gen (adjointRates q π) (g₂ u) i) u)
    (hdiag : ∀u≥0,∀i,surv u i i=0)
    (hinit : ∀i j,surv 0 i j=if i=j then 0 else 1)
    (hds : ∀u≥0,∀i j,HasDerivAt (fun v=>surv v i j) (killedGenerator q (surv u) i j) u)
    (hMarkov : ∀b>0,∀s≥0,tail (b+s)≤pairExpectation π (g₁ b) (g₂ b) (surv s))
    (hprob : ∀t≥0,tail t≤1) (hI : IntegrableOn tail (Ioi 0)) :
    (∀t≥R/4,tail t≤min 1 (3*Real.exp (-(2/R)*(t-R/4)))) ∧
    (∫ t in Ioi 0,tail t)≤(3/4+Real.log 3/2)*R := by
  have hTail (t : ℝ) (ht : R/4≤t) : tail t≤3*Real.exp (-(2/R)*(t-R/4)) := by
    have H:=ODE_meeting_tail_transfer q π g₁ g₂ surv tail x R (R/4) (t-R/4) hstat hπ hπ1 hR hRp
      (by positivity) (by linarith) hg₁ hg₂ hm₁ hm₂ hd₁ hd₂ hdiag hinit hds
      (hMarkov _ (by positivity) _ (by linarith))
    have he : R/4+(t-R/4)=t := by ring
    have hB : 1+R/(2*(R/4))=3 := by field_simp [hRp.ne']; norm_num
    rwa [he,hB] at H
  refine ⟨?_,exact_tail_integral_bound tail R hRp hI hprob hTail⟩
  intro t ht
  exact le_min (hprob t (le_trans (by positivity) ht)) (hTail t ht)

theorem NH_mean_bound_from_equations (q : V→V→ℝ) (π : V→ℝ) (h : V→V→ℝ)
    (G : V→V→V→ℝ) (H : ℝ) (g₁ g₂ : ℝ→V→ℝ) (surv : ℝ→V→V→ℝ)
    (tail : ℝ→ℝ) (x : V)
    (hN : 2≤Fintype.card V) (hHpos : 0<H)
    (hstat : stationary q π) (hπ : ∀i,0<π i) (hπ1 : ∑ i,π i=1)
    (hdiag : ∀i,h i i=0) (hq : ∀ i j,0≤q i j)
    (hh : ∀ a b,a≠b → gen q (fun i=>h i b) a= -1)
    (hG : ∀x y,G x y y=0) (hn : ∀x y i,0≤G x y i)
    (hdiv : ∀ x y i,divFlow (passage q (G x y)) i=source x y i)
    (hH : ∀x y,h x y≤H)
    (hg₁ : ∀u≥0,∀i,0≤g₁ u i) (hg₂ : ∀u≥0,∀i,0≤g₂ u i)
    (hm₁ : ∀u≥0,mean π (g₁ u)=1) (hm₂ : ∀u≥0,mean π (g₂ u)=1)
    (hd₁ : ∀u≥0,∀i,HasDerivAt (fun v=>g₁ v i) (gen (adjointRates q π) (g₁ u) i) u)
    (hd₂ : ∀u≥0,∀i,HasDerivAt (fun v=>g₂ v i) (gen (adjointRates q π) (g₂ u) i) u)
    (hdiagS : ∀u≥0,∀i,surv u i i=0)
    (hinit : ∀i j,surv 0 i j=if i=j then 0 else 1)
    (hds : ∀u≥0,∀i j,HasDerivAt (fun v=>surv v i j) (killedGenerator q (surv u) i j) u)
    (hMarkov : ∀b>0,∀s≥0,tail (b+s)≤pairExpectation π (g₁ b) (g₂ b) (surv s))
    (hprob : ∀t≥0,tail t≤1) (hI : IntegrableOn tail (Ioi 0)) :
    (∫ t in Ioi 0,tail t)≤(3/2+Real.log 3)*((Fintype.card V-1:ℕ):ℝ)*H := by
  let R:=2*((Fintype.card V-1:ℕ):ℝ)*H
  have hRp : 0<R := by
    unfold R
    have hN' : 0<Fintype.card V-1 := by omega
    positivity
  have hR := all_pair_resistance q π h G H hstat hπ1 hπ hdiag hq hh hG hn hdiv hH
  have hf:=exact_tail_and_mean_from_equations q π g₁ g₂ surv tail x R hstat hπ hπ1 hR hRp
    hg₁ hg₂ hm₁ hm₂ hd₁ hd₂ hdiagS hinit hds hMarkov hprob hI
  calc
    _ ≤ (3/4+Real.log 3/2)*R := hf.2
    _ = _ := by unfold R; ring

end AldousMeeting

#print axioms AldousMeeting.exact_tail_and_mean_from_equations
#print axioms AldousMeeting.NH_mean_bound_from_equations
