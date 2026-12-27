import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.Sum
import Mathlib.Data.Fintype.Prod
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Tactic
noncomputable section
open Finset
set_option maxHeartbeats 2000000
set_option linter.unusedSimpArgs false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
set_option linter.unusedVariables false
set_option linter.unnecessarySeqFocus false
namespace CubicBridge
abbrev Block (L : ℕ) := Fin L × Fin 4
abbrev Tree (N : ℕ) := Fin (2*N-1)
abbrev Vertex (L N : ℕ) := Block L ⊕ (Bool × Tree N)
def block {L N : ℕ} (i : Fin L) (a : Fin 4) : Vertex L N := Sum.inl (i,a)
def tree {L N : ℕ} (side : Bool) (v : Tree N) : Vertex L N := Sum.inr (side,v)
def treeAdj {N : ℕ} (u v : Tree N) : Prop :=
  (v.val=2*u.val+1 ∨ v.val=2*u.val+2 ∨ u.val=2*v.val+1 ∨ u.val=2*v.val+2) ∨
  ((N-1≤u.val ∧ v.val=u.val+1) ∨ (N-1≤v.val ∧ u.val=v.val+1) ∨
    (u.val=N-1 ∧ v.val=2*N-2) ∨ (v.val=N-1 ∧ u.val=2*N-2))
def blockAdj {L : ℕ} (u v : Block L) : Prop :=
  (u.1=v.1 ∧ u.2≠v.2 ∧ ¬(u.2=0 ∧ v.2=1) ∧ ¬(u.2=1 ∧ v.2=0)) ∨
  (u.1.val+1=v.1.val ∧ u.2=1 ∧ v.2=0) ∨
  (v.1.val+1=u.1.val ∧ v.2=1 ∧ u.2=0)
def attach {L N : ℕ} (u : Block L) (v : Bool×Tree N) : Prop :=
  v.2.val=0 ∧ (if v.1 then u.1.val+1=L ∧ u.2=1 else u.1.val=0 ∧ u.2=0)
def adj {L N : ℕ} : Vertex L N → Vertex L N → Prop
  | Sum.inl u,Sum.inl v => blockAdj u v
  | Sum.inl u,Sum.inr v => attach u v
  | Sum.inr u,Sum.inl v => attach v u
  | Sum.inr u,Sum.inr v => u.1=v.1 ∧ treeAdj u.2 v.2

/-- Actual simple graph with a finite diamond chain and two heap-indexed
binary trees with the leaves of each connected in cyclic index order. -/
def graph (L N : ℕ) (hN : 3≤N) : SimpleGraph (Vertex L N) where
  Adj := adj
  symm := by
    intro u v h
    cases u <;> cases v <;> simp only [adj,blockAdj,treeAdj] at *
    · tauto
    · exact h
    · exact h
    · tauto
  loopless := by
    constructor
    intro u h
    cases u with
    | inl p=>simp [adj,blockAdj] at h
    | inr p=>simp only [adj,treeAdj,true_and] at h; omega

def neighbors {L N : ℕ} (hN : 3≤N) (u : Vertex L N) : Finset (Vertex L N) := by
  classical exact univ.filter ((graph L N hN).Adj u)
@[simp] theorem neighbors_mem {L N : ℕ} (hN : 3≤N) (u v : Vertex L N) :
    v∈neighbors hN u ↔ adj u v := by simp [neighbors,graph]

def first {L : ℕ} (hL : 0<L) : Fin L := ⟨0,hL⟩
def last {L : ℕ} (hL : 0<L) : Fin L := ⟨L-1,by omega⟩
def root {N : ℕ} (hN : 3≤N) : Tree N := ⟨0,by omega⟩
def prevPort {L N : ℕ} (hN : 3≤N) (i : Fin L) : Vertex L N :=
  if h : i.val=0 then tree false (root hN) else block ⟨i.val-1,by omega⟩ 1
def nextPort {L N : ℕ} (hN : 3≤N) (i : Fin L) : Vertex L N :=
  if h : i.val+1=L then tree true (root hN) else block ⟨i.val+1,by omega⟩ 0

