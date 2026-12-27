import SquareCES
import Mathlib.LinearAlgebra.Matrix.PosDef

noncomputable section
namespace SquareCES
open Matrix
open scoped BigOperators
variable {n : ℕ}
section Witness
open scoped ComplexOrder

abbrev Pair (n : ℕ) := I n × I n

def gen (k : Fin 4) : Mat n := ![psi1,psi2,psi3,M] k

@[simp] theorem gen0 : gen (n:=n) 0 = psi1 := rfl
@[simp] theorem gen1 : gen (n:=n) 1 = psi2 := rfl
@[simp] theorem gen2 : gen (n:=n) 2 = psi3 := rfl
@[simp] theorem gen3 : gen (n:=n) 3 = M := rfl

def G : Matrix (Pair n) (Fin 4) ℂ := fun p k => gen k p.1 p.2

def Q : Matrix (Pair n) (Pair n) ℂ := G * Gᴴ

def sampleRow : Fin 4 → Pair n :=
  ![(i0,i1),(i0,i2),(i0,i3),(i3,i0)]

theorem G_sample_identity : (G (n:=n)).submatrix sampleRow id = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [G,gen,sampleRow,psi1,psi2,psi3,M,Matrix.single_apply,
      Matrix.one_apply,i0,i1,i2,i3,i4,Fin.ext_iff]

theorem G_rank_four : (G (n:=n)).rank=4 := by
  apply le_antisymm
  · simpa using (G (n:=n)).rank_le_card_width
  · have h := (G (n:=n)).rank_submatrix_le sampleRow id
    rw [G_sample_identity,Matrix.rank_one,Fintype.card_fin] at h
    exact h

theorem Q_rank_four : (Q (n:=n)).rank=4 := by
  rw [Q,Matrix.rank_self_mul_conjTranspose,G_rank_four]

theorem Q_psd : (Q (n:=n)).PosSemidef :=
  Matrix.posSemidef_self_mul_conjTranspose _

def witness : Matrix (Pair n) (Pair n) ℂ := fun p q =>
  Q (p.1,q.2) (q.1,p.2)

def negRows : Fin 2 → Pair n := ![(i0,i0),(i1,i1)]

theorem witness_bad_block :
    (witness (n:=n)).submatrix negRows negRows =
      !![0, -1; -1, 0] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [witness,Q,G,negRows,Matrix.mul_apply,Matrix.conjTranspose_apply,
      Fin.sum_univ_four,psi1,psi2,psi3,M,Matrix.single_apply,i0,i1,i2,i3,i4,Fin.ext_iff]

-- Explicit witness has negative quadratic form on (1,1) in the two-coordinate block.
theorem witness_not_psd : ¬(witness (n:=n)).PosSemidef := by
  intro h
  have hb := h.submatrix negRows
  rw [witness_bad_block] at hb
  have hn := (Matrix.posSemidef_iff_dotProduct_mulVec.mp hb).2 (![1,1] : Fin 2 → ℂ)
  norm_num [Matrix.mulVec,dotProduct,Fin.sum_univ_two] at hn

theorem Q_range : (Q (n:=n)).mulVecLin.range = (G (n:=n)).mulVecLin.range := by
  apply Submodule.eq_of_le_of_finrank_le
  · rw [Q,Matrix.mulVecLin_mul]
    exact LinearMap.range_comp_le_range _ _
  · change (G (n:=n)).rank ≤ (Q (n:=n)).rank
    rw [Q_rank_four,G_rank_four]

theorem G_apply (z : Fin 4 → ℂ) (p : Pair n) :
    (G *ᵥ z) p = (combine z) p.1 p.2 := by
  simp [Matrix.mulVec,dotProduct,G,Fin.sum_univ_four,combine,smul_eq_mul]
  ring

