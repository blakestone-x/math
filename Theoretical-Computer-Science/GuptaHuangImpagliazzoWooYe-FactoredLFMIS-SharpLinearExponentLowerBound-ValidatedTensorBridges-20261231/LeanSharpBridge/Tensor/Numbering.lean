import Tensor.Greedy
namespace Sharp
namespace Tensor
variable {b d k m : ℕ}
theorem stateCode_injective : Function.Injective stateCode := by
  intro a b h
  rcases a with ⟨a,s⟩; rcases b with ⟨b,t⟩
  cases a <;> cases b <;> cases s <;> cases t <;> simp [stateCode] at *
theorem phaseCode_injective : Function.Injective phaseCode := by
  intro u v h
  have hu := stateCode_lt u.state
  have hv := stateCode_lt v.state
  unfold phaseCode at h
  have he1 : u.stage=v.stage := by omega
  have he2 : stateCode u.state=stateCode v.state := by omega
  have he3 := stateCode_injective he2
  cases u; cases v; simp_all
theorem phaseLabel_inj (p p' : LocalPhase m)
    (he : (match p with | none=>primary m | some c=>phaseCode ⟨c.1.val,c.2⟩) =
      (match p' with | none=>primary m | some c=>phaseCode ⟨c.1.val,c.2⟩)) : p=p' := by
  cases p with
  | none =>
    cases p' with
    | none => rfl
    | some c =>
      exact False.elim ((ne_of_lt (bounded_phase_lt ⟨c.1.val,c.2⟩ (by change c.1.val≤m+1; have := c.1.isLt; omega))) he.symm)
  | some c =>
    cases p' with
    | none => exact False.elim ((ne_of_lt (bounded_phase_lt ⟨c.1.val,c.2⟩ (by change c.1.val≤m+1; have := c.1.isLt; omega))) he)
    | some e =>
      have h := phaseCode_injective he
      exact congrArg some (Prod.ext (Fin.ext (congrArg Control.stage h)) (congrArg Control.state h))
theorem localLabel_injective : Function.Injective (localLabel : Local b m→Label b) := by
  intro x y h
  have h1 := congrArg Label.actual h
  have h2 := congrArg Label.aux h
  have h3 := congrArg Label.phase h
  change x.actual=y.actual at h1
  change encodeAux x.actual x.proposed=encodeAux y.actual y.proposed at h2
  rw [← h1] at h2
  have hd := congrArg (decodeAux x.actual) h2
  rw [decode_encode,decode_encode] at hd
  exact local_ext h1 (Fin.ext hd) (phaseLabel_inj _ _ h3)
theorem valRole_lt (dir : Direction) : valRole dir<4 := by cases dir <;> decide
theorem valRole_injective : Function.Injective valRole := by intro x y h; cases x <;> cases y <;> simp [valRole] at *
theorem queryRole_inj {k : ℕ} (dir dir' : Direction) (z z' : Fin k) (s s' : Bool)
    (h : queryRole dir z s=queryRole dir' z' s') : dir=dir' ∧ z=z' ∧ s=s' := by
  have hz := z.isLt
  have hz' := z'.isLt
  have hval : valRole dir=valRole dir' ∧ z.val=z'.val ∧ s=s' := by
    cases dir <;> cases dir' <;> cases s <;> cases s' <;>
      simp [queryRole,valRole] at h ⊢ <;> omega
  exact ⟨valRole_injective hval.1,Fin.ext hval.2.1,hval.2.2⟩
theorem roleCode_injective : Function.Injective (roleCode : Role k→ℕ) := by
  intro x y h
  cases x with
  | cand z =>
    cases y with
    | cand z' => simp only [roleCode,candidateRole,Nat.add_left_cancel_iff] at h; exact congrArg Role.cand (Fin.ext h)
    | first dir z' => exact False.elim ((ne_of_lt (query_role_lt dir z' z false)) h.symm)
    | second dir z' => exact False.elim ((ne_of_lt (query_role_lt dir z' z true)) h.symm)
    | validator dir =>
      have hz := z.isLt
      simp only [roleCode,candidateRole] at h
      omega
  | first dir z =>
    cases y with
    | cand z' => exact False.elim ((ne_of_lt (query_role_lt dir z z' false)) h)
    | first dir' z' =>
      obtain ⟨rfl,rfl,_⟩ := queryRole_inj dir dir' z z' false false h
      rfl
    | second dir' z' =>
      have hh := (queryRole_inj dir dir' z z' false true h).2.2
      contradiction
    | validator dir' =>
      have hl := query_role_lt dir z z false
      have hz := z.isLt
      simp only [roleCode,candidateRole] at h hl
      omega
  | second dir z =>
    cases y with
    | cand z' => exact False.elim ((ne_of_lt (query_role_lt dir z z' true)) h)
    | first dir' z' =>
      have hh := (queryRole_inj dir dir' z z' true false h).2.2
      contradiction
    | second dir' z' =>
      obtain ⟨rfl,rfl,_⟩ := queryRole_inj dir dir' z z' true true h
      rfl
    | validator dir' =>
      have hl := query_role_lt dir z z true
      have hz := z.isLt
      simp only [roleCode,candidateRole] at h hl
      omega
  | validator dir =>
    cases y with
    | cand z =>
      have hz := z.isLt
      simp only [roleCode,candidateRole] at h
      omega
    | first dir' z =>
      have hl := query_role_lt dir' z z false
      have hz := z.isLt
      simp only [roleCode,candidateRole] at h hl
      omega
    | second dir' z =>
      have hl := query_role_lt dir' z z true
      have hz := z.isLt
      simp only [roleCode,candidateRole] at h hl
      omega
    | validator dir' => simp only [roleCode,Nat.add_left_cancel_iff] at h; exact congrArg Role.validator (valRole_injective h)
