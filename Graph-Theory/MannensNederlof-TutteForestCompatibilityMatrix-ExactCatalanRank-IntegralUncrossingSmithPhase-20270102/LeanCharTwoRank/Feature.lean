import Incidence
open scoped BigOperators
open Module
namespace ForestRank
noncomputable section
local instance : ∀ p : Prop, Decidable p := Classical.propDecidable
variable {K : Type*} [Field K]
noncomputable instance finiteSetoid {α : Type*} [Finite α] : Fintype (Setoid α) := by
  classical
  let f : Setoid α → α→α→Bool := fun p i j=>decide (p i j)
  have h : Function.Injective f := by
    intro p q hpq
    ext i j
    have he := congrFun (congrFun hpq i) j
    simpa [f] using he
  letI : Finite (Setoid α) := Finite.of_injective f h
  exact Fintype.ofFinite _
noncomputable def blockCount {α : Type*} [Fintype α] (p : Setoid α) : ℕ := by
  classical
  exact Fintype.card (Quotient p)
theorem incidence_finrank_count {α : Type*} [Fintype α] (p : Setoid α) :
    finrank K (incidence (K:=K) p) + blockCount p = Fintype.card α := by
  classical
  exact incidence_finrank p
noncomputable def partitionRank {α : Type*} [Fintype α] (p : Setoid α) : ℕ :=
  Fintype.card α-blockCount p
theorem partitionRank_eq {α : Type*} [Fintype α] (p : Setoid α) :
    partitionRank p=finrank K (incidence (K:=K) p) := by
  have h := incidence_finrank_count (K:=K) p
  unfold partitionRank
  omega
theorem compatible_iff {α : Type*} [Fintype α] (p q : Setoid α) :
    partitionRank p+partitionRank q=partitionRank (p⊔q) ↔
    incidence (K:=K) p⊓incidence (K:=K) q=⊥ := by
  rw [partitionRank_eq (K:=K) p,partitionRank_eq (K:=K) q,
      partitionRank_eq (K:=K) (p⊔q),incidence_sup]
  have h := Submodule.finrank_sup_add_finrank_inf_eq (incidence (K:=K) p) (incidence (K:=K) q)
  rw [← Submodule.finrank_eq_zero]
  omega
noncomputable def ForestMatrix (K : Type*) [Field K] (n : ℕ) :
    Matrix (Setoid (Fin (n+1))) (Setoid (Fin (n+1))) K := by
  classical
  exact fun p q=>if partitionRank p+partitionRank q=partitionRank (p⊔q) then 1 else 0
abbrev W (K : Type*) [Field K] (n : ℕ) := incidence (K:=K) (⊤ : Setoid (Fin (n+1)))
noncomputable instance finiteW (n : ℕ) [Fintype K] : Fintype (W K n) := Fintype.ofFinite _
theorem cardW (n : ℕ) : Fintype.card (W (ZMod 2) n)=2^n := by
  classical
  have h := incidence_finrank_count (K:=ZMod 2) (⊤ : Setoid (Fin (n+1)))
  have hcard : blockCount (⊤ : Setoid (Fin (n+1)))=1 := by
    unfold blockCount
    letI : Unique (Quotient (⊤ : Setoid (Fin (n+1)))) :=
      { default := Quotient.mk _ 0
        uniq := fun q=>Quotient.inductionOn q (fun i=>Quotient.sound (by trivial)) }
    exact Fintype.card_unique
  rw [hcard,Fintype.card_fin] at h
  have hd : finrank (ZMod 2) (W (ZMod 2) n)=n := by
    change finrank (ZMod 2) (incidence (⊤ : Setoid (Fin (n+1))))=n
    omega
  rw [Module.card_eq_pow_finrank (K:=ZMod 2),ZMod.card,hd]
noncomputable def feature (n : ℕ) :
    Matrix (Setoid (Fin (n+1))) (W (ZMod 2) n) (ZMod 2) := by
  classical
  exact fun p w=>if w.val∈incidence (K:=ZMod 2) p then 1 else 0
theorem inf_card (n : ℕ) (p q : Setoid (Fin (n+1))) :
    ((Fintype.card {w : W (ZMod 2) n // w.val∈incidence (K:=ZMod 2) p ∧
       w.val∈incidence (K:=ZMod 2) q} : ℕ) : ZMod 2) =
     (if incidence (K:=ZMod 2) p⊓incidence (K:=ZMod 2) q=⊥ then 1 else 0) := by
  classical
  let S := incidence (K:=ZMod 2) p⊓incidence (K:=ZMod 2) q
  letI : Fintype S := Fintype.ofFinite _
  let E : {w : W (ZMod 2) n // w.val∈incidence (K:=ZMod 2) p ∧ w.val∈incidence (K:=ZMod 2) q} ≃ S :=
    { toFun := fun w=>⟨w.val.val,w.prop⟩
      invFun := fun w=>⟨⟨w.val,incidence_mono le_top w.prop.1⟩,w.prop⟩
      left_inv := fun _=>rfl
      right_inv := fun _=>rfl }
  rw [Fintype.card_congr E,Module.card_eq_pow_finrank (K:=ZMod 2),ZMod.card]
  change ((2^finrank (ZMod 2) S : ℕ) : ZMod 2)=if S=⊥ then 1 else 0
  by_cases h : S=⊥
  · rw [h,finrank_bot]
    simp
  · have hd : finrank (ZMod 2) S≠0 := fun hz=>h (Submodule.finrank_eq_zero.mp hz)
    obtain ⟨d,hd'⟩ := Nat.exists_eq_succ_of_ne_zero hd
    have htwo : (2:ZMod 2)=0 := by decide
    rw [hd',if_neg h,Nat.cast_pow,pow_succ,Nat.cast_ofNat,htwo,mul_zero]
theorem forest_factor (n : ℕ) : ForestMatrix (ZMod 2) n=feature n*Matrix.transpose (feature n) := by
  classical
  ext p q
  rw [Matrix.mul_apply]
  simp only [ForestMatrix,feature,Matrix.transpose_apply]
  simp only [compatible_iff (K:=ZMod 2)]
  rw [← inf_card n p q]
  rw [Fintype.card_subtype,Finset.natCast_card_filter]
  apply Finset.sum_congr rfl
  intro w hw
  by_cases hp : w.val∈incidence (K:=ZMod 2) p <;> by_cases hq : w.val∈incidence (K:=ZMod 2) q <;> simp [hp,hq]
theorem forest_rank_upper (n : ℕ) : (ForestMatrix (ZMod 2) n).rank≤2^n := by
  rw [forest_factor]
  exact ((Matrix.rank_mul_le_left _ _).trans (Matrix.rank_le_card_width _)).trans_eq (cardW n)
end
end ForestRank
#print axioms ForestRank.incidence_finrank_count
#print axioms ForestRank.partitionRank_eq
#print axioms ForestRank.compatible_iff
#print axioms ForestRank.cardW
#print axioms ForestRank.inf_card
#print axioms ForestRank.forest_factor
#print axioms ForestRank.forest_rank_upper
