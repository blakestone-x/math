import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Union
import Mathlib.Data.Fintype.Basic
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fin.VecNotation
import Mathlib.Combinatorics.SimpleGraph.Basic
import Mathlib.Tactic

open Finset
namespace SierpinskiIsolation

-- Actual source row/cross graph on encoded pair 6*a+b, not an arbitrary
-- numerical incidence surrogate.
def baseAdj (u v : Fin 6) : Prop :=
  ((u.val,v.val) ∈ ([(0,2),(0,3),(0,5),(1,4),(2,4),(3,5)] : List (ℕ×ℕ))) ∨
  ((v.val,u.val) ∈ ([(0,2),(0,3),(0,5),(1,4),(2,4),(3,5)] : List (ℕ×ℕ)))

instance (u v : Fin 6) : Decidable (baseAdj u v) := by unfold baseAdj; infer_instance

def row (u : Fin 36) : Fin 6 := ⟨u.val/6,by omega⟩

def col (u : Fin 36) : Fin 6 := ⟨u.val%6,by omega⟩

def adj (u v : Fin 36) : Prop :=
  (row u=row v ∧ baseAdj (col u) (col v)) ∨
  (row u=col v ∧ col u=row v ∧ baseAdj (row u) (col u))

instance (u v : Fin 36) : Decidable (adj u v) := by unfold adj; infer_instance

theorem base_sym : Symmetric baseAdj := by
  intro u v h
  exact h.symm

theorem base_irrefl : ∀ u, ¬baseAdj u u := by decide

theorem adj_sym : Symmetric adj := by
  intro u v h
  rcases h with h|h
  · exact Or.inl ⟨h.1.symm,base_sym h.2⟩
  · exact Or.inr ⟨h.2.1.symm,h.1.symm,by rw [←h.1,←h.2.1]; exact base_sym h.2.2⟩

theorem adj_irrefl : ∀ u, ¬adj u u := by
  intro u h
  rcases h with h|h
  · exact base_irrefl _ h.2
  · exact base_irrefl _ (h.1 ▸ h.2.2)

def H : SimpleGraph (Fin 6) := ⟨baseAdj,base_sym,⟨base_irrefl⟩⟩

def S : SimpleGraph (Fin 36) := ⟨adj,adj_sym,⟨adj_irrefl⟩⟩

def encode (u v : Fin 6) : Fin 36 := ⟨6*u.val+v.val,by omega⟩

theorem encode_row (u v : Fin 6) : row (encode u v)=u := by
  apply Fin.ext
  simp [row,encode]
  omega

theorem encode_col (u v : Fin 6) : col (encode u v)=v := by
  apply Fin.ext
  simp [col,encode]

theorem row_col_encode (u : Fin 36) : encode (row u) (col u)=u := by
  apply Fin.ext
  simp [encode,row,col]
  omega

theorem exact_sierpinski_adjacency (a b c d : Fin 6) :
    S.Adj (encode a b) (encode c d) ↔
      (a=c ∧ H.Adj b d) ∨ (a=d ∧ b=c ∧ H.Adj a b) := by
  change adj (encode a b) (encode c d) ↔ _
  simp [adj,encode_row,encode_col,H]

def closed {V : Type*} (A : V→V→Prop) (u v : V) : Prop := u=v ∨ A u v

instance {V : Type*} [DecidableEq V] (A : V→V→Prop) [DecidableRel A]
    (u v : V) : Decidable (closed A u v) := inferInstanceAs (Decidable (u=v ∨ A u v))

def isolated {V : Type*} [DecidableEq V] (A : V→V→Prop) (F D : Finset V) : Prop :=
  ∀ u v,A u v→
    (u∈F ∨ (∃ d∈D,closed A u d)) ∨ (v∈F ∨ (∃ d∈D,closed A v d))

instance {V : Type*} [Fintype V] [DecidableEq V] (A : V→V→Prop)
    [DecidableRel A] (F D : Finset V) : Decidable (isolated A F D) := by
  unfold isolated closed
  infer_instance

def extreme : Finset (Fin 36) := univ.filter (fun u=>row u=col u)

def columnZero : Finset (Fin 36) := univ.filter (fun u=>col u=0)

