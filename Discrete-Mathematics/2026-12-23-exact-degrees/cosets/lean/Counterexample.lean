import Blocks

/-! A counterexample to Kourovka 20.99 at k=49. The family uses actual
left cosets of Mathlib subgroups. No assumptions on an external checker. -/
namespace Packing49
open scoped Pointwise

def base (i : Fin 49) := (block i).1

def subgroup (i : Fin 49) : Subgroup G where
  carrier := {x | x ∈ (block i).2}
  one_mem' := (verify i).1
  mul_mem' := fun {x y} hx hy => ((verify i).2.1 x hx).2.1 y hy
  inv_mem' := fun {x} hx => ((verify i).2.1 x hx).1

theorem actualIndex (i : Fin 49) : (subgroup i).index = idx i := by
  have coe : (subgroup i : Set G) = ↑(block i).2.toFinset := by
    ext x
    exact List.mem_toFinset.symm
  have hc : Nat.card (subgroup i) = (block i).2.length := by
    change Nat.card ↥(subgroup i : Set G) = _
    rw [coe]
    change Nat.card ↥(block i).2.toFinset = _
    rw [Nat.card_eq_fintype_card, Fintype.card_coe,
        List.toFinset_card_of_nodup (verify i).2.2.1]
  apply Nat.eq_of_mul_eq_mul_right (verify i).2.2.2.1
  rw [(verify i).2.2.2.2, ← hc, Subgroup.index_mul_card, order]

theorem separated (i : Fin 49) (z : G)
    (hz : z ∈ base i • (subgroup i : Set G)) : tag z = i.val := by
  obtain ⟨u,hu,rfl⟩ := Set.mem_smul_set.mp hz
  exact ((verify i).2.1 u hu).2.2

private theorem numerical : ∀ i j : Fin 49, i ≠ j → Nat.gcd (idx i) (idx j) = 48 := by
  decide +kernel

theorem counterexample :
    Nat.card G = 288 ∧
    ∃ (a : Fin 49 → G) (U : Fin 49 → Subgroup G),
      (∀ i, (U i).FiniteIndex) ∧
      (∀ i j, i ≠ j → Disjoint (a i • (U i : Set G)) (a j • (U j : Set G))) ∧
      ∀ i j, i ≠ j → Nat.gcd (U i).index (U j).index = 48 := by
  refine ⟨order,base,subgroup,?_,?_,?_⟩
  · intro i
    constructor
    rw [actualIndex]
    unfold idx
    split <;> first | decide | split <;> decide
  · intro i j hij
    apply Set.disjoint_left.mpr
    intro z hi hj
    exact hij (Fin.ext ((separated i z hi).symm.trans (separated j z hj)))
  · intro i j hij
    rw [actualIndex,actualIndex]
    exact numerical i j hij

/-- Sun's universal assertion for arbitrary groups in universe zero. -/
def Sun : Prop :=
  ∀ (L : Type) [Group L] (k : ℕ), 1 < k →
    ∀ (a : Fin k → L) (U : Fin k → Subgroup L),
      (∀ i, (U i).FiniteIndex) →
      (∀ i j, i ≠ j → Disjoint (a i • (U i : Set L)) (a j • (U j : Set L))) →
      ∃ i j, i ≠ j ∧ k ≤ Nat.gcd (U i).index (U j).index

theorem sun_false : ¬ Sun := by
  intro h
  obtain ⟨_,a,U,hf,hd,hg⟩ := counterexample
  obtain ⟨i,j,hij,hl⟩ := h G 49 (by decide) a U hf hd
  rw [hg i j hij] at hl
  exact (by decide : ¬ 49 ≤ 48) hl

#print axioms counterexample
#print axioms sun_false
end Packing49
