import SwitchingBaseline
import SwitchingShape
import SwitchingExact
namespace Switching
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace Model
universe u
variable {V S : Type u} [DecidableEq V] (D : Model V S)
variable [∀ s,Fintype (D.Pos s)]
abbrev SV := V ⊕ S
abbrev OE := Σ s:S,Shape.Incident (D.shape s)
abbrev J := D.OE×Bool
noncomputable def incrementOf (B : D.Config) (s : S) (e : Finset V) : ℚ := by
  classical
  exact if h:e∈D.shape s then D.edgeIncrement B s e h else 0
theorem incrementOf_mem (B : D.Config) (s : S) (e : Finset V) (he : e∈D.shape s) :
    D.incrementOf B s e=D.edgeIncrement B s e he := by
  classical
  simp [incrementOf,he]
structure ShapeRealization (B : D.Config) where
  cls : ∀ s,Shape.Incident (D.shape s)→Option V
  charge : ∀ s,Shape.Incident (D.shape s)→ℚ
  transition : ∀ s x y,(x.val≠y.val ∧ ({x.val,y.val} : Finset V)∈D.shape s) ↔ cls s x≠cls s y
  weight : ∀ s x y,cls s x≠cls s y →
    charge s x+charge s y=D.incrementOf B s {x.val,y.val} ∧ 0≤charge s x+charge s y
theorem shape_realization_exists (B : D.Config) (hB : D.minimalBase B)
    (hsize : ∀ s e,e∈D.shape s→e.card=2)
    (hmeet : ∀ s e f,e∈D.shape s→f∈D.shape s→(e∩f).Nonempty) :
    Nonempty (D.ShapeRealization B) := by
  classical
  have h (s : S) : ∃ (cls : Shape.Incident (D.shape s)→Option V) (charge : Shape.Incident (D.shape s)→ℚ),
      (∀ x y,(x.val≠y.val ∧ ({x.val,y.val} : Finset V)∈D.shape s) ↔ cls x≠cls y) ∧
      (∀ x y,cls x≠cls y→charge x+charge y=D.incrementOf B s {x.val,y.val} ∧ 0≤charge x+charge y) := by
    by_cases he:(D.shape s).Nonempty
    · apply Shape.shape_representation _ he (hsize s) (fun e he f hf=>hmeet s e f he hf)
      intro e he
      rw [D.incrementOf_mem B s e he]
      exact D.edgeIncrement_nonneg B hB s e he
    · refine ⟨fun _=>none,fun _=>0,?_,?_⟩
      · intro x _
        exact False.elim (he (by obtain ⟨e,he,hx⟩ := x.property; exact ⟨e,he⟩))
      · intro x _
        exact False.elim (he (by obtain ⟨e,he,hx⟩ := x.property; exact ⟨e,he⟩))
  let c := fun s=>Classical.choose (h s)
  let q := fun s=>Classical.choose (Classical.choose_spec (h s))
  refine ⟨⟨c,q,?_,?_⟩⟩
  · intro s
    exact (Classical.choose_spec (Classical.choose_spec (h s))).1
  · intro s
    exact (Classical.choose_spec (Classical.choose_spec (h s))).2
def incidenceLoc : D.J→(V⊕S)
| (⟨_,v⟩,false) => .inl v.val
| (⟨s,_⟩,true) => .inr s
def incidenceRev (i : D.J) : D.J := (i.1,!i.2)
theorem rev_invol : Function.Involutive D.incidenceRev := by
  rintro ⟨e,b⟩
  cases b <;> rfl
theorem rev_sep (i : D.J) : D.incidenceLoc (D.incidenceRev i) ≠ D.incidenceLoc i := by
  rcases i with ⟨⟨s,v⟩,b⟩
  cases b <;> simp [incidenceLoc,incidenceRev]
namespace ShapeRealization
variable {D} {B : D.Config} (R : D.ShapeRealization B)
def rawClass : D.J→S⊕Option V
| (⟨s,_⟩,false) => .inl s
| (⟨s,v⟩,true) => .inr (R.cls s v)
def rawCharge : D.J→ℚ
| (⟨_,_⟩,false) => 0
| (⟨s,v⟩,true) => R.charge s v
def net [DecidableEq S] (a b : V) : Net (V⊕S) D.J where
  loc := D.incidenceLoc
  rev := D.incidenceRev
  rev_inv := D.rev_invol
  rev_sep := D.rev_sep
  Class := fun _=>S⊕Option V
  cls := fun _ i=>R.rawClass i.val
  n := fun v=>if v=Sum.inl a∨v=Sum.inl b then 1 else 2
theorem n_net [DecidableEq S] (a b : V) (v : (V⊕S)) :
    (R.net a b).n v=if v=Sum.inl a∨v=Sum.inl b then 1 else 2 := rfl
theorem original_class (s t : S) (x : Shape.Incident (D.shape s)) (y : Shape.Incident (D.shape t)) :
    R.rawClass (⟨s,x⟩,false)≠R.rawClass (⟨t,y⟩,false) ↔ s≠t := by
  simp [rawClass]
theorem switch_class (s : S) (x y : Shape.Incident (D.shape s)) :
    R.rawClass (⟨s,x⟩,true)≠R.rawClass (⟨s,y⟩,true) ↔
      (x.val≠y.val ∧ ({x.val,y.val} : Finset V)∈D.shape s) := by
  simpa [rawClass] using (R.transition s x y).symm
