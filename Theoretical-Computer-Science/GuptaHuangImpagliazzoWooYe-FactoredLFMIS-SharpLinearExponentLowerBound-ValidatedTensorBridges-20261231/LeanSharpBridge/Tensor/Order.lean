import Tensor.Realization
namespace Sharp
namespace Tensor
variable {b d k : ℕ}
def localLabel (x : Local b m) : Label b :=
  ⟨x.actual,encodeAux x.actual x.proposed,
    match x.phase with
    | none => primary m
    | some c => phaseCode ⟨c.1.val,c.2⟩⟩
def roleCode : Role k → ℕ
  | .cand z => candidateRole k z
  | .first dir z => queryRole dir z false
  | .second dir z => queryRole dir z true
  | .validator dir => 9*k+valRole dir
def ambientLabel (v : Ambient b d k) : VertexLabel b :=
  ⟨List.ofFn (fun i => localLabel (v.digits i)),roleCode v.role⟩
def ambientEarlier (u v : Ambient b d k) : Prop := earlier (ambientLabel u) (ambientLabel v)
theorem embed_digits_eq (n : GridNode b d k) :
    (ambientLabel (embed n)).digits = (nodeLabel n).digits := by
  cases n with
  | cand c =>
    simp only [ambientLabel,embed,primaryLocal,localLabel,nodeLabel,candLabel,candidate,candidateDigits]
    rw [← posArray_list]
    simp [List.map_ofFn,Function.comp_def,encodeAux]
  | first q =>
    simp only [ambientLabel,embed,primaryLocal,localLabel,nodeLabel,query,queryDigits]
    rw [← posArray_list q.current,← posArray_list q.proposed,zip_ofFn]
  | second q =>
    simp only [ambientLabel,embed,primaryLocal,localLabel,nodeLabel,query,queryDigits]
    rw [← posArray_list q.current,← posArray_list q.proposed,zip_ofFn]
  | validator v =>
    simp [ambientLabel,embed,validatorLocal,localLabel,ctrlPhase,nodeLabel,validatorLabel]
def isValidator : GridNode b d k → Prop
  | .validator _ => True
  | _ => False
instance (n : GridNode b d k) : Decidable (isValidator n) := by cases n <;> simp [isValidator] <;> infer_instance
theorem role_embed (n : GridNode b d k) :
    (ambientLabel (embed n)).role = (nodeLabel n).role + if isValidator n then 9*k else 0 := by
  classical
  cases n <;> simp [ambientLabel,embed,roleCode,nodeLabel,candLabel,candidate,query,validatorLabel,isValidator,Nat.add_comm]
theorem bounded_phase_lt (u : Control ScanState) (hu : u.stage≤m+1) : phaseCode u<primary m := by
  have hq := stateCode_lt u.state
  unfold phaseCode primary
  omega
theorem ofFn_head {m : ℕ} {A : Type*} (hm : 0<m) (f : Fin m→A) :
    (List.ofFn f).head?=some (f ⟨0,hm⟩) := by
  cases m with
  | zero => omega
  | succ m => simp [List.ofFn_succ]
