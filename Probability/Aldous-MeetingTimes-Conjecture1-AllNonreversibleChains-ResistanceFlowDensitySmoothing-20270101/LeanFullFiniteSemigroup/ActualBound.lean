import IrreducibleBound
import SingleSurvival
namespace AldousSemigroup
open scoped BigOperators
open MeasureTheory Set
variable {V : Type*} [Fintype V] [DecidableEq V]

theorem actual_integral_meeting_bound (q : V→V→ℝ) (π : V→ℝ)
    (hq : ∀i j,0≤q i j) (hc : irreducible q) (hπ : ∀i,0<π i) (hπ1 : ∑i,π i=1)
    (hstat : AldousMeeting.stationary q π) (hN : 2≤Fintype.card V) :
    ∃ H : ℝ,0<H ∧
      (∀x y,IntegrableOn (fun t=>singleSurvival q y t x) (Ioi 0)) ∧
      (∀x y,(∫ t in Ioi 0,singleSurvival q y t x)≤H) ∧
      (∃x y,(∫ t in Ioi 0,singleSurvival q y t x)=H) ∧
      (∀x y,IntegrableOn (fun t=>productSurvival q t x y) (Ioi 0)) ∧
      (∀x y,(∫ t in Ioi 0,productSurvival q t x y)≤
        (3/2+Real.log 3)*((Fintype.card V-1:ℕ):ℝ)*H) := by
  obtain ⟨H,hHp,hH,⟨a,b,hab⟩,hM⟩:=exact_maximal_hitting_bound q π hq hc hπ hπ1 hstat hN
  refine ⟨H,hHp,fun x y=>(single_hitting_integral q hq hc x y).1,?_,⟨a,b,?_⟩,?_,hM⟩
  · intro x y
    rw [(single_hitting_integral q hq hc x y).2.2]
    exact hH x y
  · rw [(single_hitting_integral q hq hc a b).2.2]
    exact hab
  · intro x y
    let R:=2*((Fintype.card V-1:ℕ):ℝ)*H
    have hRp : 0<R := by
      unfold R
      have HN : 0<Fintype.card V-1 := by omega
      positivity
    have hR:=AldousMeeting.all_pair_resistance q π (hittingMean q hq hc) (green q hq hc) H hstat hπ1 hπ
      (hitting_diag q hq hc) hq (hitting_offtarget q hq hc) (green_target_zero q hq hc)
      (green_nonneg q hq hc) (green_divergence q hq hc) hH
    exact survival_integrable_of_bound q x y R hq hRp (fun t ht=>
      (exact_semigroup_tail q π x y R t hq hπ hπ1 hstat hR hRp ht).trans (min_le_right _ _))

end AldousSemigroup

#print axioms AldousSemigroup.actual_integral_meeting_bound