theorem port0_neighbors {L N : ℕ} (hN : 3≤N) (i : Fin L) (v : Vertex L N) :
    adj (block i 0) v ↔ v=block i 2 ∨ v=block i 3 ∨ v=prevPort hN i := by
  rcases v with p|p
  · rcases p with ⟨j,a⟩
    fin_cases a <;> simp [adj,block,blockAdj,prevPort,tree] <;>
      split <;> simp_all [Fin.ext_iff] <;> omega
  · rcases p with ⟨side,v⟩
    cases side <;> simp [adj,block,attach,prevPort,tree,root] <;>
      split <;> simp_all [Fin.ext_iff] <;> omega

theorem port1_neighbors {L N : ℕ} (hN : 3≤N) (i : Fin L) (v : Vertex L N) :
    adj (block i 1) v ↔ v=block i 2 ∨ v=block i 3 ∨ v=nextPort hN i := by
  rcases v with p|p
  · rcases p with ⟨j,a⟩
    fin_cases a <;> simp [adj,block,blockAdj,nextPort,tree] <;>
      split <;> simp_all [Fin.ext_iff] <;> omega
  · rcases p with ⟨side,v⟩
    cases side <;> simp [adj,block,attach,nextPort,tree,root] <;>
      split <;> simp_all [Fin.ext_iff] <;> omega

theorem inner2_neighbors {L N : ℕ} (i : Fin L) (v : Vertex L N) :
    adj (block i 2) v ↔ v=block i 0 ∨ v=block i 1 ∨ v=block i 3 := by
  rcases v with p|p
  · rcases p with ⟨j,a⟩
    fin_cases a <;> simp [adj,block,blockAdj,eq_comm]
  · rcases p with ⟨side,v⟩
    cases side <;> simp [adj,block,attach]

theorem inner3_neighbors {L N : ℕ} (i : Fin L) (v : Vertex L N) :
    adj (block i 3) v ↔ v=block i 0 ∨ v=block i 1 ∨ v=block i 2 := by
  rcases v with p|p
  · rcases p with ⟨j,a⟩
    fin_cases a <;> simp [adj,block,blockAdj,eq_comm]
  · rcases p with ⟨side,v⟩
    cases side <;> simp [adj,block,attach]

theorem block_degree {L N : ℕ} (hN : 3≤N) (i : Fin L) (a : Fin 4) :
    (neighbors hN (block i a)).card=3 := by
  classical
  fin_cases a
  · change (neighbors hN (block i 0)).card=3
    have he : neighbors hN (block i 0)={block i 2,block i 3,prevPort hN i} := by
      ext v; simp only [neighbors_mem,mem_insert,mem_singleton]; exact port0_neighbors hN i v
    rw [he]
    unfold prevPort
    split <;> simp [block,tree]
  · change (neighbors hN (block i 1)).card=3
    have he : neighbors hN (block i 1)={block i 2,block i 3,nextPort hN i} := by
      ext v; simp only [neighbors_mem,mem_insert,mem_singleton]; exact port1_neighbors hN i v
    rw [he]
    unfold nextPort
    split <;> simp [block,tree]
  · change (neighbors hN (block i 2)).card=3
    have he : neighbors hN (block i 2)={block i 0,block i 1,block i 3} := by
      ext v; simp [inner2_neighbors]
    rw [he]; simp [block]
  · change (neighbors hN (block i 3)).card=3
    have he : neighbors hN (block i 3)={block i 0,block i 1,block i 2} := by
      ext v; simp [inner3_neighbors]
    rw [he]; simp [block]


def child1 {N : ℕ} (u : Tree N) (hu : u.val<N-1) : Tree N := ⟨2*u.val+1,by omega⟩
def child2 {N : ℕ} (u : Tree N) (hu : u.val<N-1) : Tree N := ⟨2*u.val+2,by omega⟩
def parent {N : ℕ} (u : Tree N) (hu : 0<u.val) : Tree N := ⟨(u.val-1)/2,by omega⟩
def leafPrev {N : ℕ} (u : Tree N) (hN : 3≤N) (hu : N-1≤u.val) : Tree N :=
  if h : u.val=N-1 then ⟨2*N-2,by omega⟩ else ⟨u.val-1,by omega⟩
def leafNext {N : ℕ} (u : Tree N) (hN : 3≤N) (hu : N-1≤u.val) : Tree N :=
  if h : u.val=2*N-2 then ⟨N-1,by omega⟩ else ⟨u.val+1,by omega⟩
def endPort {L N : ℕ} (hL : 0<L) (side : Bool) : Vertex L N :=
  if side then block (last hL) 1 else block (first hL) 0

