import Sharp.Positions
namespace Sharp
variable {b d k : ℕ}
abbrev GridProposal (b d k : ℕ) := Proposal (GridPos b d) (Fin k) Direction
def bounded (u : Ctrl m ScanState) : Prop := ∀ i, (u i).stage≤m+1
structure ValidatorVertex (b d : ℕ) where
  current : GridPos b d
  proposed : GridPos b d
  direction : Direction
  ctrl : Ctrl (2*d) ScanState
  bound : bounded ctrl
abbrev GridNode (b d k : ℕ) := Node (GridPos b d) (Fin k) Direction (ValidatorVertex b d)
def posArray (p : GridPos b d) : Fin (2*d)→Fin b :=
  actualArray d p.1.val p.2.val p.1.property p.2.property
theorem posArray_list (p : GridPos b d) : List.ofFn (posArray p)=fullDigits p :=
  actualArray_list d p.1.val p.2.val p.1.property p.2.property
def gridBlock (q : GridProposal b d k) : ValidatorVertex b d :=
  ⟨q.current,q.proposed,q.direction,coherent (2*d) (2*d+1) (true,.prefix),fun _=>le_rfl⟩
def valRole (dir : Direction) : ℕ :=
  match dir with | .V=>0 | .H=>1 | .R=>2 | .L=>3
def nodeLabel : GridNode b d k → VertexLabel b
  | .cand c => candLabel c
  | .first q => query (primary (2*d)) (fullDigits q.current) (fullDigits q.proposed)
      (queryRole q.direction q.state false)
  | .second q => query (primary (2*d)) (fullDigits q.current) (fullDigits q.proposed)
      (queryRole q.direction q.state true)
  | .validator v => validatorLabel (posArray v.current) (posArray v.proposed) v.ctrl (valRole v.direction)
def nodeEarlier (u v : GridNode b d k) : Prop := earlier (nodeLabel u) (nodeLabel v)
theorem fullLengths (t p : GridPos b d) : (fullDigits t).length=(fullDigits p).length :=
  (fullDigits_length t).trans (fullDigits_length p).symm
theorem actual_orderConditions (hb : 2≤b) (hd : 0<d) :
    OrderConditions (gridPred (b:=b) (d:=d)) (gridBlock (k:=k)) nodeEarlier candEarlier := by
  constructor
  · intro x y h; exact earlier_asymm h
  · intros; rfl
  · intro q hv
    exact candidate_before_query _ _ _ _ _ (fullLengths q.current q.proposed)
      (earlier_position (by omega) _ _ _ ((gridPred_iff (by omega) _ _ _).1 hv))
  · intro q; exact first_query_before_second _ _ _ _ _ (query_roles_order _ _)
  · intro q y; exact query_before_current _ _ _ _ _ (fullLengths q.current q.proposed)
      (query_role_lt _ _ _ _)
  · intro q
    have h := validator_before_primary (by omega : 0<2*d) (posArray q.current) (posArray q.proposed)
      (valRole q.direction) (queryRole q.direction q.state false)
    rw [posArray_list,posArray_list] at h
    exact h
  · intro q
    have h := validator_before_primary (by omega : 0<2*d) (posArray q.current) (posArray q.proposed)
      (valRole q.direction) (queryRole q.direction q.state true)
    rw [posArray_list,posArray_list] at h
    exact h
  · intro q y hv
    exact Or.inl (candidate_order _ _ _ (earlier_position (by omega) _ _ _ ((gridPred_iff (by omega) _ _ _).1 hv)))
def valRelation (hd : 0<d) (dummy : ScanState) (t p : GridPos b d) (dir : Direction) :
    Ctrl (2*d) ScanState → Ctrl (2*d) ScanState → Prop :=
  validatorEdge (fun i q β => update dir q (actualTags d hd i,β)) (posArray t) (posArray p) (scanAccept dir) dummy
def gridValEdge (hd : 0<d) (dummy : ScanState) (u v : ValidatorVertex b d) : Prop :=
  u.current=v.current ∧ u.proposed=v.proposed ∧ u.direction=v.direction ∧
    valRelation hd dummy u.current u.proposed u.direction u.ctrl v.ctrl
