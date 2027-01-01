import Narrow
namespace Compact.Engine
open List Packed

/-- A local exit is expanded by the scalar specification. Only large forks
dispatch a packed cursor. -/
def fire (big : Bool) (q : Nat) (d : Bool) (A : Bag) (a : Job) : Finish :=
  if big then dispatch q d A (trimJob a) else
    let j := trimJob a
    let out := (scalar pay (j.x.zip j.y) 0).1
    let v := j.a j.h-j.b j.h
    let cuts := order j.points
    let z := turn d (fun t => max (j.a t-j.b t) (probe cuts out v t))
    ⟨0,d || decide (0 ≤ z a.h),if d then z else White (qty A) z⟩

theorem fire_eq {a : Job} (big : Bool) (q : Nat) (d : Bool) (A : Bag) (v : Legal a) :
    fire big q d A a =
      ⟨if big then (trimJob a).cost q else 0,pass q d a,child q d A a⟩ := by
  cases big with
  | true =>
    change Finish.mk _ (d || decide (0 ≤ turn d ((trimJob a).value q) a.h))
      (if d then turn d ((trimJob a).value q) else White (qty A) (turn d ((trimJob a).value q))) = _
    rw [trim_eq v];rfl
  | false =>
    change Finish.mk 0 (d || decide (0 ≤ turn d (directValue (trimJob a)) a.h))
      (if d then turn d (directValue (trimJob a)) else White (qty A) (turn d (directValue (trimJob a)))) = _
    rw [direct_eq (trim_ok v) q,trim_eq v];rfl

structure Report where
  hits : List Nat
  ticks : Nat
  bulk : Nat
  forks : Nat
  closed : Nat
  front : Nat
deriving Repr

def idle : Report := ⟨[],0,0,0,0,0⟩
def follow (z : Finish) (k : Tail → Report) := if z.keep then k z.state else idle

/-- Close both child runs at a large fork. A small fork prefixes its
light-side code to the heavy run, closing a portion on overflow. -/
def bundle (b l : Nat) (big : Bool) (a c : Finish) (x y : Report) : Report :=
  let spill := b < l+y.front
  ⟨x.hits++y.hits,a.ticks+c.ticks+x.ticks+y.ticks,
    max (a.ticks-2) (c.ticks-2)+x.bulk+y.bulk,
    (if big then 1 else 0)+x.forks+y.forks,
    if big then x.closed+y.closed+2 else if spill then y.closed+1 else y.closed,
    if big then 0 else if spill then l else l+y.front⟩

def survey (j b q : Nat) (T : Int) : Tree → Nat → Tail → Report
| .tip x c s,base,u =>
  {idle with hits := if test x (White (qty (x++c::s)) u) then [base] else []}
| .fork d l r,base,u =>
  let big := decide (2^j ≤ size l)
  let a := fire big q d (labels l) (side d true T (labels l) (labels r) u)
  let c := fire big q d (labels r) (side d false T (labels r) (labels l) u)
  bundle b (size l) big a c (follow a (survey j b q T l base))
    (follow c (survey j b q T r (base+size l)))

structure Valid (j b q H n : Nat) (z : Report) : Prop where
  walk : Walk j 24 q H n z.bulk
  ticks : z.ticks ≤ 2*z.bulk+4*z.forks
  forks : (z.forks+1)*2^j ≤ max n (2^j)
  portions : b*z.closed+z.front ≤ 2*n+2*b*z.forks

theorem stopped (j b q H n : Nat) : Valid j b q H n idle :=
  ⟨.stop _ _,by simp [idle],by simp [idle];omega,by simp [idle]⟩

variable {j b q H l m : Nat} {x y : Report} {a c : Job}
def counted (big : Bool) (q : Nat) (a : Job) (d : Bool) (A : Bag) : Finish :=
  ⟨if big then (trimJob a).cost q else 0,pass q d a,child q d A a⟩

theorem combined (p : 0<l) (le : l≤m) (ix : Valid j b q l l x) (iy : Valid j b q H m y)
    (ha : 2^j ≤ l → Limited j l H a) (hc : 2^j ≤ l → Limited j l H c)
    (d : Bool) (A B : Bag) :
    let big := decide (2^j ≤ l)
    Valid j b q H (l+m) (bundle b l big (counted big q a d A) (counted big q c d B) x y) := by
  obtain ⟨wx,tx,fx,px⟩ := ix
  obtain ⟨wy,ty,fy,py⟩ := iy
  by_cases h : 2^j ≤ l
  · simp only [h,decide_true,bundle,counted,if_true]
    constructor
    · by_cases k : (trimJob c).cost q-2 ≤ (trimJob a).cost q-2
      · rw [Nat.max_eq_left k];exact .fork p le (ha h) wx wy
      · rw [Nat.max_eq_right (by omega : (trimJob a).cost q-2 ≤ (trimJob c).cost q-2)]
        exact .fork p le (hc h) wx wy
    · dsimp only;omega
    · simp only [Nat.add_mul,Nat.one_mul] at fx fy ⊢;omega
    · simp only [Nat.mul_add,Nat.mul_one];omega
  · simp only [h,decide_false,bundle,counted,Bool.false_eq_true,if_false]
    constructor
    · exact Walk.fork (x:=[]) (y:=[]) p le (by simp [Packed.Fits]) wx wy
    · dsimp only;omega
    · simp only [Nat.add_mul,Nat.one_mul] at fx fy ⊢;omega
    · split <;> simp only [Nat.mul_add,Nat.mul_one] <;> omega
