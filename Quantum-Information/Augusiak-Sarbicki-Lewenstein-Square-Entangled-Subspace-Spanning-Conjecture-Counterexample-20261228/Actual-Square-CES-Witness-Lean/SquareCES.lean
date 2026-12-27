import Mathlib.Analysis.Complex.Basic
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Mathlib.Tactic

noncomputable section
namespace SquareCES
open Matrix
open scoped BigOperators
variable {n : ℕ}
abbrev I (n : ℕ) := Fin (n+5)
abbrev Mat (n : ℕ) := Matrix (I n) (I n) ℂ

def i0 : I n := ⟨0,by omega⟩
def i1 : I n := ⟨1,by omega⟩
def i2 : I n := ⟨2,by omega⟩
def i3 : I n := ⟨3,by omega⟩
def i4 : I n := ⟨4,by omega⟩

def psi1 : Mat n := Matrix.single i0 i1 1 - Matrix.single i1 i0 1
def psi2 : Mat n := Matrix.single i0 i2 1 - Matrix.single i2 i0 1
def psi3 : Mat n := Matrix.single i0 i3 1 - Matrix.single i1 i2 1 + Matrix.single i2 i1 1

def M : Mat n := fun i j =>
  if (i=i3 ∧ j=i0) ∨ (4 ≤ i.val ∧ i=j) then 1 else 0

def combine (z : Fin 4 → ℂ) : Mat n :=
  z 0 • psi1 + z 1 • psi2 + z 2 • psi3 + z 3 • M

def coeffMap : (Fin 4 → ℂ) →ₗ[ℂ] Mat n where
  toFun := combine
  map_add' x y := by
    ext i j
    simp [combine,smul_eq_mul]
    ring
  map_smul' c z := by
    ext i j
    simp [combine,smul_eq_mul]
    ring

def V (n : ℕ) : Submodule ℂ (Mat n) := (coeffMap (n:=n)).range

theorem combine_entries (z : Fin 4 → ℂ) :
    combine (n:=n) z i0 i1 = z 0 ∧
    combine (n:=n) z i0 i2 = z 1 ∧
    combine (n:=n) z i0 i3 = z 2 ∧
    combine (n:=n) z i3 i0 = z 3 := by
  norm_num [combine,psi1,psi2,psi3,M,Matrix.single_apply,Matrix.smul_apply,smul_eq_mul,i0,i1,i2,i3,i4,Fin.ext_iff]

theorem coeff_injective : Function.Injective (coeffMap (n:=n)) := by
  intro x y h
  have hx := combine_entries (n:=n) x
  have hy := combine_entries (n:=n) y
  change combine (n:=n) x=combine y at h
  rw [h,hy.1,hy.2.1,hy.2.2.1,hy.2.2.2] at hx
  funext i
  fin_cases i <;> aesop

theorem dimension_four : Module.finrank ℂ (V n) = 4 := by
  have h := (LinearEquiv.ofInjective (coeffMap (n:=n)) coeff_injective).finrank_eq
  rw [Module.finrank_fintype_fun_eq_card,Fintype.card_fin] at h
  exact h.symm

theorem rank_ge_two_minor (B : Mat n) (i j k l : I n)
    (h : B i k * B j l - B i l * B j k ≠ 0) : 2 ≤ B.rank := by
  let C := B.submatrix ![i,j] ![k,l]
  have hd : C.det ≠ 0 := by
    simpa [C,Matrix.det_fin_two] using h
  have hc := Matrix.rank_of_isUnit C ((Matrix.isUnit_iff_isUnit_det C).mpr (isUnit_iff_ne_zero.mpr hd))
  have hle := B.rank_submatrix_le ![i,j] ![k,l]
  change C.rank ≤ B.rank at hle
  rw [hc,Fintype.card_fin] at hle
  exact hle

