import SwitchingPath
namespace Switching
set_option maxHeartbeats 0
set_option maxRecDepth 10000
universe u
structure Model (V S : Type u) where
  Pos : S→Type u
  supply : ∀ s,Pos s→Option (Finset V)
  cost : ∀ s,Pos s→ℚ
namespace Model
variable {V S : Type u} (D : Model V S) [DecidableEq V]
abbrev Config := ∀ s,D.Pos s
def realizedAdj (C : D.Config) (v w : V) : Prop :=
  v≠w ∧ ∃ s,D.supply s (C s)=some {v,w}
def pairAt (p : List V) (k : Fin (p.length-1)) : Finset V :=
  {p[k.val]'(by have:=k.isLt; omega),p[k.val+1]'(by have:=k.isLt; omega)}
theorem pairAt_inj (p : List V) (hp : p.Nodup) : Function.Injective (pairAt p) := by
  intro k j h
  have hk : k.val+1<p.length := by have:=k.isLt; omega
  have hj : j.val+1<p.length := by have:=j.isLt; omega
  have hfirst : p[k.val]∈pairAt p j := by rw [←h]; simp [pairAt]
  have hsecond : p[k.val+1]∈pairAt p j := by rw [←h]; simp [pairAt]
  simp only [pairAt,Finset.mem_insert,Finset.mem_singleton] at hfirst hsecond
  rcases hfirst with he|he
  · exact Fin.ext (hp.getElem_inj_iff.mp he)
  · have hkj : k.val=j.val+1 := hp.getElem_inj_iff.mp he
    rcases hsecond with hs|hs
    · have hh : k.val+1=j.val := hp.getElem_inj_iff.mp hs
      omega
    · have hh : k.val+1=j.val+1 := hp.getElem_inj_iff.mp hs
      omega
structure TaggedPath (a b : V) where
  vertices : List V
  simple : vertices.Nodup
  first : vertices.head?=some a
  last : vertices.getLast?=some b
  tag : Fin (vertices.length-1)→S
  pos : ∀ k,D.Pos (tag k)
  supplied : ∀ k,D.supply (tag k) (pos k)=some (pairAt vertices k)
  unique_tag : Function.Injective tag
variable [Fintype S]
def baseWeight (B : D.Config) : ℚ := ∑ s,D.cost s (B s)
def configWeight (C : D.Config) : ℚ := ∑ s,D.cost s (C s)
def delta (B : D.Config) (C : D.Config) (s : S) : ℚ := D.cost s (C s)-D.cost s (B s)
def minimalBase (B : D.Config) : Prop := ∀ s (p : D.Pos s),D.cost s (B s)≤D.cost s p
variable {D} in
def TaggedPath.extra {a b : V} (P : D.TaggedPath a b) (B : D.Config) : ℚ :=
  ∑ k,(D.cost (P.tag k) (P.pos k)-D.cost (P.tag k) (B (P.tag k)))
omit [DecidableEq V] [Fintype S] in
theorem minimal_base_exists [∀ s,Fintype (D.Pos s)] [∀ s,Nonempty (D.Pos s)] :
    ∃ B : D.Config,D.minimalBase B := by
  classical
  have h (s : S) : ∃ p : D.Pos s,∀ q : D.Pos s,D.cost s p≤D.cost s q := by
    obtain ⟨p,hp,hq⟩ := Finset.exists_min_image Finset.univ (D.cost s) Finset.univ_nonempty
    exact ⟨p,fun q=>hq q (Finset.mem_univ _)⟩
  exact ⟨fun s=>Classical.choose (h s),fun s=>Classical.choose_spec (h s)⟩
