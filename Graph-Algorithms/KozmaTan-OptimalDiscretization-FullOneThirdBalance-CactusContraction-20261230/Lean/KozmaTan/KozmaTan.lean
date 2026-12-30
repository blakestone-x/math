import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Image
import Mathlib.Data.Finset.Powerset
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Tactic.NormNum

namespace KozmaTan

variable {V E : Type*}

structure Grid (V E : Type*) where
  x : V → ℕ
  y : V → ℕ
  a : E → V
  b : E → V
  injective : Function.Injective (fun v => (x v,y v))
  unit : ∀ e, (x (a e)+1=x (b e) ∨ x (b e)+1=x (a e)) ∧ y (a e)=y (b e) ∨
    (y (a e)+1=y (b e) ∨ y (b e)+1=y (a e)) ∧ x (a e)=x (b e)

def Grid.cut (G : Grid V E) (e : E) : Bool × ℕ :=
  if G.x (G.a e) = G.x (G.b e) then (true, min (G.y (G.a e)) (G.y (G.b e)))
  else (false,min (G.x (G.a e)) (G.x (G.b e)))

def Grid.side (G : Grid V E) (c : Bool × ℕ) (v : V) : Prop :=
  (if c.1 then G.y v else G.x v) ≤ c.2

theorem cut_iff (G : Grid V E) (e : E) (c : Bool × ℕ) :
    G.cut e = c ↔ ¬ (G.side c (G.a e) ↔ G.side c (G.b e)) := by
  rcases c with ⟨d,k⟩
  rcases G.unit e with ⟨h,hy⟩|⟨h,hx⟩
  · have hn : G.x (G.a e) ≠ G.x (G.b e) := by omega
    cases d <;> simp [Grid.cut, Grid.side, hn, hy]; omega
  · cases d <;> simp [Grid.cut, Grid.side, hx]; omega

inductive Walk (G : Grid V E) : V → V → List E → Prop
  | nil (v) : Walk G v v []
  | head {u v w e es} : ((G.a e=u ∧ G.b e=v) ∨ (G.b e=u ∧ G.a e=v)) →
      Walk G v w es → Walk G u w (e::es)

theorem Walk.crosses {G : Grid V E} {u v : V} {es : List E}
    (h : Walk G u v es) (c : Bool × ℕ)
    (hs : ¬ (G.side c u ↔ G.side c v)) : ∃ e ∈ es, G.cut e=c := by
  induction h with
  | nil v => exact False.elim (hs Iff.rfl)
  | @head u v w e es he hw ih =>
    by_cases huv : G.side c u ↔ G.side c v
    · obtain ⟨f,hf,hh⟩ := ih (fun hvw => hs (huv.trans hvw))
      exact ⟨f,by simp [hf],hh⟩
    · refine ⟨e,by simp,(cut_iff G e c).2 ?_⟩
      rcases he with ⟨ha,hb⟩|⟨hb,ha⟩ <;> rw [ha,hb] <;> tauto

theorem separating_cut (G : Grid V E) {u v : V} (hn : u≠v) :
    ∃ c, ¬ (G.side c u ↔ G.side c v) := by
  by_cases hx : G.x u=G.x v
  · have hy : G.y u≠G.y v := by
      intro hh
      exact hn (G.injective (Prod.ext hx hh))
    refine ⟨(true,min (G.y u) (G.y v)),?_⟩
    simp [Grid.side]
    omega
  · refine ⟨(false,min (G.x u) (G.x v)),?_⟩
    simp [Grid.side]
    omega

variable [DecidableEq E]

def Grid.load (G : Grid V E) (F : Finset E) (c : Bool × ℕ) : Finset E :=
  F.filter fun e => G.cut e=c

