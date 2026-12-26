import Mathlib

namespace LianXue
set_option maxHeartbeats 5000000
set_option maxRecDepth 100000

abbrev Triple := Nat × Nat × Nat
def degree (k : Triple) : Nat := k.1+k.2.1+k.2.2
def residue (k : Triple) : Nat := (106*k.1+147*k.2.1+169*k.2.2)%198
def triples : List Triple := (List.range 15).flatMap fun x =>
  (List.range (15-x)).flatMap fun y =>
    (List.range (15-x-y)).map fun z => (x,y,z)

theorem triples_complete (k : Triple) (hk : degree k ≤ 14) : k ∈ triples := by
  rcases k with ⟨x,y,z⟩
  simp only [degree] at hk
  apply List.mem_flatMap.mpr
  refine ⟨x,List.mem_range.mpr (by omega),?_⟩
  apply List.mem_flatMap.mpr
  refine ⟨y,List.mem_range.mpr (by omega),?_⟩
  apply List.mem_map.mpr
  exact ⟨z,List.mem_range.mpr (by omega),rfl⟩

def residueWitnesses : List Triple := [(0,0,0),(2,3,2),(0,1,5),(5,2,1),(1,2,0),(8,1,0),(1,3,5),(6,4,1),(2,4,0),(0,2,3),(0,7,1),(3,1,2),(3,6,0),(6,0,1),(2,0,0),(4,3,2),(0,3,1),(7,2,1),(3,2,0),(1,0,3),(1,5,1),(1,1,8),(4,4,0),(2,2,3),(0,0,6),(5,1,2),(1,1,1),(8,0,1),(4,0,0),(6,3,2),(2,3,1),(0,1,4),(5,2,0),(3,0,3),(3,5,1),(1,3,4),(6,4,0),(4,2,3),(0,2,2),(0,7,0),(3,1,1),(10,0,1),(6,0,0),(1,0,9),(4,3,1),(0,3,0),(7,2,0),(5,0,3),(1,0,2),(1,5,0),(1,1,7),(6,2,3),(2,2,2),(0,0,5),(5,1,1),(1,1,0),(8,0,0),(1,2,5),(6,3,1),(2,3,0),(0,1,3),(0,6,1),(3,0,2),(3,5,0),(1,3,3),(1,8,1),(4,2,2),(0,2,1),(7,1,1),(3,1,0),(10,0,0),(1,4,1),(1,0,8),(4,3,0),(2,1,3),(2,6,1),(5,0,2),(1,0,1),(3,3,3),(1,1,6),(6,2,2),(2,2,1),(0,0,4),(5,1,0),(0,1,9),(3,4,1),(1,2,4),(6,3,0),(4,1,3),(0,1,2),(0,6,0),(3,0,1),(5,3,3),(1,3,2),(1,8,0),(4,2,1),(0,2,0),(7,1,0),(0,3,5),(5,4,1),(1,4,0),(1,0,7),(6,1,3),(2,1,2),(2,6,0),(5,0,1),(1,0,0),(3,3,2),(1,1,5),(6,2,1),(2,2,0),(0,0,3),(0,5,1),(0,1,8),(3,4,0),(1,2,3),(1,7,1),(4,1,2),(0,1,1),(7,0,1),(3,0,0),(5,3,2),(1,3,1),(8,2,1),(4,2,0),(2,0,3),(2,5,1),(0,3,4),(5,4,0),(3,2,3),(1,0,6),(6,1,2),(2,1,1),(9,0,1),(5,0,0),(0,0,9),(3,3,1),(1,1,4),(6,2,0),(4,0,3),(0,0,2),(0,5,0),(0,1,7),(5,2,3),(1,2,2),(1,7,0),(4,1,1),(0,1,0),(7,0,0),(0,2,5),(5,3,1),(1,3,0),(8,2,0),(6,0,3),(2,0,2),(2,5,0),(0,3,3),(0,8,1),(3,2,2),(1,0,5),(6,1,1),(2,1,0),(9,0,0),(0,4,1),(0,0,8),(3,3,0),(1,1,3),(1,6,1),(4,0,2),(0,0,1),(2,3,3),(0,1,6),(5,2,2),(1,2,1),(8,1,1),(4,1,0),(11,0,0),(2,4,1),(0,2,4),(5,3,0),(3,1,3),(3,6,1),(6,0,2),(2,0,1),(4,3,3),(0,3,2),(0,8,0),(3,2,1),(1,0,4),(6,1,0),(1,1,9),(4,4,1),(0,4,0),(0,0,7),(5,1,3),(1,1,2),(1,6,0),(4,0,1)]

