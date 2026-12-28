import Mathlib.Combinatorics.SimpleGraph.Acyclic
import Mathlib.Combinatorics.SimpleGraph.Finite
import Mathlib.Data.Finset.Card
import Lean.Elab.Tactic.Omega

namespace TreeCutSupport
open SimpleGraph
variable {V : Type*} [DecidableEq V] [Fintype V]
variable (G : SimpleGraph V) [DecidableRel G.Adj]

def outsideNeighbors (T : Finset V) (v : V) : Finset V :=
  G.neighborFinset v \ T

def Cutset (T : Finset V) : Prop :=
  ∀ v ∈ T, 2 ≤ (outsideNeighbors G T v).card

def Core (T : Finset V) : Finset V :=
  Finset.univ.filter fun v => v ∉ T ∧ 2 ≤ (outsideNeighbors G T v).card

def ConnectedOutside (T : Finset V) (a b : V) : Prop :=
  ∃ p : G.Walk a b, ∀ v ∈ p.support, v ∉ T

theorem mem_outsideNeighbors {T : Finset V} {v w : V} :
    w ∈ outsideNeighbors G T v ↔ G.Adj v w ∧ w ∉ T := by
  simp [outsideNeighbors]

theorem mem_Core {T : Finset V} {v : V} :
    v ∈ Core G T ↔ v ∉ T ∧ 2 ≤ (outsideNeighbors G T v).card := by
  simp [Core]

omit [DecidableEq V] [Fintype V] [DecidableRel G.Adj] in
theorem conn_endpoints {T : Finset V} {a b : V} (h : ConnectedOutside G T a b) :
    a ∉ T ∧ b ∉ T := by
  obtain ⟨p,hp⟩ := h
  exact ⟨hp a p.start_mem_support,hp b p.end_mem_support⟩

omit [DecidableEq V] [Fintype V] [DecidableRel G.Adj] in
theorem conn_refl {T : Finset V} {a : V} (h : a ∉ T) : ConnectedOutside G T a a :=
  ⟨.nil, by simpa using h⟩

omit [DecidableEq V] [Fintype V] [DecidableRel G.Adj] in
theorem conn_symm {T : Finset V} {a b : V} (h : ConnectedOutside G T a b) :
    ConnectedOutside G T b a := by
  obtain ⟨p,hp⟩ := h
  exact ⟨p.reverse,fun v hv => hp v (by simpa using hv)⟩

omit [DecidableEq V] [Fintype V] [DecidableRel G.Adj] in
theorem conn_trans {T : Finset V} {a b c : V}
    (hab : ConnectedOutside G T a b) (hbc : ConnectedOutside G T b c) :
    ConnectedOutside G T a c := by
  obtain ⟨p,hp⟩ := hab
  obtain ⟨q,hq⟩ := hbc
  refine ⟨p.append q,?_⟩
  intro v hv
  rw [Walk.support_append] at hv
  rcases List.mem_append.mp hv with hv | hv
  · exact hp v hv
  · exact hq v (List.mem_of_mem_tail hv)

omit [DecidableEq V] [Fintype V] [DecidableRel G.Adj] in
theorem conn_adj {T : Finset V} {a b : V} (hab : G.Adj a b)
    (ha : a ∉ T) (hb : b ∉ T) : ConnectedOutside G T a b := by
  refine ⟨Walk.cons hab .nil,?_⟩
  intro v hv
  simp only [Walk.support_cons, Walk.support_nil, List.mem_cons, List.not_mem_nil, or_false] at hv
  rcases hv with rfl | rfl <;> assumption

omit [Fintype V] [DecidableRel G.Adj] in
theorem conn_path {T : Finset V} {a b : V} (h : ConnectedOutside G T a b) :
    ∃ p : G.Path a b, ∀ v ∈ p.val.support, v ∉ T := by
  obtain ⟨p,hp⟩ := h
  exact ⟨p.toPath,fun v hv => hp v (p.support_toPath_subset hv)⟩

omit [DecidableEq V] [Fintype V] [DecidableRel G.Adj] in
theorem internal_path_neighbors {a b : V} (p : G.Path a b) {i : ℕ}
    (hi : 0 < i) (hl : i < p.val.length) :
    G.Adj (p.val.getVert i) (p.val.getVert (i-1)) ∧
      G.Adj (p.val.getVert i) (p.val.getVert (i+1)) ∧
      p.val.getVert (i-1) ≠ p.val.getVert (i+1) := by
  have h1 := p.val.adj_getVert_succ (i:=i-1) (by omega)
  have h2 := p.val.adj_getVert_succ hl
  have hh : i-1+1=i := by omega
  rw [hh] at h1
  refine ⟨h1.symm,h2,?_⟩
  intro he
  have hh' := p.property.getVert_injOn (show i-1 ∈ {j | j ≤ p.val.length} from by simp; omega)
    (show i+1 ∈ {j | j ≤ p.val.length} from by simp; omega) he
  omega

theorem internal_path_in_Core {T : Finset V} {a b : V} (p : G.Path a b)
    (hp : ∀ v ∈ p.val.support, v ∉ T) {i : ℕ} (hi : 0 < i) (hl : i < p.val.length) :
    p.val.getVert i ∈ Core G T := by
  obtain ⟨h1,h2,hne⟩ := internal_path_neighbors G p hi hl
  rw [mem_Core]
  refine ⟨hp _ (p.val.getVert_mem_support i),?_⟩
  have hm1 : p.val.getVert (i-1) ∈ outsideNeighbors G T (p.val.getVert i) :=
    mem_outsideNeighbors G |>.mpr ⟨h1,hp _ (p.val.getVert_mem_support _)⟩
  have hm2 : p.val.getVert (i+1) ∈ outsideNeighbors G T (p.val.getVert i) :=
    mem_outsideNeighbors G |>.mpr ⟨h2,hp _ (p.val.getVert_mem_support _)⟩
  have hs : {p.val.getVert (i-1),p.val.getVert (i+1)} ⊆ outsideNeighbors G T (p.val.getVert i) := by
    simp [Finset.insert_subset_iff,hm1,hm2]
  simpa [hne] using Finset.card_le_card hs

