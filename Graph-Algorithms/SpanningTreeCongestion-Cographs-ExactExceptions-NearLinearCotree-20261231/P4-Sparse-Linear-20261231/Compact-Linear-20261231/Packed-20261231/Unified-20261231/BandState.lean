import Deficit
namespace Compact.Inside
open List Engine Jump Machine

structure Shape where
  test : Tests
  left : Bool
  right : Bool

def mid (c : Cuts) := min c.h (max c.l (credit c))
def shape (c : Cuts) : Shape :=
  ⟨flags c,decide (c.l<mid c),decide (mid c<c.h)⟩

structure Band where
  slack : Int
  loss : Int
deriving Repr
structure Reg where
  r : Int
  h : Int
  g : Int
  gap : Int
  a : Band
  b : Band
deriving Repr

def bandAt (a b : Int) (D : Bag) (f : Tail) (l : Int) : Band :=
  ⟨if a<b then qty D (a+1)-f l else 0,peak a b D f⟩

def readReg (c : Cuts) (D : Bag) (f : Tail) : Reg :=
  ⟨f c.l,f c.h,qty (offers c.t D) c.h,qty D c.l-f c.l,
    bandAt c.l (mid c) D f c.l,bandAt (mid c) c.h D f c.l⟩

def down (v : Band) (active : Bool) (m : Int) : Band :=
  let s := if active then v.slack+m else 0
  ⟨s,max v.loss s⟩

def up (v : Band) (active : Bool) (m n : Int) : Band :=
  ⟨if active then v.slack-m else 0,max 0 (v.loss-n)⟩

def takeR (u : Shape) (x : Reg) (m : Int) : Reg :=
  ⟨x.r-m,min x.h (x.r-m),x.g-(if u.test.lh then m else 0),x.gap,
    down x.a u.left m,down x.b u.right m⟩

def giveR (u : Shape) (x : Reg) (m : Int) : Reg :=
  let l := if u.test.lh then m else 0
  let h := if u.test.hh then m else 0
  ⟨x.r+l,x.h+h,x.g-h,x.gap-(m+l),up x.a u.left (m+l) (m+m),up x.b u.right (m+l) m⟩

def addC (c : Cuts) (f : Tail) (m : Int) : Tail :=
  fun t => f t + if t ≤ credit c then m else 0

theorem downLaw (a b l : Int) (m : Nat) (D : Bag) (f : Tail) (h : l≤a) :
    down (bandAt a b (replicate m l++D) f l) (decide (a<b)) m =
      bandAt a b D (debit f l m) l := by
  simp only [down,bandAt,qplus,constant_qty,if_neg (by omega : ¬a+1≤l),
    peak_copy _ _ _ _ _ _ h,peak_cap _ _ _ _ _ _ h,decide_eq_true_eq]
  have k : debit f l m l=f l-m := by simp [debit]
  rw [k];split <;> congr 1 <;> omega

theorem upLaw (c : Cuts) (a b : Int) (m : Nat) (D : Bag) (f : Tail)
    (w : b≤c.h) (n : Int) (pos : 0≤n)
    (rate : ∀ i, a<i → i≤b → n=m+(if i≤credit c then (m:Int) else 0)) :
    up (bandAt a b (replicate m c.h++D) f c.l) (decide (a<b))
      (m+(if c.l≤credit c then (m:Int) else 0)) n =
    bandAt a b D (addC c f m) c.l := by
  have z := peak_shift a b n (replicate m c.h++D) D f (addC c f m) pos (by
    intro i l r
    rw [qplus,constant_qty,if_pos (by omega : i≤c.h),rate i l r]
    unfold addC;omega)
  simp only [up,bandAt,z,decide_eq_true_eq,qplus,constant_qty]
  congr 1
  unfold addC
  repeat' first | split | omega

theorem offer_count (D : Bag) (T h x : Int) (m : Nat) :
    qty (offers T (replicate m x++D)) h =
      (if x≤T-h then (m:Int) else 0)+qty (offers T D) h := by
  simp only [offers,map_append,map_replicate,qplus,constant_qty]
  split <;> split <;> omega

theorem take_ok (c : Cuts) (D : Bag) (f : Tail) (m : Nat) (h : c.l≤c.h) :
    takeR (shape c) (readReg c (replicate m c.l++D) f) m =
      readReg c D (debit f c.l m) := by
  have e : debit f c.l m c.h=min (f c.h) (f c.l-m) := by
    by_cases v : c.h=c.l
    · simp only [v,debit,if_pos (Int.le_refl _)];omega
    · simp [debit,show ¬c.h≤c.l by omega]
  have z : debit f c.l m c.l=f c.l-m := by simp [debit]
  simp only [takeR,readReg,shape,flags,decide_eq_true_eq,e,z,offer_count,qplus,constant_qty,
    if_pos (Int.le_refl _),downLaw _ _ _ _ _ _ (Int.le_refl _),
    downLaw _ _ _ _ _ _ (show c.l≤mid c by unfold mid;omega),credit]
  congr 1 <;> omega

theorem give_ok (c : Cuts) (D : Bag) (f : Tail) (m : Nat) (h : c.l≤c.h) :
    giveR (shape c) (readReg c (replicate m c.h++D) f) m =
      readReg c D (addC c f m) := by
  have v : mid c≤c.h := by unfold mid;omega
  have a := upLaw c c.l (mid c) m D f v (m+(m:Int)) (by omega)
    (by intro i l r;rw [if_pos (by unfold mid at r;omega : i≤credit c)])
  have b := upLaw c (mid c) c.h m D f (Int.le_refl _) m (by omega)
    (by intro i l r;rw [if_neg (by unfold mid at l;omega : ¬i≤credit c)];omega)
  simp only [giveR,readReg,shape,flags,decide_eq_true_eq,a,b,offer_count,qplus,constant_qty,if_pos h]
  unfold addC credit
  congr 1 <;> repeat' first | split | omega

end Compact.Inside
#print axioms Compact.Inside.give_ok
#print axioms Compact.Inside.take_ok