theorem switch_charge_exact (s : S) (x y : Shape.Incident (D.shape s))
    (hxy : x.val≠y.val) (he : ({x.val,y.val} : Finset V)∈D.shape s) :
    R.rawCharge (⟨s,x⟩,true)+R.rawCharge (⟨s,y⟩,true)=
      D.edgeIncrement B s {x.val,y.val} he := by
  have hh := (R.weight s x y ((R.transition s x y).1 ⟨hxy,he⟩)).1
  rw [D.incrementOf_mem B s _ he] at hh
  exact hh
theorem pair_charge_nonneg (i j : D.J) (hv : D.incidenceLoc i=D.incidenceLoc j)
    (hc : R.rawClass i≠R.rawClass j) : 0≤R.rawCharge i+R.rawCharge j := by
  rcases i with ⟨⟨s,x⟩,p⟩
  rcases j with ⟨⟨t,y⟩,q⟩
  cases p <;> cases q
  · simp [rawCharge]
  · simp [incidenceLoc] at hv
  · simp [incidenceLoc] at hv
  · have hst : s=t := Sum.inr.inj hv
    subst t
    exact (R.weight s x y (fun h=>hc (congrArg Sum.inr h))).2
theorem terminal_charge_zero (a b : V) (i : D.J)
    (h : D.incidenceLoc i=Sum.inl a∨D.incidenceLoc i=Sum.inl b) : R.rawCharge i=0 := by
  rcases i with ⟨⟨s,v⟩,q⟩
  cases q
  · rfl
  · simp [incidenceLoc] at h
theorem chargeHyp [DecidableEq S] (a b : V) : (R.net a b).ChargeHyp (Sum.inl a) (Sum.inl b) R.rawCharge := by
  refine ⟨R.terminal_charge_zero a b,?_⟩
  intro v i j hc
  exact R.pair_charge_nonneg i.val j.val (i.property.trans j.property.symm) hc
end ShapeRealization
namespace TaggedPath
variable {D} {a b : V} (P : D.TaggedPath a b)
abbrev K := Fin (P.vertices.length-1)
def leftVal (k : P.K) : V := P.vertices[k.val]'(by have:=k.isLt; omega)
def rightVal (k : P.K) : V := P.vertices[k.val+1]'(by have:=k.isLt; omega)
omit [(s : S) → Fintype (D.Pos s)] in
theorem val_ne (k : P.K) : P.leftVal k≠P.rightVal k := by
  intro h
  have hb := P.simple.getElem_inj_iff.mp h
  omega
def leftEdge (k : P.K) : D.OE :=
  ⟨P.tag k,⟨P.leftVal k, pairAt P.vertices k,P.edge_in_shape k,by simp [pairAt,leftVal]⟩⟩
def rightEdge (k : P.K) : D.OE :=
  ⟨P.tag k,⟨P.rightVal k, pairAt P.vertices k,P.edge_in_shape k,by simp [pairAt,rightVal]⟩⟩
theorem left_right_ne (k : P.K) : P.leftEdge k≠P.rightEdge k := by
  intro h
  exact P.val_ne k (congrArg (fun e:D.OE=>e.2.val) h)
variable [DecidableEq S]
noncomputable def blockF (k : P.K) : Finset D.J := by
  classical
  exact ({P.leftEdge k,P.rightEdge k}:Finset D.OE).product Finset.univ
noncomputable def taggedF : Finset D.J := by
  classical
  exact Finset.univ.biUnion P.blockF
theorem mem_blockF (k : P.K) (i : D.J) :
    i∈P.blockF k ↔ i.1=P.leftEdge k∨i.1=P.rightEdge k := by
  classical
  simp [blockF]
theorem mem_taggedF (i : D.J) :
    i∈P.taggedF ↔ ∃ k : P.K,i.1=P.leftEdge k∨i.1=P.rightEdge k := by
  classical
  simp [taggedF,mem_blockF]
theorem taggedF_symmetric (B : D.Config) (R : D.ShapeRealization B) :
    (R.net a b).Symmetric P.taggedF := by
  intro i hi
  exact (P.mem_taggedF _).2 ((P.mem_taggedF i).1 hi)
theorem taggedF_weight (B : D.Config) (R : D.ShapeRealization B) :
    Net.weight P.taggedF R.rawCharge =
      ∑ k,D.edgeIncrement B (P.tag k) (pairAt P.vertices k) (P.edge_in_shape k) := by
  classical
  have hdisj : (↑(Finset.univ:Finset P.K) : Set P.K).PairwiseDisjoint P.blockF := by
    intro i hi j hj hij
    apply Finset.disjoint_left.mpr
    intro e hei hej
    have h1 : e.1.1=P.tag i := ((P.mem_blockF i e).1 hei).elim
      (fun h=>congrArg Sigma.fst h) (fun h=>congrArg Sigma.fst h)
    have h2 : e.1.1=P.tag j := ((P.mem_blockF j e).1 hej).elim
      (fun h=>congrArg Sigma.fst h) (fun h=>congrArg Sigma.fst h)
    exact hij (P.unique_tag (h1.symm.trans h2))
  unfold Net.weight taggedF
  rw [Finset.sum_biUnion hdisj]
  apply Finset.sum_congr rfl
  intro k _
  unfold blockF
  rw [Finset.product_eq_sprod,Finset.sum_product ({P.leftEdge k,P.rightEdge k}:Finset D.OE) (Finset.univ:Finset Bool) R.rawCharge,Finset.sum_pair (P.left_right_ne k)]
  have hb : (Finset.univ:Finset Bool)={false,true} := by decide
  rw [hb,Finset.sum_pair (by decide : false≠true),Finset.sum_pair (by decide : false≠true)]
  change (0+R.rawCharge (P.leftEdge k,true))+(0+R.rawCharge (P.rightEdge k,true))=_
  rw [zero_add,zero_add]
  exact R.switch_charge_exact (P.tag k) (P.leftEdge k).2 (P.rightEdge k).2 (P.val_ne k) (P.edge_in_shape k)
