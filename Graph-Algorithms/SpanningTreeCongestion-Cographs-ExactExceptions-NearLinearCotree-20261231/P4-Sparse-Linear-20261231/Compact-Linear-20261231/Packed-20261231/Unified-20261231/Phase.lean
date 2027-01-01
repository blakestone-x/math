import Boundary
namespace Compact.Jump
open Engine Machine List

def bias (up : Bool) : Int := if up then 1 else 0
def roundBy (up : Bool) (d : Int) := half (d+bias up)
def shrinkBy (up : Bool) (t : Code) :=
  if up then coarsen (change (fun d => d+1) t) else coarsen t

def Correct (x : Input) (f : Int → Int) (t : Code) :=
  ∀ (p : Int → Int) T, Same T (quoted (simple (p ∘ f)) T x 0) (view T (change p t))

def Can (x : Input) (f : Int → Int) (k : Nat) :=
  admitRate (simple f) k x 0 []
def Minimal (x : Input) (f : Int → Int) (k : Nat) :=
  Can x f k ∧ ∀ i, Can x f i → k ≤ i

variable {x : Input} {f : Int → Int} {t : Code}

theorem change_comp (p q : Int → Int) (a : Code) :
    change p (change q a) = change (p ∘ q) a := by
  induction a <;> simp [change,priced,map_map, *]

theorem valid (c : Correct x f t) (up : Bool) :
    Correct x (roundBy up ∘ f) (shrinkBy up t) := by
  intro p T
  have a := c (p ∘ roundBy up) T
  refine a.trans ?_
  cases up with
  | false =>
    have h : roundBy false=half := by funext i;simp [roundBy,bias]
    rw [h];exact coarsen_ok t T p
  | true =>
    have h := coarsen_ok (change (fun d => d+1) t) T p
    rw [change_comp] at h
    exact h

theorem evaluate_ok (c : Correct x f t) (q k : Nat) :
    (query (init q) q t k).yes = true ↔ Can x f k := by
  have h := c id k
  rw [noop] at h
  rw [top_ok,←h.ok 0,quote_sem];rfl

def bottom (up : Bool) (k : Nat) := 2*k-2*up.toNat
def nextCap (up : Bool) (k : Nat) := (k+2*up.toNat)/2

theorem up_ok (b : Bool) {k : Nat} (h : Can x f k) : Can x (roundBy b ∘ f) (nextCap b k) := by
  apply transfer (r:=fun c d => 2*d ≤ c+bias b)
      (s:=fun a y => ∀ c d, 2*d ≤ c+bias b → c ≤ a → d ≤ y) _ _ _ x 0 .nil h
  · intro c d a y j s m;exact s c d j m
  · intro c d j l m a u
    cases b <;> simp only [nextCap,bias,if_true,Bool.false_eq_true,if_false,
      Bool.toNat_true,Bool.toNat_false] at * <;> omega
  · intro t d;simp only [simple,Function.comp_apply,roundBy,half];omega

theorem down_ok (b : Bool) {k : Nat} (h : Can x (roundBy b ∘ f) k) :
    Can x f (bottom b k+2) := by
  apply transport (a:=2) (b:=1) (e:=1-bias b) (by decide) (by decide) _ _ x h
  · intro t d;simp only [closeBy,simple,Function.comp_apply,roundBy,half];omega
  · cases b <;> simp [bias,bottom] <;> omega

theorem span_ok (b : Bool) {k : Nat} (m : Minimal x (roundBy b ∘ f) k) :
    Can x f (bottom b k+2) ∧ ∀ i, Can x f i → bottom b k ≤ i := by
  refine ⟨down_ok b m.1,?_⟩
  intro i h
  have := m.2 _ (up_ok b h)
  unfold bottom;unfold nextCap at this;omega

def checkTwo (tab : Array Data) (q : Nat) (t : Code) (j k : Nat) (r : Result) : Result :=
  let a := query tab q t k
  if a.yes then ⟨k,(j,k,a)::r.tests,r.jumps⟩
  else
    let b := query tab q t (k+1)
    ⟨if b.yes then k+1 else k+2,(j,k,a)::(j,k+1,b)::r.tests,r.jumps⟩

