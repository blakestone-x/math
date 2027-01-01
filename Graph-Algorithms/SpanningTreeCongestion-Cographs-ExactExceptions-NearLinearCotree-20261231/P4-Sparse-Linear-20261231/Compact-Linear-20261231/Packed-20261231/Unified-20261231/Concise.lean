import Limits
namespace Compact.Engine
open List
def shrink (z : Report) : Report := {z with hits:=z.hits.take 1}
def slim (j b q : Nat) (T : Int) : Tree → Nat → Tail → Report
| .tip x c s,base,u =>
  {idle with hits := if test x (White (qty (x++c::s)) u) then [base] else []}
| .fork d l r,base,u =>
  let big := decide (2^j ≤ size l)
  let a := fire big q d (labels l) (side d true T (labels l) (labels r) u)
  let c := fire big q d (labels r) (side d false T (labels r) (labels l) u)
  shrink <| bundle b (size l) big a c (follow a (slim j b q T l base))
    (follow c (slim j b q T r (base+size l)))


theorem shrink_bundle (b l : Nat) (big : Bool) (a c : Finish) (x y : Report) :
    shrink (bundle b l big a c (shrink x) (shrink y)) =
    shrink (bundle b l big a c x y) := by
  simp only [shrink,bundle]
  cases x.hits <;> cases y.hits <;> rfl

theorem slim_eq (j b q : Nat) (T : Int) (t : Tree) (base : Nat) (u : Tail) :
    slim j b q T t base u = shrink (survey j b q T t base u) := by
  induction t generalizing base u with
  | tip x c s =>
    rw [slim,survey]
    split <;> rfl
  | fork d l r il ir =>
    have e (v : Tree) (i : Nat) (z : Finish)
        (ih : ∀ u, slim j b q T v i u = shrink (survey j b q T v i u)) :
        follow z (slim j b q T v i) = shrink (follow z (survey j b q T v i)) := by
      unfold follow
      split
      · exact ih _
      · rfl
    rw [slim,survey,e l _ _ (il base),e r _ _ (ir _),shrink_bundle]

def shortProbe (x : Input) (j : Nat) (b : List HeadR) :=
  let f := indexRate x j b
  fun k : Nat =>
    let t := quoted f k x 0
    slim j (portionR x j) (widthQ x) k t 0 (qty (labels t))

def shortLoop (x : Input) : Nat → Shelf → Nat → Nat → Runs
| 0,s,l,h => [(0,askR (shortProbe x 0 (s.headD [])) 4 l h)]
| j+1,s,l,h =>
  let a := askR (shortProbe x (j+1) (s.headD [])) 4 l h
  (j+1,a)::shortLoop x j s.tail (2*a.limit-6) (2*a.limit+8)

def concise (x : Input) : Transcript :=
  let j := firstLevel x
  let s := tower x j
  ⟨stored s,shortLoop x j s 0 6⟩


def smallRow (r : RowR) : RowR :=
  ⟨r.limit,r.trace.map (fun p => (p.1,shrink p.2))⟩
def smallRuns (s : Runs) : Runs := s.map (fun p => (p.1,smallRow p.2))

theorem short_ask (x : Input) (j : Nat) (b : List HeadR) (f l h : Nat) :
    askR (shortProbe x j b) f l h = smallRow (askR (booked x j b) f l h) := by
  have v (k : Nat) : shortProbe x j b k = shrink (booked x j b k) :=
    slim_eq _ _ _ _ _ _ _
  have eq (z : Report) : (shrink z).hits.isEmpty = z.hits.isEmpty := by
    unfold shrink;cases z.hits <;> rfl
  induction f generalizing l h with
  | zero => simp only [askR,v,smallRow,map_cons,map_nil]
  | succ f ih =>
    rw [askR,askR]
    split
    · simp only [v,eq,ih]
      split <;> rfl
    · simp only [v,smallRow,map_cons,map_nil]

theorem short_loop (x : Input) (j : Nat) (s : Shelf) (l h : Nat) :
    shortLoop x j s l h = smallRuns (loopR x j s l h) := by
  induction j generalizing s l h with
  | zero => rw [shortLoop,loopR,short_ask];rfl
  | succ j ih => rw [shortLoop,loopR,short_ask,ih];rfl

theorem short_charge (x : Input) :
    charge (concise x) = charge (runAll x) ∧
    hitVolume (concise x).rows ≤ countsR (runAll x).rows := by
  have e : (concise x).rows = smallRuns (runAll x).rows := short_loop _ _ _ _ _
  have u : (concise x).storage = (runAll x).storage := rfl
  unfold charge
  rw [e,u]
  constructor
  · simp [workR,weightR,smallRuns,smallRow,shrink,Function.comp_def]
  · generalize (runAll x).rows = s
    induction s with
    | nil => exact Nat.le_refl _
    | cons a s ih =>
      have v : ((smallRow a.2).trace.map (fun e => e.2.hits.length)).sum ≤ a.2.trace.length := by
        simpa [smallRow,shrink,Function.comp_def] using
          sumR a.2.trace (fun e => (e.2.hits.take 1).length) 1 1 (by simp;intros;omega)
      simp only [hitVolume,weightR,smallRuns,countsR,map_cons,sum_cons] at ih ⊢
      exact Nat.add_le_add v ih

theorem compact_schedule (x : Input) (ok : ConnectedRoot x) :
    let t := concise x
    let a := lastR t.rows
    yes x a.limit ∧ (∀ i, yes x i → a.limit ≤ i) ∧
    (∃ z, (a.limit,z) ∈ a.trace ∧ z.hits ≠ []) ∧
    hitVolume t.rows ≤ 5*bitsR x ∧ charge t ≤ 1843557*vertices x := by
  obtain ⟨u,v,m,_,_,c,_,w⟩ := indexed_schedule x ok
  have end_eq (s : Runs) : lastR (smallRuns s) = smallRow (lastR s) := by
    simp only [lastR,smallRuns,getLast?_map]
    cases s.getLast? <;> rfl
  have eq : lastR (concise x).rows = smallRow (lastR (runAll x).rows) := by
    rw [show (concise x).rows = smallRuns (runAll x).rows from short_loop _ _ _ _ _,end_eq]
  dsimp only
  rw [eq,(short_charge x).1]
  refine ⟨u,v,?_,Nat.le_trans (short_charge x).2 c,w⟩
  obtain ⟨z,mem,n⟩ := m
  exact ⟨shrink z,mem_map.mpr ⟨_,mem,rfl⟩,by
    simp only [shrink];cases e : z.hits with
    | nil => contradiction
    | cons => simp⟩
end Compact.Engine
#print axioms Compact.Engine.compact_schedule