theorem original_mem_fiber (i : D.J) (v : V) :
    i∈P.taggedF ∧ D.incidenceLoc i=Sum.inl v ↔
      ∃ k : P.K,(i=(P.leftEdge k,false) ∧ P.leftVal k=v) ∨
        (i=(P.rightEdge k,false) ∧ P.rightVal k=v) := by
  constructor
  · rintro ⟨hi,hv⟩
    obtain ⟨k,hk|hk⟩ := (P.mem_taggedF i).1 hi
    · refine ⟨k,Or.inl ?_⟩
      rcases i with ⟨e,q⟩
      change e=P.leftEdge k at hk
      subst e
      cases q
      · exact ⟨rfl,Sum.inl.inj hv⟩
      · cases hv
    · refine ⟨k,Or.inr ?_⟩
      rcases i with ⟨e,q⟩
      change e=P.rightEdge k at hk
      subst e
      cases q
      · exact ⟨rfl,Sum.inl.inj hv⟩
      · cases hv
  · rintro ⟨k,⟨rfl,hk⟩|⟨rfl,hk⟩⟩
    · exact ⟨(P.mem_taggedF _).2 ⟨k,Or.inl rfl⟩,congrArg Sum.inl hk⟩
    · exact ⟨(P.mem_taggedF _).2 ⟨k,Or.inr rfl⟩,congrArg Sum.inl hk⟩
theorem switch_mem_fiber (i : D.J) (s : S) :
    i∈P.taggedF ∧ D.incidenceLoc i=Sum.inr s ↔
      ∃ k : P.K,P.tag k=s ∧ (i=(P.leftEdge k,true)∨i=(P.rightEdge k,true)) := by
  constructor
  · rintro ⟨hi,hv⟩
    obtain ⟨k,hk|hk⟩ := (P.mem_taggedF i).1 hi
    · rcases i with ⟨e,q⟩
      change e=P.leftEdge k at hk
      subst e
      cases q
      · cases hv
      · exact ⟨k,Sum.inr.inj hv,Or.inl rfl⟩
    · rcases i with ⟨e,q⟩
      change e=P.rightEdge k at hk
      subst e
      cases q
      · cases hv
      · exact ⟨k,Sum.inr.inj hv,Or.inr rfl⟩
  · rintro ⟨k,hk,rfl|rfl⟩
    · exact ⟨(P.mem_taggedF _).2 ⟨k,Or.inl rfl⟩,congrArg Sum.inr hk⟩
    · exact ⟨(P.mem_taggedF _).2 ⟨k,Or.inr rfl⟩,congrArg Sum.inr hk⟩
section Matching
variable [Fintype V] [Fintype S]
noncomputable local instance : Fintype D.OE := by classical exact Fintype.ofFinite _
variable {B : D.Config} (R : D.ShapeRealization B)
noncomputable abbrev X (v : V⊕S) := Net.GlobalMatching.localX (D:=R.net a b) (F:=P.taggedF) v
theorem local_pair_pattern (v : V⊕S) (i j : (R.net a b).Inc v)
    (he : P.X R v={i,j}) (hc : (R.net a b).cls v i≠(R.net a b).cls v j) :
    (P.X R v).card=2 ∧ Set.InjOn ((R.net a b).cls v) (↑(P.X R v) : Set ((R.net a b).Inc v)) := by
  classical
  have hne : i≠j := fun h=>hc (congrArg ((R.net a b).cls v) h)
  constructor
  · rw [he,Finset.card_pair hne]
  · intro x hx y hy h
    change x∈P.X R v at hx
    change y∈P.X R v at hy
    rw [he] at hx hy
    simp only [Finset.mem_insert,Finset.mem_singleton] at hx hy
    rcases hx with rfl|rfl <;> rcases hy with rfl|rfl
    · rfl
    · exact False.elim (hc h)
    · exact False.elim (hc h.symm)
    · rfl
open Classical in
theorem switch_local_pattern (s : S) :
    (P.X R (Sum.inr s)).card=0 ∨
    (P.X R (Sum.inr s)).card=2 ∧ Set.InjOn ((R.net a b).cls (Sum.inr s))
      (↑(P.X R (Sum.inr s)) : Set ((R.net a b).Inc (Sum.inr s))) := by
  by_cases h:∃ k:P.K,P.tag k=s
  · obtain ⟨k,hk⟩ := h
    let i : (R.net a b).Inc (Sum.inr s) := ⟨(P.leftEdge k,true),congrArg Sum.inr hk⟩
    let j : (R.net a b).Inc (Sum.inr s) := ⟨(P.rightEdge k,true),congrArg Sum.inr hk⟩
    have he : P.X R (Sum.inr s)={i,j} := by
      ext x
      rw [Net.GlobalMatching.mem_localX]
      constructor
      · intro hx
        obtain ⟨l,hl,he|he⟩ := (P.switch_mem_fiber x.val s).1 ⟨hx,x.property⟩
        · have hlk := P.unique_tag (hl.trans hk.symm)
          subst l
          exact Finset.mem_insert.mpr (Or.inl (Subtype.ext he)) 
        · have hlk := P.unique_tag (hl.trans hk.symm)
          subst l
          exact Finset.mem_insert_of_mem (Finset.mem_singleton.mpr (Subtype.ext he))
      · intro hx
        rcases Finset.mem_insert.mp hx with rfl|hx
        · exact (P.mem_taggedF _).2 ⟨k,Or.inl rfl⟩
        · have h := Finset.mem_singleton.mp hx
          subst x
          exact (P.mem_taggedF _).2 ⟨k,Or.inr rfl⟩
    right
    refine P.local_pair_pattern R (Sum.inr s) i j he ?_
    exact (R.switch_class (P.tag k) (P.leftEdge k).2 (P.rightEdge k).2).2 ⟨P.val_ne k,P.edge_in_shape k⟩
  · left
    rw [Finset.card_eq_zero]
    apply Finset.eq_empty_iff_forall_notMem.mpr
    intro i hi
    obtain ⟨k,hk,_⟩ := (P.switch_mem_fiber i.val s).1 ⟨(Net.GlobalMatching.mem_localX _ _).1 hi,i.property⟩
    exact h ⟨k,hk⟩
