import Benso.Trees
namespace Benso
universe u v
variable {V : Type u} {T : Type v}
inductive Context (V : Type u) (T : Type v) where
  | hole : V → Context V T
  | branch : V → List (Tree V T) → Context V T → List (Tree V T) → Context V T
def outer : Context V T → V
  | .hole A => A
  | .branch A _ _ _ => A
def inner : Context V T → V
  | .hole A => A
  | .branch _ _ c _ => inner c
def plug : Context V T → Tree V T → Tree V T
  | .hole _, t => t
  | .branch A l c r, t => .node A (l ++ plug c t :: r)
def leftYield : Context V T → List T
  | .hole _ => []
  | .branch _ l c _ => l.flatMap yield ++ leftYield c
def rightYield : Context V T → List T
  | .hole _ => []
  | .branch _ _ c r => rightYield c ++ r.flatMap yield
def validContext (P : Grammar V T) : Context V T → Prop
  | .hole _ => True
  | .branch A l c r => P A (l.map symbol ++ Sum.inl (outer c) :: r.map symbol) ∧
        (∀ t ∈ l, valid P t) ∧ validContext P c ∧ (∀ t ∈ r, valid P t)
theorem plug_symbol (c : Context V T) (t : Tree V T)
    (h : symbol t = Sum.inl (inner c)) : symbol (plug c t) = Sum.inl (outer c) := by
  cases c <;> simp [plug,outer,inner,symbol] at *; assumption
theorem plug_yield (c : Context V T) (t : Tree V T) :
    yield (plug c t) = leftYield c ++ yield t ++ rightYield c := by
  induction c with
  | hole A => simp [plug,leftYield,rightYield]
  | branch A l c r ih => simp [plug,leftYield,rightYield,ih,List.append_assoc]
theorem plug_valid (P : Grammar V T) (c : Context V T) (t : Tree V T)
    (ht : valid P t) (hs : symbol t = Sum.inl (inner c)) (hc : validContext P c) :
    valid P (plug c t) := by
  induction c with
  | hole A => exact ht
  | branch A l c r ih =>
    rcases hc with ⟨hp,hl,hc,hr⟩
    simp only [plug, valid_node,List.map_append,List.map_cons,plug_symbol c t hs]
    refine ⟨hp, ?_⟩
    intro z hz
    simp only [List.mem_append,List.mem_cons] at hz
    rcases hz with hz | rfl | hz
    · exact hl _ hz
    · exact ih hs hc
    · exact hr _ hz
def cycleContext (P : Grammar V T) (A : V) (u v : List T) : Prop :=
  ∃ c : Context V T, validContext P c ∧ outer c = A ∧ inner c = A ∧ leftYield c = u ∧ rightYield c = v
theorem cycle_wrap (P : Grammar V T) (A : V) (u v : List T)
    (hc : cycleContext P A u v) (t : Tree V T) (ht : valid P t)
    (hs : symbol t = Sum.inl A) : ∃ t', valid P t' ∧ symbol t' = Sum.inl A ∧ yield t' = u ++ yield t ++ v := by
  obtain ⟨c,hc,ho,hi,hu,hv⟩ := hc
  have hs' : symbol t = Sum.inl (inner c) := hi ▸ hs
  refine ⟨plug c t,plug_valid P c t ht hs' hc, ?_, ?_⟩
  · rw [plug_symbol c t hs',ho]
  · rw [plug_yield,hu,hv]
def compose : Context V T → Context V T → Context V T
  | .hole _, c' => c'
  | .branch A l c r, c' => .branch A l (compose c c') r
theorem compose_outer (c c' : Context V T) (h : inner c = outer c') :
    outer (compose c c') = outer c := by cases c <;> simp [compose,outer,inner] at *; exact h.symm
theorem compose_inner (c c' : Context V T) : inner (compose c c') = inner c' := by
  induction c <;> simp [compose,inner, *]
theorem compose_left (c c' : Context V T) : leftYield (compose c c') = leftYield c ++ leftYield c' := by
  induction c <;> simp [compose,leftYield, *,List.append_assoc]
theorem compose_right (c c' : Context V T) : rightYield (compose c c') = rightYield c' ++ rightYield c := by
  induction c <;> simp [compose,rightYield, *,List.append_assoc]
theorem compose_valid (P : Grammar V T) (c c' : Context V T) (h : inner c = outer c')
    (hc : validContext P c) (hc' : validContext P c') : validContext P (compose c c') := by
  induction c with
  | hole A => exact hc'
  | branch A l c r ih =>
    rcases hc with ⟨hp,hl,hc,hr⟩
    simp only [compose,validContext,compose_outer c c' h]
    exact ⟨hp,hl,ih h hc,hr⟩
theorem cycle_empty (P : Grammar V T) (A : V) : cycleContext P A [] [] :=
  ⟨.hole A,trivial,rfl,rfl,rfl,rfl⟩
theorem cycle_comp (P : Grammar V T) (A : V) (u v u' v' : List T)
    (h : cycleContext P A u v) (h' : cycleContext P A u' v') :
    cycleContext P A (u ++ u') (v' ++ v) := by
  obtain ⟨c,hc,ho,hi,hu,hv⟩ := h
  obtain ⟨c',hc',ho',hi',hu',hv'⟩ := h'
  have he := hi.trans ho'.symm
  refine ⟨compose c c',compose_valid P c c' he hc hc', (compose_outer c c' he).trans ho,
    (compose_inner c c').trans hi', ?_, ?_⟩
  · rw [compose_left,hu,hu']
  · rw [compose_right,hv,hv']
end Benso

#print axioms Benso.Context
#print axioms Benso.outer
#print axioms Benso.inner
#print axioms Benso.plug
#print axioms Benso.leftYield
#print axioms Benso.rightYield
#print axioms Benso.validContext
#print axioms Benso.plug_symbol
#print axioms Benso.plug_yield
#print axioms Benso.plug_valid
#print axioms Benso.cycleContext
#print axioms Benso.cycle_wrap
#print axioms Benso.compose
#print axioms Benso.compose_outer
#print axioms Benso.compose_inner
#print axioms Benso.compose_left
#print axioms Benso.compose_right
#print axioms Benso.compose_valid
#print axioms Benso.cycle_empty
#print axioms Benso.cycle_comp
