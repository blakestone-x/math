import InteriorKey
namespace Compact.Inside
open List Engine Jump Machine

structure Store (b : Nat) where
  State : Type
  init : State
  get : Packet b → State → Reply × State
  sound : ∀ p s, (get p s).1=computeKey p
variable {b : Nat}

abbrev Dir (b : Nat) := Directory Reply (roots b) (leaves b)
structure RAM (b : Nat) where
  a : Dir b
  valid : ValidDir location computeKey a
  misses : Nat
  used : countDir a=misses

def emptyRam (b : Nat) : RAM b :=
  ⟨repeatV _ none,by intro x y h;simp [peek,row] at h,0,
    mass_default used _ rfl⟩

def readPage (p : Packet b) (s : RAM b) : Reply × RAM b :=
  match h : peek s.a (location p) with
  | some v => (v,s)
  | none =>
    let v := computeKey p
    have a : ValidDir location computeKey (put s.a (location p) v) := by
      intro q y e
      rw [after] at e
      split at e
      · next t => rw [←location_inj _ _ t];exact Option.some.inj e
      · exact s.valid q y e
    (v,⟨put s.a (location p) v,a,s.misses+1,by rw [fresh _ _ _ h,s.used]⟩)

def paged (b : Nat) : Store b :=
  ⟨RAM b,emptyRam b,readPage,by
    intro p s;unfold readPage;split
    · next y h => exact (s.valid p y h).symm
    · rfl⟩

-- Executable sparse simulator for tests without allocating the direct table.
structure Sparse (b : Nat) where
  data : List (PageKey b × Reply)
  valid : ∀ p y, (location p,y) ∈ data → computeKey p=y

def findSparse (p : Packet b) (s : Sparse b) : Reply × Sparse b :=
  match s.data.lookup (location p) with
  | some v => (v,s)
  | none =>
    let v := computeKey p
    have a : ∀ q y, (location q,y) ∈ ((location p,v)::s.data) → computeKey q=y := by
      intro q y e
      rcases mem_cons.mp e with w|w
      · obtain ⟨j,rfl⟩ := Prod.mk.inj w
        rw [location_inj _ _ j]
      · exact s.valid q y w
    (v,⟨(location p,v)::s.data,a⟩)

def sparseBank (b : Nat) : Store b :=
  ⟨Sparse b,⟨[],by simp⟩,findSparse,by
    intro p s;unfold findSparse;split
    · next y h =>
      obtain ⟨_,_,e,_⟩ := List.lookup_eq_some_iff.mp h
      exact (s.valid p y (by rw [e];simp)).symm
    · rfl⟩

structure State (B : Store b) where
  mem : B.State
  asks : Nat
  jumps : Nat
  resumed : Nat
  mixed : Nat
  forks : Nat

def blankState (B : Store b) : State B := ⟨B.init,0,0,0,0,0⟩
variable {B : Store b}
def consult (p : Packet b) (s : State B) : Reply × State B :=
  let v := B.get p s.mem
  (v.1,⟨v.2,s.asks+1,s.jumps+v.1.2.joins.toNat+v.1.2.unions.toNat,s.resumed+(decide (v.1.1=Stop.more)).toNat,
    s.mixed+(decide (v.1.2.joins>0 ∧ v.1.2.unions>0)).toNat,s.forks⟩)

theorem request (p : Packet b) (s : State B) : (consult p s).1 = computeKey p := B.sound _ _
theorem plusOne (p : Packet b) (s : State B) : (consult p s).2.asks=s.asks+1 := rfl

theorem miss_bound (s : State (paged b)) :
    (show RAM b from s.mem).misses ≤ roots b*leaves b := by
  let a : RAM b := s.mem
  exact a.used ▸ capacity a.a

end Compact.Inside
#print axioms Compact.Inside.request
#print axioms Compact.Inside.miss_bound