theorem residueWitnesses_map : residueWitnesses.map residue = List.range 198 := by decide

theorem residueWitnesses_degree : residueWitnesses.all (fun k => decide (degree k ≤ 11)) = true := by decide

theorem all_residues_covered (r : Nat) (hr : r < 198) :
    ∃ k : Triple, residue k = r ∧ degree k ≤ 11 := by
  have hm : r ∈ residueWitnesses.map residue := by
    rw [residueWitnesses_map]
    exact List.mem_range.mpr hr
  obtain ⟨k,hk,heq⟩ := List.mem_map.mp hm
  exact ⟨k,heq,of_decide_eq_true (List.all_eq_true.mp residueWitnesses_degree k hk)⟩

structure Anchor where
  q : Triple
  k : Triple
  m2 : Nat
deriving DecidableEq

def anchors : List Anchor := [
  ⟨(2,9,2),(1,8,1),13⟩,
  ⟨(2,2,9),(1,1,8),13⟩,
  ⟨(0,2,1),(0,1,0),12⟩,
  ⟨(0,2,9),(0,1,8),12⟩,
  ⟨(7,3,4),(6,2,3),12⟩,
  ⟨(11,0,2),(10,0,1),12⟩,
  ⟨(1,0,1),(0,0,0),12⟩,
  ⟨(2,0,9),(1,0,8),12⟩,
  ⟨(7,5,2),(6,4,1),12⟩,
  ⟨(1,2,0),(0,1,0),12⟩,
  ⟨(2,9,0),(1,8,0),12⟩,
  ⟨(12,1,0),(11,0,0),12⟩,
  ⟨(6,4,4),(5,3,3),12⟩]

def AnchorArith (a : Anchor) : Prop :=
  degree a.k ≤ 11 ∧ 11 < a.m2 ∧ a.m2 ≤ 14 ∧
  a.k.1 ≤ a.q.1 ∧ a.q.1 ≤ a.k.1+1 ∧
  a.k.2.1 ≤ a.q.2.1 ∧ a.q.2.1 ≤ a.k.2.1+1 ∧
  a.k.2.2 ≤ a.q.2.2 ∧ a.q.2.2 ≤ a.k.2.2+1 ∧
  degree a.k + (14-a.m2) ≤ degree a.q

instance (a : Anchor) : Decidable (AnchorArith a) := by
  unfold AnchorArith
  infer_instance

def anchorCheck (a : Anchor) : Bool :=
  (decide (AnchorArith a) &&
   triples.all (fun t => decide (residue t = residue a.k ∧ t ≠ a.k → a.m2 ≤ degree t))) &&
   triples.any (fun t => decide (residue t = residue a.k ∧ t ≠ a.k ∧ degree t = a.m2))

theorem anchorsCheck_pass : anchors.all anchorCheck = true := by decide

theorem anchor_semantics (a : Anchor) (ha : a ∈ anchors) :
    AnchorArith a ∧
      (∀ t : Triple, residue t = residue a.k → t ≠ a.k → a.m2 ≤ degree t) ∧
      (∃ t : Triple, residue t = residue a.k ∧ t ≠ a.k ∧ degree t = a.m2) := by
  have h := List.all_eq_true.mp anchorsCheck_pass a ha
  simp only [anchorCheck, Bool.and_eq_true] at h
  have har := of_decide_eq_true h.1.1
  refine ⟨har,?_ ,?_⟩
  · intro t ht hneq
    by_cases hdeg : degree t ≤ 14
    · exact (of_decide_eq_true (List.all_eq_true.mp h.1.2 t (triples_complete t hdeg))) ⟨ht,hneq⟩
    · exact le_trans har.2.2.1 (by omega)
  · obtain ⟨t,_,ht⟩ := List.any_eq_true.mp h.2
    exact ⟨t,of_decide_eq_true ht⟩