theorem original_mem_index (v : V) (n : Nat) (hn : n<P.vertices.length)
    (hnv : P.vertices[n]=v) (i : (R.net a b).Inc (Sum.inl v)) :
    i∈P.X R (Sum.inl v) ↔
      (∃ k:P.K,k.val=n ∧ i.val=(P.leftEdge k,false)) ∨
      (∃ k:P.K,k.val+1=n ∧ i.val=(P.rightEdge k,false)) := by
  rw [Net.GlobalMatching.mem_localX]
  constructor
  · intro hi
    obtain ⟨k,⟨he,hk⟩|⟨he,hk⟩⟩ := (P.original_mem_fiber i.val v).1 ⟨hi,i.property⟩
    · exact Or.inl ⟨k,P.simple.getElem_inj_iff.mp (hk.trans hnv.symm),he⟩
    · exact Or.inr ⟨k,P.simple.getElem_inj_iff.mp (hk.trans hnv.symm),he⟩
  · rintro (⟨k,hk,he⟩|⟨k,hk,he⟩)
    · rw [he]
      exact (P.mem_taggedF _).2 ⟨k,Or.inl rfl⟩
    · rw [he]
      exact (P.mem_taggedF _).2 ⟨k,Or.inr rfl⟩
omit [(s : S) → Fintype (D.Pos s)] [DecidableEq S] [Fintype V] [Fintype S] in
theorem path_nonempty : P.vertices≠[] := by
  intro h
  have h' := P.first
  simp [h] at h'
omit [(s : S) → Fintype (D.Pos s)] [DecidableEq S] [Fintype V] [Fintype S] in
theorem first_val : P.vertices[0]'((List.length_pos_iff_ne_nil).mpr P.path_nonempty)=a := by
  have h := P.first
  rw [List.head?_eq_some_head P.path_nonempty,List.head_eq_getElem] at h
  exact Option.some.inj h
omit [(s : S) → Fintype (D.Pos s)] [DecidableEq S] [Fintype V] [Fintype S] in
theorem last_val : P.vertices[P.vertices.length-1]'(by have:=(List.length_pos_iff_ne_nil).mpr P.path_nonempty; omega)=b := by
  have h := P.last
  rw [List.getLast?_eq_some_getLast P.path_nonempty,List.getLast_eq_getElem] at h
  exact Option.some.inj h
omit [(s : S) → Fintype (D.Pos s)] [DecidableEq S] [Fintype V] [Fintype S] in
theorem length_two (hab : a≠b) : 2≤P.vertices.length := by
  have hpos := (List.length_pos_iff_ne_nil).mpr P.path_nonempty
  by_contra h
  have he : P.vertices.length-1=0 := by omega
  have h1 := P.first_val
  have h2 := P.last_val
  exact hab (h1.symm.trans ((P.simple.getElem_inj_iff.mpr he.symm).trans h2))
open Classical in
theorem original_a_card (hab : a≠b) : (P.X R (Sum.inl a)).card=1 := by
  let k : P.K := ⟨0,by have:=P.length_two hab; omega⟩
  let i : (R.net a b).Inc (Sum.inl a) := ⟨(P.leftEdge k,false),congrArg Sum.inl P.first_val⟩
  have he : P.X R (Sum.inl a)={i} := by
    ext x
    rw [P.original_mem_index R a 0 ((List.length_pos_iff_ne_nil).mpr P.path_nonempty) P.first_val,Finset.mem_singleton]
    constructor
    · rintro (⟨j,hj,hx⟩|⟨j,hj,hx⟩)
      · have he : j=k := Fin.ext hj
        subst j
        exact Subtype.ext hx
      · omega
    · rintro rfl
      exact Or.inl ⟨k,rfl,rfl⟩
  rw [he,Finset.card_singleton]
open Classical in
theorem original_b_card (hab : a≠b) : (P.X R (Sum.inl b)).card=1 := by
  have hlen := P.length_two hab
  let k : P.K := ⟨P.vertices.length-2,by omega⟩
  have hk : k.val+1=P.vertices.length-1 := by dsimp [k]; omega
  have hv : P.rightVal k=b := (P.simple.getElem_inj_iff.mpr hk).trans P.last_val
  let i : (R.net a b).Inc (Sum.inl b) := ⟨(P.rightEdge k,false),congrArg Sum.inl hv⟩
  have he : P.X R (Sum.inl b)={i} := by
    ext x
    rw [P.original_mem_index R b (P.vertices.length-1) (by omega) P.last_val,Finset.mem_singleton]
    constructor
    · rintro (⟨j,hj,hx⟩|⟨j,hj,hx⟩)
      · have := j.isLt
        omega
      · have hjk : j=k := Fin.ext (by dsimp [k]; omega)
        subst j
        exact Subtype.ext hx
    · rintro rfl
      exact Or.inr ⟨k,hk,rfl⟩
  rw [he,Finset.card_singleton]
