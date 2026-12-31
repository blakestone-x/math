import CQ.Anchor
namespace CQ
open Finset
set_option linter.unusedSectionVars false
noncomputable section
variable {R V C:Type*} [DecidableEq R] [Fintype V] [DecidableEq V] [DecidableEq C]

def options (q:Query R V C):Finset (Option C) :=
  insert none ((queryConstants q).image some)

theorem options_card (q:Query R V C) : (options q).card=(queryConstants q).card+1 := by
  unfold options
  rw [Finset.card_insert_of_notMem,Finset.card_image_of_injective]
  · exact Option.some_injective _
  · simp

theorem template_member_option (q:Query R V C) (t:Template R C) (ht:t∈templates q)
    (c:Option C) (hc:c∈t.2) : c∈options q := by
  obtain ⟨a,ha,rfl⟩:=Finset.mem_image.mp ht
  have hc':=List.mem_map.mp hc
  obtain ⟨u,hu,he⟩:=hc'
  cases u with
  | inl x =>
    change none=c at he
    subst c; simp [options]
  | inr b =>
    change some b=c at he
    subst c
    apply Finset.mem_insert_of_mem
    apply Finset.mem_image_of_mem
    exact Finset.mem_biUnion.mpr ⟨a,ha,(mem_constants _ _).mpr hu⟩

def fiber (q:Query R V C) (r:R):Finset (Template R C) :=
  (templates q).filter (fun t=>t.1=r)

theorem fiber_card (q:Query R V C) (arity:R→ℕ)
    (ha:∀ a∈q,a.2.length=arity a.1) (r:R) :
    (fiber q r).card≤((queryConstants q).card+1)^arity r := by
  have hlen (t:↑(fiber q r)): t.val.2.length=arity r := by
    obtain ⟨ht,hr⟩:=Finset.mem_filter.mp t.property
    obtain ⟨a,hq,he⟩:=Finset.mem_image.mp ht
    have hl:=ha a hq
    have h1 : a.1=r := by rw [←hr,←he]; rfl
    rw [←he]
    simpa [template,h1] using hl
  let f:↑(fiber q r)→Fin (arity r)→↑(options q) := fun t i=>
    ⟨t.val.2.get ⟨i.val,by rw [hlen t]; exact i.isLt⟩,
      template_member_option q _ (Finset.mem_filter.mp t.property).1 _
        (List.get_mem _ _)⟩
  have hi:Function.Injective f := by
    intro t u he
    apply Subtype.ext
    apply Prod.ext
    · exact (Finset.mem_filter.mp t.property).2.trans (Finset.mem_filter.mp u.property).2.symm
    · apply List.ext_get ((hlen t).trans (hlen u).symm)
      intro i ht hu
      let j:Fin (arity r):=⟨i,by rw [←hlen t]; exact ht⟩
      exact congrArg Subtype.val (congrFun he j)
  have hh:=Fintype.card_le_of_injective f hi
  simpa [Fintype.card_fun,Fintype.card_coe,options_card] using hh

def usedRelations (q:Query R V C):Finset R := q.image Prod.fst

def L (q:Query R V C) (arity:R→ℕ):ℕ :=
    ∑ r∈usedRelations q,arity r*((queryConstants q).card+1)^arity r

theorem sum_lengths_bound (q:Query R V C) (arity:R→ℕ)
    (ha:∀ a∈q,a.2.length=arity a.1) :
    ∑ t∈templates q,t.2.length≤L q arity := by
  have hmap (t:Template R C) (ht:t∈templates q):t.1∈usedRelations q := by
    obtain ⟨a,ha',rfl⟩:=Finset.mem_image.mp ht
    exact Finset.mem_image_of_mem Prod.fst ha'
  rw [←Finset.sum_fiberwise_of_maps_to hmap (fun t:Template R C=>t.2.length)]
  unfold L
  apply Finset.sum_le_sum
  intro r _
  have hl (t:Template R C) (ht:t∈fiber q r):t.2.length=arity r := by
    obtain ⟨ht,hr⟩:=Finset.mem_filter.mp ht
    obtain ⟨a,hq,he⟩:=Finset.mem_image.mp ht
    have h1:a.1=r:=by rw [←hr,←he]; rfl
    rw [←he]
    simpa [template,h1] using ha a hq
  change ∑ t∈fiber q r,t.2.length≤_
  rw [Finset.sum_const_nat hl,mul_comm]
  exact Nat.mul_le_mul_left _ (fiber_card q arity ha r)

theorem source_L_bound (q:Query R V C) (arity:R→ℕ)
    (ha:∀ a∈q,a.2.length=arity a.1) (ho:Occurs q) (a b:C) (hab:a≠b)
    (hp:Property q) : Fintype.card V≤L q arity :=
  le_trans (source_template_bound q ho a b hab hp) (sum_lengths_bound q arity ha)

end
end CQ

#print axioms CQ.options_card
#print axioms CQ.template_member_option
#print axioms CQ.fiber_card
#print axioms CQ.sum_lengths_bound
#print axioms CQ.source_L_bound
