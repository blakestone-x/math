import Sharp.Bridge
import Sharp.ConcreteScan
namespace Sharp
variable {b : ℕ}
theorem localLess_asymm {x y : Label b} (h : localLess x y) : ¬ localLess y x := by
  intro hy
  unfold localLess at h hy
  rcases h with h | ⟨he,h⟩ <;> rcases hy with hy | ⟨he',hy⟩
  · exact lt_asymm h hy
  · exact (ne_of_lt h) he'.symm
  · exact (ne_of_lt hy) he.symm
  · rcases h with h | ⟨he,h⟩ <;> rcases hy with hy | ⟨he',hy⟩ <;> omega
theorem earlier_asymm {x y : VertexLabel b} (h : earlier x y) : ¬ earlier y x := by
  intro hy
  rcases h with h | ⟨he,h⟩ <;> rcases hy with hy | ⟨he',hy⟩
  · exact List.lex_asymm localLess_asymm h hy
  · rw [he'] at h
    exact List.lex_asymm localLess_asymm h h
  · rw [he] at hy
    exact List.lex_asymm localLess_asymm hy hy
  · omega
theorem zip_ofFn_eq {n : ℕ} {A B C : Type*} (f : A→B→C) (xs : Fin n→A) (ys : Fin n→B) :
    List.zipWith f (List.ofFn xs) (List.ofFn ys)=List.ofFn (fun i => f (xs i) (ys i)) :=
  zip_ofFn f xs ys
def stateCode : ScanState → ℕ
  | (false,.prefix) => 0
  | (false,.suffix) => 1
  | (false,.failure) => 2
  | (true,.prefix) => 3
  | (true,.suffix) => 4
  | (true,.failure) => 5
theorem stateCode_lt (q : ScanState) : stateCode q < 6 := by
  obtain ⟨a,b⟩ := q
  cases a <;> cases b <;> decide
def phaseCode (u : Control ScanState) : ℕ := 6*u.stage+stateCode u.state
theorem phase_lt_of_stage (u v : Control ScanState) (h : u.stage < v.stage) : phaseCode u < phaseCode v := by
  have hu := stateCode_lt u.state
  unfold phaseCode
  omega
def primary (m : ℕ) : ℕ := 6*(m+2)
theorem initial_phase_lt (m : ℕ) : phaseCode ⟨m+1,(true,.prefix)⟩ < primary m := by
  change 6*(m+1)+stateCode (true,State.prefix) < 6*(m+2)
  have := stateCode_lt (true,State.prefix)
  omega
def validatorLabel (xs ps : Fin m→Fin b) (u : Ctrl m ScanState) (r : ℕ) : VertexLabel b :=
  ⟨List.ofFn (fun i => ⟨xs i,encodeAux (xs i) (ps i),phaseCode (u i)⟩),r⟩
theorem coherent_label (xs ps : Fin m→Fin b) (s : ℕ) (q : ScanState) (r : ℕ) :
    validatorLabel xs ps (coherent m s q) r =
      query (phaseCode ⟨s,q⟩) (List.ofFn xs) (List.ofFn ps) r := by
  unfold validatorLabel query queryDigits
  rw [zip_ofFn]
  rfl
theorem validator_before_primary (hm : 0<m) (xs ps : Fin m→Fin b) (vr br : ℕ) :
    earlier (validatorLabel xs ps (coherent m (m+1) (true,.prefix)) vr)
      (query (primary m) (List.ofFn xs) (List.ofFn ps) br) := by
  rw [coherent_label]
  apply validation_before_query _ _ _ _ _ _ (initial_phase_lt m)
  · intro h
    have := congrArg List.length h
    simp at this
    omega
  · simp
theorem actual_validator_edge_order (hm : 0<m) (D : Direction) (tags : Fin m→Tag)
    (xs ps : Fin m→Fin b) (dummy : ScanState) (u v : Ctrl m ScanState) (r : ℕ)
    (h : validatorEdge (fun i q β => update D q (tags i,β)) xs ps (scanAccept D) dummy u v) :
    earlier (validatorLabel xs ps v r) (validatorLabel xs ps u r) := by
  have hh := phase_lt_of_stage (v ⟨0,hm⟩) (u ⟨0,hm⟩)
    (validator_decreases _ _ _ _ _ _ _ h ⟨0,hm⟩)
  cases m with
  | zero => omega
  | succ n =>
    apply Or.inl
    simp only [validatorLabel,List.ofFn_succ]
    exact List.Lex.rel (Or.inr ⟨rfl,Or.inr ⟨rfl,hh⟩⟩)
end Sharp

#print axioms Sharp.localLess_asymm
#print axioms Sharp.earlier_asymm
#print axioms Sharp.zip_ofFn_eq
#print axioms Sharp.stateCode
#print axioms Sharp.stateCode_lt
#print axioms Sharp.phaseCode
#print axioms Sharp.phase_lt_of_stage
#print axioms Sharp.primary
#print axioms Sharp.initial_phase_lt
#print axioms Sharp.validatorLabel
#print axioms Sharp.coherent_label
#print axioms Sharp.validator_before_primary
#print axioms Sharp.actual_validator_edge_order
