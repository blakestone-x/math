import Attainment
namespace Conformal
open Finset Set
open scoped BigOperators
variable {I:Type*} [DecidableEq I]

theorem singleton_to_pair_total (L:I→LossPath) (i j:I) (hij:i≠j) (t:ℝ):
    total L {i,j} t=(L i).loss t+(L j).loss t:=by simp [total,hij]

theorem triple_holdout_formula (L:I→LossPath) (i j l:I) (hij:i≠j) (hil:i≠l) (hjl:j≠l) (d:ℝ):
    holdout L {i,j,l} d=
      (L i).loss (threshold L {j,l} d)+(L j).loss (threshold L {i,l} d)+
        (L l).loss (threshold L {i,j} d):=by
  have he1:({i,j,l}:Finset I).erase j={i,l}:=by ext x; simp; aesop
  have he2:({i,j,l}:Finset I).erase l={i,j}:=by ext x; simp; aesop
  have he0:({i,j,l}:Finset I).erase i={j,l}:=by ext x; simp; aesop
  unfold holdout
  simp [hij,hil,hjl,he0,he1,he2]
  ring

theorem pair_earliest_end (d:ℝ) (a b:I→ℝ) (hd:0<d) (hd1:d<1)
    (ha:∀ i,0<a i) (hab:∀ i,a i<b i) (hb:∀ i,b i<1)
    (i j:I) (hij:i≠j) (hbOrder:b i<b j) (hA:a j<b i):
    threshold (sampleTwo d a b hd hd1 ha hab hb) {i,j} d=b i:=by
  let L:=sampleTwo d a b hd hd1 ha hab hb
  have ht:b i∈Set.Icc (0:ℝ) 1:=⟨by linarith [ha i,hab i],(hb i).le⟩
  have h1:(L i).loss (b i)=0:=two_after_second d (a i) (b i) hd hd1 (ha i) (hab i) (hb i) _ le_rfl
  have h2:(L j).loss (b i)=d:=two_middle d (a j) (b j) hd hd1 (ha j) (hab j) (hb j) _ hA.le hbOrder
  have hle:threshold L {i,j} d≤b i:=by
    apply threshold_le L {i,j} d _ ht
    rw [singleton_to_pair_total L i j hij,h1,h2,zero_add]
  have hge:b i≤threshold L {i,j} d:=by
    by_contra h
    have hlt:threshold L {i,j} d<b i:=by linarith
    have hu:=threshold_value L {i,j} d hd.le
    rw [singleton_to_pair_total L i j hij] at hu
    have h1':d≤(L i).loss (threshold L {i,j} d):=two_before_second_lower d (a i) (b i) hd hd1 (ha i) (hab i) (hb i) _ hlt
    have h2':d≤(L j).loss (threshold L {i,j} d):=two_before_second_lower d (a j) (b j) hd hd1 (ha j) (hab j) (hb j) _ (hlt.trans hbOrder)
    linarith
  exact le_antisymm hle hge

theorem pair_threshold_after_late_start (d:ℝ) (a b:I→ℝ) (hd:0<d) (hd1:d<1)
    (ha:∀ i,0<a i) (hab:∀ i,a i<b i) (hb:∀ i,b i<1)
    (i l:I) (hil:i≠l):
    a l≤threshold (sampleTwo d a b hd hd1 ha hab hb) {i,l} d:=by
  let L:=sampleTwo d a b hd hd1 ha hab hb
  by_contra h
  have hlt:threshold L {i,l} d<a l:=by linarith
  have h1:(L l).loss (threshold L {i,l} d)=1:=two_before_first d (a l) (b l) hd hd1 (ha l) (hab l) (hb l) _ hlt
  have h2:0≤(L i).loss (threshold L {i,l} d):=((L i).bounds _ (threshold_bounds L {i,l} d hd.le)).1
  have hu:=threshold_value L {i,l} d hd.le
  rw [singleton_to_pair_total L i l hil,h1] at hu
  linarith

theorem pair_threshold_at_late_start (d:ℝ) (a b:I→ℝ) (hd:0<d) (hd1:d<1)
    (ha:∀ i,0<a i) (hab:∀ i,a i<b i) (hb:∀ i,b i<1)
    (i l:I) (hil:i≠l) (hB:b i≤a l):
    threshold (sampleTwo d a b hd hd1 ha hab hb) {i,l} d=a l:=by
  let L:=sampleTwo d a b hd hd1 ha hab hb
  apply le_antisymm _ (pair_threshold_after_late_start d a b hd hd1 ha hab hb i l hil)
  apply threshold_le L {i,l} d _ ⟨(ha l).le,by linarith [hab l,hb l]⟩
  rw [singleton_to_pair_total]
  · have h1:(L i).loss (a l)=0:=two_after_second d (a i) (b i) hd hd1 (ha i) (hab i) (hb i) _ hB
    have h2:(L l).loss (a l)=d:=two_middle d (a l) (b l) hd hd1 (ha l) (hab l) (hb l) _ le_rfl (hab l)
    rw [h1,h2,zero_add]
  · exact hil

