import LFMIS.Formula
namespace LFMIS
variable {b : ℕ}
def emptyLeaf : Formula b := .leaf (fun _ _ => False)
def wrapLeaf : Formula b := .leaf (fun a c => a.val+1=b ∧ c.val=0)
def pathLeaf : Formula b := .leaf (fun a c => c.val=a.val+1)
def emptyFormula : ℕ → Formula b
  | 0 => emptyLeaf
  | 1 => emptyLeaf
  | n+2 => .cart emptyLeaf (emptyFormula (n+1))
def wrapFormula : ℕ → Formula b
  | 0 => wrapLeaf
  | 1 => wrapLeaf
  | n+2 => .tensor wrapLeaf (wrapFormula (n+1))
theorem empty_arity (d : ℕ) (h : 0 < d) : arity (emptyFormula (b := b) d) = d := by
  induction d using Nat.twoStepInduction with
  | zero => omega
  | one => rfl
  | more n ih ih' => simp [emptyFormula,arity,emptyLeaf,ih' (by omega)]; omega
theorem wrap_arity (d : ℕ) (h : 0 < d) : arity (wrapFormula (b := b) d) = d := by
  induction d using Nat.twoStepInduction with
  | zero => omega
  | one => rfl
  | more n ih ih' => simp [wrapFormula,arity,wrapLeaf,ih' (by omega)]; omega
theorem empty_leaves (d : ℕ) (h : 0 < d) : leaves (emptyFormula (b := b) d) = d := by
  induction d using Nat.twoStepInduction with
  | zero => omega
  | one => rfl
  | more n ih ih' => simp [emptyFormula,leaves,emptyLeaf,ih' (by omega)]; omega
theorem wrap_leaves (d : ℕ) (h : 0 < d) : leaves (wrapFormula (b := b) d) = d := by
  induction d using Nat.twoStepInduction with
  | zero => omega
  | one => rfl
  | more n ih ih' => simp [wrapFormula,leaves,wrapLeaf,ih' (by omega)]; omega
theorem empty_wf (d : ℕ) : wellFormed (emptyFormula (b := b) d) := by
  induction d using Nat.twoStepInduction with
  | zero => trivial
  | one => trivial
  | more n ih ih' => exact ⟨trivial,ih'⟩
theorem wrap_wf (d : ℕ) : wellFormed (wrapFormula (b := b) d) := by
  induction d using Nat.twoStepInduction with
  | zero => trivial
  | one => trivial
  | more n ih ih' => exact ⟨trivial,ih'⟩
theorem empty_no_edges (d : ℕ) (x y : List (Fin b)) : ¬ edge (emptyFormula d) x y := by
  induction d using Nat.twoStepInduction generalizing x y with
  | zero => simp [emptyFormula,emptyLeaf,edge]
  | one => simp [emptyFormula,emptyLeaf,edge]
  | more n ih ih' => simp [emptyFormula,edge,emptyLeaf,arity,ih']
theorem pathLeaf_exact (x y : List (Fin b)) (hx : x.length=1) (hy : y.length=1) :
    edge pathLeaf x y ↔ pathEdge x y := by
  obtain ⟨a,rfl⟩ := List.length_eq_one_iff.1 hx
  obtain ⟨c,rfl⟩ := List.length_eq_one_iff.1 hy
  simp [pathLeaf,edge,pathEdge,rank]
theorem wrapLeaf_exact (x y : List (Fin b)) (hx : x.length=1) (hy : y.length=1) :
    edge wrapLeaf x y ↔ wrapEdge x y := by
  obtain ⟨a,rfl⟩ := List.length_eq_one_iff.1 hx
  obtain ⟨c,rfl⟩ := List.length_eq_one_iff.1 hy
  simp [wrapLeaf,edge,wrapEdge,rank]
theorem split_lengths (x : List (Fin b)) (a c : ℕ) (hx : x.length = a+c) :
    (x.take a).length = a ∧ (x.drop a).length = c := by
  simp [List.length_take,List.length_drop,hx]
theorem wrap_exact (hb : 0 < b) (d : ℕ) (hd : 0 < d) (x y : List (Fin b))
    (hx : x.length=d) (hy : y.length=d) : edge (wrapFormula d) x y ↔ wrapEdge x y := by
  induction d using Nat.twoStepInduction generalizing x y with
  | zero => omega
  | one => exact wrapLeaf_exact x y hx hy
  | more n ih ih' =>
    have hx' := split_lengths x 1 (n+1) (by omega)
    have hy' := split_lengths y 1 (n+1) (by omega)
    rw [← List.take_append_drop 1 x, ← List.take_append_drop 1 y]
    rw [wrapFormula,tensor_append wrapLeaf (wrapFormula (n+1)) _ _ _ _
      (by exact hx'.1) (by rw [wrap_arity _ (by omega),hx'.2]) (by exact hy'.1)
      (by rw [wrap_arity _ (by omega),hy'.2]),wrapLeaf_exact _ _ hx'.1 hy'.1,
      ih' (by omega) _ _ hx'.2 hy'.2,wrap_append hb _ _ _ _ (hx'.1.trans hy'.1.symm) (hx'.2.trans hy'.2.symm)]
end LFMIS

#print axioms LFMIS.emptyLeaf
#print axioms LFMIS.wrapLeaf
#print axioms LFMIS.pathLeaf
#print axioms LFMIS.emptyFormula
#print axioms LFMIS.wrapFormula
#print axioms LFMIS.empty_arity
#print axioms LFMIS.wrap_arity
#print axioms LFMIS.empty_leaves
#print axioms LFMIS.wrap_leaves
#print axioms LFMIS.empty_wf
#print axioms LFMIS.wrap_wf
#print axioms LFMIS.empty_no_edges
#print axioms LFMIS.pathLeaf_exact
#print axioms LFMIS.wrapLeaf_exact
#print axioms LFMIS.split_lengths
#print axioms LFMIS.wrap_exact