theorem Q_support (B : Mat n) :
    (fun p : Pair n => B p.1 p.2) ∈ (Q (n:=n)).mulVecLin.range ↔ B ∈ V n := by
  rw [Q_range]
  constructor
  · rintro ⟨z,hz⟩
    refine ⟨z,?_⟩
    ext i j
    have he := congrFun hz (i,j)
    change (G *ᵥ z) (i,j) = B i j at he
    rw [G_apply] at he
    exact he
  · rintro ⟨z,rfl⟩
    refine ⟨z,?_⟩
    funext p
    exact G_apply z p

def prodVec (x y : I n → ℂ) : Pair n → ℂ := fun p => x p.1 * y p.2

def crossSwap : (Pair n × Pair n) ≃ (Pair n × Pair n) where
  toFun pq := ((pq.1.1,pq.2.2),(pq.2.1,pq.1.2))
  invFun pq := ((pq.1.1,pq.2.2),(pq.2.1,pq.1.2))
  left_inv := by rintro ⟨⟨a,b⟩,⟨c,d⟩⟩; rfl
  right_inv := by rintro ⟨⟨a,b⟩,⟨c,d⟩⟩; rfl

theorem witness_product_eq (x y : I n → ℂ) :
    star (prodVec x y) ⬝ᵥ (witness *ᵥ prodVec x y) =
    star (prodVec x (fun j => star (y j))) ⬝ᵥ
      (Q *ᵥ prodVec x (fun j => star (y j))) := by
  classical
  simp only [dotProduct,Matrix.mulVec,Pi.star_apply,prodVec,StarMul.star_mul,star_star,
    witness,Finset.mul_sum]
  let f : Pair n × Pair n → ℂ := fun pq =>
    (star (y pq.1.2) * star (x pq.1.1)) *
      (Q (pq.1.1,pq.2.2) (pq.2.1,pq.1.2) * (x pq.2.1 * y pq.2.2))
  let g : Pair n × Pair n → ℂ := fun pq =>
    (y pq.1.2 * star (x pq.1.1)) *
      (Q pq.1 pq.2 * (x pq.2.1 * star (y pq.2.2)))
  change (∑ p, ∑ q, f (p,q)) = ∑ p, ∑ q, g (p,q)
  rw [← Fintype.sum_prod_type f,← Fintype.sum_prod_type g]
  apply Fintype.sum_equiv (crossSwap (n:=n))
  rintro ⟨⟨a,b⟩,⟨c,d⟩⟩
  simp only [f,g,crossSwap,Equiv.coe_fn_mk]
  ring

theorem witness_block_positive (x y : I n → ℂ) :
    0 ≤ star (prodVec x y) ⬝ᵥ (witness *ᵥ prodVec x y) := by
  rw [witness_product_eq]
  exact Q_psd.dotProduct_mulVec_nonneg _

theorem witness_hermitian : (witness (n:=n)).IsHermitian := by
  apply Matrix.IsHermitian.ext_iff.mpr
  intro p q
  exact Q_psd.1.apply (p.1,q.2) (q.1,p.2)

theorem Q_zero_iff (v : Pair n → ℂ) :
    star v ⬝ᵥ (Q *ᵥ v) = 0 ↔ Gᴴ *ᵥ v = 0 := by
  rw [Q,← Matrix.mulVec_mulVec,Matrix.dotProduct_mulVec,← Matrix.conjTranspose_conjTranspose G,
      Matrix.vecMul_conjTranspose,star_star,Matrix.conjTranspose_conjTranspose,dotProduct_star_self_eq_zero]

theorem G_adj_apply (B : Mat n) (k : Fin 4) :
    (Gᴴ *ᵥ (fun p : Pair n => B p.1 p.2)) k = hs (gen k) B := by
  rfl

