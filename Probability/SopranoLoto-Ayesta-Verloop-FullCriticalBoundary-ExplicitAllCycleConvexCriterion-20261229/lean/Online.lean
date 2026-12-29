import Grouped
namespace CycleReplay
open Finset
open scoped BigOperators
variable {V : Type*} [DecidableEq V] [Fintype V]

structure OnlineState (V : Type*) where
  base : State V
  ledger : List (V×ℤ)
  actual : List ℤ

def onlineInit (x : V) : OnlineState V := ⟨init x,[],[]⟩

def onlineAction (S : OnlineState V) (dummy : V → ℤ) (x : V) :=
  Select (dummy x) (collect x S.ledger) (S.base.history.count x)

def onlineStep (S : OnlineState V) (dummy : V → ℤ) (x y : V) (new : List (V×ℤ)) :
    OnlineState V :=
  ⟨step S.base x y,S.ledger++new,S.actual++[onlineAction S dummy x]⟩

def OnlineInv (S : OnlineState V) (dummy : V → ℤ) (x : V) : Prop :=
  Inv S.base x ∧ S.ledger.map Prod.fst=S.base.released ∧
    S.actual.sum=∑ g : V, (ReplayActions (dummy g) (collect g S.ledger) (S.base.history.count g)).sum

theorem online_init_invariant (dummy : V → ℤ) (x : V) : OnlineInv (onlineInit x) dummy x := by
  simp [OnlineInv,onlineInit,init,Inv,ReplayActions,collect]

theorem replay_prefix_stable (dummy : ℤ) (rec extra : List ℤ) (v : ℕ)
    (hr : v≤rec.length+1) : ReplayActions dummy (rec++extra) v=ReplayActions dummy rec v := by
  unfold ReplayActions
  rw [List.take_append_of_le_length (by omega : v-2≤rec.length)]

theorem online_step_invariant {S : OnlineState V} {dummy : V → ℤ} {x y : V} {new : List (V×ℤ)}
    (h : OnlineInv S dummy x) (hnew : new.map Prod.fst=(advance S.base.stack y).2) :
    OnlineInv (onlineStep S dummy x y new) dummy y := by
  refine ⟨step_inv h.1,?_,?_⟩
  · simp only [onlineStep,step,List.map_append,h.2.1,hnew]
  · have hr : ∀ g, (collect g S.ledger).length=S.base.released.count g := by
      intro g
      rw [collect_length,h.2.1]
    have hsum : ∀ g : V,
        (ReplayActions (dummy g) (collect g (S.ledger++new)) ((S.base.history++[x]).count g)).sum =
          (ReplayActions (dummy g) (collect g S.ledger) (S.base.history.count g)).sum+
            (if g=x then onlineAction S dummy x else 0) := by
      intro g
      have hle : S.base.history.count g≤(collect g S.ledger).length+1 := by
        rw [hr]
        exact (delay_count h.1 g).2
      by_cases hg : g=x
      · subst g
        simp only [List.count_append,List.count_cons,List.count_nil,beq_self_eq_true,if_true,
          collect_append]
        rw [replay_causal_append _ _ _ _ hle,List.sum_append]
        simp [onlineAction]
      · have hxg : x≠g := Ne.symm hg
        simp only [List.count_append,List.count_cons,List.count_nil,hxg,beq_iff_eq,if_false,
          collect_append,hg,add_zero]
        rw [replay_prefix_stable _ _ _ _ hle]
    change (S.actual++[onlineAction S dummy x]).sum =
      ∑ g : V, (ReplayActions (dummy g) (collect g (S.ledger++new)) ((S.base.history++[x]).count g)).sum
    simp_rw [hsum]
    rw [sum_add_distrib,List.sum_append,h.2.2,sum_ite_eq']
    simp

theorem online_action_available {S : OnlineState V} {dummy : V → ℤ} {x : V}
    (h : OnlineInv S dummy x) (hk : 2≤S.base.history.count x) :
    S.base.history.count x-2 < (collect x S.ledger).length := by
  apply replay_available h.1 (collect · S.ledger) (fun g => ?_) x hk
  rw [collect_length,h.2.1]

theorem online_actual_discrepancy {C : Type*} [Fintype C]
    {S : OnlineState V} {dummy : V → ℤ} {x : V}
    (h : OnlineInv S dummy x) (D lam : ℤ) (hD : 0≤D)
    (hd : ∀ g, |dummy g|≤D) (hrec : ∀ g z, z∈collect g S.ledger → |z|≤D)
    (p : C → List ℤ) (m ell : C → ℕ) (B : C → ℤ)
    (hp : ∀ c, 0<(p c).length) (hB : ∀ c, 0≤B c)
    (hbal : ∀ c, (p c).sum=((p c).length : ℤ)*((ell c : ℤ)*lam))
    (hbound : ∀ c z, z∈p c → |z-(ell c : ℤ)*lam|≤B c)
    (hledger : (S.ledger.map Prod.snd).sum = ∑ c : C, (periodicPrefix (p c) (m c)).sum)
    (hslots : (S.base.released.length : ℤ) = ∑ c : C, (m c : ℤ)*(ell c : ℤ)) :
    |S.actual.sum-(S.base.history.length : ℤ)*lam|≤
      4*(Fintype.card V : ℤ)*D+((Fintype.card V-1 : ℕ) : ℤ)*|lam|+
      ∑ c : C, ((p c).length : ℤ)*B c := by
  have hr : ∀ g, (collect g S.ledger).length=S.base.released.count g := by
    intro g
    rw [collect_length,h.2.1]
  rw [h.2.2]
  exact finite_cycle_replay_bound h.1 D lam dummy (collect · S.ledger) hr hD hd hrec
    p m ell B hp hB hbal hbound ((collect_sum S.ledger).trans hledger) hslots

end CycleReplay

#print axioms CycleReplay.online_init_invariant
#print axioms CycleReplay.replay_prefix_stable
#print axioms CycleReplay.online_step_invariant
#print axioms CycleReplay.online_action_available
#print axioms CycleReplay.online_actual_discrepancy
