import Sharp.Validation
namespace Sharp
variable {b m : ℕ} {Q : Type*}
def controlLess (qLess : Q → Q → Prop) (u v : Control Q) : Prop :=
  u.stage < v.stage ∨ u.stage=v.stage ∧ qLess u.state v.state
def ctrlEarlier (qLess : Q → Q → Prop) (u v : Ctrl m Q) : Prop :=
  List.Lex (controlLess qLess) (List.ofFn u) (List.ofFn v)
theorem ctrl_first_earlier (hm : 0<m) (qLess : Q→Q→Prop) (u v : Ctrl m Q)
    (h : (u ⟨0,hm⟩).stage < (v ⟨0,hm⟩).stage) : ctrlEarlier qLess u v := by
  cases m with
  | zero => omega
  | succ n =>
    simp only [ctrlEarlier,List.ofFn_succ]
    exact List.Lex.rel (Or.inl h)
theorem ctrl_first_not_earlier (hm : 0<m) (qLess : Q→Q→Prop) (u v : Ctrl m Q)
    (h : (v ⟨0,hm⟩).stage < (u ⟨0,hm⟩).stage) : ¬ ctrlEarlier qLess u v := by
  cases m with
  | zero => omega
  | succ n =>
    simp only [ctrlEarlier,List.ofFn_succ]
    intro hh
    have h' : (v 0).stage < (u 0).stage := h
    generalize hu : u 0 = a at hh h'
    generalize hv : v 0 = c at hh h'
    cases hh with
    | rel hr => rcases hr with hr | ⟨he,_⟩ <;> omega
    | cons hr => omega
def validatorGreedy (qLess : Q→Q→Prop) (δ : Fin m → Q → Mask → Q) (xs ps : Fin m → Fin b)
    (validQ : Q→Prop) (dummy : Q) (sel : Ctrl m Q → Prop) : Prop :=
  ∀ u, sel u ↔ ¬ ∃ v, ctrlEarlier qLess v u ∧
    (validatorEdge δ xs ps validQ dummy u v ∨ validatorEdge δ xs ps validQ dummy v u) ∧ sel v
theorem validator_nor (hm : 0<m) (qLess : Q→Q→Prop) (δ : Fin m → Q → Mask → Q) (xs ps : Fin m → Fin b)
    (validQ : Q→Prop) (dummy : Q) (sel : Ctrl m Q → Prop)
    (h : validatorGreedy qLess δ xs ps validQ dummy sel) (u : Ctrl m Q) :
    sel u ↔ ¬∃ v, validatorEdge δ xs ps validQ dummy u v ∧ sel v := by
  rw [h u]
  constructor
  · intro hn; rintro ⟨v,hv,hs⟩
    exact hn ⟨v,ctrl_first_earlier hm qLess v u (validator_decreases δ xs ps validQ dummy u v hv ⟨0,hm⟩),Or.inl hv,hs⟩
  · intro hn; rintro ⟨v,he,hv,hs⟩
    rcases hv with hv | hv
    · exact hn ⟨v,hv,hs⟩
    · exact ctrl_first_not_earlier hm qLess v u (validator_decreases δ xs ps validQ dummy v u hv ⟨0,hm⟩) he
theorem dummy_selected (hm : 0<m) (qLess : Q→Q→Prop) (δ : Fin m → Q → Mask → Q) (xs ps : Fin m → Fin b)
    (validQ : Q→Prop) (dummy : Q) (sel : Ctrl m Q → Prop)
    (h : validatorGreedy qLess δ xs ps validQ dummy sel) : sel (coherent m 0 dummy) := by
  apply (validator_nor hm qLess δ xs ps validQ dummy sel h _).2
  rintro ⟨v,hv,_⟩
  exact dummy_no_edge hm δ xs ps validQ dummy v hv
theorem terminal_selected (hm : 0<m) (qLess : Q→Q→Prop) (δ : Fin m → Q → Mask → Q) (xs ps : Fin m → Fin b)
    (validQ : Q→Prop) (dummy q : Q) (sel : Ctrl m Q → Prop)
    (h : validatorGreedy qLess δ xs ps validQ dummy sel) :
    sel (coherent m 1 q) ↔ ¬validQ q := by
  rw [validator_nor hm qLess δ xs ps validQ dummy sel h _]
  constructor
  · intro hn hq
    exact hn ⟨coherent m 0 dummy,Or.inr ((terminal_coherent_exact hm validQ dummy q _).2 ⟨hq,rfl⟩),
      dummy_selected hm qLess δ xs ps validQ dummy sel h⟩
  · intro hn; rintro ⟨v,hv,_⟩
    rcases hv with hv | hv
    · exact terminal_no_scan hm δ xs ps q v hv
    · exact hn ((terminal_coherent_exact hm validQ dummy q v).1 hv).1
