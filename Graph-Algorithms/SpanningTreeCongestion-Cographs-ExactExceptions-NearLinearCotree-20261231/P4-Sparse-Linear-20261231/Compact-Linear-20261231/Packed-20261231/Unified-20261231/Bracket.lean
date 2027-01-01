import Adjacent
namespace Compact.Engine
open List Packed
structure WindowR (x : Input) (j l h : Nat) : Prop where
  low : ∀ i, hit x j i → l ≤ i
  high : hit x j h

def goalR (x : Input) := (solve x).limit

theorem true_limit (x : Input) (ok : ConnectedRoot x) :
    yes x (goalR x) ∧ (∀ i, yes x i → goalR x ≤ i) ∧ goalR x ≤ 2*vertices x := by
  have z := (solved x ok).1
  exact ⟨z.succeeds,z.optimal,z.optimal _ (ceiling x ok)⟩

theorem upperR {x : Input} (ok : ConnectedRoot x) {j i : Nat} (y : hit x j i) :
    (goalR x:Int) ≤ scale j*i+4*(scale j-1) := by
  let w := scale j*i+4*(scale j-1)
  have a := positiveG j
  have p := Int.mul_nonneg (Int.le_of_lt a) (show (0:Int) ≤ i by omega)
  have b : 0 ≤ w := by unfold w;omega
  have t := (true_limit x ok).2.1 w.toNat (hit_lo x j i _ y (by unfold w;omega))
  unfold w at *;omega

theorem lowerR {x : Input} (ok : ConnectedRoot x) {j k : Nat}
    (a : WindowR x j k k) :
    scale j*k ≤ (goalR x:Int)+3*(scale j-1) := by
  have g := positiveG j
  cases k with
  | zero => simp only [Int.natCast_zero,Int.mul_zero];omega
  | succ k =>
    have b : ¬ ((goalR x:Int)+2*(scale j-1) ≤ scale j*k) := by
      intro h
      have := a.low k (hit_hi x j k _ (true_limit x ok).1 h)
      omega
    rw [Int.natCast_succ,Int.mul_add,Int.mul_one];omega

def firstLevel (x : Input) := rank (vertices x)
theorem startR (x : Input) (ok : ConnectedRoot x) :
    WindowR x (firstLevel x) 0 6 := by
  refine ⟨fun _ _ => Nat.zero_le _,hit_hi x _ 6 _ (true_limit x ok).1 ?_⟩
  have a : vertices x < 2^(firstLevel x+1) := Nat.lt_log2_self
  rw [Nat.pow_succ] at a
  have := (true_limit x ok).2.2
  unfold scale;omega

theorem refineR {x : Input} {j k : Nat}
    (h : WindowR x (j+1) k k) : WindowR x j (2*k-6) (2*k+8) :=
  ⟨lower_adj x j k h.low, finer_yes x j k h.high⟩

structure RowR where
  limit : Nat
  trace : List (Nat × Report)
deriving Repr

def seek (x : Input) (j : Nat) : Nat → Nat → Nat → RowR
| 0,l,_ => ⟨l,[(l,probeR x j l)]⟩
| f+1,l,h =>
  if l < h then
    let k := (l+h)/2
    let z := probeR x j k
    let a := if z.hits.isEmpty then seek x j f (k+1) h else seek x j f l k
    ⟨a.limit,(k,z)::a.trace⟩
  else ⟨l,[(l,probeR x j l)]⟩

structure RowOK (x : Input) (j f : Nat) (r : RowR) : Prop where
  exactness : WindowR x j r.limit r.limit
  last : (r.limit,probeR x j r.limit) ∈ r.trace
  count : r.trace.length ≤ f+1
  real : ∀ p ∈ r.trace, p.2 = probeR x j p.1

theorem precede {x : Input} {j f : Nat} {r : RowR} (u : RowOK x j f r) (k : Nat) :
    RowOK x j (f+1) ⟨r.limit,(k,probeR x j k)::r.trace⟩ := by
  refine ⟨u.exactness,mem_cons_of_mem _ u.last,Nat.succ_le_succ u.count,?_⟩
  intro p m
  rcases mem_cons.mp m with rfl|e
  · rfl
  exact u.real p e

theorem seek_ok (x : Input) (j f l h : Nat) (z : WindowR x j l h)
    (room : h-l < 2^f) : RowOK x j f (seek x j f l h) := by
  induction f generalizing l h with
  | zero =>
    have := z.low _ z.high
    rw [Nat.pow_zero] at room
    obtain rfl : l=h := by omega
    exact ⟨z,by simp [seek],by simp [seek],by simp [seek]⟩
  | succ f ih =>
    rw [seek]
    have := z.low _ z.high
    split
    · let k := (l+h)/2
      have key : (probeR x j k).hits.isEmpty = true ↔ ¬hit x j k := by
        rw [isEmpty_iff,←(measured_round x j k).1];simp
      rw [Nat.pow_succ] at room
      dsimp only
      split
      · next no =>
        apply precede (ih (k+1) h _ (by unfold k;omega))
        refine ⟨?_,z.high⟩
        intro i b
        by_cases v : i ≤ k
        · exact False.elim (key.mp no (hit_mono _ _ _ _ v b))
        omega
      · next y =>
        have a : hit x j k := Classical.byContradiction fun e => y (key.mpr e)
        exact precede (ih l k ⟨z.low,a⟩ (by unfold k;omega)) _
    · obtain rfl : l=h := by omega
      exact ⟨z,by simp,by simp,by simp⟩
end Compact.Engine
#print axioms Compact.Engine.refineR
#print axioms Compact.Engine.seek_ok
