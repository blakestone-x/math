import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
import Mathlib.Combinatorics.SimpleGraph.DeleteEdges
import Mathlib.Data.Sym.Sym2
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Sum
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Finset.Prod
import Mathlib.Tactic

noncomputable section
set_option linter.unnecessarySeqFocus false
set_option linter.unusedSimpArgs false
open Finset
open scoped BigOperators
namespace PlanarScramble

abbrev Cell (r : ℕ) := Fin r × (Fin r × Fin r)

def Boundary {r : ℕ} (p : Cell r) : Prop :=
  p.2.1.val=0 ∨ p.2.1.val+1=r ∨ p.2.2.val=0 ∨ p.2.2.val+1=r

instance {r : ℕ} (p : Cell r) : Decidable (Boundary p) := inferInstanceAs (Decidable (_∨_∨_∨_))

abbrev Port (r : ℕ) := {p : Cell r // Boundary p}
abbrev Interior (r : ℕ) := Port r × Fin r
abbrev Vertex (r : ℕ) := Option (Cell r ⊕ Interior r)

def hub {r : ℕ} : Vertex r := none
def grid {r : ℕ} (i a b : Fin r) : Vertex r := some (Sum.inl (i,a,b))
def inner {r : ℕ} (p : Port r) (l : Fin r) : Vertex r := some (Sum.inr (p,l))
def portVertex {r : ℕ} (p : Port r) : Vertex r := grid p.val.1 p.val.2.1 p.val.2.2

def Directed {r : ℕ} (u v : Vertex r) : Prop :=
  (∃ i a b a' : Fin r,a.val+1=a'.val ∧ u=grid i a b ∧ v=grid i a' b) ∨
  (∃ i a b b' : Fin r,b.val+1=b'.val ∧ u=grid i a b ∧ v=grid i a b') ∨
  (∃ p : Port r, ∃ l : Fin r,
    (u=portVertex p ∧ v=inner p l) ∨ (u=inner p l ∧ v=hub))

/-- Actual simple undirected boundary-port grid graph. Each port is connected
to the hub by r separate two-edge paths with fresh interior vertices. -/
def graph (r : ℕ) : SimpleGraph (Vertex r) where
  Adj u v := u ≠ v ∧ (Directed u v ∨ Directed v u)
  symm := by intro u v h; exact ⟨Ne.symm h.1,h.2.symm⟩
  loopless := ⟨fun v h=>h.1 rfl⟩

theorem grid_injective {r : ℕ} {i a b j c d : Fin r} :
    grid i a b=grid j c d ↔ i=j ∧ a=c ∧ b=d := by simp [grid]

theorem inner_injective {r : ℕ} {p q : Port r} {l m : Fin r} :
    inner p l=inner q m ↔ p=q ∧ l=m := by simp [inner]

theorem port_inner_ne {r : ℕ} (p q : Port r) (l : Fin r) :
    portVertex p ≠ inner q l := by simp [portVertex,grid,inner]

theorem inner_hub_ne {r : ℕ} (p : Port r) (l : Fin r) : inner p l ≠ hub := by simp [inner,hub]

theorem first_leg {r : ℕ} (p : Port r) (l : Fin r) :
    (graph r).Adj (portVertex p) (inner p l) := by
  exact ⟨port_inner_ne p p l,Or.inl (Or.inr (Or.inr ⟨p,l,Or.inl ⟨rfl,rfl⟩⟩))⟩

theorem second_leg {r : ℕ} (p : Port r) (l : Fin r) :
    (graph r).Adj (inner p l) hub := by
  exact ⟨inner_hub_ne p l,Or.inl (Or.inr (Or.inr ⟨p,l,Or.inr ⟨rfl,rfl⟩⟩))⟩

/-- The row/column eggs contain exactly the selected complete rows and one
complete column, all inside a single original grid. -/
def EggSet {r : ℕ} (i : Fin r) (rows : Finset (Fin r)) (col : Fin r) : Set (Vertex r) :=
  {v | ∃ a b, (a∈rows ∨ b=col) ∧ v=grid i a b}

def Hits {r : ℕ} (k : ℕ) (T : Finset (Vertex r)) : Prop :=
  ∀ i rows col,rows.card=k → ∃ v∈T,v∈EggSet i rows col

def hitCells {r : ℕ} (T : Finset (Vertex r)) (i : Fin r) : Finset (Fin r×Fin r) := by
  classical
  exact univ.filter (fun p=>grid i p.1 p.2∈T)

theorem hitCells_mem {r : ℕ} (T : Finset (Vertex r)) (i a b : Fin r) :
    (a,b)∈hitCells T i ↔ grid i a b∈T := by simp [hitCells]

/-- Fewer than r−k+1 hits in a particular grid leave k whole rows and
one whole column untouched, hence a whole disjoint egg. -/
theorem per_grid_hit_lower {r k : ℕ} (hk : 0 < k) (hkr : k    ≤    r)
    (T : Finset (Vertex r)) (h : Hits k T) (i : Fin r) :
    r-k+1    ≤    (hitCells T i).card := by
  by_contra! hn
  let A := (hitCells T i).image Prod.fst
  let B := (hitCells T i).image Prod.snd
  have ha : A.card    ≤    r-k := by
    dsimp [A]
    have hh := Finset.card_image_le (s:=hitCells T i) (f:=Prod.fst)
    omega
  have hb : B.card < r := by
    dsimp [B]
    have hh := Finset.card_image_le (s:=hitCells T i) (f:=Prod.snd)
    omega
  have hc : k    ≤    (univ\A).card := by
    simp [Finset.card_sdiff]
    omega
  obtain ⟨rows,hrows,hcard⟩ := Finset.exists_subset_card_eq hc
  have hd : 0<(univ\B).card := by
    simp [Finset.card_sdiff]
    omega
  obtain ⟨col,hcol⟩ := Finset.card_pos.mp hd
  obtain ⟨v,hv,hve⟩ := h i rows col hcard
  obtain ⟨a,b,hr,he⟩ := hve
  subst v
  have hc' : (a,b)∈hitCells T i := (hitCells_mem T i a b).2 hv
  rcases hr with hr|hr
  · have hs := hrows hr
    have hh : a∈A := mem_image.mpr ⟨(a,b),hc',rfl⟩
    exact (mem_sdiff.mp hs).2 hh
  · subst b
    have hh : col∈B := mem_image.mpr ⟨(a,col),hc',rfl⟩
    exact (mem_sdiff.mp hcol).2 hh

def gridHits {r : ℕ} (T : Finset (Vertex r)) (i : Fin r) : Finset (Vertex r) :=
  (hitCells T i).image (fun p=>grid i p.1 p.2)

theorem gridHits_card {r : ℕ} (T : Finset (Vertex r)) (i : Fin r) :
    (gridHits T i).card=(hitCells T i).card := by
  apply Finset.card_image_of_injective
  intro a b h
  have hh := grid_injective.mp h
  exact Prod.ext hh.2.1 hh.2.2

theorem gridHits_subset {r : ℕ} (T : Finset (Vertex r)) (i : Fin r) :
    gridHits T i  ⊆  T := by
  intro v hv
  obtain ⟨⟨a,b⟩,hm,rfl⟩ := mem_image.mp hv
  exact (hitCells_mem T i a b).1 hm

theorem gridHits_pairwise {r : ℕ} (T : Finset (Vertex r)) :
    (↑(univ : Finset (Fin r)) : Set (Fin r)).PairwiseDisjoint (gridHits T) := by
  intro i hi j hj hij
  apply Finset.disjoint_left.mpr
  intro v hv hw
  obtain ⟨⟨a,b⟩,ha,rfl⟩ := mem_image.mp hv
  obtain ⟨⟨c,d⟩,hb,he⟩ := mem_image.mp hw
  exact hij (grid_injective.mp he.symm).1

/-- Every hitting set, including any extraneous hub/interior vertices,
has at least r(r−k+1) distinct actual graph vertices. -/
theorem hitting_lower {r k : ℕ} (hk : 0 < k) (hkr : k    ≤    r)
    (T : Finset (Vertex r)) (h : Hits k T) :
    r*(r-k+1)    ≤    T.card := by
  have hc : (univ.biUnion (gridHits T)).card    ≤    T.card := by
    apply card_le_card
    intro v hv
    obtain ⟨i,hi,hv'⟩ := mem_biUnion.mp hv
    exact gridHits_subset T i hv'
  rw [card_biUnion (gridHits_pairwise T)] at hc
  calc
    r*(r-k+1)=∑ _i : Fin r,(r-k+1) := by simp
    _    ≤    ∑ i : Fin r,(gridHits T i).card := by
      apply sum_le_sum
      intro i hi
      rw [gridHits_card]
      exact per_grid_hit_lower hk hkr T h i
    _    ≤    _ := hc

def first (r : ℕ) (hr : 2    ≤    r) : Fin r := ⟨0,by omega⟩
def last (r : ℕ) (hr : 2    ≤    r) : Fin r := ⟨r-1,by omega⟩

theorem first_ne_last (r : ℕ) (hr : 2    ≤    r) : first r hr ≠ last r hr := by
  intro h
  have he := congrArg Fin.val h
  simp [first,last] at he
  omega

/-- The two actual boundary ports at the endpoints of each selected row. -/
def rowPort (r : ℕ) (hr : 2    ≤    r) (i a : Fin r) (b : Bool) : Port r :=
  ⟨(i,a,if b then first r hr else last r hr),by
    cases b <;> simp [Boundary,first,last] <;> omega⟩

theorem rowPort_inj (r : ℕ) (hr : 2    ≤    r) (i a a' : Fin r) (b b' : Bool)
    (h : rowPort r hr i a b=rowPort r hr i a' b') : a=a' ∧ b=b' := by
  have ha := congrArg (fun p : Port r=>p.val.2.1) h
  have hb := congrArg (fun p : Port r=>p.val.2.2) h
  change a=a' at ha
  change (if b then first r hr else last r hr)=(if b' then first r hr else last r hr) at hb
  refine ⟨ha,?_⟩
  cases b <;> cases b' <;> simp [first_ne_last r hr,(first_ne_last r hr).symm] at *

theorem rowPort_in_egg (r : ℕ) (hr : 2    ≤    r) (i a : Fin r) (b : Bool)
    (rows : Finset (Fin r)) (col : Fin r) (ha : a∈rows) :
    portVertex (rowPort r hr i a b)∈EggSet i rows col := by
  exact ⟨a,_,Or.inl ha,rfl⟩

/-- Both actual route legs oriented with their unique interior vertex first,
viewed as unordered edges of the simple graph. -/
def routeEdge {r : ℕ} (p : Port r) (l : Fin r) (b : Bool) : Sym2 (Vertex r) :=
  s(inner p l,(if b then hub else portVertex p))

theorem routeEdge_is_edge {r : ℕ} (p : Port r) (l : Fin r) (b : Bool) :
    routeEdge p l b∈(graph r).edgeSet := by
  cases b
  · exact (SimpleGraph.mem_edgeSet _).mpr ((graph r).symm (first_leg p l))
  · exact (SimpleGraph.mem_edgeSet _).mpr (second_leg p l)

/-- All two-edge routes are edge-disjoint, even when they share hub/ports. -/
theorem route_edges_disjoint {r : ℕ} (p q : Port r) (l m : Fin r) (b c : Bool)
    (he : routeEdge p l b=routeEdge q m c) : p=q ∧ l=m := by
  unfold routeEdge at he
  rcases Sym2.eq_iff.mp he with he|he
  · exact inner_injective.mp he.1
  · exfalso
    cases c
    · exact port_inner_ne q p l he.1.symm
    · exact inner_hub_ne p l he.1

theorem route_two_legs_distinct {r : ℕ} (p : Port r) (l : Fin r) :
    routeEdge p l false ≠ routeEdge p l true := by
  intro he
  unfold routeEdge at he
  rcases Sym2.eq_iff.mp he with he|he
  · have hh := he.2
    change portVertex p=hub at hh
    simp [portVertex,grid,hub] at hh
  · exact inner_hub_ne p l he.1

/-- A separating edge set must contain every edge crossing its vertex-side
partition. In particular take the side to be a component of graph-minus-F. -/
def Separates {r : ℕ} (F : Finset (Sym2 (Vertex r))) (S : Set (Vertex r)) : Prop :=
  ∀ u v,(graph r).Adj u v →
    ((u∈S ∧ v∉S) ∨ (u∉S ∧ v∈S)) → s(u,v)∈F

def blockEdge {r : ℕ} (S : Set (Vertex r)) (p : Port r) (l : Fin r) : Sym2 (Vertex r) := by
  classical
  exact routeEdge p l (decide (inner p l∈S))

theorem blockEdge_mem {r : ℕ} (F : Finset (Sym2 (Vertex r))) (S : Set (Vertex r))
    (hf : Separates F S) (p : Port r) (l : Fin r)
    (hp : portVertex p∈S) (hhub : hub∉S) :
    blockEdge S p l∈F := by
  classical
  unfold blockEdge
  by_cases h : inner p l∈S
  · rw [decide_eq_true h]
    exact hf _ _ (second_leg p l) (Or.inl ⟨h,hhub⟩)
  · rw [decide_eq_false h]
    exact hf _ _ ((graph r).symm (first_leg p l)) (Or.inr ⟨h,hp⟩)

/-- An egg away from the hub forces a distinct cut edge for each of the
2·|rows|·r actual boundary-port paths. -/
theorem egg_cut_lower {r : ℕ} (hr : 2    ≤    r) (F : Finset (Sym2 (Vertex r)))
    (S : Set (Vertex r)) (hf : Separates F S) (i : Fin r) (rows : Finset (Fin r))
    (col : Fin r) (hE : EggSet i rows col  ⊆  S) (hhub : hub∉S) :
    2*rows.card*r    ≤    F.card := by
  classical
  let I := rows ×ˢ ((univ : Finset Bool) ×ˢ (univ : Finset (Fin r)))
  let f : Fin r × (Bool × Fin r) → Sym2 (Vertex r) :=
    fun a=>blockEdge S (rowPort r hr i a.1 a.2.1) a.2.2
  have hm : Set.MapsTo f ↑I ↑F := by
    intro a ha
    have har : a.1∈rows := (mem_product.mp ha).1
    exact blockEdge_mem F S hf _ _ (hE (rowPort_in_egg r hr i a.1 a.2.1 rows col har)) hhub
  have hinj : Set.InjOn f ↑I := by
    intro a ha b hb he
    change blockEdge S (rowPort r hr i a.1 a.2.1) a.2.2=
      blockEdge S (rowPort r hr i b.1 b.2.1) b.2.2 at he
    unfold blockEdge at he
    have H := route_edges_disjoint _ _ _ _ _ _ he
    obtain ⟨h1,h2⟩ := rowPort_inj r hr i a.1 b.1 a.2.1 b.2.1 H.1
    exact Prod.ext h1 (Prod.ext h2 H.2)
  have H := Finset.card_le_card_of_injOn f hm hinj
  have hcard : I.card=2*rows.card*r := by simp [I,Finset.card_product,Nat.mul_comm,Nat.mul_left_comm,Nat.mul_assoc]
  rwa [hcard] at H

/-- If two whole eggs lie on opposite sides, take the side excluding the
hub and obtain the same 2kr bound regardless of where the hub lies. -/
theorem two_egg_cut_lower {r k : ℕ} (hr : 2    ≤    r) (F : Finset (Sym2 (Vertex r)))
    (S : Set (Vertex r)) (hf : Separates F S) (i j : Fin r)
    (rows rows' : Finset (Fin r)) (c c' : Fin r)
    (hrows : rows.card=k) (hrows' : rows'.card=k)
    (h1 : EggSet i rows c  ⊆  S) (h2 : EggSet j rows' c'  ⊆  Sᶜ) :
    2*k*r    ≤    F.card := by
  classical
  by_cases hh : hub∈S
  · have hsep : Separates F Sᶜ := by
      intro u v huv hcross
      exact hf u v huv (by simpa [Set.mem_compl_iff] using hcross.symm)
    have H := egg_cut_lower hr F Sᶜ hsep j rows' c' h2 (by simpa using hh)
    rwa [hrows'] at H
  · have H := egg_cut_lower hr F S hf i rows c h1 hh
    rwa [hrows] at H

/-- Matching cardinality hitting set: choose r−k+1 distinct full-row labels
in each grid and one fixed column vertex in each such row. -/
theorem hitting_upper {r k : ℕ} (hk : 0 < k) (hkr : k    ≤    r) :
    ∃ T : Finset (Vertex r),Hits k T ∧ T.card=r*(r-k+1) := by
  have hr : 0 < r := by omega
  let c0 : Fin r := ⟨0,hr⟩
  have hel : r-k+1    ≤    (univ : Finset (Fin r)).card := by simp; omega
  obtain ⟨A,hA,hAc⟩ := Finset.exists_subset_card_eq hel
  let T := ((univ : Finset (Fin r)) ×ˢ A).image (fun p=>grid p.1 p.2 c0)
  have hcard : T.card=r*(r-k+1) := by
    unfold T
    rw [Finset.card_image_of_injective]
    · simp [Finset.card_product,hAc]
    · intro p q he
      have h := grid_injective.mp he
      exact Prod.ext h.1 h.2.1
  refine ⟨T,?_,hcard⟩
  intro i rows col hrows
  have hmeet : ∃ a∈A,a∈rows := by
    by_contra! hn
    have hdis : Disjoint A rows := Finset.disjoint_left.mpr hn
    have hbound : (A ∪ rows).card    ≤    r := by
      simpa using card_le_card (show A ∪ rows ⊆ univ from subset_univ _)
    rw [card_union_of_disjoint hdis,hAc,hrows] at hbound
    omega
  obtain ⟨a,ha,hra⟩ := hmeet
  refine ⟨grid i a c0,?_,⟨a,c0,Or.inl hra,rfl⟩⟩
  exact mem_image.mpr ⟨(i,a),mem_product.mpr ⟨mem_univ _,ha⟩,rfl⟩

/-- Exact order lower for the source choice k=ceil(r/2). For every hitting
set and every edge separator with whole eggs on opposite sides, the common
lower order is r(floor(r/2)+1). -/
theorem source_hitting_lower {r : ℕ} (hr : 2   ≤   r) (T : Finset (Vertex r))
    (h : Hits ((r+1)/2) T) :
    r*(r/2+1)   ≤   T.card := by
  have he := hitting_lower (show 0<(r+1)/2 by omega) (show (r+1)/2   ≤   r by omega) T h
  rwa [show r-(r+1)/2+1=r/2+1 by omega] at he

theorem source_hitting_exact {r : ℕ} (hr : 2   ≤   r) :
    ∃ T : Finset (Vertex r),Hits ((r+1)/2) T ∧ T.card=r*(r/2+1) := by
  have he := hitting_upper (show 0<(r+1)/2 by omega) (show (r+1)/2   ≤   r by omega)
  rwa [show r-(r+1)/2+1=r/2+1 by omega] at he

theorem source_egg_cut_lower {r : ℕ} (hr : 2   ≤   r) (F : Finset (Sym2 (Vertex r)))
    (S : Set (Vertex r)) (hf : Separates F S) (i j : Fin r)
    (rows rows' : Finset (Fin r)) (c c' : Fin r)
    (hrows : rows.card=(r+1)/2) (hrows' : rows'.card=(r+1)/2)
    (h1 : EggSet i rows c ⊆ S) (h2 : EggSet j rows' c' ⊆ Sᶜ) :
    r^2   ≤   F.card := by
  have he := two_egg_cut_lower hr F S hf i j rows rows' c c' hrows hrows' h1 h2
  calc
    r^2=r*r := by ring
    _   ≤   (2*((r+1)/2))*r := Nat.mul_le_mul_right r (by omega)
    _   ≤   _ := he

theorem grid_row_adj {r : ℕ} (i a b c : Fin r) (h : b.val+1=c.val) :
    (graph r).Adj (grid i a b) (grid i a c) := by
  refine ⟨?_,Or.inl (Or.inr (Or.inl ⟨i,a,b,c,h,rfl,rfl⟩))⟩
  intro he
  have hb := (grid_injective.mp he).2.2
  have hh := congrArg Fin.val hb
  omega

theorem grid_col_adj {r : ℕ} (i a b c : Fin r) (h : a.val+1=c.val) :
    (graph r).Adj (grid i a b) (grid i c b) := by
  refine ⟨?_,Or.inl (Or.inl ⟨i,a,b,c,h,rfl,rfl⟩)⟩
  intro he
  have hb := (grid_injective.mp he).2.1
  have hh := congrArg Fin.val hb
  omega

/-- A finite line of vertices with all successive adjacency relations is
actually walk-connected, in any graph. -/
theorem finite_line_reachable {V : Type*} (G : SimpleGraph V) {r : ℕ} (hr : 0 < r)
    (f : Fin r→V) (h : ∀ a b,a.val+1=b.val → G.Adj (f a) (f b)) :
    ∀ a b,G.Reachable (f a) (f b) := by
  let z : Fin r := ⟨0,hr⟩
  have h0 : ∀ n (hn : n < r),G.Reachable (f z) (f ⟨n,hn⟩) := by
    intro n
    induction n with
    | zero =>
      intro hn
      exact SimpleGraph.Reachable.rfl
    | succ n ih =>
      intro hn
      exact (ih (by omega)).trans ((h ⟨n,by omega⟩ ⟨n+1,hn⟩ rfl).reachable)
  intro a b
  exact (h0 a.val a.isLt).symm.trans (h0 b.val b.isLt)

/-- A row and column egg really is a nonempty connected induced subgraph
of the explicit source graph, for any selected rows. -/
theorem egg_connected {r : ℕ} (hr : 2   ≤   r) (i : Fin r) (rows : Finset (Fin r)) (col : Fin r) :
    ((graph r).induce (EggSet i rows col)).Connected := by
  let G := (graph r).induce (EggSet i rows col)
  let colPoint (a : Fin r) : EggSet i rows col := ⟨grid i a col,⟨a,col,Or.inr rfl,rfl⟩⟩
  let rowPoint (a : Fin r) (ha : a∈rows) (b : Fin r) : EggSet i rows col :=
    ⟨grid i a b,⟨a,b,Or.inl ha,rfl⟩⟩
  have hcol : ∀ a b,G.Reachable (colPoint a) (colPoint b) := by
    apply finite_line_reachable G (by omega)
    intro a b h
    exact grid_col_adj i a col b h
  have hrow : ∀ a (ha : a∈rows) b c,G.Reachable (rowPoint a ha b) (rowPoint a ha c) := by
    intro a ha
    apply finite_line_reachable G (by omega)
    intro b c h
    exact grid_row_adj i a b c h
  let anchor := colPoint (first r hr)
  have hreach : ∀ u : EggSet i rows col,G.Reachable u anchor := by
    intro u
    obtain ⟨a,b,h,he⟩ := u.property
    rcases h with h|h
    · have he' : u=rowPoint a h b := Subtype.ext he
      rw [he']
      exact (hrow a h b col).trans (hcol a (first r hr))
    · subst b
      have he' : u=colPoint a := Subtype.ext he
      rw [he']
      exact hcol a (first r hr)
  letI : Nonempty (EggSet i rows col) := ⟨anchor⟩
  constructor
  intro u v
  exact (hreach u).trans (hreach v).symm

/-- Every actual graph vertex has a walk to the common hub. -/
theorem graph_connected (r : ℕ) (hr : 2   ≤   r) : (graph r).Connected := by
  have hreach : ∀ v : Vertex r,(graph r).Reachable v hub := by
    intro v
    cases v with
    | none => exact SimpleGraph.Reachable.rfl
    | some v =>
      cases v with
      | inr p =>
        exact (second_leg p.1 p.2).reachable
      | inl p =>
        rcases p with ⟨i,a,b⟩
        let pp := rowPort r hr i a true
        let l := first r hr
        have H : (graph r).Reachable (grid i a b) (grid i a (first r hr)) :=
          finite_line_reachable _ (by omega) (grid i a) (fun b c h=>grid_row_adj i a b c h) b (first r hr)
        exact H.trans ((first_leg pp l).reachable.trans (second_leg pp l).reachable)
  constructor
  intro u v
  exact (hreach u).trans (hreach v).symm

/-- The actual component of a graph with deleted edges gives a separating
vertex-side set satisfying the exact cut-edge hypothesis. -/
theorem reachable_side_separates {r : ℕ} (F : Finset (Sym2 (Vertex r))) (v : Vertex r) :
    Separates F {w | ((graph r).deleteEdges (↑F : Set (Sym2 (Vertex r)))).Reachable v w} := by
  intro u w hAdj hcross
  by_contra hn
  have he := (SimpleGraph.deleteEdges_adj.mpr ⟨hAdj,hn⟩).reachable
  rcases hcross with h|h
  · exact h.2 (h.1.trans he)
  · exact h.1 (h.2.trans he.symm)

/-- Actual edge-cut result for two whole eggs belonging to different
connected components after deleting F. No artificial vertex-cut assumption. -/
theorem actual_component_cut_lower {r k : ℕ} (hr : 2   ≤   r)
    (F : Finset (Sym2 (Vertex r))) (v w : Vertex r)
    (i j : Fin r) (rows rows' : Finset (Fin r)) (c c' : Fin r)
    (hrows : rows.card=k) (hrows' : rows'.card=k)
    (hne : ¬((graph r).deleteEdges (↑F : Set (Sym2 (Vertex r)))).Reachable v w)
    (h1 : ∀ a∈EggSet i rows c,((graph r).deleteEdges (↑F : Set (Sym2 (Vertex r)))).Reachable v a)
    (h2 : ∀ a∈EggSet j rows' c',((graph r).deleteEdges (↑F : Set (Sym2 (Vertex r)))).Reachable w a) :
    2*k*r   ≤   F.card := by
  let S := {a | ((graph r).deleteEdges (↑F : Set (Sym2 (Vertex r)))).Reachable v a}
  have he : EggSet j rows' c' ⊆ Sᶜ := by
    intro a ha h
    exact hne (h.trans (h2 a ha).symm)
  exact two_egg_cut_lower hr F S (reachable_side_separates F v) i j rows rows' c c' hrows hrows' h1 he

/-- Exact enumeration of all non-boundary cells by the (r−2)² inner grid. -/
def innerCellEquiv (r : ℕ) (hr : 2  ≤  r) :
    {p : Cell r // ¬Boundary p} ≃ Fin r × (Fin (r-2) × Fin (r-2)) where
  toFun p :=
    let a := p.val.2.1
    let b := p.val.2.2
    have hp := p.property
    (p.val.1,⟨a.val-1,by unfold Boundary at hp; push Not at hp; dsimp [a] at *; omega⟩,
      ⟨b.val-1,by unfold Boundary at hp; push Not at hp; dsimp [b] at *; omega⟩)
  invFun p :=
    ⟨(p.1,⟨p.2.1.val+1,by omega⟩,⟨p.2.2.val+1,by omega⟩),by
      unfold Boundary
      simp only
      push Not
      omega⟩
  left_inv p := by
    rcases p with ⟨⟨i,a,b⟩,hp⟩
    apply Subtype.ext
    unfold Boundary at hp
    push Not at hp
    change a.val≠0 ∧ a.val+1≠r ∧ b.val≠0 ∧ b.val+1≠r at hp
    dsimp
    apply Prod.ext
    · rfl
    · apply Prod.ext <;> apply Fin.ext <;> simp <;> omega
  right_inv p := by
    apply Prod.ext rfl
    apply Prod.ext <;> apply Fin.ext <;> simp

theorem port_count_exact (r : ℕ) (hr : 2  ≤  r) :
    Fintype.card (Port r)=r*(4*r-4) := by
  have h := Fintype.card_congr (innerCellEquiv r hr)
  simp only [Fintype.card_prod,Fintype.card_fin] at h
  have H := Fintype.card_subtype_compl (Boundary (r:=r))
  simp only [Fintype.card_prod,Fintype.card_fin] at H
  change Fintype.card {p : Cell r // ¬Boundary p}=r*(r*r)-Fintype.card (Port r) at H
  have Hle : Fintype.card (Port r)  ≤  r*(r*r) := by
    simpa using Fintype.card_le_of_injective (fun p : Port r=>p.val) Subtype.val_injective
  have he : Fintype.card (Port r)+r*((r-2)*(r-2))=r*(r*r) := by omega
  obtain ⟨n,rfl⟩ : ∃ n,r=n+2 := ⟨r-2,by omega⟩
  have hh : 4*(n+2)-4=4*n+4 := by omega
  rw [hh]
  have he' : Fintype.card (Port (n+2))+(n+2)*(n*n)=(n+2)*((n+2)*(n+2)) := by simpa using he
  have H' : (n+2)*((n+2)*(n+2))=(n+2)*(4*n+4)+(n+2)*(n*n) := by ring
  omega

theorem vertex_count_exact (r : ℕ) (hr : 2  ≤  r) :
    Fintype.card (Vertex r)=5*r^3-4*r^2+1 := by
  simp only [Fintype.card_option,Fintype.card_sum,Fintype.card_prod,Fintype.card_fin,port_count_exact r hr]
  obtain ⟨n,rfl⟩ : ∃ n,r=n+2 := ⟨r-2,by omega⟩
  have hh : 4*(n+2)-4=4*n+4 := by omega
  rw [hh]
  have H : (n+2)*((n+2)*(n+2))+(n+2)*(4*n+4)*(n+2)+4*(n+2)^2=5*(n+2)^3 := by ring
  omega

/-- Complete finite source scramble-order lower inequality in the actual
graph: hitting and two-distinct-components edge-cut definitions. The
family is nonempty since a k-subset of Fin r exists for k=ceil(r/2).
Planarity itself is an external geometric lemma, not encoded here. -/
theorem actual_source_scramble_order_lower {r : ℕ} (hr : 2 ≤ r)
    (T : Finset (Vertex r)) (hT : Hits ((r+1)/2) T)
    (F : Finset (Sym2 (Vertex r))) (v w : Vertex r)
    (i j : Fin r) (rows rows' : Finset (Fin r)) (c c' : Fin r)
    (hrows : rows.card=(r+1)/2) (hrows' : rows'.card=(r+1)/2)
    (hne : ¬((graph r).deleteEdges (↑F : Set (Sym2 (Vertex r)))).Reachable v w)
    (h1 : ∀ a∈EggSet i rows c,((graph r).deleteEdges (↑F : Set (Sym2 (Vertex r)))).Reachable v a)
    (h2 : ∀ a∈EggSet j rows' c',((graph r).deleteEdges (↑F : Set (Sym2 (Vertex r)))).Reachable w a) :
    r*(r/2+1)  ≤  min T.card F.card := by
  apply le_min
  · exact source_hitting_lower hr T hT
  · have H := actual_component_cut_lower hr F v w i j rows rows' c c' hrows hrows' hne h1 h2
    have hleft : r*(r/2+1)  ≤  r*r := Nat.mul_le_mul_left r (by omega)
    have hright : r*r  ≤  2*((r+1)/2)*r := Nat.mul_le_mul_right r (by omega)
    exact hleft.trans (hright.trans H)

theorem source_egg_family_nonempty {r : ℕ} (hr : 2 ≤ r) :
    ∃ i : Fin r,∃ rows : Finset (Fin r),∃ c : Fin r,
      rows.card=(r+1)/2 ∧ (EggSet i rows c).Nonempty := by
  obtain ⟨rows,hrows,hc⟩ := Finset.exists_subset_card_eq (s:=(univ : Finset (Fin r)))
    (n:=(r+1)/2) (by simp; omega)
  let z := first r hr
  exact ⟨z,rows,z,hc,grid z z z,⟨z,z,Or.inr rfl,rfl⟩⟩

#print axioms actual_source_scramble_order_lower
#print axioms source_egg_family_nonempty
#print axioms grid_injective
#print axioms inner_injective
#print axioms port_inner_ne
#print axioms inner_hub_ne
#print axioms first_leg
#print axioms second_leg
#print axioms hitCells_mem
#print axioms per_grid_hit_lower
#print axioms gridHits_card
#print axioms gridHits_subset
#print axioms gridHits_pairwise
#print axioms hitting_lower
#print axioms first_ne_last
#print axioms rowPort_inj
#print axioms rowPort_in_egg
#print axioms routeEdge_is_edge
#print axioms route_edges_disjoint
#print axioms route_two_legs_distinct
#print axioms blockEdge_mem
#print axioms egg_cut_lower
#print axioms two_egg_cut_lower
#print axioms hitting_upper
#print axioms source_hitting_lower
#print axioms source_hitting_exact
#print axioms source_egg_cut_lower
#print axioms grid_row_adj
#print axioms grid_col_adj
#print axioms finite_line_reachable
#print axioms egg_connected
#print axioms graph_connected
#print axioms reachable_side_separates
#print axioms actual_component_cut_lower
#print axioms port_count_exact
#print axioms vertex_count_exact

end PlanarScramble
