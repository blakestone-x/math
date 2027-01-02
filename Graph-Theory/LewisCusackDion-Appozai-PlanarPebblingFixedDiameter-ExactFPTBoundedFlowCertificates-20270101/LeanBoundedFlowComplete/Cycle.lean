import Base
import Mathlib.Dynamics.PeriodicPts.Lemmas
open scoped BigOperators
open Function
namespace PebbleBound
variable {V : Type*} [Fintype V] [DecidableEq V]
omit [Fintype V] [DecidableEq V] in theorem periodic_nonempty {X : Type*} [Finite X] [Nonempty X] (f : X→X) :
  (Function.periodicPts f).Nonempty := by
  classical
  let x : X := Classical.choice inferInstance
  obtain ⟨m,n,he,hne⟩ : ∃ m n, f^[m] x = f^[n] x ∧ m≠n := by
    simpa [Function.Injective] using not_injective_infinite_finite (fun k : ℕ => f^[k] x)
  rcases lt_or_gt_of_ne hne with h|h
  · refine ⟨f^[m] x,Function.mk_mem_periodicPts (n:=n-m) (by omega) ?_⟩
    change f^[n-m] (f^[m] x)=f^[m] x
    rw [← Function.iterate_add_apply, Nat.sub_add_cancel h.le]
    exact he.symm
  · refine ⟨f^[n] x,Function.mk_mem_periodicPts (n:=m-n) (by omega) ?_⟩
    change f^[m-n] (f^[n] x)=f^[n] x
    rw [← Function.iterate_add_apply, Nat.sub_add_cancel h.le]
    exact he
omit [DecidableEq V] in theorem incoming_finsum {X : Type*} [Fintype X] (p : X→Flow V) (v : V) :
  incoming (∑ x,p x) v=∑ x,incoming (p x) v := by
  simp only [incoming,Finset.sum_apply]
  rw [Finset.sum_comm]
omit [DecidableEq V] in theorem outgoing_finsum {X : Type*} [Fintype X] (p : X→Flow V) (v : V) :
  outgoing (∑ x,p x) v=∑ x,outgoing (p x) v := by
  simp only [outgoing,Finset.sum_apply]
  rw [Finset.sum_comm]
omit [DecidableEq V] in theorem total_finsum {X : Type*} [Fintype X] (p : X→Flow V) :
  total (∑ x,p x)=∑ x,total (p x) := by
  simp only [total,outgoing_finsum]
  rw [Finset.sum_comm]