theorem no_three_disjoint_walks (G : Grid V E) (F : Finset E)
    (hload : ∀ c, (G.load F c).card ≤ 2)
    {u v : V} (hn : u≠v) {p q r : List E}
    (hp : Walk G u v p) (hq : Walk G u v q) (hr : Walk G u v r)
    (hF : ∀ e, e∈p ∨ e∈q ∨ e∈r → e∈F)
    (hpq : ∀ e, e∈p → e∉q)
    (hpr : ∀ e, e∈p → e∉r)
    (hqr : ∀ e, e∈q → e∉r) : False := by
  obtain ⟨c,hc⟩ := separating_cut G hn
  obtain ⟨a,ha,hac⟩ := hp.crosses c hc
  obtain ⟨b,hb,hbc⟩ := hq.crosses c hc
  obtain ⟨d,hd,hdc⟩ := hr.crosses c hc
  have hab : a≠b := fun h => hpq a ha (h ▸ hb)
  have had : a≠d := fun h => hpr a ha (h ▸ hd)
  have hbd : b≠d := fun h => hqr b hb (h ▸ hd)
  have hi : ({a,b,d} : Finset E) ⊆ G.load F c := by
    intro e he
    simp only [Finset.mem_insert, Finset.mem_singleton] at he
    rcases he with rfl|rfl|rfl <;> simp [Grid.load, hF, ha,hb,hd,hac,hbc,hdc]
  have hh := Finset.card_le_card hi
  simp [hab,had,hbd] at hh
  have := hload c
  omega

theorem one_cut_bridge (G : Grid V E) (F : Finset E) (e : E)
    (he : e∈F) (hload : (G.load F (G.cut e)).card ≤ 1)
    {p : List E} (hp : Walk G (G.a e) (G.b e) p)
    (hF : ∀ f∈p, f∈F) : e∈p := by
  obtain ⟨f,hfp,hfc⟩ := hp.crosses (G.cut e) ((cut_iff G e _).1 rfl)
  have hef : e=f := by
    by_contra hn
    have hi : ({e,f} : Finset E) ⊆ G.load F (G.cut e) := by
      intro a ha
      simp only [Finset.mem_insert, Finset.mem_singleton] at ha
      rcases ha with rfl|rfl <;> simp [Grid.load,he,hF,hfp,hfc]
    have hh := Finset.card_le_card hi
    simp [hn] at hh
    omega
  simpa [hef] using hfp

omit [DecidableEq E] in
theorem Walk.side_same_of_no_cross {G : Grid V E} {u v : V} {p : List E}
    (h : Walk G u v p) (c : Bool × ℕ)
    (hn : ∀ e∈p, G.cut e≠c) : G.side c u ↔ G.side c v := by
  by_contra hh
  obtain ⟨e,he,hc⟩ := h.crosses c hh
  exact hn e he hc

theorem Walk.one_cross {G : Grid V E} {u v : V} {p : List E}
    (h : Walk G u v p) (e : E) (he : e∈p) (hn : p.Nodup)
    (hu : ∀ f∈p, G.cut f=G.cut e → f=e) :
    ¬ (G.side (G.cut e) u ↔ G.side (G.cut e) v) := by
  induction h with
  | nil v => simp at he
  | @head u v w a es ha hw ih =>
    have hnd := List.nodup_cons.mp hn
    rcases List.mem_cons.mp he with rfl|he
    · have hvw := hw.side_same_of_no_cross (G.cut e) (fun f hf hc => hnd.1 ((hu f (by simp [hf]) hc) ▸ hf))
      have huv : ¬ (G.side (G.cut e) u ↔ G.side (G.cut e) v) := by
        have hh := (cut_iff G e (G.cut e)).1 rfl
        rcases ha with ⟨ha,hb⟩|⟨hb,ha⟩ <;> rw [ha,hb] at hh <;> tauto
      exact fun huw => huv (huw.trans hvw.symm)
    · have hne : a≠e := fun h => hnd.1 (h ▸ he)
      have hc : G.cut a≠G.cut e := fun h => hne (hu a (by simp) h)
      have huv : G.side (G.cut e) u ↔ G.side (G.cut e) v := by
        have hh : G.side (G.cut e) (G.a a) ↔ G.side (G.cut e) (G.b a) := by
          by_contra hh
          exact hc ((cut_iff G a _).2 hh)
        rcases ha with ⟨ha,hb⟩|⟨hb,ha⟩ <;> rw [ha,hb] at hh <;> tauto
      exact fun huw => ih he hnd.2 (fun f hf => hu f (by simp [hf])) (huv.symm.trans huw)

