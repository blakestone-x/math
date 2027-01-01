import Phase
namespace Compact.Jump
open Engine Machine List
-- One count per input record for each retained-level rebuild. The two
-- candidates and the size scans cost at most a constant number of such
-- passes. This metric excludes histogram payloads and packed work.
def phases : Nat → Code → Nat
| 0,_ | _+1,.slot _ => 0
| n+1,t => nodes t + phases n (choose t).2

theorem shrinking (t : Code) : nodes (choose t).2 ≤ nodes t := by
  rw [(chosen t).2];exact Nat.le_trans (Nat.min_le_left _ _) (decrease t)

theorem phase_bound (n : Nat) (t : Code) : phases n t ≤ n * nodes t := by
  induction n generalizing t with
  | zero => simp [phases]
  | succ n ih =>
    have h := Nat.le_trans (ih (choose t).2) (Nat.mul_le_mul_left n (shrinking t))
    cases t <;> simp only [phases,Nat.succ_mul] <;> omega

theorem phase_reads (tab : Array Data) (q n j : Nat) (t : Code) :
    visits (lower tab q n j t) ≤ 2*(phases n t+nodes t) ∧
    (lower tab q n j t).tests.length ≤ 2*(n+1) := by
  have k (j k : Nat) (r : Result) (t : Code) :
      visits (checkTwo tab q t j k r) ≤ visits r+2*nodes t ∧
      (checkTwo tab q t j k r).tests.length ≤ r.tests.length+2 := by
    have := query_le tab q k t
    have := query_le tab q (k+1) t
    simp only [checkTwo];split <;> simp only [visits,map_cons,sum_cons,length_cons] <;>
      constructor <;> omega
  induction n generalizing j t with
  | zero =>
    rw [lower,phases]
    have a := k j 0 ⟨0,[],0⟩ t
    simpa [visits] using a
  | succ n ih =>
    let r := lower tab q n (j+1) (choose t).2
    have u := ih (j+1) (choose t).2
    have v := k j (bottom (choose t).1 r.limit) r t
    have z := shrinking t
    unfold r at v
    cases t with
    | slot => simp [lower,phases,visits]
    | terminal | fork =>
      simp only [lower,phases];constructor <;> omega

theorem moved (d : Int) (m : Nat) :
    ∃ s, shrinkBy true (family (2*d) m) = .slot s ∧ s.cost=d := by
  have z : shrinkBy true (sprig (2*d)) = .slot ⟨d,4,0,1,by decide⟩ := by
    simp only [shrinkBy,sprig,if_true,change,coarsen,map_nil,
      show half (2*d+1)=d by unfold half;omega,show half (2*d-1+1)=d by unfold half;omega]
    rw [spider,if_pos ⟨rfl,rfl⟩];rfl
  induction m with
  | zero => exact ⟨_,z,rfl⟩
  | succ m ih =>
    obtain ⟨s,e,c⟩ := ih
    change ∃ s, node false (shrinkBy true (sprig (2*d))) (shrinkBy true (family (2*d) m)) =
      .slot s ∧ s.cost=d
    rw [z,e,node,storeSide,if_pos c]
    exact ⟨_,rfl,rfl⟩

theorem repaired (r m : Nat) :
    let x := bush r m
    let t := (compile x).2
    nodes (choose t).2 ≤ 3 ∧ phases (bitsR x+1) t ≤ 2*m+3+bitsR x*3 := by
  obtain ⟨s,e⟩ := root_shape r m
  have a : (compile (bush r m)).2 = .fork true (.slot s) (family (2^(r+2)) m) :=
    ((make_ok _).2.2.2 0).trans e
  let t := (compile (bush r m)).2
  have p : nodes (choose t).2 ≤ 3 := by
    rw [(chosen t).2]
    apply Nat.le_trans (Nat.min_le_right _ _)
    unfold t;rw [a,Int.pow_succ,Int.mul_comm (2^(r+1))]
    change nodes (node true (.slot (priced half (priced (fun d => d+1) s)))
      (shrinkBy true (family (2*2^(r+1)) m))) ≤ 3
    obtain ⟨v,f,_⟩ := moved (2^(r+1)) m
    rw [f];exact node_bound _ _ _
  refine ⟨p,?_⟩
  have h := Nat.le_trans (phase_bound (bitsR (bush r m)) (choose t).2) (Nat.mul_le_mul_left _ p)
  unfold t at h
  rw [a] at h
  simp only [a,phases,nodes,count_family]
  omega

end Compact.Jump
#print axioms Compact.Jump.repaired
#print axioms Compact.Jump.phase_reads
