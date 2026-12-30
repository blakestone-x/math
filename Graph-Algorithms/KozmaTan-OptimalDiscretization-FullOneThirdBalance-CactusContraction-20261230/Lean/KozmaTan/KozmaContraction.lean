import KozmaTan

namespace KozmaTan
namespace Contraction

variable {V E B : Type*} [DecidableEq E]

omit [DecidableEq E] in
theorem append {G : Grid V E} {u v w : V} {p q : List E}
    (hp : Walk G u v p) (hq : Walk G v w q) : Walk G u w (p++q) := by
  induction hp with
  | nil => simpa using hq
  | head he hp ih => exact .head he (ih hq)

omit [DecidableEq E] in
theorem reverse {G : Grid V E} {u v : V} {p : List E}
    (hp : Walk G u v p) : Walk G v u p.reverse := by
  induction hp with
  | nil => exact .nil _
  | head he hp ih =>
    rw [List.reverse_cons]
    exact append ih (.head (he.elim (fun h=>Or.inr h.symm) (fun h=>Or.inl h.symm)) (.nil _))

/-- A literal finite contraction: connected fibers use only the selected
internal edges. Every other edge is uniquely across its grid cut. -/
structure Data (G : Grid V E) (F D : Finset E) (q : V → B) where
  sub : D ⊆ F
  internal : ∀ e∈D, q (G.a e)=q (G.b e)
  connected : ∀ u v, q u=q v → ∃ p, Walk G u v p ∧ ∀ e∈p,e∈D
  ordinary : ∀ e∈F, e∉D → (G.load F (G.cut e)).card≤1

inductive QWalk (G : Grid V E) (F D : Finset E) (q : V → B) :
    B → B → List E → Prop
  | nil (a) : QWalk G F D q a a []
  | head {a b c : B} {e : E} {es : List E} :
    e∈F → e∉D →
    ((q (G.a e)=a ∧ q (G.b e)=b) ∨ (q (G.b e)=a ∧ q (G.a e)=b)) →
    QWalk G F D q b c es → QWalk G F D q a c (e::es)

theorem ordinary_not_loop {G : Grid V E} {F D : Finset E} {q : V → B}
    (C : Data G F D q) {e : E} (he : e∈F) (hn : e∉D) :
    q (G.a e)≠q (G.b e) := by
  intro h
  obtain ⟨p,hp,hD⟩ := C.connected _ _ h
  exact hn (hD _ (one_cut_bridge G F e he (C.ordinary e he hn) hp (fun f hf=>C.sub (hD f hf))))

omit [DecidableEq E] in
theorem lift {G : Grid V E} {F D : Finset E} {q : V → B}
    (C : Data G F D q) {a b : B} {es : List E}
    (hp : QWalk G F D q a b es) {u v : V} (hu : q u=a) (hv : q v=b) :
    ∃ p, Walk G u v p ∧ (∀ e∈p, e∈F) ∧ (∀ e∈p, e∈D ∨ e∈es) := by
  induction hp generalizing u v with
  | nil a =>
    obtain ⟨p,hp,hD⟩ := C.connected u v (hu.trans hv.symm)
    exact ⟨p,hp,fun e h=>C.sub (hD e h),fun e h=>Or.inl (hD e h)⟩
  | @head a b c e es heF heD he hq ih =>
    obtain ⟨s,t,hst,hs,ht⟩ : ∃ s t : V,
        ((G.a e=s ∧ G.b e=t) ∨ (G.b e=s ∧ G.a e=t)) ∧ q s=a ∧ q t=b := by
      rcases he with ⟨ha,hb⟩|⟨ha,hb⟩
      · exact ⟨G.a e,G.b e,Or.inl ⟨rfl,rfl⟩,ha,hb⟩
      · exact ⟨G.b e,G.a e,Or.inr ⟨rfl,rfl⟩,ha,hb⟩
    obtain ⟨p,hp,hpD⟩ := C.connected u s (hu.trans hs.symm)
    obtain ⟨r,hr,hrF,hrD⟩ := ih ht hv
    refine ⟨p++e::r,append hp (.head hst hr),?_,?_⟩
    · intro f hf
      rcases List.mem_append.mp hf with hf|hf
      · exact C.sub (hpD f hf)
      · rcases List.mem_cons.mp hf with rfl|hf
        · exact heF
        · exact hrF f hf
    · intro f hf
      rcases List.mem_append.mp hf with hf|hf
      · exact Or.inl (hpD f hf)
      · rcases List.mem_cons.mp hf with rfl|hf
        · exact Or.inr (by simp)
        · exact (hrD f hf).imp id (fun h=>by simp [h])

