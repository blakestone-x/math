import Reprice
namespace Compact.Jump
open Engine Machine

theorem half_step (i : Nat) : rounding (i+1) = half ∘ rounding i := by
  induction i with
  | zero => rfl
  | succ i g => exact congrArg (fun f => f ∘ half) g

theorem unit (x : Input) (k : Nat) : attainable x 0 k ↔ yes x k := by
  unfold yes;rw [←exact_rate];rfl

theorem descend (x : Input) (j k : Nat) :
    attainable x (j+1) k → attainable x j (2*k+2) := by
  apply transport (a:=2) (b:=1) (e:=1) (by decide) (by decide) _ (by omega)
  intro t d
  unfold closeBy simple
  rw [half_step,Function.comp_apply,half];omega

theorem ascend (x : Input) (j k : Nat) :
    attainable x j k → attainable x (j+1) (k/2) := by
  intro v
  apply transfer (r:=closeBy 1 2 0)
      (s:=fun a b => ∀ c d, 2*d ≤ c → c ≤ a → d ≤ b) _ _ _ x 0 .nil v
  · intro c d a b r s h;exact s c d (by unfold closeBy at r;omega) h
  · intro c d r l m a b;unfold closeBy at r;omega
  · intro t d;unfold closeBy simple;rw [half_step,Function.comp_apply,half];omega

theorem cap_level (x : Input) (ok : ConnectedRoot x) (j : Nat) :
    attainable x j (2*vertices x / 2^j) := by
  induction j with
  | zero => rw [Nat.pow_zero,Nat.div_one,unit];exact ceiling x ok
  | succ j ih =>
    rw [Nat.pow_succ,←Nat.div_div_eq_div_mul]
    exact ascend x j _ ih

def Least (x : Input) (j k : Nat) :=
  attainable x j k ∧ ∀ i, attainable x j i → k ≤ i

theorem bracket (x : Input) (j k : Nat) (p : Least x (j+1) k) :
    attainable x j (2*k+2) ∧ ∀ i, attainable x j i → 2*k ≤ i := by
  refine ⟨descend x j k p.1,?_⟩
  intro i h
  have := p.2 _ (ascend x j _ h);omega

def solveSlot (a : Slot) := if a.dear = 0 then 0 else (a.cost+a.cost).toNat

theorem done (x : Input) (ok : ConnectedRoot x) (j : Nat) (a : Slot) (e : levels x j = .slot a) :
    Least x j (solveSlot a) := by
  have p (k : Nat) : attainable x j k ↔ need a k=0 := by
    rw [←reuse _ _ _ 0,e,query];simp
  have u := (p _).mp (cap_level x ok j)
  constructor
  · rw [p]
    generalize 2*vertices x / 2^j = b at u
    unfold need at u ⊢
    unfold solveSlot
    split at u <;> split <;> split <;> omega
  · intro i v;rw [p] at v
    unfold need at v
    unfold solveSlot
    split <;> split at v <;> omega

structure Result where
  limit : Nat
  tests : List (Nat × Nat × Sample)
  jumps : Nat
deriving Repr

def refineAt (tab : Array Data) (q : Nat) (t : Code) (j : Nat) (r : Result) : Result :=
  let k := 2*r.limit
  let a := query tab q t k
  if a.yes then ⟨k,(j,k,a)::r.tests,r.jumps⟩
  else
    let b := query tab q t (k+1)
    ⟨if b.yes then k+1 else k+2,(j,k,a)::(j,k+1,b)::r.tests,r.jumps⟩

-- The family of coarser programs is generated only as needed.
def climb (tab : Array Data) (q : Nat) : Nat → Nat → Code → Result
| 0,_,_ => ⟨0,[],0⟩
| _+1,_,.slot a => ⟨solveSlot a,[],1⟩
| n+1,j,t => refineAt tab q t j (climb tab q n (j+1) (coarsen t))

theorem next_ok (x : Input) (j q : Nat) (r : Result) (h : Least x (j+1) r.limit) :
    Least x j (refineAt (init q) q (levels x j) j r).limit := by
  obtain ⟨up,lo⟩ := bracket _ _ _ h
  unfold refineAt
  simp only [reuse]
  split
  · next k => exact ⟨(reuse _ _ _ _).mp k,lo⟩
  · next k =>
    rw [reuse] at k
    split
    · next e =>
      refine ⟨(reuse _ _ _ _).mp e,?_⟩
      intro i p;have := lo i p
      have : i ≠ 2*r.limit := by rintro rfl;contradiction
      dsimp only;omega
    · next f =>
      rw [reuse] at f
      refine ⟨up,?_⟩
      intro i p;have := lo i p
      have : i ≠ 2*r.limit := by rintro rfl;contradiction
      have : i ≠ 2*r.limit+1 := by rintro rfl;contradiction
      dsimp only;omega

theorem climb_ok (x : Input) (ok : ConnectedRoot x) (q n j : Nat)
    (h : 2*vertices x < 2^(j+n)) :
    Least x j (climb (init q) q n j (levels x j)).limit := by
  induction n generalizing j with
  | zero =>
    have u := cap_level x ok j
    rw [Nat.add_zero] at h
    rw [Nat.div_eq_of_lt h] at u
    exact ⟨u,fun i _ => Nat.zero_le i⟩
  | succ n ih =>
    have b := ih (j+1) (by rw [show j+1+n=j+(n+1) by omega];exact h)
    rw [levels] at b
    have w := next_ok _ _ q _ b
    generalize e : levels x j = t at w ⊢
    cases t with
    | slot a => exact done x ok j a e
    | terminal | fork => exact w

def optimized (x : Input) :=
  let q := widthQ x
  climb (init q) q (bitsR x+1) 0 (build identityRate x 0)

theorem optimal (x : Input) (ok : ConnectedRoot x) :
    yes x (optimized x).limit ∧ ∀ i, yes x i → (optimized x).limit ≤ i := by
  have p : 2*vertices x < 2^(0+(bitsR x+1)) := by
    rw [Nat.zero_add,Nat.pow_succ,Nat.mul_comm 2]
    exact Nat.mul_lt_mul_of_pos_right Nat.lt_log2_self (by decide)
  have a : Least x 0 (optimized x).limit := climb_ok x ok (widthQ x) _ _ p
  exact ⟨(unit x _).mp a.1,fun i h => a.2 i ((unit x i).mpr h)⟩

end Compact.Jump
#print axioms Compact.Jump.optimal