theorem support_connected {T A : Finset V} {a b : V}
    (hcore : Core G T ⊆ A) (ha : a ∈ A) (hb : b ∈ A)
    (h : ConnectedOutside G T a b) :
    ConnectedOutside G Aᶜ a b := by
  obtain ⟨p,hp⟩ := conn_path G h
  refine ⟨p.val,?_⟩
  intro v hv
  rw [Finset.notMem_compl]
  obtain ⟨i,he,hi⟩ := Walk.mem_support_iff_exists_getVert.mp hv
  rw [← he]
  by_cases h0 : i = 0
  · simpa [h0] using ha
  by_cases hL : i = p.val.length
  · simpa [hL] using hb
  exact hcore (internal_path_in_Core G p hp (by omega) (by omega))

omit [DecidableEq V] [Fintype V] [DecidableRel G.Adj] in
theorem conn_mono {T U : Finset V} {a b : V} (h : ConnectedOutside G T a b)
    (hsub : U ⊆ T) : ConnectedOutside G U a b := by
  obtain ⟨p,hp⟩ := h
  exact ⟨p,fun v hv hu => hp v hv (hsub hu)⟩

theorem distinct_neighbor_components {T : Finset V} {t a b : V}
    (hG : G.IsAcyclic) (ht : t ∈ T)
    (ha : a ∈ outsideNeighbors G T t) (hb : b ∈ outsideNeighbors G T t) (hne : a ≠ b) :
    ¬ ConnectedOutside G T a b := by
  intro h
  obtain ⟨p,hp⟩ := conn_path G h
  obtain ⟨hta,hat⟩ := mem_outsideNeighbors G |>.mp ha
  obtain ⟨htb,hbt⟩ := mem_outsideNeighbors G |>.mp hb
  have hpath : (Walk.cons hta.symm (Walk.cons htb .nil)).IsPath := by
    simp [Walk.cons_isPath_iff, htb.ne, hne, hta.ne.symm]
  have he := hG.path_unique p ⟨_,hpath⟩
  have hmem : t ∈ p.val.support := by rw [he]; simp
  exact hp t hmem ht

theorem no_strict_superset_avoiding_Core {T U A : Finset V}
    (hU : Cutset G U) (hcore : Core G T ⊆ A) (hdis : Disjoint U A)
    (hsub : T ⊆ U) : U = T := by
  apply Finset.Subset.antisymm _ hsub
  intro w hw
  by_contra hwt
  have hN : outsideNeighbors G U w ⊆ outsideNeighbors G T w := by
    intro z hz
    obtain ⟨he,hzu⟩ := mem_outsideNeighbors G |>.mp hz
    exact mem_outsideNeighbors G |>.mpr ⟨he,fun hzt => hzu (hsub hzt)⟩
  have hC : w ∈ Core G T :=
    mem_Core G |>.mpr ⟨hwt,le_trans (hU w hw) (Finset.card_le_card hN)⟩
  exact Finset.disjoint_left.mp hdis hw (hcore hC)

-- The exact combinatorial upper-separator mechanism. Each chosen neighbor pair
-- can use arbitrary allocated endpoints in its corresponding supported component.
structure PairChoices (T A : Finset V) where
  left : T → V
  right : T → V
  leftEnd : T → V
  rightEnd : T → V
  leftNeighbor : ∀ t, left t ∈ outsideNeighbors G T t.val
  rightNeighbor : ∀ t, right t ∈ outsideNeighbors G T t.val
  distinct : ∀ t, left t ≠ right t
  leftSupport : ∀ t, left t ∈ A
  rightSupport : ∀ t, right t ∈ A
  leftEndSupport : ∀ t, leftEnd t ∈ A
  rightEndSupport : ∀ t, rightEnd t ∈ A
  leftConnected : ∀ t, ConnectedOutside G T (leftEnd t) (left t)
  rightConnected : ∀ t, ConnectedOutside G T (rightEnd t) (right t)

