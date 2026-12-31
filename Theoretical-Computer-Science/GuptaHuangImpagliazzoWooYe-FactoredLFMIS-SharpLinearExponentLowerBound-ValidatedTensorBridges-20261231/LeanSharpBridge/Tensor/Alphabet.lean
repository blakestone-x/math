import Sharp.Size
namespace Sharp
namespace Tensor
variable {b d k : ℕ}
abbrev Stage (m : ℕ) := Fin (m+2)
abbrev LocalPhase (m : ℕ) := Option (Stage m × ScanState)
structure Local (b m : ℕ) where
  actual : Fin b
  proposed : Fin b
  phase : LocalPhase m
inductive Role (k : ℕ) where
  | cand : Fin k → Role k
  | first : Direction → Fin k → Role k
  | second : Direction → Fin k → Role k
  | validator : Direction → Role k
structure Ambient (b d k : ℕ) where
  digits : Fin (2*d) → Local b (2*d)
  role : Role k
def arrayPos (f : Fin (2*d)→Fin b) : GridPos b d :=
  (⟨(List.ofFn f).take d,by simp [List.length_take]; omega⟩,
   ⟨(List.ofFn f).drop d,by simp [List.length_drop]; omega⟩)
theorem arrayPos_digits (f : Fin (2*d)→Fin b) :
    fullDigits (arrayPos f)=List.ofFn f := by
  exact List.take_append_drop _ _
theorem posArray_arrayPos (f : Fin (2*d)→Fin b) : posArray (arrayPos f)=f := by
  apply List.ofFn_injective
  rw [posArray_list,arrayPos_digits]
theorem arrayPos_posArray (p : GridPos b d) : arrayPos (posArray p)=p := by
  apply fullDigits_inj
  rw [arrayPos_digits,posArray_list]
def ctrlPhase (u : Control ScanState) (hu : u.stage≤m+1) : LocalPhase m :=
  some (⟨u.stage,by omega⟩,u.state)
def phaseCtrl (p : LocalPhase m) : Control ScanState :=
  match p with
  | none => ⟨0,(false,.prefix)⟩
  | some (s,q) => ⟨s.val,q⟩
theorem phaseCtrl_ctrlPhase (u : Control ScanState) (hu : u.stage≤m+1) :
    phaseCtrl (ctrlPhase u hu)=u := by cases u; rfl
theorem phaseCtrl_bound (p : LocalPhase m) : (phaseCtrl p).stage≤m+1 := by
  cases p with
  | none => exact Nat.zero_le _
  | some c => have := c.1.isLt; simp [phaseCtrl]; omega
theorem ctrlPhase_phaseCtrl (p : LocalPhase m) (h : p≠none) :
    ctrlPhase (phaseCtrl p) (phaseCtrl_bound p)=p := by
  cases p with
  | none => contradiction
  | some c => cases c; rfl
def primaryLocal (x p : Fin b) : Local b m := ⟨x,p,none⟩
def validatorLocal (x p : Fin b) (u : Control ScanState) (hu : u.stage≤m+1) : Local b m :=
  ⟨x,p,ctrlPhase u hu⟩
def embed : GridNode b d k → Ambient b d k
  | .cand c => ⟨fun i => primaryLocal (posArray c.1 i) (posArray c.1 i),.cand c.2⟩
  | .first q => ⟨fun i => primaryLocal (posArray q.current i) (posArray q.proposed i),.first q.direction q.state⟩
  | .second q => ⟨fun i => primaryLocal (posArray q.current i) (posArray q.proposed i),.second q.direction q.state⟩
  | .validator v => ⟨fun i => validatorLocal (posArray v.current i) (posArray v.proposed i) (v.ctrl i) (v.bound i),.validator v.direction⟩
