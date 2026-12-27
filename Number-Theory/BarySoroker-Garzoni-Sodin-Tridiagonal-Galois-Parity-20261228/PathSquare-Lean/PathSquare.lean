import Mathlib.LinearAlgebra.Matrix.Charpoly.Basic
import Mathlib.Tactic
open Matrix Finset
namespace PathSquare
variable {R : Type*} [CommRing R]
def path (w : ℕ → R) (n : ℕ) : Matrix (Fin n) (Fin n) R :=
  fun i j => if (i:ℕ)+1=(j:ℕ) then w i else if (j:ℕ)+1=(i:ℕ) then w j else 0

theorem path_det_step (w : ℕ → R) (n : ℕ) :
    (path w (n+2)).det = -(w 0)^2 * (path (fun k => w (k+2)) n).det := by
  let p : Fin (n+2) := 1
  let B : Matrix (Fin (n+1)) (Fin (n+1)) R :=
    (path w (n+2)).submatrix Fin.succ p.succAbove
  have h0 : p.succAbove 0 = 0 := by
    rw [Fin.succAbove_of_castSucc_lt]
    · rfl
    · change (0 : Fin (n+2)) < 1
      exact Fin.zero_lt_one
  have hp : ∀ j : Fin (n+2), j ≠ p → path w (n+2) 0 j = 0 := by
    intro j hj
    have hne : (j:ℕ) ≠ 1 := by
      intro h
      apply hj
      apply Fin.ext
      simpa [p] using h
    simp [path, Ne.symm hne]
  have h1 : path w (n+2) 0 p = w 0 := by simp [p, path]
  have hA : (path w (n+2)).det = -w 0 * B.det := by
    rw [Matrix.det_succ_row_zero, Finset.sum_eq_single p]
    · simp [h1, B, p]
    · intro j _ hj
      rw [hp j hj]
      simp
    · simp
  have hB0 : B 0 0 = w 0 := by simp [B, h0, path]
  have hBz : ∀ i : Fin (n+1), i ≠ 0 → B i 0 = 0 := by
    intro i hi
    have hn : (i:ℕ) ≠ 0 := fun h => hi (Fin.ext h)
    simp [B, h0, path, hn]
  have hminor : B.submatrix Fin.succ Fin.succ = path (fun k => w (k+2)) n := by
    ext i j
    have hc : p.succAbove j.succ = j.succ.succ := by
      rw [Fin.succAbove_of_le_castSucc]
      change (p:ℕ) ≤ (j:ℕ)+1
      simp [p]
    simp only [submatrix_apply, B, hc, path, Fin.val_succ]
    simp only [show (↑i + 1 + 1 + 1 = (j:ℕ) + 1 + 1) ↔ (↑i + 1 = (j:ℕ)) by omega,
      show (↑j + 1 + 1 + 1 = (i:ℕ) + 1 + 1) ↔ (↑j + 1 = (i:ℕ)) by omega]

  have hB : B.det = w 0 * (path (fun k => w (k+2)) n).det := by
    rw [Matrix.det_succ_column_zero, Finset.sum_eq_single (0 : Fin (n+1))]
    · simp [hB0, hminor, Fin.succAbove_zero]
    · intro i _ hi
      rw [hBz i hi]
      simp
    · simp
  rw [hA, hB]
  ring

