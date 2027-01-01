import InsideRAM
import NormI
namespace Compact.Inside
open List Engine Jump Machine Packed

def weight (T : Int) (t : Code) := size (view T t)

theorem shrink (c : Cuts) (t : Code) (b : Nat) :
    weight c.t (rest c t b) + Machine.volume (gather c t b).steps = weight c.t t := by
  induction t generalizing b with
  | slot | terminal => rfl
  | fork d l r _ ih =>
    cases l with
    | slot a =>
      rw [gather,rest]
      by_cases h : a.n≤b
      · rw [dif_pos h,if_pos h]
        by_cases e : a.cost=price c d
        · rw [if_pos e,if_pos (show a.cost=(if d then c.h else c.l) from e)]
          have v := ih (b-a.n)
          rw [show weight c.t (.fork d (.slot a) r) = a.n+weight c.t r by
            simp only [weight,size,view,labels,Jump.mass,length_append,length_replicate]]
          simp only [enclose,Machine.volume,map_cons,sum_cons,micro] at v ⊢;omega
        · rw [if_neg e,if_neg (show a.cost ≠ (if d then c.h else c.l) from e)];rfl
      · rw [dif_neg h,if_neg h];rfl
    | fork | terminal => rfl

def edges (t : Code) (T : Int) : Cuts :=
  let D := labels (view T t)
  let v := D.headD 0
  ⟨D.foldr min v,D.foldr max v,T⟩

theorem encloses (t : Code) (T : Int) :
    (edges t T).l≤(edges t T).h ∧ Within (edges t T) (labels (view T t)) := by
  have k (D : Bag) (a : Int) : D.foldr min a≤a ∧ a≤D.foldr max a ∧
      ∀ i ∈ D, D.foldr min a ≤ i ∧ i ≤ D.foldr max a := by
    induction D with
    | nil => simp
    | cons i s ih =>
      rw [foldr_cons,foldr_cons]
      refine ⟨by omega,by omega,?_⟩
      intro j h
      rcases mem_cons.mp h with rfl|v
      · omega
      · have := ih.2.2 _ v;omega
  have h := k (labels (view T t)) ((labels (view T t)).headD 0)
  exact ⟨Int.le_trans h.1 h.2.1,h.2.2⟩

def useBlock (c : Cuts) (t : Code) (b : Nat) :=
  let n := Machine.volume (gather c t b).steps
  decide (0<n ∧ b≤2*n)

variable {b : Nat} {B : Store b}
abbrev Worker (B : Store b) := Code → Tail → State B → Bool × State B
-- Force the two shared inputs before the child closure is returned.
-- In particular f j.h must not be evaluated on every subsequent query.
@[noinline] def pinned (f : Tail) (pts : Bag) (out : List Nat) (top : Int) : Tail :=
  fun t => max (f t) (probe pts out top t)

@[noinline] def frozen (j : Job) : Tail × Unit :=
  let f := fun z => j.a z-j.b z
  (pinned f (order j.points) (decode (run 12 pay (stream 12 j.x) (stream 12 j.y) 0).1) (f j.h),())

def prepare (T : Int) (d : Bool) (A B : Bag) (u : Tail) :=
  let j := side d false T A B u
  let v := turn d (frozen j).1
  (d || decide (0 ≤ v j.h), if d then v else White (qty A) v)

theorem prepare_eq : prepare = push := by rfl

def gate (recall : Worker B) (T : Int) (j : Bool) (a r : Code) (f : Tail) (s : State B) :=
  let z := prepare T j (labels (view T a)) (labels (view T r)) f
  if z.1 then recall a z.2 s else (false,s)

def scalar (recall : Worker B) (T : Int) (j : Bool) (a r : Code) (f : Tail) (s : State B) :=
  let u := gate recall T j a r f {s with forks := s.forks+1}
  if u.1 then u else gate recall T j r a f u.2

