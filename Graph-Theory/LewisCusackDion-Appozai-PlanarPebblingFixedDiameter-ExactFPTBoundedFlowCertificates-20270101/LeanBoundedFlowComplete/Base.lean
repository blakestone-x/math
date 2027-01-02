import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic
open scoped BigOperators
namespace PebbleBound
variable {V : Type*} [Fintype V] [DecidableEq V]
abbrev Stock (V : Type*) := V→ℕ
abbrev Flow (V : Type*) := V→V→ℕ
def incoming (p : Flow V) (v : V) : ℕ := ∑ u, p u v
def outgoing (p : Flow V) (v : V) : ℕ := ∑ u, p v u
def total (p : Flow V) : ℕ := ∑ v, outgoing p v
def unit (v : V) : Stock V := fun w => if w=v then 1 else 0
def arc (u v : V) : Flow V := fun x y => if x=u ∧ y=v then 1 else 0
def stockStep (C : Stock V) (u v : V) : Stock V :=
  fun x => if x=u then C x-2 else if x=v then C x+1 else C x
def Supported (G : SimpleGraph V) (p : Flow V) : Prop := ∀ u v, 0<p u v→G.Adj u v
def Feasible (G : SimpleGraph V) (C D : Stock V) (p : Flow V) : Prop :=
  Supported G p ∧ ∀ v, D v+2*outgoing p v ≤ C v+incoming p v
def Bounded (B : ℕ) (p : Flow V) : Prop := ∀ v, incoming p v≤B ∧ outgoing p v≤B
def Acyclic (p : Flow V) : Prop := ∀ S : Finset V, S.Nonempty→∃ v∈S, ∀ u∈S, p u v=0
inductive Run (G : SimpleGraph V) : Stock V→Stock V→Flow V→Prop
  | nil (C : Stock V) : Run G C C 0
  | cons (C T : Stock V) (u v : V) (p : Flow V) (hadj : G.Adj u v)
    (hstock : 2≤C u) (tail : Run G (stockStep C u v) T p) : Run G C T (arc u v+p)
def Reachable (G : SimpleGraph V) (C D : Stock V) : Prop :=
  ∃ T : Stock V, ∃ p : Flow V, Run G C T p ∧ D≤T
omit [DecidableEq V] in theorem incoming_add (p q : Flow V) (v : V) : incoming (p+q) v=incoming p v+incoming q v := by
  simp [incoming,Pi.add_apply,Finset.sum_add_distrib]
omit [DecidableEq V] in theorem outgoing_add (p q : Flow V) (v : V) : outgoing (p+q) v=outgoing p v+outgoing q v := by
  simp [outgoing,Pi.add_apply,Finset.sum_add_distrib]
omit [DecidableEq V] in theorem total_add (p q : Flow V) : total (p+q)=total p+total q := by
  simp [total,outgoing_add,Finset.sum_add_distrib]
omit [DecidableEq V] in theorem incoming_zero (v : V) : incoming (0 : Flow V) v=0 := by simp [incoming]
omit [DecidableEq V] in theorem outgoing_zero (v : V) : outgoing (0 : Flow V) v=0 := by simp [outgoing]
omit [DecidableEq V] in theorem total_zero : total (0 : Flow V)=0 := by simp [total,outgoing_zero]
theorem incoming_arc (u v w : V) : incoming (arc u v) w=unit v w := by
  by_cases h : w=v
  · subst w; simp [incoming,arc,unit]
  · simp [incoming,arc,unit,h]
theorem outgoing_arc (u v w : V) : outgoing (arc u v) w=unit u w := by
  by_cases h : w=u
  · subst w; simp [outgoing,arc,unit]
  · simp [outgoing,arc,unit,h]
theorem total_arc (u v : V) : total (arc u v)=1 := by simp [total,outgoing_arc,unit]
omit [Fintype V] in theorem step_balance (C : Stock V) (u v w : V) (hne : u≠v) (hc : 2≤C u) :
  C w+unit v w=stockStep C u v w+2*unit u w := by
  by_cases h1 : w=u
  · subst w; simp [unit,stockStep,hne]; omega
  · by_cases h2 : w=v
    · subst w; simp [unit,stockStep,h1]
    · simp [unit,stockStep,h1,h2]
omit [Fintype V] in theorem supported_arc (G : SimpleGraph V) (u v : V) (h : G.Adj u v) : Supported G (arc u v) := by
  intro a b hab
  by_cases H : a=u∧b=v
  · obtain ⟨rfl,rfl⟩ := H; exact h
  · simp [arc,H] at hab
omit [Fintype V] [DecidableEq V] in theorem supported_add (G : SimpleGraph V) (p q : Flow V) (hp : Supported G p) (hq : Supported G q) :
  Supported G (p+q) := by
  intro u v h
  change 0<p u v+q u v at h
  by_cases H : 0<p u v
  · exact hp u v H
  · exact hq u v (by omega)
