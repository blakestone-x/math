import Product
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
import Mathlib.Combinatorics.SimpleGraph.Bipartite
import Mathlib.Combinatorics.SimpleGraph.ConcreteColorings

namespace OCTLower
open Finset

def graph (r t : ℕ) (hr : 1≤r) : SimpleGraph (Vertex r t) :=
  ⟨Adj,adj_symm,⟨adj_irrefl hr⟩⟩

def deletedGraph {r t : ℕ} (hr : 1≤r) (D : Finset (Vertex r t)) :=
  (graph r t hr).induce {x | x∉D}

theorem graph_oct_iff {r t : ℕ} (hr : 1≤r) (D : Finset (Vertex r t)) :
    IsOCT D ↔ (deletedGraph hr D).IsBipartite := by
  classical
  constructor
  · rintro ⟨c,hc⟩
    refine ⟨SimpleGraph.Coloring.mk (fun x => if c x.val then 1 else 0) ?_⟩
    intro x y hxy he
    have hne := hc x.val y.val hxy x.property y.property
    cases hx : c x.val <;> cases hy : c y.val <;> simp_all
  · rintro ⟨c⟩
    let f : Vertex r t → Bool := fun x => if hx : x∉D then c ⟨x,hx⟩=1 else false
    refine ⟨f,?_⟩
    intro x y hxy hx hy he
    have hne := c.valid (show (deletedGraph hr D).Adj ⟨x,hx⟩ ⟨y,hy⟩ from hxy)
    apply hne
    simp only [f,dif_pos hx,dif_pos hy] at he
    generalize h1 : c ⟨x,hx⟩=a at he ⊢
    generalize h2 : c ⟨y,hy⟩=b at he ⊢
    fin_cases a <;> fin_cases b <;> simp_all

theorem graph_oct_odd_walk {r t : ℕ} (hr : 1≤r) (D : Finset (Vertex r t)) :
    IsOCT D ↔ ∀ u, ∀ w : (deletedGraph hr D).Walk u u, Even w.length := by
  rw [graph_oct_iff]
  exact SimpleGraph.two_colorable_iff_forall_loop_even

abbrev Reach {r t : ℕ} := Relation.ReflTransGen (@Adj r t)

theorem reach_symm {r t : ℕ} {x y : Vertex r t} (h : Reach x y) : Reach y x :=
  Relation.ReflTransGen.symmetric (fun _ _ => adj_symm _ _) h

theorem ring_reach_zero {r t : ℕ} (j : Fin t) (l : Bool) (i : Fin (M r)) :
    Reach (ring j l 0) (ring j l i) := by
  obtain ⟨i,hi⟩ := i
  induction i with
  | zero => exact .refl
  | succ i ih =>
    have hp : i<M r := by omega
    exact (ih hp).tail (ring_adj j l _ _ (Or.inl rfl))

theorem local_reach {r t : ℕ} (j : Fin t) (x : Local r) :
    Reach (port j false) (j,x) := by
  have htop : Reach (port j false) (ring j false 0 : Vertex r t) :=
    .single (Or.inl ⟨rfl, rfl,rfl⟩)
  have hport : Reach (port j false : Vertex r t) (port j true) :=
    .single (Or.inl ⟨rfl,by simp [port,localAdj]⟩)
  have hbottom : Reach (port j false) (ring j true 0 : Vertex r t) :=
    hport.tail (Or.inl ⟨rfl,rfl,rfl⟩)
  rcases x with ⟨l,i⟩|p
  · cases l
    · exact htop.trans (ring_reach_zero j false i)
    · exact hbottom.trans (ring_reach_zero j true i)
  · cases p
    · exact .refl
    · exact hport

theorem block_reach_zero {r t : ℕ} (ht : 0<t) (j : Fin t) :
    Reach (port (⟨0,ht⟩ : Fin t) false : Vertex r t) (port j false) := by
  obtain ⟨j,hj⟩ := j
  induction j with
  | zero => exact .refl
  | succ j ih =>
    have hp : j<t := by omega
    have hh : Reach (port (⟨j,hp⟩ : Fin t) false : Vertex r t) (port ⟨j,hp⟩ true) :=
      local_reach ⟨j,hp⟩ (.inr true)
    exact ((ih hp).trans hh).tail (Or.inr (Or.inl ⟨rfl,rfl,rfl⟩))

