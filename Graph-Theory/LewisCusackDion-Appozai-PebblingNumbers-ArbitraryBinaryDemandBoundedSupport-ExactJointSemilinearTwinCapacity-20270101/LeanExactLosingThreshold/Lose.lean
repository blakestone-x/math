import Params
open scoped BigOperators
namespace PebbleTwin
open PebbleBound
variable {V T : Type*} [Fintype V] [DecidableEq V] [Fintype T] [DecidableEq T]
structure StockParams (T : Type*) where
  pair : T → ℕ
  odd : T → ℕ
  singletonStock : T → ℕ
def ValidParams (τ : V → T) (D : Stock V) (x : StockParams T) : Prop :=
  ∀ i, DemandFree τ D i → x.odd i≤(fiber τ i).card
def Realizes (τ : V → T) (D C : Stock V) (x : StockParams T) : Prop :=
  ∀ i, (DemandFree τ D i → pairs (fiber τ i) C=x.pair i ∧ odds (fiber τ i) C=x.odd i) ∧
    (¬DemandFree τ D i → ∀ v∈fiber τ i,C v=x.singletonStock i)
noncomputable def stockParams (τ : V → T) (C : Stock V) : StockParams T :=
  ⟨fun i=>pairs (fiber τ i) C, fun i=>odds (fiber τ i) C, fun i=>∑ v∈fiber τ i,C v⟩
omit [DecidableEq V] [Fintype T] in theorem stockParams_valid (τ : V → T) (C D : Stock V) : ValidParams τ D (stockParams τ C) := by
  intro i h
  change odds (fiber τ i) C≤(fiber τ i).card
  rw [parity_count]
  exact Finset.card_filter_le _ _
omit [DecidableEq V] [Fintype T] in theorem stockParams_realized (τ : V → T) (C D : Stock V) (ht : TargetSingleton τ D) :
  Realizes τ D C (stockParams τ C) := by
  intro i
  constructor
  · intro; exact ⟨rfl,rfl⟩
  · intro h v hv
    obtain ⟨w,hw⟩ := ht i h
    have h' : v=w := by simpa [hw] using hv
    subst w
    simp [stockParams,hw]
omit [Fintype T] in theorem params_global_realized (τ : V → T) (D : Stock V) (x : StockParams T)
  (hne : ∀ i,(fiber τ i).Nonempty) (H : ValidParams τ D x) :
  ∃ C : Stock V, Realizes τ D C x := by
  classical
  have hLocal (i : T) : ∃ C : Stock V,
      (DemandFree τ D i → pairs (fiber τ i) C=x.pair i ∧ odds (fiber τ i) C=x.odd i) ∧
      (¬DemandFree τ D i → ∀ v∈fiber τ i,C v=x.singletonStock i) := by
    by_cases hf : DemandFree τ D i
    · obtain ⟨C,hSupp,hP,hO⟩ := params_realized (fiber τ i) (hne i) (x.pair i) (x.odd i) (H i hf)
      exact ⟨C,fun _=>⟨hP,hO⟩,fun h=>False.elim (h hf)⟩
    · exact ⟨fun _=>x.singletonStock i,fun h=>False.elim (hf h),fun _ _ _=>rfl⟩
  choose C hC1 hC2 using hLocal
  let S : Stock V := fun v=>C (τ v) v
  refine ⟨S,?_⟩
  intro i
  have hSame (v : V) (hv : v∈fiber τ i) : S v=C i v := by simp [S,(mem_fiber τ i v).mp hv]
  constructor
  · intro hf
    have hp : pairs (fiber τ i) S=pairs (fiber τ i) (C i) := by
      unfold pairs
      exact Finset.sum_congr rfl (fun v hv=>by rw [hSame v hv])
    have ho : odds (fiber τ i) S=odds (fiber τ i) (C i) := by
      unfold odds
      exact Finset.sum_congr rfl (fun v hv=>by rw [hSame v hv])
    exact ⟨hp.trans (hC1 i hf).1,ho.trans (hC1 i hf).2⟩
  · intro hf v hv
    exact (hSame v hv).trans (hC2 i hf v hv)
noncomputable def ParamMass (τ : V → T) (D : Stock V) (x : StockParams T) : ℕ := by
  classical
  exact ∑ i : T, if DemandFree τ D i then 2*x.pair i+x.odd i else x.singletonStock i
omit [DecidableEq V] in theorem param_mass_eq (τ : V → T) (C D : Stock V) (ht : TargetSingleton τ D) (x : StockParams T)
  (H : Realizes τ D C x) : ParamMass τ D x=∑ v,C v := by
  classical
  unfold ParamMass
  rw [←sum_fibers τ C]
  apply Finset.sum_congr rfl
  intro i hi
  by_cases hf : DemandFree τ D i
  · rw [if_pos hf,stock_mass,((H i).1 hf).1,((H i).1 hf).2]
  · obtain ⟨v,hv⟩ := ht i hf
    rw [if_neg hf,hv,Finset.sum_singleton]
    exact ((H i).2 hf v (by simp [hv])).symm