theorem ambientLabel_injective : Function.Injective (ambientLabel : Ambient b d k→VertexLabel b) := by
  intro x y h
  have h1 := congrArg VertexLabel.digits h
  have h2 := congrArg VertexLabel.role h
  change List.ofFn (fun i => localLabel (x.digits i))=List.ofFn (fun i => localLabel (y.digits i)) at h1
  have he := List.ofFn_injective h1
  exact ambient_ext (funext (fun i => localLabel_injective (congrFun he i))) (roleCode_injective h2)
instance : Std.Trichotomous (localLess (b:=b)) where
  trichotomous x y h h' := by
    have he : x.actual=y.actual := le_antisymm (le_of_not_gt (fun hl => h' (Or.inl hl))) (le_of_not_gt (fun hl => h (Or.inl hl)))
    have ha : x.aux=y.aux := le_antisymm (le_of_not_gt (fun hl => h' (Or.inr ⟨he.symm,Or.inl hl⟩)))
      (le_of_not_gt (fun hl => h (Or.inr ⟨he,Or.inl hl⟩)))
    have hp : x.phase=y.phase := le_antisymm (le_of_not_gt (fun hl => h' (Or.inr ⟨he.symm,Or.inr ⟨ha.symm,hl⟩⟩)))
      (le_of_not_gt (fun hl => h (Or.inr ⟨he,Or.inr ⟨ha,hl⟩⟩)))
    cases x; cases y; simp_all
theorem ambient_total (x y : Ambient b d k) (hne : x≠y) : ambientEarlier x y ∨ ambientEarlier y x := by
  haveI : Std.Trichotomous (List.Lex (localLess (b:=b))) := List.Lex.trichotomous _
  rcases trichotomous (r:=List.Lex (localLess (b:=b))) (ambientLabel x).digits (ambientLabel y).digits with h | he | h
  · exact Or.inl (Or.inl h)
  · rcases lt_trichotomy (ambientLabel x).role (ambientLabel y).role with h | hr | h
    · exact Or.inl (Or.inr ⟨he,h⟩)
    · exfalso
      apply hne
      apply ambientLabel_injective
      cases h1 : ambientLabel x
      cases h2 : ambientLabel y
      rw [h1,h2] at he hr
      simp_all
    · exact Or.inr (Or.inr ⟨he.symm,h⟩)
  · exact Or.inr (Or.inl h)
end Tensor
end Sharp

#print axioms Sharp.Tensor.stateCode_injective
#print axioms Sharp.Tensor.phaseCode_injective
#print axioms Sharp.Tensor.phaseLabel_inj
#print axioms Sharp.Tensor.localLabel_injective
#print axioms Sharp.Tensor.valRole_lt
#print axioms Sharp.Tensor.valRole_injective
#print axioms Sharp.Tensor.queryRole_inj
#print axioms Sharp.Tensor.roleCode_injective
#print axioms Sharp.Tensor.ambientLabel_injective
#print axioms Sharp.Tensor.ambient_total