theorem two_ok (q j k : Nat) (r : Result) (c : Correct x f t)
    (bounds : Can x f (k+2) ∧ ∀ i, Can x f i → k ≤ i) :
    Minimal x f (checkTwo (init q) q t j k r).limit := by
  obtain ⟨u,l⟩ := bounds
  simp only [checkTwo]
  split
  · next h => exact ⟨(evaluate_ok c q _).mp h,l⟩
  · next h =>
    rw [evaluate_ok c] at h
    split
    · next e =>
      refine ⟨(evaluate_ok c q _).mp e,?_⟩
      intro i p;have := l i p
      have : i ≠ k := by rintro rfl;contradiction
      dsimp only;omega
    · next e =>
      rw [evaluate_ok c] at e
      refine ⟨u,?_⟩
      intro i p;have := l i p
      have : i ≠ k := by rintro rfl;contradiction
      have : i ≠ k+1 := by rintro rfl;contradiction
      dsimp only;omega

theorem stop_ok (q : Nat) (a : Slot) (c : Correct x f (.slot a))
    (h : ∃ k, Can x f k) : Minimal x f (solveSlot a) := by
  have p (k : Nat) : Can x f k ↔ need a k=0 := by
    rw [←evaluate_ok c q k,query];simp
  obtain ⟨b,v⟩ := h
  have u := (p _).mp v
  constructor
  · rw [p]
    unfold need at u ⊢
    unfold solveSlot
    split at u <;> split <;> split <;> omega
  · intro i z;rw [p] at z
    unfold need at z
    unfold solveSlot
    split <;> split at z <;> omega

def choose (t : Code) : Bool × Code :=
  let a := shrinkBy false t
  let b := shrinkBy true t
  if nodes b < nodes a then (true,b) else (false,a)

theorem chosen (t : Code) :
    (choose t).2 = shrinkBy (choose t).1 t ∧
    nodes (choose t).2 = min (nodes (shrinkBy false t)) (nodes (shrinkBy true t)) := by
  simp only [choose];split <;> simp only <;> exact ⟨trivial,by omega⟩

def lower (tab : Array Data) (q : Nat) : Nat → Nat → Code → Result
| 0,j,t => checkTwo tab q t j 0 ⟨0,[],0⟩
| _+1,_,.slot a => ⟨solveSlot a,[],1⟩
| n+1,j,t =>
  let p := choose t
  let r := lower tab q n (j+1) p.2
  checkTwo tab q t j (bottom p.1 r.limit) r

theorem lower_ok (q n j : Nat) (c : Correct x f t)
    (h : ∃ k, k ≤ 2^n+1 ∧ Can x f k) :
    Minimal x f (lower (init q) q n j t).limit := by
  induction n generalizing t f j with
  | zero =>
    rw [lower];apply two_ok _ _ _ _ c
    obtain ⟨k,z,w⟩ := h
    refine ⟨?_,fun i _ => Nat.zero_le i⟩
    exact transport (a:=1) (b:=1) (e:=0) (by decide) (by decide)
      (fun _ _ => by unfold closeBy;omega) (by omega) x w
  | succ n ih =>
    have v := valid c (choose t).1
    rw [←(chosen t).1] at v
    obtain ⟨k,z,w⟩ := h
    have p : nextCap (choose t).1 k ≤ 2^n+1 := by
      rw [Nat.pow_succ] at z;unfold nextCap;cases (choose t).1 <;> simp <;> omega
    have a := ih (j+1) v ⟨_,p,up_ok _ w⟩
    have b := two_ok q j _ (lower (init q) q n (j+1) (choose t).2) c (span_ok _ a)
    cases t with
    | slot s => exact stop_ok q s c ⟨_,w⟩
    | terminal | fork => exact b

def adaptivePhase (x : Input) :=
  let a := compile x
  let w := a.1.log2+1
  let q := max 12 (w/64)
  lower (init q) q (w+1) 0 a.2

theorem phase_optimal (x : Input) (ok : ConnectedRoot x) :
    yes x (adaptivePhase x).limit ∧ ∀ i, yes x i → (adaptivePhase x).limit ≤ i := by
  have c : Correct x id (compile x).2 := by
    simp only [compile,(make_ok _).2.2.2]
    exact fun p T => reprice p x 0 T
  have w : (compile x).1 = vertices x := (make_ok x).1
  have h : 2*vertices x ≤ 2^((compile x).1.log2+1+1)+1 := by
    rw [w,Nat.pow_succ];have := Nat.lt_log2_self (n:=vertices x);omega
  have a : Minimal x id (adaptivePhase x).limit :=
    lower_ok (max 12 (((compile x).1.log2+1)/64)) _ 0 c ⟨_,h,(unit x _).mpr (ceiling x ok)⟩
  exact ⟨(unit x _).mp a.1,fun i z => a.2 i ((unit x _).mpr z)⟩
end Compact.Jump
#print axioms Compact.Jump.phase_optimal
