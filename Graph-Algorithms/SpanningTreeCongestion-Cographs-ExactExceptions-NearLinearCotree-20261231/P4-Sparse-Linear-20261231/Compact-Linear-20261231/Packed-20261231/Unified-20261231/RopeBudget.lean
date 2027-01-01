import RopeInvariant
namespace Compact.Ropes
open Compact.Engine List

def top (x : Input) (j : Nat) := ((levels (initial x) j).1.headD [])

theorem row_eq (x : Input) (j : Nat) : reveal (top x j)=catalog x j := by
  rw [←top_book,←(levels_ok x _ (initial_ok x) j).1]
  unfold top;cases (levels (initial x) j).1 <;> rfl

theorem short_eq (b : Nat) (r : Row) (p : shortRow b r) :
    total b r = slots (reveal r) := by
  induction r with
  | nil => rfl
  | cons h r i =>
    have e : cost b h.2 = h.2.length := by
      have a (s : List Cell) (u : tiny b s) : cost b s=s.length := by
        induction s with
        | nil => rfl
        | cons c s j =>
          rw [show cost b (c::s)=nodes b c.2+cost b s from rfl,u _ (by simp),
            j (fun d m => u _ (mem_cons_of_mem _ m)),length_cons,Nat.add_comm]
      exact a _ (p _ (by simp))
    have j := i (fun a m => p _ (mem_cons_of_mem _ m))
    simp only [total,slots,reveal,map_cons,expose,length_map,sum_cons,e] at j ⊢
    rw [j]

theorem row_bound (x : Input) (b j : Nat) (h : 2^j ≤ vertices x) :
    good (top x j) ∧ (2^j≤b → shortRow b (top x j)) ∧
    (b<2^j → b*total b (top x j) ≤ 16*vertices x) := by
  induction j with
  | zero =>
    obtain ⟨e,k⟩ := start_ok x b
    exact ⟨e,fun _ => k,fun v => by simp at v;rw [show b=0 by omega];simp⟩
  | succ j ih =>
    have v : 2^j ≤ vertices x := by rw [Nat.pow_succ] at h;omega
    obtain ⟨e,k,r⟩ := ih v
    have z : top x (j+1) = (up (2^(j+1)) (top x j)).1 := rfl
    rw [z]
    obtain ⟨a,d⟩ := up_cost b (2^(j+1)) (top x j)
    refine ⟨good_up _ _ e,fun t => d t (k (by rw [Nat.pow_succ] at t;omega)),?_⟩
    intro t
    apply Nat.le_trans (Nat.mul_le_mul_left b a)
    by_cases u : 2^j≤b
    · rw [short_eq b _ (k u),row_eq]
      have m := catalog_price j x v
      rw [Nat.pow_succ] at t
      have l := Nat.mul_le_mul_right (slots (catalog x j)) (Nat.le_of_lt t)
      rw [Nat.mul_comm (2^j*2),←Nat.mul_assoc] at l
      omega
    · exact r (by omega)

-- One head visit, one parcel visit and the actual binary pruning visits.
def steps (b : Nat) (r : Row) :=
  (r.map fun h => 1+(h.2.map fun t => (cut b t.2 []).2+1).sum).sum
def sweep (b : Nat) (rs : List Row) := (rs.map (steps b)).sum

theorem charge (b : Nat) (r : Row) : steps b r ≤ 2*total b r := by
  induction r with
  | nil => exact Nat.le_refl _
  | cons h r i =>
    have e (s : List Cell) : (s.map fun t => (cut b t.2 []).2+1).sum=2*cost b s := by
      induction s with
      | nil => rfl
      | cons c s u =>
        simp only [map_cons,sum_cons,(cut_ok b c.2 []).2.1,u]
        rw [show cost b (c::s)=nodes b c.2+cost b s from rfl,Nat.mul_add]
    simp only [steps,total,map_cons,sum_cons,e] at i ⊢;omega

theorem across (x : Input) (b j : Nat) (h : 2^j ≤ vertices x) :
    b*sweep b (levels (initial x) j).1 ≤
      2*b*stored (tower x j)+32*(j+1)*vertices x := by
  have k (l : Nat) (v : 2^l ≤ vertices x) :
      b*steps b (top x l) ≤ 2*b*slots (catalog x l)+32*vertices x := by
    obtain ⟨_,u,w⟩ := row_bound x b l v
    have a := Nat.mul_le_mul_left b (charge b (top x l))
    rw [Nat.mul_left_comm] at a
    by_cases e : 2^l≤b
    · rw [short_eq b _ (u e),row_eq] at a
      rw [Nat.mul_assoc];omega
    · have := w (by omega);omega
  have a := k j h
  induction j with
  | zero =>
    change b*(steps b (top x 0)+0) ≤ 2*b*(slots (catalog x 0)+0)+32*1*vertices x
    simpa using a
  | succ j ih =>
    have v : 2^j ≤ vertices x := by rw [Nat.pow_succ] at h;omega
    have u := ih v (k j v)
    have f : (levels (initial x) (j+1)).1 = top x (j+1)::(levels (initial x) j).1 := rfl
    have g : tower x (j+1) = catalog x (j+1)::tower x j := by
      rw [tower,top_book,incremental]
    rw [f,g]
    simp only [sweep,stored,map_cons,sum_cons,Nat.mul_add,Nat.add_mul,Nat.mul_one] at u ⊢
    omega
end Compact.Ropes