open Classical in
theorem original_other_pattern (v : V) (hva : v≠a) (hvb : v≠b) :
    (P.X R (Sum.inl v)).card=0 ∨
    (P.X R (Sum.inl v)).card=2 ∧ Set.InjOn ((R.net a b).cls (Sum.inl v))
      (↑(P.X R (Sum.inl v)) : Set ((R.net a b).Inc (Sum.inl v))) := by
  by_cases hv:v∈P.vertices
  · obtain ⟨n,hn,hnv⟩ := List.getElem_of_mem hv
    have hn0 : 0<n := by
      by_contra h
      have he : n=0 := by omega
      exact hva (hnv.symm.trans ((P.simple.getElem_inj_iff.mpr he).trans P.first_val))
    have hnl : n<P.vertices.length-1 := by
      by_contra h
      have he : n=P.vertices.length-1 := by omega
      exact hvb (hnv.symm.trans ((P.simple.getElem_inj_iff.mpr he).trans P.last_val))
    let k : P.K := ⟨n,hnl⟩
    let l : P.K := ⟨n-1,by omega⟩
    have hl : l.val+1=n := by dsimp [l]; omega
    have hleft : P.leftVal k=v := hnv
    have hright : P.rightVal l=v := (P.simple.getElem_inj_iff.mpr hl).trans hnv
    let i : (R.net a b).Inc (Sum.inl v) := ⟨(P.leftEdge k,false),congrArg Sum.inl hleft⟩
    let j : (R.net a b).Inc (Sum.inl v) := ⟨(P.rightEdge l,false),congrArg Sum.inl hright⟩
    have he : P.X R (Sum.inl v)={i,j} := by
      ext x
      rw [P.original_mem_index R v n hn hnv]
      constructor
      · rintro (⟨q,hq,hx⟩|⟨q,hq,hx⟩)
        · have heq : q=k := Fin.ext hq
          subst q
          exact Finset.mem_insert.mpr (Or.inl (Subtype.ext hx))
        · have heq : q=l := Fin.ext (by dsimp [l]; omega)
          subst q
          exact Finset.mem_insert_of_mem (Finset.mem_singleton.mpr (Subtype.ext hx))
      · intro hx
        rcases Finset.mem_insert.mp hx with rfl|hx
        · exact Or.inl ⟨k,rfl,rfl⟩
        · have heq := Finset.mem_singleton.mp hx
          subst x
          exact Or.inr ⟨l,hl,rfl⟩
    right
    refine P.local_pair_pattern R (Sum.inl v) i j he ?_
    exact (R.original_class (P.tag k) (P.tag l) (P.leftEdge k).2 (P.rightEdge l).2).2
      (fun h=>by have hh:=congrArg Fin.val (P.unique_tag h); dsimp [k,l] at hh; omega)
  · left
    rw [Finset.card_eq_zero]
    apply Finset.eq_empty_iff_forall_notMem.mpr
    intro i hi
    obtain ⟨k,⟨he,hk⟩|⟨he,hk⟩⟩ := (P.original_mem_fiber i.val v).1 ⟨(Net.GlobalMatching.mem_localX _ _).1 hi,i.property⟩
    · exact hv (hk ▸ List.getElem_mem (by have:=k.isLt; omega))
    · exact hv (hk ▸ List.getElem_mem (by have:=k.isLt; omega))
theorem taggedF_matching (hab : a≠b) : Nonempty ((R.net a b).GlobalMatching P.taggedF) := by
  apply (Net.global_pattern_iff (Sum.inl a) (Sum.inl b) (R.n_net a b)).2
  refine ⟨P.taggedF_symmetric B R,?_⟩
  intro v
  cases v with
  | inl v =>
    by_cases h:v=a∨v=b
    · rw [if_pos (h.elim (fun h=>Or.inl (congrArg Sum.inl h)) (fun h=>Or.inr (congrArg Sum.inl h)))]
      rcases h with rfl|rfl
      · exact P.original_a_card R hab
      · exact P.original_b_card R hab
    · rw [if_neg (fun h' => h (h'.elim (fun h=>Or.inl (Sum.inl.inj h)) (fun h=>Or.inr (Sum.inl.inj h))))]
      exact P.original_other_pattern R v (fun he=>h (Or.inl he)) (fun he=>h (Or.inr he))
  | inr s =>
    rw [if_neg (by intro h; rcases h with h|h <;> cases h)]
    exact P.switch_local_pattern R s
end Matching
end TaggedPath
namespace ShapeRealization
variable {D} {B : D.Config} (R : D.ShapeRealization B)
variable [Fintype V] [Fintype S] [DecidableEq S]
noncomputable local instance : Fintype D.OE := by classical exact Fintype.ofFinite _
variable {a b : V} {F : Finset D.J}
noncomputable abbrev switchX (s : S) :=
  Net.GlobalMatching.localX (D:=R.net a b) (F:=F) (Sum.inr s)
def neighbor (s : S) (i : (R.net a b).Inc (Sum.inr s)) : V := i.val.1.2.val
omit [Fintype V] [Fintype S] in
theorem switch_port_form (s : S) (i : (R.net a b).Inc (Sum.inr s)) :
    ∃ x : Shape.Incident (D.shape s),i.val=(⟨s,x⟩,true) := by
  obtain ⟨⟨⟨t,x⟩,q⟩,hi⟩ := i
  change D.incidenceLoc (⟨t,x⟩,q)=Sum.inr s at hi
  cases q
  · cases hi
  · have h : t=s := Sum.inr.inj hi
    subst t
    exact ⟨x,rfl⟩