theorem valRelation_bounded (hd : 0<d) (dummy : ScanState) (t p : GridPos b d) (dir : Direction)
    (u v : Ctrl (2*d) ScanState) (h : valRelation hd dummy t p dir u v) : bounded u ∧ bounded v := by
  have h1 : bounded u := by
    intro i
    rcases h with h | h
    · obtain ⟨β,hβ⟩ := h
      obtain ⟨_,_,ht,_,_,_,_⟩ := hβ i
      exact ht
    · rw [(h i).1]; omega
  exact ⟨h1,fun i => le_trans (validator_decreases _ _ _ _ _ _ _ h i).le (h1 i)⟩
theorem gridValEarlier (hd : 0<d) (dummy : ScanState) (u v : ValidatorVertex b d) (h : gridValEdge hd dummy u v) :
    nodeEarlier (.validator v : GridNode b d k) (.validator u) := by
  obtain ⟨h1,h2,h3,h4⟩ := h
  have he := actual_validator_edge_order (by omega : 0<2*d) u.direction (actualTags d hd)
    (posArray u.current) (posArray u.proposed) dummy u.ctrl v.ctrl (valRole u.direction) h4
  change earlier (validatorLabel (posArray v.current) (posArray v.proposed) v.ctrl (valRole v.direction))
    (validatorLabel (posArray u.current) (posArray u.proposed) u.ctrl (valRole u.direction))
  rw [← h1,← h2,← h3]
  exact he
noncomputable def extendedSel (sel : GridNode b d k→Prop) (t p : GridPos b d) (dir : Direction)
    (u : Ctrl (2*d) ScanState) : Prop := by
  classical
  exact if h : bounded u then sel (.validator ⟨t,p,dir,u,h⟩) else True
theorem extendedSel_eq (sel : GridNode b d k→Prop) (t p : GridPos b d) (dir : Direction)
    (u : Ctrl (2*d) ScanState) (hu : bounded u) :
    extendedSel sel t p dir u ↔ sel (.validator ⟨t,p,dir,u,hu⟩) := by
  unfold extendedSel
  rw [dif_pos hu]