def subI (a b : Triple) : Int × Int × Int :=
  ((a.1:Int)-(b.1:Int),(a.2.1:Int)-(b.2.1:Int),(a.2.2:Int)-(b.2.2:Int))
def detI (a b c : Int × Int × Int) : Int :=
  a.1*(b.2.1*c.2.2-b.2.2*c.2.1) -
  a.2.1*(b.1*c.2.2-b.2.2*c.1) +
  a.2.2*(b.1*c.2.1-b.2.1*c.1)
def affineDet (q0 q1 q2 q3 : Triple) : Int :=
  detI (subI q1 q0) (subI q2 q0) (subI q3 q0)

structure BaryRow where
  k : Triple
  q0 : Triple
  q1 : Triple
  q2 : Triple
  q3 : Triple
  a0 : Nat
  a1 : Nat
  a2 : Nat
  a3 : Nat
  den : Nat
deriving DecidableEq

def rows : List BaryRow := [
  ⟨(0,2,3),(2,9,2),(2,2,9),(0,2,1),(0,2,9),4,10,2093,693,2800⟩,
  ⟨(2,0,7),(7,3,4),(11,0,2),(1,0,1),(2,0,9),79,576,5342,17703,23700⟩,
  ⟨(9,3,0),(7,5,2),(1,2,0),(2,9,0),(12,1,0),78,764,3785,10973,15600⟩,
  ⟨(4,7,2),(7,5,2),(1,2,0),(2,9,2),(6,4,4),3597,373,5209,421,9600⟩]

def weightedCoord (f : Triple → Nat) (r : BaryRow) : Nat :=
  r.a0*f r.q0+r.a1*f r.q1+r.a2*f r.q2+r.a3*f r.q3

def RowArith (r : BaryRow) : Prop :=
  r.q0 ∈ anchors.map Anchor.q ∧ r.q1 ∈ anchors.map Anchor.q ∧
  r.q2 ∈ anchors.map Anchor.q ∧ r.q3 ∈ anchors.map Anchor.q ∧
  0<r.a0 ∧ 0<r.a1 ∧ 0<r.a2 ∧ 0<r.a3 ∧ 0<r.den ∧
  r.a0+r.a1+r.a2+r.a3=r.den ∧
  affineDet r.q0 r.q1 r.q2 r.q3 ≠ 0 ∧ residue r.k=9 ∧
  100*weightedCoord Prod.fst r = r.den*(100*r.k.1+1) ∧
  100*weightedCoord (fun t=>t.2.1) r = r.den*(100*r.k.2.1+1) ∧
  100*weightedCoord (fun t=>t.2.2) r = r.den*(100*r.k.2.2+1)

instance (r : BaryRow) : Decidable (RowArith r) := by
  unfold RowArith
  infer_instance

theorem rowChecks_pass : rows.all (fun r => decide (RowArith r)) = true := by decide

theorem row_semantics (r : BaryRow) (hr : r ∈ rows) : RowArith r :=
  of_decide_eq_true (List.all_eq_true.mp rowChecks_pass r hr)

theorem row_corners_are_anchors (r : BaryRow) (hr : r ∈ rows) :
    ∀ q ∈ [r.q0,r.q1,r.q2,r.q3], ∃ a ∈ anchors, a.q = q := by
  intro q hq
  have h := row_semantics r hr
  have hh : q ∈ anchors.map Anchor.q := by
    simp at hq
    rcases hq with hq|hq|hq|hq
    · simpa [hq] using h.1
    · simpa [hq] using h.2.1
    · simpa [hq] using h.2.2.1
    · simpa [hq] using h.2.2.2.1
  exact List.mem_map.mp hh

theorem witness_rows_exact : rows.map BaryRow.k = [(0,2,3),(2,0,7),(9,3,0),(4,7,2)] := by decide

theorem witness_simplex_det : affineDet (0,2,3) (2,0,7) (9,3,0) (4,7,2) = 198 := by decide

#print axioms triples_complete
#print axioms residueWitnesses_map
#print axioms residueWitnesses_degree
#print axioms all_residues_covered
#print axioms anchorsCheck_pass
#print axioms anchor_semantics
#print axioms rowChecks_pass
#print axioms row_semantics
#print axioms row_corners_are_anchors
#print axioms witness_rows_exact
#print axioms witness_simplex_det
end LianXue