theorem graph_preconnected (r t : ℕ) (hr : 1≤r) (ht : 1≤t) : (graph r t hr).Preconnected := by
  intro x y
  rw [SimpleGraph.reachable_iff_reflTransGen]
  obtain ⟨j,x⟩ := x
  obtain ⟨k,y⟩ := y
  have hx := (block_reach_zero (r:=r) (by omega) j).trans (local_reach j x)
  have hy := (block_reach_zero (r:=r) (by omega) k).trans (local_reach k y)
  exact (reach_symm hx).trans hy

theorem graph_connected (r t : ℕ) (hr : 1≤r) (ht : 1≤t) : (graph r t hr).Connected := by
  letI : Nonempty (Vertex r t) := ⟨port (⟨0,by omega⟩ : Fin t) false⟩
  exact ⟨graph_preconnected r t hr ht⟩

def predCol {r : ℕ} (i : Fin (M r)) : Fin (M r) :=
  ⟨if i.val=0 then M r-1 else i.val-1,by have := i.isLt; unfold M at *; split <;> omega⟩

def succCol {r : ℕ} (i : Fin (M r)) : Fin (M r) :=
  ⟨if i.val+1=M r then 0 else i.val+1,by have := i.isLt; unfold M at *; split <;> omega⟩

theorem cyc_neighbors {r : ℕ} (i j : Fin (M r)) (h : cyc i j) : j=predCol i ∨ j=succCol i := by
  have hi := i.isLt; have hj := j.isLt
  unfold cyc at h
  rcases h with h|h|h|h
  · right
    apply Fin.ext
    change j.val = (if i.val+1=M r then 0 else i.val+1)
    split_ifs <;> omega
  · left
    apply Fin.ext
    change j.val = (if i.val=0 then M r-1 else i.val-1)
    split_ifs <;> omega
  · left
    apply Fin.ext
    change j.val = (if i.val=0 then M r-1 else i.val-1)
    split_ifs <;> omega
  · right
    apply Fin.ext
    change j.val = (if i.val+1=M r then 0 else i.val+1)
    split_ifs <;> omega

def predBlock {t : ℕ} (j : Fin t) : Fin t := ⟨j.val-1,by have := j.isLt; omega⟩
def succBlock {t : ℕ} (j : Fin t) : Fin t := ⟨if j.val+1<t then j.val+1 else j.val,by have := j.isLt; split <;> omega⟩

def neighborBound {r t : ℕ} : Vertex r t → Finset (Vertex r t)
| (j,.inl (l,i)) =>
  {ring j l (predCol i),ring j l (succCol i),if i.val=0 then port j l else ring j (!l) i}
| (j,.inr false) => {ring j false 0,port j true,port (predBlock j) true}
| (j,.inr true) => {ring j true 0,port j false,port (succBlock j) false}

theorem bound_card {r t : ℕ} (x : Vertex r t) : (neighborBound x).card≤3 := by
  obtain ⟨j,x⟩ := x
  rcases x with ⟨l,i⟩|p
  · simp only [neighborBound]
    have h1 := card_insert_le (ring j l (predCol i))
      ({ring j l (succCol i),if i.val=0 then port j l else ring j (!l) i}:Finset _)
    have h2 := card_insert_le (ring j l (succCol i))
      ({if i.val=0 then port j l else ring j (!l) i}:Finset _)
    simp only [card_singleton] at h2
    omega
  · cases p
    · simp only [neighborBound]
      have h1 := card_insert_le (ring j false 0 : Vertex r t) ({port j true,port (predBlock j) true}:Finset _)
      have h2 := card_insert_le (port j true : Vertex r t) ({port (predBlock j) true}:Finset _)
      simp only [card_singleton] at h2
      omega
    · simp only [neighborBound]
      have h1 := card_insert_le (ring j true 0 : Vertex r t) ({port j false,port (succBlock j) false}:Finset _)
      have h2 := card_insert_le (port j false : Vertex r t) ({port (succBlock j) false}:Finset _)
      simp only [card_singleton] at h2
      omega