theorem tree_root_neighbors {L N : ℕ} (hL : 0<L) (hN : 3≤N) (side : Bool) (v : Vertex L N) :
    adj (tree side (root hN)) v ↔
      v=tree side (child1 (root hN) (by simp [root]; omega)) ∨
      v=tree side (child2 (root hN) (by simp [root]; omega)) ∨
      v=endPort hL side := by
  rcases v with p|p
  · rcases p with ⟨i,a⟩
    cases side <;> simp [adj,tree,attach,endPort,block,root,last,first,Fin.ext_iff,-Fin.val_eq_zero_iff] <;> omega
  · rcases p with ⟨s,v⟩
    cases side <;> cases s <;> simp [adj,tree,treeAdj,root,child1,child2,endPort,block,Fin.ext_iff,-Fin.val_eq_zero_iff] <;> omega

theorem tree_internal_neighbors {L N : ℕ} (hN : 3≤N) (side : Bool) (u : Tree N)
    (hu0 : 0<u.val) (hu : u.val<N-1) (v : Vertex L N) :
    adj (tree side u) v ↔ v=tree side (parent u hu0) ∨
      v=tree side (child1 u hu) ∨ v=tree side (child2 u hu) := by
  rcases v with p|p
  · simp [adj,tree,attach,show u.val≠0 by omega]
  · rcases p with ⟨s,v⟩
    simp [adj,tree,treeAdj,parent,child1,child2,Fin.ext_iff]
    cases side <;> cases s <;> simp_all <;> omega

theorem tree_leaf_neighbors {L N : ℕ} (hN : 3≤N) (side : Bool) (u : Tree N)
    (hu : N-1≤u.val) (v : Vertex L N) :
    adj (tree side u) v ↔ v=tree side (parent u (by omega)) ∨
      v=tree side (leafPrev u hN hu) ∨ v=tree side (leafNext u hN hu) := by
  rcases v with p|p
  · simp [adj,tree,attach,show u.val≠0 by omega]
  · rcases p with ⟨s,v⟩
    cases side <;> cases s <;>
      simp [adj,tree,treeAdj,parent,leafPrev,leafNext,Fin.ext_iff] <;>
      split <;> split <;> simp_all <;> omega

theorem three_card {α : Type*} [DecidableEq α] (a b c : α) (hab : a≠b) (hac : a≠c) (hbc : b≠c) :
    ({a,b,c} : Finset α).card=3 := by simp [hab,hac,hbc]
theorem tree_degree {L N : ℕ} (hL : 0<L) (hN : 3≤N) (side : Bool) (u : Tree N) :
    (neighbors hN (tree (L:=L) side u)).card=3 := by
  classical
  by_cases hu0 : u.val=0
  · have he : u=root hN := Fin.ext hu0
    subst u
    have he : neighbors hN (tree (L:=L) side (root hN))=
        {tree side (child1 (root hN) (by simp [root]; omega)),
         tree side (child2 (root hN) (by simp [root]; omega)),endPort hL side} := by
      ext v
      simp only [neighbors_mem,mem_insert,mem_singleton]
      exact tree_root_neighbors hL hN side v
    rw [he]
    cases side <;> simp [tree,root,child1,child2,endPort,block]
  · by_cases hu : u.val<N-1
    · have he : neighbors hN (tree (L:=L) side u)=
        {tree side (parent u (by omega)),tree side (child1 u hu),tree side (child2 u hu)} := by
        ext v
        simp only [neighbors_mem,mem_insert,mem_singleton]
        exact tree_internal_neighbors hN side u (by omega) hu v
      rw [he]
      simp [tree,parent,child1,child2,Fin.ext_iff]
      have h1 : (u.val-1)/2≠2*u.val+1 := by omega
      have h2 : (u.val-1)/2≠2*u.val+2 := by omega
      simp [h1,h2]
    · have hu' : N-1≤u.val := by omega
      have he : neighbors hN (tree (L:=L) side u)=
        {tree side (parent u (by omega)),tree side (leafPrev u hN hu'),tree side (leafNext u hN hu')} := by
        ext v
        simp only [neighbors_mem,mem_insert,mem_singleton]
        exact tree_leaf_neighbors hN side u hu' v
      rw [he]
      unfold leafPrev leafNext
      split <;> split
      all_goals
        apply three_card <;> simp [tree,parent,Fin.ext_iff] <;> omega