theorem combine_rank_ge_two (z : Fin 4 → ℂ) (hz : z ≠ 0) :
    2 ≤ (combine (n:=n) z).rank := by
  by_cases ht : z 3 = 0
  · by_cases hc : z 2 = 0
    · by_cases ha : z 0 = 0
      · have hb : z 1 ≠ 0 := by
          intro hb
          apply hz
          funext i
          fin_cases i <;> simp_all
        apply rank_ge_two_minor _ i0 i2 i0 i2
        norm_num [combine,psi1,psi2,psi3,M,Matrix.single_apply,Matrix.smul_apply,smul_eq_mul,i0,i1,i2,i3,i4,Fin.ext_iff]
        exact hb
      · apply rank_ge_two_minor _ i0 i1 i0 i1
        norm_num [combine,psi1,psi2,psi3,M,Matrix.single_apply,Matrix.smul_apply,smul_eq_mul,i0,i1,i2,i3,i4,Fin.ext_iff]
        exact ha
    · apply rank_ge_two_minor _ i1 i2 i1 i2
      norm_num [combine,psi1,psi2,psi3,M,Matrix.single_apply,Matrix.smul_apply,smul_eq_mul,i0,i1,i2,i3,i4,Fin.ext_iff]
      exact hc
  · apply rank_ge_two_minor _ i3 i4 i0 i4
    norm_num [combine,psi1,psi2,psi3,M,Matrix.single_apply,Matrix.smul_apply,smul_eq_mul,i0,i1,i2,i3,i4,Fin.ext_iff]
    exact ht

theorem V_nonzero_rank_ge_two (B : Mat n) (hB : B ∈ V n) (hn : B≠0) :
    2 ≤ B.rank := by
  obtain ⟨z,rfl⟩ := hB
  change 2 ≤ (combine (n:=n) z).rank
  apply combine_rank_ge_two
  intro h
  exact hn (by rw [h,map_zero])

theorem V_no_nonzero_product (x y : I n → ℂ)
    (h : Matrix.vecMulVec x y ∈ V n) :
    Matrix.vecMulVec x y = 0 := by
  by_contra hn
  have h1 := V_nonzero_rank_ge_two _ h hn
  have h2 := Matrix.rank_vecMulVec_le x y
  omega


theorem psi1_mem : psi1 (n:=n) ∈ V n := by
  refine ⟨Pi.single 0 1,?_⟩
  change combine (Pi.single 0 1) = psi1
  simp [combine]

theorem psi2_mem : psi2 (n:=n) ∈ V n := by
  refine ⟨Pi.single 1 1,?_⟩
  change combine (Pi.single 1 1) = psi2
  simp [combine]

theorem psi3_mem : psi3 (n:=n) ∈ V n := by
  refine ⟨Pi.single 2 1,?_⟩
  change combine (Pi.single 2 1) = psi3
  simp [combine]

theorem M_mem : M (n:=n) ∈ V n := by
  refine ⟨Pi.single 3 1,?_⟩
  change combine (Pi.single 3 1) = M
  simp [combine]

def leftSupport (n : ℕ) : Submodule ℂ (I n → ℂ) :=
  Submodule.span ℂ {x | ∃ B ∈ V n, ∃ j : I n, B.col j=x}

def rightSupport (n : ℕ) : Submodule ℂ (I n → ℂ) :=
  Submodule.span ℂ {x | ∃ B ∈ V n, ∃ i : I n, B.row i=x}

theorem col_mem {B : Mat n} (hB : B ∈ V n) (j : I n) : B.col j ∈ leftSupport n :=
  Submodule.subset_span ⟨B,hB,j,rfl⟩

theorem row_mem {B : Mat n} (hB : B ∈ V n) (i : I n) : B.row i ∈ rightSupport n :=
  Submodule.subset_span ⟨B,hB,i,rfl⟩

theorem col_psi1_1 : (psi1 (n:=n)).col i1 = Pi.single i0 1 := by
  funext k
  have h01 : (i0 : I n) ≠ i1 := by norm_num [Fin.ext_iff,i0,i1]
  by_cases hk : k=i0
  · subst k
    simp [Matrix.col_apply,psi1,h01,Ne.symm h01]
  · simp [Matrix.col_apply,psi1,h01,hk,Ne.symm hk]

