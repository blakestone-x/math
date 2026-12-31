import OddCliqueTree
open scoped BigOperators
namespace OddCliqueLift
noncomputable section
open OddCliqueTree
variable {B:Type*} [DecidableEq B]
abbrev Vertex (B:Type*) := B×Bool
def liftedEnd (right:B→Bool) (chosen:B→B×B) (e:B×B) (b:B) : Vertex B :=
  (b,right b && decide (e=chosen b))
def liftedEdge (right:B→Bool) (chosen:B→B×B) (e:B×B) : Vertex B×Vertex B :=
  (liftedEnd right chosen e e.1,liftedEnd right chosen e e.2)
theorem lift_projection (right:B→Bool) (chosen:B→B×B) (e:B×B) :
    ((liftedEdge right chosen e).1.1,(liftedEdge right chosen e).2.1)=e := by cases e;rfl
theorem lift_injective (right:B→Bool) (chosen:B→B×B) : Function.Injective (liftedEdge right chosen) := by
  intro e f h
  simpa only [lift_projection] using congrArg (fun g:Vertex B×Vertex B=>(g.1.1,g.2.1)) h
theorem incidence_right (right:B→Bool) (chosen:B→B×B) (e:B×B) (b:B) :
    incidence (b,true) (liftedEdge right chosen e)=(if right b=true ∧ e=chosen b then incidence b e else 0) := by
  rcases e with ⟨u,v⟩
  by_cases hu:u=b <;> by_cases hv:v=b
  all_goals
    simp only [incidence,liftedEdge,liftedEnd,Prod.mk.injEq]
    simp [hu,hv]
    all_goals split_ifs <;> omega
theorem incidence_total (right:B→Bool) (chosen:B→B×B) (e:B×B) (b:B) :
    incidence (b,false) (liftedEdge right chosen e)+incidence (b,true) (liftedEdge right chosen e)=incidence b e := by
  rcases e with ⟨u,v⟩
  by_cases hu:u=b <;> by_cases hv:v=b
  all_goals
    simp only [incidence,liftedEdge,liftedEnd,Prod.mk.injEq]
    simp [hu,hv]
    all_goals cases right b
    all_goals simp
    all_goals split_ifs <;> omega
theorem degree_lift_total (right:B→Bool) (chosen:B→B×B) (E:List (B×B)) (b:B) :
    degree (E.map (liftedEdge right chosen)) (b,false)+degree (E.map (liftedEdge right chosen)) (b,true)=degree E b := by
  induction E with
  | nil => simp
  | cons e E ih =>
    simp only [List.map_cons,degree_cons]
    have he:=incidence_total right chosen e b
    omega
theorem degree_lift_right (right:B→Bool) (chosen:B→B×B) (E:List (B×B)) (b:B) (hN:E.Nodup) :
    degree (E.map (liftedEdge right chosen)) (b,true)=
      if right b=true ∧ chosen b∈E then incidence b (chosen b) else 0 := by
  induction E with
  | nil => simp
  | cons e E ih =>
    obtain ⟨he,hE⟩:=List.nodup_cons.1 hN
    simp only [List.map_cons,degree_cons,incidence_right,ih hE,List.mem_cons]
    by_cases h:e=chosen b
    · subst e
      simp [he]
    · simp [h,Ne.symm h]
theorem selected_right_degree (right:B→Bool) (chosen:B→B×B) {S:Finset B} {E:List (B×B)}
    (h:TreeOn S E) (b:B) (hc:chosen b∈E) (hi:(chosen b).1=b∨(chosen b).2=b) :
    degree (E.map (liftedEdge right chosen)) (b,true)=(right b).toNat := by
  rw [degree_lift_right right chosen E b (tree_no_duplicate h).1]
  have hn:incidence b (chosen b)=1 := by
    have he: (chosen b).1≠(chosen b).2:=(edge_supported h _ hc).2.2
    rcases hi with hh|hh
    · have h2:(chosen b).2≠b:=fun hh2=>he (hh.trans hh2.symm)
      simp [incidence,hh,h2]
    · have h1:(chosen b).1≠b:=fun hh1=>he (hh1.trans hh.symm)
      simp [incidence,hh,h1]
  rw [hn]
  cases right b <;> simp [hc]