theorem all_degree_three {L N : ℕ} (hL : 0<L) (hN : 3≤N) (v : Vertex L N) :
    (neighbors hN v).card=3 := by
  rcases v with ⟨i,a⟩|⟨s,u⟩
  · exact block_degree hN i a
  · exact tree_degree hL hN s u

theorem vertex_count (L N : ℕ) : Fintype.card (Vertex L N)=4*L+2*(2*N-1) := by
  simp [Vertex,Block,Tree,Fintype.card_sum,Fintype.card_prod,Nat.mul_comm]

theorem tree_reaches_root {L N : ℕ} (hN : 3≤N) (side : Bool) (u : Tree N) :
    (graph L N hN).Reachable (tree side u) (tree side (root hN)) := by
  by_cases hu : u.val=0
  · have he : u=root hN := Fin.ext hu
    subst u
    exact SimpleGraph.Reachable.rfl
  · let v := parent u (by omega)
    have he : (graph L N hN).Adj (tree side u) (tree side v) := by
      change adj (tree (L:=L) side u) (tree side v)
      simp [adj,tree,treeAdj,v,parent]
      omega
    exact he.reachable.trans (tree_reaches_root (L:=L) hN side v)
termination_by u.val
decreasing_by simp_wf; change (u.val-1)/2<u.val; omega

theorem block_internal_reaches {L N : ℕ} (hN : 3≤N) (i : Fin L) (a : Fin 4) :
    (graph L N hN).Reachable (block i a) (block i 0) := by
  fin_cases a
  · exact SimpleGraph.Reachable.rfl
  · have h1 : (graph L N hN).Adj (block i 1) (block i 2) := by simp [graph,adj,block,blockAdj]
    have h2 : (graph L N hN).Adj (block i 2) (block i 0) := by simp [graph,adj,block,blockAdj]
    exact h1.reachable.trans h2.reachable
  · exact (show (graph L N hN).Adj (block i 2) (block i 0) by simp [graph,adj,block,blockAdj]).reachable
  · exact (show (graph L N hN).Adj (block i 3) (block i 0) by simp [graph,adj,block,blockAdj]).reachable

theorem block_chain_reaches_first {L N : ℕ} (hL : 0<L) (hN : 3≤N) (i : Fin L) :
    (graph L N hN).Reachable (block i 0) (block (first hL) 0) := by
  by_cases hi : i.val=0
  · have he : i=first hL := Fin.ext hi
    subst i; exact SimpleGraph.Reachable.rfl
  · let j : Fin L := ⟨i.val-1,by omega⟩
    have h1 : (graph L N hN).Adj (block i 0) (block j 1) := by
      simp [graph,adj,blockAdj,block,j]
      omega
    exact h1.reachable.trans ((block_internal_reaches hN j 1).trans (block_chain_reaches_first hL hN j))
termination_by i.val
decreasing_by simp_wf; omega

theorem root_reaches_end {L N : ℕ} (hL : 0<L) (hN : 3≤N) (s : Bool) :
    (graph L N hN).Adj (tree s (root hN)) (endPort hL s) := by
  cases s <;> simp [graph,adj,tree,block,attach,endPort,root,last,first] <;> omega

theorem graph_connected {L N : ℕ} (hL : 0<L) (hN : 3≤N) : (graph L N hN).Connected := by
  have hr : ∀ v : Vertex L N,(graph L N hN).Reachable v (block (first hL) 0) := by
    rintro (⟨i,a⟩|⟨s,u⟩)
    · exact (block_internal_reaches hN i a).trans (block_chain_reaches_first hL hN i)
    · have he := (tree_reaches_root hN s u).trans (root_reaches_end hL hN s).reachable
      cases s
      · simpa [endPort] using he
      · exact he.trans ((block_internal_reaches hN (last hL) 1).trans (block_chain_reaches_first hL hN (last hL)))
  letI : Nonempty (Vertex L N) := ⟨block (first hL) 0⟩
  constructor
  intro u v
  exact (hr u).trans (hr v).symm

