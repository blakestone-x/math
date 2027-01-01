import InsideBound
namespace Compact.Inside
open List Engine Jump Machine

def tagRange (z : Tag) (n : Nat) :=
  0 ≤ z.joins ∧ 0 ≤ z.unions ∧ z.joins+z.unions=n ∧
  -z.unions ≤ z.lo ∧ z.lo ≤ z.joins ∧ -z.unions ≤ z.hi ∧ z.hi ≤ z.joins

theorem tagStep (s : Shape) (u : Micro) (z : Tag) (n : Nat) (h : tagRange z n) :
    tagRange (advanceTag s z u) (n+u.size) := by
  unfold tagRange at *
  unfold advanceTag baseDelta
  split <;> simp only [Int.natCast_add] <;> repeat' first | split | constructor | omega

theorem tagFold (s : Shape) (us : List Micro) (z : Tag) (n : Nat) (h : tagRange z n) :
    tagRange (us.foldl (advanceTag s) z) (n+Machine.volume us) := by
  induction us generalizing n z with
  | nil => exact h
  | cons u us ih =>
    simp only [foldl_cons,Machine.volume,map_cons,sum_cons,←Nat.add_assoc]
    exact ih _ _ (tagStep s u z n h)

theorem tag_answer {b : Nat} (p : Packet b) :
    ∃ n≤b, tagRange (computeKey p).2 n := by
  unfold computeKey
  split
  · next h k l e d r g t y i j m n _ =>
    let s := Shape.mk ⟨h==1,k==1,l==1⟩ (e==1) (d==1)
    exact ⟨_,by simpa using p.fits,tagFold s p.code start 0 (by simp [tagRange,start])⟩
  · exact ⟨0,Nat.zero_le _,by change tagRange start 0;simp [tagRange,start]⟩

def signed (w b : Nat) (x : Int) := BitVec.ofNat w (x+b).toNat
def unsign (b : Nat) {w : Nat} (v : BitVec w) := (v.toNat:Int)-b
def saveTag (w b : Nat) (z : Tag) :=
  (signed w b z.joins,signed w b z.unions,signed w b z.lo,signed w b z.hi)
def loadTag (b : Nat) {w : Nat} (z : BitVec w × BitVec w × BitVec w × BitVec w) : Tag :=
  ⟨unsign b z.1,unsign b z.2.1,unsign b z.2.2.1,unsign b z.2.2.2⟩

theorem read_tag {b w : Nat} (h : 58*b+209 ≤ w) (p : Packet b) :
    loadTag b (saveTag w b (computeKey p).2)=(computeKey p).2 := by
  obtain ⟨n,y,z⟩ := tag_answer p
  unfold tagRange at z
  have bound : 2*b<2^w := by have := Nat.lt_two_pow_self (n:=w);omega
  have k (a : Int) (ha : -(b:Int) ≤ a ∧ a≤b) :
      unsign b (signed w b a)=a := by
    rw [unsign,signed,BitVec.toNat_ofNat,Nat.mod_eq_of_lt (by omega)];omega
  simp only [loadTag,saveTag]
  rw [k _ (by omega),k _ (by omega),k _ (by omega),k _ (by omega)]

def traceTest (s : Shape) : List Micro → Reg → Stop × Nat
| [],_ => (.more,0)
| u::us,x =>
  if hits s u x then (.found,1)
  else if enough u.join x u.size then
    let z := traceTest s us (if u.join then giveR s x u.size else takeR s x u.size)
    (z.1,z.2+1)
  else (.failed,1)

def traceTag (s : Shape) : List Micro → Tag → Tag × Nat
| [],z => (z,0)
| u::us,z =>
  let w := traceTag s us (advanceTag s z u)
  (w.1,w.2+1)

theorem traceTest_ok (s : Shape) (us : List Micro) (r : Reg) :
    (traceTest s us r).1=play s us r ∧ (traceTest s us r).2≤us.length := by
  induction us generalizing r with
  | nil => exact ⟨rfl,Nat.le_refl _⟩
  | cons u us ih =>
    rw [traceTest,play,length_cons]
    split
    · simp
    · split
      · dsimp only;exact ⟨(ih _).1,Nat.succ_le_succ (ih _).2⟩
      · simp

theorem traceTag_ok (s : Shape) (us : List Micro) (r : Tag) :
    traceTag s us r = (us.foldl (advanceTag s) r,us.length) := by
  induction us generalizing r <;> simp [traceTag, *]

def missEval {b : Nat} (p : Packet b) : Reply × Nat :=
  match p.params with
  | [h,k,l,e,d,r,g,t,y,i,j,m,n] =>
    let s := Shape.mk ⟨h==1,k==1,l==1⟩ (e==1) (d==1)
    let v := unfieldI b
    let x := Reg.mk (v r) (v g) (v t) (v y) ⟨v i,v j⟩ ⟨v m,v n⟩
    let a := traceTest s p.code x
    let b' := traceTag s p.code start
    ((a.1,b'.1),a.2+b'.2)
  | _ => ((.more,start),0)

theorem miss_eval {b : Nat} (p : Packet b) :
    (missEval p).1=computeKey p ∧ (missEval p).2≤2*b := by
  unfold missEval computeKey
  split
  · next h k l e d r g t y i j m n _ =>
    let s := Shape.mk ⟨h==1,k==1,l==1⟩ (e==1) (d==1)
    let v := unfieldI b
    let x := Reg.mk (v r) (v g) (v t) (v y) ⟨v i,v j⟩ ⟨v m,v n⟩
    have w := Nat.le_trans (digit_cost p.code p.legal).2 p.fits
    have u := (traceTest_ok s p.code x).2
    rename_i eq
    rw [eq]
    simp only [traceTag_ok,(traceTest_ok _ _ _).1]
    exact ⟨trivial,Nat.le_trans (Nat.add_le_add u (Nat.le_refl _)) (by omega)⟩
  · rename_i _ h
    split
    · next a d e f i j k l m n q y t z => exact False.elim (h _ _ _ _ _ _ _ _ _ _ _ _ _ z)
    · exact ⟨rfl,Nat.zero_le _⟩
end Compact.Inside
#print axioms Compact.Inside.read_tag
#print axioms Compact.Inside.miss_eval