theorem cancel_subflow_of_nonacyclic (p : Flow V) (hbad : ¬Acyclic p) :
  ∃ r : Flow V, r≤p ∧ 0<total r ∧ ∀ v, incoming r v=outgoing r v := by
  classical
  unfold Acyclic at hbad
  push Not at hbad
  obtain ⟨S,hS,H⟩ := hbad
  let X := {v // v∈S}
  letI : Fintype X := inferInstance
  letI : Nonempty X := ⟨⟨hS.choose,hS.choose_spec⟩⟩
  let f : X→X := fun v => ⟨(H v.1 v.2).choose,(H v.1 v.2).choose_spec.1⟩
  have hf (v : X) : 0<p (f v).1 v.1 := Nat.pos_of_ne_zero ((H v.1 v.2).choose_spec.2)
  let Y := {x : X // x∈Function.periodicPts f}
  letI : Fintype Y := Fintype.ofFinite _
  letI : Nonempty Y := ⟨⟨(periodic_nonempty f).choose,(periodic_nonempty f).choose_spec⟩⟩
  let g : Y→Y := fun y => ⟨f y.1,(Function.bijOn_periodicPts f).mapsTo y.2⟩
  have hg : Function.Bijective g := by
    constructor
    · intro a b hab
      apply Subtype.ext
      exact (Function.bijOn_periodicPts f).injOn a.2 b.2 (congrArg Subtype.val hab)
    · intro y
      obtain ⟨x,hx,he⟩ := (Function.bijOn_periodicPts f).surjOn y.2
      exact ⟨⟨x,hx⟩,Subtype.ext he⟩
  let e := Equiv.ofBijective g hg
  let r : Flow V := ∑ y : Y, arc (f y.1).1 y.1.1
  refine ⟨r,?_,?_,?_⟩
  · intro u v
    change (∑ y : Y, arc (f y.1).1 y.1.1) u v≤p u v
    by_cases h : ∃ y : Y, y.1.1=v ∧ (f y.1).1=u
    · obtain ⟨y,hv,hu⟩ := h
      have hsum : (∑ z : Y, arc (f z.1).1 z.1.1) u v=1 := by
        simp only [Finset.sum_apply]
        rw [Finset.sum_eq_single y]
        · simp [arc,hv,hu]
        · intro z hz hne
          have hneq : z.1.1≠v := by
            intro he
            apply hne
            exact Subtype.ext (Subtype.ext (he.trans hv.symm))
          simp [arc,hneq.symm]
        · simp
      rw [hsum,← hu,← hv]
      exact hf y.1
    · have hsum : (∑ z : Y, arc (f z.1).1 z.1.1) u v=0 := by
        simp only [Finset.sum_apply]
        apply Finset.sum_eq_zero
        intro z hz
        have hh : ¬(u=(f z.1).1 ∧ v=z.1.1) := by
          rintro ⟨hu,hv⟩
          exact h ⟨z,hv.symm,hu.symm⟩
        simp [arc,hh]
      rw [hsum]
      exact Nat.zero_le _
  · have : total r=Fintype.card Y := by simp [r,total_finsum,total_arc]
    rw [this]
    exact Fintype.card_pos
  · intro v
    dsimp [r]
    rw [incoming_finsum,outgoing_finsum]
    simp only [incoming_arc,outgoing_arc]
    exact (Fintype.sum_equiv e (fun y => unit (f y.1).1 v) (fun y => unit y.1.1 v) (fun y => rfl)).symm
omit [DecidableEq V] in theorem acyclic_wf (p : Flow V) : Acyclic p ↔ WellFounded (fun u v => 0<p u v) := by
  classical
  rw [WellFounded.wellFounded_iff_has_min]
  constructor
  · intro H S hS
    let F := S.toFinite.toFinset
    have hF : ∀ v, v∈F ↔ v∈S := by intro v; simp [F]
    obtain ⟨v,hv,hmin⟩ := H F ⟨hS.choose,(hF _).mpr hS.choose_spec⟩
    exact ⟨v,(hF _).mp hv,fun u hu => by rw [hmin u ((hF _).mpr hu)]; simp⟩
  · intro H F hF
    obtain ⟨v,hv,hmin⟩ := H (F : Set V) ⟨hF.choose,hF.choose_spec⟩
    exact ⟨v,hv,fun u hu => Nat.eq_zero_of_not_pos (hmin u hu)⟩
omit [DecidableEq V] in theorem acyclic_no_cycle (p : Flow V) : Acyclic p ↔ ∀ v, ¬Relation.TransGen (fun u v => 0<p u v) v v := by
  rw [acyclic_wf]
  constructor
  · intro H v
    exact H.transGen.irrefl.irrefl v
  · intro H
    letI : Std.Irrefl (Relation.TransGen (fun u v => 0<p u v)) := ⟨H⟩
    letI : IsTrans V (Relation.TransGen (fun u v => 0<p u v)) := ⟨fun _ _ _ h1 h2 => h1.trans h2⟩
    have wf : WellFounded (Relation.TransGen (fun u v : V => 0<p u v)) :=
      Finite.wellFounded_of_trans_of_irrefl (Relation.TransGen (fun u v : V => 0<p u v))
    have hsub : Subrelation (fun u v : V => 0<p u v) (Relation.TransGen (fun u v : V => 0<p u v)) :=
      fun h => Relation.TransGen.single h
    exact hsub.wf wf
end PebbleBound
#print axioms PebbleBound.periodic_nonempty
#print axioms PebbleBound.incoming_finsum
#print axioms PebbleBound.outgoing_finsum
#print axioms PebbleBound.total_finsum
#print axioms PebbleBound.cancel_subflow_of_nonacyclic
#print axioms PebbleBound.acyclic_wf
#print axioms PebbleBound.acyclic_no_cycle
