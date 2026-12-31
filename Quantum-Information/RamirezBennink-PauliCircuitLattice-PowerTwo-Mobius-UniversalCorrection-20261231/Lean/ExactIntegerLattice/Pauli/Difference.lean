import Pauli.Downward
namespace Pauli
open scoped BigOperators
variable {α ι : Type*} [DecidableEq α] [Fintype ι] [DecidableEq ι]
variable (S : ι→Finset α)

def C (U : Finset α) : ι→ℤ := fun i=>1-2*B S U i

omit [Fintype ι] [DecidableEq ι] in theorem B_empty : B S ∅=0 := by
  funext i
  simp [B,parity]

omit [Fintype ι] [DecidableEq ι] in theorem sign_character (U : Finset α) (i : ι) :
    C S U i=(-1:ℤ)^(U∩S i).card := by
  unfold C B parity
  rw [Int.neg_pow]
  have H : (U∩S i).card%2=0 ∨ (U∩S i).card%2=1 := by omega
  rcases H with H|H <;> simp [H]

def doubleMap : (ι→ℤ) →ₗ[ℤ] (ι→ℤ) := 2 • LinearMap.id

omit [Fintype ι] [DecidableEq ι] in theorem double_apply (x : ι→ℤ) (i : ι) :
    (doubleMap x) i=2*x i := rfl

omit [Fintype ι] [DecidableEq ι] in theorem double_eq_coordinate :
    (doubleMap : (ι→ℤ)→ₗ[ℤ](ι→ℤ))=coordinateScale (fun _=>2) := by
  apply LinearMap.ext
  intro x
  funext i
  rfl

def differenceLattice : Submodule ℤ (ι→ℤ) :=
  Submodule.span ℤ (Set.range (fun UV : Finset α×Finset α=>C S UV.1-C S UV.2))

omit [Fintype ι] [DecidableEq ι] in theorem difference_eq_double :
    differenceLattice S=(lattice S).map doubleMap := by
  apply le_antisymm
  · apply Submodule.span_le.mpr
    rintro v ⟨⟨U,V⟩,rfl⟩
    have hU : B S U∈lattice S := Submodule.subset_span ⟨U,rfl⟩
    have hV : B S V∈lattice S := Submodule.subset_span ⟨V,rfl⟩
    refine ⟨B S V-B S U,(lattice S).sub_mem hV hU,?_⟩
    funext i
    rw [double_apply]
    simp [C]
    ring
  · rw [lattice,Submodule.map_span]
    apply Submodule.span_le.mpr
    rintro v ⟨p,⟨U,rfl⟩,rfl⟩
    have H : doubleMap (B S U)=C S ∅-C S U := by
      funext i
      rw [double_apply]
      simp [C,B_empty]
    rw [H]
    exact Submodule.subset_span ⟨(∅,U),rfl⟩

omit [Fintype ι] [DecidableEq ι] in theorem double_injective :
    Function.Injective (doubleMap : (ι→ℤ)→ₗ[ℤ](ι→ℤ)) := by
  intro x y h
  funext i
  have H := congrFun h i
  rw [double_apply,double_apply] at H
  omega

noncomputable def differenceIndex : ℕ := (differenceLattice S).toAddSubgroup.index

theorem difference_index_exact :
    differenceIndex S=periodIndex S*2^(Fintype.card ι) := by
  rw [differenceIndex,difference_eq_double,Submodule.map_toAddSubgroup,
    AddSubgroup.index_map_of_injective _ double_injective]
  have H : (doubleMap : (ι→ℤ)→ₗ[ℤ](ι→ℤ)).toAddMonoidHom.range=(coordinateLattice (fun _=>2)).toAddSubgroup := by
    ext x
    change (∃ y,doubleMap y=x) ↔ (∃ y,coordinateScale (fun _=>2) y=x)
    rw [double_eq_coordinate]
  change (lattice S).toAddSubgroup.index*(doubleMap : (ι→ℤ)→ₗ[ℤ](ι→ℤ)).toAddMonoidHom.range.index=_
  rw [H,coordinateLattice_eq_ker,residue_index _ (fun _=>by decide)]
  simp [periodIndex,Finset.prod_const]

theorem normalized_index :
    differenceIndex S/2^(Fintype.card ι)=periodIndex S := by
  rw [difference_index_exact]
  exact Nat.mul_div_cancel _ (pow_pos (by decide) _)

end Pauli

#print axioms Pauli.B_empty
#print axioms Pauli.sign_character
#print axioms Pauli.double_apply
#print axioms Pauli.double_eq_coordinate
#print axioms Pauli.difference_eq_double
#print axioms Pauli.double_injective
#print axioms Pauli.difference_index_exact
#print axioms Pauli.normalized_index