def ParamTable (G : SimpleGraph V) (τ : V → T) (D : Stock V) (x : StockParams T) (z : Flow T) : Prop :=
  TypeSupport G τ z ∧ ∀ i,
    (DemandFree τ D i  →  outgoing z i≤x.pair i+incoming z i ∧
      2*outgoing z i≤2*x.pair i+x.odd i+incoming z i) ∧
    (¬DemandFree τ D i  →  (∑ v∈fiber τ i,D v)+2*outgoing z i≤x.singletonStock i+incoming z i)
def ParamCan (G : SimpleGraph V) (τ : V → T) (D : Stock V) (x : StockParams T) : Prop :=
  ∃ z : Flow T, ParamTable G τ D x z
omit [DecidableEq V] in theorem param_table_iff (G : SimpleGraph V) (τ : V → T) (C D : Stock V) (ht : TargetSingleton τ D)
  (x : StockParams T) (H : Realizes τ D C x) (z : Flow T) :
  AggregateFeasible G τ C D z↔ParamTable G τ D x z := by
  constructor
  · intro h
    refine ⟨h.1,fun i=>⟨?_,?_⟩⟩
    · intro hf
      have hh := (h.2 i).1 hf
      rw [((H i).1 hf).1,((H i).1 hf).2] at hh
      exact hh
    · intro hf
      obtain ⟨v,hv⟩ := ht i hf
      have hm : v∈fiber τ i := by simp [hv]
      have hh := (h.2 i).2 hf v hm
      rw [(H i).2 hf v hm] at hh
      simpa [hv] using hh
  · intro h
    refine ⟨h.1,fun i=>⟨?_,?_⟩⟩
    · intro hf
      have hh := (h.2 i).1 hf
      rw [((H i).1 hf).1,((H i).1 hf).2]
      exact hh
    · intro hf v hv
      obtain ⟨w,hw⟩ := ht i hf
      have he : v=w := by simpa [hw] using hv
      subst w
      rw [(H i).2 hf v hv]
      simpa [hw] using (h.2 i).2 hf
theorem param_can_iff (G : SimpleGraph V) (τ : V → T) (C D : Stock V)
  (hne : ∀ i,(fiber τ i).Nonempty) (ht : TargetSingleton τ D) (hc : CompleteAcross G τ)
  (x : StockParams T) (H : Realizes τ D C x) :
  Reachable G C D↔ParamCan G τ D x := by
  rw [aggregate_exact G τ C D hne ht hc,ParamCan]
  exact exists_congr (param_table_iff G τ C D ht x H)
def Lose (G : SimpleGraph V) (τ : V → T) (D : Stock V) (M : ℕ) : Prop :=
  ∃ x : StockParams T, ValidParams τ D x ∧ M≤ParamMass τ D x ∧ ¬ParamCan G τ D x
theorem lose_exact (G : SimpleGraph V) (τ : V → T) (D : Stock V)
  (hne : ∀ i,(fiber τ i).Nonempty) (ht : TargetSingleton τ D) (hc : CompleteAcross G τ) (M : ℕ) :
  Lose G τ D M ↔ ∃ C : Stock V, M≤∑ v,C v ∧ ¬Reachable G C D := by
  constructor
  · rintro ⟨x,hx,hM,hlose⟩
    obtain ⟨C,hC⟩ := params_global_realized τ D x hne hx
    exact ⟨C,(param_mass_eq τ C D ht x hC) ▸ hM,fun hr=>hlose ((param_can_iff G τ C D hne ht hc x hC).mp hr)⟩
  · rintro ⟨C,hM,hlose⟩
    let x := stockParams τ C
    have hC := stockParams_realized τ C D ht
    refine ⟨x,stockParams_valid τ C D,?_,fun hcan=>hlose ((param_can_iff G τ C D hne ht hc x hC).mpr hcan)⟩
    rw [param_mass_eq τ C D ht x hC]
    exact hM
end PebbleTwin
#print axioms PebbleTwin.StockParams
#print axioms PebbleTwin.ValidParams
#print axioms PebbleTwin.Realizes
#print axioms PebbleTwin.stockParams
#print axioms PebbleTwin.stockParams_valid
#print axioms PebbleTwin.stockParams_realized
#print axioms PebbleTwin.params_global_realized
#print axioms PebbleTwin.ParamMass
#print axioms PebbleTwin.param_mass_eq
#print axioms PebbleTwin.ParamTable
#print axioms PebbleTwin.ParamCan
#print axioms PebbleTwin.param_table_iff
#print axioms PebbleTwin.param_can_iff
#print axioms PebbleTwin.Lose
#print axioms PebbleTwin.lose_exact
