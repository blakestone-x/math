import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Fin.Basic
import Mathlib.Tactic
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace GelChain

/-- Tags: b=0,c=1,v=2,x=3,y=4; index relative to current bucket,
    stored at bit 5*(i+5)+tag. -/
def slot (tag : Nat) (i : Int) : Nat := 5*(i+5).toNat+tag

structure Row where
  phase : Nat
  delta : Int
  aTag : Nat
  aOffset : Int
  bTag : Nat
  bOffset : Int
  backbone : Bool
  deriving DecidableEq, Repr

def rows : List Row :=
  [⟨0,0,1,0,1,1,true⟩,⟨15,2,1,1,3,0,false⟩,⟨17,2,2,0,4,0,false⟩,
   ⟨21,-2,1,0,0,0,false⟩,⟨24,1,0,0,1,2,false⟩,⟨26,-4,3,0,2,0,false⟩,
   ⟨28,-4,4,0,1,1,false⟩,⟨32,-1,2,0,0,0,false⟩,⟨33,0,2,0,1,3,false⟩]

def allowed (M : Nat) (t : Int) (r : Row) : Bool :=
  decide (0 ≤ t+r.delta ∧ t+r.delta ≤ (M:Int)+(if r.backbone then 1 else -1))

def rowSlots (r : Row) : Nat×Nat :=
  (slot r.aTag (r.delta+r.aOffset),slot r.bTag (r.delta+r.bOffset))

def schedule (M : Nat) (t : Int) : List (Nat×Nat) :=
  (rows.filter (allowed M t)).map rowSlots

def bulkSchedule : List (Nat×Nat) := rows.map rowSlots

structure State where
  active : Nat
  patterns : List Nat
  deriving DecidableEq, Repr

def initial : State := ⟨0,[]⟩

def insertMask (x : Nat) : List Nat → List Nat
  | []=>[x]
  | y::ys=>if x<y then x::y::ys else if x=y then y::ys else y::insertMask x ys

def canonical (p : List Nat) : List Nat :=
  p.foldr (fun x xs=>if x=0 then xs else insertMask x xs) []

def introduce (s : State) (x : Nat) : State :=
  if s.active.testBit x then s
  else ⟨s.active ||| (1 <<< x),canonical ((1 <<< x)::s.patterns)⟩

def edgeStep (s : State) (ab : Nat×Nat) : Option State :=
  let a:=ab.1
  let b:=ab.2
  let s:=introduce (introduce s a) b
  if s.patterns.any (fun p=>p.testBit a && p.testBit b) then none else
    some ⟨s.active,canonical (s.patterns.map (fun p=>
      if p.testBit a || p.testBit b then p ||| (1<<<a) ||| (1<<<b) else p))⟩

def process : List (Nat×Nat) → State → Option State
  | [],s=>some s
  | e::es,s=>(edgeStep s e).bind (process es)

def shift (s : State) : State :=
  ⟨s.active >>> 5,canonical (s.patterns.map (· >>> 5))⟩

def forgetMask (x : Nat) : Nat := (x >>> 10) <<< 10

def forget (s : State) : State :=
  ⟨forgetMask s.active,canonical (s.patterns.map forgetMask)⟩

def bucket (es : List (Nat×Nat)) (s : State) : Option State :=
  (process es (shift s)).map forget

def runFrom (M : Nat) (t : Int) : Nat → State → Option State
  | 0,s=>some s
  | k+1,s=>(bucket (schedule M t) s).bind (runFrom M (t+1) k)

def complete (M : Nat) := runFrom M (-2) (M+6) initial

/-- Slot order of the exact manuscript certificate. -/
def displaySlots : List Nat :=
  [slot 0 (-1),slot 0 (-2),slot 0 (-3),slot 0 0,slot 0 1,
   slot 1 (-1),slot 1 (-2),slot 1 (-3),slot 1 0,slot 1 1,slot 1 2,slot 1 3,
   slot 2 (-1),slot 2 (-2),slot 2 (-3),slot 2 0,slot 2 1,slot 2 2,
   slot 3 (-1),slot 3 (-2),slot 3 (-3),slot 3 0,slot 3 1,slot 3 2,
   slot 4 (-1),slot 4 (-2),slot 4 (-3),slot 4 0,slot 4 1,slot 4 2]

def displayPatterns : List Nat :=
  [0x10010000,0x1001401,0x1003e6,0x1409,0x20020000,0x2002342,
   0x203343,0x3343,0x3e2,0x3e6,0x40043a4,0x401409,0x43e6,
   0x463e6,0x63e6,0x8008800,0x808810,0x843e6,0x8810]

def remap (x : Nat) : Nat :=
  ((displaySlots.zipIdx).filter (fun p=>x.testBit p.2)).foldl
    (fun acc p=>acc ||| (1 <<< p.1)) 0

def fixed : State :=
  ⟨remap ((1 <<< 30)-1),canonical (displayPatterns.map remap)⟩

theorem fixed_counts : ((List.range 45).filter fixed.active.testBit).length=30 ∧ fixed.patterns.length=19 := by constructor <;> rfl

theorem prefix_certificate : runFrom 8 (-2) 7 initial=some fixed := by rfl

theorem bulk_certificate : bucket bulkSchedule fixed=some fixed := by rfl

theorem seam_certificate : (runFrom 8 6 6 fixed).isSome=true := by rfl

theorem short_certificate : ∀ M : Fin 8, (complete (M.val+1)).isSome=true := by intro M; fin_cases M <;> rfl

end GelChain

#print axioms GelChain.slot
#print axioms GelChain.Row
#print axioms GelChain.rows
#print axioms GelChain.allowed
#print axioms GelChain.rowSlots
#print axioms GelChain.schedule
#print axioms GelChain.bulkSchedule
#print axioms GelChain.State
#print axioms GelChain.initial
#print axioms GelChain.insertMask
#print axioms GelChain.canonical
#print axioms GelChain.introduce
#print axioms GelChain.edgeStep
#print axioms GelChain.process
#print axioms GelChain.shift
#print axioms GelChain.forgetMask
#print axioms GelChain.forget
#print axioms GelChain.bucket
#print axioms GelChain.runFrom
#print axioms GelChain.complete
#print axioms GelChain.displaySlots
#print axioms GelChain.displayPatterns
#print axioms GelChain.remap
#print axioms GelChain.fixed
#print axioms GelChain.fixed_counts
#print axioms GelChain.prefix_certificate
#print axioms GelChain.bulk_certificate
#print axioms GelChain.seam_certificate
#print axioms GelChain.short_certificate
