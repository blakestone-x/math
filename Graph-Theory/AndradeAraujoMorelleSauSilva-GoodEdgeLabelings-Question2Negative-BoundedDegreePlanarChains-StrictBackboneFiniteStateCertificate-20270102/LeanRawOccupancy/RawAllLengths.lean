import ScheduleBounds
namespace GelChain

def rawProcess : List (Nat×Nat)→State→Option State
  | [],s=>some s
  | e::es,s=>(rawStep s e).bind (rawProcess es)

def rawBucket (es : List (Nat×Nat)) (s : State) : Option State :=
  (rawProcess es (rawShift s)).map rawForget

def rawRunFrom (M : Nat) (t : Int) : Nat→State→Option State
  | 0,s=>some s
  | k+1,s=>(rawBucket (schedule M t) s).bind (rawRunFrom M (t+1) k)

theorem optionOccupancy_bind {a b : Option State} (h : OptionOccupancy a b)
    (f g : State→Option State) (hf : ∀ s t,OccupancyEq s t→OptionOccupancy (f s) (g t)) :
    OptionOccupancy (a.bind f) (b.bind g) := by
  cases a <;> cases b
  · trivial
  · contradiction
  · contradiction
  · exact hf _ _ h

theorem process_occupancy (es : List (Nat×Nat)) (s t : State) (h : OccupancyEq s t) :
    OptionOccupancy (process es s) (rawProcess es t) := by
  induction es generalizing s t with
  | nil=>exact h
  | cons e es ih=>
      exact optionOccupancy_bind (edgeStep_occupancy s t h e.1 e.2) _ _ ih

theorem bucket_occupancy (es : List (Nat×Nat)) (s t : State) (h : OccupancyEq s t) :
    OptionOccupancy (bucket es s) (rawBucket es t) := by
  have hh := process_occupancy es (shift s) (rawShift t) (shift_occupancy s t h)
  unfold bucket rawBucket
  generalize process es (shift s)=a at hh ⊢
  generalize rawProcess es (rawShift t)=b at hh ⊢
  cases a <;> cases b
  · trivial
  · contradiction
  · contradiction
  · exact forget_occupancy _ _ hh

theorem runFrom_occupancy (M : Nat) (t0 : Int) (k : Nat) (s t : State) (h : OccupancyEq s t) :
    OptionOccupancy (runFrom M t0 k s) (rawRunFrom M t0 k t) := by
  induction k generalizing t0 s t with
  | zero=>exact h
  | succ k ih=>
      exact optionOccupancy_bind (bucket_occupancy _ s t h) _ _ (ih (t0+1))

theorem same_success (a b : Option State) (h : OptionOccupancy a b) : a.isSome=b.isSome := by
  cases a <;> cases b
  · rfl
  · contradiction
  · contradiction
  · rfl

theorem raw_complete_good (M : Nat) (hM : 0<M) :
    (rawRunFrom M (-2) (M+6) initial).isSome=true := by
  have h := runFrom_occupancy M (-2) (M+6) initial initial ⟨rfl,fun _ _=>Iff.rfl⟩
  exact (same_success _ _ h).symm.trans (complete_good M hM)

end GelChain

#print axioms GelChain.rawProcess
#print axioms GelChain.rawBucket
#print axioms GelChain.rawRunFrom
#print axioms GelChain.optionOccupancy_bind
#print axioms GelChain.process_occupancy
#print axioms GelChain.bucket_occupancy
#print axioms GelChain.runFrom_occupancy
#print axioms GelChain.same_success
#print axioms GelChain.raw_complete_good
