import Tensor.Alphabet
namespace Sharp
namespace Tensor
variable {b d k : ℕ}
inductive Term where
  | scan : Direction → Mask → Term
  | terminal : Direction → Term
  | block : Direction → Term
  | clique | input | invert | output
inductive RoleRel (J : Direction→Fin k→Fin k→Prop) : Term → Role k → Role k → Prop
  | scan (dir : Direction) (β : Mask) : RoleRel J (.scan dir β) (.validator dir) (.validator dir)
  | terminal (dir : Direction) : RoleRel J (.terminal dir) (.validator dir) (.validator dir)
  | block1 (dir : Direction) (z : Fin k) : RoleRel J (.block dir) (.first dir z) (.validator dir)
  | block2 (dir : Direction) (z : Fin k) : RoleRel J (.block dir) (.second dir z) (.validator dir)
  | clique (z y : Fin k) (h : z≠y) : RoleRel J .clique (.cand z) (.cand y)
  | input (dir : Direction) (z : Fin k) : RoleRel J .input (.first dir z) (.cand z)
  | invert (dir : Direction) (z : Fin k) : RoleRel J .invert (.second dir z) (.first dir z)
  | output (dir : Direction) (z y : Fin k) (h : J dir z y) : RoleRel J .output (.second dir z) (.cand y)
def samePair (x y : Local b m) : Prop := x.actual=y.actual ∧ x.proposed=y.proposed
def LocalRel (hd : 0<d) (dummy : ScanState) (term : Term) (i : Fin (2*d))
    (x y : Local b (2*d)) : Prop :=
  match term with
  | .clique => x=y ∧ x.phase=none ∧ x.actual=x.proposed
  | .input => x.phase=none ∧ y=primaryLocal x.proposed x.proposed
  | .invert => x=y ∧ x.phase=none
  | .output => x.phase=none ∧ y=primaryLocal x.actual x.actual
  | .block _ => x.phase=none ∧ y=validatorLocal x.actual x.proposed ⟨2*d+1,(true,.prefix)⟩ (le_rfl)
  | .scan dir β =>
      x.phase≠none ∧ y.phase≠none ∧ samePair x y ∧
      ∃ j : Fin (2*d), 2≤(phaseCtrl x.phase).stage ∧ (phaseCtrl x.phase).stage≤2*d+1 ∧
        j.val=2*d+1-(phaseCtrl x.phase).stage ∧
        (phaseCtrl y.phase).stage+1=(phaseCtrl x.phase).stage ∧
        (phaseCtrl y.phase).state=update dir (phaseCtrl x.phase).state (actualTags d hd j,β) ∧
        (i=j → category x.actual x.proposed=β)
  | .terminal dir => x.phase≠none ∧ y.phase≠none ∧ samePair x y ∧
      (phaseCtrl x.phase).stage=1 ∧ scanAccept dir (phaseCtrl x.phase).state ∧ phaseCtrl y.phase=⟨0,dummy⟩
def ambientEdge (hd : 0<d) (J : Direction→Fin k→Fin k→Prop) (dummy : ScanState)
    (u v : Ambient b d k) : Prop :=
  ∃ term, RoleRel J term u.role v.role ∧ ∀ i, LocalRel hd dummy term i (u.digits i) (v.digits i)
theorem actual_eq_of_pair (u v : Ambient b d k) (h : ∀ i, samePair (u.digits i) (v.digits i)) :
    ambientActual u=ambientActual v := congrArg arrayPos (funext (fun i => (h i).1))
theorem proposed_eq_of_pair (u v : Ambient b d k) (h : ∀ i, samePair (u.digits i) (v.digits i)) :
    ambientProposed u=ambientProposed v := congrArg arrayPos (funext (fun i => (h i).2))
