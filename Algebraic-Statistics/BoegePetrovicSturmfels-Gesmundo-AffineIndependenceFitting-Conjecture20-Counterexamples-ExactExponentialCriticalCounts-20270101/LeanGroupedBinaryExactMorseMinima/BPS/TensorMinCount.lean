import BPS.GroupMinCount
import BPS.HessTensor
open scoped BigOperators
open Filter Topology
namespace BPS
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

theorem distObj_order_iff (t : ℝ) (p r : Directions ι) :
    distObj t p≤distObj t r ↔ obj t p≤obj t r := by
  have hp := actual_distance_affine t p.1 p.2.1 p.2.2
  have hr := actual_distance_affine t r.1 r.2.1 r.2.2
  have hn : 0<(8:ℝ)^Fintype.card ι := by positivity
  unfold distObj obj
  constructor
  · intro h
    have H := mul_le_mul_of_nonneg_left h hn.le
    nlinarith
  · intro h
    by_contra! H
    have H' := mul_lt_mul_of_pos_left H hn
    nlinarith

theorem distObj_local_min_iff (t : ℝ) (p : Directions ι) :
    IsLocalMin (distObj t) p ↔ IsLocalMin (obj t) p := by
  constructor
  · intro h
    filter_upwards [h] with r hr
    exact (distObj_order_iff t p r).1 hr
  · intro h
    filter_upwards [h] with r hr
    exact (distObj_order_iff t p r).2 hr

theorem distObj_global_min_iff (t : ℝ) (p : Directions ι) :
    (∀r : Directions ι,distObj t p≤distObj t r) ↔ (∀r : Directions ι,obj t p≤obj t r) := by
  simp only [distObj_order_iff]

theorem actual_tensor_local_global_min_iff {t : ℝ} (ht : 1/2<t) (ht2 : t<2/3)
    (p : Directions ι) :
    IsLocalMin (distObj t) p ↔ ∀r : Directions ι,distObj t p≤distObj t r := by
  rw [distObj_local_min_iff,distObj_global_min_iff]
  exact exact_all_group_local_minima ht ht2 p

theorem actual_tensor_minimum_count (t : ℝ) (ht : 1/2<t) (ht2 : t<2/3) :
    Nat.card {p : Directions ι // IsLocalMin (distObj t) p}=2^(Fintype.card ι) := by
  let e : {p : Directions ι // IsLocalMin (distObj t) p} ≃ {p : Directions ι // IsLocalMin (obj t) p} :=
     Equiv.subtypeEquivRight (distObj_local_min_iff t)
  rw [Nat.card_congr e,exact_local_minimum_count t ht ht2]

theorem actual_tensor_strict_minimum {t : ℝ} (ht : 1/2<t) (ht2 : t<2/3)
    (p : Directions ι) (hp : IsLocalMin (distObj t) p) (r : Directions ι)
    (hr : r≠p) (hsgn : signs r.1=signs p.1) : distObj t p<distObj t r := by
  have h := strict_minimum_in_sign_sector ht ht2 p ((distObj_local_min_iff _ _).1 hp) r hr hsgn
  exact not_le.mp (fun H=>(not_le_of_gt h) ((distObj_order_iff t r p).1 H))

def MinimumTensors (t : ℝ) := {Q : (ι→Cell)→ℝ //
    ∃ p : Directions ι,IsLocalMin (distObj t) p ∧ ∀c,Q c=tensorFit p.1 p.2.1 p.2.2 c}

noncomputable def minimumTensorEquiv (t : ℝ) :
    {p : Directions ι // IsLocalMin (distObj t) p} ≃ MinimumTensors (ι:=ι) t := by
  classical
  refine Equiv.ofBijective (fun p=>⟨tensorFit p.1.1 p.1.2.1 p.1.2.2,⟨p.1,p.2,fun _=>rfl⟩⟩) ⟨?_,?_⟩
  · intro a b h
    have H : ∀c,tensorFit a.1.1 a.1.2.1 a.1.2.2 c=tensorFit b.1.1 b.1.2.1 b.1.2.2 c :=
      fun c=>congrFun (congrArg Subtype.val h) c
    have hinj := tensorFit_injective H
    exact Subtype.ext (Prod.ext hinj.1 (Prod.ext hinj.2.1 hinj.2.2))
  · intro Q
    obtain ⟨p,hp,he⟩ := Q.2
    exact ⟨⟨p,hp⟩,Subtype.ext (funext (fun c=>(he c).symm))⟩

theorem actual_distinct_minimum_tensor_count (t : ℝ) (ht : 1/2<t) (ht2 : t<2/3) :
    Nat.card (MinimumTensors (ι:=ι) t)=2^(Fintype.card ι) := by
  rw [←Nat.card_congr (minimumTensorEquiv (ι:=ι) t),actual_tensor_minimum_count t ht ht2]

end BPS

#print axioms BPS.distObj_order_iff
#print axioms BPS.distObj_local_min_iff
#print axioms BPS.distObj_global_min_iff
#print axioms BPS.actual_tensor_local_global_min_iff
#print axioms BPS.actual_tensor_minimum_count
#print axioms BPS.actual_tensor_strict_minimum
#print axioms BPS.actual_distinct_minimum_tensor_count
