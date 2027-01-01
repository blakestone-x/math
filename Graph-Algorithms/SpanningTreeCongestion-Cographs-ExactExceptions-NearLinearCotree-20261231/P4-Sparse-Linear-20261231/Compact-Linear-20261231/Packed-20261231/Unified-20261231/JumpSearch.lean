import JumpRun
namespace Compact.Jump
open List Engine Machine

-- Avoid materializing a uniform root, including its initial red tail.
def query (tab : Array Data) (q : Nat) (t : Code) (k : Nat) : Sample :=
  match t with
  | .slot s => ⟨decide (need s k = 0),1,0,0⟩
  | _ => run tab q k t (qty (labels (view k t)))

theorem top_ok (q : Nat) (t : Code) (k : Nat) :
    (query (init q) q t k).yes = true ↔ someRoute k (view k t) 0 [] := by
  unfold query;split
  · rw [view,accepts];simp [qty]
  · next t =>
    rw [run_ok _ _ _ 0 _ (root_state _)]
    constructor
    · intro p
      obtain ⟨i,e⟩ := exists_mem_of_ne_nil _ p
      exact ⟨_,(all_centers q k _ i).mp e⟩
    · rintro ⟨i,p⟩ h
      exact (ne_nil_of_mem ((all_centers q k _ i).mpr p)) h

def cache (x : Input) (j : Nat) (b : List HeadR) :=
  build (indexRate x j b) x 0

theorem query_ok (x : Input) (j k : Nat) :
    (query (init (widthQ x)) (widthQ x) (cache x j ((tower x j).headD [])) k).yes = true ↔
    hit x j k := by
  rw [top_ok,top_book,cache,index_eq,←(compile_ok _ _ _ _).ok 0,quote_sem];rfl

structure Round where
  limit : Nat
  log : List (Nat × Sample)
deriving Repr

def ask (f : Nat → Sample) : Nat → Nat → Nat → Round
| 0,l,_ => ⟨l,[(l,f l)]⟩
| n+1,l,h =>
  if l<h then
    let k := (l+h)/2
    let z := f k
    let r := if z.yes then ask f n l k else ask f n (k+1) h
    ⟨r.limit,(k,z)::r.log⟩
  else ⟨l,[(l,f l)]⟩

def calls (r : Round) := r.log.map fun a => (a.1,a.2.yes)
def summaryR (r : RowR) := r.trace.map fun a => (a.1,!a.2.hits.isEmpty)

theorem asks (x : Input) (j : Nat) (f : Nat → Sample)
    (hf : ∀ k, (f k).yes = true ↔ hit x j k) (n l h : Nat) :
    (ask f n l h).limit = (seek x j n l h).limit ∧
    calls (ask f n l h) = summaryR (seek x j n l h) := by
  have k (i : Nat) : (f i).yes = !(probeR x j i).hits.isEmpty := by
    rw [Bool.eq_iff_iff,hf,←(measured_round x j i).1]
    simp
  induction n generalizing l h with
  | zero => simp [ask,seek,calls,summaryR,k]
  | succ n ih =>
    rw [ask,seek]
    by_cases p : l<h
    · rw [if_pos p,if_pos p]
      cases e : (probeR x j ((l+h)/2)).hits.isEmpty <;>
        simp only [calls,summaryR,k,e,Bool.not_false,Bool.not_true,if_true,Bool.false_eq_true,
          if_false,map_cons,cons.injEq,true_and] <;> exact ih _ _
    · simp [p,calls,summaryR,k]

abbrev Diary := List (Nat × Round)
def search (tab : Array Data) (x : Input) : Nat → Shelf → Nat → Nat → Diary
| 0,s,l,h =>
  let t := cache x 0 (s.headD [])
  [(0,ask (query tab (widthQ x) t) 4 l h)]
| j+1,s,l,h =>
  let t := cache x (j+1) (s.headD [])
  let a := ask (query tab (widthQ x) t) 4 l h
  (j+1,a)::search tab x j s.tail (2*a.limit-6) (2*a.limit+8)

def trace (s : Diary) := s.map fun a => (a.1,a.2.limit,calls a.2)
def legacy (s : Runs) := s.map fun a => (a.1,a.2.limit,summaryR a.2)

theorem search_eq (x : Input) (j l h : Nat) :
    trace (search (init (widthQ x)) x j (tower x j) l h) =
    legacy (downR x j (seek x j 4 l h)) := by
  have o (i : Nat) := asks x i _ (query_ok x i) 4 l h
  induction j generalizing l h with
  | zero =>
    obtain ⟨a,b⟩ := o 0
    simp only [search,trace,legacy,map_cons,map_nil,downR,a,b]
  | succ j ih =>
    obtain ⟨a,b⟩ := o (j+1)
    rw [search,downR]
    simp only [trace,legacy,map_cons,a,b,cons.injEq,true_and]
    exact ih _ _ (fun i => asks x i _ (query_ok x i) 4 _ _)

def adaptive (x : Input) :=
  let j := firstLevel x
  search (init (widthQ x)) x j (tower x j) 0 6

def value (s : Diary) := ((s.getLast?).getD (0,⟨0,[]⟩)).2.limit

theorem adaptive_ok (x : Input) (ok : ConnectedRoot x) :
    let s := adaptive x
    yes x (value s) ∧ (∀ i, yes x i → value s ≤ i) ∧ trace s = legacy (rounded x) := by
  have e : trace (adaptive x) = legacy (rounded x) := search_eq _ _ _ _
  have z := congrArg (fun t : List (Nat × Nat × List (Nat × Bool)) =>
      ((t.getLast?).getD (0,0,[])).2.1) e
  simp only [trace,legacy,getLast?_map] at z
  have p : value (adaptive x) = (lastR (rounded x)).limit := by
    unfold value lastR
    cases h : (adaptive x).getLast? <;> cases g : (rounded x).getLast? <;> rw [h,g] at z <;> exact z
  dsimp only
  rw [p]
  exact ⟨(optimizerR x ok).1,(optimizerR x ok).2.1,e⟩
end Compact.Jump
#print axioms Compact.Jump.adaptive_ok
