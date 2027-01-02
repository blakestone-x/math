import Capacity
open scoped BigOperators
namespace PebbleTwin
open PebbleBound
variable {V T : Type*} [Fintype V] [DecidableEq V] [Fintype T] [DecidableEq T]
def fiber (τ : V → T) (i : T) : Finset V := Finset.univ.filter (fun v => τ v=i)
omit [DecidableEq V] [Fintype T] in theorem mem_fiber (τ : V → T) (i : T) (v : V) : v∈fiber τ i ↔ τ v=i := by simp [fiber]
omit [DecidableEq V] in theorem sum_fibers (τ : V → T) (f : V → ℕ) :
  (∑ i : T,∑ v∈fiber τ i,f v)=∑ v,f v := by
  classical
  simp only [fiber,Finset.sum_filter]
  rw [Finset.sum_comm]
  simp
def externalOnly (τ : V → T) (p : Flow V) : Flow V :=
  fun u v => if τ u=τ v then 0 else p u v
def aggregate (τ : V → T) (p : Flow V) : Flow T :=
  fun i j => ∑ u∈fiber τ i,∑ v∈fiber τ j,externalOnly τ p u v
omit [Fintype T] in theorem extOnly_in (τ : V → T) (p : Flow V) (i : T) (v : V) (hv : v∈fiber τ i) :
  (∑ u : V,externalOnly τ p u v)=∑ u∈(Finset.univ\fiber τ i),p u v := by
  classical
  have H : Finset.univ\fiber τ i=Finset.univ.filter (fun u => τ u≠i) := by
    ext u; simp [fiber]
  rw [H,Finset.sum_filter]
  apply Finset.sum_congr rfl
  intro u hu
  have hv' := (mem_fiber τ i v).mp hv
  simp [externalOnly,hv']
omit [Fintype T] in theorem extOnly_out (τ : V → T) (p : Flow V) (i : T) (u : V) (hu : u∈fiber τ i) :
  (∑ v : V,externalOnly τ p u v)=∑ v∈(Finset.univ\fiber τ i),p u v := by
  classical
  have H : Finset.univ\fiber τ i=Finset.univ.filter (fun v => τ v≠i) := by
    ext v; simp [fiber]
  rw [H,Finset.sum_filter]
  apply Finset.sum_congr rfl
  intro v hv
  have hu' := (mem_fiber τ i u).mp hu
  simp [externalOnly,hu',eq_comm]
theorem aggregate_in (τ : V → T) (p : Flow V) (i : T) :
  incoming (aggregate τ p) i=extIn (fiber τ i) p := by
  unfold incoming aggregate extIn
  have H (j : T) : (∑ u∈fiber τ j,∑ v∈fiber τ i, externalOnly τ p u v)=
      ∑ v∈fiber τ i,∑ u∈fiber τ j,externalOnly τ p u v := Finset.sum_comm
  simp_rw [H]
  rw [Finset.sum_comm]
  simp_rw [sum_fibers]
  exact Finset.sum_congr rfl (fun v hv => extOnly_in τ p i v hv)
theorem aggregate_out (τ : V → T) (p : Flow V) (i : T) :
  outgoing (aggregate τ p) i=extOut (fiber τ i) p := by
  unfold outgoing aggregate extOut
  rw [Finset.sum_comm]
  simp_rw [sum_fibers]
  exact Finset.sum_congr rfl (fun u hu => extOnly_out τ p i u hu)
def CompleteAcross (G : SimpleGraph V) (τ : V → T) : Prop :=
  ∀ u v u' v' : V, τ u=τ u' → τ v=τ v' → τ u≠τ v → G.Adj u v → G.Adj u' v'
def TypeSupport (G : SimpleGraph V) (τ : V → T) (z : Flow T) : Prop :=
  ∀ i j, 0<z i j → i≠j ∧ ∀ u∈fiber τ i,∀ v∈fiber τ j,G.Adj u v
omit [DecidableEq V] [Fintype T] in theorem aggregate_support (G : SimpleGraph V) (τ : V → T) (H : CompleteAcross G τ)
  (p : Flow V) (hp : Supported G p) : TypeSupport G τ (aggregate τ p) := by
  intro i j h
  unfold aggregate at h
  obtain ⟨u,hu,hU⟩ := Finset.exists_ne_zero_of_sum_ne_zero (ne_of_gt h)
  obtain ⟨v,hv,hV⟩ := Finset.exists_ne_zero_of_sum_ne_zero hU
  have hu' := (mem_fiber τ i u).mp hu
  have hv' := (mem_fiber τ j v).mp hv
  have hneq : τ u≠τ v := by intro h'; simp [externalOnly,h'] at hV
  have hpv : 0<p u v := by
    simp [externalOnly,hneq] at hV
    exact Nat.pos_of_ne_zero hV
  refine ⟨fun he => hneq (hu'.trans (he.trans hv'.symm)),?_⟩
  intro x hx y hy
  exact H u v x y (hu'.trans ((mem_fiber τ i x).mp hx).symm)
    (hv'.trans ((mem_fiber τ j y).mp hy).symm) hneq (hp u v hpv)
def DemandFree (τ : V → T) (D : Stock V) (i : T) : Prop := ∀ v∈fiber τ i,D v=0
def TargetSingleton (τ : V → T) (D : Stock V) : Prop :=
  ∀ i, ¬DemandFree τ D i → ∃ v : V, fiber τ i={v}
def AggregateFeasible (G : SimpleGraph V) (τ : V → T) (C D : Stock V) (z : Flow T) : Prop :=
  TypeSupport G τ z ∧ ∀ i,
    (DemandFree τ D i → outgoing z i≤pairs (fiber τ i) C+incoming z i ∧
      2*outgoing z i≤2*pairs (fiber τ i) C+odds (fiber τ i) C+incoming z i) ∧
    (¬DemandFree τ D i → ∀ v∈fiber τ i,D v+2*outgoing z i≤C v+incoming z i)
theorem extIn_singleton (p : Flow V) (v : V) (hz : p v v=0) :
  extIn {v} p=incoming p v := by
  classical
  unfold extIn incoming
  rw [Finset.sum_singleton]
  have H : Finset.univ\({v}:Finset V)=Finset.univ.filter (fun u => u≠v) := by ext u; simp
  rw [H,Finset.sum_filter]
  apply Finset.sum_congr rfl
  intro u hu
  by_cases h : u=v
  · subst u; simp [hz]
  · simp [h]
theorem extOut_singleton (p : Flow V) (v : V) (hz : p v v=0) :
  extOut {v} p=outgoing p v := by
  classical
  unfold extOut outgoing
  rw [Finset.sum_singleton]
  have H : Finset.univ\({v}:Finset V)=Finset.univ.filter (fun u => u≠v) := by ext u; simp
  rw [H,Finset.sum_filter]
  apply Finset.sum_congr rfl
  intro u hu
  by_cases h : u=v
  · subst u; simp [hz]
  · simp [h]
theorem aggregate_necessary (G : SimpleGraph V) (τ : V → T) (C D : Stock V)
  (hcomplete : CompleteAcross G τ) (ht : TargetSingleton τ D) (H : Reachable G C D) :
  ∃ z : Flow T, AggregateFeasible G τ C D z := by
  obtain ⟨B,p,hRun,hD⟩ := H
  obtain ⟨hp,hbal⟩ := run_bal G hRun
  refine ⟨aggregate τ p,aggregate_support G τ hcomplete p hp,?_⟩
  intro i
  constructor
  · intro hd
    have H := run_external_capacity G (fiber τ i) hRun
    rw [←aggregate_in τ p i,←aggregate_out τ p i] at H
    exact (capacity_linear_iff _ _ _ _).mp H
  · intro hd v hv
    obtain ⟨w,hw⟩ := ht i hd
    have he : v=w := by simpa [hw] using hv
    subst w
    have hz : p v v=0 := by by_contra H; exact (hp v v (Nat.pos_of_ne_zero H)).ne rfl
    rw [aggregate_in,aggregate_out,hw,extIn_singleton p v hz,extOut_singleton p v hz]
    have h1 := hbal v
    have h2 : D v≤B v := hD v
    omega
end PebbleTwin
#print axioms PebbleTwin.fiber
#print axioms PebbleTwin.mem_fiber
#print axioms PebbleTwin.sum_fibers
#print axioms PebbleTwin.externalOnly
#print axioms PebbleTwin.aggregate
#print axioms PebbleTwin.extOnly_in
#print axioms PebbleTwin.extOnly_out
#print axioms PebbleTwin.aggregate_in
#print axioms PebbleTwin.aggregate_out
#print axioms PebbleTwin.CompleteAcross
#print axioms PebbleTwin.TypeSupport
#print axioms PebbleTwin.aggregate_support
#print axioms PebbleTwin.DemandFree
#print axioms PebbleTwin.TargetSingleton
#print axioms PebbleTwin.AggregateFeasible
#print axioms PebbleTwin.extIn_singleton
#print axioms PebbleTwin.extOut_singleton
#print axioms PebbleTwin.aggregate_necessary
