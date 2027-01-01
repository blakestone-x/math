import Density
namespace Compact.Packed
open List
abbrev Pair := Nat × Nat
def fields (p : Pair) := (unpack p.1).zip (unpack p.2)
-- The logical cursor retains an empty suffix when a tie occurs.
-- That suffix costs at most one subsequent iteration and has no output.
def align : Nat → List Nat → List Nat → List Pair
| 0,_,_ => []
| _+1,[],_ => []
| _+1,_,[] => []
| n+1,x::a,y::b =>
  let u := unpack x
  let v := unpack y
  if u.length ≤ v.length then
    (x,pack (v.take u.length)) :: align n a (pack (v.drop u.length)::b)
  else
    (pack (u.take v.length),y) :: align n (pack (u.drop v.length)::a) b

def cursor (a b : List Nat) := align (a.length+b.length) a b

theorem alignment (n : Nat) (a b : List Nat) (h : a.length+b.length ≤ n) :
    (align n a b).flatMap fields = (decode a).zip (decode b) ∧
    (align n a b).length ≤ a.length+b.length := by
  induction n generalizing a b with
  | zero =>
    have : a=[] := by apply length_eq_zero_iff.mp; omega
    subst a
    simp [align,decode]
  | succ n ih =>
    cases a with
    | nil => simp [align,decode]
    | cons x a =>
      cases b with
      | nil => simp [align,decode]
      | cons y b =>
        simp only [length_cons] at h
        rw [align]
        split
        · next le =>
          obtain ⟨e,k⟩ := ih a (pack ((unpack y).drop (unpack x).length)::b)
            (by simp only [length_cons]; omega)
          constructor
          · rw [flatMap_cons,e]
            simp only [decode,flatMap_cons,fields,roundtrip]
            rw [←zip_append (by rw [length_take]; omega : (unpack x).length =
                ((unpack y).take (unpack x).length).length),←append_assoc,take_append_drop]
          · simp only [length_cons] at k ⊢; omega
        · next le =>
          obtain ⟨e,k⟩ := ih (pack ((unpack x).drop (unpack y).length)::a) b
            (by simp only [length_cons]; omega)
          constructor
          · rw [flatMap_cons,e]
            simp only [decode,flatMap_cons,fields,roundtrip]
            rw [←zip_append (by rw [length_take];omega :
              ((unpack x).take (unpack y).length).length = (unpack y).length),
              ←append_assoc,take_append_drop]
          · simp only [length_cons] at k ⊢; omega

abbrev Kernel := Nat → Pair → Pair
def scalar (op : Kernel) : List Pair → Nat → (List Nat × Nat)
| [],c => ([],c)
| p::ps,c =>
  let r := op c p
  let t := scalar op ps r.2
  (r.1::t.1,t.2)

theorem scalar_cat (op : Kernel) (x y : List Pair) (c : Nat) :
    scalar op (x++y) c =
     ((scalar op x c).1 ++ (scalar op y (scalar op x c).2).1,
       (scalar op y (scalar op x c).2).2) := by
  induction x generalizing c with
  | nil => rfl
  | cons x xs ih => simp only [cons_append,scalar,ih]

-- Short-call semantics. Its argument is a pair of encoded words and
-- a carry. Its result is re-chunked before the next call.
def applyBlocks (q : Nat) (op : Kernel) : List Pair → Nat → (List Nat × Nat)
| [],c => ([],c)
| p::ps,c =>
  let r := scalar op (fields p) c
  let t := applyBlocks q op ps r.2
  (stream q r.1 ++ t.1,t.2)

theorem decode_cat (s t : List Nat) : decode (s++t) = decode s ++ decode t := by
  simp only [decode,flatMap_append]

theorem blocks_ok (q : Nat) (op : Kernel) (ps : List Pair) (c : Nat) :
    (decode (applyBlocks q op ps c).1,(applyBlocks q op ps c).2) =
    scalar op (ps.flatMap fields) c := by
  induction ps generalizing c with
  | nil => rfl
  | cons p ps ih =>
    rw [flatMap_cons,scalar_cat,←ih]
    simp only [applyBlocks,decode_cat,decode_stream]

def run (q : Nat) (op : Kernel) (a b : List Nat) (c : Nat) :=
  applyBlocks q op (cursor a b) c

theorem kernel_ok (q : Nat) (op : Kernel) (a b : List Nat) (c : Nat) :
    (decode (run q op a b c).1,(run q op a b c).2) =
      scalar op ((decode a).zip (decode b)) c := by
  unfold run cursor
  rw [blocks_ok,(alignment _ a b (Nat.le_refl _)).1]

def pay : Kernel := fun c z => (z.1-(c+z.2),c+z.2-z.1)
def add : Kernel := fun c z => (z.1+z.2,c)
def sub : Kernel := fun c z => (z.1-z.2,c)
def rounds (q : Nat) (x y : List Nat) := (cursor (stream q x) (stream q y)).length

theorem packed_scan (q r : Nat) (op : Kernel) (x y : List Nat) (c : Nat) :
    let z := run q op (stream q x) (stream q y) c
    (decode z.1,z.2) = scalar op (x.zip y) c ∧
    2^r*(rounds q x y*q) ≤
      2*(2^r*(2*r+1)*(x.length+y.length)+2*(x.sum+y.sum))+2*(2^r*q) := by
  constructor
  · rw [kernel_ok,decode_stream,decode_stream]
  · have h := (alignment _ (stream q x) (stream q y) (Nat.le_refl _)).2
    change rounds q x y ≤ _ at h
    simp only [stream,encode,length_map] at h
    have g := Nat.mul_le_mul_left (2^r) (Nat.mul_le_mul_right q h)
    rw [Nat.add_mul,Nat.mul_add] at g
    rw [Nat.mul_add (2^r*(2*r+1))]
    have := packet_bound x q r
    have := packet_bound y q r
    omega
end Compact.Packed
#print axioms Compact.Packed.kernel_ok
#print axioms Compact.Packed.packed_scan
