import Stress
namespace Compact.Jump
open Engine List

-- Four unsigned fields, little-endian by lane, in one 4w-bit register.
def word (w : Nat) (s : Slot) : BitVec (4*w) :=
  let m := 2^w
  BitVec.ofNat (4*w) (m*(m*(m*s.cost.toNat+s.dear)+s.cheap)+s.n)

def readWord (w : Nat) (x : BitVec (4*w)) : Slot :=
  let m := 2^w
  let n := x.toNat % m
  let a := (x >>> w).toNat % m
  let b := ((x >>> w) >>> w).toNat % m
  let d := (((x >>> w) >>> w) >>> w).toNat
  if h : a<n ∧ b<n then ⟨d,n,a,b,h⟩ else ⟨0,1,0,0,by decide⟩

def InRange (N : Nat) (s : Slot) := 0 ≤ s.cost ∧ s.cost ≤ N ∧ s.n ≤ N
def fitsCode (N : Nat) : Code → Prop
| .slot s => InRange N s
| .terminal .. => True
| .fork _ a b => fitsCode N a ∧ fitsCode N b

theorem read_ok {w N : Nat} (p : N < 2^w) (s : Slot) (h : InRange N s) :
    readWord w (word w s)=s := by
  let m := 2^w
  have a : s.n<m := by unfold m;unfold InRange at h;omega
  have b : s.cheap<m := Nat.lt_trans s.ok.1 a
  have c : s.dear<m := Nat.lt_trans s.ok.2 a
  have d : s.cost.toNat<m := by unfold m;unfold InRange at h;omega
  have u : 0<m := Nat.pow_pos (by decide)
  have j {x y z : Nat} (k : x<z) (q : y<m) : m*x+y<m*z := by
    have := Nat.mul_le_mul_left m k
    rw [Nat.mul_succ] at this;omega
  have v := j (j (j d c) b) a
  have e : 2^(4*w)=m*(m*(m*m)) := by
    unfold m;rw [←Nat.pow_add,←Nat.pow_add,←Nat.pow_add];congr 1;omega
  have div (x y : Nat) (k : y<m) : (m*x+y)/m=x := by
    rw [Nat.mul_add_div u,Nat.div_eq_of_lt k,Nat.add_zero]
  unfold readWord word
  simp only [BitVec.toNat_ushiftRight,BitVec.toNat_ofNat,Nat.shiftRight_eq_div_pow,e]
  simp only [show 2^w=m from rfl,Nat.mod_eq_of_lt v,Nat.mul_add_mod,div _ _ a,
    div _ _ b,div _ _ c,Nat.mod_eq_of_lt a,Nat.mod_eq_of_lt b,Nat.mod_eq_of_lt c,
    Int.toNat_of_nonneg h.1,dif_pos s.ok]

theorem tree_range (N : Nat) (t : Code)
    (le : size (view 0 t) ≤ N) (k : ∀ v ∈ labels (view 0 t), 0 ≤ v ∧ v ≤ N) :
    fitsCode N t := by
  induction t with
  | slot s =>
    simp only [size,view,mass,length_replicate] at le k
    have h : s.cost ∈ replicate s.n s.cost := by
      have := s.ok; simp;omega
    exact ⟨(k _ h).1,(k _ h).2,le⟩
  | terminal => trivial
  | fork d a b ia ib =>
    simp only [size,view,labels,length_append] at le k
    exact ⟨ia (by unfold size;omega) (fun v m => k v (mem_append_left _ m)),
      ib (by unfold size;omega) (fun v m => k v (mem_append_right _ m))⟩

def SafePrice (N : Nat) (p : Int → Int) := ∀ i : Int, 0 ≤ i → i ≤ N → 0 ≤ p i ∧ p i ≤ N

theorem bill_map (p : Int → Int) (x : Input) (a : Int) :
    bill (simple p) x a = (degrees x a).map p := by
  induction x generalizing a with
  | v | spider => rfl
  | split d b c ib ic =>
    rw [bill,degrees,map_append,show sub (simple p) false=simple p from rfl,
      show sub (simple p) true=simple p from rfl,ib,ic]

theorem generated {x : Input} {p : Int → Int} {t : Code}
    (c : Correct x p t) (h : SafePrice (vertices x) p) : fitsCode (vertices x) t := by
  have a := c id 0
  rw [noop] at a
  apply tree_range
  · unfold size;rw [←a.bag.length_eq];exact Nat.le_of_eq (quote_size ..)
  · intro v m
    have u := (quote_perm _ _ _ _).mem_iff.mp (a.bag.mem_iff.mpr m)
    rw [bill_map] at u
    obtain ⟨d,b,rfl⟩ := mem_map.mp u
    apply h
    · exact degrees_ge _ _ _ b
    · simpa [cap] using degrees_le _ _ _ b

end Compact.Jump
#print axioms Compact.Jump.read_ok
#print axioms Compact.Jump.generated
