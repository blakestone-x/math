import ProbeCost
namespace Compact.Jump
open Engine Machine

def independent : Nat → Input
| 0 => .v
| n+1 => .split false .v (independent n)
def bunch : Nat → Input
| 0 => .spider false 0 false .v
| m+1 => .split false (.spider false 0 false .v) (bunch m)

def bush (r m : Nat) := Input.split true (independent (2^(r+2)-3)) (bunch m)

theorem i_length (n : Nat) : vertices (independent n) = n+1 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [independent,vertices,vertices,ih];omega

theorem b_length (n : Nat) : vertices (bunch n) = 4*(n+1) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [bunch,vertices,ih]
    have e : vertices (.spider false 0 false .v)=4 := rfl
    rw [e];omega

def sprig (d : Int) := Code.terminal d (d-1) 0 false []
def family (d : Int) : Nat → Code
| 0 => sprig d
| m+1 => .fork false (sprig d) (family d m)

theorem i_code (n : Nat) (p : Int) :
    ∃ s, build identityRate (independent n) p = .slot s ∧ s.cost=p := by
  induction n with
  | zero => exact ⟨⟨p,1,0,0,by decide⟩,rfl,rfl⟩
  | succ n ih =>
    obtain ⟨s,e,c⟩ := ih
    rw [independent,build]
    simp only [Bool.false_eq_true,if_false,show sub identityRate true=identityRate from rfl,
      show sub identityRate false=identityRate from rfl,e,build,node,storeSide]
    rw [if_pos (show s.cost=identityRate [] p from c)]
    exact ⟨_,rfl,rfl⟩

theorem b_code (m : Nat) (p : Int) :
    build identityRate (bunch m) p = family (p+2) m := by
  have e : build identityRate (.spider false 0 false .v) p = sprig (p+2) := by
    simp [build,spider,sprig,bodies,legs,identityRate]
    <;> omega
  induction m with
  | zero => exact e
  | succ n ih =>
    rw [bunch,build]
    simp only [Bool.false_eq_true,if_false,show sub identityRate true=identityRate from rfl,
      show sub identityRate false=identityRate from rfl,e,ih]
    cases n <;> rfl

theorem root_shape (r m : Nat) :
    ∃ s, build identityRate (bush r m) 0 =
      .fork true (.slot s) (family (2^(r+2)) m) := by
  rw [bush,build]
  simp only [if_true,Int.zero_add,show sub identityRate true=identityRate from rfl,
    show sub identityRate false=identityRate from rfl,b_code,i_length]
  obtain ⟨s,e,_⟩ := i_code (2^(r+2)-3) (vertices (bunch m))
  have h : 4 ≤ 2^(r+2) := Nat.pow_le_pow_right (by decide : 0 < (2:Nat)) (by omega : 2 ≤ r+2)
  rw [e,show (↑(2^(r+2)-3+1:Nat):Int)+2=2^(r+2) by have a := Int.natCast_pow (b:=2) (n:=r+2);rw [show (↑(2:Nat):Int)=2 from rfl] at a;omega]
  exact ⟨s,by cases m <;> rfl⟩

theorem down_family (d : Int) (m : Nat) : coarsen (family (2*d) m) = family d m := by
  have h : coarsen (sprig (2*d)) = sprig d := by
    unfold sprig
    rw [coarsen,show half (2*d)=d by unfold half;omega,
      show half (2*d-1)=d-1 by unfold half;omega,spider,if_neg (by omega)]
    rfl
  induction m with
  | zero => exact h
  | succ m ih =>
    rw [family,coarsen,h,ih];cases m <;> rfl

theorem count_family (d : Int) (m : Nat) : nodes (family d m) = 2*m+1 := by
  induction m with
  | zero => rfl
  | succ m ih => rw [family,nodes,ih];have e : nodes (sprig d)=1 := rfl;omega

theorem persists (j n m : Nat) (s : Slot) (h : j ≤ n) :
    j*(2*m+3) ≤ passes n (.fork true (.slot s) (family (2^j) m)) := by
  induction j generalizing n s with
  | zero => simp
  | succ j ih =>
    cases n with
    | zero => omega
    | succ n =>
      simp only [passes,nodes,count_family,coarsen,Int.pow_succ]
      rw [Int.mul_comm (2^j),down_family,Nat.succ_mul]
      have e : node true (.slot (priced half s)) (family (2^j) m) =
          .fork true (.slot (priced half s)) (family (2^j) m) := by cases m <;> rfl
      rw [e];have := ih n (priced half s) (by omega);omega

theorem bush_cost (r : Nat) :
    let x := bush r (2^r-1)
    ConnectedRoot x ∧ vertices x = 8*2^r-2 ∧ (r+2)*(2*2^r+1) ≤ cacheCost x := by
  have p : 0 < 2^r := Nat.pow_pos (by decide)
  let x := bush r (2^r-1)
  have z : vertices x = 8*2^r-2 := by
    rw [show x=bush r (2^r-1) from rfl,bush,vertices,i_length,b_length,Nat.pow_add];omega
  have w : r+2 ≤ bitsR x+1 := by
    have : r ≤ (vertices x).log2 := (Nat.le_log2 (by omega)).mpr (by omega)
    unfold bitsR Packed.rank;omega
  refine ⟨rfl,z,?_⟩
  obtain ⟨s,e⟩ := root_shape r (2^r-1)
  have k := persists (r+2) _ (2^r-1) s w
  rw [show 2*(2^r-1)+3=2*2^r+1 by omega] at k
  unfold cacheCost
  simp only [(make_ok _).2.2.2,e]
  exact Nat.le_trans k (Nat.le_trans (Nat.le_add_left _ _) (Nat.le_add_right _ _))

end Compact.Jump
#print axioms Compact.Jump.bush_cost
