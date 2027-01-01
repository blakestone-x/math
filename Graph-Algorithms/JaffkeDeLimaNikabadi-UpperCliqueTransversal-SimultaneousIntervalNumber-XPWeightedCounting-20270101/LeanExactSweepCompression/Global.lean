import Local
open scoped BigOperators
namespace SimultaneousUCT
variable {V T : Type*} [DecidableEq V] [DecidableEq T]
abbrev FullState (V T : Type*) := T→FullType V
abbrev SmallState (V T : Type*) := T→Small V
def compressState (s : FullState V T) : SmallState V T := fun t=>compress (s t)
def fullSelectG (r : V→ℤ) (t : T) (v : V) (s : FullState V T) : Option (FullState V T) :=
  (fullSelect r v (s t)).map (Function.update s t)
def smallSelectG (r : V→ℤ) (t : T) (v : V) (s : SmallState V T) : Option (SmallState V T) :=
  (smallSelect r v (s t)).map (Function.update s t)
def fullExpireG (t : T) (v : V) (s : FullState V T) : Option (FullState V T) :=
  (fullExpire v (s t)).map (Function.update s t)
def smallExpireG (t : T) (v : V) (s : SmallState V T) : Option (SmallState V T) :=
  (smallExpire v (s t)).map (Function.update s t)
omit [DecidableEq V] in
theorem compress_update (s : FullState V T) (t : T) (a : FullType V) :
    compressState (Function.update s t a)=Function.update (compressState s) t (compress a) := by
  funext u
  by_cases h : u=t
  · subst u; simp [compressState]
  · simp [compressState,h]
omit [DecidableEq V] in
theorem selectG_simulates (r : V→ℤ) (t : T) (v : V) (s : FullState V T) :
    (fullSelectG r t v s).map compressState=smallSelectG r t v (compressState s) := by
  unfold fullSelectG smallSelectG
  rw [show smallSelect r v (compressState s t)=(fullSelect r v (s t)).map compress from (select_simulates r v (s t)).symm]
  cases h : fullSelect r v (s t) <;> simp [compress_update]
theorem expireG_simulates (r : V→ℤ) (t : T) (v : V) (s : FullState V T)
    (hs : sorted r (s t)) (he : ∀ a∈s t,r v≤r a.1) :
    (fullExpireG t v s).map compressState=smallExpireG t v (compressState s) := by
  unfold fullExpireG smallExpireG
  rw [show smallExpire v (compressState s t)=(fullExpire v (s t)).map compress from (expire_simulates r v (s t) hs he).symm]
  cases h : fullExpire v (s t) <;> simp [compress_update]
omit [DecidableEq V] [DecidableEq T] in
theorem cap_sum_eq (F : Finset T) (s : FullState V T) :
    min 2 (∑t∈F,cap (compressState s t))=min 2 (∑t∈F,(s t).length) := by
  classical
  induction F using Finset.induction_on with
  | empty => simp
  | insert t F ht ih =>
    rw [Finset.sum_insert ht,Finset.sum_insert ht,compressState,cap_compress]
    omega
def fullClique (F : Finset T) (s : FullState V T) : Option (FullState V T) :=
  let n:=min 2 (∑t∈F,(s t).length)
  if n=0 then none else if n=1 then some (fun t=>if t∈F then fullMark (s t) else s t) else some s
def smallClique (F : Finset T) (s : SmallState V T) : Option (SmallState V T) :=
  let n:=min 2 (∑t∈F,cap (s t))
  if n=0 then none else if n=1 then some (fun t=>if t∈F then smallMark (s t) else s t) else some s
omit [DecidableEq V] in
theorem clique_simulates (F : Finset T) (s : FullState V T) :
    (fullClique F s).map compressState=smallClique F (compressState s) := by
  unfold fullClique smallClique
  dsimp only
  rw [cap_sum_eq F s]
  split_ifs <;> simp
  ext t
  by_cases ht : t∈F <;> simp [compressState,ht,mark_simulates]
inductive Event (V T : Type*) where
  | skip : Event V T
  | select (t : T) (v : V) : Event V T
  | expire (t : T) (v : V) : Event V T
  | clique (F : Finset T) : Event V T