theorem one_late_early_end (d:ℝ) (a b:I→ℝ) (hd:0<d) (hd1:d<1)
    (ha:∀ i,0<a i) (hab:∀ i,a i<b i) (hb:∀ i,b i<1)
    (i j l:I) (hij:i≠j) (hil:i≠l) (hjl:j≠l)
    (hB:b i<b j) (hA:a j<b i) (hEarly:b i<a l):
    holdout (sampleTwo d a b hd hd1 ha hab hb) {i,j,l} d=
      1+(sampleTwo d a b hd hd1 ha hab hb j).loss (a l):=by
  let L:=sampleTwo d a b hd hd1 ha hab hb
  have ht1:threshold L {j,l} d≥a l:=pair_threshold_after_late_start d a b hd hd1 ha hab hb j l hjl
  have ht2:threshold L {i,l} d=a l:=pair_threshold_at_late_start d a b hd hd1 ha hab hb i l hil hEarly.le
  have ht3:threshold L {i,j} d=b i:=pair_earliest_end d a b hd hd1 ha hab hb i j hij hB hA
  have hi:(L i).loss (threshold L {j,l} d)=0:=two_after_second d (a i) (b i) hd hd1 (ha i) (hab i) (hb i) _ (hEarly.le.trans ht1)
  have hl:(L l).loss (b i)=1:=two_before_first d (a l) (b l) hd hd1 (ha l) (hab l) (hb l) _ hEarly
  change holdout L {i,j,l} d=1+(L j).loss (a l)
  rw [triple_holdout_formula L i j l hij hil hjl d,hi,ht2,ht3,hl]
  ring

theorem one_late_one_departed (d:ℝ) (a b:I→ℝ) (hd:0<d) (hd1:d<1)
    (ha:∀ i,0<a i) (hab:∀ i,a i<b i) (hb:∀ i,b i<1)
    (i j l:I) (hij:i≠j) (hil:i≠l) (hjl:j≠l)
    (hA:a j<b i) (hEarly:b i<a l) (hLate:a l<b j):
    holdout (sampleTwo d a b hd hd1 ha hab hb) {i,j,l} d=1+d:=by
  rw [one_late_early_end d a b hd hd1 ha hab hb i j l hij hil hjl (hEarly.trans hLate) hA hEarly]
  exact congrArg (fun x:ℝ=>1+x) (two_middle d (a j) (b j) hd hd1 (ha j) (hab j) (hb j) _ (hA.le.trans hEarly.le) hLate)

theorem one_late_both_departed (d:ℝ) (a b:I→ℝ) (hd:0<d) (hd1:d<1)
    (ha:∀ i,0<a i) (hab:∀ i,a i<b i) (hb:∀ i,b i<1)
    (i j l:I) (hij:i≠j) (hil:i≠l) (hjl:j≠l)
    (hB:b i<b j) (hA:a j<b i) (hEarly:b j<a l):
    holdout (sampleTwo d a b hd hd1 ha hab hb) {i,j,l} d=1:=by
  rw [one_late_early_end d a b hd hd1 ha hab hb i j l hij hil hjl hB hA (hB.trans hEarly)]
  change 1+(twoLayer d (a j) (b j) hd hd1 (ha j) (hab j) (hb j)).loss (a l)=1
  rw [two_after_second d (a j) (b j) hd hd1 (ha j) (hab j) (hb j) _ hEarly.le,add_zero]

theorem one_late_pair (d:ℝ) (a b:I→ℝ) (hd:0<d) (hd1:d<1)
    (ha:∀ i,0<a i) (hab:∀ i,a i<b i) (hb:∀ i,b i<1)
    (i l:I) (hil:i≠l) (hA:a i<a l):
    holdout (sampleTwo d a b hd hd1 ha hab hb) {i,l} d=
      1+(sampleTwo d a b hd hd1 ha hab hb i).loss (a l):=by
  rw [pair_holdout _ i l hil,single_two_threshold d a b hd hd1 ha hab hb i,
    single_two_threshold d a b hd hd1 ha hab hb l]
  have h1:(sampleTwo d a b hd hd1 ha hab hb l).loss (a i)=1:=
    two_before_first d (a l) (b l) hd hd1 (ha l) (hab l) (hb l) _ hA
  rw [h1,add_comm]

end Conformal

#print axioms Conformal.singleton_to_pair_total
#print axioms Conformal.triple_holdout_formula
#print axioms Conformal.pair_earliest_end
#print axioms Conformal.pair_threshold_after_late_start
#print axioms Conformal.pair_threshold_at_late_start
#print axioms Conformal.one_late_early_end
#print axioms Conformal.one_late_one_departed
#print axioms Conformal.one_late_both_departed
#print axioms Conformal.one_late_pair