variable [DecidableEq S]
theorem config_path_extract (C B : D.Config) (hB : D.minimalBase B) (a b : V)
    (h : Relation.ReflTransGen (D.realizedAdj C) a b) :
    ∃ P : D.TaggedPath a b,D.baseWeight B+P.extra B≤D.configWeight C := by
  classical
  obtain ⟨t,hnd,hch,hlast⟩ := Switching.simple_chain_of_reachable (D.realizedAdj C) h
  let p := a::t
  have hc : p.IsChain (D.realizedAdj C) := hch
  have he (k : Fin (p.length-1)) : ∃ s,D.supply s (C s)=some (pairAt p k) := by
    have hh := List.isChain_iff_getElem.mp hc k.val (by have:=k.isLt; omega)
    exact hh.2
  let tag := fun k=>Classical.choose (he k)
  have hs (k) : D.supply (tag k) (C (tag k))=some (pairAt p k) := Classical.choose_spec (he k)
  have hinj : Function.Injective tag := by
    intro i j hij
    apply pairAt_inj p hnd
    have h1 := hs i
    rw [hij] at h1
    exact Option.some.inj (h1.symm.trans (hs j))
  let P : D.TaggedPath a b := ⟨p,hnd,rfl,hlast,tag,fun k=>C (tag k),hs,hinj⟩
  refine ⟨P,?_⟩
  have hsum : P.extra B=∑ s∈Finset.univ.image tag,D.delta B C s := by
    unfold TaggedPath.extra delta
    rw [Finset.sum_image hinj.injOn]
  have hnon (s : S) : 0≤D.delta B C s := sub_nonneg.mpr (hB s _)
  have hle := Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ (Finset.univ.image tag))
      (fun s _ _=>hnon s)
  rw [hsum]
  have hdelta : (∑ s,D.delta B C s)=D.configWeight C-D.baseWeight B := by
    simp [delta,configWeight,baseWeight,Finset.sum_sub_distrib]
  rw [hdelta] at hle
  linarith
namespace TaggedPath
variable {D} {a b : V} (P : D.TaggedPath a b) (B : D.Config)
open Classical in
noncomputable def config : D.Config := fun s=>
  if h : ∃ k,P.tag k=s then cast (congrArg D.Pos (Classical.choose_spec h)) (P.pos (Classical.choose h))
  else B s
omit [Fintype S] in
theorem config_at (k : Fin (P.vertices.length-1)) : P.config B (P.tag k)=P.pos k := by
  classical
  unfold config
  have he : ∃ j,P.tag j=P.tag k := ⟨k,rfl⟩
  rw [dif_pos he]
  have h : Classical.choose he=k := P.unique_tag (Classical.choose_spec he)
  apply eq_of_heq
  exact (cast_heq _ _).trans (by rw [h])
omit [Fintype S] in
theorem config_outside (s : S) (h : ¬∃ k,P.tag k=s) : P.config B s=B s := by
  classical
  simp [config,h]
omit [Fintype S] in
theorem path_realized : Relation.ReflTransGen (D.realizedAdj (P.config B)) a b := by
  have hchain : P.vertices.IsChain (D.realizedAdj (P.config B)) := by
    apply List.isChain_iff_getElem.mpr
    intro i hi
    let k : Fin (P.vertices.length-1) := ⟨i,by omega⟩
    refine ⟨?_,P.tag k,?_⟩
    · intro he
      have hh := P.simple.getElem_inj_iff.mp he
      omega
    · rw [P.config_at]
      exact P.supplied k
  cases he : P.vertices with
  | nil => have hh:=P.first; rw [he] at hh; contradiction
  | cons v t =>
    have hh := P.first
    rw [he] at hh
    have hv : v=a := Option.some.inj hh
    subst v
    rw [he] at hchain
    have hl := P.last
    rw [he,List.getLast?_eq_some_getLast (List.cons_ne_nil _ _)] at hl
    exact List.relationReflTransGen_of_exists_isChain_cons t hchain (Option.some.inj hl)