theorem run_bal (G : SimpleGraph V) {C T : Stock V} {p : Flow V} (h : Run G C T p) :
  Supported G p ∧ ∀ w, C w+incoming p w=T w+2*outgoing p w := by
  induction h with
  | nil C => exact ⟨by simp [Supported],by simp [incoming_zero,outgoing_zero]⟩
  | cons C T u v p hadj hc tail ih =>
    refine ⟨supported_add G _ _ (supported_arc G u v hadj) ih.1,?_⟩
    intro w
    rw [incoming_add,outgoing_add,incoming_arc,outgoing_arc]
    have h1 := step_balance C u v w hadj.ne hc
    have h2 := ih.2 w
    omega
theorem reachable_flow (G : SimpleGraph V) (C D : Stock V) (hr : Reachable G C D) :
  ∃ p : Flow V, Feasible G C D p := by
  obtain ⟨T,p,hRun,hD⟩ := hr
  have H := run_bal G hRun
  exact ⟨p,H.1,fun v => by have h1:=H.2 v; have h2 : D v ≤ T v := hD v; omega⟩
omit [DecidableEq V] in theorem sum_mono_in {p q : Flow V} (h : p≤q) (v : V) : incoming p v ≤ incoming q v :=
  Finset.sum_le_sum (fun u _ => h u v)
omit [DecidableEq V] in theorem sum_mono_out {p q : Flow V} (h : p≤q) (v : V) : outgoing p v≤outgoing q v :=
  Finset.sum_le_sum (fun u _ => h v u)
omit [DecidableEq V] in theorem total_mono {p q : Flow V} (h : p≤q) : total p≤total q :=
  Finset.sum_le_sum (fun v _ => sum_mono_out h v)
omit [DecidableEq V] in theorem total_eq_zero_iff (p : Flow V) : total p=0↔p=0 := by
  constructor
  · intro H
    funext u v
    have h1 : outgoing p u≤total p := Finset.single_le_sum (fun v _ => Nat.zero_le _) (Finset.mem_univ u)
    have h2 : p u v≤outgoing p u := Finset.single_le_sum (fun v _ => Nat.zero_le _) (Finset.mem_univ v)
    change p u v=0
    omega
  · rintro rfl; exact total_zero
omit [Fintype V] in theorem arc_le_of_positive {p : Flow V} {u v : V} (h : 0<p u v) : arc u v≤p := by
  intro x y
  by_cases H : x=u∧y=v
  · obtain ⟨rfl,rfl⟩ := H
    simpa [arc] using h
  · simp [arc,H]
omit [Fintype V] [DecidableEq V] in theorem sub_add_of_le {p q : Flow V} (h : q≤p) : q+(p-q)=p := by
  funext u v
  exact Nat.add_sub_of_le (h u v)
omit [Fintype V] [DecidableEq V] in theorem acyclic_mono {p q : Flow V} (h : p≤q) (hq : Acyclic q) : Acyclic p := by
  intro S hs
  obtain ⟨v,hv,hh⟩ := hq S hs
  exact ⟨v,hv,fun u hu => Nat.eq_zero_of_le_zero ((h u v).trans (le_of_eq (hh u hu)))⟩
omit [Fintype V] [DecidableEq V] in theorem supported_mono {G : SimpleGraph V} {p q : Flow V} (h : p≤q) (hq : Supported G q) :
  Supported G p := fun u v hpos => hq u v (lt_of_lt_of_le hpos (h u v))
end PebbleBound
#print axioms PebbleBound.Stock
#print axioms PebbleBound.Flow
#print axioms PebbleBound.incoming
#print axioms PebbleBound.outgoing
#print axioms PebbleBound.total
#print axioms PebbleBound.unit
#print axioms PebbleBound.arc
#print axioms PebbleBound.stockStep
#print axioms PebbleBound.Supported
#print axioms PebbleBound.Feasible
#print axioms PebbleBound.Bounded
#print axioms PebbleBound.Acyclic
#print axioms PebbleBound.Run
#print axioms PebbleBound.Reachable
#print axioms PebbleBound.incoming_add
#print axioms PebbleBound.outgoing_add
#print axioms PebbleBound.total_add
#print axioms PebbleBound.incoming_zero
#print axioms PebbleBound.outgoing_zero
#print axioms PebbleBound.total_zero
#print axioms PebbleBound.incoming_arc
#print axioms PebbleBound.outgoing_arc
#print axioms PebbleBound.total_arc
#print axioms PebbleBound.step_balance
#print axioms PebbleBound.supported_arc
#print axioms PebbleBound.supported_add
#print axioms PebbleBound.run_bal
#print axioms PebbleBound.reachable_flow
#print axioms PebbleBound.sum_mono_in
#print axioms PebbleBound.sum_mono_out
#print axioms PebbleBound.total_mono
#print axioms PebbleBound.total_eq_zero_iff
#print axioms PebbleBound.arc_le_of_positive
#print axioms PebbleBound.sub_add_of_le
#print axioms PebbleBound.acyclic_mono
#print axioms PebbleBound.supported_mono