theorem primary_validator_digits_ne (hd : 0<d) (n n' : GridNode b d k)
    (hn : isValidator n) (hn' : ¬isValidator n') : (nodeLabel n).digits≠(nodeLabel n').digits := by
  intro he
  rw [← embed_digits_eq,← embed_digits_eq] at he
  have he' : localLabel ((embed n).digits ⟨0,by omega⟩) =
      localLabel ((embed n').digits ⟨0,by omega⟩) := by
    have hh := congrArg (fun l : List (Label b) => l.head?) he
    change (List.ofFn (fun i => localLabel ((embed n).digits i))).head? =
      (List.ofFn (fun i => localLabel ((embed n').digits i))).head? at hh
    rw [ofFn_head (by omega : 0<2*d),ofFn_head (by omega : 0<2*d),Option.some.injEq] at hh
    exact hh
  cases n with
  | cand c => contradiction
  | first q => contradiction
  | second q => contradiction
  | validator v =>
    have hlt := bounded_phase_lt (v.ctrl ⟨0,by omega⟩) (v.bound ⟨0,by omega⟩)
    have hphase := congrArg Label.phase he'
    cases n' with
    | validator v' => exact hn' trivial
    | cand c => exact (ne_of_lt hlt) hphase
    | first q => exact (ne_of_lt hlt) hphase
    | second q => exact (ne_of_lt hlt) hphase
theorem same_validator_kind (hd : 0<d) (n n' : GridNode b d k)
    (he : (nodeLabel n).digits=(nodeLabel n').digits) : isValidator n ↔ isValidator n' := by
  constructor
  · intro h; by_contra hn; exact primary_validator_digits_ne hd n n' h hn he
  · intro h; by_contra hn; exact primary_validator_digits_ne hd n' n h hn he.symm
theorem ambient_order_exact (hd : 0<d) (n n' : GridNode b d k) :
    ambientEarlier (embed n) (embed n') ↔ nodeEarlier n n' := by
  classical
  unfold ambientEarlier nodeEarlier earlier
  rw [embed_digits_eq,embed_digits_eq,role_embed,role_embed]
  apply or_congr Iff.rfl
  constructor
  · rintro ⟨he,hr⟩
    refine ⟨he,?_⟩
    have hk := same_validator_kind hd n n' he
    by_cases h : isValidator n
    · simp [h,hk.1 h] at hr; exact hr
    · have h' : ¬isValidator n' := fun hn => h (hk.2 hn)
      simp [h,h'] at hr; exact hr
  · rintro ⟨he,hr⟩
    refine ⟨he,?_⟩
    have hk := same_validator_kind hd n n' he
    by_cases h : isValidator n
    · simp [h,hk.1 h,hr]
    · have h' : ¬isValidator n' := fun hn => h (hk.2 hn)
      simp [h,h',hr]
theorem restrict_ambient_greedy (hd : 0<d) (J : Direction→Fin k→Fin k→Prop) (dummy : ScanState)
    (sel : Ambient b d k→Prop) (h : Greedy ambientEarlier (ambientEdge hd J dummy) sel) :
    Greedy nodeEarlier (BridgeEdge J gridBlock (gridValEdge hd dummy)) (fun n=>sel (embed n)) := by
  intro n
  dsimp only
  rw [h]
  constructor
  · intro hn
    rintro ⟨w,he,hw,hs⟩
    exact hn ⟨embed w,(ambient_order_exact hd w n).2 he,
      hw.imp ((ambient_edge_exact hd J dummy n w).2) ((ambient_edge_exact hd J dummy w n).2),hs⟩
  · intro hn
    rintro ⟨w,he,hw,hs⟩
    rcases hw with hw | hw
    · obtain ⟨a,c,ha,hc,hac⟩ := ambient_realizes hd J dummy _ _ hw
      have ha' := embed_injective ha
      subst a
      exact hn ⟨c,(ambient_order_exact hd c n).1 (hc ▸ he),Or.inl hac,hc ▸ hs⟩
    · obtain ⟨a,c,ha,hc,hac⟩ := ambient_realizes hd J dummy _ _ hw
      have hc' := embed_injective hc
      subst c
      exact hn ⟨a,(ambient_order_exact hd a n).1 (ha ▸ he),Or.inr hac,ha ▸ hs⟩
theorem ambient_grid_simulation (hb : 2≤b) (hd : 0<d) (J : Direction→Fin k→Fin k→Prop) (dummy : ScanState)
    (sel : Ambient b d k→Prop) (h : Greedy ambientEarlier (ambientEdge hd J dummy) sel)
    (orig : Cand (GridPos b d) (Fin k)→Prop) (horig : Greedy candEarlier (logicalEdge gridPred J) orig) :
    ∀ c, sel (embed (.cand c)) ↔ orig c :=
  full_grid_bridge_equivalence hb hd J dummy _ (restrict_ambient_greedy hd J dummy sel h) orig horig
end Tensor
end Sharp

#print axioms Sharp.Tensor.localLabel
#print axioms Sharp.Tensor.roleCode
#print axioms Sharp.Tensor.ambientLabel
#print axioms Sharp.Tensor.ambientEarlier
#print axioms Sharp.Tensor.embed_digits_eq
#print axioms Sharp.Tensor.isValidator
#print axioms Sharp.Tensor.role_embed
#print axioms Sharp.Tensor.bounded_phase_lt
#print axioms Sharp.Tensor.ofFn_head
#print axioms Sharp.Tensor.primary_validator_digits_ne
#print axioms Sharp.Tensor.same_validator_kind
#print axioms Sharp.Tensor.ambient_order_exact
#print axioms Sharp.Tensor.restrict_ambient_greedy
#print axioms Sharp.Tensor.ambient_grid_simulation