def robustLFree : Finset (Fin 36) := extreme∪columnZero

def mandatory {V : Type*} [Fintype V] [DecidableEq V] (A : V→V→Prop)
    [DecidableRel A] (u v : V) : Finset V :=
  univ.filter (fun x=>closed A u x ∨ closed A v x)

theorem mandatory_hit {V : Type*} [Fintype V] [DecidableEq V] (A : V→V→Prop)
    [DecidableRel A] (F D : Finset V) (u v : V)
    (h : isolated A F D) (he : A u v) (hu : u∉F) (hv : v∉F) :
    ∃ d∈D, d∈mandatory A u v := by
  rcases h u v he with (hf|⟨d,hd,hh⟩)|(hf|⟨d,hd,hh⟩)
  · contradiction
  · exact ⟨d,hd,by simp [mandatory,hh]⟩
  · contradiction
  · exact ⟨d,hd,by simp [mandatory,hh]⟩

def packingL : Fin 9→(Fin 36 × Fin 36) :=
  ![(1,4),(3,5),(9,11),(13,16),(15,17),(19,22),(27,29),(31,34),(10,25)]

def packingR : Fin 9→(Fin 36 × Fin 36) :=
  ![(1,4),(3,5),(7,10),(9,11),(13,16),(15,17),(19,22),(27,29),(31,34)]

def clause (P : Fin 9→(Fin 36 × Fin 36)) (i : Fin 9) : Finset (Fin 36) :=
  mandatory adj (P i).1 (P i).2

def clausesUnion (P : Fin 9→(Fin 36 × Fin 36)) : Finset (Fin 36) :=
  univ.biUnion (clause P)

theorem L_edges : ∀ i, adj (packingL i).1 (packingL i).2 ∧
    (packingL i).1∉robustLFree ∧ (packingL i).2∉robustLFree := by decide

theorem R_edges : ∀ i, adj (packingR i).1 (packingR i).2 ∧
    (packingR i).1∉columnZero ∧ (packingR i).2∉columnZero := by decide

set_option maxHeartbeats 3000000 in
set_option maxRecDepth 10000 in
theorem L_disjoint : ∀ i j, i≠j → Disjoint (clause packingL i) (clause packingL j) := by decide

set_option maxHeartbeats 3000000 in
set_option maxRecDepth 10000 in
theorem R_disjoint : ∀ i j, i≠j → Disjoint (clause packingR i) (clause packingR j) := by decide

-- True cardinality lower bound for all selections, no exhaustive set search.
theorem packing_injection {V : Type*} [DecidableEq V] {k : ℕ}
    (C : Fin k→Finset V) (D : Finset V)
    (hdis : ∀ i j,i≠j→Disjoint (C i) (C j))
    (hh : ∀ i,∃ d∈D,d∈C i) :
    ∃ f : Fin k→V, Function.Injective f ∧ ∀ i,f i∈D ∧ f i∈C i := by
  classical
  choose f hD hC using hh
  refine ⟨f,?_,fun i=>⟨hD i,hC i⟩⟩
  intro i j he
  by_contra hne
  have hh := Finset.disjoint_left.mp (hdis i j hne) (hC i)
  exact hh (he ▸ hC j)

theorem packing_card {V : Type*} [DecidableEq V] {k : ℕ}
    (C : Fin k→Finset V) (D : Finset V)
    (hdis : ∀ i j,i≠j→Disjoint (C i) (C j))
    (hh : ∀ i,∃ d∈D,d∈C i) : k≤D.card := by
  obtain ⟨f,hf,hmem⟩ := packing_injection C D hdis hh
  have hs : univ.image f⊆D := by
    intro x hx
    obtain ⟨i,_,hi⟩ := mem_image.mp hx
    exact hi ▸ (hmem i).1
  have he : (univ.image f).card=k := by rw [card_image_of_injective _ hf]; simp
  rw [←he]
  exact card_le_card hs

theorem robust_L_lower (D : Finset (Fin 36)) (h : isolated adj robustLFree D) :
    9≤D.card := by
  apply packing_card (clause packingL) D L_disjoint
  intro i
  exact mandatory_hit adj robustLFree D _ _ h (L_edges i).1 (L_edges i).2.1 (L_edges i).2.2

