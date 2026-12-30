import BalabanForest

namespace BalabanComplete
open BalabanForest
open scoped BigOperators
open Finset
noncomputable section
variable {p m B : ℕ} {w : Fin m→ℕ}

abbrev Pal := Named p ⊕ Base (p:=p) (B:=B) (w:=w)
abbrev PC := Vertex (p:=p) (B:=B) (w:=w) → Pal (p:=p) (B:=B) (w:=w)

def cb (j : Fin p) : Pal (p:=p) (B:=B) (w:=w) := .inl (some (.inl j))
def cq (j : Fin p) : Pal (p:=p) (B:=B) (w:=w) := .inl (some (.inr j))
def ch : Pal (p:=p) (B:=B) (w:=w) := .inl none
def cp (j : Fin p) (t : Fin (P (B:=B) w)) : Pal (p:=p) (B:=B) (w:=w) := .inr (.inl (j,t))
def cm (j : Fin p) (t : Fin B) : Pal (p:=p) (B:=B) (w:=w) := .inr (.inr (j,t))

abbrev Active (assign : Fin m→Fin p) (j : Fin p) := Σ i : {i : Fin m // assign i=j}, Fin (w i.val)
abbrev Inactive (assign : Fin m→Fin p) (j : Fin p) := Σ i : {i : Fin m // assign i≠j}, Fin (w i.val)

theorem active_card (assign : Fin m→Fin p) (j : Fin p)
    (h : ∑ i∈univ.filter (fun i=>assign i=j),w i=B) :
    Fintype.card (Active (w:=w) assign j)=B := by
  classical
  rw [Fintype.card_sigma]
  simp only [Fintype.card_fin]
  rw [←h]
  apply Finset.sum_bij (fun (i : {i : Fin m // assign i=j}) _=>i.val)
  · intro i hi; simp [i.property]
  · intro i hi u hu he; exact Subtype.ext he
  · intro i hi; simp only [mem_filter,mem_univ,true_and] at hi; exact ⟨⟨i,hi⟩,mem_univ _,rfl⟩
  · intros; rfl

theorem inactive_card (assign : Fin m→Fin p) (j : Fin p)
    (h : ∑ i∈univ.filter (fun i=>assign i=j),w i=B) :
    Fintype.card (Option (Inactive (w:=w) assign j))=P (B:=B) w := by
  classical
  have h1 : Fintype.card (Inactive (w:=w) assign j)=∑ i∈univ.filter (fun i=>assign i≠j),w i := by
    rw [Fintype.card_sigma]
    simp only [Fintype.card_fin]
    apply Finset.sum_bij (fun (i : {i : Fin m // assign i≠j}) _=>i.val)
    · intro i hi; simp [i.property]
    · intro i hi u hu he; exact Subtype.ext he
    · intro i hi; simp only [mem_filter,mem_univ,true_and] at hi; exact ⟨⟨i,hi⟩,mem_univ _,rfl⟩
    · intros; rfl
  have hsum := sum_filter_add_sum_filter_not (s:=univ) (p:=fun i : Fin m=>assign i=j) (f:=w)
  change (∑ i∈univ.filter (fun i=>assign i=j),w i)+(∑ i∈univ.filter (fun i=>assign i≠j),w i)=W w at hsum
  rw [h,←h1] at hsum
  rw [Fintype.card_option]
  unfold P
  omega

variable (assign : Fin m→Fin p) (hpack : ∀ j, ∑ i∈univ.filter (fun i=>assign i=j),w i=B)

def ae (j : Fin p) : Active (w:=w) assign j ≃ Fin B :=
  Fintype.equivOfCardEq (by rw [active_card assign j (hpack j),Fintype.card_fin])
def ie (j : Fin p) : Option (Inactive (w:=w) assign j) ≃ Fin (P (B:=B) w) :=
  Fintype.equivOfCardEq (by rw [inactive_card assign j (hpack j),Fintype.card_fin])

def itemColor (i : Fin m) (j : Fin p) (t : Fin (w i)) : Pal (p:=p) (B:=B) (w:=w) :=
  if h : assign i=j then cm j (ae assign hpack j ⟨⟨i,h⟩,t⟩)
  else cp j (ie assign hpack j (some ⟨⟨i,h⟩,t⟩))

def dummyColor (j : Fin p) : Pal (p:=p) (B:=B) (w:=w) :=
  cp j (ie assign hpack j none)

theorem item_anon (i : Fin m) (j : Fin p) (t : Fin (w i)) :
    ∃ a : Base (p:=p) (B:=B) (w:=w),itemColor assign hpack i j t=.inr a := by
  unfold itemColor
  split <;> exact ⟨_,rfl⟩

theorem item_col_active (i : Fin m) (j : Fin p) (t : Fin (w i)) (h : assign i=j) :
    itemColor assign hpack i j t=cm j (ae assign hpack j ⟨⟨i,h⟩,t⟩) := by
  simp [itemColor,h]

theorem item_col_inactive (i : Fin m) (j : Fin p) (t : Fin (w i)) (h : assign i≠j) :
    itemColor assign hpack i j t=cp j (ie assign hpack j (some ⟨⟨i,h⟩,t⟩)) := by
  simp [itemColor,h]

theorem active_surj (j : Fin p) (t : Fin B) :
    ∃ i, ∃ u : Fin (w i), assign i=j ∧ itemColor assign hpack i j u=cm j t := by
  let a := (ae assign hpack j).symm t
  have he := (ae assign hpack j).apply_symm_apply t
  change ae assign hpack j a=t at he
  rcases h : a with ⟨⟨i,hi⟩,u⟩
  refine ⟨i,u,hi,?_⟩
  rw [item_col_active assign hpack i j u hi,←he,h]

theorem inactive_surj (j : Fin p) (t : Fin (P (B:=B) w)) :
    dummyColor assign hpack j=cp j t ∨ ∃ i,∃ u : Fin (w i), assign i≠j ∧ itemColor assign hpack i j u=cp j t := by
  let a := (ie assign hpack j).symm t
  have ha := (ie assign hpack j).apply_symm_apply t
  change ie assign hpack j a=t at ha
  cases h : a with
  | none =>
    left
    simp [dummyColor,←ha,h]
  | some a' =>
    obtain ⟨⟨i,hi⟩,u⟩ := a'
    right
    refine ⟨i,u,hi,?_⟩
    rw [item_col_inactive assign hpack i j u hi,←ha,h]

include hpack in
theorem pack_BW (j : Fin p) : B≤W w+1 := by
  have h := sum_le_sum_of_subset_of_nonneg (filter_subset (fun i : Fin m=>assign i=j) univ)
    (f:=w) (fun i _ _=>Nat.zero_le _)
  rw [hpack j] at h
  unfold W
  omega

theorem pal_card (hBW : B≤W w+1) :
    Fintype.card (Pal (p:=p) (B:=B) (w:=w))=K (p:=p) w := by
  simp [Pal,Fintype.card_sum,Fintype.card_option,Fintype.card_fin,Named,base_card (p:=p) (w:=w) hBW,K,R]
  omega

def baseForbidden (j : Fin p) (t : Fin (P (B:=B) w)) : Option (Option (Other j))→Pal (p:=p) (B:=B) (w:=w)
  | none=>cp j t
  | some none=>ch
  | some (some l)=>cb l.val

theorem baseForbidden_inj (j : Fin p) (t : Fin (P (B:=B) w)) :
    Function.Injective (baseForbidden j t) := by
  intro a b h
  cases a with
  | none => cases b with
    | none => rfl
    | some b => cases b <;> simp [baseForbidden,cp,ch,cb] at h
  | some a =>
    cases b with
    | none => cases a <;> simp [baseForbidden,cp,ch,cb] at h
    | some b =>
      cases a <;> cases b <;> simp_all [baseForbidden,ch,cb,Subtype.ext_iff]

def itemForbidden (i : Fin m) (j : Fin p) (t : Fin (w i)) : Option Bool→Pal (p:=p) (B:=B) (w:=w)
  | none=>itemColor assign hpack i j t
  | some false=>cb j
  | some true=>cq j

theorem itemForbidden_inj (i : Fin m) (j : Fin p) (t : Fin (w i)) :
    Function.Injective (itemForbidden assign hpack i j t) := by
  obtain ⟨a,ha⟩ := item_anon assign hpack i j t
  intro x y h
  cases x with
  | none => cases y with
    | none => rfl
    | some y => cases y <;> simp [itemForbidden,cb,cq,ha] at h
  | some x =>
    cases y with
    | none => cases x <;> simp [itemForbidden,cb,cq,ha] at h
    | some y => cases x <;> cases y <;> simp_all [itemForbidden,cb,cq]

noncomputable def complementEquiv {T U : Type} [Fintype T] [Fintype U] (f : T→U)
    (hf : Function.Injective f) (n : ℕ) (hn : n=Fintype.card U-Fintype.card T) :
    Fin n ≃ {q : U // q∉Set.range f} := by
  classical
  apply Fintype.equivOfCardEq
  rw [Fintype.card_fin,Fintype.card_subtype_compl,←Fintype.card_congr (Equiv.ofInjective f hf)]
  exact hn

def baseLeafEq (j : Fin p) (t : Fin (P (B:=B) w)) :
    Fin (BL (p:=p) w) ≃ {q : Pal (p:=p) (B:=B) (w:=w) // q∉Set.range (baseForbidden j t)} :=
  complementEquiv (baseForbidden j t) (baseForbidden_inj j t) _
    (by rw [pal_card (p:=p) (w:=w) (pack_BW assign hpack j),Fintype.card_option,Fintype.card_option,other_card]; unfold BL; have h:=j.isLt; omega)

def itemLeafEq (i : Fin m) (j : Fin p) (t : Fin (w i)) :
    Fin (IL (p:=p) w) ≃ {q : Pal (p:=p) (B:=B) (w:=w) // q∉Set.range (itemForbidden assign hpack i j t)} :=
  complementEquiv (itemForbidden assign hpack i j t) (itemForbidden_inj assign hpack i j t) _
    (by rw [pal_card (p:=p) (w:=w) (pack_BW assign hpack j),Fintype.card_option,Fintype.card_bool]; rfl)

def ctrlLeafEq (j : Fin p) : Fin (A (p:=p) w) ≃ Base (p:=p) (B:=B) (w:=w) :=
  Fintype.equivOfCardEq (by rw [Fintype.card_fin,base_card (p:=p) (w:=w) (pack_BW assign hpack j)])

def palColor : PC (p:=p) (B:=B) (w:=w)
  | .bin j=>cb j
  | .ctrl j=>cq j
  | .star=>ch
  | .bp j t=>cp j t
  | .bm j t=>cm j t
  | .bl j t l=>(baseLeafEq assign hpack j t l).val
  | .sel i=>cq (assign i)
  | .it i j t=>itemColor assign hpack i j t
  | .il i j t l=>(itemLeafEq assign hpack i j t l).val
  | .dummy j=>dummyColor assign hpack j
  | .cl j l=>.inr (ctrlLeafEq assign hpack j l)

theorem pal_named (a : Named p) : palColor assign hpack (namedVertex a)=.inl a := by
  cases a with
  | none => rfl
  | some a => cases a <;> rfl

theorem pal_anchor_proper (u v : Vertex (p:=p) (B:=B) (w:=w))
    (hu : anchor u) (hv : anchor v) (hne : u≠v) :
    palColor assign hpack u≠palColor assign hpack v := by
  obtain ⟨a,rfl⟩ := anchor_range u hu
  obtain ⟨b,rfl⟩ := anchor_range v hv
  rw [pal_named,pal_named]
  intro he
  exact hne (congrArg namedVertex (Sum.inl.inj he))

theorem base_leaf_ne_own (j : Fin p) (t : Fin (P (B:=B) w)) (l : Fin (BL (p:=p) w)) :
    palColor assign hpack (.bl j t l)≠cp j t := by
  intro h
  exact (baseLeafEq assign hpack j t l).property ⟨none,h.symm⟩

theorem item_leaf_ne_own (i : Fin m) (j : Fin p) (t : Fin (w i)) (l : Fin (IL (p:=p) w)) :
    palColor assign hpack (.il i j t l)≠itemColor assign hpack i j t := by
  intro h
  exact (itemLeafEq assign hpack i j t l).property ⟨none,h.symm⟩

theorem item_leaf_ne_ctrl (i : Fin m) (j : Fin p) (t : Fin (w i)) (l : Fin (IL (p:=p) w)) :
    palColor assign hpack (.il i j t l)≠cq j := by
  intro h
  exact (itemLeafEq assign hpack i j t l).property ⟨some true,h.symm⟩

theorem pal_link_proper (u v : Vertex (p:=p) (B:=B) (w:=w))
    (h : link u v) : palColor assign hpack u≠palColor assign hpack v := by
  cases u <;> cases v <;> simp [link] at h
  all_goals try simp [palColor,cp,cm,cb,cq,ch,dummyColor]
  case bl.bp j t l j' t' =>
    obtain ⟨rfl,rfl⟩ := h
    exact base_leaf_ne_own assign hpack j t l
  case it.bin i j t j' =>
    subst j'
    obtain ⟨a,ha⟩ := item_anon assign hpack i j t
    simp [ha]
  case it.sel i j t i' =>
    subst i'
    obtain ⟨a,ha⟩ := item_anon assign hpack i j t
    simp [ha]
  case il.ctrl i j t l j' =>
    subst j'
    exact item_leaf_ne_ctrl assign hpack i j t l
  case il.it i j t l i' j' t' =>
    obtain ⟨h1,h2,h3⟩ := h
    subst i'; subst j'; subst t'
    exact item_leaf_ne_own assign hpack i j t l

theorem pal_proper (u v : Vertex (p:=p) (B:=B) (w:=w))
    (h : Adj u v) : palColor assign hpack u≠palColor assign hpack v := by
  rcases h with ⟨hu,hv,hne⟩|h|h
  · exact pal_anchor_proper assign hpack u v hu hv hne
  · exact pal_link_proper assign hpack u v h
  · exact Ne.symm (pal_link_proper assign hpack v u h)

def PWitness (c : PC (p:=p) (B:=B) (w:=w)) (v : Vertex (p:=p) (B:=B) (w:=w)) :=
  ∀ q, q≠c v→∃ u,Adj v u ∧ c u=q

theorem named_neighbor (v : Vertex (p:=p) (B:=B) (w:=w)) (hv : anchor v)
    (a : Named p) (ha : (.inl a : Pal (p:=p) (B:=B) (w:=w))≠palColor assign hpack v) :
    ∃ u,Adj v u ∧ palColor assign hpack u=.inl a := by
  refine ⟨namedVertex a,?_,pal_named assign hpack a⟩
  apply Or.inl
  refine ⟨hv,named_anchor a,?_⟩
  intro he
  apply ha
  rw [he,pal_named]

theorem star_witness : PWitness (palColor assign hpack) .star := by
  intro q hq
  cases q with
  | inl a => exact named_neighbor assign hpack .star trivial a hq
  | inr a =>
    cases a with
    | inl a => exact ⟨.bp a.1 a.2,by simp [Adj,anchor,link],rfl⟩
    | inr a => exact ⟨.bm a.1 a.2,by simp [Adj,anchor,link],rfl⟩

theorem ctrl_witness (j : Fin p) : PWitness (palColor assign hpack) (.ctrl j) := by
  intro q hq
  cases q with
  | inl a => exact named_neighbor assign hpack (.ctrl j) trivial a hq
  | inr a =>
    refine ⟨.cl j ((ctrlLeafEq assign hpack j).symm a),by simp [Adj,anchor,link],?_⟩
    change Sum.inr (ctrlLeafEq assign hpack j ((ctrlLeafEq assign hpack j).symm a))=Sum.inr a
    rw [Equiv.apply_symm_apply]

theorem bin_witness (j : Fin p) : PWitness (palColor assign hpack) (.bin j) := by
  intro q hq
  cases q with
  | inl a => exact named_neighbor assign hpack (.bin j) trivial a hq
  | inr a =>
    cases a with
    | inl a =>
      obtain ⟨l,t⟩ := a
      by_cases h : l=j
      · subst l
        rcases inactive_surj assign hpack j t with h|⟨i,u,_,h⟩
        · exact ⟨.dummy j,by simp [Adj,anchor,link],h⟩
        · exact ⟨.it i j u,by simp [Adj,anchor,link],h⟩
      · exact ⟨.bp l t,by simp [Adj,anchor,link,h],rfl⟩
    | inr a =>
      obtain ⟨l,t⟩ := a
      by_cases h : l=j
      · subst l
        obtain ⟨i,u,_,h⟩ := active_surj assign hpack j t
        exact ⟨.it i j u,by simp [Adj,anchor,link],h⟩
      · exact ⟨.bm l t,by simp [Adj,anchor,link,h],rfl⟩

theorem base_plus_witness (j : Fin p) (t : Fin (P (B:=B) w)) :
    PWitness (palColor assign hpack) (.bp j t) := by
  intro q hq
  by_cases h : q∈Set.range (baseForbidden j t)
  · obtain ⟨a,ha⟩ := h
    cases a with
    | none => exact False.elim (hq ha.symm)
    | some a =>
      cases a with
      | none => exact ⟨.star,by simp [Adj,anchor,link],ha⟩
      | some l => exact ⟨.bin l.val,by simp [Adj,anchor,link,Ne.symm l.property],ha⟩
  · let l := (baseLeafEq assign hpack j t).symm ⟨q,h⟩
    refine ⟨.bl j t l,by simp [Adj,anchor,link],?_⟩
    change (baseLeafEq assign hpack j t l).val=q
    exact congrArg Subtype.val ((baseLeafEq assign hpack j t).apply_symm_apply ⟨q,h⟩)

theorem active_item_witness (i : Fin m) (j : Fin p) (t : Fin (w i)) (hi : assign i=j) :
    PWitness (palColor assign hpack) (.it i j t) := by
  intro q hq
  by_cases h : q∈Set.range (itemForbidden assign hpack i j t)
  · obtain ⟨a,ha⟩ := h
    cases a with
    | none => exact False.elim (hq ha.symm)
    | some a =>
      cases a with
      | false => exact ⟨.bin j,by simp [Adj,anchor,link],ha⟩
      | true => exact ⟨.sel i,by simp [Adj,anchor,link],by simpa [palColor,hi,itemForbidden] using ha⟩
  · let l := (itemLeafEq assign hpack i j t).symm ⟨q,h⟩
    refine ⟨.il i j t l,by simp [Adj,anchor,link],?_⟩
    change (itemLeafEq assign hpack i j t l).val=q
    exact congrArg Subtype.val ((itemLeafEq assign hpack i j t).apply_symm_apply ⟨q,h⟩)

theorem every_palette_witness (q : Pal (p:=p) (B:=B) (w:=w)) :
    ∃ v,palColor assign hpack v=q ∧ PWitness (palColor assign hpack) v := by
  cases q with
  | inl a =>
    cases a with
    | none => exact ⟨.star,rfl,star_witness assign hpack⟩
    | some a =>
      cases a with
      | inl j => exact ⟨.bin j,rfl,bin_witness assign hpack j⟩
      | inr j => exact ⟨.ctrl j,rfl,ctrl_witness assign hpack j⟩
  | inr a =>
    cases a with
    | inl a => exact ⟨.bp a.1 a.2,rfl,base_plus_witness assign hpack a.1 a.2⟩
    | inr a =>
      obtain ⟨i,u,hi,he⟩ := active_surj assign hpack a.1 a.2
      exact ⟨.it i a.1 u,he,active_item_witness assign hpack i a.1 u hi⟩

include hpack in
/-- Completeness of the actual finite graph construction. -/
theorem exact_packing_complete (hp : 2≤p) :
    ∃ c : Coloring (p:=p) (B:=B) (w:=w), BColor c := by
  let j : Fin p := ⟨0,by omega⟩
  let e : Pal (p:=p) (B:=B) (w:=w) ≃ Color (p:=p) (w:=w) :=
    Fintype.equivOfCardEq (by rw [pal_card (pack_BW assign hpack j),Fintype.card_fin])
  let c : Coloring (p:=p) (B:=B) (w:=w) := fun v=>e (palColor assign hpack v)
  refine ⟨c,?_,?_⟩
  · intro u v h he
    exact pal_proper assign hpack u v h (e.injective he)
  · intro q
    obtain ⟨v,hv,hw⟩ := every_palette_witness assign hpack (e.symm q)
    refine ⟨v,?_,?_⟩
    · change e (palColor assign hpack v)=q
      rw [hv,Equiv.apply_symm_apply]
    · intro q' hq'
      have hne : e.symm q'≠palColor assign hpack v := by
        intro he
        apply hq'
        change q'=e (palColor assign hpack v)
        rw [←he,Equiv.apply_symm_apply]
      obtain ⟨u,hu,hcol⟩ := hw (e.symm q') hne
      refine ⟨u,hu,?_⟩
      change e (palColor assign hpack u)=q'
      rw [hcol,Equiv.apply_symm_apply]

theorem exact_packing_iff (hp : 2≤p) (hB : 1≤B) (hW : W w=p*B) :
    (∃ c : Coloring (p:=p) (B:=B) (w:=w), BColor c) ↔
      ∃ f : Fin m→Fin p, ∀ j, ∑ i∈univ.filter (fun i=>f i=j),w i=B := by
  constructor
  · rintro ⟨c,hc⟩
    exact exact_packing_sound c hc hp hB hW
  · rintro ⟨f,hf⟩
    exact exact_packing_complete f hf hp

end
end BalabanComplete
#print axioms BalabanComplete.active_card
#print axioms BalabanComplete.inactive_card
#print axioms BalabanComplete.item_anon
#print axioms BalabanComplete.item_col_active
#print axioms BalabanComplete.item_col_inactive
#print axioms BalabanComplete.active_surj
#print axioms BalabanComplete.inactive_surj
#print axioms BalabanComplete.pack_BW
#print axioms BalabanComplete.pal_card
#print axioms BalabanComplete.baseForbidden_inj
#print axioms BalabanComplete.itemForbidden_inj
#print axioms BalabanComplete.pal_named
#print axioms BalabanComplete.pal_anchor_proper
#print axioms BalabanComplete.base_leaf_ne_own
#print axioms BalabanComplete.item_leaf_ne_own
#print axioms BalabanComplete.item_leaf_ne_ctrl
#print axioms BalabanComplete.pal_link_proper
#print axioms BalabanComplete.pal_proper
#print axioms BalabanComplete.named_neighbor
#print axioms BalabanComplete.star_witness
#print axioms BalabanComplete.ctrl_witness
#print axioms BalabanComplete.bin_witness
#print axioms BalabanComplete.base_plus_witness
#print axioms BalabanComplete.active_item_witness
#print axioms BalabanComplete.every_palette_witness
#print axioms BalabanComplete.exact_packing_complete
#print axioms BalabanComplete.exact_packing_iff
