import Transition
namespace Compact.Engine
open List Packed
inductive Tree where
| tip (needs : Bag) (center : Int) (spare : Bag)
| fork (join : Bool) (left right : Tree)
deriving Repr

def labels : Tree → Bag
| .tip x c s => x ++ c::s
| .fork _ l r => labels l ++ labels r

def size (t : Tree) := (labels t).length
theorem positive (t : Tree) : 0 < size t := by
  induction t with
  | tip => simp [size,labels];omega
  | fork j x y hx hy => simp only [size,labels,length_append] at *;omega

def Oriented : Tree → Prop
| .tip .. => True
| .fork _ a b => size a ≤ size b ∧ Oriented a ∧ Oriented b

def branch (join : Bool) (a b : Tree) :=
  if size a ≤ size b then Tree.fork join a b else Tree.fork join b a

def test (x : Bag) (w : Tail) := x.all (fun t => decide (qty x t ≤ w t))

theorem last_test {x y : Bag} : test x (qty y) ↔ Compact.Fits (qty x) (qty y) := by
  simp only [test,all_eq_true,decide_eq_true_eq]
  constructor
  · intro ok i
    rcases ceilSlot x i with m|⟨z,hz,iz,l⟩
    · obtain ⟨_,h,_,k⟩ := stable x
      rw [jumps x i (max i h) (by omega) (fun a ha => .inl (m a ha)),k _ (by omega)]
      exact nonneg _ _
    · rw [jumps x i z iz l]
      exact Int.le_trans (ok z hz) (anti y i z iz)
  · exact fun h t _ => h t

abbrev Route := Sigma Plan
def grow (d : Bool) (T : Int) (B : Bag) (p : Route) : Route :=
  ⟨_,extend d T B p.2⟩

-- The identifier is the first vertex of a terminal in oriented tree order.
def RouteAt (T : Int) : Tree → Nat → Nat → Route → Prop
| .tip x c s,base,i,p => i=base ∧ p = ⟨_,Plan.stop x (c::s)⟩
| .fork d l r,base,i,p =>
    (∃ a, RouteAt T l base i a ∧ p = grow d T (labels r) a) ∨
    (∃ b, RouteAt T r (base+size l) i b ∧ p = grow d T (labels l) b)

theorem desk_swap (A B : Bag) : desk A B = qty (A++B) := by
  funext i;unfold desk;rw [qplus,qplus];omega

theorem route_costs {t : Tree} {T : Int} {base i : Nat} {p : Route}
    (h : RouteAt T t base i p) : qty p.1 = qty (labels t) ∧ base ≤ i ∧ i < base+size t := by
  induction t generalizing p base with
  | tip x c s =>
    rw [RouteAt] at h
    obtain ⟨rfl,rfl⟩ := h
    exact ⟨rfl,by omega,by have := positive (.tip x c s);omega⟩
  | fork d l r il ir =>
    rw [RouteAt] at h
    have e : size (.fork d l r) = size l + size r := length_append
    rcases h with ⟨a,v,rfl⟩|⟨a,v,rfl⟩
    · obtain ⟨k,b,c⟩ := il v
      refine ⟨?_,b,by omega⟩
      change qty (labels r ++ a.1) = qty (labels l ++ labels r)
      funext t; rw [qplus,qplus,k];omega
    · obtain ⟨k,b,c⟩ := ir v
      refine ⟨?_,by omega,by omega⟩
      change qty (labels l ++ a.1) = qty (labels l ++ labels r)
      funext t;rw [qplus,qplus,k]

structure Log where
  hits : List Nat
  ticks : Nat
  bulk : Nat
  forks : Nat
deriving Repr
def zero : Log := ⟨[],0,0,0⟩
def gate (q : Nat) (d : Bool) (A : Bag) (j : Job) (next : Tail → Log) :=
  if pass q d j then next (child q d A j) else zero

def mergeLog (q : Nat) (a b : Job) (x y : Log) : Log :=
  ⟨x.hits++y.hits, a.cost q + b.cost q + x.ticks + y.ticks,
   max (a.cost q-2) (b.cost q-2) + x.bulk + y.bulk, 1+x.forks+y.forks⟩

def evaluate (q : Nat) (T : Int) : Tree → Nat → Tail → Log
| .tip x c s,base,u =>
  ⟨if test x (White (qty (x++c::s)) u) then [base] else [],0,0,0⟩