structure ChosenSwitch (s : S) where
  pos : D.Pos s
  covers : ∀ (i j : (R.net a b).Inc (Sum.inr s)), i∈R.switchX (a:=a) (b:=b) (F:=F) s →
    j∈R.switchX (a:=a) (b:=b) (F:=F) s →
    R.neighbor (a:=a) (b:=b) s i≠R.neighbor (a:=a) (b:=b) s j →
    D.supply s pos=some {R.neighbor (a:=a) (b:=b) s i,R.neighbor (a:=a) (b:=b) s j}
  costEq : D.cost s pos-D.cost s (B s)=(R.net a b).mass F R.rawCharge (Sum.inr s)
theorem switch_fiber_of_eq_empty (s : S)
    (h : R.switchX (a:=a) (b:=b) (F:=F) s=∅) :
    F.filter (fun i=>D.incidenceLoc i=Sum.inr s)=∅ := by
  apply Finset.eq_empty_iff_forall_notMem.mpr
  intro i hi
  obtain ⟨hi',hs⟩ := Finset.mem_filter.mp hi
  have hm : (⟨i,hs⟩ : (R.net a b).Inc (Sum.inr s))∈R.switchX (a:=a) (b:=b) (F:=F) s :=
    (Net.GlobalMatching.mem_localX _ _).2 hi'
  rw [h] at hm
  exact Finset.notMem_empty _ hm