theorem neg_col_psi1_0 : -(psi1 (n:=n)).col i0 = Pi.single i1 1 := by
  funext k
  norm_num [Matrix.col_apply,psi1,Matrix.single_apply,Pi.single_apply,i0,i1,Fin.ext_iff]; split_ifs <;> simp_all

theorem neg_col_psi2_0 : -(psi2 (n:=n)).col i0 = Pi.single i2 1 := by
  funext k
  norm_num [Matrix.col_apply,psi2,Matrix.single_apply,Pi.single_apply,i0,i2,Fin.ext_iff]; split_ifs <;> simp_all

theorem col_M_0 : (M (n:=n)).col i0 = Pi.single i3 1 := by
  funext k
  by_cases hk : k=i0
  · subst k
    norm_num [Matrix.col_apply,M,Pi.single_apply,i0,i3,Fin.ext_iff]
  · simp [Matrix.col_apply,M,Pi.single_apply,hk]

theorem col_M_large (i : I n) (hi : 4 ≤ i.val) :
    (M (n:=n)).col i = Pi.single i 1 := by
  have h0 : i≠i0 := by intro h; subst i; simp [i0] at hi
  funext k
  by_cases hk : k=i
  · subst k
    simp [Matrix.col_apply,M,hi]
  · simp [Matrix.col_apply,M,h0,hk]

theorem neg_row_psi1_1 : -(psi1 (n:=n)).row i1 = Pi.single i0 1 := by
  funext k
  have h01 : (i0 : I n) ≠ i1 := by norm_num [Fin.ext_iff,i0,i1]
  by_cases hk : k=i0
  · subst k
    simp [Matrix.row_apply,psi1,h01,Ne.symm h01]
  · simp [Matrix.row_apply,psi1,h01,hk,Ne.symm hk]

theorem row_psi1_0 : (psi1 (n:=n)).row i0 = Pi.single i1 1 := by
  funext k
  norm_num [Matrix.row_apply,psi1,Matrix.single_apply,Pi.single_apply,i0,i1,Fin.ext_iff]; split_ifs <;> simp_all

theorem row_psi2_0 : (psi2 (n:=n)).row i0 = Pi.single i2 1 := by
  funext k
  norm_num [Matrix.row_apply,psi2,Matrix.single_apply,Pi.single_apply,i0,i2,Fin.ext_iff]; split_ifs <;> simp_all

theorem row_psi3_0 : (psi3 (n:=n)).row i0 = Pi.single i3 1 := by
  funext k
  norm_num [Matrix.row_apply,psi3,Matrix.single_apply,Pi.single_apply,i0,i1,i2,i3,Fin.ext_iff]; split_ifs <;> simp_all

theorem row_M_large (i : I n) (hi : 4 ≤ i.val) :
    (M (n:=n)).row i = Pi.single i 1 := by
  have h3 : i≠i3 := by intro h; subst i; simp [i3] at hi
  funext k
  by_cases hk : k=i
  · subst k
    simp [Matrix.row_apply,M,hi]
  · simp [Matrix.row_apply,M,h3,hk,Ne.symm hk]

theorem index_cases (i : I n) : i=i0 ∨ i=i1 ∨ i=i2 ∨ i=i3 ∨ 4 ≤ i.val := by
  simp only [Fin.ext_iff,i0,i1,i2,i3]
  omega

theorem left_all_single (i : I n) : Pi.single i (1:ℂ) ∈ leftSupport n := by
  rcases index_cases i with rfl|rfl|rfl|rfl|hi
  · rw [← col_psi1_1]; exact col_mem psi1_mem _
  · rw [← neg_col_psi1_0]; exact (leftSupport n).neg_mem (col_mem psi1_mem _)
  · rw [← neg_col_psi2_0]; exact (leftSupport n).neg_mem (col_mem psi2_mem _)
  · rw [← col_M_0]; exact col_mem M_mem _
  · rw [← col_M_large i hi]; exact col_mem M_mem i

