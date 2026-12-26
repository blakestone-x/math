import CCTData
import CCTMod
set_option maxRecDepth 10000
set_option maxHeartbeats 1000000
open BigOperators Matrix
namespace CCTExact
def Kint : Matrix (Fin 196) (Fin 196) ℤ := PackedMod.Kint entry
def Kmod : Matrix (Fin 196) (Fin 196) (ZMod 101) := PackedMod.Kmod entry
def Bmod : Matrix (Fin 196) (Fin 196) (ZMod 101) := PackedMod.Bmod base Bpack
def Kreal : Matrix (Fin 196) (Fin 196) ℝ := PackedMod.Kreal entry
theorem packed_cert_implies_inverse
    (hcert : ∀ i : Fin 196, rowCheck i ∧ boundsCheck i ∧ modCheck i ∧ packedBoundCheck i) :
    Kmod * Bmod = 1 := by
  have hB : ∀ i : Fin 196, Bpack i < base^196 := fun i => (hcert i).2.2.2.1
  have hS : ∀ i : Fin 196, Spack i < base^196 := fun i => (hcert i).2.2.2.2
  have hb : ∀ i j : Fin 196, Packed.digit base (Bpack i) j < 101 := fun i j => (hcert i).2.1 j
  have hP : ∀ i : Fin 196, ∑ k : Fin 196, PackedMod.rawEntry (entry i k) * Bpack k = Spack i := fun i => (hcert i).1
  have hm : ∀ i j : Fin 196, Packed.digit base (Spack i) j % 101 = if i=j then 1 else 0 := fun i j => (hcert i).2.2.1 j
  exact PackedMod.packed_inverse (n:=196) (P:=base) (by norm_num [base]) (by norm_num [base]) entry Bpack Spack hB hS hb hP hm
theorem det_nonzero_of_cert
    (hcert : ∀ i : Fin 196, rowCheck i ∧ boundsCheck i ∧ modCheck i ∧ packedBoundCheck i) :
    Kint.det ≠ 0 := PackedMod.int_det_nonzero_of_inverse entry Bmod (packed_cert_implies_inverse hcert)
theorem real_det_nonzero_of_cert
    (hcert : ∀ i : Fin 196, rowCheck i ∧ boundsCheck i ∧ modCheck i ∧ packedBoundCheck i) :
    Kreal.det ≠ 0 := PackedMod.real_det_nonzero_of_int_det entry (det_nonzero_of_cert hcert)
-- Source cross phase: +8 makes natural subtractions literal and leaves mod4 unchanged.
def crossExponent (i j : Fin 196) : ℤ :=
  (exps (j.val/14) (i.val%14):ℤ) -
    (exps (j.val/14) (j.val%14):ℤ) +
    (exps (i.val/14) (j.val%14):ℤ) -
    (exps (i.val/14) (i.val%14):ℤ)
def cos4 (k : ℤ) : ℤ := (#[1,0,-1,0] : Array ℤ).getD (k%4).toNat 0
noncomputable def Lambda : Matrix (Fin 196) (Fin 196) ℝ := fun i j => (cos4 (crossExponent i j):ℝ)/14
lemma exp_range (i j : ℕ) : exps i j < 4 := by
  unfold exps
  exact Nat.mod_lt _ (by norm_num)
lemma exponent_index_arith (a b c d : ℕ) (ha : a < 4) (hb : b < 4) (hc : c < 4) (hd : d < 4) :
    (a+8-b+c-d)%4 = (((a:ℤ)-(b:ℤ)+(c:ℤ)-(d:ℤ))%4).toNat := by omega
lemma exponent_index_eq (i j : Fin 196) :
    (exps (j.val/14) (i.val%14)+8-exps (j.val/14) (j.val%14)+exps (i.val/14) (j.val%14)-exps (i.val/14) (i.val%14))%4 =
      (crossExponent i j % 4).toNat :=
  exponent_index_arith _ _ _ _ (exp_range _ _) (exp_range _ _) (exp_range _ _) (exp_range _ _)
lemma entry_eq_source (i j : Fin 196) :
    entry i j = (if i=j then 14 else 0)+cos4 (crossExponent i j) := by
  unfold entry cos4
  rw [exponent_index_eq]
theorem Kreal_eq_source : Kreal = (14:ℝ) • ((1 : Matrix (Fin 196) (Fin 196) ℝ)+Lambda) := by
  ext i j
  change (entry i j : ℝ)=_
  rw [entry_eq_source, Int.cast_add]
  simp only [Matrix.smul_apply, Matrix.add_apply, Matrix.one_apply, Lambda, smul_eq_mul]
  split_ifs <;> simp <;> ring
theorem no_neg_one_eigenvector_of_cert
    (hcert : ∀ i : Fin 196, rowCheck i ∧ boundsCheck i ∧ modCheck i ∧ packedBoundCheck i)
    (v : Fin 196 → ℝ) (hv : Lambda.mulVec v = -v) : v=0 :=
  PackedMod.no_neg_one Kreal Lambda 14 Kreal_eq_source (real_det_nonzero_of_cert hcert) v hv
#print axioms packed_cert_implies_inverse
#print axioms det_nonzero_of_cert
#print axioms real_det_nonzero_of_cert
#print axioms exponent_index_eq
#print axioms Kreal_eq_source
#print axioms no_neg_one_eigenvector_of_cert
end CCTExact
