import Repair
namespace Compact.Jump
open Engine

def triple := independent 2
def zig (r : Nat) : Nat → Input
| 0 => .split true triple (independent (2^r+2))
| n+1 => .split true triple (.split false triple (zig r n))

theorem zig_size (r n : Nat) : vertices (zig r n) = 2^r + 6 + 6*n := by
  induction n with
  | zero => rw [zig,vertices,triple,i_length,i_length];omega
  | succ n ih => rw [zig,vertices,vertices,triple,i_length,ih];omega

-- Only the separation of the final two costs matters. All intermediate
-- costs and both stored capacity fields are unrestricted.
inductive Tall (r : Nat) : Nat → Code → Prop
| base (s t : Slot) (gap : (2:Int)^r ≤ s.cost-t.cost) :
    Tall r 0 (.fork true (.slot s) (.slot t))
| next {n : Nat} {t : Code} (s v : Slot) (p : Tall r n t) :
    Tall r (n+1) (.fork true (.slot s) (.fork false (.slot v) t))

theorem attach {r n : Nat} {t : Code} (p : Tall r n t) (s : Slot) :
    node false (.slot s) t = .fork false (.slot s) t := by
  cases p <;> simp [node,storeSide]

theorem build_tall (r n : Nat) (a : Int) :
    Tall r n (build identityRate (zig r n) a) := by
  induction n generalizing a with
  | zero =>
    rw [zig,build,triple,i_length,i_length]
    simp only [if_true,show sub identityRate true=identityRate from rfl,
      show sub identityRate false=identityRate from rfl]
    obtain ⟨s,e,z⟩ := i_code 2 (a+↑(2^r+2+1:Nat))
    obtain ⟨v,f,y⟩ := i_code (2^r+2) (a+↑(2+1:Nat))
    have eq := Int.natCast_pow (b:=2) (n:=r)
    rw [show (↑(2:Nat):Int)=2 from rfl] at eq
    have h : 0 < (2:Nat)^r := Nat.pow_pos (by decide)
    rw [e,f,node,storeSide,if_neg (by omega)]
    exact .base _ _ (by omega)
  | succ n ih =>
    rw [zig,build]
    simp only [if_true,show sub identityRate true=identityRate from rfl,
      show sub identityRate false=identityRate from rfl]
    rw [build,triple,i_length]
    simp only [if_false,Bool.false_eq_true,show sub identityRate true=identityRate from rfl,
      show sub identityRate false=identityRate from rfl]
    obtain ⟨s,e,_⟩ := i_code 2 (a+↑(vertices (.split false (independent 2) (zig r n))))
    obtain ⟨v,f,_⟩ := i_code 2 (a+↑(2+1:Nat))
    rw [e,f,attach (ih _),node,storeSide,if_neg (by simp)]
    exact .next _ _ (ih _)

theorem phase_node (b d : Bool) (a c : Code) :
    shrinkBy b (.fork d a c) = node d (shrinkBy b a) (shrinkBy b c) := by cases b <;> rfl

theorem phase_slot (b : Bool) (s : Slot) :
    shrinkBy b (.slot s) = .slot (priced (roundBy b) s) := by
  cases b
  · simp [shrinkBy,priced,coarsen,roundBy,half,bias]
  · rfl

theorem next_tall {r n : Nat} {t : Code} (p : Tall (r+1) n t) (b : Bool) :
    Tall r n (shrinkBy b t) := by
  induction p with
  | base s v h =>
    have k : (2:Int)^r ≤ (priced (roundBy b) s).cost-(priced (roundBy b) v).cost := by
      rw [Int.pow_succ] at h
      simp only [priced,roundBy,half];omega
    have z : 0 < (2:Int)^r := Int.pow_pos (by decide)
    rw [phase_node,phase_slot,phase_slot,node,storeSide,if_neg (by omega)]
    exact .base _ _ k
  | next s v p ih =>
    rw [phase_node,phase_node,phase_slot,phase_slot,attach ih,node,storeSide,if_neg (by simp)]
    exact .next _ _ ih

theorem tall_nodes {r n : Nat} {t : Code} (p : Tall r n t) : nodes t = 4*n+3 := by
  induction p <;> simp only [nodes] <;> omega

theorem tall_cost {r n : Nat} {t : Code} (p : Tall r n t) (k : Nat) (h : r ≤ k) :
    r*(4*n+3) ≤ phases k t := by
  induction r generalizing k t with
  | zero => simp
  | succ r ih =>
    cases k with
    | zero => omega
    | succ k =>
      have e : phases (k+1) t = nodes t+phases k (choose t).2 := by cases p <;> rfl
      have u : Tall r n (choose t).2 := by rw [(chosen t).1];exact next_tall p _
      rw [e,tall_nodes p,Nat.succ_mul]
      have := ih u k (by omega);omega

theorem survives (r : Nat) :
    let x := zig r (2^r)
    ConnectedRoot x ∧ vertices x = 7*2^r+6 ∧
    r*(4*2^r+3) ≤ phases (bitsR x+1) (compile x).2 := by
  let x := zig r (2^r)
  have e : vertices x = 7*2^r+6 := by unfold x;rw [zig_size];omega
  have c : ConnectedRoot x := by unfold x;cases (2:Nat)^r <;> rfl
  have a : r ≤ (vertices x).log2 := (Nat.le_log2 (by omega)).mpr (by omega)
  refine ⟨c,e,?_⟩
  rw [compile]
  simp only [(make_ok _).2.2.2]
  apply tall_cost (build_tall r _ _)
  change r ≤ (vertices x).log2+1+1
  omega
end Compact.Jump
#print axioms Compact.Jump.survives