theorem actual_cubic_family (L D : ℕ) (hL : 0<L) (hD : 2≤D) :
    ∃ h : 3≤2^D, (graph L (2^D) h).Connected ∧
      (∀ v : Vertex L (2^D),(neighbors h v).card=3) ∧
      Fintype.card (Vertex L (2^D))=4*L+2*(2^(D+1)-1) := by
  have h : 3≤2^D := by
    have hh : 2^2≤2^D := Nat.pow_le_pow_right (by omega) hD
    omega
  exact ⟨h,graph_connected hL h,all_degree_three hL h,by rw [vertex_count,pow_succ]; omega⟩

def trial {L N : ℕ} (f : ℕ→ℝ) : Vertex L N → ℝ
  | Sum.inl (i,_)=>f (i.val+1)
  | Sum.inr _=>0
def neighborSum {L N : ℕ} (hN : 3≤N) (f : ℕ→ℝ) (u : Vertex L N) : ℝ :=
  ∑ v∈neighbors hN u,trial f v

theorem sum_port0 {L N : ℕ} (hN : 3≤N) (f : ℕ→ℝ) (hf : f 0=0) (i : Fin L) :
    neighborSum hN f (block i 0)=2*f (i.val+1)+f i.val := by
  classical
  have he : neighbors hN (block i 0)={block i 2,block i 3,prevPort hN i} := by
    ext v
    simp only [neighbors_mem,mem_insert,mem_singleton]
    exact port0_neighbors hN i v
  unfold neighborSum
  rw [he]
  unfold prevPort
  split
  · rename_i h
    simp [block,tree,trial,h,hf]
    ring
  · rename_i h
    have hi : i.val-1+1=i.val := by omega
    simp [block,tree,trial,hi]
    ring

theorem sum_port1 {L N : ℕ} (hN : 3≤N) (f : ℕ→ℝ) (hf : f (L+1)=0) (i : Fin L) :
    neighborSum hN f (block i 1)=2*f (i.val+1)+f (i.val+2) := by
  classical
  have he : neighbors hN (block i 1)={block i 2,block i 3,nextPort hN i} := by
    ext v
    simp only [neighbors_mem,mem_insert,mem_singleton]
    exact port1_neighbors hN i v
  unfold neighborSum
  rw [he]
  unfold nextPort
  split
  · rename_i h
    have hi : i.val+2=L+1 := by omega
    simp [block,tree,trial,hi,hf]
    ring
  · simp [block,tree,trial,Nat.add_assoc]
    ring
theorem sum_inner2 {L N : ℕ} (hN : 3≤N) (f : ℕ→ℝ) (i : Fin L) :
    neighborSum hN f (block i 2)=3*f (i.val+1) := by
  classical
  have he : neighbors hN (block i 2)={block i 0,block i 1,block i 3} := by ext v; simp [inner2_neighbors]
  unfold neighborSum
  rw [he]
  simp [block,trial]
  ring
theorem sum_inner3 {L N : ℕ} (hN : 3≤N) (f : ℕ→ℝ) (i : Fin L) :
    neighborSum hN f (block i 3)=3*f (i.val+1) := by
  classical
  have he : neighbors hN (block i 3)={block i 0,block i 1,block i 2} := by ext v; simp [inner3_neighbors]
  unfold neighborSum
  rw [he]
  simp [block,trial]
  ring

def normSq {L N : ℕ} (f : ℕ→ℝ) : ℝ := ∑ v : Vertex L N,trial f v^2
def adjQuadratic {L N : ℕ} (hN : 3≤N) (f : ℕ→ℝ) : ℝ :=
  ∑ v : Vertex L N,trial f v*neighborSum hN f v
def killedEnergy {L N : ℕ} (hN : 3≤N) (f : ℕ→ℝ) : ℝ :=
  normSq (L:=L) (N:=N) f-adjQuadratic (L:=L) hN f/3

theorem normSq_exact {L N : ℕ} (f : ℕ→ℝ) :
    normSq (L:=L) (N:=N) f=4*(∑ i : Fin L,f (i.val+1)^2) := by
  classical
  unfold normSq Vertex
  rw [Fintype.sum_sum_type,Fintype.sum_prod_type]
  simp only [trial,zero_pow (by decide : (2:ℕ)≠0),Finset.sum_const_zero,add_zero]
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i hi
  simp