-- Cache the three boundary samples, so an arbitrary additional query
-- consults the incoming tail at only one moving coordinate.
@[noinline] def retain (c : Cuts) (d : Tail) (a b e : Int) : Tail :=
  fun i =>
    let v := d i
    max (max v (if i≤c.l then a else v))
      (max (if i≤c.h then b else v) (if i≤credit c then e else v))

@[noinline] def lifted (c : Cuts) (z : Tag) (f : Tail) (anchor : Int) : Tail :=
  fun t =>
    let v := f t + if t ≤ credit c then z.joins else 0
    if t≤c.l then v-z.unions
    else min v (anchor+if t≤credit c then z.lo else z.hi)

@[noinline] def preparedRed (c : Cuts) (z : Tag) (D U A : Tail) : Tail × Unit :=
  let w := lifted c z (White D U) (White D U c.l)
  let d := fun i => A i - w i
  (retain c d (d (c.l+1)) (d (c.h+1)) (d (credit c+1)),())


theorem fast_eq (c : Cuts) (z : Tag) (D U A : Tail) :
    (preparedRed c z D U A).1=redOut c z D U A := by
  have v (d : Tail) (t a : Int) : (if t≤a then d (a+1) else d t) = capAt d a t := by
    unfold capAt;split
    · rw [Int.max_eq_right (by omega)]
    · rw [Int.max_eq_left (by omega)]
  have eq : lifted c z (White D U) (White D U c.l) = lift c z (White D U) := rfl
  funext i;simp only [preparedRed,eq,retain,←v,redOut,roof]

def leap (recall : Worker B) (c : Cuts) (t : Code) (f : Tail) (s : State B) :=
  let z := consult (sampleKey c t b f) s
  match z.1.1 with
  | .found => (true,z.2)
  | .failed => (false,z.2)
  | .more => recall (rest c t b) (preparedRed c z.1.2 (cost c.t t) f (cost c.t (rest c t b))).1 z.2

def visitTree (B : Store b) (T : Int) : Nat → Worker B
| 0,_,_,s => (false,s)
| _+1,.slot a,f,s => (decide ((need a T:Int)≤(a.n:Int)-f a.cost),s)
| _+1,.terminal d l e w head,f,s =>
  let m := if d+l≤T then 0 else if w then 1 else e+1
  (decide ((m:Int)≤cost T (.terminal d l e w head) l-f l),s)
| n+1,t@(.fork j a r),f,s =>
  let c := edges t T
  if useBlock c t b then leap (visitTree B T n) c t f s
  else scalar (visitTree B T n) T j a r f s

def Bill (s t : State B) (n : Nat) := b*t.asks ≤ b*s.asks+2*n
def Spec (T : Int) (n : Nat) (g : Worker B) :=
  ∀ t, weight T t ≤ n → ∀ f, Engine.State (cost T t) f → ∀ s,
    ((g t f s).1=true ↔ solution T t f) ∧ Bill s (g t f s).2 (weight T t)
theorem gate_ok (T : Int) (n : Nat) (g : Worker B) (ih : Spec T n g)
    (j : Bool) (a r : Code) (h : weight T a ≤ n) (R : Bag) (i : Nat) (s : State B)
    (f : Tail) (v : Engine.State (desk (labels (view T a)) (labels (view T r))) f)
    (w : White (desk (labels (view T a)) (labels (view T r))) f=qty R) :
    ((gate g T j a r f s).1=true ↔
      useSide T j (labels (view T r)) R (someRoute T (view T a) i)) ∧
    Bill s (gate g T j a r f s).2 (weight T a) := by
  obtain ⟨x,y⟩ := push_ok T j a _ f i R v w
  rw [x];unfold gate;rw [prepare_eq]
  dsimp only
  split
  · next z => rw [and_iff_right z];exact ih a h _ (y z) s
  · next z => simp [Bill,z]

end Compact.Inside
