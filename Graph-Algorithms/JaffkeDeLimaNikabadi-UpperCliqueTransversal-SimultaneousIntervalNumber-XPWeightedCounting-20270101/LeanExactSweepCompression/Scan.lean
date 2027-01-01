import Global
open scoped BigOperators
namespace SimultaneousUCT
variable {V T : Type*} [DecidableEq V] [DecidableEq T]
def fullScan (r : V→ℤ) : FullState V T→List (Event V T)→Option (FullState V T)
  | s,[]=>some s
  | s,e::es=>(fullStep r s e).bind (fun s'=>fullScan r s' es)
def smallScan (r : V→ℤ) : SmallState V T→List (Event V T)→Option (SmallState V T)
  | s,[]=>some s
  | s,e::es=>(smallStep r s e).bind (fun s'=>smallScan r s' es)
def legalScan (r : V→ℤ) : FullState V T→List (Event V T)→Prop
  | _,[]=>True
  | s,e::es=>legalExpire r s e ∧ ∀ s',fullStep r s e=some s'→legalScan r s' es
theorem scan_simulates (r : V→ℤ) (s : FullState V T) (events : List (Event V T))
    (hs : stateInvariant r s) (he : legalScan r s events) :
    (fullScan r s events).map compressState=smallScan r (compressState s) events := by
  induction events generalizing s with
  | nil => rfl
  | cons e es ih =>
    have hstep := step_simulates r s e hs he.1
    rw [fullScan,smallScan,← hstep]
    cases h : fullStep r s e with
    | none => rfl
    | some s' =>
      simpa using ih s' (step_preserves_invariant r s s' e hs h) (he.2 s' h)
theorem scans_same_future (r : V→ℤ) (s₁ s₂ : FullState V T) (events : List (Event V T))
    (h₁ : stateInvariant r s₁) (h₂ : stateInvariant r s₂)
    (he₁ : legalScan r s₁ events) (he₂ : legalScan r s₂ events) (hc : compressState s₁=compressState s₂) :
    (fullScan r s₁ events).map compressState=(fullScan r s₂ events).map compressState := by
  rw [scan_simulates r s₁ events h₁ he₁,scan_simulates r s₂ events h₂ he₂,hc]
omit [DecidableEq V] [DecidableEq T] in
theorem empty_compress_iff (s : FullState V T) :
    compressState s=(fun _=>emptySmall) ↔ s=(fun _=>[]) := by
  constructor
  · intro h
    funext t
    have he := congrFun h t
    change compress (s t)=emptySmall at he
    cases hst : s t with
    | nil => rfl
    | cons a rest => cases rest <;> simp [hst,compress,emptySmall] at he
  · rintro rfl
    rfl
theorem scan_accept_iff (r : V→ℤ) (s : FullState V T) (events : List (Event V T))
    (hs : stateInvariant r s) (he : legalScan r s events) :
    fullScan r s events=some (fun _=>[]) ↔ smallScan r (compressState s) events=some (fun _=>emptySmall) := by
  rw [← scan_simulates r s events hs he]
  cases h : fullScan r s events <;> simp [empty_compress_iff]
def smallEquiv : Small V ≃ Option V×Option V×Bool :=
    ⟨fun s=>⟨s.top,s.second,s.witnessed⟩,fun p=>⟨p.1,p.2.1,p.2.2⟩,by rintro ⟨a,b,c⟩; rfl,by rintro ⟨a,b,c⟩; rfl⟩
noncomputable instance [Fintype V] : Fintype (Small V) := Fintype.ofEquiv (Option V×Option V×Bool) smallEquiv.symm
omit [DecidableEq V] in
theorem count_small_states [Fintype V] [Fintype T] :
    Fintype.card (SmallState V T)=(2*(Fintype.card V+1)^2)^Fintype.card T := by
  classical
  rw [Fintype.card_fun,Fintype.card_congr smallEquiv]
  simp [pow_two,mul_assoc,mul_comm]
end SimultaneousUCT
#print axioms SimultaneousUCT.fullScan
#print axioms SimultaneousUCT.smallScan
#print axioms SimultaneousUCT.legalScan
#print axioms SimultaneousUCT.scan_simulates
#print axioms SimultaneousUCT.scans_same_future
#print axioms SimultaneousUCT.empty_compress_iff
#print axioms SimultaneousUCT.scan_accept_iff
#print axioms SimultaneousUCT.smallEquiv
#print axioms SimultaneousUCT.count_small_states