theorem hs_smul_left (a : ℂ) (B C : Mat n) :
    hs (a • B) C = star a * hs B C := by
  simp only [hs,Matrix.smul_apply,smul_eq_mul,StarMul.star_mul,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro p hp
  ring

theorem gen_mem (k : Fin 4) : gen (n:=n) k ∈ V n := by
  fin_cases k <;> simp [psi1_mem,psi2_mem,psi3_mem,M_mem]

theorem G_adj_zero_iff (B : Mat n) :
    Gᴴ *ᵥ (fun p : Pair n => B p.1 p.2) = 0 ↔ ∀ C ∈ V n, hs C B = 0 := by
  constructor
  · intro h C hC
    have hk (k : Fin 4) : hs (gen k) B=0 := by
      have he := congrFun h k
      simpa only [G_adj_apply,Pi.zero_apply] using he
    obtain ⟨z,rfl⟩ := hC
    change hs (combine z) B=0
    simp [combine,hs_add_left,hs_smul_left,←gen0,←gen1,←gen2,←gen3,hk]
  · intro h
    funext k
    rw [G_adj_apply,Pi.zero_apply]
    exact h _ (gen_mem k)

theorem witness_zero_iff (x y : I n → ℂ) :
    star (prodVec x y) ⬝ᵥ (witness *ᵥ prodVec x y)=0 ↔
      OrthProduct x (fun i => star (y i)) := by
  rw [witness_product_eq,Q_zero_iff]
  exact G_adj_zero_iff (Matrix.vecMulVec x (fun i => star (y i)))

theorem witness_zero_missing_coordinate (x y : I n → ℂ)
    (h : star (prodVec x y) ⬝ᵥ (witness *ᵥ prodVec x y)=0) :
    prodVec x y (i0,i3)=0 := by
  have he := (orth_partial_missing_coordinate ((witness_zero_iff x y).mp h)).1
  simpa [prodVec] using he

def witnessZeroSpan (n : ℕ) : Submodule ℂ (Mat n) :=
  Submodule.span ℂ { C | ∃ x y : I n → ℂ,
      star (prodVec x y) ⬝ᵥ (witness *ᵥ prodVec x y)=0 ∧ C=Matrix.vecMulVec x y }

theorem witnessZeroSpan_eq : witnessZeroSpan n = partialSpan n := by
  apply congrArg (Submodule.span ℂ)
  ext C
  constructor
  · rintro ⟨x,y,h,rfl⟩
    exact ⟨x,fun j => star (y j),(witness_zero_iff x y).mp h,by simp⟩
  · rintro ⟨x,y,h,rfl⟩
    refine ⟨x,fun j => star (y j),?_,rfl⟩
    rw [witness_zero_iff]
    simpa using h

theorem actual_witness (n : ℕ) :
    (Q (n:=n)).PosSemidef ∧ (Q (n:=n)).rank=4 ∧
    (witness (n:=n)).IsHermitian ∧ ¬(witness (n:=n)).PosSemidef ∧
    (∀ x y : I n → ℂ, 0 ≤ star (prodVec x y) ⬝ᵥ (witness *ᵥ prodVec x y)) ∧
    witnessZeroSpan n≠⊤ := by
  exact ⟨Q_psd,Q_rank_four,witness_hermitian,witness_not_psd,witness_block_positive,
    by rw [witnessZeroSpan_eq]; exact partialSpan_proper⟩

end Witness
end SquareCES

#print axioms SquareCES.gen0
#print axioms SquareCES.gen1
#print axioms SquareCES.gen2
#print axioms SquareCES.gen3
#print axioms SquareCES.G_sample_identity
#print axioms SquareCES.G_rank_four
#print axioms SquareCES.Q_rank_four
#print axioms SquareCES.Q_psd
#print axioms SquareCES.witness_bad_block
#print axioms SquareCES.witness_not_psd
#print axioms SquareCES.Q_range
#print axioms SquareCES.G_apply
#print axioms SquareCES.Q_support
#print axioms SquareCES.witness_product_eq
#print axioms SquareCES.witness_block_positive
#print axioms SquareCES.witness_hermitian
#print axioms SquareCES.Q_zero_iff
#print axioms SquareCES.G_adj_apply
#print axioms SquareCES.hs_smul_left
#print axioms SquareCES.gen_mem
#print axioms SquareCES.G_adj_zero_iff
#print axioms SquareCES.witness_zero_iff
#print axioms SquareCES.witness_zero_missing_coordinate
#print axioms SquareCES.witnessZeroSpan_eq
#print axioms SquareCES.actual_witness