theorem config_weight_exact : D.configWeight (P.config B)=D.baseWeight B+P.extra B := by
  classical
  have hz (s : S) (h : s∉Finset.univ.image P.tag) : D.delta B (P.config B) s=0 := by
    have he : ¬∃ k,P.tag k=s := by
      rintro ⟨k,rfl⟩
      exact h (Finset.mem_image_of_mem _ (Finset.mem_univ _))
    rw [delta,P.config_outside B s he,sub_self]
  have hsum : (∑ s,D.delta B (P.config B) s)=P.extra B := by
    rw [←Finset.sum_subset (Finset.subset_univ (Finset.univ.image P.tag)) (fun s _ hs=>hz s hs)]
    rw [Finset.sum_image P.unique_tag.injOn]
    unfold TaggedPath.extra delta
    apply Finset.sum_congr rfl
    intro k _
    rw [P.config_at]
  have he : (∑ s,D.delta B (P.config B) s)=D.configWeight (P.config B)-D.baseWeight B := by
    simp [delta,configWeight,baseWeight,Finset.sum_sub_distrib]
  linarith
end TaggedPath
theorem config_tagged_budget_iff (B : D.Config) (hB : D.minimalBase B) (a b : V) (budget : ℚ) :
    (∃ C:D.Config,Relation.ReflTransGen (D.realizedAdj C) a b ∧ D.configWeight C≤budget) ↔
    (∃ P:D.TaggedPath a b,D.baseWeight B+P.extra B≤budget) := by
  constructor
  · rintro ⟨C,hC,hcost⟩
    obtain ⟨P,hP⟩ := D.config_path_extract C B hB a b hC
    exact ⟨P,hP.trans hcost⟩
  · rintro ⟨P,hP⟩
    exact ⟨P.config B,P.path_realized B,by rw [P.config_weight_exact B]; exact hP⟩
section MinimumPositions
variable [∀ s,Fintype (D.Pos s)]
noncomputable def shape (s : S) : Finset (Finset V) := by
  classical
  exact Finset.univ.biUnion (fun p : D.Pos s => match D.supply s p with | none=>∅ | some e=>{e})
omit [Fintype S] [DecidableEq S] in
theorem mem_shape (s : S) (e : Finset V) :
    e∈D.shape s ↔ ∃ p : D.Pos s,D.supply s p=some e := by
  classical
  unfold shape
  rw [Finset.mem_biUnion]
  constructor
  · rintro ⟨p,hp,he⟩
    cases hh : D.supply s p <;> simp [hh] at he
    exact ⟨p,by rw [hh,he]⟩
  · rintro ⟨p,hp⟩
    exact ⟨p,Finset.mem_univ _,by simp [hp]⟩
omit [Fintype S] [DecidableEq S] in
theorem min_position_exists (s : S) (e : Finset V) (h : e∈D.shape s) :
    ∃ p : D.Pos s,D.supply s p=some e ∧
      ∀ q : D.Pos s,D.supply s q=some e→D.cost s p≤D.cost s q := by
  classical
  obtain ⟨p,hp⟩ := (D.mem_shape s e).1 h
  let T := Finset.univ.filter (fun q : D.Pos s=>D.supply s q=some e)
  have hT : T.Nonempty := ⟨p,Finset.mem_filter.mpr ⟨Finset.mem_univ _,hp⟩⟩
  obtain ⟨q,hq,hmin⟩ := Finset.exists_min_image T (D.cost s) hT
  exact ⟨q,(Finset.mem_filter.mp hq).2,fun r hr=>hmin r (Finset.mem_filter.mpr ⟨Finset.mem_univ _,hr⟩)⟩
noncomputable def minPosition (s : S) (e : Finset V) (h : e∈D.shape s) : D.Pos s :=
  Classical.choose (D.min_position_exists s e h)
omit [Fintype S] [DecidableEq S] in
theorem minPosition_spec (s : S) (e : Finset V) (h : e∈D.shape s) :
    D.supply s (D.minPosition s e h)=some e ∧
    ∀ q : D.Pos s,D.supply s q=some e→D.cost s (D.minPosition s e h)≤D.cost s q :=
  Classical.choose_spec (D.min_position_exists s e h)