def pairEdge (b:B) : Vertex B×Vertex B := ((b,false),(b,true))
omit [DecidableEq B] in
theorem pairEdge_injective : Function.Injective (pairEdge (B:=B)) := by
  intro i j h
  exact congrArg (fun e:Vertex B×Vertex B=>e.1.1) h
theorem incidence_pair (b c:B) (s:Bool) : incidence (b,s) (pairEdge c)=(if c=b then 1 else 0) := by
  cases s <;> by_cases h:c=b <;> simp [incidence,pairEdge,Prod.ext_iff,h]
theorem degree_pair_list (L:List B) (hN:L.Nodup) (b:B) (s:Bool) :
    degree (L.map pairEdge) (b,s)=(if b∈L then 1 else 0) := by
  induction L with
  | nil => simp
  | cons c L ih =>
    obtain ⟨hc,hL⟩:=List.nodup_cons.1 hN
    simp only [List.map_cons,degree_cons,incidence_pair,ih hL,List.mem_cons]
    by_cases h:c=b
    · subst c
      simp [hc]
    · simp [h,Ne.symm h]
section Finite
variable [Fintype B]
def matchedBlocks (paired:B→Bool) : Finset B := Finset.univ.filter (fun b=>paired b=true)
def matchingEdges (paired:B→Bool) : List (Vertex B×Vertex B) := (matchedBlocks paired).toList.map pairEdge
def allVertices (paired:B→Bool) : Finset (Vertex B) :=
  Finset.univ.filter (fun v=>v.2=false∨paired v.1=true)
omit [DecidableEq B] in
theorem active_iff (paired:B→Bool) (v:Vertex B) : v∈allVertices paired↔v.2=false∨paired v.1=true := by simp [allVertices]
omit [DecidableEq B] in
theorem pair_mem_iff (paired:B→Bool) (b:B) : pairEdge b∈matchingEdges paired↔paired b=true := by
  simp only [matchingEdges,List.mem_map,Finset.mem_toList,matchedBlocks,Finset.mem_filter,Finset.mem_univ,true_and]
  constructor
  · rintro ⟨c,hc,h⟩
    have he:=pairEdge_injective h
    exact he ▸ hc
  · intro h;exact ⟨b,h,rfl⟩
omit [DecidableEq B] in
theorem matching_mem (paired:B→Bool) (e:Vertex B×Vertex B) :
    e∈matchingEdges paired↔∃ b,paired b=true∧e=pairEdge b := by
  simp only [matchingEdges,List.mem_map,Finset.mem_toList,matchedBlocks,Finset.mem_filter,Finset.mem_univ,true_and]
  constructor
  · rintro ⟨b,hb,he⟩;exact ⟨b,hb,he.symm⟩
  · rintro ⟨b,hb,rfl⟩;exact ⟨b,hb,rfl⟩
theorem matching_degree (paired:B→Bool) (b:B) (s:Bool) :
    degree (matchingEdges paired) (b,s)=(paired b).toNat := by
  rw [matchingEdges,degree_pair_list _ (Finset.nodup_toList _)]
  simp [matchedBlocks]
  cases paired b <;> rfl
omit [DecidableEq B] in
theorem matching_nodup (paired:B→Bool) : (matchingEdges paired).Nodup :=
    (Finset.nodup_toList _).map pairEdge_injective
theorem active_card (paired:B→Bool) :
    (allVertices paired).card=Fintype.card B+(matchedBlocks paired).card := by
  classical
  let f: B↪Vertex B := ⟨fun b=>(b,false),fun _ _ h=>congrArg Prod.fst h⟩
  let g: B↪Vertex B := ⟨fun b=>(b,true),fun _ _ h=>congrArg Prod.fst h⟩
  have he:allVertices paired=Finset.univ.map f∪(matchedBlocks paired).map g := by
    ext v
    rcases v with ⟨b,s⟩
    cases s <;> simp [allVertices,matchedBlocks,f,g,Finset.mem_map,Prod.ext_iff]
  have hd:Disjoint (Finset.univ.map f) ((matchedBlocks paired).map g) := by
    rw [Finset.disjoint_left]
    intro v hv1 hv2
    obtain ⟨b,_,rfl⟩:=Finset.mem_map.1 hv1
    obtain ⟨c,_,h⟩:=Finset.mem_map.1 hv2
    exact Bool.noConfusion (congrArg Prod.snd h)
  rw [he,Finset.card_union_of_disjoint hd,Finset.card_map,Finset.card_map,Finset.card_univ]

