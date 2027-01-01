import Pivot
namespace Compact.Jump
open Engine
-- The extra outer union has one isolated vertex. The three-vertex
-- independent side needs two cheapest partners to trip the pivot.
def stress (r : Nat) :=
  Input.split true triple (.split false .v (zig r (2^r)))

theorem starts_join (r n : Nat) : iso (zig r n)=0 ∧ flat (zig r n)=false := by
  cases n <;> exact ⟨rfl,rfl⟩

theorem no_pivot (r : Nat) : pivot (stress r) = false := by
  simp [stress,pivot,enoughIso,flat,iso,(starts_join r _).1,(starts_join r _).2,
    triple,independent,vertices]

theorem stress_size (r : Nat) : vertices (stress r)=7*2^r+10 := by
  rw [stress,vertices,vertices,triple,i_length,vertices,zig_size];omega

theorem stress_tall (r : Nat) : Tall r (2^r+1) (compile (stress r)).2 := by
  simp only [compile,(make_ok _).2.2.2]
  rw [stress,build]
  simp only [if_true,show sub identityRate true=identityRate from rfl,
    show sub identityRate false=identityRate from rfl]
  rw [build,triple,i_length]
  simp only [if_false,Bool.false_eq_true,show sub identityRate true=identityRate from rfl,
    show sub identityRate false=identityRate from rfl]
  obtain ⟨s,e,_⟩ := i_code 2 (0+↑(vertices (.split false .v (zig r (2^r)))))
  rw [e,build,attach (build_tall _ _ _),node,storeSide,if_neg (by simp)]
  exact .next _ _ (build_tall _ _ _)

def rebuild (x : Input) :=
  if pivot x then 0 else phases (bitsR x+1) (compile x).2

theorem residual (r : Nat) :
    ConnectedRoot (stress r) ∧ vertices (stress r)=7*2^r+10 ∧
    r*(4*2^r+7) ≤ rebuild (stress r) := by
  refine ⟨rfl,stress_size _,?_⟩
  have z := stress_size r
  have a : r ≤ (vertices (stress r)).log2 := (Nat.le_log2 (by omega)).mpr (by omega)
  rw [rebuild,no_pivot,if_neg (by decide),show 4*2^r+7=4*(2^r+1)+3 by omega]
  exact tall_cost (stress_tall r) _ (by unfold bitsR Packed.rank;omega)

theorem no_constant (K : Nat) : ∃ x, ConnectedRoot x ∧ K*vertices x < rebuild x := by
  let r := 7*K+1
  obtain ⟨c,z,a⟩ := residual r
  refine ⟨_,c,Nat.lt_of_lt_of_le ?_ a⟩
  rw [z]
  unfold r
  simp only [Nat.add_mul,Nat.mul_add,Nat.mul_one,Nat.one_mul]
  rw [Nat.mul_left_comm K 7,Nat.mul_assoc 7 K,Nat.mul_left_comm K 4]
  omega

end Compact.Jump
#print axioms Compact.Jump.residual
#print axioms Compact.Jump.no_constant