theorem quotient_bridge {G : Grid V E} {F D : Finset E} {q : V → B}
    (C : Data G F D q) {e : E} (he : e∈F) (hn : e∉D)
    {p : List E} (hp : QWalk G F D q (q (G.a e)) (q (G.b e)) p) :
    e∈p := by
  obtain ⟨r,hr,hrF,hrD⟩ := lift C hp rfl rfl
  exact (hrD e (one_cut_bridge G F e he (C.ordinary e he hn) hr hrF)).resolve_left hn

theorem quotient_bridge_reverse {G : Grid V E} {F D : Finset E} {q : V → B}
    (C : Data G F D q) {e : E} (he : e∈F) (hn : e∉D)
    {p : List E} (hp : QWalk G F D q (q (G.b e)) (q (G.a e)) p) :
    e∈p := by
  obtain ⟨r,hr,hrF,hrD⟩ := lift C hp rfl rfl
  have hv := one_cut_bridge G F e he (C.ordinary e he hn) (reverse hr) (fun f hf=>hrF f (by simpa using hf))
  exact (hrD e (by simpa using hv)).resolve_left hn

theorem quotient_no_cycle {G : Grid V E} {F D : Finset E} {q : V → B}
    (C : Data G F D q) {b : B} {p : List E}
    (hp : QWalk G F D q b b p) (hn : p.Nodup) : p=[] := by
  cases hp with
  | nil => rfl
  | @head a b c e es heF heD he hw =>
    have hh : e∈es := by
      rcases he with ⟨ha,hb⟩|⟨hb,ha⟩
      · rw [←ha,←hb] at hw
        exact quotient_bridge_reverse C heF heD hw
      · rw [←ha,←hb] at hw
        exact quotient_bridge C heF heD hw
    exact False.elim ((List.nodup_cons.mp hn).1 hh)

omit [DecidableEq E] in
theorem no_edge_between_outside_leaf {G : Grid V E} {F D : Finset E} {q : V → B}
    {l : B} {e : E}
    (hinc : ∀ f∈F, f∉D → (q (G.a f)=l ∨ q (G.b f)=l) → f=e)
    (heinc : q (G.a e)=l ∨ q (G.b e)=l)
    {a b : B} {p : List E} (hp : QWalk G F D q a b p)
    (hn : p.Nodup) (ha : a≠l) (hb : b≠l) : e∉p := by
  induction hp with
  | nil => simp
  | @head a m b f es hF hD hends hw ih =>
    have hm : m≠l := by
      intro heq
      have hfe : f=e := hinc f hF hD (by rcases hends with ⟨h1,h2⟩|⟨h1,h2⟩ <;> simp_all)
      subst f
      cases hw with
      | nil => exact hb heq
      | @head m t b g gs hgF hgD hg ht =>
        have hge := hinc g hgF hgD (by rcases hg with ⟨h1,h2⟩|⟨h1,h2⟩ <;> simp_all)
        exact (List.nodup_cons.mp hn).1 (by simp [hge])
    have hfne : f≠e := by
      intro heq
      subst f
      rcases hends with ⟨h1,h2⟩|⟨h1,h2⟩ <;> rcases heinc with h|h <;> simp_all
    exact fun h => (List.mem_cons.mp h).elim (fun h=>hfne h.symm)
        (ih (List.nodup_cons.mp hn).2 hm hb)

omit [DecidableEq E] in
theorem qappend {G : Grid V E} {F D : Finset E} {q : V → B}
    {a b c : B} {p r : List E} (hp : QWalk G F D q a b p)
    (hr : QWalk G F D q b c r) : QWalk G F D q a c (p++r) := by
  induction hp with
  | nil => simpa using hr
  | head heF heD he hw ih => exact .head heF heD he (ih hr)