theorem scan_selected (hm : 0<m) (qLess : Q→Q→Prop) (δ : Fin m → Q → Mask → Q) (xs ps : Fin m → Fin b)
    (validQ : Q→Prop) (dummy q : Q) (sel : Ctrl m Q → Prop)
    (h : validatorGreedy qLess δ xs ps validQ dummy sel) (s : ℕ) (hs : 2≤s) (ht : s≤m+1) :
    sel (coherent m s q) ↔ ¬sel (coherent m (s-1)
      (δ ⟨m+1-s,by omega⟩ q (category (xs ⟨m+1-s,by omega⟩) (ps ⟨m+1-s,by omega⟩)))) := by
  let j : Fin m := ⟨m+1-s,by omega⟩
  let v := coherent m (s-1) (δ j q (category (xs j) (ps j)))
  rw [validator_nor hm qLess δ xs ps validQ dummy sel h _]
  constructor
  · intro hn hv
    exact hn ⟨v,Or.inl ((scan_coherent_exact δ xs ps s q hs ht v).2 rfl),hv⟩
  · intro hn; rintro ⟨u,he,hu⟩
    rcases he with he | he
    · exact hn ((scan_coherent_exact δ xs ps s q hs ht u).1 he ▸ hu)
    · exact positive_no_terminal hm validQ dummy q s (by omega) u he
def finish (δ : Fin m → Q → Mask → Q) (xs ps : Fin m → Fin b) :
    (n : ℕ) → n≤m → Q → Q
  | 0, _, q => q
  | n+1, h, q =>
    let j : Fin m := ⟨m-(n+1), by omega⟩
    finish δ xs ps n (by omega) (δ j q (category (xs j) (ps j)))
theorem scan_parity (hm : 0<m) (qLess : Q→Q→Prop) (δ : Fin m → Q → Mask → Q) (xs ps : Fin m → Fin b)
    (validQ : Q→Prop) (dummy : Q) (sel : Ctrl m Q → Prop)
    (h : validatorGreedy qLess δ xs ps validQ dummy sel)
    (n : ℕ) (hn : n≤m) (q : Q) :
    sel (coherent m (n+1) q) ↔ if n%2=0 then ¬validQ (finish δ xs ps n hn q) else validQ (finish δ xs ps n hn q) := by
  induction n generalizing q with
  | zero => simpa [finish] using terminal_selected hm qLess δ xs ps validQ dummy q sel h
  | succ n ih =>
    have hstep := scan_selected hm qLess δ xs ps validQ dummy q sel h (n+1+1) (by omega) (by omega)
    rw [hstep]
    have he : m+1-(n+1+1)=m-(n+1) := by omega
    simp only [Nat.add_sub_cancel,finish]
    have hj : (⟨m+1-(n+1+1),by omega⟩ : Fin m) = ⟨m-(n+1),by omega⟩ := Fin.ext he
    rw [hj, ih (by omega)]
    by_cases hpar : n%2=0
    · have hodd : ¬(n+1)%2=0 := by omega
      simp [hpar,hodd]
    · have heven : (n+1)%2=0 := by omega
      simp [hpar,heven]
theorem even_initial_invalid (hm : 0<m) (heven : m%2=0) (qLess : Q→Q→Prop)
    (δ : Fin m → Q → Mask → Q) (xs ps : Fin m → Fin b)
    (validQ : Q→Prop) (dummy q : Q) (sel : Ctrl m Q → Prop)
    (h : validatorGreedy qLess δ xs ps validQ dummy sel) :
    sel (coherent m (m+1) q) ↔ ¬validQ (finish δ xs ps m le_rfl q) := by
  rw [scan_parity hm qLess δ xs ps validQ dummy sel h m le_rfl q,if_pos heven]
end Sharp

#print axioms Sharp.controlLess
#print axioms Sharp.ctrlEarlier
#print axioms Sharp.ctrl_first_earlier
#print axioms Sharp.ctrl_first_not_earlier
#print axioms Sharp.validatorGreedy
#print axioms Sharp.validator_nor
#print axioms Sharp.dummy_selected
#print axioms Sharp.terminal_selected
#print axioms Sharp.scan_selected
#print axioms Sharp.finish
#print axioms Sharp.scan_parity
#print axioms Sharp.even_initial_invalid