theorem cycle_two_crossings (G : Grid V E) {v : V} {p : List E}
    (hp : Walk G v v p) (hn : p.Nodup) {e : E} (he : e∈p) :
    ∃ f∈p, f≠e ∧ G.cut f=G.cut e := by
  by_contra hh
  push Not at hh
  exact hp.one_cross e he hn (fun f hf hc => by_contra fun h => hh f hf h hc) Iff.rfl

theorem cycle_all_designated (G : Grid V E) (F : Finset E) {v : V} {p : List E}
    (hp : Walk G v v p) (hn : p.Nodup) (hF : ∀ e∈p,e∈F)
    {e : E} (he : e∈p) : 2 ≤ (G.load F (G.cut e)).card := by
  obtain ⟨f,hf,hne,hc⟩ := cycle_two_crossings G hp hn he
  have hi : ({e,f} : Finset E) ⊆ G.load F (G.cut e) := by
    intro a ha
    simp only [Finset.mem_insert,Finset.mem_singleton] at ha
    rcases ha with rfl|rfl <;> simp [Grid.load,hF,he,hf,hc]
  have hh := Finset.card_le_card hi
  simp [Ne.symm hne] at hh
  exact hh

theorem cycles_cannot_share_cut (G : Grid V E) (F : Finset E)
    (hload : ∀ c, (G.load F c).card ≤ 2)
    {u : V} {p q : List E} (hp : Walk G u u p)
    (hpn : p.Nodup) (hF : ∀ e, e∈p ∨ e∈q → e∈F)
    (hd : ∀ e∈p,e∉q) {a b : E} (ha : a∈p) (hb : b∈q) :
    G.cut a≠G.cut b := by
  intro hc
  obtain ⟨f,hf,hne,hfc⟩ := cycle_two_crossings G hp hpn ha
  have hab : a≠b := fun h => hd a ha (h ▸ hb)
  have hfb : f≠b := fun h => hd f hf (h ▸ hb)
  have hi : ({a,f,b} : Finset E) ⊆ G.load F (G.cut a) := by
    intro e he
    simp only [Finset.mem_insert, Finset.mem_singleton] at he
    rcases he with rfl|rfl|rfl <;> simp [Grid.load,hF,ha,hf,hb,hfc,hc]
  have hh := Finset.card_le_card hi
  simp [Ne.symm hne,hab,hfb] at hh
  have := hload (G.cut a)
  omega

theorem same_side_avoiding_bridge (G : Grid V E) (F : Finset E)
    (e : E) (he : e∈F) (hload : (G.load F (G.cut e)).card ≤ 1)
    {u v : V} {p : List E} (hp : Walk G u v p)
    (hF : ∀ f∈p,f∈F) (hn : e∉p) :
    G.side (G.cut e) u ↔ G.side (G.cut e) v := by
  apply hp.side_same_of_no_cross
  intro f hf hc
  have hne : e≠f := fun h => hn (h ▸ hf)
  have hi : ({e,f} : Finset E) ⊆ G.load F (G.cut e) := by
    intro a ha
    simp only [Finset.mem_insert,Finset.mem_singleton] at ha
    rcases ha with rfl|rfl <;> simp [Grid.load,he,hF,hf,hc]
  have hh := Finset.card_le_card hi
  simp [hne] at hh
  omega

/-- A leaf block of the contracted forest: the two sides of its unique
ordinary edge are witnessed by actual walks avoiding that edge. -/
structure LeafBlock (G : Grid V E) (F : Finset E) (Vall : Set V) where
  block : Set V
  edge : E
  inside : V
  outside : V
  inside_mem : inside∈block
  outside_mem : outside∈Vall ∧ outside∉block
  sub : block ⊆ Vall
  edge_mem : edge∈F
  endpoint : (G.a edge=inside ∧ G.b edge=outside) ∨
    (G.b edge=inside ∧ G.a edge=outside)
  unique_cut : (G.load F (G.cut edge)).card ≤ 1
  in_walk : ∀ v∈block, ∃ p, Walk G inside v p ∧ (∀ f∈p,f∈F) ∧ edge∉p
  out_walk : ∀ v∈Vall, v∉block → ∃ p, Walk G outside v p ∧
    (∀ f∈p,f∈F) ∧ edge∉p

