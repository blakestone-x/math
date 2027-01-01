import CacheTree
namespace Compact.Jump
open List Engine Machine

-- A cache hit inspects a fixed-size record, never the absorbed children.
structure Sample where
  yes : Bool
  slots : Nat
  forks : Nat
  ticks : Nat
deriving Repr

def empty : Sample := ⟨false,0,0,0⟩

def pool (x y : Sample) (cost : Nat) : Sample :=
  ⟨x.yes || y.yes,x.slots+y.slots,1+x.forks+y.forks,cost+x.ticks+y.ticks⟩

def useJob (z : Finish) (f : Tail → Sample) := if z.keep then f z.state else empty

def job (tab : Array Data) (q : Nat) (d light : Bool) (T : Int) (A B : Bag) (u : Tail) :=
  applyJob tab true q d A (side d light T A B u)

def run (tab : Array Data) (q : Nat) (T : Int) : Code → Tail → Sample
| .slot s,u => ⟨decide ((need s T : Int) ≤ (s.n:Int)-u s.cost),1,0,0⟩
| .terminal d l e thick h,u =>
  let m := if d+l ≤ T then 0 else if thick then 1 else e+1
  let D := replicate (e+2) d ++ replicate (e+2) l ++ h
  ⟨decide ((m:Int) ≤ qty D l-u l),0,0,0⟩
| .fork d l r,u =>
  let A := labels (view T l)
  let B := labels (view T r)
  let a := job tab q d true T A B u
  let x := useJob a (run tab q T l)
  if x.yes then pool x empty a.ticks
  else
    let b := job tab q d false T B A u
    pool x (useJob b (run tab q T r)) (a.ticks+b.ticks)

def found (z : Log) := z.hits ≠ []

theorem uniform (n : Nat) (c : Int) (D : Bag) (u : Tail) (h : State (qty D) u) :
    test (replicate n c) (White (qty D) u) = true ↔ (n:Int) ≤ qty D c-u c := by
  obtain ⟨W,e⟩ := h.2
  change _ ↔ (n:Int) ≤ White (qty D) u c
  rw [e,last_test,uniform_needs]

theorem follow_eq (q : Nat) (T : Int) (t : Code) (base : Nat) (u : Tail)
    (d light : Bool) (B : Bag)
    (h : State (desk (labels (view T t)) B) u)
    (ih : ∀ v, State (qty (labels (view T t))) v →
      ((run (init q) q T t v).yes = true ↔ found (evaluate q T (view T t) base v))) :
    let A := labels (view T t)
    let a := side d light T A B u
    (useJob (job (init q) q d light T A B u) (run (init q) q T t)).yes = true ↔
    found (gate q d A a (evaluate q T (view T t) base)) := by
  intro A a
  have law := (resources d light T A B u h _ (Nat.le_refl _)).1
  simp only [job,same_job,fire_eq true q d A law,useJob,gate]
  split
  · next k => exact ih _ ((project (.stop [] A) q d light T h rfl).1 k)
  · simp [empty,found,zero]

theorem tiptest (b : Bool) (i : Nat) : (if b then [i] else []) ≠ [] ↔ b=true := by
  cases b <;> simp

theorem not_and_or_eq {A B : Prop} : ¬(A ∧ B) ↔ ¬A ∨ ¬B := by
  classical
  by_cases a : A <;> simp [a]

theorem run_ok (q : Nat) (T : Int) (t : Code) (base : Nat) (u : Tail)
    (h : State (qty (labels (view T t))) u) :
    (run (init q) q T t u).yes = true ↔ found (evaluate q T (view T t) base u) := by
  induction t generalizing base u with
  | slot s =>
    have k := uniform (need s T) s.cost _ _ h
    rw [view,mass,constant_qty,if_pos (Int.le_refl _)] at k
    rw [run,view,model,evaluate]
    simp only [found,decide_eq_true_eq]
    have v := mass s T
    simp only [model,labels] at v
    rw [v,tiptest];exact k.symm
  | terminal d l e thick head =>
    let m := if d+l ≤ T then 0 else if thick then 1 else e+1
    have p := terminal_perm d l e m head (by unfold m;repeat' first | split | omega)
    have k := uniform m l _ _ h
    rw [view,labels] at k
    rw [show qty _ = _ from funext (qperm p)] at k
    rw [run,view,evaluate]
    simp only [found,decide_eq_true_eq]
    rw [show qty _ = _ from funext (qperm p)]
    rw [tiptest];exact k.symm
  | fork d l r il ir =>
    rw [view] at h
    have g : State (desk (labels (view T l)) (labels (view T r))) u := by
      rw [desk_swap];exact h
    have a := follow_eq q T l base u d true _ g (il base)
    have b := follow_eq q T r (base+size (view T l)) u d false _ h (ir _)
    rw [run,view,evaluate]
    simp only [found,mergeLog,ne_eq,append_eq_nil_iff,not_and_or_eq] at a b ⊢
    split
    · next y => simp only [pool,y,Bool.true_or,true_iff];exact .inl (a.mp y)
    · simp only [pool,Bool.or_eq_true,a,b]

end Compact.Jump
#print axioms Compact.Jump.run_ok