omit [DecidableEq E] in
theorem split_at_edge {G : Grid V E} {F D : Finset E} {q : V → B}
    {a b : B} {p : List E} (hp : QWalk G F D q a b p) {e : E} (he : e∈p) :
    ∃ u v r s, p=r++e::s ∧ QWalk G F D q a u r ∧ QWalk G F D q v b s ∧
      ((q (G.a e)=u ∧ q (G.b e)=v) ∨ (q (G.b e)=u ∧ q (G.a e)=v)) := by
  induction hp with
  | nil => simp at he
  | @head a c b f es hfF hfD hends hw ih =>
    rcases List.mem_cons.mp he with rfl|he
    · exact ⟨a,c,[],es,rfl,.nil _,hw,hends⟩
    · obtain ⟨u,v,r,s,hs,hr,ht,h⟩ := ih he
      exact ⟨u,v,f::r,s,by simp [hs],.head hfF hfD hends hr,ht,h⟩

theorem nodup_reachable {G : Grid V E} {F D : Finset E} {q : V → B}
    {a b : B} {p : List E} (hp : QWalk G F D q a b p) :
    ∃ r, QWalk G F D q a b r ∧ r.Nodup := by
  induction hp with
  | nil => exact ⟨[],.nil _,by simp⟩
  | @head a c b e es heF heD hends hw ih =>
    obtain ⟨r,hr,hrn⟩ := ih
    by_cases he : e∈r
    · obtain ⟨u,v,t,s,hs,ht,hsw,h⟩ := split_at_edge hr he
      have hsn : s.Nodup := by
        rw [hs] at hrn
        exact (List.nodup_cons.mp (List.nodup_append.mp hrn).2.1).2
      have hes : e∉s := by
        rw [hs] at hrn
        exact (List.nodup_cons.mp (List.nodup_append.mp hrn).2.1).1
      rcases hends with ⟨h1,h2⟩|⟨h1,h2⟩ <;> rcases h with ⟨h3,h4⟩|⟨h3,h4⟩
      · have hv : c=v := h2.symm.trans h4
        rw [←hv] at hsw
        exact ⟨e::s,.head heF heD (Or.inl ⟨h1,h2⟩) hsw,List.nodup_cons.mpr ⟨hes,hsn⟩⟩
      · have hv : a=v := h1.symm.trans h4
        rw [←hv] at hsw
        exact ⟨s,hsw,hsn⟩
      · have hv : a=v := h1.symm.trans h4
        rw [←hv] at hsw
        exact ⟨s,hsw,hsn⟩
      · have hv : c=v := h2.symm.trans h4
        rw [←hv] at hsw
        exact ⟨e::s,.head heF heD (Or.inr ⟨h1,h2⟩) hsw,List.nodup_cons.mpr ⟨hes,hsn⟩⟩
    · exact ⟨e::r,.head heF heD hends hr,List.nodup_cons.mpr ⟨he,hrn⟩⟩

structure QuotientLeaf {G : Grid V E} {F D : Finset E} {q : V → B}
    (C : Data G F D q) (K : Set B) where
  leaf : B
  edge : E
  inside : V
  outside : V
  q_inside : q inside=leaf
  q_outside : q outside≠leaf
  inside_mem : leaf∈K
  outside_mem : q outside∈K
  edge_mem : edge∈F
  edge_ordinary : edge∉D
  endpoint : (G.a edge=inside ∧ G.b edge=outside) ∨
    (G.b edge=inside ∧ G.a edge=outside)
  unique_incidence : ∀ f∈F, f∉D → (q (G.a f)=leaf ∨ q (G.b f)=leaf) → f=edge
  reach : ∀ b∈K, b≠leaf → ∃ p, QWalk G F D q (q outside) b p