noncomputable def LeafBlock.direction (G : Grid V E) (F : Finset E)
    {Vall : Set V} (L : LeafBlock G F Vall) : Bool × Bool :=
  by classical exact ((G.cut L.edge).1, decide (G.side (G.cut L.edge) L.inside))

def coordinate (G : Grid V E) (d : Bool) (v : V) : ℕ :=
  if d then G.y v else G.x v

theorem leaf_extreme (G : Grid V E) (F : Finset E) {Vall : Set V}
    (L : LeafBlock G F Vall) {u v : V} (hu : u∈L.block)
    (hv : v∈Vall) (hn : v∉L.block) :
    if (L.direction G F).2 then
      coordinate G (L.direction G F).1 u < coordinate G (L.direction G F).1 v
    else coordinate G (L.direction G F).1 v < coordinate G (L.direction G F).1 u := by
  classical
  obtain ⟨p,hp,hpf,hpn⟩ := L.in_walk u hu
  obtain ⟨q,hq,hqf,hqn⟩ := L.out_walk v hv hn
  have hs := same_side_avoiding_bridge G F L.edge L.edge_mem L.unique_cut hp hpf hpn
  have ht := same_side_avoiding_bridge G F L.edge L.edge_mem L.unique_cut hq hqf hqn
  have ho : ¬(G.side (G.cut L.edge) L.inside ↔ G.side (G.cut L.edge) L.outside) := by
    have hh := (cut_iff G L.edge _).1 rfl
    rcases L.endpoint with ⟨ha,hb⟩|⟨hb,ha⟩ <;> rw [ha,hb] at hh <;> tauto
  by_cases hi : G.side (G.cut L.edge) L.inside
  · have hj : ¬ G.side (G.cut L.edge) L.outside := fun h => ho ⟨fun _=>h,fun _=>hi⟩
    have hs' := hs.mp hi
    have ht' : ¬ G.side (G.cut L.edge) v := fun h => hj (ht.mpr h)
    simp only [LeafBlock.direction, decide_eq_true_eq, hi, if_true, coordinate]
    simp only [Grid.side] at hs' ht'
    omega
  · have hj : G.side (G.cut L.edge) L.outside := by
      by_contra hh
      exact ho ⟨fun h=>False.elim (hi h),fun h=>False.elim (hh h)⟩
    have hs' : ¬ G.side (G.cut L.edge) u := fun h => hi (hs.mpr h)
    have ht' := ht.mp hj
    simp only [LeafBlock.direction, decide_eq_true_eq, hi, if_false, coordinate]
    simp only [Grid.side] at hs' ht'
    omega

theorem disjoint_leaf_directions (G : Grid V E) (F : Finset E) {Vall : Set V}
    (L M : LeafBlock G F Vall) (h : Disjoint L.block M.block) :
    L.direction G F ≠ M.direction G F := by
  intro he
  have hLM : L.inside∉M.block := fun hm => Set.disjoint_left.mp h L.inside_mem hm
  have hML : M.inside∉L.block := fun hm => Set.disjoint_left.mp h hm M.inside_mem
  have h₁ := leaf_extreme G F L L.inside_mem (M.sub M.inside_mem) hML
  have h₂ := leaf_extreme G F M M.inside_mem (L.sub L.inside_mem) hLM
  rw [he] at h₁
  split at h₁ <;> split at h₂ <;> simp_all <;> omega

theorem at_most_four_leaves (G : Grid V E) (F : Finset E) {Vall : Set V}
    {I : Type*} [Fintype I] (L : I → LeafBlock G F Vall)
    (h : ∀ i j, i≠j → Disjoint (L i).block (L j).block) : Fintype.card I ≤ 4 := by
  have hi : Function.Injective (fun i => (L i).direction G F) := by
    intro i j he
    by_contra hn
    exact disjoint_leaf_directions G F (L i) (L j) (h i j hn) he
  have hh := Fintype.card_le_of_injective _ hi
  simpa using hh