def ambientActual (v : Ambient b d k) : GridPos b d := arrayPos (fun i => (v.digits i).actual)
def ambientProposed (v : Ambient b d k) : GridPos b d := arrayPos (fun i => (v.digits i).proposed)
def ambientCtrl (v : Ambient b d k) : Ctrl (2*d) ScanState := fun i => phaseCtrl (v.digits i).phase
def ambientBound (v : Ambient b d k) : bounded (ambientCtrl v) := fun _i => phaseCtrl_bound _
def allPrimary (v : Ambient b d k) : Prop := ∀ i, (v.digits i).phase=none
def allValidator (v : Ambient b d k) : Prop := ∀ i, (v.digits i).phase≠none
def candidateMetadata (v : Ambient b d k) : Prop := allPrimary v ∧ ∀ i, (v.digits i).actual=(v.digits i).proposed
noncomputable def decode (v : Ambient b d k) : Option (GridNode b d k) := by
  classical
  exact match v.role with
  | .cand z => if candidateMetadata v then some (.cand (ambientActual v,z)) else none
  | .first dir z => if allPrimary v then some (.first ⟨ambientActual v,ambientProposed v,dir,z⟩) else none
  | .second dir z => if allPrimary v then some (.second ⟨ambientActual v,ambientProposed v,dir,z⟩) else none
  | .validator dir => if allValidator v then some (.validator ⟨ambientActual v,ambientProposed v,dir,ambientCtrl v,ambientBound v⟩) else none
theorem decode_embed (n : GridNode b d k) : decode (embed n)=some n := by
  classical
  cases n with
  | cand c => simp [decode,embed,candidateMetadata,allPrimary,primaryLocal,ambientActual,arrayPos_posArray]
  | first q =>
    cases q
    simp [decode,embed,allPrimary,primaryLocal,ambientActual,ambientProposed,arrayPos_posArray]
  | second q =>
    cases q
    simp [decode,embed,allPrimary,primaryLocal,ambientActual,ambientProposed,arrayPos_posArray]
  | validator v =>
    rcases v with ⟨t,p,dir,u,hu⟩
    have hctrl : (fun i => phaseCtrl (ctrlPhase (u i) (hu i)))=u := funext (fun i => phaseCtrl_ctrlPhase _ _)
    simp [decode,embed,allValidator,validatorLocal,ctrlPhase,ambientActual,ambientProposed,arrayPos_posArray]
    exact hctrl
theorem ambientActual_array (v : Ambient b d k) : posArray (ambientActual v)=fun i => (v.digits i).actual :=
  posArray_arrayPos _
theorem ambientProposed_array (v : Ambient b d k) : posArray (ambientProposed v)=fun i => (v.digits i).proposed :=
  posArray_arrayPos _
theorem local_ext {x y : Local b m} (h1 : x.actual=y.actual) (h2 : x.proposed=y.proposed)
    (h3 : x.phase=y.phase) : x=y := by cases x; cases y; simp_all
theorem ambient_ext {x y : Ambient b d k} (h1 : x.digits=y.digits) (h2 : x.role=y.role) : x=y := by
  cases x; cases y; simp_all
theorem rebuild_cand (v : Ambient b d k) (z : Fin k) (hr : v.role=.cand z)
    (h : candidateMetadata v) : embed (.cand (ambientActual v,z))=v := by
  apply ambient_ext _ hr.symm
  funext i
  exact local_ext (by simp [embed,primaryLocal,ambientActual_array]) (by simp [embed,primaryLocal,ambientActual_array,h.2 i])
    (h.1 i).symm
theorem rebuild_first (v : Ambient b d k) (dir : Direction) (z : Fin k) (hr : v.role=.first dir z)
    (h : allPrimary v) : embed (.first ⟨ambientActual v,ambientProposed v,dir,z⟩)=v := by
  apply ambient_ext _ hr.symm
  funext i
  exact local_ext (by simp [embed,primaryLocal,ambientActual_array])
    (by simp [embed,primaryLocal,ambientProposed_array]) (h i).symm