theorem validator_local_scan (hd : 0<d) (dummy : ScanState) (dir : Direction) (β : Mask)
    (u v : Ambient b d k) (h : ∀ i, LocalRel hd dummy (.scan dir β) i (u.digits i) (v.digits i)) :
    allValidator u ∧ allValidator v ∧ ambientActual u=ambientActual v ∧ ambientProposed u=ambientProposed v ∧
    valRelation hd dummy (ambientActual u) (ambientProposed u) dir (ambientCtrl u) (ambientCtrl v) := by
  have h' (i : Fin (2*d)) := h i
  refine ⟨fun i => (h' i).1,fun i => (h' i).2.1,
    actual_eq_of_pair u v (fun i => (h' i).2.2.1),
    proposed_eq_of_pair u v (fun i => (h' i).2.2.1),Or.inl ⟨β,?_⟩⟩
  intro i
  obtain ⟨_,_,_,j,h1,h2,h3,h4,h5,h6⟩ := h' i
  refine ⟨j,h1,h2,h3,h4,h5,?_⟩
  intro hi
  simpa [ambientActual_array,ambientProposed_array] using h6 hi
theorem validator_local_terminal (hd : 0<d) (dummy : ScanState) (dir : Direction)
    (u v : Ambient b d k) (h : ∀ i, LocalRel hd dummy (.terminal dir) i (u.digits i) (v.digits i)) :
    allValidator u ∧ allValidator v ∧ ambientActual u=ambientActual v ∧ ambientProposed u=ambientProposed v ∧
    valRelation hd dummy (ambientActual u) (ambientProposed u) dir (ambientCtrl u) (ambientCtrl v) := by
  refine ⟨fun i => (h i).1,fun i => (h i).2.1,actual_eq_of_pair u v (fun i => (h i).2.2.1),
    proposed_eq_of_pair u v (fun i => (h i).2.2.1),Or.inr (fun i => (h i).2.2.2)⟩
theorem local_clique (hd : 0<d) (dummy : ScanState) (u v : Ambient b d k)
    (h : ∀ i, LocalRel hd dummy .clique i (u.digits i) (v.digits i)) :
    candidateMetadata u ∧ candidateMetadata v ∧ ambientActual u=ambientActual v := by
  refine ⟨⟨fun i => (h i).2.1,fun i => (h i).2.2⟩,⟨?_,?_⟩,?_⟩
  · intro i; rw [← (h i).1]; exact (h i).2.1
  · intro i; rw [← (h i).1]; exact (h i).2.2
  · exact congrArg arrayPos (funext (fun i => congrArg Local.actual (h i).1))
theorem local_input (hd : 0<d) (dummy : ScanState) (u v : Ambient b d k)
    (h : ∀ i, LocalRel hd dummy .input i (u.digits i) (v.digits i)) :
    allPrimary u ∧ candidateMetadata v ∧ ambientProposed u=ambientActual v := by
  refine ⟨fun i => (h i).1,⟨?_,?_⟩,?_⟩
  · intro i; rw [(h i).2]; rfl
  · intro i; rw [(h i).2]; rfl
  · exact congrArg arrayPos (funext (fun i => (congrArg Local.actual (h i).2).symm))
theorem local_output (hd : 0<d) (dummy : ScanState) (u v : Ambient b d k)
    (h : ∀ i, LocalRel hd dummy .output i (u.digits i) (v.digits i)) :
    allPrimary u ∧ candidateMetadata v ∧ ambientActual u=ambientActual v := by
  refine ⟨fun i => (h i).1,⟨?_,?_⟩,?_⟩
  · intro i; rw [(h i).2]; rfl
  · intro i; rw [(h i).2]; rfl
  · exact congrArg arrayPos (funext (fun i => (congrArg Local.actual (h i).2).symm))
theorem local_invert (hd : 0<d) (dummy : ScanState) (u v : Ambient b d k)
    (h : ∀ i, LocalRel hd dummy .invert i (u.digits i) (v.digits i)) :
    allPrimary u ∧ allPrimary v ∧ ambientActual u=ambientActual v ∧ ambientProposed u=ambientProposed v := by
  refine ⟨fun i => (h i).2,?_,?_,?_⟩
  · intro i; rw [← (h i).1]; exact (h i).2
  · exact congrArg arrayPos (funext (fun i => congrArg Local.actual (h i).1))
  · exact congrArg arrayPos (funext (fun i => congrArg Local.proposed (h i).1))
theorem local_block (hd : 0<d) (dummy : ScanState) (dir : Direction) (u v : Ambient b d k)
    (h : ∀ i, LocalRel hd dummy (.block dir) i (u.digits i) (v.digits i)) :
    allPrimary u ∧ allValidator v ∧ ambientActual u=ambientActual v ∧ ambientProposed u=ambientProposed v ∧
      ambientCtrl v=coherent (2*d) (2*d+1) (true,.prefix) := by
  refine ⟨fun i => (h i).1,?_,?_,?_,?_⟩
  · intro i; rw [(h i).2]; simp [validatorLocal,ctrlPhase]
  · exact congrArg arrayPos (funext (fun i => (congrArg Local.actual (h i).2).symm))
  · exact congrArg arrayPos (funext (fun i => (congrArg Local.proposed (h i).2).symm))
  · funext i
    change phaseCtrl (v.digits i).phase=_
    rw [(h i).2]
    rfl
end Tensor
end Sharp

#print axioms Sharp.Tensor.Term
#print axioms Sharp.Tensor.RoleRel
#print axioms Sharp.Tensor.samePair
#print axioms Sharp.Tensor.LocalRel
#print axioms Sharp.Tensor.ambientEdge
#print axioms Sharp.Tensor.actual_eq_of_pair
#print axioms Sharp.Tensor.proposed_eq_of_pair
#print axioms Sharp.Tensor.validator_local_scan
#print axioms Sharp.Tensor.validator_local_terminal
#print axioms Sharp.Tensor.local_clique
#print axioms Sharp.Tensor.local_input
#print axioms Sharp.Tensor.local_output
#print axioms Sharp.Tensor.local_invert
#print axioms Sharp.Tensor.local_block
