import Metered
namespace Compact.Jump
open List Engine Machine

structure Cuts where
  l : Int
  h : Int
  t : Int

def mark (p v : Int) : Nat := if v < p then 0 else if p=v then 1 else 2
def band (c : Cuts) (v : Int) :=
  mark c.l v + mark c.h v + mark (c.t-c.l) v + mark (c.t-c.h) v

theorem bound9 (c : Cuts) (v : Int) : band c v < 9 := by
  have k (a : Int) : mark a v ≤ 2 := by unfold mark;repeat' first | split | omega
  unfold band
  have := k c.l;have := k c.h;have := k (c.t-c.l);have := k (c.t-c.h);omega

theorem monotoneMark (p x y : Int) (h : x ≤ y) : mark p x ≤ mark p y := by
  unfold mark;repeat' first | split | omega

theorem reflected (c : Cuts) (v : Int) :
    band c v < band c (c.t-c.h)+1 ↔ c.h ≤ c.t-v := by
  have u (a b : Int) (h : a ≤ b) :
      mark c.l a + mark c.h a + mark (c.t-c.l) a ≤
      mark c.l b + mark c.h b + mark (c.t-c.l) b :=
    Nat.add_le_add (Nat.add_le_add (monotoneMark _ _ _ h) (monotoneMark _ _ _ h))
      (monotoneMark _ _ _ h)
  unfold band
  by_cases h : v ≤ c.t-c.h
  · have := u _ _ h;have := monotoneMark (c.t-c.h) _ _ h;omega
  · have := u (c.t-c.h) v (by omega)
    have k : mark (c.t-c.h) v=2 := by unfold mark;repeat' first | split | omega
    rw [k,show mark (c.t-c.h) (c.t-c.h)=1 by simp [mark]];omega

def frame (c : Cuts) : Window :=
  ⟨band c c.l,band c c.h,band c (c.t-c.l)+1,band c (c.t-c.h)+1⟩

def hist (c : Cuts) : Bag → Nat → Nat
| [],_ => 0
| a::s,i => (if band c a=i then 1 else 0)+hist c s i

theorem hist_join (c : Cuts) (a b : Bag) (i : Nat) :
    hist c (a++b) i = hist c a i+hist c b i := by
  induction a <;> simp [hist, *,Nat.add_assoc]

def buckets (c : Cuts) : Code → Nat → Nat
| .slot a,i => if band c a.cost=i then a.n else 0
| .fork _ l r,i => buckets c l i + buckets c r i
| .terminal d l e t h,i => hist c (labels (view c.t (.terminal d l e t h))) i

theorem bucket_view (c : Cuts) (x : Code) (i : Nat) :
    buckets c x i = hist c (labels (view c.t x)) i := by
  induction x with
  | terminal => rfl
  | fork d l r hl hr => rw [buckets,hl,hr,view,labels,hist_join]
  | slot a =>
    rw [buckets,view,mass]
    generalize a.n=n
    induction n with
    | zero => simp [hist]
    | succ n ih => rw [replicate_succ,hist,←ih];split <;> omega

theorem low_count (c : Cuts) (D : Bag) (n : Nat) :
    ((range n).map (hist c D)).sum =
      (D.map fun v => if band c v < n then 1 else 0).sum := by
  induction n with
  | zero =>
    simp only [range_zero,map_nil,sum_nil]
    induction D with
    | nil => rfl
    | cons a s ih => simp only [map_cons,sum_cons,←ih];simp
  | succ n ih =>
    rw [range_succ,map_append,Sizes.sum_append,ih]
    simp only [map_cons,map_nil,sum_cons,sum_nil,Nat.add_zero]
    clear ih
    induction D with
    | nil => rfl
    | cons v s is =>
      simp only [map_cons,sum_cons,hist]
      by_cases h : band c v<n
      · simp only [if_pos h,if_neg (show band c v ≠ n by omega),
          if_pos (show band c v < n+1 by omega)];omega
      · by_cases g : band c v=n
        · simp only [if_neg h,if_pos g,if_pos (show band c v<n+1 by omega)];omega
        · simp only [if_neg h,if_neg g,if_neg (show ¬ band c v<n+1 by omega)];omega

theorem high_count (c : Cuts) (D : Bag) :
    (((range (frame c).highEnd).map (hist c D)).sum : Int) =
      qty (offers c.t D) c.h := by
  rw [low_count]
  induction D with
  | nil => rfl
  | cons a s ih =>
    simp only [frame,offers,map_cons,sum_cons,reflected,qty,Int.natCast_add] at ih ⊢
    split <;> omega

def redRoot (c : Cuts) (x : Code) : Counts :=
  fun i => if i%2=0 then buckets c x (i/2) else 0

theorem padding (c : Cuts) (x : Code) (i : Nat) (h : 18 ≤ i) : redRoot c x i=0 := by
  unfold redRoot;rw [bucket_view]
  generalize labels (view c.t x)=s
  induction s with
  | nil => simp [hist]
  | cons v xs ih =>
    rw [hist,if_neg (show band c v ≠ i/2 by have := bound9 c v;omega),Nat.zero_add];exact ih

end Compact.Jump
#print axioms Compact.Jump.high_count
