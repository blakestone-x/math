import Mathlib.Tactic
namespace Sharp
set_option linter.unnecessarySimpa false
variable {b : ℕ}
structure Label (b : ℕ) where
  actual : Fin b
  aux : ℕ
  phase : ℕ
deriving DecidableEq
def localLess (x y : Label b) : Prop :=
  x.actual < y.actual ∨ x.actual=y.actual ∧ (x.aux < y.aux ∨ x.aux=y.aux ∧ x.phase<y.phase)
def encodeAux (x p : Fin b) : ℕ := if x=p then b else p.val
def decodeAux (x : Fin b) (a : ℕ) : ℕ := if a=b then x.val else a
theorem encode_aux_le (x p : Fin b) : encodeAux x p ≤ b := by
  unfold encodeAux
  split
  · exact le_rfl
  · exact p.isLt.le
theorem decode_encode (x p : Fin b) : decodeAux x (encodeAux x p) = p.val := by
  unfold decodeAux encodeAux
  by_cases h : x=p
  · simp [h]
  · simp [h,p.isLt.ne]
theorem sentinel_iff (x p : Fin b) : encodeAux x p=b ↔ x=p := by
  by_cases h : x=p <;> simp [encodeAux,h,p.isLt.ne]
def candidateDigits (P : ℕ) (xs : List (Fin b)) : List (Label b) :=
  xs.map (fun x => ⟨x,b,P⟩)
def queryDigits (P : ℕ) (xs ps : List (Fin b)) : List (Label b) :=
  List.zipWith (fun x p => ⟨x,encodeAux x p,P⟩) xs ps
theorem candidate_order (P : ℕ) (xs ys : List (Fin b)) (h : List.Lex (· < ·) xs ys) :
    List.Lex localLess (candidateDigits P xs) (candidateDigits P ys) := by
  induction h with
  | nil => simpa [candidateDigits] using List.Lex.nil
  | rel h => exact List.Lex.rel (Or.inl h)
  | cons h ih => exact List.Lex.cons ih
theorem same_query_candidate (P : ℕ) (xs : List (Fin b)) :
    queryDigits P xs xs = candidateDigits P xs := by
  induction xs <;> simp [queryDigits,candidateDigits,encodeAux, *]
theorem predecessor_before_query (P : ℕ) (xs ps : List (Fin b))
    (hl : xs.length=ps.length) (h : List.Lex (· < ·) ps xs) :
    List.Lex localLess (candidateDigits P ps) (queryDigits P xs ps) := by
  induction h with
  | nil => simp at hl
  | rel h => exact List.Lex.rel (Or.inl h)
  | cons h ih =>
    simp only [List.length_cons,Nat.add_right_cancel_iff] at hl
    simpa only [candidateDigits,queryDigits,List.map_cons,List.zipWith_cons_cons,encodeAux,if_pos rfl] using
      List.Lex.cons (ih hl) (a := ⟨_,b,P⟩)
theorem query_before_candidate_digits (P : ℕ) (xs ps : List (Fin b))
    (hl : xs.length=ps.length) (hne : xs≠ps) :
    List.Lex localLess (queryDigits P xs ps) (candidateDigits P xs) := by
  induction xs generalizing ps with
  | nil => cases ps <;> simp_all
  | cons x xs ih =>
    cases ps with
    | nil => simp at hl
    | cons p ps =>
      by_cases he : x=p
      · subst p
        have htail : xs≠ps := by intro h; exact hne (by rw [h])
        simp only [List.length_cons,Nat.add_right_cancel_iff] at hl
        simpa [queryDigits,candidateDigits,encodeAux] using List.Lex.cons (a:=Label.mk x b P) (ih ps hl htail)
      · exact List.Lex.rel (Or.inr ⟨rfl,Or.inl (by simpa [encodeAux,he] using p.isLt)⟩)
def Position (b : ℕ) := List (Fin b)
structure VertexLabel (b : ℕ) where
  digits : List (Label b)
  role : ℕ
def earlier (x y : VertexLabel b) : Prop :=
  List.Lex localLess x.digits y.digits ∨ x.digits=y.digits ∧ x.role<y.role
def candidate (P : ℕ) (t : Position b) (r : ℕ) : VertexLabel b := ⟨candidateDigits P t,r⟩
def query (P : ℕ) (t p : Position b) (r : ℕ) : VertexLabel b := ⟨queryDigits P t p,r⟩
theorem candidate_before_query (P : ℕ) (t p : Position b) (cr br : ℕ)
    (hl : t.length=p.length) (h : List.Lex (· < ·) p t) :
    earlier (candidate P p cr) (query P t p br) :=
  Or.inl (predecessor_before_query P t p hl h)
theorem query_before_current (P : ℕ) (t p : Position b) (cr br : ℕ)
    (hl : t.length=p.length) (hrole : br<cr) :
    earlier (query P t p br) (candidate P t cr) := by
  by_cases he : t=p
  · subst p
    exact Or.inr ⟨same_query_candidate P t,hrole⟩
  · exact Or.inl (query_before_candidate_digits P t p hl he)
theorem first_query_before_second (P : ℕ) (t p : Position b) (r1 r2 : ℕ) (h : r1<r2) :
    earlier (query P t p r1) (query P t p r2) := Or.inr ⟨rfl,h⟩
theorem validation_before_query (s P : ℕ) (t p : Position b) (vr br : ℕ)
    (hs : s<P) (hn : t≠[]) (hl : t.length=p.length) :
    earlier (query s t p vr) (query P t p br) := by
  cases t with
  | nil => contradiction
  | cons x xs =>
    cases p with
    | nil => simp at hl
    | cons y ys =>
      exact Or.inl (List.Lex.rel (Or.inr ⟨rfl,Or.inr ⟨rfl,hs⟩⟩))
end Sharp

#print axioms Sharp.Label
#print axioms Sharp.localLess
#print axioms Sharp.encodeAux
#print axioms Sharp.decodeAux
#print axioms Sharp.encode_aux_le
#print axioms Sharp.decode_encode
#print axioms Sharp.sentinel_iff
#print axioms Sharp.candidateDigits
#print axioms Sharp.queryDigits
#print axioms Sharp.candidate_order
#print axioms Sharp.same_query_candidate
#print axioms Sharp.predecessor_before_query
#print axioms Sharp.query_before_candidate_digits
#print axioms Sharp.Position
#print axioms Sharp.VertexLabel
#print axioms Sharp.earlier
#print axioms Sharp.candidate
#print axioms Sharp.query
#print axioms Sharp.candidate_before_query
#print axioms Sharp.query_before_current
#print axioms Sharp.first_query_before_second
#print axioms Sharp.validation_before_query