omit [DecidableEq E] in
theorem same_cut_incident_edges (G : Grid V E)
    (hs : ∀ a b, (G.a a=G.a b ∧ G.b a=G.b b) ∨
      (G.a a=G.b b ∧ G.b a=G.a b) → a=b)
    {a b : E} {u v w : V}
    (ha : (G.a a=u ∧ G.b a=v) ∨ (G.b a=u ∧ G.a a=v))
    (hb : (G.a b=v ∧ G.b b=w) ∨ (G.b b=v ∧ G.a b=w))
    (hc : G.cut a=G.cut b) : a=b := by
  have hstep : ∀ e s t, ((G.a e=s ∧ G.b e=t) ∨ (G.b e=s ∧ G.a e=t)) →
      (G.cut e=(false,min (G.x s) (G.x t)) ∧ G.y s=G.y t ∧
        (G.x s+1=G.x t ∨ G.x t+1=G.x s)) ∨
      (G.cut e=(true,min (G.y s) (G.y t)) ∧ G.x s=G.x t ∧
        (G.y s+1=G.y t ∨ G.y t+1=G.y s)) := by
    intro e s t he
    have hu := G.unit e
    unfold Grid.cut
    rcases he with ⟨ha,hb⟩|⟨hb,ha⟩ <;> rw [ha,hb] at hu ⊢
    all_goals
      rcases hu with ⟨hx,hy⟩|⟨hy,hx⟩
      · have hn : G.x s≠G.x t := by omega
        simp [hn, Ne.symm hn, min_comm]
        omega
      · have hh : G.x s=G.x t := by omega
        simp [hh, min_comm]
        omega
  have huw : u=w := by
    apply G.injective
    rcases hstep a u v ha with ⟨h1,hy1,hx1⟩|⟨h1,hx1,hy1⟩ <;>
      rcases hstep b v w hb with ⟨h2,hy2,hx2⟩|⟨h2,hx2,hy2⟩ <;>
      rw [h1,h2] at hc <;> simp at hc <;> apply Prod.ext <;> dsimp <;> omega
  apply hs
  rcases ha with ⟨ha1,ha2⟩|⟨ha2,ha1⟩ <;>
    rcases hb with ⟨hb1,hb2⟩|⟨hb2,hb1⟩ <;>
    rw [ha1,ha2,hb1,hb2,huw] <;> simp

theorem cycle_uses_two_cuts (G : Grid V E)
    (hs : ∀ a b, (G.a a=G.a b ∧ G.b a=G.b b) ∨
      (G.a a=G.b b ∧ G.b a=G.a b) → a=b)
    {v : V} {p : List E} (hp : Walk G v v p) (hn : p.Nodup)
    (hne : p≠[]) : ∃ a∈p, ∃ b∈p, G.cut a≠G.cut b := by
  cases hp with
  | nil => contradiction
  | @head u z w e es he hw =>
    obtain ⟨f,hf,hfe,hfc⟩ := cycle_two_crossings G (.head he hw) hn (by simp : e∈e::es)
    have hz : es≠[] := by
      intro h
      simp [h] at hf
      contradiction
    cases hw with
    | nil => contradiction
    | @head z t w a as ha ht =>
      exact ⟨e,by simp,a,by simp,fun h => (List.nodup_cons.mp hn).1 (by simp [same_cut_incident_edges G hs he ha h])⟩

