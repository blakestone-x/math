import Lower
namespace Compact.Machine
open Engine List

-- Evaluate one range plan at every binary node with both sides heavy
-- enough to use the directory. A policy can depend on node, level, and
-- threshold. The estimate permits the worst policy separately per probe.
abbrev Policy := Input → Nat → Nat → Nat × Nat

def tour (p : Policy) (w j k : Nat) : Input → Nat
| .v | .spider .. => 0
| .split d a b =>
  let e := p (.split d a b) j k
  let own := if w*w ≤ min (vertices a) (vertices b)
             then probes (visit e.1 e.2 w 0) else 0
  own + tour p w j k a + tour p w j k b

theorem at_node (p : Policy) (w j k : Nat) (x : Input) :
    w*w*tour p w j k x + (1+4*w)*min (w*w) (vertices x) ≤ (1+4*w)*vertices x := by
  induction x with
  | v | spider =>
    rw [tour,Nat.mul_zero,Nat.zero_add]
    exact Nat.mul_le_mul_left _ (Nat.min_le_right _ _)
  | split d a b ha hb =>
    rw [tour,vertices,Nat.mul_add (1+4*w),Nat.mul_add (w*w),Nat.mul_add (w*w)]
    split
    · next h =>
      have h1 : w*w ≤ vertices a := by omega
      have h2 : w*w ≤ vertices b := by omega
      rw [Nat.min_eq_left h1] at ha
      rw [Nat.min_eq_left h2] at hb
      rw [Nat.min_eq_left (show w*w ≤ vertices a + vertices b by omega)]
      let e := p (.split d a b) j k
      have ht := Nat.mul_le_mul_left (w*w) (tile_cost e.1 e.2 w 0)
      rw [Nat.mul_comm (w*w) (1+4*w)] at ht
      unfold e at ht;omega
    · have h := Nat.mul_le_mul_left (1+4*w) (show
          min (w*w) (vertices a+vertices b) ≤ min (w*w) (vertices a)+min (w*w) (vertices b)
          by omega)
      rw [Nat.mul_add] at h
      rw [Nat.mul_zero];omega

def atLevels (p : Policy) (x : Input) (s : Runs) :=
  (s.map (fun e => (e.2.trace.map (fun z => tour p (bitsR x) e.1 z.1 x)).sum)).sum

theorem per_level (p : Policy) (x : Input) (s : Runs) :
    bitsR x * bitsR x * atLevels p x s ≤ countsR s * ((1+4*bitsR x)*vertices x) := by
  induction s with
  | nil => simp [atLevels,countsR]
  | cons a s ih =>
    simp only [atLevels,countsR,map_cons,sum_cons] at ih ⊢
    rw [Nat.mul_add,Nat.add_mul]
    apply Nat.add_le_add _ ih
    apply sumR
    intro z _
    exact Nat.le_trans (Nat.le_add_right _ _) (at_node p _ _ _ _)

theorem across_search (p : Policy) (x : Input) (ok : ConnectedRoot x) :
    atLevels p x (compute x).rows ≤ 25*vertices x := by
  have h : countsR (compute x).rows ≤ 5*bitsR x := by
    rw [equivalent,show (concise x).rows = smallRuns (runAll x).rows from short_loop _ _ _ _ _]
    obtain ⟨_,_,_,_,_,c,_,_⟩ := indexed_schedule x ok
    simpa [countsR,smallRuns,smallRow,Function.comp_def] using c
  let w := bitsR x
  have pos : 0 < w := Nat.succ_pos _
  apply Nat.le_of_mul_le_mul_left _ (Nat.mul_pos pos pos)
  refine Nat.le_trans (per_level p x _) ?_
  have hi : 1+4*bitsR x ≤ 5*bitsR x := by unfold w at pos;omega
  refine Nat.le_trans (Nat.mul_le_mul h (Nat.mul_le_mul_right (vertices x) hi)) ?_
  rw [←Nat.mul_assoc, Nat.mul_mul_mul_comm 5 (bitsR x) 5 (bitsR x),
      Nat.mul_comm (5*5),Nat.mul_assoc]
  exact Nat.le_refl _

theorem key_budget (x : Input) (h : 512 ≤ bitsR x) (s : List (Query (bitsR x/512))) :
    let b := bitsR x/512
    (portionBatch s).1 = s.map (fun q => execute q.w q.s q.x) ∧
    roots b + s.length*4 + (portionBatch s).2*(leaves b+b) ≤ s.length*4 + 4*vertices x := by
  have v : 2^bitsR x ≤ 2*vertices x := by
    unfold bitsR Packed.rank
    rw [Nat.pow_succ,Nat.mul_comm]
    exact Nat.mul_le_mul_left _ (Nat.log2_self_le (Nat.ne_of_gt (order_pos x)))
  exact memo_execute (Nat.le_trans (Nat.pow_le_pow_right (by decide) (by omega)) v) (by omega) _
end Compact.Machine
#print axioms Compact.Machine.across_search
#print axioms Compact.Machine.key_budget