theorem path_det_even (w : ℕ → R) (m : ℕ) :
    (path w (2*m)).det = (-1)^m * (∏ k ∈ range m, w (2*k))^2 := by
  induction m generalizing w with
  | zero => simp
  | succ m ih =>
    rw [show 2*(m+1)=2*m+2 by omega, path_det_step, ih]
    rw [Finset.prod_range_succ']
    simp only [pow_succ]
    have hh : (∏ k ∈ range m, w (2*k+2)) = ∏ k ∈ range m, w (2*(k+1)) := by
      apply Finset.prod_congr rfl
      intro k _
      congr 1
    rw [hh]
    ring


theorem path_det_odd (w : ℕ → R) (m : ℕ) :
    (path w (2*m+1)).det = 0 := by
  induction m generalizing w with
  | zero => simp [path]
  | succ m ih =>
    rw [show 2*(m+1)+1=2*m+1+2 by omega, path_det_step, ih]
    simp

theorem path_square_obstruction (w : ℕ → R) (m : ℕ) :
    ∃ q : R, (-1)^m * (path w (2*m)).det = q^2 := by
  refine ⟨∏ k ∈ range m, w (2*k), ?_⟩
  rw [path_det_even, ← mul_assoc, ← mul_pow]
  simp


section Bipartite
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
def bipartite (B : Matrix ι ι R) : Matrix (ι ⊕ ι) (ι ⊕ ι) R :=
  Matrix.fromBlocks 0 B B.transpose 0

def sumBool : (ι ⊕ ι) ≃ (ι × Bool) where
  toFun x := x.elim (fun i => (i,false)) (fun i => (i,true))
  invFun x := if x.2 then Sum.inr x.1 else Sum.inl x.1
  left_inv x := by cases x <;> rfl
  right_inv x := by rcases x with ⟨i,b⟩; cases b <;> rfl


theorem swap_sign :
    Equiv.Perm.sign (Equiv.sumComm ι ι) = (-1 : ℤˣ) ^ Fintype.card ι := by
  rw [Equiv.Perm.sign_eq_sign_of_equiv (Equiv.sumComm ι ι)
      (Equiv.prodCongrRight (fun _ : ι => Equiv.swap false true)) sumBool]
  · simp [Equiv.Perm.sign_prodCongrRight]
    rfl
  · intro x
    cases x <;> rfl

set_option backward.isDefEq.respectTransparency false in
theorem bipartite_det (B : Matrix ι ι R) :
    (bipartite B).det = (-1)^Fintype.card ι * B.det^2 := by
  have hswap : (bipartite B).submatrix (Equiv.sumComm ι ι) id =
      Matrix.fromBlocks B.transpose 0 0 B := by
    ext i j
    cases i <;> cases j <;> rfl
  have h := Matrix.det_permute (Equiv.sumComm ι ι) (bipartite B)
  rw [hswap, Matrix.det_fromBlocks_zero₂₁, Matrix.det_transpose, swap_sign] at h
  have hc : ((((-1 : ℤˣ)^Fintype.card ι : ℤˣ) : ℤ) : R) = (-1 : R)^Fintype.card ι := by
    rw [Units.val_pow_eq_pow_val, Units.coe_neg_one, Int.cast_pow, Int.cast_neg, Int.cast_one]
  rw [hc] at h
  have hs : (-1 : R)^Fintype.card ι * (-1 : R)^Fintype.card ι = 1 := by
    rw [← mul_pow]; simp
  calc
    (bipartite B).det = 1 * (bipartite B).det := by ring
    _ = ((-1 : R)^Fintype.card ι * (-1 : R)^Fintype.card ι) * (bipartite B).det := by rw [hs]
    _ = _ := by rw [mul_assoc, ← h]; ring

/-- A support admits a perfect matching precisely if a supported matrix can
have nonzero determinant. No claim is made for every numerical weighting. -/
theorem support_matching_iff (E : ι → ι → Prop) :
    (∃ p : Equiv.Perm ι, ∀ j, E (p j) j) ↔
    ∃ B : Matrix ι ι ℚ, (∀ i j, ¬ E i j → B i j = 0) ∧ B.det ≠ 0 := by
  classical
  constructor
  · rintro ⟨p,hp⟩
    let B : Matrix ι ι ℚ := fun i j => if i = p j then 1 else 0
    refine ⟨B, ?_, ?_⟩
    · intro i j hh
      have hne : i ≠ p j := fun h => hh (h ▸ hp j)
      simp [B, hne]
    · have h : B.submatrix p id = (1 : Matrix ι ι ℚ) := by
        ext i j
        simp [B, Matrix.one_apply]
      have hh := Matrix.det_permute p B
      rw [h, Matrix.det_one] at hh
      intro hz
      simp [hz] at hh
  · rintro ⟨B,hB,hn⟩
    by_contra hh
    push Not at hh
    apply hn
    rw [Matrix.det_apply]
    apply Finset.sum_eq_zero
    intro p _
    obtain ⟨j,hj⟩ := hh p
    have hz : (∏ k : ι, B (p k) k) = 0 := Finset.prod_eq_zero (Finset.mem_univ j) (hB _ _ hj)
    simp [hz]

end Bipartite


theorem path_charpoly_constant (w : ℕ → R) (m : ℕ) :
    (path w (2*m)).charpoly.eval 0 = (-1)^m * (∏ k ∈ range m, w (2*k))^2 := by
  rw [Matrix.eval_charpoly, map_zero, zero_sub, Matrix.det_neg, Fintype.card_fin,
    path_det_even]
  rw [pow_mul]
  simp


section SignConstraint
variable {K L : Type*} [Field K] [Field L] [Algebra K L]
/-- Exact product-sign restriction for roots with squared product equal to
a nonzero square over the base. The root-factorization hypothesis is explicit. -/
theorem fixed_root_product_sign {ι : Type*} [Fintype ι] [DecidableEq ι]
    (s ε : ι → L) (p : Equiv.Perm ι) (σ : L ≃ₐ[K] L)
    (q : K) (hq : q ≠ 0)
    (hs : (∏ i, s i)^2 = algebraMap K L q ^ 2)
    (hσ : ∀ i, σ (s i) = ε i * s (p i)) :
    ∏ i, ε i = 1 := by
  let u := ∏ i, s i
  let v := algebraMap K L q
  have hv : v ≠ 0 := (map_ne_zero (algebraMap K L)).2 hq
  have hsq : u^2 = v^2 := hs
  have hfact : (u-v)*(u+v) = 0 := by
    calc
      _ = u^2-v^2 := by ring
      _ = 0 := sub_eq_zero.mpr hsq
  have hval : u = v ∨ u = -v := by
    rcases mul_eq_zero.mp hfact with hh|hh
    · left; exact sub_eq_zero.mp hh
    · right; exact eq_neg_of_add_eq_zero_left hh
  have hu : u ≠ 0 := by rcases hval with h|h <;> simp [h,hv]
  have hfix : σ u = u := by
    rcases hval with hh | hh <;> rw [hh] <;> simp [v]
  have hm : σ u = (∏ i, ε i) * u := by
    dsimp [u]
    rw [map_prod]
    simp_rw [hσ]
    rw [Finset.prod_mul_distrib]
    congr 1
    exact Equiv.prod_comp p s
  exact mul_right_cancel₀ hu (by rw [← hm, hfix, one_mul])

/-- Applies the sign restriction to the actual weighted path characteristic
polynomial given its paired root factorization in a splitting field. -/
theorem even_path_sign (w : ℕ → K) (m : ℕ)
    (hw : ∀ k ∈ range m, w (2*k) ≠ 0)
    (s ε : Fin m → L) (p : Equiv.Perm (Fin m)) (σ : L ≃ₐ[K] L)
    (hfactor : (path w (2*m)).charpoly.map (algebraMap K L) =
      ∏ i : Fin m, (Polynomial.X - Polynomial.C (s i)) *
        (Polynomial.X + Polynomial.C (s i)))
    (hσ : ∀ i, σ (s i) = ε i * s (p i)) :
    ∏ i, ε i = 1 := by
  let q := ∏ k ∈ range m, w (2*k)
  have hq : q ≠ 0 := Finset.prod_ne_zero_iff.mpr hw
  have he := congrArg (fun P : Polynomial L => P.eval 0) hfactor
  dsimp only at he
  have hl : ((path w (2*m)).charpoly.map (algebraMap K L)).eval 0 =
      algebraMap K L ((path w (2*m)).charpoly.eval 0) := by
    rw [← Polynomial.coeff_zero_eq_eval_zero, ← Polynomial.coeff_zero_eq_eval_zero,
      Polynomial.coeff_map]
  have hr : (∏ i : Fin m, (Polynomial.X - Polynomial.C (s i)) *
        (Polynomial.X + Polynomial.C (s i))).eval 0 =
      (-1 : L)^m * (∏ i, s i)^2 := by
    rw [Polynomial.eval_prod]
    simp only [Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_add,
      Polynomial.eval_X, Polynomial.eval_C, zero_sub, zero_add]
    simp_rw [show ∀ x : L, -x*x = (-1)*x^2 by intro x; ring]
    rw [Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ, Fintype.card_fin,
      ← Finset.prod_pow]
  rw [hl, hr, path_charpoly_constant] at he
  change algebraMap K L ((-1)^m * q^2) = _ at he
  simp only [map_mul, map_pow, map_neg, map_one] at he
  apply fixed_root_product_sign s ε p σ q hq ?_ hσ
  exact (mul_left_cancel₀ (pow_ne_zero _ (neg_ne_zero.mpr one_ne_zero)) he).symm
end SignConstraint

end PathSquare
#print axioms PathSquare.path
#print axioms PathSquare.path_det_step
#print axioms PathSquare.path_det_even
#print axioms PathSquare.path_det_odd
#print axioms PathSquare.path_square_obstruction
#print axioms PathSquare.bipartite
#print axioms PathSquare.sumBool
#print axioms PathSquare.swap_sign
#print axioms PathSquare.bipartite_det
#print axioms PathSquare.support_matching_iff
#print axioms PathSquare.path_charpoly_constant
#print axioms PathSquare.fixed_root_product_sign
#print axioms PathSquare.even_path_sign
