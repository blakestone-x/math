import Buckets
import Aligned
import Forward
namespace Compact.Packed

/-- A scan starts at a boundary i, and steps into bucket i-1 or i. -/
def hop (down : Bool) (i : Int) := if down then i-1 else i+1
def index (down : Bool) (i : Int) := if down then i-1 else i
def hist (down : Bool) (a : Tail) : Int → Nat → List Nat
| _,0 => []
| i,n+1 => (mass a (index down i)).toNat :: hist down a (hop down i) n
def finish (d : Bool) (i : Int) (n : Nat) : Int := if d then i-n else i+n
def carry (d : Bool) (a b u : Tail) (i : Int) : Int :=
  if d then spare a b u i else a i-b i-u i
def Law (d : Bool) (a b u : Tail) := if d then Red a b u else Remainder a b u

theorem event {d : Bool} {a b u : Tail} (h : Law d a b u) (i : Int) :
    let z := mass a (index d i) - mass b (index d i) - carry d a b u i
    0 ≤ carry d a b u i ∧ mass u (index d i) = max z 0 ∧
    carry d a b u (hop d i) = max (-z) 0 := by
  cases d with
  | true =>
    have z := descending (show Red a b u from h) (i-1)
    simpa [carry,index,hop] using z
  | false => exact ascending h i

variable {d : Bool} {x y : List Int} {u : Tail}
theorem interval (h : Law d (qty x) (qty y) u) (n : Nat) (i : Int) :
    scalar pay ((hist d (qty x) i n).zip (hist d (qty y) i n))
      (carry d (qty x) (qty y) u i).toNat =
    (hist d u i n, (carry d (qty x) (qty y) u (finish d i n)).toNat) := by
  induction n generalizing i with
  | zero => simp [hist,scalar,finish]
  | succ n ih =>
    have step := event h i
    have e (a : List Int) : 0 ≤ mass (qty a) (index d i) := by
      unfold mass; have := anti a (index d i) (index d i + 1) (by omega); omega
    have := e x
    have := e y
    have z : pay (carry d (qty x) (qty y) u i).toNat
        ((mass (qty x) (index d i)).toNat,(mass (qty y) (index d i)).toNat) =
        ((mass u (index d i)).toNat,(carry d (qty x) (qty y) u (hop d i)).toNat) := by
      dsimp only [pay] at *
      exact Prod.ext (by simp only; omega) (by simp only; omega)
    have f : finish d i (n+1) = finish d (hop d i) n := by
      cases d <;> simp [finish,hop] <;> omega
    simp only [hist,List.zip_cons_cons,scalar,z,ih,f]

def Encoded (q : Nat) (d : Bool) (a b u : Tail) :=
  ∀ i n,
    let r := run q pay (stream q (hist d a i n)) (stream q (hist d b i n))
      (carry d a b u i).toNat
    (decode r.1,r.2) = (hist d u i n,(carry d a b u (finish d i n)).toNat)

theorem encoded (q : Nat) (h : Law d (qty x) (qty y) u) :
    Encoded q d (qty x) (qty y) u := by
  intro i n
  exact ((packed_scan q 0 pay _ _ _).1).trans (interval h n i)

-- Read the carry from a boundary where it is known to be zero.
-- This makes the output independent of any guessed intermediate histogram.
def answer (q : Nat) (d : Bool) (a b : Tail) (i : Int) (n : Nat) :=
    (run q pay (stream q (hist d a i n)) (stream q (hist d b i n)) 0).2

def RangeOK (q : Nat) (d : Bool) (a b u : Tail) :=
  ∃ startAt : Int, ∀ i, (if d then startAt ≤ i else i ≤ startAt) →
    ∀ n, (answer q d a b i n : Int) = carry d a b u (finish d i n)

theorem stable (x : List Int) : ∃ lo hi, (∀ i, i ≤ lo → qty x i = x.length) ∧
    (∀ i, hi ≤ i → qty x i = 0) := by
  induction x with
  | nil => exact ⟨0,0,by simp [qty]⟩
  | cons x xs ih =>
    obtain ⟨l,r,a,b⟩ := ih
    refine ⟨min x l,max (x+1) r,?_,?_⟩
    · intro i h
      simp only [qty,if_pos (show i ≤ x by omega),a i (by omega),List.length_cons]
      omega
    · intro i h
      simp [qty,show ¬i ≤ x by omega,b i (by omega)]

theorem ranges (q : Nat) (h : Law d (qty x) (qty y) u) :
    RangeOK q d (qty x) (qty y) u := by
  obtain ⟨l,r,a,b⟩ := stable x
  obtain ⟨s,t,c,e⟩ := stable y
  refine ⟨if d then max r t else min l s,?_⟩
  intro i hi n
  have zero : carry d (qty x) (qty y) u i = 0 := by
    cases d with
    | true =>
      simp only [if_true] at hi
      obtain ⟨z,le,eq⟩ := ((show Red (qty x) (qty y) u from h) i).2
      simp [carry,spare,eq,b z (by omega),e z (by omega),b i (by omega),e i (by omega)]
    | false =>
      simp at hi
      obtain ⟨z,le,eq⟩ := ((show Remainder (qty x) (qty y) u from h) i).2
      simp [carry,eq,a z (by omega),c z (by omega),a i (by omega),c i (by omega)]
  have k := congrArg Prod.snd (encoded q h i n)
  simp only [zero,Int.toNat_zero] at k
  have g := (event h (finish d i n)).1
  unfold answer
  rw [k,Int.toNat_of_nonneg g]

theorem unique {q : Nat} {a b u v : Tail}
    (p : RangeOK q d a b u) (h : RangeOK q d a b v) : u = v := by
  obtain ⟨x,hx⟩ := p
  obtain ⟨y,hy⟩ := h
  funext i
  let j := if d then max i (max x y) else min i (min x y)
  let n := if d then (j-i).toNat else (i-j).toNat
  have f : finish d j n = i := by cases d <;> simp [finish,n,j] <;> omega
  have e := (hx j (by cases d <;> simp [j] <;> omega) n).symm.trans
     (hy j (by cases d <;> simp [j] <;> omega) n)
  rw [f] at e
  cases d <;> simp [carry,spare] at e <;> omega
end Compact.Packed
#print axioms Compact.Packed.encoded
#print axioms Compact.Packed.ranges
#print axioms Compact.Packed.unique