theorem switch_fiber_of_eq_pair (s : S) (i j : (R.net a b).Inc (Sum.inr s))
    (h : R.switchX (a:=a) (b:=b) (F:=F) s={i,j}) :
    F.filter (fun k=>D.incidenceLoc k=Sum.inr s)={i.val,j.val} := by
  classical
  ext k
  rw [Finset.mem_filter]
  constructor
  · rintro ⟨hk,hks⟩
    have hm : (⟨k,hks⟩ : (R.net a b).Inc (Sum.inr s))∈R.switchX (a:=a) (b:=b) (F:=F) s :=
      (Net.GlobalMatching.mem_localX _ _).2 hk
    rw [h] at hm
    rcases Finset.mem_insert.mp hm with hi|hj
    · exact Finset.mem_insert.mpr (Or.inl (congrArg Subtype.val hi))
    · exact Finset.mem_insert_of_mem (Finset.mem_singleton.mpr (congrArg Subtype.val (Finset.mem_singleton.mp hj)))
  · intro hk
    have hi : i∈R.switchX (a:=a) (b:=b) (F:=F) s := by rw [h]; simp
    have hj : j∈R.switchX (a:=a) (b:=b) (F:=F) s := by rw [h]; simp
    rcases Finset.mem_insert.mp hk with hi'|hj'
    · rw [hi']
      exact ⟨(Net.GlobalMatching.mem_localX _ _).1 hi,i.property⟩
    · rw [Finset.mem_singleton.mp hj']
      exact ⟨(Net.GlobalMatching.mem_localX _ _).1 hj,j.property⟩
theorem chosenSwitch_exists (M : (R.net a b).GlobalMatching F) (s : S) :
    Nonempty (R.ChosenSwitch (a:=a) (b:=b) (F:=F) s) := by
  classical
  have hpat := ((Net.global_pattern_iff (Sum.inl a) (Sum.inl b) (R.n_net a b)).1 ⟨M⟩).2 (Sum.inr s)
  rw [if_neg (by intro h; rcases h with h|h <;> cases h)] at hpat
  change (R.switchX (a:=a) (b:=b) (F:=F) s).card=0 ∨
    ((R.switchX (a:=a) (b:=b) (F:=F) s).card=2 ∧
    Set.InjOn ((R.net a b).cls (Sum.inr s)) (↑(R.switchX (a:=a) (b:=b) (F:=F) s) : Set ((R.net a b).Inc (Sum.inr s)))) at hpat
  rcases hpat with hzero|⟨htwo,hinj⟩
  · have he : R.switchX (a:=a) (b:=b) (F:=F) s=∅ := Finset.card_eq_zero.mp hzero
    refine ⟨⟨B s,?_,?_⟩⟩
    · intro i j hi hj _
      rw [he] at hi
      exact False.elim (Finset.notMem_empty _ hi)
    · change D.cost s (B s)-D.cost s (B s)=∑ i∈F.filter (fun i=>D.incidenceLoc i=Sum.inr s),R.rawCharge i
      rw [R.switch_fiber_of_eq_empty s he,Finset.sum_empty,sub_self]
  · obtain ⟨i,j,hij,he⟩ := Finset.card_eq_two.mp htwo
    have hi : i∈R.switchX (a:=a) (b:=b) (F:=F) s := by rw [he]; simp
    have hj : j∈R.switchX (a:=a) (b:=b) (F:=F) s := by rw [he]; simp
    have hc : R.rawClass i.val≠R.rawClass j.val := fun h=>hij (hinj hi hj h)
    obtain ⟨x,hx⟩ := R.switch_port_form s i
    obtain ⟨y,hy⟩ := R.switch_port_form s j
    have hxy : x.val≠y.val ∧ ({x.val,y.val}:Finset V)∈D.shape s := by
      apply (R.switch_class s x y).1
      rwa [hx,hy] at hc
    let pos := D.minPosition s {x.val,y.val} hxy.2
    refine ⟨⟨pos,?_,?_⟩⟩
    · intro p q hp hq hpq
      rw [he] at hp hq
      simp only [Finset.mem_insert,Finset.mem_singleton] at hp hq
      have hi_x : R.neighbor (a:=a) (b:=b) s i=x.val := congrArg (fun z:D.J=>z.1.2.val) hx
      have hj_y : R.neighbor (a:=a) (b:=b) s j=y.val := congrArg (fun z:D.J=>z.1.2.val) hy
      rcases hp with rfl|rfl <;> rcases hq with rfl|rfl
      · contradiction
      · rw [hi_x,hj_y]
        exact (D.minPosition_spec _ _ _).1
      · rw [hi_x,hj_y,Finset.pair_comm y.val x.val]
        exact (D.minPosition_spec _ _ _).1
      · contradiction
    · change D.cost s pos-D.cost s (B s)=∑ k∈F.filter (fun k=>D.incidenceLoc k=Sum.inr s),R.rawCharge k
      rw [R.switch_fiber_of_eq_pair s i j he,Finset.sum_pair (fun h=>hij (Subtype.ext h)),hx,hy]
      exact (R.switch_charge_exact s x y hxy.1 hxy.2).symm
noncomputable def chosen (M : (R.net a b).GlobalMatching F) (s : S) :
    R.ChosenSwitch (a:=a) (b:=b) (F:=F) s :=
  Classical.choice (R.chosenSwitch_exists M s)
noncomputable def configOf (M : (R.net a b).GlobalMatching F) : D.Config :=
  fun s=>(R.chosen M s).pos
theorem configOf_weight (M : (R.net a b).GlobalMatching F) :
    D.configWeight (R.configOf M)=D.baseWeight B+Net.weight F R.rawCharge := by
  classical
  have hsum : (∑ s,(D.cost s (R.configOf M s)-D.cost s (B s))) =
      ∑ s,(R.net a b).mass F R.rawCharge (Sum.inr s) := by
    apply Finset.sum_congr rfl
    intro s _
    exact (R.chosen M s).costEq
  have hzero (v : V) : (R.net a b).mass F R.rawCharge (Sum.inl v)=0 := by
    unfold Net.mass
    apply Finset.sum_eq_zero
    intro i hi
    exact R.terminal_charge_zero v v i (Or.inl (Finset.mem_filter.mp hi).2)
  have htotal : Net.weight F R.rawCharge=∑ s,(R.net a b).mass F R.rawCharge (Sum.inr s) := by
    unfold Net.weight
    rw [←Finset.sum_fiberwise F (R.net a b).loc R.rawCharge,Fintype.sum_sum_type]
    change (∑ v : V,(R.net a b).mass F R.rawCharge (Sum.inl v))+
      (∑ s : S,(R.net a b).mass F R.rawCharge (Sum.inr s))= _
    rw [show (∑ v : V,(R.net a b).mass F R.rawCharge (Sum.inl v))=0 from Finset.sum_eq_zero (fun v _=>hzero v),zero_add]
  rw [Finset.sum_sub_distrib] at hsum
  rw [←htotal] at hsum
  unfold Model.configWeight Model.baseWeight
  linarith
def ReachProp (M : (R.net a b).GlobalMatching F) : V⊕S→Prop
| Sum.inl v => Relation.ReflTransGen (D.realizedAdj (R.configOf M)) a v
| Sum.inr s => ∀ i : (R.net a b).Inc (Sum.inr s), i∈R.switchX (a:=a) (b:=b) (F:=F) s →
     Relation.ReflTransGen (D.realizedAdj (R.configOf M)) a (R.neighbor (a:=a) (b:=b) s i)
theorem reachProp_step (M : (R.net a b).GlobalMatching F) {v w : V⊕S}
    (h : (R.net a b).chosenAdj F v w) (hv : R.ReachProp M v) : R.ReachProp M w := by
  obtain ⟨i,hi,hl,hr⟩ := h
  subst v
  subst w
  rcases i with ⟨⟨s,x⟩,q⟩
  cases q
  · change Relation.ReflTransGen (D.realizedAdj (R.configOf M)) a x.val at hv
    change ∀ j : (R.net a b).Inc (Sum.inr s), j∈R.switchX (a:=a) (b:=b) (F:=F) s →
      Relation.ReflTransGen (D.realizedAdj (R.configOf M)) a (R.neighbor (a:=a) (b:=b) s j)
    intro j hj
    let i : (R.net a b).Inc (Sum.inr s) := ⟨(⟨s,x⟩,true),rfl⟩
    have hi' : i∈R.switchX (a:=a) (b:=b) (F:=F) s :=
      (Net.GlobalMatching.mem_localX _ _).2 (M.selected_symmetric _ hi)
    by_cases he : x.val=R.neighbor (a:=a) (b:=b) s j
    · rwa [←he]
    · apply hv.tail
      refine ⟨he, s,?_⟩
      exact (R.chosen M s).covers i j hi' hj he
  · change ∀ j : (R.net a b).Inc (Sum.inr s), j∈R.switchX (a:=a) (b:=b) (F:=F) s →
      Relation.ReflTransGen (D.realizedAdj (R.configOf M)) a (R.neighbor (a:=a) (b:=b) s j) at hv
    change Relation.ReflTransGen (D.realizedAdj (R.configOf M)) a x.val
    exact hv ⟨(⟨s,x⟩,true),rfl⟩ ((Net.GlobalMatching.mem_localX _ _).2 hi)
theorem configOf_reachable (M : (R.net a b).GlobalMatching F) :
    Relation.ReflTransGen (D.realizedAdj (R.configOf M)) a b := by
  have h := (R.net a b).matching_reachable (Sum.inl a) (Sum.inl b) (R.n_net a b) M
  have hr (v : V⊕S) (hv : Relation.ReflTransGen ((R.net a b).chosenAdj F) (Sum.inl a) v) : R.ReachProp M v := by
    induction hv with
    | refl => exact Relation.ReflTransGen.refl
    | tail h1 h2 ih => exact R.reachProp_step M h2 ih
  exact hr _ h
theorem original_matching_budget_iff (hab : a≠b) (hB : D.minimalBase B) (budget : ℚ) :
    (∃ C:D.Config,Relation.ReflTransGen (D.realizedAdj C) a b ∧ D.configWeight C≤budget) ↔
    (∃ F:Finset D.J,Nonempty ((R.net a b).GlobalMatching F) ∧
      D.baseWeight B+Net.weight F R.rawCharge≤budget) := by
  constructor
  · intro h
    obtain ⟨P,hP⟩ := (D.config_min_path_budget_iff B hB a b budget).1 h
    refine ⟨P.taggedF,P.taggedF_matching R hab,?_⟩
    rw [P.taggedF_weight B R]
    exact hP
  · rintro ⟨F,⟨M⟩,hM⟩
    exact ⟨R.configOf M,R.configOf_reachable M,by rw [R.configOf_weight M]; exact hM⟩
end ShapeRealization
section Final
variable [Fintype V] [Fintype S] [DecidableEq S] [∀ s,Nonempty (D.Pos s)]
noncomputable local instance : Fintype D.OE := by classical exact Fintype.ofFinite _
theorem weighted_shape_matching_reduction
    (hsize : ∀ s e,e∈D.shape s→e.card=2)
    (hmeet : ∀ s e f,e∈D.shape s→f∈D.shape s→(e∩f).Nonempty) :
    ∃ B : D.Config,D.minimalBase B ∧ ∃ R : D.ShapeRealization B,
      (∀ a b,(R.net a b).ChargeHyp (Sum.inl a) (Sum.inl b) R.rawCharge) ∧
      ∀ a b : V,a≠b→∀ budget : ℚ,
      (∃ C:D.Config,Relation.ReflTransGen (D.realizedAdj C) a b ∧ D.configWeight C≤budget) ↔
      (∃ F:Finset D.J,Nonempty ((R.net a b).GlobalMatching F) ∧
        D.baseWeight B+Net.weight F R.rawCharge≤budget) := by
  obtain ⟨B,hB⟩ := D.minimal_base_exists
  obtain ⟨R⟩ := D.shape_realization_exists B hB hsize hmeet
  exact ⟨B,hB,R,R.chargeHyp,fun a b hab budget=>R.original_matching_budget_iff hab hB budget⟩
end Final
end Model
namespace Net
universe u
variable {V J : Type u} (D : Net V J)
theorem link_weight_sum (F : Finset J) (hs : D.Symmetric F) (c : J→ℚ) :
    (∑ i∈F,(c i+c (D.rev i)))/2=weight F c := by
  have hrev : (∑ i∈F,c (D.rev i))=∑ i∈F,c i := by
    apply Finset.sum_bij (fun i _=>D.rev i)
    · exact hs
    · intro i hi j hj h; exact D.rev_inv.injective h
    · intro j hj
      exact ⟨D.rev j,hs j hj,D.rev_inv j⟩
    · intro i hi
      rfl
  rw [Finset.sum_add_distrib,hrev]
  unfold weight
  ring
end Net
end Switching
#print axioms Switching.Model.incrementOf_mem
#print axioms Switching.Model.shape_realization_exists
#print axioms Switching.Model.rev_invol
#print axioms Switching.Model.rev_sep
#print axioms Switching.Model.ShapeRealization.n_net
#print axioms Switching.Model.ShapeRealization.original_class
#print axioms Switching.Model.ShapeRealization.switch_class
#print axioms Switching.Model.ShapeRealization.switch_charge_exact
#print axioms Switching.Model.ShapeRealization.pair_charge_nonneg
#print axioms Switching.Model.ShapeRealization.terminal_charge_zero
#print axioms Switching.Model.ShapeRealization.chargeHyp
#print axioms Switching.Model.TaggedPath.val_ne
#print axioms Switching.Model.TaggedPath.left_right_ne
#print axioms Switching.Model.TaggedPath.mem_blockF
#print axioms Switching.Model.TaggedPath.mem_taggedF
#print axioms Switching.Model.TaggedPath.taggedF_symmetric
#print axioms Switching.Model.TaggedPath.taggedF_weight
#print axioms Switching.Model.TaggedPath.original_mem_fiber
#print axioms Switching.Model.TaggedPath.switch_mem_fiber
#print axioms Switching.Model.TaggedPath.local_pair_pattern
#print axioms Switching.Model.TaggedPath.switch_local_pattern
#print axioms Switching.Model.TaggedPath.original_mem_index
#print axioms Switching.Model.TaggedPath.path_nonempty
#print axioms Switching.Model.TaggedPath.first_val
#print axioms Switching.Model.TaggedPath.last_val
#print axioms Switching.Model.TaggedPath.length_two
#print axioms Switching.Model.TaggedPath.original_a_card
#print axioms Switching.Model.TaggedPath.original_b_card
#print axioms Switching.Model.TaggedPath.original_other_pattern
#print axioms Switching.Model.TaggedPath.taggedF_matching
#print axioms Switching.Model.ShapeRealization.switch_port_form
#print axioms Switching.Model.ShapeRealization.switch_fiber_of_eq_empty
#print axioms Switching.Model.ShapeRealization.switch_fiber_of_eq_pair
#print axioms Switching.Model.ShapeRealization.chosenSwitch_exists
#print axioms Switching.Model.ShapeRealization.configOf_weight
#print axioms Switching.Model.ShapeRealization.reachProp_step
#print axioms Switching.Model.ShapeRealization.configOf_reachable
#print axioms Switching.Model.ShapeRealization.original_matching_budget_iff
#print axioms Switching.Model.weighted_shape_matching_reduction
#print axioms Switching.Net.link_weight_sum