| .fork d l r,base,u =>
  let a := side d true T (labels l) (labels r) u
  let b := side d false T (labels r) (labels l) u
  mergeLog q a b
    (gate q d (labels l) a (evaluate q T l base))
    (gate q d (labels r) b (evaluate q T r (base+size l)))

def execute (q : Nat) (T : Int) (t : Tree) := evaluate q T t 0 (qty (labels t))
def Succeeds (q : Nat) (w u : Tail) (p : Route) :=
  Accept q p.2 u (White w u)
def Meaning (q : Nat) (T : Int) (t : Tree) (base : Nat) (u : Tail) (i : Nat) :=
  ∃ p, RouteAt T t base i p ∧ Succeeds q (qty (labels t)) u p

theorem one_child {q base i : Nat} {T : Int} {t : Tree} (d light : Bool) (B : Bag) (u : Tail)
    (h : State (desk (labels t) B) u)
    (ih : ∀ v, State (qty (labels t)) v →
      (i ∈ (evaluate q T t base v).hits ↔ Meaning q T t base v i)) :
    let j := side d light T (labels t) B u
    i ∈ (gate q d (labels t) j (evaluate q T t base)).hits ↔
      ∃ p, RouteAt T t base i p ∧ Succeeds q (desk (labels t) B) u (grow d T B p) := by
  intro j
  constructor
  · intro m
    unfold gate at m
    split at m
    · next ok =>
      have g := (project (.stop [] (labels t)) q d light T h rfl).1 ok
      obtain ⟨p,k,y⟩ := (ih _ g).mp m
      exact ⟨p,k,(project p.2 q d light T h (route_costs k).1).2.mpr ⟨ok,y⟩⟩
    · simp [zero] at m
  · rintro ⟨p,k,y⟩
    obtain ⟨ok,m⟩ := (project p.2 q d light T h (route_costs k).1).2.mp y
    unfold gate
    rw [if_pos (show pass q d j = true from ok)]
    exact (ih _ ((project p.2 q d light T h (route_costs k).1).1 ok)).mpr ⟨p,k,m⟩

theorem correct (q : Nat) (T : Int) (t : Tree) (base : Nat) (u : Tail) (i : Nat)
    (h : State (qty (labels t)) u) :
    i ∈ (evaluate q T t base u).hits ↔ Meaning q T t base u i := by
  induction t generalizing base u with
  | tip x c s =>
    obtain ⟨w,e⟩ := h.2
    simp only [labels] at e
    simp only [Meaning,RouteAt,and_assoc,exists_and_left,exists_eq_left,Succeeds,Accept,labels,
      evaluate,e,last_test]
    rw [e]
    by_cases k : test x (qty w) = true
    · rw [if_pos k];simp [Accept,last_test.mp k]
    · rw [if_neg k];simp [Accept,mt last_test.mpr k]
  | fork d l r il ir =>
    have g : State (desk (labels l) (labels r)) u := by rw [desk_swap];exact h
    have x := one_child d true (labels r) u g (il base)
    have y := one_child d false (labels l) u (t:=r) h (ir (base+size l))
    rw [desk_swap] at x
    rw [evaluate]
    simp only [mergeLog,mem_append,x,y,Meaning,RouteAt,labels]
    constructor
    · rintro (⟨p,k,v⟩|⟨p,k,v⟩)
      · exact ⟨_,.inl ⟨p,k,rfl⟩,v⟩
      · exact ⟨_,.inr ⟨p,k,rfl⟩,v⟩
    · rintro ⟨p,(⟨a,k,rfl⟩|⟨a,k,rfl⟩),v⟩
      · exact .inl ⟨a,k,v⟩
      · exact .inr ⟨a,k,v⟩

theorem root_state (t : Tree) : State (qty (labels t)) (qty (labels t)) :=
  ⟨⟨_,rfl⟩,[],by funext i;simp [White,qty]⟩

theorem all_centers (q : Nat) (T : Int) (t : Tree) (i : Nat) :
    i ∈ (execute q T t).hits ↔ ∃ p, RouteAt T t 0 i p ∧ Run false p.2 [] := by
  have eq (p : Route) (k : RouteAt T t 0 i p) :
      Succeeds q (qty (labels t)) (qty (labels t)) p ↔ Run false p.2 [] := by
    unfold Succeeds
    rw [←(route_costs k).1,show White (qty p.1) (qty p.1) = qty [] by funext i;simp [qty,White]]
    exact packed_correct q p.2
  rw [execute,correct _ _ _ _ _ _ (root_state t)]
  exact exists_congr (fun p => and_congr_right (eq p))
end Compact.Engine
#print axioms Compact.Engine.all_centers
