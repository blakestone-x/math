import LinearBuild
namespace Compact.Jump
open Engine Machine List

theorem fewer (tab : Array Data) (q n j : Nat) (t : Code) :
    (climb tab q n j t).tests.length ≤ 2*n := by
  induction n generalizing j t with
  | zero => simp [climb]
  | succ n ih =>
    have k (r : Result) (p : r.tests.length ≤ 2*n) :
        (refineAt tab q t j r).tests.length ≤ 2*(n+1) := by
      simp only [refineAt];split <;> simp only [length_cons] <;> omega
    cases t with
    | slot => simp [climb]
    | terminal | fork => exact k _ (ih _ _)

theorem probe_count (x : Input) : (quick x).tests.length ≤ 2*(bitsR x+1) := by
  rw [quick_eq];exact fewer _ _ _ _ _

def reading (s : Sample) := s.slots + s.forks

theorem read_le (tab : Array Data) (q : Nat) (T : Int) (t : Code) (u : Tail) :
    reading (run tab q T t u) ≤ nodes t := by
  induction t generalizing u with
  | slot => exact Nat.le_refl _
  | terminal => exact Nat.zero_le _
  | fork d a b ia ib =>
    have w (r : Code) (h : ∀ z, reading (run tab q T r z) ≤ nodes r) (v : Finish) :
        reading (useJob v (run tab q T r)) ≤ nodes r := by
      unfold useJob;split
      · apply h
      · exact Nat.zero_le _
    have x := w a ia (job tab q d true T (labels (view T a)) (labels (view T b)) u)
    have y := w b ib (job tab q d false T (labels (view T b)) (labels (view T a)) u)
    rw [run,nodes]
    split <;> simp only [reading,pool,empty] at * <;> omega

theorem query_le (tab : Array Data) (q : Nat) (k : Nat) (t : Code) :
    reading (query tab q t k) ≤ nodes t := by
  unfold query;split
  · exact Nat.le_refl _
  · apply read_le

def visits (r : Result) := (r.tests.map (fun a => reading a.2.2)).sum

-- Exactly the number of Code records inspected by the coarsen passes.
def passes : Nat → Code → Nat
| 0,_ | _+1,.slot _ => 0
| n+1,t => nodes t + passes n (coarsen t)

theorem passes_le (n : Nat) (t : Code) : passes n t ≤ n * nodes t := by
  induction n generalizing t with
  | zero => simp [passes]
  | succ n ih =>
    have h := Nat.le_trans (ih (coarsen t)) (Nat.mul_le_mul_left n (decrease t))
    cases t <;> simp only [passes,Nat.succ_mul] <;> omega

theorem reuse_cost (tab : Array Data) (q n j : Nat) (t : Code) :
    visits (climb tab q n j t) ≤ 2 * passes n t := by
  induction n generalizing t j with
  | zero => simp [visits,climb]
  | succ n ih =>
    have k (r : Result) (h : visits r ≤ 2*passes n (coarsen t)) :
        visits (refineAt tab q t j r) ≤ 2*(nodes t+passes n (coarsen t)) := by
      have := query_le tab q (2*r.limit) t
      have := query_le tab q (2*r.limit+1) t
      simp only [refineAt]
      split <;> simp only [visits,map_cons,sum_cons] at * <;> omega
    cases t with
    | slot => simp [passes,visits,climb]
    | terminal | fork => exact k _ (ih _ _)

def cacheCost (x : Input) :=
  let m := make x
  let t := m.emit 0
  m.records + passes (bitsR x+1) t + visits (quick x)

theorem charged (x : Input) :
    cacheCost x ≤ 2*vertices x + 3*passes (bitsR x+1) (build identityRate x 0) ∧
    cacheCost x ≤ (2+6*(bitsR x+1))*vertices x := by
  have u : visits (optimized x) ≤ 2*passes (bitsR x+1) (build identityRate x 0) := reuse_cost _ _ _ _ _
  have a := (make_ok x).2.1
  have b := Nat.le_trans (passes_le (bitsR x+1) (build identityRate x 0))
    (Nat.mul_le_mul_left _ (Nat.le_of_succ_le (initial x 0)))
  rw [Nat.mul_left_comm,Nat.add_mul,Nat.one_mul] at b
  simp only [cacheCost,(make_ok x).2.2.2,quick_eq,Nat.add_mul,Nat.mul_assoc 6]
  constructor <;> omega

theorem clique_slot (n : Nat) (p : Int) :
    ∃ s, build identityRate (complete n) p = .slot s ∧
      s.cost = p+n ∧ s.n = n+1 ∧ s.dear = 0 := by
  induction n generalizing p with
  | zero =>
    exact ⟨⟨p,1,0,0,by decide⟩,rfl,by simp,rfl,rfl⟩
  | succ n ih =>
    obtain ⟨s,e,c,z,v⟩ := ih (p+1)
    rw [complete,build]
    simp only [if_true,vertices,complete_size,show sub identityRate true=identityRate from rfl,
      show sub identityRate false=identityRate from rfl,Int.natCast_one,e,build,node,storeSide]
    have f : s.cost=identityRate [] (p+↑(n+1:Nat)) := by unfold identityRate;omega
    rw [if_pos f]
    refine ⟨_,rfl,?_,?_,?_⟩ <;> simp [combine,identityRate,z] <;> omega

theorem clique_jump (n : Nat) :
    quick (complete n) = ⟨0,[],1⟩ ∧ cacheCost (complete n) = 2*n+1 := by
  obtain ⟨s,e,c,a,v⟩ := clique_slot n 0
  have h : quick (complete n) = ⟨0,[],1⟩ := by
    rw [quick_eq,optimized,e,climb,solveSlot,if_pos v]
  have w : (make (complete n)).records = 2*n+1 := by
    clear h v e c a s
    induction n with
    | zero => rfl
    | succ n ih => rw [complete,make,make];simp only;omega
  simp only [cacheCost,h,w,(make_ok _).2.2.2,e,passes,visits,map_nil,sum_nil,Nat.add_zero,
    and_self]

end Compact.Jump
#print axioms Compact.Jump.charged
#print axioms Compact.Jump.clique_jump