def liftedGraph (paired right:B→Bool) (chosen:B→B×B) (E:List (B×B)) :
    List (Vertex B×Vertex B) := matchingEdges paired++E.map (liftedEdge right chosen)
theorem pair_in_graph (paired right:B→Bool) (chosen:B→B×B) (E:List (B×B)) (b:B) (hb:paired b=true) :
    pairEdge b∈liftedGraph paired right chosen E := List.mem_append_left _ ((pair_mem_iff paired b).2 hb)
theorem within_block (paired right:B→Bool) (chosen:B→B×B) (E:List (B×B)) (b:B) (s t:Bool)
    (hs:(b,s)∈allVertices paired) (ht:(b,t)∈allVertices paired) :
    Walk (liftedGraph paired right chosen E) (b,s) (b,t) := by
  cases s <;> cases t
  · exact Walk.nil _
  · have hb:paired b=true := by simpa [active_iff] using ht
    exact Walk.cons (Or.inl (pair_in_graph paired right chosen E b hb)) (Walk.nil _)
  · have hb:paired b=true := by simpa [active_iff] using hs
    exact Walk.cons (Or.inr (pair_in_graph paired right chosen E b hb)) (Walk.nil _)
  · exact Walk.nil _
theorem lifted_end_active (paired right:B→Bool) (chosen:B→B×B)
    (hr:∀ b,right b=true→paired b=true) (e:B×B) (b:B) :
    liftedEnd right chosen e b∈allVertices paired := by
  rw [active_iff]
  unfold liftedEnd
  by_cases hb:right b=true
  · exact Or.inr (hr b hb)
  · left
    have hb':right b=false:=Bool.eq_false_iff.2 hb
    simp [hb']
theorem lift_edge_mem (paired right:B→Bool) (chosen:B→B×B) (E:List (B×B)) (e:B×B) (he:e∈E) :
    liftedEdge right chosen e∈liftedGraph paired right chosen E :=
  List.mem_append_right _ (List.mem_map.2 ⟨e,he,rfl⟩)
theorem lift_walk (paired right:B→Bool) (chosen:B→B×B) (E:List (B×B))
    (hr:∀ b,right b=true→paired b=true) {u v:B} (h:Walk E u v) (s t:Bool)
    (hs:(u,s)∈allVertices paired) (ht:(v,t)∈allVertices paired) :
    Walk (liftedGraph paired right chosen E) (u,s) (v,t) := by
  induction h generalizing s with
  | nil u => exact within_block paired right chosen E u s t hs ht
  | @cons u v w he htail ih =>
    rcases he with he|he
    · let e := (u,v)
      let a := liftedEnd right chosen e u
      let b := liftedEnd right chosen e v
      have ha:a∈allVertices paired:=lifted_end_active paired right chosen hr e u
      have hb:b∈allVertices paired:=lifted_end_active paired right chosen hr e v
      have h1:Walk (liftedGraph paired right chosen E) (u,s) a :=
        within_block paired right chosen E u s a.2 hs ha
      have h2:Walk (liftedGraph paired right chosen E) a b :=
        Walk.cons (Or.inl (lift_edge_mem paired right chosen E e he)) (Walk.nil _)
      have h3:Walk (liftedGraph paired right chosen E) b (w,t) := ih b.2 hb ht
      exact walk_trans h1 (walk_trans h2 h3)
    · let e := (v,u)
      let a := liftedEnd right chosen e u
      let b := liftedEnd right chosen e v
      have ha:a∈allVertices paired:=lifted_end_active paired right chosen hr e u
      have hb:b∈allVertices paired:=lifted_end_active paired right chosen hr e v
      have h1:Walk (liftedGraph paired right chosen E) (u,s) a :=
        within_block paired right chosen E u s a.2 hs ha
      have h2:Walk (liftedGraph paired right chosen E) a b :=
        Walk.cons (Or.inr (lift_edge_mem paired right chosen E e he)) (Walk.nil _)
      have h3:Walk (liftedGraph paired right chosen E) b (w,t) := ih b.2 hb ht
      exact walk_trans h1 (walk_trans h2 h3)
theorem lifted_connected (paired right:B→Bool) (chosen:B→B×B) (E:List (B×B))
    (h:TreeOn Finset.univ E) (hr:∀ b,right b=true→paired b=true) :
    ∀ u∈allVertices paired,∀ v∈allVertices paired,Walk (liftedGraph paired right chosen E) u v := by
  rintro ⟨u,s⟩ hu ⟨v,t⟩ hv
  exact lift_walk paired right chosen E hr (tree_connected h u (Finset.mem_univ _) v (Finset.mem_univ _)) s t hu hv
theorem lifted_count (paired right:B→Bool) (chosen:B→B×B) (E:List (B×B))
    (h:TreeOn Finset.univ E) :
    (liftedGraph paired right chosen E).length+1=(allVertices paired).card := by
  have hh:=tree_edge_count h
  rw [Finset.card_univ] at hh
  rw [active_card]
  simp [liftedGraph,matchingEdges]
  omega
theorem lifted_supported (paired right:B→Bool) (chosen:B→B×B) (E:List (B×B))
    (h:TreeOn Finset.univ E) (hr:∀ b,right b=true→paired b=true) :
    ∀ e∈liftedGraph paired right chosen E,e.1∈allVertices paired∧e.2∈allVertices paired∧e.1≠e.2 := by
  intro e he
  rcases List.mem_append.1 he with he|he
  · obtain ⟨b,hb,rfl⟩:=(matching_mem paired e).1 he
    simp [pairEdge,active_iff,hb]
  · obtain ⟨g,hg,rfl⟩:=List.mem_map.1 he
    refine ⟨lifted_end_active paired right chosen hr _ _,lifted_end_active paired right chosen hr _ _,?_⟩
    intro he
    exact (edge_supported h _ hg).2.2 (congrArg Prod.fst he)

def projection (e:Vertex B×Vertex B) : B×B := (e.1.1,e.2.1)
omit [DecidableEq B] [Fintype B] in
theorem project_pair (b:B) : projection (pairEdge b)=(b,b) := rfl
omit [Fintype B] in
theorem project_lift (right:B→Bool) (chosen:B→B×B) (e:B×B) :
    projection (liftedEdge right chosen e)=e := lift_projection right chosen e
omit [DecidableEq B] [Fintype B] in
theorem project_swap (e:Vertex B×Vertex B) : projection e.swap=(projection e).swap := rfl
theorem lifted_nodup (paired right:B→Bool) (chosen:B→B×B) (E:List (B×B))
    (h:TreeOn Finset.univ E) : (liftedGraph paired right chosen E).Nodup := by
  apply List.nodup_append.2
  refine ⟨matching_nodup paired,(tree_no_duplicate h).1.map (lift_injective right chosen),?_⟩
  intro x hx y hy he
  obtain ⟨b,hb,rfl⟩:=(matching_mem paired x).1 hx
  obtain ⟨g,hg,rfl⟩:=List.mem_map.1 hy
  have hh:=congrArg projection he
  rw [project_pair,project_lift] at hh
  exact (edge_supported h g hg).2.2 (by rw [←hh])
theorem lifted_no_reverse (paired right:B→Bool) (chosen:B→B×B) (E:List (B×B))
    (h:TreeOn Finset.univ E) : ∀ e∈liftedGraph paired right chosen E,e.swap∉liftedGraph paired right chosen E := by
  intro e he hs
  rcases List.mem_append.1 he with he|he <;> rcases List.mem_append.1 hs with hs|hs
  · obtain ⟨b,hb,rfl⟩:=(matching_mem paired e).1 he
    obtain ⟨c,hc,hcc⟩:=(matching_mem paired _).1 hs
    have hh:=congrArg (fun g:Vertex B×Vertex B=>g.1.2) hcc
    simp [pairEdge] at hh
  · obtain ⟨b,hb,rfl⟩:=(matching_mem paired e).1 he
    obtain ⟨g,hg,hgg⟩:=List.mem_map.1 hs
    have hh:=congrArg projection hgg
    rw [project_lift,project_swap,project_pair] at hh
    exact (edge_supported h g hg).2.2 (by rw [hh];rfl)
  · obtain ⟨g,hg,rfl⟩:=List.mem_map.1 he
    obtain ⟨b,hb,hbb⟩:=(matching_mem paired _).1 hs
    have hh:=congrArg projection hbb
    rw [project_swap,project_lift,project_pair] at hh
    exact (edge_supported h g hg).2.2 (by exact (congrArg Prod.snd hh).trans (congrArg Prod.fst hh).symm)
  · obtain ⟨g,hg,rfl⟩:=List.mem_map.1 he
    obtain ⟨f,hf,hff⟩:=List.mem_map.1 hs
    have hh:=congrArg projection hff
    rw [project_lift,project_swap,project_lift] at hh
    exact (tree_no_duplicate h).2 g hg (hh ▸ hf)
def SpanningTree (S:Finset (Vertex B)) (E:List (Vertex B×Vertex B)) : Prop :=
    E.Nodup ∧ (∀ e∈E,e.swap∉E) ∧ (∀ e∈E,e.1∈S∧e.2∈S∧e.1≠e.2) ∧
    E.length+1=S.card ∧ ∀ u∈S,∀ v∈S,Walk E u v
theorem lifted_tree (paired right:B→Bool) (chosen:B→B×B) (E:List (B×B))
    (h:TreeOn Finset.univ E) (hr:∀ b,right b=true→paired b=true) :
    SpanningTree (allVertices paired) (liftedGraph paired right chosen E) :=
  ⟨lifted_nodup paired right chosen E h,lifted_no_reverse paired right chosen E h,
    lifted_supported paired right chosen E h hr,lifted_count paired right chosen E h,
    lifted_connected paired right chosen E h hr⟩
def xorFlag (a b:Bool) : Bool := a != b
theorem xor_nat (a b:Bool) : ((xorFlag a b).toNat+b.toNat)%2=a.toNat := by cases a <;> cases b <;> decide
theorem xor_pair_parity (a b c:Bool) : ((xorFlag a c).toNat+(xorFlag b c).toNat)%2=(a.toNat+b.toNat)%2 := by
  cases a <;> cases b <;> cases c <;> decide
omit [DecidableEq B] in
theorem flags_odd_count (left right:B→Bool) :
    (∑ b:B,flags left right b)%2=(oddBlocks left right).card%2 := by
  have he:∀ b:B,flags left right b=(if flags left right b=1 then 1 else 0)+2*(if flags left right b=2 then 1 else 0) := by
    intro b
    unfold flags
    cases left b <;> cases right b <;> decide
  have hc:(oddBlocks left right).card=∑ b:B,(if flags left right b=1 then 1 else 0) := by
    unfold oddBlocks;rw [←Finset.sum_filter];simp
  rw [Finset.sum_congr rfl (fun b _=>he b),Finset.sum_add_distrib,←Finset.mul_sum,←hc]
  omega
theorem clique_matching_suff (paired left right:B→Bool)
    (hcard:2≤Fintype.card B) (hvalid:∀ b,right b=true→paired b=true)
    (heven:(∑ b:B,flags left right b)%2=0)
    (hodd:∃ b,flags left right b=1) :
    ∃ E:List (Vertex B×Vertex B),SpanningTree (allVertices paired) E ∧
      (∀ b,paired b=true→pairEdge b∈E) ∧
      (∀ b,degree E (b,false)%2=(left b).toNat) ∧
      (∀ b,degree E (b,true)%2=(right b).toNat) := by
  classical
  let qr(b:B):=xorFlag (right b) (paired b)
  have hqr:∀ b,qr b=true→paired b=true := by
    intro b hh
    by_cases hp:paired b=true
    · exact hp
    · have hp':paired b=false:=Bool.eq_false_iff.2 hp
      have hright:right b=false:=Bool.eq_false_iff.2 (fun h=>hp (hvalid b h))
      simp [qr,xorFlag,hp',hright] at hh
  have hte:(oddBlocks left right).card%2=0 := (flags_odd_count left right).symm.trans heven
  have htp:0<(oddBlocks left right).card := by
    obtain ⟨b,hb⟩:=hodd
    exact Finset.card_pos.2 ⟨b,by simp [oddBlocks,hb]⟩
  obtain ⟨F,hF,hpar⟩:=parity_degree_tree left right hcard (by omega) hte
  have hpos:∀ b,0<degree F b:=fun b=>tree_positive_degree hF (by simpa using hcard) b (Finset.mem_univ _)
  choose chosen hc hinc using fun b=>edge_of_positive_degree F b (hpos b)
  let E:=liftedGraph paired qr chosen F
  refine ⟨E,lifted_tree paired qr chosen F hF hqr,fun b hb=>pair_in_graph paired qr chosen F b hb,?_,?_⟩
  · intro b
    have hr:=selected_right_degree qr chosen hF b (hc b) (hinc b)
    have ht:=degree_lift_total qr chosen F b
    have hp:=hpar b
    have hq:=xor_nat (right b) (paired b)
    have hf:=xor_pair_parity (left b) (right b) (paired b)
    have hl:=xor_nat (left b) (paired b)
    have hr':(qr b).toNat=(xorFlag (right b) (paired b)).toNat:=rfl
    dsimp [E,liftedGraph]
    rw [degree_append,matching_degree]
    rw [hr'] at hr
    unfold flags at hp
    omega
  · intro b
    dsimp [E,liftedGraph]
    rw [degree_append,matching_degree,selected_right_degree qr chosen hF b (hc b) (hinc b)]
    have hq:=xor_nat (right b) (paired b)
    change ((paired b).toNat+(xorFlag (right b) (paired b)).toNat)%2=(right b).toNat
    omega

omit [Fintype B] in
theorem projection_incidence (e:Vertex B×Vertex B) (b:B) :
    incidence (b,false) e+incidence (b,true) e=incidence b (projection e) := by
  rcases e with ⟨⟨u,s⟩,⟨v,t⟩⟩
  cases s <;> cases t <;> by_cases hu:u=b <;> by_cases hv:v=b <;>
    simp [incidence,projection,Prod.ext_iff,hu,hv]
omit [Fintype B] in
theorem projection_degree (E:List (Vertex B×Vertex B)) (b:B) :
    degree E (b,false)+degree E (b,true)=degree (E.map projection) b := by
  induction E with
  | nil => simp
  | cons e E ih =>
    simp only [List.map_cons,degree_cons]
    have hh:=projection_incidence e b
    omega
theorem full_degree_sum (E:List (B×B)) :
    ∑ b:B,degree E b=2*E.length := by
  induction E with
  | nil => simp
  | cons e E ih =>
    simp only [degree_cons,List.length_cons,Finset.sum_add_distrib,ih]
    unfold incidence
    rw [Finset.sum_add_distrib,Finset.sum_ite_eq,Finset.sum_ite_eq]
    simp
    omega
omit [DecidableEq B] [Fintype B] in
theorem walk_stays_block (E:List (Vertex B×Vertex B)) (b:B)
    (hn:∀ e∈E,e.1.1=b∨e.2.1=b→e.1.1=e.2.1) {u v:Vertex B}
    (h:Walk E u v) (hu:u.1=b) : v.1=b := by
  induction h with
  | nil => exact hu
  | @cons u v w he htail ih =>
    apply ih
    rcases he with he|he
    · exact (hn _ he (Or.inl hu)).symm.trans hu
    · exact (hn _ he (Or.inr hu)).trans hu
theorem cross_incidence_exists (paired:B→Bool) (E:List (Vertex B×Vertex B))
    (h:SpanningTree (allVertices paired) E) (hcard:2≤Fintype.card B) (b:B) :
    ∃ e∈E,(e.1.1=b∨e.2.1=b)∧e.1.1≠e.2.1 := by
  by_contra hn
  push Not at hn
  have hu:(b,false)∈allVertices paired:=by simp [active_iff]
  obtain ⟨c,hc,hcb⟩:=Finset.exists_mem_ne (by simpa using (show 1<Fintype.card B by omega)) b
  have hv:(c,false)∈allVertices paired:=by simp [active_iff]
  have hwalk:=h.2.2.2.2 _ hu _ hv
  exact hcb (walk_stays_block E b hn hwalk rfl)
theorem list_sum_two {A:Type*} (L:List A) (f:A→ℕ) (a b:A)
    (ha:a∈L) (hb:b∈L) (hn:a≠b) :
    f a+f b≤(L.map f).sum := by
  induction L with
  | nil => simp at ha
  | cons c L ih =>
    simp only [List.map_cons,List.sum_cons]
    by_cases hca:a=c
    · subst c
      have hb':b∈L:=(List.mem_cons.1 hb).resolve_left (Ne.symm hn)
      have hh:f b≤(L.map f).sum:=List.single_le_sum (fun x _=>Nat.zero_le x) (f b) (List.mem_map.2 ⟨b,hb',rfl⟩)
      omega
    · have ha':a∈L:=(List.mem_cons.1 ha).resolve_left hca
      by_cases hcb:b=c
      · subst c
        have hh:f a≤(L.map f).sum:=List.single_le_sum (fun x _=>Nat.zero_le x) (f a) (List.mem_map.2 ⟨a,ha',rfl⟩)
        omega
      · have hb':b∈L:=(List.mem_cons.1 hb).resolve_left hcb
        have hh:=ih ha' hb'
        omega
theorem block_minimum (paired:B→Bool) (E:List (Vertex B×Vertex B))
    (h:SpanningTree (allVertices paired) E) (hcard:2≤Fintype.card B)
    (hm:∀ b,paired b=true→pairEdge b∈E) (b:B) :
    2*(paired b).toNat+1≤degree (E.map projection) b := by
  obtain ⟨e,he,hi,hne⟩:=cross_incidence_exists paired E h hcard b
  have hp:incidence b (projection e)=1 := by
    rcases hi with hh|hh
    · have h2:e.2.1≠b:=fun h2=>hne (hh.trans h2.symm)
      simp [incidence,projection,hh,h2]
    · have h1:e.1.1≠b:=fun h1=>hne (h1.trans hh.symm)
      simp [incidence,projection,hh,h1]
  cases hpair:paired b with
  | false =>
    have hh:=List.single_le_sum (fun x _=>Nat.zero_le x) (incidence b (projection e)) (List.mem_map.2 ⟨projection e,List.mem_map.2 ⟨e,he,rfl⟩,rfl⟩)
    change incidence b (projection e)≤degree (E.map projection) b at hh
    simp [hp] at hh
    simpa using hh
  | true =>
    have hm':pairEdge b∈E:=hm b hpair
    have hne':pairEdge b≠e:=by intro hh;rw [←hh] at hne;exact hne rfl
    have hh:=list_sum_two E (fun g=>incidence b (projection g)) (pairEdge b) e hm' he hne'
    have hpairI:incidence b (projection (pairEdge b))=2:=by rw [project_pair];simp [incidence]
    change incidence b (projection (pairEdge b))+incidence b (projection e)≤(E.map (fun g=>incidence b (projection g))).sum at hh
    rw [hpairI,hp] at hh
    simpa only [degree,List.map_map,Bool.toNat_true] using hh
theorem clique_matching_necessary (paired left right:B→Bool)
    (hcard:2≤Fintype.card B) (E:List (Vertex B×Vertex B))
    (h:SpanningTree (allVertices paired) E)
    (hm:∀ b,paired b=true→pairEdge b∈E)
    (hl:∀ b,degree E (b,false)%2=(left b).toNat)
    (hr:∀ b,degree E (b,true)%2=(right b).toNat) :
    ∃ b,flags left right b=1 := by
  by_contra hn
  push Not at hn
  have hlocal:∀ b,2*(paired b).toNat+2≤degree (E.map projection) b := by
    intro b
    have hmin:=block_minimum paired E h hcard hm b
    have hproj:=projection_degree E b
    have hL:=hl b
    have hR:=hr b
    have hbad:=hn b
    unfold flags at hbad
    cases left b <;> cases right b <;> simp at hL hR hbad <;> omega
  have hs:=Finset.sum_le_sum (s:=Finset.univ) (fun b _=>hlocal b)
  rw [full_degree_sum,Finset.sum_add_distrib,←Finset.mul_sum] at hs
  have hsum:∑ b:B,(paired b).toNat=(matchedBlocks paired).card := by
    have hh:∀ b:B,(paired b).toNat=if paired b=true then 1 else 0 := by intro b;cases paired b <;> decide
    rw [Finset.sum_congr rfl (fun b _=>hh b),←Finset.sum_filter]
    simp [matchedBlocks]
  rw [hsum] at hs
  simp at hs
  have hc:=h.2.2.2.1
  rw [active_card] at hc
  omega
theorem clique_matching_iff (paired left right:B→Bool)
    (hcard:2≤Fintype.card B) (hvalid:∀ b,right b=true→paired b=true)
    (heven:(∑ b:B,flags left right b)%2=0) :
    (∃ E:List (Vertex B×Vertex B),SpanningTree (allVertices paired) E ∧
      (∀ b,paired b=true→pairEdge b∈E) ∧
      (∀ b,degree E (b,false)%2=(left b).toNat) ∧
      (∀ b,degree E (b,true)%2=(right b).toNat)) ↔
      ∃ b,flags left right b=1 := by
  constructor
  · rintro ⟨E,h,hm,hl,hr⟩
    exact clique_matching_necessary paired left right hcard E h hm hl hr
  · exact clique_matching_suff paired left right hcard hvalid heven
end Finite
theorem unit_pair_iff (left right:Bool) :
    (∃ E:List (Vertex Unit×Vertex Unit),SpanningTree (allVertices (fun _=>true)) E ∧
      pairEdge ()∈E ∧ degree E ((),false)%2=left.toNat ∧ degree E ((),true)%2=right.toNat) ↔
      left=true∧right=true := by
  have hc:(allVertices (fun _:Unit=>true)).card=2:=by decide
  constructor
  · rintro ⟨E,h,hm,hl,hr⟩
    have hlen:=h.2.2.2.1
    rw [hc] at hlen
    cases E with
    | nil => simp at hm
    | cons e E =>
      have hnil:E=[]:=List.length_eq_zero_iff.1 (by change E.length+1+1=2 at hlen;omega)
      subst E
      have he:e=pairEdge ():=by exact (List.mem_singleton.1 hm).symm
      subst e
      cases left <;> cases right <;> simp [degree,incidence,pairEdge] at hl hr ⊢
  · rintro ⟨rfl,rfl⟩
    refine ⟨[pairEdge ()],?_,by simp,by decide,by decide⟩
    refine ⟨by decide,by decide,by decide,by decide,?_⟩
    rintro ⟨u,s⟩ hu ⟨v,t⟩ hv
    cases u;cases v
    cases s <;> cases t
    · exact Walk.nil _
    · exact Walk.cons (Or.inl (by decide)) (Walk.nil _)
    · exact Walk.cons (Or.inr (by decide)) (Walk.nil _)
    · exact Walk.nil _
end
end OddCliqueLift

#print axioms OddCliqueLift.lift_projection
#print axioms OddCliqueLift.lift_injective
#print axioms OddCliqueLift.incidence_right
#print axioms OddCliqueLift.incidence_total
#print axioms OddCliqueLift.degree_lift_total
#print axioms OddCliqueLift.degree_lift_right
#print axioms OddCliqueLift.selected_right_degree
#print axioms OddCliqueLift.pairEdge_injective
#print axioms OddCliqueLift.incidence_pair
#print axioms OddCliqueLift.degree_pair_list
#print axioms OddCliqueLift.active_iff
#print axioms OddCliqueLift.pair_mem_iff
#print axioms OddCliqueLift.matching_mem
#print axioms OddCliqueLift.matching_degree
#print axioms OddCliqueLift.matching_nodup
#print axioms OddCliqueLift.active_card
#print axioms OddCliqueLift.pair_in_graph
#print axioms OddCliqueLift.within_block
#print axioms OddCliqueLift.lifted_end_active
#print axioms OddCliqueLift.lift_edge_mem
#print axioms OddCliqueLift.lift_walk
#print axioms OddCliqueLift.lifted_connected
#print axioms OddCliqueLift.lifted_count
#print axioms OddCliqueLift.lifted_supported
#print axioms OddCliqueLift.project_pair
#print axioms OddCliqueLift.project_lift
#print axioms OddCliqueLift.project_swap
#print axioms OddCliqueLift.lifted_nodup
#print axioms OddCliqueLift.lifted_no_reverse
#print axioms OddCliqueLift.lifted_tree
#print axioms OddCliqueLift.xor_nat
#print axioms OddCliqueLift.xor_pair_parity
#print axioms OddCliqueLift.flags_odd_count
#print axioms OddCliqueLift.clique_matching_suff
#print axioms OddCliqueLift.projection_incidence
#print axioms OddCliqueLift.projection_degree
#print axioms OddCliqueLift.full_degree_sum
#print axioms OddCliqueLift.walk_stays_block
#print axioms OddCliqueLift.cross_incidence_exists
#print axioms OddCliqueLift.list_sum_two
#print axioms OddCliqueLift.block_minimum
#print axioms OddCliqueLift.clique_matching_necessary
#print axioms OddCliqueLift.clique_matching_iff
#print axioms OddCliqueLift.unit_pair_iff