def leafBlock {G : Grid V E} {F D : Finset E} {q : V → B}
    {C : Data G F D q} {K : Set B} (L : QuotientLeaf C K) :
    LeafBlock G F (q ⁻¹' K) where
  block := {v | q v=L.leaf}
  edge := L.edge
  inside := L.inside
  outside := L.outside
  inside_mem := L.q_inside
  outside_mem := ⟨L.outside_mem,L.q_outside⟩
  sub := fun v hv => by
    change q v=L.leaf at hv
    change q v∈K
    rw [hv]
    exact L.inside_mem
  edge_mem := L.edge_mem
  endpoint := L.endpoint
  unique_cut := C.ordinary _ L.edge_mem L.edge_ordinary
  in_walk := by
    intro v hv
    obtain ⟨p,hp,hD⟩ := C.connected L.inside v (L.q_inside.trans hv.symm)
    exact ⟨p,hp,fun f hf=>C.sub (hD f hf),fun h=>L.edge_ordinary (hD _ h)⟩
  out_walk := by
    intro v hv hn
    obtain ⟨p,hp⟩ := L.reach (q v) hv hn
    obtain ⟨p,hp,hpn⟩ := nodup_reachable hp
    have heinc : q (G.a L.edge)=L.leaf ∨ q (G.b L.edge)=L.leaf := by
      rcases L.endpoint with ⟨h1,h2⟩|⟨h1,h2⟩ <;> simp [h1,h2,L.q_inside]
    have hne := no_edge_between_outside_leaf L.unique_incidence heinc hp hpn L.q_outside hn
    obtain ⟨r,hr,hrF,hrD⟩ := lift C hp rfl rfl
    exact ⟨r,hr,hrF,fun h=>(hrD _ h).elim L.edge_ordinary hne⟩

theorem quotient_component_four_leaves {G : Grid V E} {F D : Finset E} {q : V → B}
    {C : Data G F D q} {K : Set B}
    {I : Type*} [Fintype I] (L : I → QuotientLeaf C K)
    (hinj : Function.Injective (fun i => (L i).leaf)) : Fintype.card I≤4 := by
  apply at_most_four_leaves G F (fun i => leafBlock (L i))
  intro i j hn
  apply Set.disjoint_left.mpr
  intro v hi hj
  exact hn (hinj (hi.symm.trans hj))

/-- The actual equivalence relation generated by paths of internal edges. -/
def fiberSetoid (G : Grid V E) (D : Finset E) : Setoid V where
  r u v := ∃ p, Walk G u v p ∧ ∀ e∈p,e∈D
  iseqv := by
    constructor
    · intro x
      exact ⟨[],.nil _,by simp⟩
    · intro x y h
      obtain ⟨p,hp,hD⟩ := h
      exact ⟨p.reverse,reverse hp,fun e he=>hD e (by simpa using he)⟩
    · intro x y z h1 h2
      obtain ⟨p,hp,hD⟩ := h1
      obtain ⟨r,hr,hrD⟩ := h2
      exact ⟨p++r,append hp hr,fun e he=>(List.mem_append.mp he).elim (hD e) (hrD e)⟩

def quotientMap (G : Grid V E) (D : Finset E) : V → Quotient (fiberSetoid G D) :=
  Quotient.mk _

omit [DecidableEq E] in
theorem quotientMap_eq {G : Grid V E} {D : Finset E} {u v : V} :
    quotientMap G D u=quotientMap G D v ↔
      ∃ p, Walk G u v p ∧ ∀ e∈p,e∈D :=
  by
    change @Quotient.mk V (fiberSetoid G D) u = @Quotient.mk V (fiberSetoid G D) v ↔ _
    exact Quotient.eq

def actualData (G : Grid V E) (F D : Finset E) (hsub : D⊆F)
    (hcut : ∀ e∈F,e∉D → (G.load F (G.cut e)).card≤1) :
    Data G F D (quotientMap G D) where
  sub := hsub
  internal := by
    intro e he
    exact quotientMap_eq.mpr ⟨[e],.head (Or.inl ⟨rfl,rfl⟩) (.nil _),by simpa⟩
  connected := fun _ _ h=>quotientMap_eq.mp h
  ordinary := hcut

theorem project {G : Grid V E} {F D : Finset E} {q : V → B}
    (C : Data G F D q) {u v : V} {p : List E} (hp : Walk G u v p)
    (hF : ∀ e∈p,e∈F) : QWalk G F D q (q u) (q v) (p.filter fun e => decide (e∉D)) := by
  induction hp with
  | nil => exact .nil _
  | @head u w v e es he hw ih =>
    have hr := ih (fun f hf=>hF f (by simp [hf]))
    by_cases hD : e∈D
    · have hq : q u=q w := by
        have h := C.internal e hD
        rcases he with ⟨ha,hb⟩|⟨hb,ha⟩ <;> rw [ha,hb] at h <;> tauto
      simpa [hD,hq] using hr
    · have hends : (q (G.a e)=q u ∧ q (G.b e)=q w) ∨
        (q (G.b e)=q u ∧ q (G.a e)=q w) := by
        rcases he with ⟨ha,hb⟩|⟨hb,ha⟩ <;> simp [ha,hb]
      simpa [hD] using (QWalk.head (hF e (by simp)) hD hends hr)

theorem actual_quotient_no_cycle (G : Grid V E) (F D : Finset E) (hsub : D⊆F)
    (hcut : ∀ e∈F,e∉D → (G.load F (G.cut e)).card≤1)
    {b : Quotient (fiberSetoid G D)} {p : List E}
    (hp : QWalk G F D (quotientMap G D) b b p) (hn : p.Nodup) : p=[] :=
  quotient_no_cycle (actualData G F D hsub hcut) hp hn

noncomputable def actualLeaf {G : Grid V E} {F D : Finset E} {q : V → B}
    (C : Data G F D q) (K : Set B)
    (hconn : ∀ a∈K, ∀ b∈K, ∃ p, QWalk G F D q a b p)
    (hclosed : ∀ a∈K, ∀ b p, QWalk G F D q a b p → b∈K)
    (l : B) (hl : l∈K)
    (hex : ∃ e∈F, e∉D ∧ (q (G.a e)=l ∨ q (G.b e)=l) ∧
      ∀ f∈F, f∉D → (q (G.a f)=l ∨ q (G.b f)=l) → f=e) :
    QuotientLeaf C K := by
  classical
  let e := Classical.choose hex
  have he := Classical.choose_spec hex
  have heF : e∈F := he.1
  have heD : e∉D := he.2.1
  have heinc := he.2.2.1
  have huni := he.2.2.2
  have hne := ordinary_not_loop C heF heD
  by_cases hla : q (G.a e)=l
  · have hlb : q (G.b e)≠l := fun h=>hne (hla.trans h.symm)
    have hb : q (G.b e)∈K := hclosed l hl _ [e] (.head heF heD (Or.inl ⟨hla,rfl⟩) (.nil _))
    exact ⟨l,e,G.a e,G.b e,hla,hlb,hl,hb,heF,heD,Or.inl ⟨rfl,rfl⟩,huni,
      fun b hb' _=>hconn _ hb b hb'⟩
  · have hlb := heinc.resolve_left hla
    have ha : q (G.a e)∈K := hclosed l hl _ [e] (.head heF heD (Or.inr ⟨hlb,rfl⟩) (.nil _))
    exact ⟨l,e,G.b e,G.a e,hlb,hla,hl,ha,heF,heD,Or.inr ⟨rfl,rfl⟩,huni,
      fun b hb' _=>hconn _ ha b hb'⟩

theorem actualLeaf_vertex {G : Grid V E} {F D : Finset E} {q : V → B}
    (C : Data G F D q) (K : Set B)
    (hconn : ∀ a∈K, ∀ b∈K, ∃ p, QWalk G F D q a b p)
    (hclosed : ∀ a∈K, ∀ b p, QWalk G F D q a b p → b∈K)
    (l : B) (hl : l∈K)
    (hex : ∃ e∈F, e∉D ∧ (q (G.a e)=l ∨ q (G.b e)=l) ∧
      ∀ f∈F, f∉D → (q (G.a f)=l ∨ q (G.b f)=l) → f=e) :
    (actualLeaf C K hconn hclosed l hl hex).leaf=l := by
  unfold actualLeaf
  dsimp only
  split <;> rfl

theorem four_degree_one_vertices {G : Grid V E} {F D : Finset E} {q : V → B}
    (C : Data G F D q) (K : Set B)
    (hconn : ∀ a∈K, ∀ b∈K, ∃ p, QWalk G F D q a b p)
    (hclosed : ∀ a∈K, ∀ b p, QWalk G F D q a b p → b∈K)
    {I : Type*} [Fintype I] (l : I → B) (hinj : Function.Injective l)
    (hl : ∀ i,l i∈K)
    (hex : ∀ i, ∃ e∈F, e∉D ∧ (q (G.a e)=l i ∨ q (G.b e)=l i) ∧
      ∀ f∈F, f∉D → (q (G.a f)=l i ∨ q (G.b f)=l i) → f=e) :
    Fintype.card I≤4 := by
  apply quotient_component_four_leaves (fun i=>actualLeaf C K hconn hclosed (l i) (hl i) (hex i))
  intro i j h
  apply hinj
  simpa only [actualLeaf_vertex] using h

omit [DecidableEq E] in
theorem qreverse {G : Grid V E} {F D : Finset E} {q : V → B}
    {a b : B} {p : List E} (hp : QWalk G F D q a b p) :
    QWalk G F D q b a p.reverse := by
  induction hp with
  | nil => exact .nil _
  | head heF heD he hw ih =>
    rw [List.reverse_cons]
    exact qappend ih (.head heF heD (he.elim (fun h=>Or.inr h.symm) (fun h=>Or.inl h.symm)) (.nil _))

def component (G : Grid V E) (F D : Finset E) (q : V → B) (a : B) : Set B :=
  {b | ∃ p, QWalk G F D q a b p}

omit [DecidableEq E] in
theorem component_connected {G : Grid V E} {F D : Finset E} {q : V → B} {a : B} :
    ∀ b∈component G F D q a, ∀ c∈component G F D q a, ∃ p,QWalk G F D q b c p := by
  intro b hb c hc
  obtain ⟨p,hp⟩ := hb
  obtain ⟨r,hr⟩ := hc
  exact ⟨p.reverse++r,qappend (qreverse hp) hr⟩

omit [DecidableEq E] in
theorem component_closed {G : Grid V E} {F D : Finset E} {q : V → B} {a : B} :
    ∀ b∈component G F D q a, ∀ c p, QWalk G F D q b c p → c∈component G F D q a := by
  intro b hb c p hp
  obtain ⟨r,hr⟩ := hb
  exact ⟨r++p,qappend hr hp⟩

/-- Every component of the actual contraction has at most four
distinct degree-one quotient vertices. -/
theorem actual_four_leaves (G : Grid V E) (F D : Finset E) (hsub : D⊆F)
    (hcut : ∀ e∈F,e∉D → (G.load F (G.cut e)).card≤1)
    (a : Quotient (fiberSetoid G D))
    {I : Type*} [Fintype I] (l : I → Quotient (fiberSetoid G D))
    (hinj : Function.Injective l)
    (hl : ∀ i, l i ∈ component G F D (quotientMap G D) a)
    (hex : ∀ i, ∃ e∈F, e∉D ∧ (quotientMap G D (G.a e)=l i ∨ quotientMap G D (G.b e)=l i) ∧
      ∀ f∈F, f∉D → (quotientMap G D (G.a f)=l i ∨ quotientMap G D (G.b f)=l i) → f=e) :
    Fintype.card I≤4 :=
  four_degree_one_vertices (actualData G F D hsub hcut) _ component_connected component_closed l hinj hl hex

end Contraction
end KozmaTan

#print axioms KozmaTan.Contraction.append
#print axioms KozmaTan.Contraction.reverse
#print axioms KozmaTan.Contraction.ordinary_not_loop
#print axioms KozmaTan.Contraction.lift
#print axioms KozmaTan.Contraction.quotient_bridge
#print axioms KozmaTan.Contraction.quotient_bridge_reverse
#print axioms KozmaTan.Contraction.quotient_no_cycle
#print axioms KozmaTan.Contraction.no_edge_between_outside_leaf
#print axioms KozmaTan.Contraction.qappend
#print axioms KozmaTan.Contraction.split_at_edge
#print axioms KozmaTan.Contraction.nodup_reachable
#print axioms KozmaTan.Contraction.quotient_component_four_leaves
#print axioms KozmaTan.Contraction.quotientMap_eq
#print axioms KozmaTan.Contraction.project
#print axioms KozmaTan.Contraction.actual_quotient_no_cycle
#print axioms KozmaTan.Contraction.actualLeaf_vertex
#print axioms KozmaTan.Contraction.four_degree_one_vertices
#print axioms KozmaTan.Contraction.qreverse
#print axioms KozmaTan.Contraction.component_connected
#print axioms KozmaTan.Contraction.component_closed
#print axioms KozmaTan.Contraction.actual_four_leaves
