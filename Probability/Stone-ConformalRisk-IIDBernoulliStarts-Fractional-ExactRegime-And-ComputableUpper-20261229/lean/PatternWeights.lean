import LatePatterns
import Transition
namespace Conformal
open Finset Set

variable {I:Type*} [DecidableEq I]

theorem one_late_pair_early_departed (d:ℝ) (a b:I→ℝ) (hd:0<d) (hd1:d<1)
    (ha:∀ i,0<a i) (hab:∀ i,a i<b i) (hb:∀ i,b i<1)
    (i l:I) (hil:i≠l) (hA:a i<a l) (hB:b i≤a l):
    holdout (sampleTwo d a b hd hd1 ha hab hb) {i,l} d=1:=by
  rw [one_late_pair d a b hd hd1 ha hab hb i l hil hA]
  change 1+(twoLayer d (a i) (b i) hd hd1 (ha i) (hab i) (hb i)).loss (a l)=1
  rw [two_after_second d (a i) (b i) hd hd1 (ha i) (hab i) (hb i) _ hB,add_zero]

theorem one_late_pair_early_survives (d:ℝ) (a b:I→ℝ) (hd:0<d) (hd1:d<1)
    (ha:∀ i,0<a i) (hab:∀ i,a i<b i) (hb:∀ i,b i<1)
    (i l:I) (hil:i≠l) (hA:a i<a l) (hB:a l<b i):
    holdout (sampleTwo d a b hd hd1 ha hab hb) {i,l} d=1+d:=by
  rw [one_late_pair d a b hd hd1 ha hab hb i l hil hA]
  exact congrArg (fun x:ℝ=>1+x) (two_middle d (a i) (b i) hd hd1 (ha i) (hab i) (hb i) _ hA.le hB)

theorem one_late_none_departed (d:ℝ) (a b:I→ℝ) (hd:0<d) (hd1:d<1)
    (ha:∀ i,0<a i) (hab:∀ i,a i<b i) (hb:∀ i,b i<1)
    (i j l:I) (hij:i≠j) (hil:i≠l) (hjl:j≠l)
    (hA1:a i<a l) (hA2:a j<a l) (hB1:a l<b i) (hB2:a l<b j)
    (hD1:b i≠b j) (hD2:b i≠b l) (hD3:b j≠b l):
    holdout (sampleTwo d a b hd hd1 ha hab hb) {i,j,l} d=2*d:=by
  apply two_layer_many d a b hd hd1 ha hab hb
  · simp [hij,hil,hjl]
  · intro u hu v hv
    simp at hu hv
    rcases hu with hu|hu|hu <;> rcases hv with hv|hv|hv <;> subst u <;> subst v <;> linarith [hab i,hab j,hab l]
  · intro u hu v hv he
    simp at hu hv
    rcases hu with hu|hu|hu <;> rcases hv with hv|hv|hv <;> subst u <;> subst v <;> simp_all

theorem one_late_pair_average (d b:ℝ):(1-b)*(1+d)+b*1=1+d-b*d:=by ring

theorem one_late_triple_average (d b:ℝ):
    (1-b)^2*(2*d)+2*b*(1-b)*(1+d)+b^2*1=2*d+2*b*(1-d)-b^2:=by ring

theorem type_count_n3 (p d b h22 h32 h33 r:ℝ):
    n3Mix p d b h22 h32 h33 r=
      binWeight 3 p 1+
      binWeight 3 p 2*((1-r)^2*(1+d)+2*r*(1-r)*((1-b)*(1+d)+b)+r^2*h22)+
      binWeight 3 p 3*((1-r)^3*(2*d)+3*r*(1-r)^2*((1-b)^2*(2*d)+2*b*(1-b)*(1+d)+b^2)+
        3*r^2*(1-r)*h32+r^3*h33):=by
  unfold n3Mix pairMix tripleMix
  ring

theorem n3_baseline_value (p d b h22 h32 h33:ℝ):
    n3Mix p d b h22 h32 h33 0=lowValue 3 (binWeight 3 p) d:=by
  unfold n3Mix pairMix tripleMix lowValue
  simp
  ring

theorem n3_strictly_beats_baseline (p d h22 h32 h33:ℝ) (hd:0<d) (hp:d<p):
    ∃ b r:ℝ,0<b ∧ b<1 ∧ 0<r ∧ r<1 ∧
      lowValue 3 (binWeight 3 p) d<n3Mix p d b h22 h32 h33 r:=by
  obtain ⟨b,r,hb,hb1,hr,hr1,h⟩:=n3_strictly_improvable p d h22 h32 h33 hd hp
  exact ⟨b,r,hb,hb1,hr,hr1,by rwa [n3_baseline_value] at h⟩

end Conformal

#print axioms Conformal.one_late_pair_early_departed
#print axioms Conformal.one_late_pair_early_survives
#print axioms Conformal.one_late_none_departed
#print axioms Conformal.one_late_pair_average
#print axioms Conformal.one_late_triple_average
#print axioms Conformal.type_count_n3
#print axioms Conformal.n3_baseline_value
#print axioms Conformal.n3_strictly_beats_baseline