theorem R_extra_edges : adj 21 23 ∧ adj 33 35 ∧
    (21:Fin 36)∉columnZero ∧ (23:Fin 36)∉columnZero ∧
    (33:Fin 36)∉columnZero ∧ (35:Fin 36)∉columnZero := by decide

set_option maxHeartbeats 1000000 in
set_option maxRecDepth 10000 in
theorem R_extra_intersections :
    mandatory adj 21 23 ∩ clausesUnion packingR = {18} ∧
    mandatory adj 33 35 ∩ clausesUnion packingR = {30} := by decide

theorem R_forced_same_clause : (18:Fin 36)∈clause packingR 1 ∧
    (30:Fin 36)∈clause packingR 1 := by decide

theorem robust_R_lower (D : Finset (Fin 36)) (h : isolated adj columnZero D) :
    10≤D.card := by
  classical
  have hh : ∀ i,∃ d∈D,d∈clause packingR i := fun i=>
    mandatory_hit adj columnZero D _ _ h (R_edges i).1 (R_edges i).2.1 (R_edges i).2.2
  have h9 := packing_card (clause packingR) D R_disjoint hh
  by_contra! hlt
  have hcard : D.card=9 := by omega
  obtain ⟨f,hf,hmem⟩ := packing_injection (clause packingR) D R_disjoint hh
  have hs : univ.image f⊆D := by
    intro x hx
    obtain ⟨i,_,hi⟩ := mem_image.mp hx
    exact hi ▸ (hmem i).1
  have he : (univ.image f).card=9 := by rw [card_image_of_injective _ hf]; simp
  have hEq : univ.image f=D := eq_of_subset_of_card_le hs (by rw [he,hcard])
  have hU : D⊆clausesUnion packingR := by
    rw [←hEq]
    intro x hx
    obtain ⟨i,_,hi⟩ := mem_image.mp hx
    exact mem_biUnion.mpr ⟨i,mem_univ _,hi ▸ (hmem i).2⟩
  obtain ⟨x,hx,hxC⟩ := mandatory_hit adj columnZero D 21 23 h R_extra_edges.1
    R_extra_edges.2.2.1 R_extra_edges.2.2.2.1
  obtain ⟨y,hy,hyC⟩ := mandatory_hit adj columnZero D 33 35 h R_extra_edges.2.1
    R_extra_edges.2.2.2.2.1 R_extra_edges.2.2.2.2.2
  have hx' : x=(18:Fin 36) := by
    have h' : x∈mandatory adj 21 23∩clausesUnion packingR := mem_inter.mpr ⟨hxC,hU hx⟩
    rw [R_extra_intersections.1,mem_singleton] at h'
    exact h'
  have hy' : y=(30:Fin 36) := by
    have h' : y∈mandatory adj 33 35∩clausesUnion packingR := mem_inter.mpr ⟨hyC,hU hy⟩
    rw [R_extra_intersections.2,mem_singleton] at h'
    exact h'
  have hxD : (18:Fin 36)∈univ.image f := by rw [hEq,←hx']; exact hx
  have hyD : (30:Fin 36)∈univ.image f := by rw [hEq,←hy']; exact hy
  obtain ⟨i,_,hi⟩ := mem_image.mp hxD
  obtain ⟨j,_,hj⟩ := mem_image.mp hyD
  have hi' : i=1 := by
    by_contra hn
    exact Finset.disjoint_left.mp (R_disjoint i 1 hn) (hmem i).2 (hi ▸ R_forced_same_clause.1)
  have hj' : j=1 := by
    by_contra hn
    exact Finset.disjoint_left.mp (R_disjoint j 1 hn) (hmem j).2 (hj ▸ R_forced_same_clause.2)
  rw [hi'] at hi
  rw [hj'] at hj
  exact (by decide : (18:Fin 36)≠30) (hi.symm.trans hj)

def witnessL : Finset (Fin 36) := {2,6,7,12,18,19,24,26,32}

def witnessR : Finset (Fin 36) := {2,6,8,12,18,19,24,26,30,31}

def xiFeasible (D : Finset (Fin 36)) : Prop :=
  isolated adj ∅ D ∧
    ∀ a b : Fin 6,baseAdj a b→
      (∃ d∈D,closed adj (encode a a) d) ∨
      (∃ d∈D,closed adj (encode b b) d)

instance (D : Finset (Fin 36)) : Decidable (xiFeasible D) := by
  unfold xiFeasible closed
  infer_instance

set_option maxHeartbeats 3000000 in
set_option maxRecDepth 10000 in
theorem witness_L_ok : witnessL.card=9 ∧ isolated adj extreme witnessL := by decide

set_option maxHeartbeats 3000000 in
set_option maxRecDepth 10000 in
theorem witness_R_ok : witnessR.card=10 ∧ xiFeasible witnessR := by decide

theorem enlarge_free {V : Type*} [DecidableEq V] (A : V→V→Prop)
    (F F' D : Finset V) (hsub : F⊆F') (h : isolated A F D) : isolated A F' D := by
  intro u v he
  rcases h u v he with (hf|hd)|(hf|hd)
  · exact Or.inl (Or.inl (hsub hf))
  · exact Or.inl (Or.inr hd)
  · exact Or.inr (Or.inl (hsub hf))
  · exact Or.inr (Or.inr hd)

theorem exact_L : (∀ D,isolated adj extreme D→9≤D.card) ∧
    ∃ D, D.card=9 ∧ isolated adj extreme D := by
  exact ⟨fun D h=>robust_L_lower D (enlarge_free adj extreme robustLFree D
    (by unfold robustLFree; exact subset_union_left) h),⟨witnessL,witness_L_ok⟩⟩

theorem exact_R : (∀ D,xiFeasible D→10≤D.card) ∧
    ∃ D,D.card=10 ∧ xiFeasible D := by
  exact ⟨fun D h=>robust_R_lower D (enlarge_free adj ∅ columnZero D (empty_subset _) h.1),
    ⟨witnessR,witness_R_ok⟩⟩

theorem exact_ordinary : (∀ D,isolated adj ∅ D→10≤D.card) ∧
    ∃ D,D.card=10 ∧ isolated adj ∅ D := by
  exact ⟨fun D h=>robust_R_lower D (enlarge_free adj ∅ columnZero D (empty_subset _) h),
    ⟨witnessR,witness_R_ok.1,witness_R_ok.2.1⟩⟩

def rowPack : Fin 2→Fin 6 × Fin 6 := ![(1,4),(3,5)]

def rowClause (i : Fin 2) : Finset (Fin 6) := mandatory baseAdj (rowPack i).1 (rowPack i).2

theorem row_edges : ∀ i,baseAdj (rowPack i).1 (rowPack i).2 ∧
    (rowPack i).1∉({0}:Finset (Fin 6)) ∧ (rowPack i).2∉({0}:Finset (Fin 6)) := by decide

theorem row_disjoint : ∀ i j,i≠j→Disjoint (rowClause i) (rowClause j) := by decide

theorem row_robust_lower (D : Finset (Fin 6)) (h : isolated baseAdj {0} D) : 2≤D.card := by
  apply packing_card rowClause D row_disjoint
  intro i
  exact mandatory_hit baseAdj {0} D _ _ h (row_edges i).1 (row_edges i).2.1 (row_edges i).2.2

theorem row_witness : ∀ u : Fin 6, ∃ d∈({0,4}:Finset (Fin 6)),closed baseAdj u d := by decide

#print axioms base_sym
#print axioms base_irrefl
#print axioms adj_sym
#print axioms adj_irrefl
#print axioms encode_row
#print axioms encode_col
#print axioms row_col_encode
#print axioms exact_sierpinski_adjacency
#print axioms mandatory_hit
#print axioms L_edges
#print axioms R_edges
#print axioms L_disjoint
#print axioms R_disjoint
#print axioms packing_injection
#print axioms packing_card
#print axioms robust_L_lower
#print axioms R_extra_edges
#print axioms R_extra_intersections
#print axioms R_forced_same_clause
#print axioms robust_R_lower
#print axioms witness_L_ok
#print axioms witness_R_ok
#print axioms enlarge_free
#print axioms exact_L
#print axioms exact_R
#print axioms exact_ordinary
#print axioms row_edges
#print axioms row_disjoint
#print axioms row_robust_lower
#print axioms row_witness

end SierpinskiIsolation