end Compact.Engine
namespace Compact.Engine
open List Packed

def Agrees (j b q H : Nat) (T : Int) (t : Tree) (base : Nat) (u : Tail) :=
  let z := survey j b q T t base u
  z.hits = (evaluate q T t base u).hits ∧ Valid j b q H (size t) z

theorem next_survey {j b q H : Nat} {T : Int} {t : Tree} {base : Nat} {B : Bag} {u : Tail}
    (d light big : Bool) (s : State (desk (labels t) B) u)
    (ih : ∀ v, State (qty (labels t)) v → Agrees j b q H T t base v) :
    let a := side d light T (labels t) B u
    let z := follow (counted big q a d (labels t)) (survey j b q T t base)
    z.hits = (gate q d (labels t) a (evaluate q T t base)).hits ∧ Valid j b q H (size t) z := by
  simp only [follow,counted,gate]
  split
  · next e => exact ih _ ((project (.stop [] (labels t)) q d light T s rfl).1 e)
  · exact ⟨rfl,stopped _ _ _ _ _⟩

theorem accounting (t : Tree) (j b q : Nat) (T : Int) (base H : Nat) (u : Tail)
    (o : Oriented t) (v : Thin j t) (s : State (qty (labels t)) u) (h : size t ≤ H) :
    Agrees j b q H T t base u := by
  induction t generalizing H u base with
  | tip x c sp =>
    refine ⟨rfl,?_⟩
    exact ⟨.stop _ _,by simp [survey,idle],by simp [survey,idle];omega,by simp [survey,idle]⟩
  | fork d L R il ir =>
    obtain ⟨lt,ol,orr⟩ := o
    obtain ⟨sp,vl,vr⟩ := v
    have g : State (desk (labels L) (labels R)) u := by rw [desk_swap];exact s
    have r : State (desk (labels R) (labels L)) u := s
    have e : size (.fork d L R) = size L + size R := length_append
    rw [e] at h
    have hr : size R + size L ≤ H := by omega
    let big := decide (2^j ≤ size L)
    have left := next_survey (q:=q) (T:=T) (base:=base) (H:=size L) d true big g
      (fun w a => il _ _ _ ol vl a (Nat.le_refl _))
    have right := next_survey (q:=q) (T:=T) (base:=base+size L) (H:=H) d false big r
      (fun w a => ir _ _ _ orr vr a (by omega))
    have a := (resources d true T _ _ u g H h).1
    have c := (resources d false T _ _ u r H hr).1
    unfold Agrees
    rw [survey,evaluate,e,fire_eq big _ _ _ a,fire_eq big _ _ _ c]
    constructor
    · exact (congrArg (fun a => a ++ _) left.1).trans (congrArg (fun b => _ ++ b) right.1)
    · exact combined (positive L) lt left.2 right.2
        (fun m => narrow d true T g h (sp m)) (fun m => narrow d false T r hr (sp m)) d _ _

def bitsR (x : Input) := rank (vertices x)+1
def portionR (x : Input) (j : Nat) := min (2^j) (bitsR x)
def probeR (x : Input) (j k : Nat) :=
  let t := quoted (rates x j) k x 0
  survey j (portionR x j) (widthQ x) k t 0 (qty (labels t))

theorem measured_round (x : Input) (j k : Nat) :
    let z := probeR x j k
    (z.hits ≠ [] ↔ hit x j k) ∧
    Valid j (portionR x j) (widthQ x) (vertices x) (vertices x) z := by
  let t := quoted (rates x j) k x 0
  have eq : size t = vertices x := quote_size _ _ _ _
  obtain ⟨m,c⟩ := accounting t j (portionR x j) (widthQ x) k 0 (vertices x) _
    (quote_order _ _ _ _) (thin_quote (rates_ok x j) _ _ _) (root_state _) (Nat.le_of_eq eq)
  rw [eq] at c
  refine ⟨?_,c⟩
  unfold probeR hit
  rw [m,←quote_sem _ _ _ _ 0]
  have law := all_centers (widthQ x) k t
  constructor
  · intro u
    obtain ⟨i,e⟩ := List.exists_mem_of_ne_nil _ u
    exact ⟨i,(law i).mp e⟩
  · rintro ⟨i,p⟩ e
    have y := (law i).mpr p
    change (execute _ _ t).hits = [] at e
    rw [e] at y;exact List.not_mem_nil y
end Compact.Engine
#print axioms Compact.Engine.measured_round
