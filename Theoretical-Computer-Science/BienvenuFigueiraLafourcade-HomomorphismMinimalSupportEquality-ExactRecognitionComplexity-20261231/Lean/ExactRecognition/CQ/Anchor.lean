import CQ.Certificate
namespace CQ
open Finset
set_option linter.unusedSectionVars false
noncomputable section
variable {R V C:Type*} [DecidableEq R] [Fintype V] [DecidableEq V] [DecidableEq C]

abbrev Template (R C:Type*) := R × List (Option C)

def template (a:Atom R V C):Template R C :=
  (a.1,a.2.map (Sum.elim (fun _=>none) some))

def vars (a:Atom R V C):Finset V := (a.2.filterMap (Sum.elim some (fun _=>none))).toFinset

def constants (a:Atom R V C):Finset C := (a.2.filterMap (Sum.elim (fun _=>none) some)).toFinset

def queryConstants (q:Query R V C):Finset C := q.biUnion constants

@[simp] theorem mem_vars (a:Atom R V C) (x:V) : x∈vars a ↔ Sum.inl x∈a.2 := by
  simp [vars,List.mem_filterMap]

@[simp] theorem mem_constants (a:Atom R V C) (c:C) : c∈constants a ↔ Sum.inr c∈a.2 := by
  simp [constants,List.mem_filterMap]

theorem vars_card_le (a:Atom R V C) : (vars a).card≤a.2.length := by
  unfold vars
  exact le_trans (List.toFinset_card_le _) (List.length_filterMap_le _ _)

theorem template_const_ground (a b:Atom R V C) (c:C) (h:template a=template b) :
    ground (fun _=>c) a=ground (fun _=>c) b := by
  have he : ground (fun _=>c) a=((template a).1, (template a).2.map (fun x=>x.getD c)) := by
    cases a
    simp [ground,template,term,List.map_map,Function.comp_def,Sum.elim]
  have hf : ground (fun _=>c) b=((template b).1,(template b).2.map (fun x=>x.getD c)) := by
    cases b
    simp [ground,template,term,List.map_map,Function.comp_def,Sum.elim]
  rw [he,hf,h]

theorem ground_update_avoid (a:Atom R V C) (h:V→C) (x:V) (b:C) (hn:x∉vars a) :
    ground (Function.update h x b) a=ground h a := by
  unfold ground
  congr 1
  apply List.map_congr_left
  intro t ht
  cases t with
  | inr _ => rfl
  | inl y =>
    have hy:y≠x:=by intro he; subst y; exact hn ((mem_vars _ _).mpr ht)
    simp [term,Function.update_of_ne hy]

def templates (q:Query R V C):Finset (Template R C) := q.image template

def anchors (q:Query R V C) (t:Template R C):Finset V := by
  classical
  exact univ.filter (fun x=>∀ a∈q,template a=t→x∈vars a)

def Anchored (q:Query R V C):Prop := ∀ x:V,∃ t∈templates q,x∈anchors q t

theorem source_anchor (q:Query R V C) (a b:C) (hab:a≠b) (hf:ComparableFree q) :
    Anchored q := by
  classical
  intro x
  by_contra hn
  let h:V→C:=fun _=>a
  let g:V→C:=Function.update h x b
  have hne:h≠g:=by
    intro he; have hh:=congrFun he x
    simp [h,g] at hh
    exact hab hh
  apply hne
  apply hf
  intro f hmem
  obtain ⟨u,hu,rfl⟩:=Finset.mem_image.mp hmem
  have ht:template u∈templates q:=Finset.mem_image_of_mem _ hu
  have hx:x∉anchors q (template u):=fun he=>hn ⟨template u,ht,he⟩
  have hex:∃ v∈q,template v=template u ∧ x∉vars v := by
    unfold anchors at hx
    simp at hx
    obtain ⟨r,l,hr,ht,hn⟩:=hx
    exact ⟨(r,l),hr,ht,by simpa using hn⟩
  obtain ⟨v,hv,htv,havoid⟩:=hex
  apply Finset.mem_image.mpr
  refine ⟨v,hv,?_⟩
  calc
    ground g v = ground h v := ground_update_avoid v h x b havoid
    _=ground h u:=template_const_ground v u a htv

theorem anchors_card (q:Query R V C) (t:Template R C) (ht:t∈templates q) :
    (anchors q t).card≤t.2.length := by
  obtain ⟨a,ha,he⟩:=Finset.mem_image.mp ht
  have hs:anchors q t⊆vars a:=by
    intro x hx
    have hx':∀ b∈q,template b=t→x∈vars b:=(Finset.mem_filter.mp hx).2
    exact hx' a ha he
  have hc:=le_trans (Finset.card_le_card hs) (vars_card_le a)
  have hlen : t.2.length=a.2.length := by rw [←he]; simp [template]
  rwa [hlen]

theorem anchor_variable_bound (q:Query R V C) (h:Anchored q) :
    Fintype.card V≤∑ t∈templates q,t.2.length := by
  have he : (univ:Finset V) ⊆ (templates q).biUnion (anchors q) := by
    intro x _
    obtain ⟨t,ht,hx⟩:=h x
    exact Finset.mem_biUnion.mpr ⟨t,ht,hx⟩
  calc
    Fintype.card V = (univ:Finset V).card:=by simp
    _ ≤ ((templates q).biUnion (anchors q)).card:=Finset.card_le_card he
    _ ≤ ∑ t∈templates q,(anchors q t).card:=Finset.card_biUnion_le
    _ ≤ ∑ t∈templates q,t.2.length:=Finset.sum_le_sum (anchors_card q)

theorem source_template_bound (q:Query R V C) (ho:Occurs q) (a b:C) (hab:a≠b)
    (h:Property q) : Fintype.card V≤∑ t∈templates q,t.2.length :=
  anchor_variable_bound q (source_anchor q a b hab ((certificate_iff q ho).mp h))

end
end CQ

#print axioms CQ.mem_vars
#print axioms CQ.mem_constants
#print axioms CQ.vars_card_le
#print axioms CQ.template_const_ground
#print axioms CQ.ground_update_avoid
#print axioms CQ.source_anchor
#print axioms CQ.anchors_card
#print axioms CQ.anchor_variable_bound
#print axioms CQ.source_template_bound
