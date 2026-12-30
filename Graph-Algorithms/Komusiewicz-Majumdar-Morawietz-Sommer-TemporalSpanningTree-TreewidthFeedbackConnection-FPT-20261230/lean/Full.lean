import Mathlib.Tactic

namespace TemporalSuffix
open Finset
variable {V : Type*}

def Legal (E : V→V→Prop) (R : V→Prop) (P : V→List V) : Prop :=
  (∀ x, ∃ l, P x=x::l) ∧
  (∀ x, P x=[x] ↔ R x) ∧
  (∀ x y l, P x=x::y::l → E x y ∧ P y=y::l)

def parent (P : V→List V) (x : V) : Option V := (P x).tail.head?

def rank (P : V→List V) (x : V) : ℕ := (P x).length

def lastRoot (P : V→List V) (x : V) : Option V := (P x).getLast?

def selected (P : V→List V) (x y : V) : Prop :=
  parent P x=some y ∨ parent P y=some x

theorem parent_iff_route {E : V→V→Prop} {R : V→Prop} {P : V→List V}
    (h : Legal E R P) (x y : V) : parent P x=some y ↔ ∃ l, P x=x::y::l := by
  obtain ⟨l,hl⟩ := h.1 x
  rw [parent,hl]
  simp only [List.tail_cons,List.cons.injEq,true_and,List.head?_eq_some_iff]

theorem parent_none_iff_root {E : V→V→Prop} {R : V→Prop} {P : V→List V}
    (h : Legal E R P) (x : V) : parent P x=none ↔ R x := by
  obtain ⟨l,hl⟩ := h.1 x
  rw [← h.2.1 x,parent,hl]
  cases l <;> simp

theorem rank_pos {E : V→V→Prop} {R : V→Prop} {P : V→List V}
    (h : Legal E R P) (x : V) : 0<rank P x := by
  obtain ⟨l,hl⟩ := h.1 x
  simp [rank,hl]

theorem rank_one_iff_root {E : V→V→Prop} {R : V→Prop} {P : V→List V}
    (h : Legal E R P) (x : V) : rank P x=1 ↔ R x := by
  obtain ⟨l,hl⟩ := h.1 x
  rw [← h.2.1 x,rank,hl]
  cases l <;> simp

theorem parent_step {E : V→V→Prop} {R : V→Prop} {P : V→List V}
    (h : Legal E R P) {x y : V} (hp : parent P x=some y) :
    E x y ∧ P x=x::P y ∧ rank P x=rank P y+1 ∧ lastRoot P x=lastRoot P y := by
  obtain ⟨l,hl⟩ := (parent_iff_route h x y).mp hp
  obtain ⟨hedge,hy⟩ := h.2.2 x y l hl
  refine ⟨hedge,by rw [hl,hy],by simp [rank,hl,hy],?_⟩
  simp only [lastRoot,hl,hy,List.getLast?_cons_cons]

theorem selected_sym (P : V→List V) (x y : V) : selected P x y → selected P y x := by
  exact Or.symm

theorem selected_irrefl {E : V→V→Prop} {R : V→Prop} {P : V→List V}
    (h : Legal E R P) (x : V) : ¬selected P x x := by
  intro hs
  have hp : parent P x=some x := hs.elim id id
  have hr := (parent_step h hp).2.2.1
  omega

theorem no_mutual_parent {E : V→V→Prop} {R : V→Prop} {P : V→List V}
    (h : Legal E R P) {x y : V} (hp : parent P x=some y) : parent P y≠some x := by
  intro hy
  have hxrank := (parent_step h hp).2.2.1
  have hyrank := (parent_step h hy).2.2.1
  omega

theorem selected_footprint {E : V→V→Prop} {R : V→Prop} {P : V→List V}
    (h : Legal E R P) (hsym : ∀ x y, E x y → E y x) {x y : V}
    (hs : selected P x y) : E x y := by
  rcases hs with hp|hp
  · exact (parent_step h hp).1
  · exact hsym _ _ (parent_step h hp).1

theorem selected_same_root {E : V→V→Prop} {R : V→Prop} {P : V→List V}
    (h : Legal E R P) {x y : V} (hs : selected P x y) :
    lastRoot P x=lastRoot P y := by
  rcases hs with hp|hp
  · exact (parent_step h hp).2.2.2
  · exact (parent_step h hp).2.2.2.symm

theorem route_chain {E : V→V→Prop} {R : V→Prop} {P : V→List V}
    (h : Legal E R P) (x : V) : List.IsChain (fun a b => parent P a=some b) (P x) := by
  generalize hn : rank P x=n
  induction n using Nat.strong_induction_on generalizing x with
  | h n ih =>
    obtain ⟨l,hl⟩ := h.1 x
    cases l with
    | nil => rw [hl]; exact List.isChain_singleton x
    | cons y l =>
      have hp := (parent_iff_route h x y).mpr ⟨l,hl⟩
      have hstep := parent_step h hp
      have hy : rank P y<n := by omega
      have hc := ih _ hy y rfl
      rw [hstep.2.1]
      obtain ⟨l',hl'⟩ := h.1 y
      rw [hl'] at hc ⊢
      exact List.isChain_cons_cons.mpr ⟨hp,hc⟩

theorem route_ends_at_root {E : V→V→Prop} {R : V→Prop} {P : V→List V}
    (h : Legal E R P) (x : V) :
    ∃ r, R r ∧ lastRoot P x=some r ∧
      Relation.ReflTransGen (fun a b => parent P a=some b) x r := by
  generalize hn : rank P x=n
  induction n using Nat.strong_induction_on generalizing x with
  | h n ih =>
    cases hp : parent P x with
    | none =>
      have hr := (parent_none_iff_root h x).mp hp
      have hx := (h.2.1 x).mpr hr
      exact ⟨x,hr,by simp [lastRoot,hx],Relation.ReflTransGen.refl⟩
    | some y =>
      have hstep := parent_step h hp
      have hy : rank P y<n := by omega
      obtain ⟨r,hr,hroot,hreach⟩ := ih _ hy y rfl
      exact ⟨r,hr,hstep.2.2.2.trans hroot,Relation.ReflTransGen.head hp hreach⟩

theorem selected_reach_root_invariant {E : V→V→Prop} {R : V→Prop} {P : V→List V}
    (h : Legal E R P) {x y : V} (hr : Relation.ReflTransGen (selected P) x y) :
    lastRoot P x=lastRoot P y := by
  induction hr with
  | refl => rfl
  | tail _ he ih => exact ih.trans (selected_same_root h he)

theorem selected_reach_sym (P : V→List V) {x y : V}
    (hr : Relation.ReflTransGen (selected P) x y) :
    Relation.ReflTransGen (selected P) y x := by
  induction hr with
  | refl => exact Relation.ReflTransGen.refl
  | tail _ he ih => exact Relation.ReflTransGen.head (selected_sym P _ _ he) ih

theorem selected_reach_iff_same_root {E : V→V→Prop} {R : V→Prop} {P : V→List V}
    (h : Legal E R P) (x y : V) :
    Relation.ReflTransGen (selected P) x y ↔ lastRoot P x=lastRoot P y := by
  constructor
  · exact selected_reach_root_invariant h
  · intro he
    obtain ⟨rx,_,hx,hreachx⟩ := route_ends_at_root h x
    obtain ⟨ry,_,hy,hreachy⟩ := route_ends_at_root h y
    have hr : rx=ry := by rw [hx,hy] at he; exact Option.some.inj he
    subst ry
    have hx' := hreachx.mono (p:=selected P) (fun a b hp => Or.inl hp)
    have hy' := hreachy.mono (p:=selected P) (fun a b hp => Or.inl hp)
    exact hx'.trans (selected_reach_sym P hy')

