import Tensor.Cardinality
namespace Sharp
namespace Tensor
variable {b d k : ℕ}
inductive Formula where
  | product : Term → Formula
  | union : Formula → Formula → Formula
def leafCount (d : ℕ) : Formula → ℕ
  | .product _ => 2*d+1
  | .union f g => leafCount d f + leafCount d g
def formulaEdge (hd : 0<d) (J : Direction→Fin k→Fin k→Prop) (dummy : ScanState) :
    Formula → Ambient b d k → Ambient b d k → Prop
  | .product t,u,v => RoleRel J t u.role v.role ∧ ∀ i, LocalRel hd dummy t i (u.digits i) (v.digits i)
  | .union f g,u,v => formulaEdge hd J dummy f u v ∨ formulaEdge hd J dummy g u v
def assemble (t : Term) : List Term → Formula
  | [] => .product t
  | s::ss => .union (.product t) (assemble s ss)
theorem assemble_count (d : ℕ) (t : Term) (ts : List Term) :
    leafCount d (assemble t ts)=(ts.length+1)*(2*d+1) := by
  induction ts generalizing t with
  | nil => simp [assemble,leafCount]
  | cons s ts ih => simp [assemble,leafCount,ih]; ring
theorem assemble_edge (hd : 0<d) (J : Direction→Fin k→Fin k→Prop) (dummy : ScanState)
    (t : Term) (ts : List Term) (u v : Ambient b d k) :
    formulaEdge hd J dummy (assemble t ts) u v ↔
      ∃ r ∈ t::ts, RoleRel J r u.role v.role ∧ ∀ i, LocalRel hd dummy r i (u.digits i) (v.digits i) := by
  induction ts generalizing t with
  | nil => simp [assemble,formulaEdge]
  | cons s ts ih =>
    simp only [assemble,formulaEdge,List.mem_cons,ih]
    constructor
    · rintro (h | ⟨r,hr,h⟩)
      · exact ⟨t,Or.inl rfl,h⟩
      · exact ⟨r,Or.inr hr,h⟩
    · rintro ⟨r,hr,h⟩
      rcases hr with rfl | hr
      · exact Or.inl h
      · exact Or.inr ⟨r,hr,h⟩
noncomputable def fullFormula : Formula := by
  classical
  let ts : List Term := Finset.univ.toList
  exact match ts with
  | [] => .product .clique
  | t::ts => assemble t ts
theorem fullFormula_count (d : ℕ) : leafCount d fullFormula=140*(2*d+1) := by
  classical
  unfold fullFormula
  dsimp only
  split
  · rename_i h
    have hlen := congrArg List.length h
    simp [literal_term_card] at hlen
  · rename_i t ts h
    have hlen := congrArg List.length h
    simp only [Finset.length_toList,Finset.card_univ,literal_term_card,List.length_cons] at hlen
    rw [assemble_count,← hlen]
theorem fullFormula_exact (hd : 0<d) (J : Direction→Fin k→Fin k→Prop) (dummy : ScanState)
    (u v : Ambient b d k) : formulaEdge hd J dummy fullFormula u v ↔ ambientEdge hd J dummy u v := by
  classical
  unfold fullFormula
  dsimp only
  split
  · rename_i h
    have hlen := congrArg List.length h
    simp [literal_term_card] at hlen
  · rename_i t ts h
    rw [assemble_edge]
    unfold ambientEdge
    have hall (r : Term) : r ∈ t::ts := by
      rw [← h]; exact Finset.mem_toList.2 (Finset.mem_univ _)
    constructor
    · rintro ⟨r,_,hr⟩; exact ⟨r,hr⟩
    · rintro ⟨r,hr⟩; exact ⟨r,hall r,hr⟩
end Tensor
end Sharp

#print axioms Sharp.Tensor.Formula
#print axioms Sharp.Tensor.leafCount
#print axioms Sharp.Tensor.formulaEdge
#print axioms Sharp.Tensor.assemble
#print axioms Sharp.Tensor.assemble_count
#print axioms Sharp.Tensor.assemble_edge
#print axioms Sharp.Tensor.fullFormula
#print axioms Sharp.Tensor.fullFormula_count
#print axioms Sharp.Tensor.fullFormula_exact