theorem neighbor_in_bound {r t : ℕ} (x y : Vertex r t) (h : Adj x y) : y∈neighborBound x := by
  obtain ⟨j,x⟩ := x
  obtain ⟨k,y⟩ := y
  rcases h with ⟨hk,he⟩|h|h
  · change j=k at hk
    subst k
    rcases x with ⟨l,i⟩|p <;> rcases y with ⟨l',i'⟩|p'
    · rcases he with ⟨hl,hcyc⟩|⟨hl,hi,hz⟩
      · subst l'
        rcases cyc_neighbors i i' hcyc with h|h <;> subst i' <;> simp [neighborBound,ring]
      · subst i'
        have hl' : l'= !l := neq_not l l' hl
        subst l'
        simp [neighborBound,ring,hz]
    · obtain ⟨hi,hl⟩ := he
      subst p'
      simp [neighborBound,port,hi]
    · obtain ⟨hi,hl⟩ := he
      subst l'
      have hzero : i'=0 := Fin.ext hi
      subst i'
      cases p <;> simp [neighborBound,ring]
    · have hh : p'= !p := neq_not p p' he
      subst p'
      cases p <;> simp [neighborBound,port]
  · obtain ⟨hj,hx,hy⟩ := h
    change j.val+1=k.val at hj
    change x=.inr true at hx
    change y=.inr false at hy
    subst x; subst y
    have hk : k=succBlock j := by
      apply Fin.ext
      change k.val = (if j.val+1<t then j.val+1 else j.val)
      split_ifs <;> omega
    subst k
    simp [neighborBound,port]
  · obtain ⟨hj,hy,hx⟩ := h
    change k.val+1=j.val at hj
    change x=.inr false at hx
    change y=.inr true at hy
    subst x; subst y
    have hk : k=predBlock j := by apply Fin.ext; simp [predBlock]; omega
    subst k
    simp [neighborBound,port]

theorem graph_subcubic (r t : ℕ) (hr : 1≤r) :
    ∀ x : Vertex r t, (graph r t hr).degree x≤3 := by
  intro x
  have hs : (graph r t hr).neighborFinset x ⊆ neighborBound x := by
    intro y hy
    exact neighbor_in_bound x y (((graph r t hr).mem_neighborFinset x y).mp hy)
  rw [←SimpleGraph.card_neighborFinset_eq_degree]
  exact (card_le_card hs).trans (bound_card x)

theorem actual_graph_lower (r t N : ℕ) (hr : 2≤r) (ht : 1≤t)
    (L : Fin N→Product r t) (hsize : ∀ i, (L i).q≤2*t)
    (hcover : ∀ D : Finset (Vertex r t), inclusionMinimalOCT D → D.card≤2*t → ∃ i, (L i).covers D) :
    (graph r t (by omega)).Connected ∧
    (∀ x, (graph r t (by omega)).degree x≤3) ∧
    Fintype.card (Vertex r t)=(4*r+4)*t ∧
    (∃ D : Finset (Vertex r t), (deletedGraph (by omega) D).IsBipartite ∧ D.card=2*t) ∧
    (∀ D : Finset (Vertex r t), (deletedGraph (by omega) D).IsBipartite → 2*t≤D.card) ∧ r^t≤N := by
  obtain ⟨hN,⟨D,hD,hcard⟩,hlow,hlist⟩ := full_oct_lower_bound r t N hr ht L hsize hcover
  exact ⟨graph_connected r t (by omega) ht,graph_subcubic r t (by omega),hN,
    ⟨D,(graph_oct_iff _ _).mp hD,hcard⟩,fun E hE => hlow E ((graph_oct_iff _ _).mpr hE),hlist⟩

#print axioms graph
#print axioms deletedGraph
#print axioms graph_oct_iff
#print axioms graph_oct_odd_walk
#print axioms Reach
#print axioms reach_symm
#print axioms ring_reach_zero
#print axioms local_reach
#print axioms block_reach_zero
#print axioms graph_preconnected
#print axioms graph_connected
#print axioms predCol
#print axioms succCol
#print axioms cyc_neighbors
#print axioms predBlock
#print axioms succBlock
#print axioms neighborBound
#print axioms bound_card
#print axioms neighbor_in_bound
#print axioms graph_subcubic
#print axioms actual_graph_lower

end OCTLower