noncomputable def edgeIncrement (B : D.Config) (s : S) (e : Finset V) (h : e∈D.shape s) : ℚ :=
  D.cost s (D.minPosition s e h)-D.cost s (B s)
omit [Fintype S] [DecidableEq S] in
theorem edgeIncrement_nonneg (B : D.Config) (hB : D.minimalBase B) (s : S) (e : Finset V) (h : e∈D.shape s) :
    0≤D.edgeIncrement B s e h := sub_nonneg.mpr (hB s _)
namespace TaggedPath
variable {D} {a b : V} (P : D.TaggedPath a b)
omit [Fintype S] [DecidableEq S] in
theorem edge_in_shape (k : Fin (P.vertices.length-1)) : pairAt P.vertices k∈D.shape (P.tag k) :=
  (D.mem_shape _ _).2 ⟨P.pos k,P.supplied k⟩
noncomputable def minimized : D.TaggedPath a b :=
  ⟨P.vertices,P.simple,P.first,P.last,P.tag,
    fun k=>D.minPosition (P.tag k) (pairAt P.vertices k) (P.edge_in_shape k),
    fun k=>(D.minPosition_spec (P.tag k) (pairAt P.vertices k) (P.edge_in_shape k)).1,P.unique_tag⟩
omit [Fintype S] [DecidableEq S] in
theorem minimized_extra (B : D.Config) : P.minimized.extra B≤P.extra B := by
  unfold extra
  apply Finset.sum_le_sum
  intro k _
  exact sub_le_sub_right ((D.minPosition_spec (P.tag k) (pairAt P.vertices k) (P.edge_in_shape k)).2 (P.pos k) (P.supplied k)) _
omit [Fintype S] [DecidableEq S] in
theorem minimized_cost_formula (B : D.Config) :
    P.minimized.extra B=∑ k,D.edgeIncrement B (P.tag k) (pairAt P.vertices k) (P.edge_in_shape k) := rfl
end TaggedPath
theorem config_min_path_budget_iff (B : D.Config) (hB : D.minimalBase B) (a b : V) (budget : ℚ) :
    (∃ C:D.Config,Relation.ReflTransGen (D.realizedAdj C) a b ∧ D.configWeight C≤budget) ↔
    (∃ P:D.TaggedPath a b,D.baseWeight B+
      (∑ k,D.edgeIncrement B (P.tag k) (pairAt P.vertices k) (P.edge_in_shape k))≤budget) := by
  rw [D.config_tagged_budget_iff B hB a b budget]
  constructor
  · rintro ⟨P,hP⟩
    refine ⟨P,?_⟩
    rw [←P.minimized_cost_formula B]
    linarith [P.minimized_extra B]
  · rintro ⟨P,hP⟩
    exact ⟨P.minimized,by rwa [P.minimized_cost_formula B]⟩
end MinimumPositions
end Model
end Switching
#print axioms Switching.Model.pairAt_inj
#print axioms Switching.Model.minimal_base_exists
#print axioms Switching.Model.config_path_extract
#print axioms Switching.Model.TaggedPath.config_at
#print axioms Switching.Model.TaggedPath.config_outside
#print axioms Switching.Model.TaggedPath.path_realized
#print axioms Switching.Model.TaggedPath.config_weight_exact
#print axioms Switching.Model.config_tagged_budget_iff
#print axioms Switching.Model.mem_shape
#print axioms Switching.Model.min_position_exists
#print axioms Switching.Model.minPosition_spec
#print axioms Switching.Model.edgeIncrement_nonneg
#print axioms Switching.Model.TaggedPath.edge_in_shape
#print axioms Switching.Model.TaggedPath.minimized_extra
#print axioms Switching.Model.TaggedPath.minimized_cost_formula
#print axioms Switching.Model.config_min_path_budget_iff