theorem selected_component_unique_root {E : V→V→Prop} {R : V→Prop} {P : V→List V}
    (h : Legal E R P) (x : V) :
    ∃! r, R r ∧ Relation.ReflTransGen (selected P) x r := by
  obtain ⟨r,hr,hLast,hReach⟩ := route_ends_at_root h x
  refine ⟨r,⟨hr,hReach.mono (fun a b hp => Or.inl hp)⟩,?_⟩
  intro s ⟨hs,hReach'⟩
  have hh := selected_reach_root_invariant h hReach'
  have hs' := (h.2.1 s).mpr hs
  rw [hLast,lastRoot,hs'] at hh
  exact (Option.some.inj hh).symm

theorem selected_decreasing {E : V→V→Prop} {R : V→Prop} {P : V→List V}
    (h : Legal E R P) {x y : V} (hs : selected P x y) (hr : rank P y≤rank P x) :
    parent P x=some y := by
  rcases hs with hp|hp
  · exact hp
  · have hh := (parent_step h hp).2.2.1
    omega

theorem selected_no_min_degree_two_subset [DecidableEq V] {E : V→V→Prop}
    {R : V→Prop} {P : V→List V} (h : Legal E R P)
    (S : Finset V) (hS : S.Nonempty) :
    ¬(∀ x∈S, ∃ y∈S, ∃ z∈S, y≠z ∧ selected P x y ∧ selected P x z) := by
  intro hc
  obtain ⟨x,hx,hm⟩ := exists_max_image S (rank P) hS
  obtain ⟨y,hy,z,hz,hne,hxy,hxz⟩ := hc x hx
  have h1 := selected_decreasing h hxy (hm y hy)
  have h2 := selected_decreasing h hxz (hm z hz)
  exact hne (Option.some.inj (h1.symm.trans h2))

section Finite
variable [Fintype V] [DecidableEq V]

noncomputable def nonroots (R : V→Prop) : Finset V := by classical exact univ.filter fun x => ¬R x
noncomputable def roots (R : V→Prop) : Finset V := by classical exact univ.filter R

def chosenEdge (P : V→List V) (x : V) : Finset V := {x,(parent P x).getD x}

noncomputable def edges (R : V→Prop) (P : V→List V) : Finset (Finset V) :=
  (nonroots R).image (chosenEdge P)

omit [DecidableEq V] in
theorem nonroots_mem {R : V→Prop} {x : V} : x∈nonroots R ↔ ¬R x := by classical simp [nonroots]

omit [DecidableEq V] in
theorem roots_mem {R : V→Prop} {x : V} : x∈roots R ↔ R x := by classical simp [roots]

omit [Fintype V] [DecidableEq V] in
theorem parent_exists_nonroot {E : V→V→Prop} {R : V→Prop} {P : V→List V}
    (h : Legal E R P) {x : V} (hx : ¬R x) : ∃ y, parent P x=some y := by
  cases hp : parent P x with
  | none => exact (hx ((parent_none_iff_root h x).mp hp)).elim
  | some y => exact ⟨y,rfl⟩

omit [Fintype V] in
theorem chosenEdge_parent {P : V→List V} {x y : V} (h : parent P x=some y) :
    chosenEdge P x={x,y} := by simp [chosenEdge,h]

theorem chosenEdge_injOn {E : V→V→Prop} {R : V→Prop} {P : V→List V}
    (h : Legal E R P) : Set.InjOn (chosenEdge P) ↑(nonroots R) := by
  intro x hx y hy he
  obtain ⟨u,hu⟩ := parent_exists_nonroot h (nonroots_mem.mp hx)
  obtain ⟨v,hv⟩ := parent_exists_nonroot h (nonroots_mem.mp hy)
  rw [chosenEdge_parent hu,chosenEdge_parent hv] at he
  by_contra hne
  have hxm : x∈({y,v}:Finset V) := by rw [← he]; simp
  have hym : y∈({x,u}:Finset V) := by rw [he]; simp
  simp only [mem_insert,mem_singleton] at hxm hym
  rcases hxm with hxy|hxv
  · exact hne hxy
  · rcases hym with hyx|hyu
    · exact hne hyx.symm
    · rw [← hxv] at hv
      rw [← hyu] at hu
      exact (no_mutual_parent h hu) hv

theorem edges_card {E : V→V→Prop} {R : V→Prop} {P : V→List V}
    (h : Legal E R P) : (edges R P).card=Fintype.card V-(roots R).card := by
  classical
  unfold edges
  rw [card_image_of_injOn (chosenEdge_injOn h)]
  have hh := card_filter_add_card_filter_not (s:=(univ : Finset V)) R
  change (roots R).card+(nonroots R).card=Fintype.card V at hh
  omega

theorem selected_edge_mem {E : V→V→Prop} {R : V→Prop} {P : V→List V}
    (h : Legal E R P) {x y : V} (hs : selected P x y) : ({x,y}:Finset V)∈edges R P := by
  rcases hs with hp|hp
  · have hx : ¬R x := by
      intro hr
      have hn := (parent_none_iff_root h x).mpr hr
      rw [hp] at hn
      contradiction
    exact mem_image.mpr ⟨x,nonroots_mem.mpr hx,chosenEdge_parent hp⟩
  · have hy : ¬R y := by
      intro hr
      have hn := (parent_none_iff_root h y).mpr hr
      rw [hp] at hn
      contradiction
    refine mem_image.mpr ⟨y,nonroots_mem.mpr hy,?_⟩
    rw [chosenEdge_parent hp,pair_comm]

theorem edge_mem_selected {E : V→V→Prop} {R : V→Prop} {P : V→List V}
    (h : Legal E R P) {e : Finset V} (he : e∈edges R P) :
    ∃ x y, x≠y ∧ selected P x y ∧ e={x,y} := by
  obtain ⟨x,hx,rfl⟩ := mem_image.mp he
  obtain ⟨y,hy⟩ := parent_exists_nonroot h (nonroots_mem.mp hx)
  have hne : x≠y := by intro hh; subst y; exact selected_irrefl h x (Or.inl hy)
  exact ⟨x,y,hne,Or.inl hy,chosenEdge_parent hy⟩

theorem exact_unary_cost {M : Type*} [AddCommMonoid M] {E : V→V→Prop}
    {R : V→Prop} {P : V→List V} (h : Legal E R P) (cost : Finset V→M) :
    ∑ e∈edges R P,cost e = ∑ x∈nonroots R,cost (chosenEdge P x) :=
  sum_image (chosenEdge_injOn h)

theorem two_roots_card {R : V→Prop} {a b : V} (hab : a≠b)
    (hR : ∀ x, R x ↔ x=a ∨ x=b) : (roots R).card=2 := by
  have he : roots R=({a,b}:Finset V) := by ext x; simp [roots_mem,hR]
  rw [he,card_pair hab]

omit [Fintype V] [DecidableEq V] in
theorem forced_edge_not_selected {E : V→V→Prop} {R : V→Prop} {P : V→List V}
    (h : Legal E R P) {a b : V} (ha : R a) (hb : R b) : ¬selected P a b := by
  intro hs
  have h1 := (parent_none_iff_root h a).mpr ha
  have h2 := (parent_none_iff_root h b).mpr hb
  rcases hs with hh|hh
  · rw [h1] at hh; contradiction
  · rw [h2] at hh; contradiction

theorem forced_edge_not_mem {E : V→V→Prop} {R : V→Prop} {P : V→List V}
    (h : Legal E R P) {a b : V} (ha : R a) (hb : R b) (hab : a≠b) :
    ({a,b}:Finset V)∉edges R P := by
  intro he
  obtain ⟨x,y,hne,hs,heq⟩ := edge_mem_selected h he
  have hx : x∈({a,b}:Finset V) := by rw [heq]; simp
  have hy : y∈({a,b}:Finset V) := by rw [heq]; simp
  simp only [mem_insert,mem_singleton] at hx hy
  rcases hx with rfl|rfl <;> rcases hy with rfl|rfl
  · exact hne rfl
  · exact forced_edge_not_selected h ha hb hs
  · exact forced_edge_not_selected h hb ha hs
  · exact hne rfl

theorem contact_edge_count {E : V→V→Prop} {R : V→Prop} {P : V→List V}
    (h : Legal E R P) {a b : V} (hab : a≠b)
    (hR : ∀ x, R x ↔ x=a ∨ x=b) :
    (insert ({a,b}:Finset V) (edges R P)).card=Fintype.card V-1 := by
  have ha : R a := (hR a).mpr (Or.inl rfl)
  have hb : R b := (hR b).mpr (Or.inr rfl)
  rw [card_insert_of_notMem (forced_edge_not_mem h ha hb hab),edges_card h,two_roots_card hab hR]
  have hh := card_le_univ ({a,b}:Finset V)
  rw [card_pair hab] at hh
  omega

theorem contact_cost {M : Type*} [AddCommMonoid M] {E : V→V→Prop}
    {R : V→Prop} {P : V→List V} (h : Legal E R P) {a b : V}
    (ha : R a) (hb : R b) (hab : a≠b) (cost : Finset V→M) :
    ∑ e∈insert ({a,b}:Finset V) (edges R P),cost e =
      cost {a,b} + ∑ x∈nonroots R,cost (chosenEdge P x) := by
  rw [sum_insert (forced_edge_not_mem h ha hb hab),exact_unary_cost h]

end Finite

def augmented (P : V→List V) (a b x y : V) : Prop :=
  selected P x y ∨ (x=a ∧ y=b) ∨ (x=b ∧ y=a)

theorem augmented_sym (P : V→List V) (a b x y : V) :
    augmented P a b x y → augmented P a b y x := by
  rintro (h|⟨h1,h2⟩|⟨h1,h2⟩)
  · exact Or.inl (selected_sym P _ _ h)
  · exact Or.inr (Or.inr ⟨h2,h1⟩)
  · exact Or.inr (Or.inl ⟨h2,h1⟩)

theorem augmented_reach_sym (P : V→List V) (a b : V) {x y : V}
    (hr : Relation.ReflTransGen (augmented P a b) x y) :
    Relation.ReflTransGen (augmented P a b) y x := by
  induction hr with
  | refl => exact Relation.ReflTransGen.refl
  | tail _ he ih => exact Relation.ReflTransGen.head (augmented_sym P a b _ _ he) ih

theorem augmented_connected {E : V→V→Prop} {R : V→Prop} {P : V→List V}
    (h : Legal E R P) {a b : V} (hR : ∀ x, R x ↔ x=a ∨ x=b) (x y : V) :
    Relation.ReflTransGen (augmented P a b) x y := by
  obtain ⟨rx,hrx,_,hReachx⟩ := route_ends_at_root h x
  obtain ⟨ry,hry,_,hReachy⟩ := route_ends_at_root h y
  have hx := hReachx.mono (p:=augmented P a b) (fun _ _ h => Or.inl (Or.inl h))
  have hy := hReachy.mono (p:=augmented P a b) (fun _ _ h => Or.inl (Or.inl h))
  have hroots : Relation.ReflTransGen (augmented P a b) rx ry := by
    rcases (hR rx).mp hrx with rfl|rfl <;> rcases (hR ry).mp hry with rfl|rfl
    · exact Relation.ReflTransGen.refl
    · exact Relation.ReflTransGen.single (Or.inr (Or.inl ⟨rfl,rfl⟩))
    · exact Relation.ReflTransGen.single (Or.inr (Or.inr ⟨rfl,rfl⟩))
    · exact Relation.ReflTransGen.refl
  exact hx.trans (hroots.trans (augmented_reach_sym P a b hy))

theorem augmented_no_min_degree_two_subset [DecidableEq V]
    {E : V→V→Prop} {R : V→Prop} {P : V→List V} (h : Legal E R P)
    {a b : V} (hab : a≠b) (hR : ∀ x, R x ↔ x=a ∨ x=b)
    (S : Finset V) (hS : S.Nonempty) :
    ¬(∀ x∈S, ∃ y∈S, ∃ z∈S, y≠z ∧ augmented P a b x y ∧ augmented P a b x z) := by
  intro hc
  obtain ⟨x,hx,hm⟩ := exists_max_image S (rank P) hS
  obtain ⟨y,hy,z,hz,hne,hxy,hxz⟩ := hc x hx
  by_cases hr : R x
  · have hrank := (rank_one_iff_root h x).mpr hr
    have hyroot : R y := (rank_one_iff_root h y).mp (by have h1 := hm y hy; have h2 := rank_pos h y; omega)
    have hzroot : R z := (rank_one_iff_root h z).mp (by have h1 := hm z hz; have h2 := rank_pos h z; omega)
    have hxy' : ¬selected P x y := forced_edge_not_selected h hr hyroot
    have hxz' : ¬selected P x z := forced_edge_not_selected h hr hzroot
    rcases hxy with hh|⟨hxa,hyb⟩|⟨hxb,hya⟩
    · exact hxy' hh
    · rcases hxz with hh|⟨_,hzb⟩|⟨hxb,hza⟩
      · exact hxz' hh
      · exact hne (hyb.trans hzb.symm)
      · exact hab (hxa.symm.trans hxb)
    · rcases hxz with hh|⟨hxa,hzb⟩|⟨_,hza⟩
      · exact hxz' hh
      · exact hab (hxa.symm.trans hxb)
      · exact hne (hya.trans hza.symm)
  · have hxnot : x≠a ∧ x≠b := by
      exact ⟨fun he => hr ((hR x).mpr (Or.inl he)),fun he => hr ((hR x).mpr (Or.inr he))⟩
    have hxy' : selected P x y := by
      rcases hxy with hh|⟨hh,_⟩|⟨hh,_⟩
      · exact hh
      · exact (hxnot.1 hh).elim
      · exact (hxnot.2 hh).elim
    have hxz' : selected P x z := by
      rcases hxz with hh|⟨hh,_⟩|⟨hh,_⟩
      · exact hh
      · exact (hxnot.1 hh).elim
      · exact (hxnot.2 hh).elim
    have h1 := selected_decreasing h hxy' (hm y hy)
    have h2 := selected_decreasing h hxz' (hm z hz)
    exact hne (Option.some.inj (h1.symm.trans h2))

theorem routes_nodup {E : V→V→Prop} {R : V→Prop} {P : V→List V}
    (h : Legal E R P) (x : V) : (P x).Nodup := by
  let rel (a b : V) := rank P b < rank P a
  letI : Trans rel rel rel := ⟨fun h1 h2 => lt_trans h2 h1⟩
  have hc : List.IsChain rel (P x) := (route_chain h x).imp (by
    intro a b hp
    change rank P b < rank P a
    have hh := (parent_step h hp).2.2.1
    omega)
  have hp := hc.pairwise
  exact hp.imp (fun ht he => by subst_vars; exact (lt_irrefl _) ht)

def nextIndex {n : ℕ} (i : Fin n) : Fin n :=
  if h : i.val+1<n then ⟨i.val+1,h⟩ else ⟨0,by omega⟩

def prevIndex {n : ℕ} (i : Fin n) : Fin n :=
  if h : i.val=0 then ⟨n-1,by omega⟩ else ⟨i.val-1,by omega⟩

theorem next_prev {n : ℕ} (i : Fin n) : nextIndex (prevIndex i)=i := by
  apply Fin.ext
  by_cases hz : i.val=0
  · have hp : prevIndex i=⟨n-1,by omega⟩ := by simp [prevIndex,hz]
    rw [hp]
    have hh : ¬(n-1+1<n) := by omega
    simp [nextIndex,hh,hz]
  · have hp : prevIndex i=⟨i.val-1,by omega⟩ := by simp [prevIndex,hz]
    rw [hp]
    have hh : i.val-1+1<n := by omega
    simp [nextIndex,hh]
    omega

theorem prev_ne_next {n : ℕ} (h : 3≤n) (i : Fin n) : prevIndex i≠nextIndex i := by
  intro he
  have hh := congrArg Fin.val he
  unfold prevIndex nextIndex at hh
  split at hh <;> split at hh <;> simp_all <;> omega

theorem cycle_gives_min_degree_two [DecidableEq V] {A : V→V→Prop}
    (hsym : ∀ x y, A x y → A y x) {n : ℕ} (hn : 3≤n)
    (v : Fin n→V) (hi : Function.Injective v)
    (hcycle : ∀ i, A (v i) (v (nextIndex i))) :
    ∃ S : Finset V, S.Nonempty ∧
      ∀ x∈S, ∃ y∈S, ∃ z∈S, y≠z ∧ A x y ∧ A x z := by
  let S := univ.image v
  refine ⟨S,⟨v ⟨0,by omega⟩,mem_image.mpr ⟨_,mem_univ _,rfl⟩⟩,?_⟩
  intro x hx
  obtain ⟨i,_,rfl⟩ := mem_image.mp hx
  refine ⟨v (prevIndex i),mem_image.mpr ⟨_,mem_univ _,rfl⟩,
    v (nextIndex i),mem_image.mpr ⟨_,mem_univ _,rfl⟩,
    fun he => prev_ne_next hn i (hi he),?_,hcycle i⟩
  have he := hcycle (prevIndex i)
  rw [next_prev] at he
  exact hsym _ _ he

theorem selected_cycle_free [DecidableEq V] {E : V→V→Prop} {R : V→Prop} {P : V→List V}
    (h : Legal E R P) {n : ℕ} (hn : 3≤n) (v : Fin n→V) (hi : Function.Injective v) :
    ¬(∀ i, selected P (v i) (v (nextIndex i))) := by
  intro hc
  obtain ⟨S,hS,hc'⟩ := cycle_gives_min_degree_two (selected_sym P) hn v hi hc
  exact selected_no_min_degree_two_subset h S hS hc'

theorem augmented_cycle_free [DecidableEq V] {E : V→V→Prop} {R : V→Prop} {P : V→List V}
    (h : Legal E R P) {a b : V} (hab : a≠b) (hR : ∀ x, R x ↔ x=a ∨ x=b)
    {n : ℕ} (hn : 3≤n) (v : Fin n→V) (hi : Function.Injective v) :
    ¬(∀ i, augmented P a b (v i) (v (nextIndex i))) := by
  intro hc
  obtain ⟨S,hS,hc'⟩ := cycle_gives_min_degree_two (augmented_sym P a b) hn v hi hc
  exact augmented_no_min_degree_two_subset h hab hR S hS hc'

end TemporalSuffix

namespace TemporalFeedback
open Finset
variable {V : Type*}

def follows (x y : V) : List (V×V) → Prop
  | [] => x=y
  | e::l => x=e.1 ∧ follows e.2 y l

theorem follows_append (a b : List (V×V)) (x y : V) :
    follows x y (a++b) ↔ ∃ z, follows x z a ∧ follows z y b := by
  induction a generalizing x with
  | nil => simp [follows]
  | cons e a ih =>
    simp only [List.cons_append,follows,ih]
    constructor
    · rintro ⟨he,z,ha,hb⟩
      exact ⟨z,⟨he,ha⟩,hb⟩
    · rintro ⟨z,⟨he,ha⟩,hb⟩
      exact ⟨he,z,ha,hb⟩

theorem follows_gap_split (a b : List (V×V)) (e : V×V) {x y : V}
    (h : follows x y (a++e::b)) :
    follows x e.1 a ∧ follows e.2 y b := by
  obtain ⟨z,ha,hb⟩ := (follows_append a (e::b) x y).mp h
  change z=e.1 ∧ follows e.2 y b at hb
  exact ⟨hb.1 ▸ ha,hb.2⟩

theorem filter_first_split {A : Type*} (F : A→Bool) (l : List A) (e : A) (code : List A)
    (h : l.filter F=e::code) :
    ∃ a b, l=a++e::b ∧ a.filter F=[] ∧ b.filter F=code := by
  induction l with
  | nil => simp at h
  | cons x l ih =>
    by_cases hx : F x=true
    · simp [hx] at h
      obtain ⟨rfl,hl⟩ := h
      exact ⟨[],l,rfl,rfl,hl⟩
    · have hh : F x=false := Bool.eq_false_iff.mpr hx
      simp [hh] at h
      obtain ⟨a,b,hl,ha,hb⟩ := ih h
      refine ⟨x::a,b,by simp [hl],?_,hb⟩
      simp [hh,ha]

def SubwalkClosed (Good : List (V×V)→Prop) : Prop :=
  ∀ a b c, Good (a++b++c) → Good b

def GapUnique (F : (V×V)→Bool) (Good : List (V×V)→Prop) : Prop :=
  ∀ x y a b, follows x y a → follows x y b → Good a → Good b →
    a.filter F=[] → b.filter F=[] → a=b

theorem filter_code_injective_of_gap_unique (F : (V×V)→Bool) (Good : List (V×V)→Prop)
    (hc : SubwalkClosed Good) (hg : GapUnique F Good)
    {x y : V} {l m : List (V×V)} (hl : follows x y l) (hm : follows x y m)
    (hGl : Good l) (hGm : Good m) (hcode : l.filter F=m.filter F) : l=m := by
  generalize he : l.filter F=code
  have hmcode : m.filter F=code := hcode.symm.trans he
  induction code generalizing x y l m with
  | nil => exact hg x y l m hl hm hGl hGm he hmcode
  | cons e code ih =>
    obtain ⟨a,b,hl',ha,hb⟩ := filter_first_split F l e code he
    obtain ⟨a',b',hm',ha',hb'⟩ := filter_first_split F m e code hmcode
    rw [hl'] at hl hGl
    rw [hm'] at hm hGm
    have hGap := follows_gap_split a b e hl
    have hGap' := follows_gap_split a' b' e hm
    have hga : Good a := hc [] a (e::b) (by simpa using hGl)
    have hga' : Good a' := hc [] a' (e::b') (by simpa using hGm)
    have hgb : Good b := hc (a++[e]) b [] (by simpa [List.append_assoc] using hGl)
    have hgb' : Good b' := hc (a'++[e]) b' [] (by simpa [List.append_assoc] using hGm)
    have hea : a=a' := hg x e.1 a a' hGap.1 hGap'.1 hga hga' ha ha'
    have heb : b=b' := ih hGap.2 hGap'.2 hgb hgb' (hb.trans hb'.symm) hb hb'
    rw [hl',hm',hea,heb]

abbrev Code (k : ℕ) := Σ j : Fin (k+1), (Fin j.val ↪ Fin k) × (Fin j.val→Bool)

theorem code_card (k : ℕ) :
    Fintype.card (Code k)=∑ j∈Finset.range (k+1),2^j*(k.factorial/(k-j).factorial) := by
  rw [Fintype.card_sigma]
  simp only [Fintype.card_prod,Fintype.card_embedding_eq,Fintype.card_fin,Fintype.card_fun,Fintype.card_bool]
  have he : (∑ j : Fin (k+1), k.descFactorial j.val * 2^j.val)=
      ∑ j : Fin (k+1), 2^j.val*(k.factorial/(k-j.val).factorial) := by
    apply sum_congr rfl
    intro j _
    rw [Nat.descFactorial_eq_div (by omega),mul_comm]
  rw [he]
  exact Fin.sum_univ_eq_sum_range (fun j => 2^j*(k.factorial/(k-j).factorial)) (k+1)

theorem token_index_injective {k : ℕ} (l : List (Fin k×Bool)) (h : (l.map Prod.fst).Nodup) :
    Function.Injective (fun i : Fin l.length => (l.get i).1) := by
  intro i j he
  let i' : Fin (l.map Prod.fst).length := ⟨i.val,by simp⟩
  let j' : Fin (l.map Prod.fst).length := ⟨j.val,by simp⟩
  have hh : (l.map Prod.fst).get i'=(l.map Prod.fst).get j' := by
    simpa [i',j',List.get_eq_getElem] using he
  have h' := (List.nodup_iff_injective_get.mp h) hh
  exact Fin.ext (congrArg (fun a : Fin (l.map Prod.fst).length => a.val) h')

noncomputable def encodeList {k : ℕ} (l : List (Fin k×Bool)) (h : (l.map Prod.fst).Nodup) : Code k :=
  let f : Fin l.length ↪ Fin k := ⟨fun i => (l.get i).1,token_index_injective l h⟩
  let hle : l.length≤k := by
    have hh := Fintype.card_le_of_injective f f.injective
    simpa using hh
  ⟨⟨l.length,by omega⟩,(f,fun i => (l.get i).2)⟩

def decodeList {k : ℕ} (c : Code k) : List (Fin k×Bool) :=
  List.ofFn (fun i => (c.2.1 i,c.2.2 i))

theorem decode_encode {k : ℕ} (l : List (Fin k×Bool)) (h : (l.map Prod.fst).Nodup) :
    decodeList (encodeList l h)=l := by
  change List.ofFn (fun i => ((l.get i).1,(l.get i).2))=l
  simp

theorem map_injective_on_lists {A B : Type*} (F : A→Bool) (f : A→B)
    (hf : ∀ a b, F a=true → F b=true → f a=f b → a=b)
    (l m : List A) (hl : ∀ a∈l, F a=true) (hm : ∀ a∈m, F a=true)
    (he : l.map f=m.map f) : l=m := by
  induction l generalizing m with
  | nil => simpa using he
  | cons a l ih =>
    cases m with
    | nil => simp at he
    | cons b m =>
      simp only [List.map_cons,List.cons.injEq] at he
      have hab := hf a b (hl a (by simp)) (hm b (by simp)) he.1
      have hlm := ih m (fun x hx => hl x (by simp [hx])) (fun x hx => hm x (by simp [hx])) he.2
      simp [hab,hlm]

theorem finite_feedback_path_bound [DecidableEq V] (k : ℕ) (F : (V×V)→Bool)
    (Good : List (V×V)→Prop) (hc : SubwalkClosed Good) (hg : GapUnique F Good)
    (token : V×V→Fin k×Bool)
    (htoken : ∀ a b, F a=true → F b=true → token a=token b → a=b)
    (x y : V) (S : Finset (List (V×V)))
    (hS : ∀ l∈S, follows x y l ∧ Good l ∧ (((l.filter F).map token).map Prod.fst).Nodup) :
    S.card≤∑ j∈Finset.range (k+1),2^j*(k.factorial/(k-j).factorial) := by
  classical
  let f (l : ↥S) : Code k := encodeList ((l.val.filter F).map token) (hS l.val l.property).2.2
  have hf : Function.Injective f := by
    intro l m he
    have hd := congrArg decodeList he
    simp only [f,decode_encode] at hd
    have hfilter := map_injective_on_lists F token htoken (l.val.filter F) (m.val.filter F)
      (fun e he => (List.mem_filter.mp he).2) (fun e he => (List.mem_filter.mp he).2) hd
    apply Subtype.ext
    exact filter_code_injective_of_gap_unique F Good hc hg (hS _ l.property).1 (hS _ m.property).1
      (hS _ l.property).2.1 (hS _ m.property).2.1 hfilter
  have hh := Fintype.card_le_of_injective f hf
  rw [Fintype.card_coe,code_card] at hh
  exact hh

theorem forall2_append_split {A B : Type*} (R : A→B→Prop)
    (a b : List A) (ts : List B) (h : List.Forall₂ R (a++b) ts) :
    ∃ u v, ts=u++v ∧ List.Forall₂ R a u ∧ List.Forall₂ R b v := by
  induction a generalizing ts with
  | nil => exact ⟨[],ts,rfl,List.Forall₂.nil,h⟩
  | cons e a ih =>
    cases ts with
    | nil => cases h
    | cons t ts =>
      rw [List.cons_append,List.forall₂_cons] at h
      obtain ⟨u,v,he,ha,hb⟩ := ih ts h.2
      exact ⟨t::u,v,by simp [he],List.Forall₂.cons h.1 ha,hb⟩

theorem labelled_subwalk {A T : Type*} (L : A→T→Prop) (C : T→T→Prop)
    (a b c : List A) (ts : List T)
    (hl : List.Forall₂ L (a++b++c) ts) (hc : List.Pairwise C ts) :
    ∃ us, List.Forall₂ L b us ∧ List.Pairwise C us := by
  obtain ⟨ab,w,he,hla,hlc⟩ := forall2_append_split L (a++b) c ts hl
  obtain ⟨u,v,he',ha,hb⟩ := forall2_append_split L a b ab hla
  have hs : v.Sublist ts := by
    rw [he,he']
    exact (List.sublist_append_right u v).trans (List.sublist_append_left (u++v) w)
  exact ⟨v,hb,hc.sublist hs⟩

def BiAdmissible {T : Type*} (label : V×V→T→Prop) (early late : T→Prop)
    (up down : T→T→Prop) (l : List (V×V)) : Prop :=
    (∃ ts, List.Forall₂ (fun e t => label e t ∧ early t) l ts ∧ List.Pairwise up ts) ∧
    (∃ ts, List.Forall₂ (fun e t => label e t ∧ late t) l ts ∧ List.Pairwise down ts)

theorem biAdmissible_subwalk_closed {T : Type*} (label : V×V→T→Prop)
    (early late : T→Prop) (up down : T→T→Prop) :
    SubwalkClosed (BiAdmissible label early late up down) := by
  intro a b c h
  obtain ⟨⟨ts,h1,h2⟩,⟨us,h3,h4⟩⟩ := h
  exact ⟨labelled_subwalk _ _ a b c ts h1 h2,labelled_subwalk _ _ a b c us h3 h4⟩

theorem finite_feedback_two_root_bound [DecidableEq V] (k : ℕ) (F : (V×V)→Bool)
    (Good : List (V×V)→Prop) (hc : SubwalkClosed Good) (hg : GapUnique F Good)
    (token : V×V→Fin k×Bool)
    (htoken : ∀ a b, F a=true → F b=true → token a=token b → a=b)
    (x r s : V) (S : Finset (List (V×V)))
    (hS : ∀ l∈S, (follows x r l ∨ follows x s l) ∧ Good l ∧
      (((l.filter F).map token).map Prod.fst).Nodup) :
    S.card≤2*(∑ j∈Finset.range (k+1),2^j*(k.factorial/(k-j).factorial)) := by
  classical
  let Sr := S.filter fun l => follows x r l
  let Ss := S.filter fun l => ¬follows x r l
  have hr : ∀ l∈Sr, follows x r l ∧ Good l ∧ (((l.filter F).map token).map Prod.fst).Nodup := by
    intro l hl
    exact ⟨(mem_filter.mp hl).2,(hS l (mem_filter.mp hl).1).2⟩
  have hs : ∀ l∈Ss, follows x s l ∧ Good l ∧ (((l.filter F).map token).map Prod.fst).Nodup := by
    intro l hl
    have hh := hS l (mem_filter.mp hl).1
    exact ⟨hh.1.resolve_left (mem_filter.mp hl).2,hh.2⟩
  have h1 := finite_feedback_path_bound k F Good hc hg token htoken x r Sr hr
  have h2 := finite_feedback_path_bound k F Good hc hg token htoken x s Ss hs
  have hcard : Sr.card+Ss.card=S.card := card_filter_add_card_filter_not (fun l => follows x r l)
  omega

theorem temporal_bipath_domain_bound [DecidableEq V] {T : Type*}
    (label : V×V→T→Prop) (early late : T→Prop) (up down : T→T→Prop)
    (k : ℕ) (F : (V×V)→Bool)
    (hg : GapUnique F (BiAdmissible label early late up down)) (token : V×V→Fin k×Bool)
    (htoken : ∀ a b, F a=true → F b=true → token a=token b → a=b)
    (x r s : V) (S : Finset (List (V×V)))
    (hS : ∀ l∈S, (follows x r l ∨ follows x s l) ∧ BiAdmissible label early late up down l ∧
      (((l.filter F).map token).map Prod.fst).Nodup) :
    S.card≤2*(∑ j∈Finset.range (k+1),2^j*(k.factorial/(k-j).factorial)) :=
  finite_feedback_two_root_bound k F _ (biAdmissible_subwalk_closed label early late up down)
    hg token htoken x r s S hS

theorem forall2_sublist_lift {A B : Type*} {R : A→B→Prop}
    {l m : List A} (hsub : m.Sublist l) {ts : List B} (h : List.Forall₂ R l ts) :
    ∃ us, us.Sublist ts ∧ List.Forall₂ R m us := by
  induction hsub generalizing ts with
  | slnil =>
    cases h
    exact ⟨[],List.Sublist.slnil,List.Forall₂.nil⟩
  | cons a hs ih =>
    cases ts with
    | nil => cases h
    | cons t ts =>
      obtain ⟨_,h'⟩ := List.forall₂_cons.mp h
      obtain ⟨us,hus,hu⟩ := ih h'
      exact ⟨us,hus.cons t,hu⟩
  | cons_cons a hs ih =>
    cases ts with
    | nil => cases h
    | cons t ts =>
      obtain ⟨hrt,h'⟩ := List.forall₂_cons.mp h
      obtain ⟨us,hus,hu⟩ := ih h'
      exact ⟨t::us,hus.cons_cons t,List.Forall₂.cons hrt hu⟩

theorem biAdmissible_sublist {T : Type*} {label : V×V→T→Prop}
    {early late : T→Prop} {up down : T→T→Prop} {l m : List (V×V)}
    (hsub : m.Sublist l) (h : BiAdmissible label early late up down l) :
    BiAdmissible label early late up down m := by
  obtain ⟨⟨ts,h1,h2⟩,⟨us,h3,h4⟩⟩ := h
  obtain ⟨ts',hts,h5⟩ := forall2_sublist_lift hsub h1
  obtain ⟨us',hus,h6⟩ := forall2_sublist_lift hsub h3
  exact ⟨⟨ts',h5,h2.sublist hts⟩,⟨us',h6,h4.sublist hus⟩⟩

def vertices (x : V) (l : List (V×V)) : List V := x::l.map Prod.snd

theorem vertex_suffix {x y z : V} {l : List (V×V)}
    (h : follows x y l) (hz : z∈vertices x l) :
    ∃ b, b.Sublist l ∧ follows z y b ∧ (vertices z b).Sublist (vertices x l) := by
  induction l generalizing x with
  | nil =>
    have he : z=x := by simpa [vertices] using hz
    subst z
    exact ⟨[],List.Sublist.slnil,h,List.Sublist.refl _⟩
  | cons e l ih =>
    by_cases he : z=x
    · subst z
      exact ⟨e::l,List.Sublist.refl _,h,List.Sublist.refl _⟩
    · have h' : follows e.2 y l := h.2
      have hz' : z∈vertices e.2 l := by
        simp only [vertices,List.map_cons,List.mem_cons] at hz
        simpa [vertices] using hz.resolve_left he
      obtain ⟨b,hsub,hb,hverts⟩ := ih h' hz'
      exact ⟨b,hsub.cons e,hb,hverts.cons x⟩

theorem loop_erase {x y : V} {l : List (V×V)} (h : follows x y l) :
    ∃ b, b.Sublist l ∧ follows x y b ∧ (vertices x b).Nodup := by
  induction l generalizing x with
  | nil => exact ⟨[],List.Sublist.slnil,h,by simp [vertices]⟩
  | cons e l ih =>
    obtain ⟨m,hm,hwalk,hnd⟩ := ih h.2
    by_cases hx : x∈vertices e.2 m
    · obtain ⟨b,hb,hbwalk,hverts⟩ := vertex_suffix hwalk hx
      exact ⟨b,(hb.trans hm).cons e,hbwalk,hverts.nodup hnd⟩
    · refine ⟨e::m,hm.cons_cons e,⟨h.1,hwalk⟩,?_⟩
      change (x::vertices e.2 m).Nodup
      exact List.nodup_cons.mpr ⟨hx,hnd⟩

theorem admissible_loop_erase {T : Type*} {label : V×V→T→Prop}
    {early late : T→Prop} {up down : T→T→Prop} {x y : V} {l : List (V×V)}
    (h : follows x y l) (hl : BiAdmissible label early late up down l) :
    ∃ b, b.Sublist l ∧ follows x y b ∧ (vertices x b).Nodup ∧
      BiAdmissible label early late up down b := by
  obtain ⟨b,hsub,hwalk,hnd⟩ := loop_erase h
  exact ⟨b,hsub,hwalk,hnd,biAdmissible_sublist hsub hl⟩

theorem prefix_preserving_loop_erase {T : Type*} {label : V×V→T→Prop}
    {early late : T→Prop} {up down : T→T→Prop} {x z y : V} {a b : List (V×V)}
    (ha : follows x z a) (hb : follows z y b)
    (hnd : (vertices x a).Nodup)
    (havoid : ∀ v∈vertices x a, v≠z → v∉vertices z b)
    (hl : BiAdmissible label early late up down (a++b)) :
    ∃ c, c.Sublist b ∧ follows x y (a++c) ∧ (vertices x (a++c)).Nodup ∧
      BiAdmissible label early late up down (a++c) := by
  obtain ⟨c,hsub,hwalk,hc⟩ := loop_erase hb
  have hverts : (vertices z c).Sublist (vertices z b) := (hsub.map Prod.snd).cons_cons z
  have hdis : ∀ v∈vertices x a, v∉c.map Prod.snd := by
    intro v hv hvm
    by_cases he : v=z
    · subst v
      exact (List.nodup_cons.mp hc).1 hvm
    · exact havoid v hv he (hverts.subset (List.mem_cons_of_mem _ hvm))
  have hfull : (vertices x (a++c)).Nodup := by
    have he : vertices x (a++c)=vertices x a ++ c.map Prod.snd := by simp [vertices]
    rw [he]
    exact List.nodup_append.mpr ⟨hnd,(List.nodup_cons.mp hc).2,
      fun v hv w hw he => hdis v hv (he.symm ▸ hw)⟩
  have hfullsub : (a++c).Sublist (a++b) := List.Sublist.append (List.Sublist.refl a) hsub
  exact ⟨c,hsub,(follows_append a c x y).mpr ⟨z,ha,hwalk⟩,hfull,biAdmissible_sublist hfullsub hl⟩

end TemporalFeedback

#print axioms TemporalSuffix.parent_iff_route
#print axioms TemporalSuffix.parent_none_iff_root
#print axioms TemporalSuffix.rank_pos
#print axioms TemporalSuffix.rank_one_iff_root
#print axioms TemporalSuffix.parent_step
#print axioms TemporalSuffix.selected_sym
#print axioms TemporalSuffix.selected_irrefl
#print axioms TemporalSuffix.no_mutual_parent
#print axioms TemporalSuffix.selected_footprint
#print axioms TemporalSuffix.selected_same_root
#print axioms TemporalSuffix.route_chain
#print axioms TemporalSuffix.route_ends_at_root
#print axioms TemporalSuffix.selected_reach_root_invariant
#print axioms TemporalSuffix.selected_reach_sym
#print axioms TemporalSuffix.selected_reach_iff_same_root
#print axioms TemporalSuffix.selected_component_unique_root
#print axioms TemporalSuffix.selected_decreasing
#print axioms TemporalSuffix.selected_no_min_degree_two_subset
#print axioms TemporalSuffix.nonroots_mem
#print axioms TemporalSuffix.roots_mem
#print axioms TemporalSuffix.parent_exists_nonroot
#print axioms TemporalSuffix.chosenEdge_parent
#print axioms TemporalSuffix.chosenEdge_injOn
#print axioms TemporalSuffix.edges_card
#print axioms TemporalSuffix.selected_edge_mem
#print axioms TemporalSuffix.edge_mem_selected
#print axioms TemporalSuffix.exact_unary_cost
#print axioms TemporalSuffix.two_roots_card
#print axioms TemporalSuffix.forced_edge_not_selected
#print axioms TemporalSuffix.forced_edge_not_mem
#print axioms TemporalSuffix.contact_edge_count
#print axioms TemporalSuffix.contact_cost
#print axioms TemporalSuffix.augmented_sym
#print axioms TemporalSuffix.augmented_reach_sym
#print axioms TemporalSuffix.augmented_connected
#print axioms TemporalSuffix.augmented_no_min_degree_two_subset
#print axioms TemporalSuffix.routes_nodup
#print axioms TemporalSuffix.next_prev
#print axioms TemporalSuffix.prev_ne_next
#print axioms TemporalSuffix.cycle_gives_min_degree_two
#print axioms TemporalSuffix.selected_cycle_free
#print axioms TemporalSuffix.augmented_cycle_free
#print axioms TemporalFeedback.follows_append
#print axioms TemporalFeedback.follows_gap_split
#print axioms TemporalFeedback.filter_first_split
#print axioms TemporalFeedback.filter_code_injective_of_gap_unique
#print axioms TemporalFeedback.code_card
#print axioms TemporalFeedback.token_index_injective
#print axioms TemporalFeedback.decode_encode
#print axioms TemporalFeedback.map_injective_on_lists
#print axioms TemporalFeedback.finite_feedback_path_bound
#print axioms TemporalFeedback.forall2_append_split
#print axioms TemporalFeedback.labelled_subwalk
#print axioms TemporalFeedback.biAdmissible_subwalk_closed
#print axioms TemporalFeedback.finite_feedback_two_root_bound
#print axioms TemporalFeedback.temporal_bipath_domain_bound
#print axioms TemporalFeedback.forall2_sublist_lift
#print axioms TemporalFeedback.biAdmissible_sublist
#print axioms TemporalFeedback.vertex_suffix
#print axioms TemporalFeedback.loop_erase
#print axioms TemporalFeedback.admissible_loop_erase
#print axioms TemporalFeedback.prefix_preserving_loop_erase