def fullStep (r : V→ℤ) (s : FullState V T) : Event V T→Option (FullState V T)
  | .skip=>some s
  | .select t v=>fullSelectG r t v s
  | .expire t v=>fullExpireG t v s
  | .clique F=>fullClique F s
def smallStep (r : V→ℤ) (s : SmallState V T) : Event V T→Option (SmallState V T)
  | .skip=>some s
  | .select t v=>smallSelectG r t v s
  | .expire t v=>smallExpireG t v s
  | .clique F=>smallClique F s
def legalExpire (r : V→ℤ) (s : FullState V T) : Event V T→Prop
  | .expire t v=>∀ a∈s t,r v≤r a.1
  | _=>True
def stateInvariant (r : V→ℤ) (s : FullState V T) : Prop :=
  ∀ t, sorted r (s t) ∧ witnessedTail (s t)
theorem step_simulates (r : V→ℤ) (s : FullState V T) (e : Event V T)
    (hs : stateInvariant r s) (he : legalExpire r s e) :
    (fullStep r s e).map compressState=smallStep r (compressState s) e := by
  cases e with
  | skip => rfl
  | select t v => exact selectG_simulates r t v s
  | expire t v => exact expireG_simulates r t v s (hs t).1 he
  | clique F => exact clique_simulates F s
theorem step_preserves_invariant (r : V→ℤ) (s s' : FullState V T) (e : Event V T)
    (hs : stateInvariant r s) (h : fullStep r s e=some s') : stateInvariant r s' := by
  cases e with
  | skip => injection h with hh; subst s'; exact hs
  | select t v =>
    change ((fullSelect r v (s t)).map (Function.update s t))=some s' at h
    cases h0 : fullSelect r v (s t) with
    | none => simp [h0] at h
    | some a =>
      simp [h0] at h
      subst s'
      intro u
      by_cases he : u=t
      · subst u
        simpa only [Function.update_self] using ⟨select_preserves_sorted r v (s t) a (hs t).1 h0,select_preserves_witnessedTail r v (s t) a (hs t).2 h0⟩
      · simpa [Function.update_of_ne he] using hs u
  | expire t v =>
    change ((fullExpire v (s t)).map (Function.update s t))=some s' at h
    cases h0 : fullExpire v (s t) with
    | none => simp [h0] at h
    | some a =>
      simp [h0] at h
      subst s'
      intro u
      by_cases he : u=t
      · subst u
        simpa only [Function.update_self] using ⟨expire_preserves_sorted r v (s t) a (hs t).1 h0,expire_preserves_witnessedTail v (s t) a (hs t).2 h0⟩
      · simpa [Function.update_of_ne he] using hs u
  | clique F =>
    change fullClique F s=some s' at h
    unfold fullClique at h
    dsimp only at h
    split_ifs at h with h0 h1
    · injection h with hh
      subst s'
      intro t
      by_cases ht : t∈F
      · simpa [ht] using ⟨mark_preserves_sorted r (s t) (hs t).1,mark_preserves_witnessedTail (s t) (hs t).2⟩
      · simpa [ht] using hs t
    · injection h with hh
      subst s'
      exact hs
end SimultaneousUCT
#print axioms SimultaneousUCT.FullState
#print axioms SimultaneousUCT.SmallState
#print axioms SimultaneousUCT.compressState
#print axioms SimultaneousUCT.fullSelectG
#print axioms SimultaneousUCT.smallSelectG
#print axioms SimultaneousUCT.fullExpireG
#print axioms SimultaneousUCT.smallExpireG
#print axioms SimultaneousUCT.compress_update
#print axioms SimultaneousUCT.selectG_simulates
#print axioms SimultaneousUCT.expireG_simulates
#print axioms SimultaneousUCT.cap_sum_eq
#print axioms SimultaneousUCT.fullClique
#print axioms SimultaneousUCT.smallClique
#print axioms SimultaneousUCT.clique_simulates
#print axioms SimultaneousUCT.Event
#print axioms SimultaneousUCT.fullStep
#print axioms SimultaneousUCT.smallStep
#print axioms SimultaneousUCT.legalExpire
#print axioms SimultaneousUCT.stateInvariant
#print axioms SimultaneousUCT.step_simulates
#print axioms SimultaneousUCT.step_preserves_invariant