theorem adjQuadratic_exact {L N : ℕ} (hN : 3≤N) (f : ℕ→ℝ) (h0 : f 0=0) (hL : f (L+1)=0) :
    adjQuadratic (L:=L) hN f=
      ∑ i : Fin L, f (i.val+1)*(10*f (i.val+1)+f i.val+f (i.val+2)) := by
  classical
  unfold adjQuadratic Vertex
  rw [Fintype.sum_sum_type,Fintype.sum_prod_type]
  simp only [trial,zero_mul,Finset.sum_const_zero,add_zero]
  apply Finset.sum_congr rfl
  intro i hi
  simp only [Fin.sum_univ_succ,Fin.sum_univ_zero,add_zero]
  change f (i.val+1)*neighborSum hN f (block i 0)+
    (f (i.val+1)*neighborSum hN f (block i 1)+
      (f (i.val+1)*neighborSum hN f (block i 2)+f (i.val+1)*neighborSum hN f (block i 3)))=_
  rw [sum_port0 hN f h0,sum_port1 hN f hL,sum_inner2,sum_inner3]
  ring

/-- Actual killed normalized adjacency Rayleigh deficit for any block
trial with a one-dimensional recurrence. -/
theorem energy_from_recurrence {L N : ℕ} (hN : 3≤N) (f : ℕ→ℝ) (c : ℝ)
    (h0 : f 0=0) (hL : f (L+1)=0)
    (hrec : ∀ i : Fin L,f i.val+f (i.val+2)=2*c*f (i.val+1)) :
    killedEnergy (L:=L) hN f=(1-c)/6*normSq (L:=L) (N:=N) f := by
  unfold killedEnergy
  rw [normSq_exact,adjQuadratic_exact hN f h0 hL]
  have he : (∑ i : Fin L,f (i.val+1)*(10*f (i.val+1)+f i.val+f (i.val+2)))=
     (10+2*c)*(∑ i : Fin L,f (i.val+1)^2) := by
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i hi
    rw [add_assoc,hrec i]
    ring
  rw [he]
  ring

def θ (L : ℕ) : ℝ := Real.pi/(L+1:ℝ)
def sine (L j : ℕ) : ℝ := Real.sin ((j:ℝ)*θ L)
theorem sine_endpoints (L : ℕ) : sine L 0=0 ∧ sine L (L+1)=0 := by
  constructor
  · simp [sine]
  · unfold sine θ
    have h : ((L+1:ℕ):ℝ)*(Real.pi/(L+1:ℝ))=Real.pi := by push_cast; field_simp
    rw [h,Real.sin_pi]
theorem sine_recurrence (L j : ℕ) :
    sine L j+sine L (j+2)=2*Real.cos (θ L)*sine L (j+1) := by
  unfold sine
  have h1 : (j:ℝ)*θ L=((j+1:ℕ):ℝ)*θ L-θ L := by push_cast; ring
  have h2 : ((j+2:ℕ):ℝ)*θ L=((j+1:ℕ):ℝ)*θ L+θ L := by push_cast; ring
  rw [h1,h2,Real.sin_sub,Real.sin_add]
  ring
theorem sine_norm_positive {L N : ℕ} (hL : 0<L) : 0<normSq (L:=L) (N:=N) (sine L) := by
  rw [normSq_exact]
  have ht : 0<θ L := by unfold θ; positivity
  have ht' : θ L<Real.pi := by
    unfold θ
    apply (div_lt_iff₀ (by positivity)).2
    have h : (0:ℝ)<L := Nat.cast_pos.mpr hL
    nlinarith [mul_pos Real.pi_pos h]
  have hs : 0<sine L 1 := by simpa [sine] using Real.sin_pos_of_pos_of_lt_pi ht ht'
  have hsum : 0<∑ i : Fin L,sine L (i.val+1)^2 := by
    have h := Finset.single_le_sum (f:=fun i : Fin L=>sine L (i.val+1)^2)
      (fun i _=>sq_nonneg _) (Finset.mem_univ (first hL))
    have hh : 0<sine L ((first hL).val+1)^2 := by simpa [first] using sq_pos_of_pos hs
    exact hh.trans_le h
  exact mul_pos (by norm_num) hsum