theorem grid_validator_nor (hb : 2≤b) (hd : 0<d) (J : Direction→Fin k→Fin k→Prop) (dummy : ScanState)
    (sel : GridNode b d k → Prop) (h : Greedy nodeEarlier (BridgeEdge J gridBlock (gridValEdge hd dummy)) sel)
    (t p : GridPos b d) (dir : Direction) (u : Ctrl (2*d) ScanState) :
    extendedSel sel t p dir u ↔ ¬∃ v, valRelation hd dummy t p dir u v ∧ extendedSel sel t p dir v := by
  classical
  by_cases hu : bounded u
  · rw [extendedSel_eq sel t p dir u hu,h]
    constructor
    · intro hn
      rintro ⟨v,hv,hs⟩
      have hvb := (valRelation_bounded hd dummy t p dir u v hv).2
      let uv : ValidatorVertex b d := ⟨t,p,dir,u,hu⟩
      let vv : ValidatorVertex b d := ⟨t,p,dir,v,hvb⟩
      have he : gridValEdge hd dummy uv vv := ⟨rfl,rfl,rfl,hv⟩
      exact hn ⟨.validator vv,gridValEarlier hd dummy uv vv he,Or.inl (.internal uv vv he),
        (extendedSel_eq sel t p dir v hvb).1 hs⟩
    · intro hn
      rintro ⟨w,he,hw,hs⟩
      rcases hw with hw | hw
      · cases hw with
        | internal u' v' hv =>
          obtain ⟨h1,h2,h3,h4⟩ := hv
          have hvb := v'.bound
          exact hn ⟨v'.ctrl,h4,(extendedSel_eq sel t p dir v'.ctrl hvb).2 (by
            cases v'; simp_all)⟩
      · cases hw with
        | block1 q =>
          exact (actual_orderConditions hb hd (k:=k)).asymm ((actual_orderConditions hb hd (k:=k)).block1 q) he
        | block2 q =>
          exact (actual_orderConditions hb hd (k:=k)).asymm ((actual_orderConditions hb hd (k:=k)).block2 q) he
        | internal v' u' hv =>
          exact earlier_asymm (gridValEarlier (k:=k) hd dummy _ _ hv) he
  · unfold extendedSel
    rw [dif_neg hu,true_iff]
    rintro ⟨v,hv,_⟩
    exact hu (valRelation_bounded hd dummy t p dir u v hv).1
theorem restricted_validator_greedy (hb : 2≤b) (hd : 0<d) (J : Direction→Fin k→Fin k→Prop) (dummy : ScanState)
    (sel : GridNode b d k→Prop) (h : Greedy nodeEarlier (BridgeEdge J gridBlock (gridValEdge hd dummy)) sel)
    (t p : GridPos b d) (dir : Direction) :
    validatorGreedy (fun a b => stateCode a < stateCode b)
      (fun i q β => update dir q (actualTags d hd i,β)) (posArray t) (posArray p)
      (scanAccept dir) dummy (extendedSel sel t p dir) := by
  intro u
  rw [grid_validator_nor hb hd J dummy sel h t p dir u]
  constructor
  · intro hn; rintro ⟨v,he,hv,hs⟩
    rcases hv with hv | hv
    · exact hn ⟨v,hv,hs⟩
    · exact ctrl_first_not_earlier (by omega : 0<2*d) _ v u
        (validator_decreases _ _ _ _ _ _ _ hv ⟨0,by omega⟩) he
  · intro hn; rintro ⟨v,hv,hs⟩
    exact hn ⟨v,ctrl_first_earlier (by omega : 0<2*d) _ v u
      (validator_decreases _ _ _ _ _ _ _ hv ⟨0,by omega⟩),Or.inl hv,hs⟩
theorem actual_blocker (hb : 2≤b) (hd : 0<d) (J : Direction→Fin k→Fin k→Prop) (dummy : ScanState)
    (sel : GridNode b d k→Prop) (h : Greedy nodeEarlier (BridgeEdge J gridBlock (gridValEdge hd dummy)) sel)
    (q : GridProposal b d k) :
    sel (.validator (gridBlock q)) ↔ ¬validProposal gridPred q := by
  have hg := restricted_validator_greedy hb hd J dummy sel h q.current q.proposed q.direction
  have hv := exact_concrete_validator hb d hd _ q.direction q.current.1.val q.current.2.val
    q.proposed.1.val q.proposed.2.val q.current.1.property q.current.2.property
    q.proposed.1.property q.proposed.2.property dummy _ hg
  have hbound : bounded (coherent (2*d) (2*d+1) (true,.prefix)) := fun _ => le_rfl
  rw [extendedSel_eq _ _ _ _ _ hbound] at hv
  change sel (.validator (gridBlock q)) ↔ ¬_ at hv
  rw [show validProposal gridPred q ↔ directionValid q.direction q.current q.proposed from
      gridPred_iff (by omega) _ _ _]
  cases q with
  | mk t p dir z => cases dir <;> exact hv
theorem full_grid_bridge_equivalence (hb : 2≤b) (hd : 0<d) (J : Direction→Fin k→Fin k→Prop) (dummy : ScanState)
    (sel : GridNode b d k→Prop) (h : Greedy nodeEarlier (BridgeEdge J gridBlock (gridValEdge hd dummy)) sel)
    (original : Cand (GridPos b d) (Fin k)→Prop) (horig : Greedy candEarlier (logicalEdge gridPred J) original) :
    ∀ c, sel (.cand c) ↔ original c :=
  exact_bridge_simulation gridPred J gridBlock (gridValEdge hd dummy) nodeEarlier candEarlier sel h
    (actual_orderConditions hb hd) (actual_blocker hb hd J dummy sel h)
    (cand_wellFounded (by omega) k) original horig
end Sharp

#print axioms Sharp.GridProposal
#print axioms Sharp.bounded
#print axioms Sharp.ValidatorVertex
#print axioms Sharp.GridNode
#print axioms Sharp.posArray
#print axioms Sharp.posArray_list
#print axioms Sharp.gridBlock
#print axioms Sharp.valRole
#print axioms Sharp.nodeLabel
#print axioms Sharp.nodeEarlier
#print axioms Sharp.fullLengths
#print axioms Sharp.actual_orderConditions
#print axioms Sharp.valRelation
#print axioms Sharp.gridValEdge
#print axioms Sharp.valRelation_bounded
#print axioms Sharp.gridValEarlier
#print axioms Sharp.extendedSel
#print axioms Sharp.extendedSel_eq
#print axioms Sharp.grid_validator_nor
#print axioms Sharp.restricted_validator_greedy
#print axioms Sharp.actual_blocker
#print axioms Sharp.full_grid_bridge_equivalence