theorem rebuild_second (v : Ambient b d k) (dir : Direction) (z : Fin k) (hr : v.role=.second dir z)
    (h : allPrimary v) : embed (.second ⟨ambientActual v,ambientProposed v,dir,z⟩)=v := by
  apply ambient_ext _ hr.symm
  funext i
  exact local_ext (by simp [embed,primaryLocal,ambientActual_array])
    (by simp [embed,primaryLocal,ambientProposed_array]) (h i).symm
theorem rebuild_validator (v : Ambient b d k) (dir : Direction) (hr : v.role=.validator dir)
    (h : allValidator v) :
    embed (.validator ⟨ambientActual v,ambientProposed v,dir,ambientCtrl v,ambientBound v⟩ : GridNode b d k)=v := by
  apply ambient_ext _ hr.symm
  funext i
  exact local_ext (by simp [embed,validatorLocal,ambientActual_array])
    (by simp [embed,validatorLocal,ambientProposed_array]) (ctrlPhase_phaseCtrl _ (h i))
theorem embed_decode (v : Ambient b d k) (n : GridNode b d k) (h : decode v=some n) : embed n=v := by
  classical
  unfold decode at h
  split at h
  · rename_i z hr
    split at h
    · rename_i hc
      have he := Option.some.inj h
      rw [← he]
      exact rebuild_cand v z hr hc
    · simp at h
  · rename_i dir z hr
    split at h
    · rename_i hc
      rw [← Option.some.inj h]
      exact rebuild_first v dir z hr hc
    · simp at h
  · rename_i dir z hr
    split at h
    · rename_i hc
      rw [← Option.some.inj h]
      exact rebuild_second v dir z hr hc
    · simp at h
  · rename_i dir hr
    split at h
    · rename_i hc
      rw [← Option.some.inj h]
      exact rebuild_validator v dir hr hc
    · simp at h
theorem embed_injective : Function.Injective (embed : GridNode b d k→Ambient b d k) := by
  intro x y h
  exact Option.some.inj (by simpa [decode_embed] using congrArg decode h)
end Tensor
end Sharp

#print axioms Sharp.Tensor.Stage
#print axioms Sharp.Tensor.LocalPhase
#print axioms Sharp.Tensor.Local
#print axioms Sharp.Tensor.Role
#print axioms Sharp.Tensor.Ambient
#print axioms Sharp.Tensor.arrayPos
#print axioms Sharp.Tensor.arrayPos_digits
#print axioms Sharp.Tensor.posArray_arrayPos
#print axioms Sharp.Tensor.arrayPos_posArray
#print axioms Sharp.Tensor.ctrlPhase
#print axioms Sharp.Tensor.phaseCtrl
#print axioms Sharp.Tensor.phaseCtrl_ctrlPhase
#print axioms Sharp.Tensor.phaseCtrl_bound
#print axioms Sharp.Tensor.ctrlPhase_phaseCtrl
#print axioms Sharp.Tensor.primaryLocal
#print axioms Sharp.Tensor.validatorLocal
#print axioms Sharp.Tensor.embed
#print axioms Sharp.Tensor.ambientActual
#print axioms Sharp.Tensor.ambientProposed
#print axioms Sharp.Tensor.ambientCtrl
#print axioms Sharp.Tensor.ambientBound
#print axioms Sharp.Tensor.allPrimary
#print axioms Sharp.Tensor.allValidator
#print axioms Sharp.Tensor.candidateMetadata
#print axioms Sharp.Tensor.decode
#print axioms Sharp.Tensor.decode_embed
#print axioms Sharp.Tensor.ambientActual_array
#print axioms Sharp.Tensor.ambientProposed_array
#print axioms Sharp.Tensor.local_ext
#print axioms Sharp.Tensor.ambient_ext
#print axioms Sharp.Tensor.rebuild_cand
#print axioms Sharp.Tensor.rebuild_first
#print axioms Sharp.Tensor.rebuild_second
#print axioms Sharp.Tensor.rebuild_validator
#print axioms Sharp.Tensor.embed_decode
#print axioms Sharp.Tensor.embed_injective
