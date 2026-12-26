import CCTPacked
set_option maxHeartbeats 1000000
open BigOperators Matrix
namespace PackedMod
def rawEntry (a : ℤ) : ℕ := (a % 101).toNat
lemma raw_lt (a : ℤ) : rawEntry a < 101 := by
  unfold rawEntry
  have hp : 0 ≤ a % 101 := Int.emod_nonneg _ (by norm_num)
  have hq : a % 101 < 101 := Int.emod_lt_of_pos _ (by norm_num)
  have hcast := Int.toNat_of_nonneg hp
  omega
lemma raw_cast (a : ℤ) : (rawEntry a : ZMod 101) = a := by
  have he : ((rawEntry a : ℕ):ℤ) = a % 101 := by
    unfold rawEntry
    exact Int.toNat_of_nonneg (Int.emod_nonneg _ (by norm_num))
  calc
    _ = (((rawEntry a : ℕ):ℤ):ZMod 101) := by simp
    _ = ((a % 101 : ℤ):ZMod 101) := by rw [he]
    _ = _ := by exact ZMod.intCast_mod _ _
def Kmod {n : ℕ} (a : Fin n → Fin n → ℤ) : Matrix (Fin n) (Fin n) (ZMod 101) := fun i j => a i j
def Bmod {n : ℕ} (P : ℕ) (b : Fin n → ℕ) : Matrix (Fin n) (Fin n) (ZMod 101) := fun i j => Packed.digit P (b i) j
theorem packed_inverse {n P : ℕ} (hp : 0 < P) (hn : n*10000 < P)
    (a : Fin n → Fin n → ℤ) (b s : Fin n → ℕ)
    (hB : ∀ i, b i < P^n) (hS : ∀ i, s i < P^n)
    (hb : ∀ i j : Fin n, Packed.digit P (b i) j < 101)
    (hP : ∀ i : Fin n, ∑ k : Fin n, rawEntry (a i k) * b k = s i)
    (hmod : ∀ i j : Fin n, Packed.digit P (s i) j % 101 = if i=j then 1 else 0) :
    Kmod a * Bmod P b = 1 := by
  have hbd : ∀ i j : Fin n, (∑ k : Fin n, rawEntry (a i k) * Packed.digit P (b k) j) < P := by
    intro i j
    calc
      _ ≤ ∑ _k : Fin n, (10000:ℕ) := by
        apply Finset.sum_le_sum
        intro k _
        have h1 : rawEntry (a i k) ≤ 100 := by have := raw_lt (a i k); omega
        have h2 : Packed.digit P (b k) j ≤ 100 := by have := hb k j; omega
        exact mul_le_mul' h1 h2
      _ < _ := by simpa using hn
  have hall := Packed.packed_matrix_product P hp (fun i k => rawEntry (a i k)) b s hB hS hbd hP
  ext i j
  rw [Matrix.mul_apply, Matrix.one_apply]
  change (∑ k : Fin n, (a i k : ZMod 101) * (Packed.digit P (b k) j : ZMod 101)) = _
  have he : (∑ k : Fin n, rawEntry (a i k) * Packed.digit P (b k) j)=Packed.digit P (s i) j := hall i j
  calc
    _ = ((∑ k : Fin n, rawEntry (a i k) * Packed.digit P (b k) j : ℕ) : ZMod 101) := by
      push_cast
      simp_rw [raw_cast]
    _ = ((Packed.digit P (s i) j : ℕ):ZMod 101) := by rw [he]
    _ = _ := by
      rw [← ZMod.natCast_mod (Packed.digit P (s i) j) 101, hmod]
      split_ifs <;> norm_num
def Kint {n : ℕ} (a : Fin n → Fin n → ℤ) : Matrix (Fin n) (Fin n) ℤ := a
def Kreal {n : ℕ} (a : Fin n → Fin n → ℤ) : Matrix (Fin n) (Fin n) ℝ := fun i j => a i j
theorem int_det_nonzero_of_inverse {n : ℕ} (a : Fin n → Fin n → ℤ) (B : Matrix (Fin n) (Fin n) (ZMod 101))
    (hi : Kmod a * B = 1) : (Kint a).det ≠ 0 := by
  letI : Fact (1 < (101:ℕ)) := ⟨by decide⟩
  have hd := Matrix.det_ne_zero_of_right_inverse hi
  have hm : (Int.castRingHom (ZMod 101)).mapMatrix (Kint a) = Kmod a := rfl
  rw [← hm, ← RingHom.map_det] at hd
  intro hz
  rw [hz, map_zero] at hd
  exact hd rfl
theorem real_det_nonzero_of_int_det {n : ℕ} (a : Fin n → Fin n → ℤ)
    (hd : (Kint a).det ≠ 0) : (Kreal a).det ≠ 0 := by
  have hm : (Int.castRingHom ℝ).mapMatrix (Kint a) = Kreal a := rfl
  rw [← hm, ← RingHom.map_det]
  change ((Kint a).det : ℝ) ≠ 0
  exact_mod_cast hd
theorem no_neg_one {n : ℕ} (K Λ : Matrix (Fin n) (Fin n) ℝ) (r : ℝ)
    (hK : K = r • (1+Λ)) (hd : K.det ≠ 0)
    (v : Fin n → ℝ) (hv : Λ.mulVec v = -v) : v=0 := by
  have hz : K.mulVec v=0 := by rw [hK, Matrix.smul_mulVec, Matrix.add_mulVec, Matrix.one_mulVec, hv]; simp
  have hu : IsUnit K.det := isUnit_iff_ne_zero.mpr hd
  calc
    v = (1 : Matrix (Fin n) (Fin n) ℝ).mulVec v := by simp
    _ = (K⁻¹*K).mulVec v := by rw [Matrix.nonsing_inv_mul _ hu]
    _ = K⁻¹.mulVec (K.mulVec v) := (Matrix.mulVec_mulVec v _ _).symm
    _ = 0 := by rw [hz, Matrix.mulVec_zero]
#print axioms raw_cast
#print axioms packed_inverse
#print axioms int_det_nonzero_of_inverse
#print axioms real_det_nonzero_of_int_det
#print axioms no_neg_one
end PackedMod
