import FullCompletion
import Count
import Partial
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
namespace Cameron
open Equiv Finset
namespace PartialPerm
variable {A:Type*} [Fintype A] [DecidableEq A]
noncomputable def optionDomain (v:A→Option A) : Finset A := by classical exact Finset.univ.filter (fun x=>(v x).isSome)
noncomputable def optionRange (v:A→Option A) : Finset A := by classical exact Finset.univ.filter (fun y=>∃ x,v x=some y)
theorem mem_optionDomain {v:A→Option A} {x:A} : x∈optionDomain v ↔ (v x).isSome := by classical simp [optionDomain]
theorem mem_optionRange {v:A→Option A} {y:A} : y∈optionRange v ↔ ∃ x,v x=some y := by classical simp [optionRange]
noncomputable def optionFun (v:A→Option A) : {x // x∈optionDomain v}→{y // y∈optionRange v} :=
  fun x=>⟨(v x.val).get (mem_optionDomain.mp x.property),mem_optionRange.mpr
    ⟨x.val,(Option.some_get (mem_optionDomain.mp x.property)).symm⟩⟩
theorem optionFun_injective (v:A→Option A) (h:∀ x y z,v x=some z→v y=some z→x=y) :
    Function.Injective (optionFun v) := by
  intro x y he
  apply Subtype.ext
  have H:=congrArg Subtype.val he
  change (v x.val).get _=(v y.val).get _ at H
  exact h x.val y.val _ (Option.some_get (mem_optionDomain.mp x.property)).symm
    (by rw [H]; exact (Option.some_get (mem_optionDomain.mp y.property)).symm)
theorem optionFun_surjective (v:A→Option A) : Function.Surjective (optionFun v) := by
  intro y
  obtain ⟨x,hx⟩:=mem_optionRange.mp y.property
  have hD:x∈optionDomain v:=mem_optionDomain.mpr (by simp [hx])
  refine ⟨⟨x,hD⟩,?_⟩
  apply Subtype.ext
  change (v x).get _=y.val
  simp [hx]
noncomputable def ofOption (v:A→Option A) (h:∀ x y z,v x=some z→v y=some z→x=y) : PartialPerm A :=
  ⟨optionDomain v,optionRange v,Equiv.ofBijective (optionFun v) ⟨optionFun_injective v h,optionFun_surjective v⟩⟩
theorem ofOption_value (v:A→Option A) (h:∀ x y z,v x=some z→v y=some z→x=y) (x:A) :
    (ofOption v h).value x=v x := by
  unfold value
  split
  · rename_i hx
    change some ((v x).get (mem_optionDomain.mp hx))=v x
    exact Option.some_get _
  · rename_i hx
    cases hp:v x
    · rfl
    · exfalso; exact hx (mem_optionDomain.mpr (by simp [hp]))
theorem extends_iff_value {p:PartialPerm A} {f:Equiv.Perm A} :
    Extends f p ↔ ∀ x y:A,p.value x=some y→f x=y := by
  constructor
  · intro h x y hv
    obtain ⟨hx,hy⟩:=value_some_iff.mp hv
    exact (h x hx).trans hy
  · intro h x hx
    exact h x _ (value_some_iff.mpr ⟨hx,rfl⟩)
end PartialPerm
variable {n:ℕ} {E:Type*} [Fintype E] [DecidableEq E]
namespace EdgeSystem
variable (G:EdgeSystem n E)
noncomputable def actualInstance (pars:Bool) (a:G.Label) : PartialPerm G.BaseSpace :=
  PartialPerm.ofOption (G.partialValue pars a) (fun _ _ _=>G.partialValue_injective)
theorem actualInstance_value (pars:Bool) (a:G.Label) (x:G.BaseSpace) :
    (G.actualInstance pars a).value x=G.partialValue pars a x :=
  PartialPerm.ofOption_value _ _ _
theorem actual_rel_iff {pars:Bool} {a b c:G.Label} :
    PartialPerm.CompExtends (G.actualInstance pars a) (G.actualInstance pars b) (G.actualInstance pars c) ↔
      G.ValueRel pars a b c := by
  unfold PartialPerm.CompExtends ValueRel
  simp only [actualInstance_value]
theorem actual_completion_iff {pars:Bool} (f:G.Label→Equiv.Perm G.BaseSpace) :
    Completion (G.actualInstance pars) f ↔ G.FullCompletion pars f := by
  unfold Completion FullCompletion
  simp only [PartialPerm.extends_iff_value,actualInstance_value,actual_rel_iff]
theorem actual_instance_deficit (pars:Bool) (a:G.Label) : (G.actualInstance pars a).deficit≤3 := by
  classical
  have H : (G.actualInstance pars a).domᶜ⊆(Finset.univ : Finset (Fin 3)).image (Sum.inr : Fin 3→G.BaseSpace) := by
    intro x hx
    cases x with
    | inl x =>
      have hp : Sum.inl x∈(G.actualInstance pars a).dom := by
        change Sum.inl x∈PartialPerm.optionDomain (G.partialValue pars a)
        rw [PartialPerm.mem_optionDomain]
        rfl
      exact (Finset.mem_compl.mp hx hp).elim
    | inr x =>
      exact Finset.mem_image.mpr ⟨x,Finset.mem_univ _,rfl⟩
  have h:=Finset.card_le_card H
  rw [Finset.card_image_of_injective _ Sum.inr_injective,Finset.card_univ,Fintype.card_fin] at h
  exact h
theorem actual_instance_identity (pars:Bool) : ∀ x:G.BaseSpace,
    (G.actualInstance pars G.oneLabel).value x=some x := by intro x; rw [actualInstance_value,G.identity_partial]
theorem actual_valid_unique {pars:Bool} {a b c d:G.Label}
    (hc:PartialPerm.CompExtends (G.actualInstance pars a) (G.actualInstance pars b) (G.actualInstance pars c))
    (hd:PartialPerm.CompExtends (G.actualInstance pars a) (G.actualInstance pars b) (G.actualInstance pars d)) : c=d :=
  G.valid_input_unique_relation (G.actual_rel_iff.mp hc) (G.actual_rel_iff.mp hd)
theorem actual_feasible_iff (hn:G.NoIsolated) (pars:Bool) :
    (∃ f,Completion (G.actualInstance pars) f) ↔ ∃ q,G.Proper q := by
  simpa only [G.actual_completion_iff] using G.full_feasible_iff_coloring hn pars
noncomputable def actualParsimoniousEquiv (hn:G.NoIsolated) :
    {q:Fin n→Fin 3 // G.Proper q} ≃
      {f:G.Label→Equiv.Perm G.BaseSpace // Completion (G.actualInstance true) f} :=
    (G.fullParsimoniousEquiv hn).trans (Equiv.subtypeEquivRight fun f=>(G.actual_completion_iff f).symm)
theorem actual_parsimonious_count (hn:G.NoIsolated) :
    Nat.card {f:G.Label→Equiv.Perm G.BaseSpace // Completion (G.actualInstance true) f} =
      Nat.card {q:Fin n→Fin 3 // G.Proper q} :=
  Nat.card_congr (G.actualParsimoniousEquiv hn).symm

noncomputable def actualCommonHoleEquiv (hn:G.NoIsolated) :
    ({q:Fin n→Fin 3 // G.Proper q} × (E→Fin 3)) ≃
      {f:G.Label→Equiv.Perm G.BaseSpace // Completion (G.actualInstance false) f} :=
    ((G.commonHoleEquiv hn).trans (G.fullSemanticEquiv false)).trans
      (Equiv.subtypeEquivRight fun f=>(G.actual_completion_iff f).symm)
theorem actual_common_hole_count (hn:G.NoIsolated) :
    Nat.card {f:G.Label→Equiv.Perm G.BaseSpace // Completion (G.actualInstance false) f} =
      3^(Fintype.card E)*Nat.card {q:Fin n→Fin 3 // G.Proper q} := by
  rw [Nat.card_congr (G.actualCommonHoleEquiv hn).symm,Nat.card_prod,Nat.card_fun,Nat.card_fin,mul_comm]
  rw [Nat.card_eq_fintype_card (α:=E)]
theorem actual_markers_always_defined (pars:Bool) (a:G.Label) (x:G.MarkSpace) :
    Sum.inl x∈(G.actualInstance pars a).dom := by
  change Sum.inl x∈PartialPerm.optionDomain (G.partialValue pars a)
  rw [PartialPerm.mem_optionDomain]
  rfl
theorem commonHole_nonTotal_exact (a:G.Label) (ha:a≠G.oneLabel) (hc:a≠G.cLabel) :
    (G.actualInstance false a).domᶜ=(Finset.univ : Finset (Fin 3)).image (Sum.inr : Fin 3→G.BaseSpace) := by
  classical
  ext x
  cases x with
  | inl x =>
    simp [G.actual_markers_always_defined false a x]
  | inr x =>
    have H : G.semPart false a x=none := by
      cases a with
      | inr v => obtain ⟨e,b⟩:=v; rfl
      | inl u =>
        change G.semU u.val x=none
        have ho:u.val≠.one:=fun h=>ha (G.label_eq_one h)
        have hC:u.val≠G.cCode:=fun h=>hc (G.label_eq_c h)
        simp [semU,ho,hC]
    have hnot : Sum.inr x∉(G.actualInstance false a).dom := by
      change Sum.inr x∉PartialPerm.optionDomain (G.partialValue false a)
      rw [PartialPerm.mem_optionDomain]
      simp [partialValue,H]
    simp [hnot]
theorem commonHole_deficit_exact (a:G.Label) (ha:a≠G.oneLabel) (hc:a≠G.cLabel) :
    (G.actualInstance false a).deficit=3 := by
  change (G.actualInstance false a).domᶜ.card=3
  rw [G.commonHole_nonTotal_exact a ha hc,Finset.card_image_of_injective _ Sum.inr_injective,Finset.card_univ,Fintype.card_fin]
theorem c_is_total (pars:Bool) : (G.actualInstance pars G.cLabel).deficit=0 := by
  classical
  change (G.actualInstance pars G.cLabel).domᶜ.card=0
  apply Finset.card_eq_zero.mpr
  apply Finset.eq_empty_iff_forall_notMem.mpr
  intro x hx
  have H: x∈(G.actualInstance pars G.cLabel).dom := by
    cases x with
    | inl x => exact G.actual_markers_always_defined pars _ x
    | inr x =>
      change Sum.inr x∈PartialPerm.optionDomain (G.partialValue pars G.cLabel)
      rw [PartialPerm.mem_optionDomain]
      simp [partialValue,G.semPart_c]
  exact Finset.mem_compl.mp hx H
theorem identity_is_total (pars:Bool) : (G.actualInstance pars G.oneLabel).deficit=0 := by
  classical
  change (G.actualInstance pars G.oneLabel).domᶜ.card=0
  apply Finset.card_eq_zero.mpr
  apply Finset.eq_empty_iff_forall_notMem.mpr
  intro x hx
  have H:x∈(G.actualInstance pars G.oneLabel).dom := by
    change x∈PartialPerm.optionDomain (G.partialValue pars G.oneLabel)
    rw [PartialPerm.mem_optionDomain]
    simp [G.identity_partial]
  exact Finset.mem_compl.mp hx H
end EdgeSystem
end Cameron

#print axioms Cameron.PartialPerm.optionDomain
#print axioms Cameron.PartialPerm.optionRange
#print axioms Cameron.PartialPerm.mem_optionDomain
#print axioms Cameron.PartialPerm.mem_optionRange
#print axioms Cameron.PartialPerm.optionFun
#print axioms Cameron.PartialPerm.optionFun_injective
#print axioms Cameron.PartialPerm.optionFun_surjective
#print axioms Cameron.PartialPerm.ofOption
#print axioms Cameron.PartialPerm.ofOption_value
#print axioms Cameron.PartialPerm.extends_iff_value
#print axioms Cameron.EdgeSystem.actualInstance
#print axioms Cameron.EdgeSystem.actualInstance_value
#print axioms Cameron.EdgeSystem.actual_rel_iff
#print axioms Cameron.EdgeSystem.actual_completion_iff
#print axioms Cameron.EdgeSystem.actual_instance_deficit
#print axioms Cameron.EdgeSystem.actual_instance_identity
#print axioms Cameron.EdgeSystem.actual_valid_unique
#print axioms Cameron.EdgeSystem.actual_feasible_iff
#print axioms Cameron.EdgeSystem.actualParsimoniousEquiv
#print axioms Cameron.EdgeSystem.actual_parsimonious_count
#print axioms Cameron.EdgeSystem.actualCommonHoleEquiv
#print axioms Cameron.EdgeSystem.actual_common_hole_count
#print axioms Cameron.EdgeSystem.actual_markers_always_defined
#print axioms Cameron.EdgeSystem.commonHole_nonTotal_exact
#print axioms Cameron.EdgeSystem.commonHole_deficit_exact
#print axioms Cameron.EdgeSystem.c_is_total
#print axioms Cameron.EdgeSystem.identity_is_total