/-- Actual finite graph normalized killed Rayleigh lower bound from the
source sine trial, with exact coefficient 1/6. -/
theorem sine_rayleigh_bound {L N : ℕ} (hL : 0<L) (hN : 3≤N) :
    1-Real.pi^2/(12*(L+1:ℝ)^2)≤
      adjQuadratic (L:=L) hN (sine L)/(3*normSq (L:=L) (N:=N) (sine L)) := by
  have hnorm := sine_norm_positive (N:=N) hL
  obtain ⟨h0,hend⟩ := sine_endpoints L
  have he := energy_from_recurrence hN (sine L) (Real.cos (θ L)) h0 hend (fun i=>sine_recurrence L i.val)
  unfold killedEnergy at he
  have hcos := Real.one_sub_sq_div_two_le_cos (x:=θ L)
  have hh : (θ L)^2/12=Real.pi^2/(12*(L+1:ℝ)^2) := by unfold θ; field_simp
  rw [←hh]
  apply (le_div_iff₀ (by positivity)).2
  have hmul := mul_le_mul_of_nonneg_right hcos hnorm.le
  nlinarith


def indicatorTrial (L j : ℕ) : ℝ := if j=0 ∨ L<j then 0 else 1
theorem indicator_middle (L : ℕ) (i : Fin L) : indicatorTrial L (i.val+1)=1 := by
  unfold indicatorTrial
  have h : ¬(i.val+1=0 ∨ L < i.val+1) := by omega
  rw [if_neg h]
theorem indicator_left {L : ℕ} (hL : 0<L) (i : Fin L) :
    indicatorTrial L i.val=1-(if i=first hL then 1 else 0) := by
  unfold indicatorTrial
  by_cases hi : i=first hL
  · subst i; simp [first]
  · have h : i.val≠0 := fun h=>hi (Fin.ext h)
    simp [hi,h,show ¬ (L < i.val) by omega]
theorem indicator_right {L : ℕ} (hL : 0<L) (i : Fin L) :
    indicatorTrial L (i.val+2)=1-(if i=last hL then 1 else 0) := by
  unfold indicatorTrial
  by_cases hi : i=last hL
  · subst i
    rw [if_pos (Or.inr (show L<(last hL).val+2 by simp [last]; omega))]
    simp
  · have hh : i.val≠L-1 := fun h=>hi (Fin.ext h)
    simp [hi,show ¬ (L < i.val+2) by omega]
theorem indicator_rayleigh {L N : ℕ} (hL : 0<L) (hN : 3≤N) :
    adjQuadratic (L:=L) hN (indicatorTrial L)/(3*normSq (L:=L) (N:=N) (indicatorTrial L))=
      1-2/(12*(L:ℝ)) := by
  classical
  have h0 : indicatorTrial L 0=0 := by simp [indicatorTrial]
  have hend : indicatorTrial L (L+1)=0 := by simp [indicatorTrial]
  rw [normSq_exact,adjQuadratic_exact hN _ h0 hend]
  simp only [indicator_middle,one_pow,mul_one,one_mul]
  simp_rw [indicator_left hL,indicator_right hL]
  have he : (∑ i : Fin L,((10:ℝ)+(1-(if i=first hL then 1 else 0))+(1-(if i=last hL then 1 else 0))))=12*(L:ℝ)-2 := by
    rw [Finset.sum_add_distrib,Finset.sum_add_distrib,Finset.sum_sub_distrib,Finset.sum_sub_distrib]
    simp
    ring
  rw [he]
  simp
  have hLp : (L:ℝ)≠0 := by positivity
  field_simp
  ring
#print axioms neighbors_mem
#print axioms port0_neighbors
#print axioms port1_neighbors
#print axioms inner2_neighbors
#print axioms inner3_neighbors
#print axioms block_degree
#print axioms tree_root_neighbors
#print axioms tree_internal_neighbors
#print axioms tree_leaf_neighbors
#print axioms three_card
#print axioms tree_degree
#print axioms all_degree_three
#print axioms vertex_count
#print axioms tree_reaches_root
#print axioms block_internal_reaches
#print axioms block_chain_reaches_first
#print axioms root_reaches_end
#print axioms graph_connected
#print axioms actual_cubic_family
#print axioms sum_port0
#print axioms sum_port1
#print axioms sum_inner2
#print axioms sum_inner3
#print axioms normSq_exact
#print axioms adjQuadratic_exact
#print axioms energy_from_recurrence
#print axioms sine_endpoints
#print axioms sine_recurrence
#print axioms sine_norm_positive
#print axioms sine_rayleigh_bound
#print axioms indicator_middle
#print axioms indicator_left
#print axioms indicator_right
#print axioms indicator_rayleigh
end CubicBridge