theorem cycle_family_bound (G : Grid V E) (F : Finset E)
    (hload : ∀ c, (G.load F c).card ≤ 2)
    (hs : ∀ a b, (G.a a=G.a b ∧ G.b a=G.b b) ∨
      (G.a a=G.b b ∧ G.b a=G.a b) → a=b)
    {I : Type*} [Fintype I] (v : I → V) (p : I → List E)
    (hp : ∀ i, Walk G (v i) (v i) (p i))
    (hn : ∀ i, (p i).Nodup) (hne : ∀ i, p i≠[])
    (hF : ∀ i e, e∈p i → e∈F)
    (hd : ∀ i j, i≠j → ∀ e∈p i,e∉p j)
    (D : Finset (Bool × ℕ)) (hD : ∀ c, 2 ≤ (G.load F c).card → c∈D) :
    2 * Fintype.card I ≤ D.card := by
  classical
  choose a ha b hb hab using fun i => cycle_uses_two_cuts G hs (hp i) (hn i) (hne i)
  let pick : Bool × I → E := fun z => if z.1 then a z.2 else b z.2
  have hpick : ∀ z, pick z∈p z.2 := by
    rintro ⟨d,i⟩
    cases d <;> simp [pick,ha,hb]
  let f : Bool × I → D := fun z => ⟨G.cut (pick z), hD _ (cycle_all_designated G F (hp z.2) (hn z.2) (hF z.2) (hpick z))⟩
  have hi : Function.Injective f := by
    rintro ⟨d,i⟩ ⟨d',j⟩ he
    have hc : G.cut (pick (d,i))=G.cut (pick (d',j)) := congrArg Subtype.val he
    have hij : i=j := by
      by_contra h
      exact cycles_cannot_share_cut G F hload (hp i) (hn i)
        (fun e he => he.elim (hF i e) (hF j e)) (hd i j h)
        (hpick (d,i)) (hpick (d',j)) hc
    subst j
    cases d <;> cases d' <;> simp [pick] at hc ⊢
    · exact (hab i hc.symm).elim
    · exact (hab i hc).elim
  have hh := Fintype.card_le_of_injective f hi
  simpa using hh

theorem tree_excess_bound {I : Type*} [Fintype I] (deg : I → ℕ)
    (hpos : ∀ i, 1≤deg i)
    (hsum : (∑ i, deg i)+2=2*Fintype.card I)
    (hleaf : (Finset.univ.filter (fun i => deg i=1)).card≤4) :
    (∑ i, (deg i-2))≤2 := by
  classical
  have hid : ∀ i, deg i+(if deg i=1 then 1 else 0)=2+(deg i-2) := by
    intro i
    have := hpos i
    split <;> omega
  have hh := Finset.sum_congr (s₁:=Finset.univ) rfl (fun i _ => hid i)
  rw [Finset.sum_add_distrib, Finset.sum_add_distrib, Finset.sum_const,
      Finset.sum_ite] at hh
  simp at hh
  omega

theorem balance_arithmetic (n h v dx dy e t k D M : ℕ)
    (hcount : e+t+h+v=n) (hle : h≤v)
    (hcycle : 2*(D+k)≤D+2*t)
    (hheavy : M≤D+2*e+2*k)
    (hswap : 3*h≤M+v+dx+dy) :
    5*h+v≤2*n+dx+dy ∧ 6*h≤2*n+dx+dy ∧ h≤(2*n+dx+dy)/6 := by omega

end KozmaTan





#print axioms KozmaTan.cut_iff
#print axioms KozmaTan.Walk.crosses
#print axioms KozmaTan.separating_cut
#print axioms KozmaTan.no_three_disjoint_walks
#print axioms KozmaTan.one_cut_bridge
#print axioms KozmaTan.Walk.side_same_of_no_cross
#print axioms KozmaTan.Walk.one_cross
#print axioms KozmaTan.cycle_two_crossings
#print axioms KozmaTan.cycle_all_designated
#print axioms KozmaTan.cycles_cannot_share_cut
#print axioms KozmaTan.same_side_avoiding_bridge
#print axioms KozmaTan.leaf_extreme
#print axioms KozmaTan.disjoint_leaf_directions
#print axioms KozmaTan.at_most_four_leaves
#print axioms KozmaTan.same_cut_incident_edges
#print axioms KozmaTan.cycle_uses_two_cuts
#print axioms KozmaTan.cycle_family_bound
#print axioms KozmaTan.tree_excess_bound
#print axioms KozmaTan.balance_arithmetic
