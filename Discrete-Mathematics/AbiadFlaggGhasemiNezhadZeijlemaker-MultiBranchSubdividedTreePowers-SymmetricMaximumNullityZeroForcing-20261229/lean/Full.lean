import Mathlib.Tactic
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.LinearAlgebra.Matrix.Block

namespace JacobiBandFormal
open Finset

def Band (m k : ℕ) (P : ℕ→ℕ→ℝ) : Prop :=
  ∀ a<m+k, ∀ b<m, 0≤P a b ∧ (0<P a b ↔ b≤a ∧ a≤b+k)

def Bidiag (n : ℕ) (L : ℕ→ℕ→ℝ) : Prop :=
  ∀ a<n+1, ∀ b<n, 0≤L a b ∧ (0<L a b ↔ b≤a ∧ a≤b+1)

def multiply (n : ℕ) (L P : ℕ→ℕ→ℝ) (a b : ℕ) :=
  ∑ j∈range n,L a j*P j b

theorem band_step (m k : ℕ) (L P : ℕ→ℕ→ℝ)
    (hL : Bidiag (m+k) L) (hP : Band m k P) :
    Band m (k+1) (multiply (m+k) L P) := by
  intro a ha b hb
  have ha' : a<m+k+1 := by omega
  have hnn : ∀ j∈range (m+k),0≤L a j*P j b := by
    intro j hj
    exact mul_nonneg (hL a ha' j (mem_range.mp hj)).1 (hP j (mem_range.mp hj) b hb).1
  refine ⟨sum_nonneg hnn,?_⟩
  constructor
  · intro H
    by_contra h
    have hz : multiply (m+k) L P a b=0 := by
      unfold multiply
      apply sum_eq_zero
      intro j hj
      have hj' := mem_range.mp hj
      by_cases hLj : 0<L a j
      · have hL' := (hL a ha' j hj').2.mp hLj
        have hP' : ¬0<P j b := by
          intro hPj
          have H' := (hP j hj' b hb).2.mp hPj
          omega
        have hP0 : P j b=0 := le_antisymm (le_of_not_gt hP') (hP j hj' b hb).1
        rw [hP0,mul_zero]
      · have hL0 : L a j=0 := le_antisymm (le_of_not_gt hLj) (hL a ha' j hj').1
        rw [hL0,zero_mul]
    rw [hz] at H
    exact (lt_irrefl 0) H
  · rintro ⟨hba,hab⟩
    let j := if a=b then a else a-1
    have hj : j<m+k := by
      dsimp [j]; split_ifs <;> omega
    have hLj : 0<L a j := (hL a ha' j hj).2.mpr (by dsimp [j]; split_ifs <;> omega)
    have hPj : 0<P j b := (hP j hj b hb).2.mpr (by dsimp [j]; split_ifs <;> omega)
    exact (mul_pos hLj hPj).trans_le (single_le_sum hnn (mem_range.mpr hj))

def chain (m : ℕ) (L : ℕ→ℕ→ℕ→ℝ) : ℕ→ℕ→ℕ→ℝ
  | 0,a,b => if a=b then 1 else 0
  | k+1,a,b => multiply (m+k) (L k) (chain m L k) a b

theorem chain_band (m : ℕ) (L : ℕ→ℕ→ℕ→ℝ)
    (hL : ∀ k,Bidiag (m+k) (L k)) (k : ℕ) :
    Band m k (chain m L k) := by
  induction k with
  | zero =>
    intro a ha b hb
    simp only [chain,Nat.add_zero]
    by_cases h:a=b
    · simp [h]
    · simp [h]
      omega
  | succ k ih =>
    exact band_step m k (L k) (chain m L k) (hL k) ih

def gram (m : ℕ) (P : ℕ→ℕ→ℝ) (a b : ℕ) :=
  ∑ j∈range m,P a j*P b j

theorem gram_symm (m : ℕ) (P : ℕ→ℕ→ℝ) (a b : ℕ) :
    gram m P a b=gram m P b a := by
  unfold gram
  exact sum_congr rfl fun j _=>mul_comm _ _

theorem gram_band (m k : ℕ) (hm : 0<m) (P : ℕ→ℕ→ℝ)
    (hP : Band m k P) (a b : ℕ) (ha : a<m+k) (hb : b<m+k) :
    0≤gram m P a b ∧ (0<gram m P a b ↔ a≤b+k ∧ b≤a+k) := by
  have hnn : ∀ j∈range m,0≤P a j*P b j := by
    intro j hj
    exact mul_nonneg (hP a ha j (mem_range.mp hj)).1 (hP b hb j (mem_range.mp hj)).1
  refine ⟨sum_nonneg hnn,?_⟩
  constructor
  · intro H
    by_contra h
    have hz : gram m P a b=0 := by
      unfold gram
      apply sum_eq_zero
      intro j hj
      have hj' := mem_range.mp hj
      by_cases hp : 0<P a j
      · have hpa := (hP a ha j hj').2.mp hp
        have hn : ¬0<P b j := by
          intro hpb
          have hpb' := (hP b hb j hj').2.mp hpb
          omega
        have hb0 : P b j=0 := le_antisymm (le_of_not_gt hn) (hP b hb j hj').1
        rw [hb0,mul_zero]
      · have ha0 : P a j=0 := le_antisymm (le_of_not_gt hp) (hP a ha j hj').1
        rw [ha0,zero_mul]
    rw [hz] at H
    exact (lt_irrefl 0) H
  · rintro ⟨hab,hba⟩
    let j := max (a-k) (b-k)
    have hj : j<m := by dsimp [j]; omega
    have hp : 0<P a j := (hP a ha j hj).2.mpr (by dsimp [j]; omega)
    have hq : 0<P b j := (hP b hb j hj).2.mpr (by dsimp [j]; omega)
    exact (mul_pos hp hq).trans_le (single_le_sum hnn (mem_range.mpr hj))

theorem gram_quadratic (m n : ℕ) (P : ℕ→ℕ→ℝ) (v : ℕ→ℝ) :
    (∑ a∈range n,∑ b∈range n,v a*gram m P a b*v b)=
      ∑ j∈range m,(∑ a∈range n,v a*P a j)^2 := by
  unfold gram
  simp only [mul_sum,sum_mul]
  rw [sum_comm]
  -- regroup by Gram column
  conv_lhs => arg 2; ext b; rw [sum_comm]
  rw [sum_comm]
  apply sum_congr rfl
  intro j hj
  rw [pow_two, sum_mul]
  apply sum_congr rfl
  intro b hb
  rw [mul_sum]
  apply sum_congr rfl
  intro a ha
  ring

theorem gram_positive_semidefinite (m n : ℕ) (P : ℕ→ℕ→ℝ) (v : ℕ→ℝ) :
    0≤∑ a∈range n,∑ b∈range n,v a*gram m P a b*v b := by
  rw [gram_quadratic]
  exact sum_nonneg fun j _=>sq_nonneg _

theorem chain_gram_exact (m k : ℕ) (hm : 0<m) (L : ℕ→ℕ→ℕ→ℝ)
    (hL : ∀ j,Bidiag (m+j) (L j)) (a b : ℕ) (ha : a<m+k) (hb : b<m+k) :
    (0<gram m (chain m L k) a b ↔ a≤b+k ∧ b≤a+k) ∧
    (gram m (chain m L k) a b=0 ↔ ¬(a≤b+k ∧ b≤a+k)) := by
  obtain ⟨hn,hp⟩ := gram_band m k hm _ (chain_band m L hL k) a b ha hb
  exact ⟨hp,by rw [←hp]; exact ⟨fun h=>by rw [h]; exact lt_irrefl _,fun h=>le_antisymm (le_of_not_gt h) hn⟩⟩

def mat (m k : ℕ) (P : ℕ→ℕ→ℝ) : Matrix (Fin (m+k)) (Fin m) ℝ :=
  fun a b=>P a b

theorem band_full_rank (m k : ℕ) (P : ℕ→ℕ→ℝ) (hP : Band m k P) :
    (mat m k P).rank=m := by
  let e (i : Fin m) : Fin (m+k) := ⟨i.val,by have:=i.isLt; omega⟩
  let S := (mat m k P).submatrix e id
  have hlower : S.BlockTriangular OrderDual.toDual := by
    intro i j hij
    change i.val<j.val at hij
    have hrow : i.val<m+k := (e i).isLt
    have hs := hP i.val hrow j.val j.isLt
    change P i.val j.val=0
    exact le_antisymm (le_of_not_gt fun hh=>by have h:=hs.2.mp hh; omega) hs.1
  have hdiag : ∀ i : Fin m,0<S i i := by
    intro i
    change 0<P i.val i.val
    exact (hP i.val (e i).isLt i.val i.isLt).2.mpr ⟨le_rfl,by omega⟩
  have hdet : S.det≠0 := by
    rw [Matrix.det_of_lowerTriangular S hlower]
    exact (prod_pos fun i _=>hdiag i).ne'
  have hr : S.rank=m := by
    have H := Matrix.rank_mul_eq_right_of_isUnit_det S (1 : Matrix (Fin m) (Fin m) ℝ) (isUnit_iff_ne_zero.mpr hdet)
    simpa using H
  have hle := Matrix.rank_submatrix_le (mat m k P) e (id : Fin m→Fin m)
  apply le_antisymm
  · simpa using Matrix.rank_le_card_width (mat m k P)
  · change S.rank≤(mat m k P).rank at hle
    rw [hr] at hle
    exact hle

theorem gram_rank_nullity (m k : ℕ) (P : ℕ→ℕ→ℝ) (hP : Band m k P) :
    ((mat m k P)*(mat m k P).transpose).rank=m ∧
      Module.finrank ℝ (LinearMap.ker ((mat m k P)*(mat m k P).transpose).mulVecLin)=k := by
  have hr : ((mat m k P)*(mat m k P).transpose).rank=m := by
    rw [Matrix.rank_self_mul_transpose,band_full_rank m k P hP]
  refine ⟨hr,?_⟩
  have H := LinearMap.finrank_range_add_finrank_ker ((mat m k P)*(mat m k P).transpose).mulVecLin
  change ((mat m k P)*(mat m k P).transpose).rank+_=_ at H
  rw [hr,Module.finrank_pi_fintype] at H
  simp at H
  omega

section Deflation
variable {R : Type*} [CommRing R]
variable {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq ι] [DecidableEq κ]

def factors (A : Matrix ι ι R) : List R→Matrix ι ι R
  | [] => 1
  | x::xs => factors A xs*(A-x•1)

theorem intertwine_factors (A : Matrix ι ι R) (B : Matrix κ κ R) (L : Matrix ι κ R)
    (h : A*L=L*B) (xs : List R) : factors A xs*L=L*factors B xs := by
  induction xs with
  | nil => simp [factors]
  | cons x xs ih =>
    have H : (A-x•1)*L=L*(B-x•1) := by
      rw [Matrix.sub_mul,Matrix.mul_sub,Matrix.smul_mul,Matrix.mul_smul,Matrix.one_mul,Matrix.mul_one,h]
    simp only [factors]
    rw [Matrix.mul_assoc,H,←Matrix.mul_assoc,ih,Matrix.mul_assoc]

theorem deflate (A : Matrix ι ι R) (B : Matrix κ κ R) (L : Matrix ι κ R)
    (x : R) (xs : List R) (h : A*L=L*B) (hfactor : A-x•1=L*L.transpose) :
    factors A (x::xs)=L*factors B xs*L.transpose := by
  simp only [factors]
  rw [hfactor,←Matrix.mul_assoc,intertwine_factors A B L h]

end Deflation
end JacobiBandFormal
#print axioms JacobiBandFormal.band_step
#print axioms JacobiBandFormal.chain_band
#print axioms JacobiBandFormal.gram_symm
#print axioms JacobiBandFormal.gram_band
#print axioms JacobiBandFormal.gram_quadratic
#print axioms JacobiBandFormal.gram_positive_semidefinite
#print axioms JacobiBandFormal.chain_gram_exact
#print axioms JacobiBandFormal.band_full_rank
#print axioms JacobiBandFormal.gram_rank_nullity
#print axioms JacobiBandFormal.intertwine_factors
#print axioms JacobiBandFormal.deflate
