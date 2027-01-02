import Dirichlet
noncomputable section
open scoped BigOperators
namespace TreeHit
open Finset
open SimpleGraph

def energyRow (w : V→V→ℝ) [Fintype V] (g h : V→ℝ) (a : V) :=
  g a * ∑ v,w a v*(h a-h v)^2

theorem energy_eq_rows (w : V→V→ℝ) [Fintype V] (g h : V→ℝ) :
    energy w g h=∑ a,energyRow w g h a := by
  unfold energy energyRow
  simp_rw [Finset.mul_sum,mul_assoc]

def sharpDelta (n k j : Nat) : ℝ := 2*(sharpSize n k j:ℝ)-1

theorem sharp_leaf_row (n k : Nat) (j : Fin n) (t : Fin (leafProfile n k j)) :
    energyRow (leafWeight n (leafProfile n k)) (sharpG n k) (sharpH n k) (privateVertex j t)=(j.val:ℝ)+1 := by
  unfold energyRow
  rw [sum_neighbors_leaf]
  simp [sharpH,sharpG,level,privateVertex,spineVertex]

theorem sharp_spine_row (n k : Nat) (j : Fin n) :
    energyRow (leafWeight n (leafProfile n k)) (sharpG n k) (sharpH n k) (spineVertex (j.val+1) (by omega))=
      ((j.val:ℝ)+1)*((sharpDelta n k j.val)^2+
        (if j.val+1<n then (sharpDelta n k (j.val+1))^2 else 0)+sharpLeaves n k j.val) := by
  unfold energyRow
  rw [sum_neighbors_spine]
  by_cases hj:j.val+1<n
  · simp only [sharpG,level,spineVertex,privateVertex,sharpH,hj,if_true,dif_pos,Nat.cast_add,Nat.cast_one]
    rw [spineH_step n k (j.val+1),spineH_step n k j.val]
    simp [sharpDelta,leafProfile,nsmul_eq_mul]
    ring_nf
    simp
  · simp only [sharpG,level,spineVertex,privateVertex,sharpH,hj,if_false,Nat.cast_add,Nat.cast_one]
    rw [spineH_step n k j.val]
    simp [sharpDelta,leafProfile,nsmul_eq_mul]
    ring_nf
    simp

theorem sharp_root_row (n k : Nat) :
    energyRow (leafWeight n (leafProfile n k)) (sharpG n k) (sharpH n k) (spineVertex 0 (by omega))=0 := by
  unfold energyRow
  rw [sharpG_boundary,zero_mul]

theorem shifted_sum (n : Nat) (f : Nat→ℝ) :
    (∑ j∈Finset.range n,((j:ℝ)+1)*(if j+1<n then f (j+1) else 0))=
    ∑ j∈Finset.range n,(j:ℝ)*f j := by
  cases n with
  | zero=>simp
  | succ n=>
    conv_lhs => rw [Finset.sum_range_succ]
    conv_rhs => rw [Finset.sum_range_succ']
    simp
    apply Finset.sum_congr rfl
    intro j hj
    simp [not_le_of_gt (Finset.mem_range.mp hj)]

theorem sharp_energy_actual (n k : Nat) :
    energy (leafWeight n (leafProfile n k)) (sharpG n k) (sharpH n k)=sharpPathEnergy n k+sharpSideEnergy n k := by
  rw [energy_eq_rows,Fintype.sum_sum_type,Fin.sum_univ_succ,Fintype.sum_sigma]
  rw [show Sum.inl (0 : Fin (n+1))=spineVertex 0 (by omega) by rfl,sharp_root_row,zero_add]
  have hsp (j : Fin n) : (Sum.inl j.succ : LeafSpineVertex n (leafProfile n k))=spineVertex (j.val+1) (by omega) := rfl
  simp_rw [hsp,sharp_spine_row]
  have hl (j : Fin n) (t : Fin (leafProfile n k j)) :
      (Sum.inr ⟨j,t⟩ : LeafSpineVertex n (leafProfile n k))=privateVertex j t := rfl
  simp_rw [hl,sharp_leaf_row,Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul]
  let F : Nat→ℝ := fun j=>((j:ℝ)+1)*((sharpDelta n k j)^2+(if j+1<n then (sharpDelta n k (j+1))^2 else 0)+sharpLeaves n k j)
  let H : Nat→ℝ := fun j=>(sharpLeaves n k j:ℝ)*((j:ℝ)+1)
  change (∑ x:Fin n,F x.val)+(∑ x:Fin n,H x.val)=_
  rw [Fin.sum_univ_eq_sum_range F,Fin.sum_univ_eq_sum_range H]
  dsimp [F,H]
  simp only [mul_add,Finset.sum_add_distrib]
  rw [shifted_sum n (fun j=>(sharpDelta n k j)^2)]
  unfold sharpPathEnergy sharpSideEnergy
  simp only [sharpDelta,oddWeight,Nat.cast_add,Nat.cast_mul,Nat.cast_ofNat,Nat.cast_one]
  rw [← Finset.sum_add_distrib,← Finset.sum_add_distrib,← Finset.sum_add_distrib]
  rw [← Finset.sum_add_distrib]
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro j _
  ring

end TreeHit

#print axioms TreeHit.energyRow
#print axioms TreeHit.energy_eq_rows
#print axioms TreeHit.sharpDelta
#print axioms TreeHit.sharp_leaf_row
#print axioms TreeHit.sharp_spine_row
#print axioms TreeHit.sharp_root_row
#print axioms TreeHit.shifted_sum
#print axioms TreeHit.sharp_energy_actual