theorem pairChoices_separate {T U A : Finset V} (hG : G.IsAcyclic)
    (hU : Cutset G U) (hne : U ≠ T) (hcore : Core G T ⊆ A)
    (hdis : Disjoint U A) (P : PairChoices G T A) :
    ∃ t : T, t.val ∉ U ∧
      ¬ConnectedOutside G T (P.leftEnd t) (P.rightEnd t) ∧
      ConnectedOutside G U (P.leftEnd t) (P.rightEnd t) := by
  have hnot : ¬T ⊆ U := fun hs => hne (no_strict_superset_avoiding_Core G hU hcore hdis hs)
  obtain ⟨t,ht,hut⟩ := Finset.not_subset.mp hnot
  let t' : T := ⟨t,ht⟩
  refine ⟨t',hut,?_,?_⟩
  · intro h
    have h' := conn_trans G (conn_symm G (P.leftConnected t')) (conn_trans G h (P.rightConnected t'))
    exact distinct_neighbor_components G hG ht (P.leftNeighbor t') (P.rightNeighbor t') (P.distinct t') h'
  · have hsub : U ⊆ Aᶜ := fun v hv => Finset.mem_compl.mpr (fun ha => Finset.disjoint_left.mp hdis hv ha)
    have hl := conn_mono G (support_connected G hcore (P.leftEndSupport t') (P.leftSupport t') (P.leftConnected t')) hsub
    have hr := conn_mono G (support_connected G hcore (P.rightEndSupport t') (P.rightSupport t') (P.rightConnected t')) hsub
    have hlt : P.left t' ∉ U := fun h => Finset.disjoint_left.mp hdis h (P.leftSupport t')
    have hrt : P.right t' ∉ U := fun h => Finset.disjoint_left.mp hdis h (P.rightSupport t')
    have e1 := conn_adj G (mem_outsideNeighbors G |>.mp (P.leftNeighbor t')).1.symm hlt hut
    have e2 := conn_adj G (mem_outsideNeighbors G |>.mp (P.rightNeighbor t')).1 hut hrt
    exact conn_trans G hl (conn_trans G e1 (conn_trans G e2 (conn_symm G hr)))

omit [DecidableEq V] [Fintype V] [DecidableRel G.Adj] in
theorem no_triangle (hG : G.IsAcyclic) {u v w : V}
    (huv : G.Adj u v) (hvw : G.Adj v w) (huw : G.Adj u w) : False := by
  have hp : (Walk.cons huv (Walk.cons hvw .nil)).IsPath := by
    simp [Walk.cons_isPath_iff, hvw.ne, huv.ne, huw.ne]
  have he := hG.path_unique (⟨_,hp⟩ : G.Path u w) (Path.singleton huw)
  have hh := congrArg (fun p : G.Path u w => p.val.length) he
  simp [Path.singleton] at hh

omit [DecidableEq V] [Fintype V] [DecidableRel G.Adj] in
theorem common_neighbor_unique (hG : G.IsAcyclic) {u v a b : V}
    (huv : u ≠ v) (hua : G.Adj u a) (hva : G.Adj v a)
    (hub : G.Adj u b) (hvb : G.Adj v b) : a = b := by
  have ha : (Walk.cons hua (Walk.cons hva.symm .nil)).IsPath := by
    simp [Walk.cons_isPath_iff, hva.ne.symm, hua.ne, huv]
  have hb : (Walk.cons hub (Walk.cons hvb.symm .nil)).IsPath := by
    simp [Walk.cons_isPath_iff, hvb.ne.symm, hub.ne, huv]
  have he := hG.path_unique (⟨_,ha⟩ : G.Path u v) ⟨_,hb⟩
  have hh := congrArg (fun p : G.Path u v => p.val.getVert 1) he
  simpa using hh

def restored (T : Finset V) (w : V) : Finset V :=
  T.filter fun t => G.Adj t w ∧ (outsideNeighbors G T t).card = 2

def coreSwap (T : Finset V) (w : V) : Finset V := insert w (T \ restored G T w)

theorem restored_mem {T : Finset V} {w t : V} :
    t ∈ restored G T w ↔ t ∈ T ∧ G.Adj t w ∧ (outsideNeighbors G T t).card = 2 := by
  simp [restored]

theorem swap_cutset {T : Finset V} {w : V} (hT : Cutset G T) (hw : w ∈ Core G T) :
    Cutset G (coreSwap G T w) := by
  obtain ⟨hwt,hwdeg⟩ := mem_Core G |>.mp hw
  intro v hv
  unfold coreSwap at hv
  rw [Finset.mem_insert,Finset.mem_sdiff] at hv
  rcases hv with hvw | ⟨hvt,hvr⟩
  · subst v
    have hsub : outsideNeighbors G T w ⊆ outsideNeighbors G (coreSwap G T w) w := by
      intro u hu
      obtain ⟨ha,hut⟩ := mem_outsideNeighbors G |>.mp hu
      exact mem_outsideNeighbors G |>.mpr ⟨ha,by simp [coreSwap,ha.ne.symm,hut]⟩
    exact le_trans hwdeg (Finset.card_le_card hsub)
  · have hsub : (outsideNeighbors G T v).erase w ⊆ outsideNeighbors G (coreSwap G T w) v := by
      intro u hu
      obtain ⟨huw,hu'⟩ := Finset.mem_erase.mp hu
      obtain ⟨ha,hut⟩ := mem_outsideNeighbors G |>.mp hu'
      exact mem_outsideNeighbors G |>.mpr ⟨ha,by simp [coreSwap,huw,hut]⟩
    have hdeg := hT v hvt
    by_cases he : w ∈ outsideNeighbors G T v
    · have hadj := (mem_outsideNeighbors G |>.mp he).1
      have hnot : (outsideNeighbors G T v).card ≠ 2 := fun h => hvr (restored_mem G |>.mpr ⟨hvt,hadj,h⟩)
      have hh := Finset.card_erase_add_one he
      have hb := Finset.card_le_card hsub
      omega
    · rw [Finset.erase_eq_of_notMem he] at hsub
      exact le_trans hdeg (Finset.card_le_card hsub)

theorem swap_different {T : Finset V} {w : V} (hw : w ∉ T) : coreSwap G T w ≠ T := by
  intro h
  exact hw (h ▸ Finset.mem_insert_self w (T \ restored G T w))

theorem swap_avoids {T A : Finset V} {w : V}
    (hdis : Disjoint T A) (hw : w ∉ A) : Disjoint (coreSwap G T w) A := by
  rw [Finset.disjoint_left]
  intro v hv ha
  simp only [coreSwap,Finset.mem_insert,Finset.mem_sdiff] at hv
  rcases hv with rfl | hv
  · exact hw ha
  · exact Finset.disjoint_left.mp hdis hv.1 ha

theorem restored_no_edge {T : Finset V} {w s t : V} (hG : G.IsAcyclic)
    (hs : s ∈ restored G T w) (ht : t ∈ restored G T w) : ¬G.Adj s t := by
  intro hadj
  exact no_triangle G hG hadj (restored_mem G |>.mp ht).2.1 (restored_mem G |>.mp hs).2.1

theorem restored_survivor_unique {T : Finset V} {w t a b : V} (hG : G.IsAcyclic)
    (hw : w ∉ T) (ht : t ∈ restored G T w)
    (ha : a ∈ outsideNeighbors G (coreSwap G T w) t)
    (hb : b ∈ outsideNeighbors G (coreSwap G T w) t) : a = b := by
  obtain ⟨htt,htw,htdeg⟩ := restored_mem G |>.mp ht
  have hwN : w ∈ outsideNeighbors G T t := mem_outsideNeighbors G |>.mpr ⟨htw,hw⟩
  have hcard : ((outsideNeighbors G T t).erase w).card = 1 := by
    have h := Finset.card_erase_add_one hwN
    omega
  have hmem : ∀ z ∈ outsideNeighbors G (coreSwap G T w) t, z ∈ (outsideNeighbors G T t).erase w := by
    intro z hz
    obtain ⟨hadj,hzU⟩ := mem_outsideNeighbors G |>.mp hz
    have hzw : z ≠ w := fun he => hzU (by simp [coreSwap,he])
    have hzt : z ∉ T := by
      intro hzT
      have hzr : z ∈ restored G T w := by
        by_contra hn
        exact hzU (by simp [coreSwap,hzT,hn])
      exact restored_no_edge G hG ht hzr hadj
    exact Finset.mem_erase.mpr ⟨hzw,mem_outsideNeighbors G |>.mpr ⟨hadj,hzt⟩⟩
  by_contra hne
  have hsub : {a,b} ⊆ (outsideNeighbors G T t).erase w := by
    simp [Finset.insert_subset_iff,hmem a ha,hmem b hb]
  have hh := Finset.card_le_card hsub
  simp [hne,hcard] at hh

theorem swap_no_merge {T : Finset V} {w a b : V} (hG : G.IsAcyclic)
    (hw : w ∉ T) (ha : a ∉ T) (hb : b ∉ T)
    (h : ConnectedOutside G (coreSwap G T w) a b) :
    ConnectedOutside G T a b := by
  obtain ⟨p,hp⟩ := conn_path G h
  refine ⟨p.val,?_⟩
  intro v hv hvt
  have hvU := hp v hv
  have hvr : v ∈ restored G T w := by
    by_contra hn
    exact hvU (by simp [coreSwap,hvt,hn])
  obtain ⟨i,hi,hl⟩ := Walk.mem_support_iff_exists_getVert.mp hv
  have hi0 : 0 < i := by
    by_contra hh
    have he : i=0 := by omega
    have hh' : p.val.getVert i ∈ T := hi ▸ hvt
    exact ha (by simpa [he] using hh')
  have hiL : i < p.val.length := by
    by_contra hh
    have he : i=p.val.length := by omega
    have hh' : p.val.getVert i ∈ T := hi ▸ hvt
    exact hb (by simpa [he] using hh')
  obtain ⟨h1,h2,hneq⟩ := internal_path_neighbors G p hi0 hiL
  have hm1 : p.val.getVert (i-1) ∈ outsideNeighbors G (coreSwap G T w) v :=
    mem_outsideNeighbors G |>.mpr ⟨hi ▸ h1,hp _ (p.val.getVert_mem_support _)⟩
  have hm2 : p.val.getVert (i+1) ∈ outsideNeighbors G (coreSwap G T w) v :=
    mem_outsideNeighbors G |>.mpr ⟨hi ▸ h2,hp _ (p.val.getVert_mem_support _)⟩
  exact hneq (restored_survivor_unique G hG hw hvr hm1 hm2)

theorem core_forcing_witness {T A : Finset V} {w : V} (hG : G.IsAcyclic)
    (hT : Cutset G T) (hdis : Disjoint T A) (hw : w ∈ Core G T) (hwa : w ∉ A) :
    ∃ U, Cutset G U ∧ U ≠ T ∧ Disjoint U A ∧
      (∀ a ∈ A, ∀ b ∈ A, ConnectedOutside G U a b → ConnectedOutside G T a b) := by
  have hwt := (mem_Core G |>.mp hw).1
  refine ⟨coreSwap G T w,swap_cutset G hT hw,swap_different G hwt,
    swap_avoids G hdis hwa,?_⟩
  intro a ha b hb h
  exact swap_no_merge G hG hwt
    (fun ht => Finset.disjoint_left.mp hdis ht ha)
    (fun ht => Finset.disjoint_left.mp hdis ht hb) h


def extras (T : Finset V) (t : V) (W : Finset V) : Finset V :=
  (T.erase t).filter fun s => (outsideNeighbors G T s).card = 2 ∧
    ∃ w ∈ W, G.Adj s w

def localSwap (T : Finset V) (t : V) (W : Finset V) : Finset V :=
  (T.erase t \ extras G T t W) ∪ W

theorem mem_extras {T W : Finset V} {t s : V} :
    s ∈ extras G T t W ↔ s ≠ t ∧ s ∈ T ∧ (outsideNeighbors G T s).card = 2 ∧
      ∃ w ∈ W, G.Adj s w := by simp [extras,and_assoc]

theorem W_outside {T W : Finset V} {t w : V}
    (hW : W ⊆ outsideNeighbors G T t) (hw : w ∈ W) :
    G.Adj t w ∧ w ∉ T := mem_outsideNeighbors G |>.mp (hW hw)

theorem W_independent {T W : Finset V} {t : V} (hG : G.IsAcyclic)
    (hW : W ⊆ outsideNeighbors G T t) {a b : V} (ha : a ∈ W) (hb : b ∈ W) :
    ¬G.Adj a b := by
  intro h
  exact no_triangle G hG h (W_outside G hW hb).1.symm (W_outside G hW ha).1.symm

theorem at_most_one_W_neighbor {T W : Finset V} {t s a b : V} (hG : G.IsAcyclic)
    (hW : W ⊆ outsideNeighbors G T t) (hst : s ≠ t)
    (ha : a ∈ W) (hb : b ∈ W) (hsa : G.Adj s a) (hsb : G.Adj s b) : a = b :=
  common_neighbor_unique G hG hst hsa (W_outside G hW ha).1 hsb (W_outside G hW hb).1

theorem erase_W_neighbor {T W : Finset V} {t s : V} (hG : G.IsAcyclic)
    (hW : W ⊆ outsideNeighbors G T t) (hst : s ≠ t) :
    (outsideNeighbors G T s ∩ W).card ≤ 1 := by
  rw [Finset.card_le_one]
  intro a ha b hb
  obtain ⟨ha1,ha2⟩ := Finset.mem_inter.mp ha
  obtain ⟨hb1,hb2⟩ := Finset.mem_inter.mp hb
  exact at_most_one_W_neighbor G hG hW hst ha2 hb2
    (mem_outsideNeighbors G |>.mp ha1).1 (mem_outsideNeighbors G |>.mp hb1).1

theorem extras_no_t_edge {T W : Finset V} {t s : V} (hG : G.IsAcyclic)
    (hW : W ⊆ outsideNeighbors G T t) (hs : s ∈ extras G T t W) :
    ¬G.Adj s t := by
  obtain ⟨_,_,_,w,hw,hsw⟩ := mem_extras G |>.mp hs
  intro h
  exact no_triangle G hG h (W_outside G hW hw).1 hsw

theorem extras_no_edge {T W : Finset V} {t s r : V} (hG : G.IsAcyclic)
    (hW : W ⊆ outsideNeighbors G T t)
    (hs : s ∈ extras G T t W) (hr : r ∈ extras G T t W) :
    ¬G.Adj s r := by
  obtain ⟨hst,hsT,_,a,ha,hsa⟩ := mem_extras G |>.mp hs
  obtain ⟨hrt,hrT,_,b,hb,hrb⟩ := mem_extras G |>.mp hr
  obtain ⟨hta,haT⟩ := W_outside G hW ha
  obtain ⟨htb,hbT⟩ := W_outside G hW hb
  intro hadj
  by_cases hab : a = b
  · subst b
    exact no_triangle G hG hadj hrb hsa
  · have hsb : s ≠ b := fun h => hbT (h ▸ hsT)
    have hra : r ≠ a := fun h => haT (h ▸ hrT)
    have hp : (Walk.cons hsa (Walk.cons hta.symm (Walk.cons htb (Walk.cons hrb.symm .nil)))).IsPath := by
      simp [Walk.cons_isPath_iff, hrb.ne.symm,htb.ne,hrt.symm,hta.ne.symm,hab,hra.symm,
        hsa.ne,hst,hsb,hadj.ne]
    have he := hG.path_unique (⟨_,hp⟩ : G.Path s r) (Path.singleton hadj)
    have hh := congrArg (fun p : G.Path s r => p.val.length) he
    simp [Path.singleton] at hh

theorem localSwap_cutset {T W : Finset V} {t : V} (hG : G.IsAcyclic)
    (hT : Cutset G T) (ht : t ∈ T)
    (hW : W ⊆ outsideNeighbors G T t)
    (hWdeg : ∀ w ∈ W, 1 ≤ (outsideNeighbors G T w).card) :
    Cutset G (localSwap G T t W) := by
  intro v hv
  simp only [localSwap,Finset.mem_union,Finset.mem_sdiff,Finset.mem_erase] at hv
  rcases hv with ⟨⟨hvt,hvT⟩,hvr⟩ | hvW
  · have hsub : outsideNeighbors G T v \ W ⊆ outsideNeighbors G (localSwap G T t W) v := by
      intro u hu
      obtain ⟨hu',huW⟩ := Finset.mem_sdiff.mp hu
      obtain ⟨ha,huT⟩ := mem_outsideNeighbors G |>.mp hu'
      exact mem_outsideNeighbors G |>.mpr ⟨ha,by simp [localSwap,huT,huW]⟩
    have hid := Finset.card_sdiff_add_card_inter (s:=outsideNeighbors G T v) (t:=W)
    have hi := erase_W_neighbor G hG hW hvt
    have hb := Finset.card_le_card hsub
    have hc := hT v hvT
    by_cases h0 : (outsideNeighbors G T v ∩ W).card = 0
    · omega
    · have hnonempty := Finset.card_pos.mp (show 0 < (outsideNeighbors G T v ∩ W).card by omega)
      obtain ⟨w,hw⟩ := hnonempty
      obtain ⟨hwN,hwW⟩ := Finset.mem_inter.mp hw
      have hnot : (outsideNeighbors G T v).card ≠ 2 := fun he =>
        hvr (mem_extras G |>.mpr ⟨hvt,hvT,he,w,hwW,(mem_outsideNeighbors G |>.mp hwN).1⟩)
      omega
  · obtain ⟨u,hu⟩ := Finset.card_pos.mp (hWdeg v hvW)
    obtain ⟨hvu,huT⟩ := mem_outsideNeighbors G |>.mp hu
    have huW : u ∉ W := fun h => W_independent G hG hW hvW h hvu
    have htW : t ∉ W := fun h => (W_outside G hW h).1.ne rfl
    have htU : t ∉ localSwap G T t W := by simp [localSwap,htW]
    have huU : u ∉ localSwap G T t W := by simp [localSwap,huT,huW]
    have htN : t ∈ outsideNeighbors G (localSwap G T t W) v :=
      mem_outsideNeighbors G |>.mpr ⟨(W_outside G hW hvW).1.symm,htU⟩
    have huN : u ∈ outsideNeighbors G (localSwap G T t W) v :=
      mem_outsideNeighbors G |>.mpr ⟨hvu,huU⟩
    have htu : t ≠ u := fun h => huT (h ▸ ht)
    have hsub : {t,u} ⊆ outsideNeighbors G (localSwap G T t W) v := by
      simp [Finset.insert_subset_iff,htN,huN]
    simpa [htu] using Finset.card_le_card hsub

theorem localSwap_different {T W : Finset V} {t : V} (ht : t ∈ T)
    (hW : W ⊆ outsideNeighbors G T t) : localSwap G T t W ≠ T := by
  intro h
  have htW : t ∉ W := fun he => (W_outside G hW he).1.ne rfl
  have hn : t ∉ localSwap G T t W := by simp [localSwap,htW]
  exact hn (h.symm ▸ ht)

theorem localSwap_avoids {T W A : Finset V} {t : V}
    (hTA : Disjoint T A) (hWA : Disjoint W A) :
    Disjoint (localSwap G T t W) A := by
  rw [Finset.disjoint_left]
  intro v hv ha
  simp only [localSwap,Finset.mem_union,Finset.mem_sdiff,Finset.mem_erase] at hv
  rcases hv with h | h
  · exact Finset.disjoint_left.mp hTA h.1.2 ha
  · exact Finset.disjoint_left.mp hWA h ha

theorem extras_survivor_unique {T W : Finset V} {t s a b : V} (hG : G.IsAcyclic)
    (hW : W ⊆ outsideNeighbors G T t) (hs : s ∈ extras G T t W)
    (ha : a ∈ outsideNeighbors G (localSwap G T t W) s)
    (hb : b ∈ outsideNeighbors G (localSwap G T t W) s) : a = b := by
  obtain ⟨hst,hsT,hsdeg,w,hw,hsw⟩ := mem_extras G |>.mp hs
  have hwN : w ∈ outsideNeighbors G T s :=
    mem_outsideNeighbors G |>.mpr ⟨hsw,(W_outside G hW hw).2⟩
  have hcard : ((outsideNeighbors G T s).erase w).card = 1 := by
    have h := Finset.card_erase_add_one hwN
    omega
  have hmem : ∀ z ∈ outsideNeighbors G (localSwap G T t W) s, z ∈ (outsideNeighbors G T s).erase w := by
    intro z hz
    obtain ⟨hadj,hzU⟩ := mem_outsideNeighbors G |>.mp hz
    have hzw : z ≠ w := fun he => hzU (by simp [localSwap,he,hw])
    have hzt : z ∉ T := by
      intro hzT
      by_cases hzt : z=t
      · exact extras_no_t_edge G hG hW hs (hzt ▸ hadj)
      · have hzextra : z ∈ extras G T t W := by
          by_contra hn
          exact hzU (by simp [localSwap,hzt,hzT,hn])
        exact extras_no_edge G hG hW hs hzextra hadj
    exact Finset.mem_erase.mpr ⟨hzw,mem_outsideNeighbors G |>.mpr ⟨hadj,hzt⟩⟩
  by_contra hne
  have hsub : {a,b} ⊆ (outsideNeighbors G T s).erase w := by
    simp [Finset.insert_subset_iff,hmem a ha,hmem b hb]
  have hh := Finset.card_le_card hsub
  simp [hne,hcard] at hh


theorem localSwap_path_only_t {T W : Finset V} {t a b : V} (hG : G.IsAcyclic)
    (hW : W ⊆ outsideNeighbors G T t) (ha : a ∉ T) (hb : b ∉ T)
    (p : G.Path a b) (hp : ∀ v ∈ p.val.support, v ∉ localSwap G T t W) :
    ∀ v ∈ p.val.support, v ∈ T → v = t := by
  intro v hv hvt
  by_contra hvne
  have hvU := hp v hv
  have hvr : v ∈ extras G T t W := by
    by_contra hn
    exact hvU (by simp [localSwap,hvne,hvt,hn])
  obtain ⟨i,hi,hl⟩ := Walk.mem_support_iff_exists_getVert.mp hv
  have hi0 : 0 < i := by
    by_contra hh
    have he : i=0 := by omega
    have hh' : p.val.getVert i ∈ T := hi ▸ hvt
    exact ha (by simpa [he] using hh')
  have hiL : i < p.val.length := by
    by_contra hh
    have he : i=p.val.length := by omega
    have hh' : p.val.getVert i ∈ T := hi ▸ hvt
    exact hb (by simpa [he] using hh')
  obtain ⟨h1,h2,hneq⟩ := internal_path_neighbors G p hi0 hiL
  have hm1 : p.val.getVert (i-1) ∈ outsideNeighbors G (localSwap G T t W) v :=
    mem_outsideNeighbors G |>.mpr ⟨hi ▸ h1,hp _ (p.val.getVert_mem_support _)⟩
  have hm2 : p.val.getVert (i+1) ∈ outsideNeighbors G (localSwap G T t W) v :=
    mem_outsideNeighbors G |>.mpr ⟨hi ▸ h2,hp _ (p.val.getVert_mem_support _)⟩
  exact hneq (extras_survivor_unique G hG hW hvr hm1 hm2)

omit [DecidableEq V] [Fintype V] [DecidableRel G.Adj] in
theorem prefix_avoids_original {T : Finset V} {t a b : V} (p : G.Path a b)
    (honly : ∀ v ∈ p.val.support, v ∈ T → v = t)
    {i : ℕ} (hi : 0 < i) (hl : i ≤ p.val.length) (hit : p.val.getVert i = t) :
    ConnectedOutside G T a (p.val.getVert (i-1)) := by
  refine ⟨p.val.take (i-1),?_⟩
  intro z hz hzt
  rw [Walk.take_support_eq_support_take_succ] at hz
  obtain ⟨j,hj,he⟩ := List.mem_iff_getElem.mp hz
  have hj' : j < i := by
    simp [List.length_take,show i-1+1=i by omega] at hj
    exact hj.1
  have hjlen : j ≤ p.val.length := by omega
  have he' : p.val.getVert j = z := by
    rw [Walk.getVert_eq_support_getElem p.val hjlen]
    simpa using he
  have hzt' := honly z (he' ▸ p.val.getVert_mem_support j) hzt
  have hh := p.property.getVert_injOn (show j ∈ {k | k ≤ p.val.length} from hjlen)
    (show i ∈ {k | k ≤ p.val.length} from hl) (he'.trans (hzt'.trans hit.symm))
  omega

omit [DecidableEq V] [Fintype V] [DecidableRel G.Adj] in
theorem suffix_avoids_original {T : Finset V} {t a b : V} (p : G.Path a b)
    (honly : ∀ v ∈ p.val.support, v ∈ T → v = t)
    {i : ℕ} (hl : i < p.val.length) (hit : p.val.getVert i = t) :
    ConnectedOutside G T (p.val.getVert (i+1)) b := by
  refine ⟨p.val.drop (i+1),?_⟩
  intro z hz hzt
  rw [Walk.drop_support_eq_support_drop_min, min_eq_left (show i+1 ≤ p.val.length by omega)] at hz
  obtain ⟨j,hj,he⟩ := List.mem_iff_getElem.mp hz
  have hjlen : i+1+j ≤ p.val.length := by
    simp [List.length_drop,Walk.length_support] at hj
    omega
  have he' : p.val.getVert (i+1+j) = z := by
    rw [Walk.getVert_eq_support_getElem p.val hjlen]
    simpa [Nat.add_comm, Nat.add_left_comm, Nat.add_assoc] using he
  have hzt' := honly z (he' ▸ p.val.getVert_mem_support _) hzt
  have hh := p.property.getVert_injOn (show i+1+j ∈ {k | k ≤ p.val.length} from hjlen)
    (show i ∈ {k | k ≤ p.val.length} from le_of_lt hl) (he'.trans (hzt'.trans hit.symm))
  omega

-- The exact W: outside neighbors of t omitted from support whose old component is active.
noncomputable def omittedActive (T A : Finset V) (t : V) : Finset V := by
  classical
  exact (outsideNeighbors G T t).filter fun w => w ∉ A ∧ ∃ a ∈ A, ConnectedOutside G T w a

theorem mem_omittedActive {T A : Finset V} {t w : V} :
    w ∈ omittedActive G T A t ↔ w ∈ outsideNeighbors G T t ∧ w ∉ A ∧
      ∃ a ∈ A, ConnectedOutside G T w a := by
  classical
  simp [omittedActive]

theorem omittedActive_subset (T A : Finset V) (t : V) :
    omittedActive G T A t ⊆ outsideNeighbors G T t :=
  fun _ hw => (mem_omittedActive G |>.mp hw).1

theorem omittedActive_disjoint (T A : Finset V) (t : V) :
    Disjoint (omittedActive G T A t) A :=
  Finset.disjoint_left.mpr (fun _ hw => (mem_omittedActive G |>.mp hw).2.1)

theorem omittedActive_degree_one {T A : Finset V} {t w : V} (hcore : Core G T ⊆ A)
    (hw : w ∈ omittedActive G T A t) : (outsideNeighbors G T w).card = 1 := by
  obtain ⟨hwN,hwA,a,ha,hconn⟩ := mem_omittedActive G |>.mp hw
  obtain ⟨p,hp⟩ := conn_path G hconn
  have hne : w ≠ a := fun he => hwA (he ▸ ha)
  have hpL : 0 < p.val.length := by
    by_contra hn
    have hz : p.val.length=0 := by omega
    have he := p.val.getVert_length
    rw [hz,Walk.getVert_zero] at he
    exact hne he
  have hn : p.val.getVert 1 ∈ outsideNeighbors G T w := by
    have hadj := p.val.adj_getVert_succ (i:=0) hpL
    rw [Walk.getVert_zero] at hadj
    exact mem_outsideNeighbors G |>.mpr ⟨hadj,hp _ (p.val.getVert_mem_support _)⟩
  have hpos : 0 < (outsideNeighbors G T w).card := Finset.card_pos.mpr ⟨_,hn⟩
  have hnot : ¬ 2 ≤ (outsideNeighbors G T w).card := fun hh =>
    hwA (hcore (mem_Core G |>.mpr ⟨(mem_outsideNeighbors G |>.mp hwN).2,hh⟩))
  omega

theorem localSwap_isolates {T A : Finset V} {t a b : V} (hG : G.IsAcyclic)
    (ht : t ∈ T) (hTA : Disjoint T A) (ha : a ∈ A) (hb : b ∈ A)
    (h : ConnectedOutside G (localSwap G T t (omittedActive G T A t)) a b) :
    ConnectedOutside G T a b ∨
      ∃ u ∈ A, ∃ v ∈ A, G.Adj t u ∧ G.Adj t v ∧ u ≠ v ∧
        ConnectedOutside G T a u ∧ ConnectedOutside G T b v := by
  let W := omittedActive G T A t
  have hW := omittedActive_subset G T A t
  have haT : a ∉ T := fun ht' => Finset.disjoint_left.mp hTA ht' ha
  have hbT : b ∉ T := fun ht' => Finset.disjoint_left.mp hTA ht' hb
  obtain ⟨p,hp⟩ := conn_path G h
  have honly := localSwap_path_only_t G hG hW haT hbT p hp
  by_cases hm : t ∈ p.val.support
  · right
    obtain ⟨i,hit,hi⟩ := Walk.mem_support_iff_exists_getVert.mp hm
    have hi0 : 0 < i := by
      by_contra hn
      have hz : i=0 := by omega
      have he : p.val.getVert i ∈ T := hit ▸ ht
      exact haT (by simpa [hz] using he)
    have hiL : i < p.val.length := by
      by_contra hn
      have hz : i=p.val.length := by omega
      have he : p.val.getVert i ∈ T := hit ▸ ht
      exact hbT (by simpa [hz] using he)
    obtain ⟨h1,h2,hne⟩ := internal_path_neighbors G p hi0 hiL
    let u := p.val.getVert (i-1)
    let v := p.val.getVert (i+1)
    have huconn := prefix_avoids_original G p honly hi0 hi hit
    have hvconn := conn_symm G (suffix_avoids_original G p honly hiL hit)
    have htu : G.Adj t u := hit ▸ h1
    have htv : G.Adj t v := hit ▸ h2
    have huA : u ∈ A := by
      by_contra hn
      have huW : u ∈ W := mem_omittedActive G |>.mpr
        ⟨mem_outsideNeighbors G |>.mpr ⟨htu,(conn_endpoints G huconn).2⟩,hn,a,ha,conn_symm G huconn⟩
      exact hp u (p.val.getVert_mem_support _) (by simp [localSwap,huW,W] at *)
    have hvA : v ∈ A := by
      by_contra hn
      have hvW : v ∈ W := mem_omittedActive G |>.mpr
        ⟨mem_outsideNeighbors G |>.mpr ⟨htv,(conn_endpoints G hvconn).2⟩,hn,b,hb,conn_symm G hvconn⟩
      exact hp v (p.val.getVert_mem_support _) (by simp [localSwap,hvW,W] at *)
    exact ⟨u,huA,v,hvA,htu,htv,hne,huconn,hvconn⟩
  · left
    exact ⟨p.val,fun v hv hvT => hm (honly v hv hvT ▸ hv)⟩

theorem local_isolation_witness {T A : Finset V} {t : V} (hG : G.IsAcyclic)
    (hT : Cutset G T) (ht : t ∈ T) (hTA : Disjoint T A) (hcore : Core G T ⊆ A) :
    ∃ U, Cutset G U ∧ U ≠ T ∧ Disjoint U A ∧
      (∀ a ∈ A, ∀ b ∈ A, ConnectedOutside G U a b →
        ConnectedOutside G T a b ∨
          ∃ u ∈ A, ∃ v ∈ A, G.Adj t u ∧ G.Adj t v ∧ u ≠ v ∧
            ConnectedOutside G T a u ∧ ConnectedOutside G T b v) := by
  let W := omittedActive G T A t
  have hW := omittedActive_subset G T A t
  refine ⟨localSwap G T t W,
    localSwap_cutset G hG hT ht hW (fun w hw => by
      rw [omittedActive_degree_one G hcore hw]),
    localSwap_different G ht hW,
    localSwap_avoids G hTA (omittedActive_disjoint G T A t),?_⟩
  intro a ha b hb h
  exact localSwap_isolates G hG ht hTA ha hb h


theorem localSwap_merges_exactly {T A : Finset V} {t a b : V} (hG : G.IsAcyclic)
    (ht : t ∈ T) (hTA : Disjoint T A) (hcore : Core G T ⊆ A)
    (ha : a ∈ A) (hb : b ∈ A) :
    ConnectedOutside G (localSwap G T t (omittedActive G T A t)) a b ↔
      ConnectedOutside G T a b ∨
      ∃ u ∈ A, ∃ v ∈ A, G.Adj t u ∧ G.Adj t v ∧ u ≠ v ∧
        ConnectedOutside G T a u ∧ ConnectedOutside G T b v := by
  constructor
  · exact localSwap_isolates G hG ht hTA ha hb
  · let W := omittedActive G T A t
    let U := localSwap G T t W
    have hUA : Disjoint U A := localSwap_avoids G hTA (omittedActive_disjoint G T A t)
    have hsub : U ⊆ Aᶜ := fun z hz =>
      Finset.mem_compl.mpr (fun hzA => Finset.disjoint_left.mp hUA hz hzA)
    have hkeep : ∀ z ∈ A, z ∉ U := fun z hz hu => Finset.disjoint_left.mp hUA hu hz
    have hW := omittedActive_subset G T A t
    have htW : t ∉ W := fun he => (W_outside G hW he).1.ne rfl
    have htU : t ∉ U := by simp [U,localSwap,htW]
    rintro (h|⟨u,hu,v,hv,htu,htv,_,hau,hbv⟩)
    · exact conn_mono G (support_connected G hcore ha hb h) hsub
    · exact conn_trans G (conn_mono G (support_connected G hcore ha hu hau) hsub)
        (conn_trans G (conn_adj G htu.symm (hkeep u hu) htU)
          (conn_trans G (conn_adj G htv htU (hkeep v hv))
            (conn_symm G (conn_mono G (support_connected G hcore hb hv hbv) hsub))))

/-- A finite degree-allocation witness: the determinant occurrences use d endpoints,
and uncovered supported vertices contribute one singleton factor apiece. -/
def endpointAllocation {a d : ℕ} (ha : 0 < a) : Fin d → Fin a :=
  fun j => ⟨j.val % a,Nat.mod_lt _ ha⟩

theorem endpointAllocation_image {a d : ℕ} (ha : 0 < a) :
    (Finset.univ.image (endpointAllocation (d:=d) ha)) =
      Finset.univ.filter (fun i : Fin a => i.val < d) := by
  ext i
  simp only [Finset.mem_image,Finset.mem_univ,true_and,Finset.mem_filter]
  constructor
  · rintro ⟨j,rfl⟩
    exact lt_of_le_of_lt (Nat.mod_le _ _) j.isLt
  · intro hi
    refine ⟨⟨i.val,hi⟩,Fin.ext ?_⟩
    exact Nat.mod_eq_of_lt i.isLt

theorem endpointAllocation_degree {a d : ℕ} (ha : 0 < a) :
    d + (Finset.univ \ (Finset.univ.image (endpointAllocation (d:=d) ha))).card = max a d := by
  have hc : (Finset.univ.image (endpointAllocation (d:=d) ha)).card = min a d := by
    rw [endpointAllocation_image]
    let e : Fin (min a d) ↪ Fin a :=
      ⟨fun i => ⟨i.val,lt_of_lt_of_le i.isLt (Nat.min_le_left _ _)⟩,
        fun i j h => Fin.ext (congrArg (fun z : Fin a => z.val) h)⟩
    have he : (Finset.univ : Finset (Fin (min a d))).map e =
        Finset.univ.filter (fun i : Fin a => i.val < d) := by
      ext i
      simp only [Finset.mem_map,Finset.mem_univ,true_and,Finset.mem_filter]
      constructor
      · rintro ⟨j,rfl⟩
        exact lt_of_lt_of_le j.isLt (Nat.min_le_right _ _)
      · intro hi
        exact ⟨⟨i.val,by omega⟩,Fin.ext rfl⟩
    rw [← he,Finset.card_map,Finset.card_univ,Fintype.card_fin]
  have h := Finset.card_sdiff_add_card_eq_card
    (Finset.subset_univ (Finset.univ.image (endpointAllocation (d:=d) ha)))
  rw [hc,Finset.card_univ,Fintype.card_fin] at h
  omega

end TreeCutSupport

#print axioms TreeCutSupport.outsideNeighbors
#print axioms TreeCutSupport.Cutset
#print axioms TreeCutSupport.Core
#print axioms TreeCutSupport.ConnectedOutside
#print axioms TreeCutSupport.mem_outsideNeighbors
#print axioms TreeCutSupport.mem_Core
#print axioms TreeCutSupport.conn_endpoints
#print axioms TreeCutSupport.conn_refl
#print axioms TreeCutSupport.conn_symm
#print axioms TreeCutSupport.conn_trans
#print axioms TreeCutSupport.conn_adj
#print axioms TreeCutSupport.conn_path
#print axioms TreeCutSupport.internal_path_neighbors
#print axioms TreeCutSupport.internal_path_in_Core
#print axioms TreeCutSupport.support_connected
#print axioms TreeCutSupport.conn_mono
#print axioms TreeCutSupport.distinct_neighbor_components
#print axioms TreeCutSupport.no_strict_superset_avoiding_Core
#print axioms TreeCutSupport.PairChoices
#print axioms TreeCutSupport.pairChoices_separate
#print axioms TreeCutSupport.no_triangle
#print axioms TreeCutSupport.common_neighbor_unique
#print axioms TreeCutSupport.restored
#print axioms TreeCutSupport.coreSwap
#print axioms TreeCutSupport.restored_mem
#print axioms TreeCutSupport.swap_cutset
#print axioms TreeCutSupport.swap_different
#print axioms TreeCutSupport.swap_avoids
#print axioms TreeCutSupport.restored_no_edge
#print axioms TreeCutSupport.restored_survivor_unique
#print axioms TreeCutSupport.swap_no_merge
#print axioms TreeCutSupport.core_forcing_witness
#print axioms TreeCutSupport.extras
#print axioms TreeCutSupport.localSwap
#print axioms TreeCutSupport.mem_extras
#print axioms TreeCutSupport.W_outside
#print axioms TreeCutSupport.W_independent
#print axioms TreeCutSupport.at_most_one_W_neighbor
#print axioms TreeCutSupport.erase_W_neighbor
#print axioms TreeCutSupport.extras_no_t_edge
#print axioms TreeCutSupport.extras_no_edge
#print axioms TreeCutSupport.localSwap_cutset
#print axioms TreeCutSupport.localSwap_different
#print axioms TreeCutSupport.localSwap_avoids
#print axioms TreeCutSupport.extras_survivor_unique
#print axioms TreeCutSupport.localSwap_path_only_t
#print axioms TreeCutSupport.prefix_avoids_original
#print axioms TreeCutSupport.suffix_avoids_original
#print axioms TreeCutSupport.omittedActive
#print axioms TreeCutSupport.mem_omittedActive
#print axioms TreeCutSupport.omittedActive_subset
#print axioms TreeCutSupport.omittedActive_disjoint
#print axioms TreeCutSupport.omittedActive_degree_one
#print axioms TreeCutSupport.localSwap_isolates
#print axioms TreeCutSupport.local_isolation_witness
#print axioms TreeCutSupport.localSwap_merges_exactly
#print axioms TreeCutSupport.endpointAllocation
#print axioms TreeCutSupport.endpointAllocation_image
#print axioms TreeCutSupport.endpointAllocation_degree