theorem right_all_single (i : I n) : Pi.single i (1:ℂ) ∈ rightSupport n := by
  rcases index_cases i with rfl|rfl|rfl|rfl|hi
  · rw [← neg_row_psi1_1]; exact (rightSupport n).neg_mem (row_mem psi1_mem _)
  · rw [← row_psi1_0]; exact row_mem psi1_mem _
  · rw [← row_psi2_0]; exact row_mem psi2_mem _
  · rw [← row_psi3_0]; exact row_mem psi3_mem _
  · rw [← row_M_large i hi]; exact row_mem M_mem i

theorem left_full : leftSupport n = ⊤ := by
  apply top_unique
  rw [← (Pi.basisFun ℂ (I n)).span_eq,Submodule.span_le]
  rintro _ ⟨i,rfl⟩
  rw [Pi.basisFun_apply]
  exact left_all_single i

theorem right_full : rightSupport n = ⊤ := by
  apply top_unique
  rw [← (Pi.basisFun ℂ (I n)).span_eq,Submodule.span_le]
  rintro _ ⟨i,rfl⟩
  rw [Pi.basisFun_apply]
  exact right_all_single i


def hs (B C : Mat n) : ℂ :=
  ∑ p : I n × I n, star (B p.1 p.2) * C p.1 p.2

theorem hs_single (i j : I n) (a : ℂ) (C : Mat n) :
    hs (Matrix.single i j a) C = star a * C i j := by
  classical
  simp only [hs,Matrix.single_apply,apply_ite star,star_zero,ite_mul,zero_mul]
  have he : ∀ p : I n × I n, (i=p.1 ∧ j=p.2) ↔ p=(i,j) := by
    rintro ⟨a,b⟩
    exact ⟨fun h => Prod.ext h.1.symm h.2.symm,fun h => ⟨(congrArg Prod.fst h).symm,(congrArg Prod.snd h).symm⟩⟩
  simp_rw [he]
  simp

theorem hs_add_left (A B C : Mat n) : hs (A+B) C = hs A C + hs B C := by
  simp [hs,star_add,add_mul,Finset.sum_add_distrib]

theorem hs_sub_left (A B C : Mat n) : hs (A-B) C = hs A C - hs B C := by
  simp [hs,star_sub,sub_mul,Finset.sum_sub_distrib]

def OrthProduct (x y : I n → ℂ) : Prop :=
  ∀ B ∈ V n, hs B (Matrix.vecMulVec x y) = 0

theorem orth_equations {x y : I n → ℂ} (h : OrthProduct x y) :
    x i0*y i1-x i1*y i0=0 ∧
    x i0*y i2-x i2*y i0=0 ∧
    x i0*y i3-x i1*y i2+x i2*y i1=0 := by
  have h1 := h psi1 psi1_mem
  have h2 := h psi2 psi2_mem
  have h3 := h psi3 psi3_mem
  simp [psi1,hs_sub_left,hs_single,Matrix.vecMulVec_apply] at h1
  simp [psi2,hs_sub_left,hs_single,Matrix.vecMulVec_apply] at h2
  simp [psi3,hs_sub_left,hs_add_left,hs_single,Matrix.vecMulVec_apply] at h3
  exact ⟨h1,h2,h3⟩

theorem orth_missing_coordinate {x y : I n → ℂ} (h : OrthProduct x y) :
    x i0*y i3=0 := by
  obtain ⟨h1,h2,h3⟩ := orth_equations h
  have he : x i0*(x i0*y i3)=0 := by
    linear_combination x i0*h3 + x i1*h2 - x i2*h1
  rcases mul_eq_zero.mp he with hz|hz
  · simp [hz]
  · exact hz

theorem orth_partial_missing_coordinate {x y : I n → ℂ} (h : OrthProduct x y) :
    x i0*star (y i3)=0 ∧ star (x i0)*y i3=0 := by
  rcases mul_eq_zero.mp (orth_missing_coordinate h) with hx|hy
  · simp [hx]
  · simp [hy]

