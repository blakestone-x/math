import Exposure
namespace Compact.Engine
open List
theorem wall_cat (x y : Bag) : wall (x++y) = max (wall x) (wall y) := by
  have pos (a : Bag) : 1 ≤ wall a := by
    induction a with
    | nil => exact Int.le_refl _
    | cons v a ih => rw [wall];omega
  induction x with
  | nil => rw [nil_append,wall];have := pos y;omega
  | cons a s ih => rw [cons_append,wall,ih,wall];omega

structure Info where
  costs : Bag
  reflected : Bag
  top : Int
  mirror : Int
  reads : Nat

def summarize (T : Int) : Tree → Info
| .tip x c s =>
  let a := x++c::s
  let b := offers T a
  ⟨a,b,wall a,wall b,a.length+b.length⟩
| .fork _ l r =>
  let x := summarize T l
  let y := summarize T r
  ⟨x.costs++y.costs,x.reflected++y.reflected,max x.top y.top,max x.mirror y.mirror,
   x.reads+y.reads⟩

/-- The builder caches an Info once at each node. -/
inductive MemoTree where
| leaf (x : Bag) (c : Int) (s : Bag) (info : Info)
| node (d : Bool) (left right : MemoTree) (info : Info)

def info : MemoTree → Info
| .leaf _ _ _ a | .node _ _ _ a => a

def build (T : Int) : Tree → MemoTree
| .tip x c s => .leaf x c s (summarize T (.tip x c s))
| .fork d l r =>
  let a := build T l
  let b := build T r
  let x := info a
  let y := info b
  .node d a b ⟨x.costs++y.costs,x.reflected++y.reflected,max x.top y.top,
    max x.mirror y.mirror,x.reads+y.reads⟩

theorem info_build (T : Int) (t : Tree) : info (build T t) = summarize T t := by
  induction t with
  | tip => rfl
  | fork d l r il ir => rw [build,info,il,ir,summarize]

def meta (T : Int) (a : Bag) : Info :=
  ⟨a,offers T a,wall a,wall (offers T a),2*a.length⟩

theorem memo (T : Int) (t : Tree) : info (build T t) = meta T (labels t) := by
  rw [info_build]
  induction t with
  | tip => simp [summarize,meta,labels,offers];omega
  | fork d l r il ir =>
    rw [summarize,il,ir,labels]
    simp [meta,offers,map_append,wall_cat];omega

theorem cache_reads (T : Int) (x : Input) :
    (info (build T (compileTree T x 0))).reads = 2 * vertices x := by
  rw [memo,←compile_size T x 0]
  rfl

def cachedSide (d light : Bool) (A B : Info) (u : Tail) : Job :=
  let w := White (sumT (qty B.costs) (qty A.costs)) u
  let h := max (max B.top A.top) B.mirror
  if d then
    if light then sparse true true A.costs (qty A.costs) (sumT (qty B.reflected) w) h
    else sparse true false (B.costs++B.reflected) u (qty (B.costs++B.reflected)) h
  else
    if light then sparse false true A.costs (qty A.costs) u h
    else sparse false false B.costs w (qty B.costs) h

theorem cache_eq (T : Int) (d light : Bool) (a b : Bag) (u : Tail) :
    cachedSide d light (meta T a) (meta T b) u = side d light T a b u := by
  simp only [cachedSide,meta,side,desk,sum_eq,wall_cat]

def fast : Nat → MemoTree → Nat → Tail → Log
| _,.leaf x _ _ m,base,u =>
  ⟨if test x (White (qty m.costs) u) then [base] else [],0,0,0⟩
| q,.node d l r _,base,u =>
  let x := info l
  let y := info r
  let a := dispatch q d x.costs (cachedSide d true x y u)
  let b := dispatch q d y.costs (cachedSide d false y x u)
  collect a b (a.resume (fast q l base)) (b.resume (fast q r (base+x.costs.length)))

theorem fast_eq (q : Nat) (T : Int) (t : Tree) :
    fast q (build T t) = measure q T t := by
  induction t with
  | tip => rfl
  | fork d l r il ir =>
    funext base u
    rw [build,fast,il,ir,measure]
    simp only [memo,cache_eq]
    rfl

def cached (x : Input) (T : Int) : Log :=
  let t := build T (compileTree T x 0)
  fast (widthQ x) t 0 (qty (info t).costs)

theorem same_log (x : Input) (T : Int) : cached x T = (checked x T).val := by
  unfold cached
  simp only [fast_eq,memo]
  rfl

theorem cached_decision (x : Input) (T : Int) :
    let z := cached x T
    (z.hits ≠ [] ↔ feasible T x 0 []) ∧
    Evidence (widthQ x) (vertices x) (vertices x) z ∧ z.ticks ≤ 20484*vertices x := by
  rw [same_log]
  exact ⟨input_correct x T,(checked x T).property.2⟩
end Compact.Engine
#print axioms Compact.Engine.cache_reads
#print axioms Compact.Engine.same_log
#print axioms Compact.Engine.cached_decision

namespace Compact.Engine
def cachedFind (x : Input) : Nat → Nat → Nat → Solution
| 0,l,_ => ⟨l,cached x l,[]⟩
| fuel+1,l,h =>
  if l < h then
    let k := (l+h)/2
    let z := cached x k
    let a := if z.hits.isEmpty then cachedFind x fuel (k+1) h else cachedFind x fuel l k
    record k z a
  else ⟨l,cached x l,[]⟩

theorem cached_search (x : Input) (k l h : Nat) :
    cachedFind x k l h = findLimit x k l h := by
  induction k generalizing l h with
  | zero => rw [cachedFind,findLimit,same_log];rfl
  | succ k ih =>
    rw [cachedFind,findLimit]
    simp only [same_log,ih,finishAt]

def solve (x : Input) := cachedFind x (budget x) 0 (2*vertices x)

theorem solved (x : Input) (ok : ConnectedRoot x) :
    let a := solve x
    Best x a ∧ a.final.hits ≠ [] ∧ (entries a).length ≤ budget x+1 ∧
    total (entries a) ≤ (budget x+1)*(20484*vertices x) := by
  unfold solve
  rw [cached_search]
  exact minimum x ok

theorem each_probe (x : Input) (ok : ConnectedRoot x) (e : Entry)
    (h : e ∈ entries (solve x)) :
    (e.2.hits ≠ [] ↔ yes x e.1) ∧
    Evidence (widthQ x) (vertices x) (vertices x) e.2 ∧ e.2.ticks ≤ 20484*vertices x := by
  rw [(solved x ok).1.trace e h,←same_log]
  exact cached_decision x _
end Compact.Engine
#print axioms Compact.Engine.solved
#print axioms Compact.Engine.each_probe