def partialSpan (n : ℕ) : Submodule ℂ (Mat n) :=
  Submodule.span ℂ {C | ∃ x y : I n → ℂ, OrthProduct x y ∧
      C=Matrix.vecMulVec x (fun j => star (y j))}

def coordMap : Mat n →ₗ[ℂ] ℂ where
  toFun C := C i0 i3
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem partialSpan_le_ker : partialSpan n ≤ (coordMap (n:=n)).ker := by
  apply Submodule.span_le.mpr
  rintro C ⟨x,y,h,rfl⟩
  exact (orth_partial_missing_coordinate h).1

theorem partialSpan_proper : partialSpan n ≠ ⊤ := by
  intro h
  have hm : Matrix.single (i0 (n:=n)) i3 (1:ℂ) ∈ partialSpan n := h.symm ▸ Submodule.mem_top
  have hh := partialSpan_le_ker hm
  change Matrix.single (i0 (n:=n)) i3 (1:ℂ) i0 i3 = 0 at hh
  simp at hh

theorem partialSpan_orthogonal_fixed_product (C : Mat n) (hC : C∈partialSpan n) :
    hs (Matrix.single (i0 (n:=n)) i3 (1:ℂ)) C=0 := by
  rw [hs_single,star_one,one_mul]
  exact partialSpan_le_ker hC

theorem fixed_product_nonzero :
    (Matrix.single (i0 (n:=n)) (i3 (n:=n)) (1:ℂ)) ≠ 0 := by
  intro h
  have hh := congrArg (fun B : Mat n => B i0 i3) h
  simp at hh

theorem square_counterexample (n : ℕ) :
    Module.finrank ℂ (V n)=4 ∧
    (∀ B : Mat n, B∈V n → B≠0 → 2≤B.rank) ∧
    leftSupport n=⊤ ∧ rightSupport n=⊤ ∧ partialSpan n≠⊤ := by
  exact ⟨dimension_four,fun _ => V_nonzero_rank_ge_two _,left_full,right_full,partialSpan_proper⟩

end SquareCES

#print axioms SquareCES.combine_entries
#print axioms SquareCES.coeff_injective
#print axioms SquareCES.dimension_four
#print axioms SquareCES.rank_ge_two_minor
#print axioms SquareCES.combine_rank_ge_two
#print axioms SquareCES.V_nonzero_rank_ge_two
#print axioms SquareCES.V_no_nonzero_product
#print axioms SquareCES.psi1_mem
#print axioms SquareCES.psi2_mem
#print axioms SquareCES.psi3_mem
#print axioms SquareCES.M_mem
#print axioms SquareCES.col_mem
#print axioms SquareCES.row_mem
#print axioms SquareCES.col_psi1_1
#print axioms SquareCES.neg_col_psi1_0
#print axioms SquareCES.neg_col_psi2_0
#print axioms SquareCES.col_M_0
#print axioms SquareCES.col_M_large
#print axioms SquareCES.neg_row_psi1_1
#print axioms SquareCES.row_psi1_0
#print axioms SquareCES.row_psi2_0
#print axioms SquareCES.row_psi3_0
#print axioms SquareCES.row_M_large
#print axioms SquareCES.index_cases
#print axioms SquareCES.left_all_single
#print axioms SquareCES.right_all_single
#print axioms SquareCES.left_full
#print axioms SquareCES.right_full
#print axioms SquareCES.hs_single
#print axioms SquareCES.hs_add_left
#print axioms SquareCES.hs_sub_left
#print axioms SquareCES.orth_equations
#print axioms SquareCES.orth_missing_coordinate
#print axioms SquareCES.orth_partial_missing_coordinate
#print axioms SquareCES.partialSpan_le_ker
#print axioms SquareCES.partialSpan_proper
#print axioms SquareCES.partialSpan_orthogonal_fixed_product
#print axioms SquareCES.fixed_product_nonzero
#print axioms SquareCES.square_counterexample
