import Mathlib.Data.Complex.Basic
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.RingTheory.RootsOfUnity.Complex
import Mathlib.Algebra.Field.ZMod
import Mathlib.Data.Fintype.Pi
import Mathlib.Tactic
namespace FourierTriple
open scoped BigOperators
open Finset

variable {G Ξ : Type*} [AddCommGroup G] [Fintype G] [Fintype Ξ] [DecidableEq G]

/-- An explicit finite dual system, using the standard additive character
orthogonality identity; the inversion and Parseval identities below are derived. -/
structure DualSystem where
  char : Ξ → G → ℂ
  trivial : Ξ
  trivial_apply : ∀ x, char trivial x = 1
  add : ∀ χ x y, char χ (x+y) = char χ x * char χ y
  neg : ∀ χ x, char χ (-x) = (starRingEnd ℂ) (char χ x)
  unit : ∀ χ x, ‖char χ x‖ = 1
  orthogonality : ∀ x, ∑ χ, char χ x = if x = 0 then (Fintype.card G : ℂ) else 0

variable (D : DualSystem (G := G) (Ξ := Ξ))

noncomputable def hat (A : Finset G) (χ : Ξ) : ℂ :=
  ∑ a ∈ A, D.char χ a

theorem hat_trivial (A : Finset G) : hat D A D.trivial = A.card := by
  simp [hat,D.trivial_apply]

noncomputable def tripleCount (A B C : Finset G) (x : G) : ℕ :=
  ∑ a ∈ A, ∑ b ∈ B, ∑ c ∈ C, if a+b+c=x then 1 else 0

theorem triple_transform (A B C : Finset G) (x : G) :
    ∑ χ, hat D A χ * hat D B χ * hat D C χ * D.char χ (-x) =
      (Fintype.card G : ℂ) * (tripleCount A B C x : ℂ) := by
  classical
  calc
    _ = ∑ χ, ∑ a ∈ A, ∑ b ∈ B, ∑ c ∈ C, D.char χ (a+b+c-x) := by
      simp only [hat,Finset.sum_mul, Finset.mul_sum,sub_eq_add_neg,D.add]
      apply Finset.sum_congr rfl
      intro χ hχ
      rw [Finset.sum_comm (s := C) (t := B)]
      calc
        _ = ∑ b ∈ B, ∑ a ∈ A, ∑ c ∈ C, D.char χ a * D.char χ b * D.char χ c * D.char χ (-x) := by
          apply Finset.sum_congr rfl
          intro b hb
          rw [Finset.sum_comm]
        _ = _ := by rw [Finset.sum_comm (s := B) (t := A)]
    _ = ∑ a ∈ A, ∑ b ∈ B, ∑ c ∈ C, ∑ χ, D.char χ (a+b+c-x) := by
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro a ha
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro b hb
      rw [Finset.sum_comm]
    _ = _ := by
      simp only [D.orthogonality,sub_eq_zero,tripleCount,Nat.cast_sum,Nat.cast_ite,
        Nat.cast_one,Nat.cast_zero,Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro a ha
      apply Finset.sum_congr rfl
      intro b hb
      apply Finset.sum_congr rfl
      intro c hc
      split_ifs <;> simp

theorem parseval_complex (A : Finset G) :
    ∑ χ, (Complex.normSq (hat D A χ) : ℂ) =
      (Fintype.card G : ℂ) * (A.card : ℂ) := by
  classical
  calc
    _ = ∑ χ, ∑ a ∈ A, ∑ b ∈ A, D.char χ (a-b) := by
      apply Finset.sum_congr rfl
      intro χ hχ
      rw [←Complex.mul_conj (hat D A χ)]
      simp only [hat,map_sum,Finset.sum_mul,Finset.mul_sum,sub_eq_add_neg,D.add,D.neg]
      rw [Finset.sum_comm]
    _ = ∑ a ∈ A, ∑ b ∈ A, ∑ χ, D.char χ (a-b) := by
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro a ha
      rw [Finset.sum_comm]
    _ = _ := by
      simp only [D.orthogonality,sub_eq_zero]
      calc
        _ = ∑ a ∈ A, (Fintype.card G : ℂ) := by
          apply Finset.sum_congr rfl
          intro a ha
          rw [Finset.sum_eq_single a]
          · simp
          · intro b hb hba
            simp [Ne.symm hba]
          · exact fun h => (h ha).elim
        _ = _ := by simp [nsmul_eq_mul,mul_comm]

theorem parseval (A : Finset G) :
    ∑ χ, ‖hat D A χ‖^2 = (Fintype.card G : ℝ) * (A.card : ℝ) := by
  have h := congrArg Complex.re (parseval_complex D A)
  simpa [Complex.re_sum, Complex.mul_re,Complex.sq_norm] using h

omit [Fintype G] in
theorem triple_exists_of_count_pos (A B C : Finset G) (x : G)
    (h : 0 < tripleCount A B C x) :
    ∃ a ∈ A, ∃ b ∈ B, ∃ c ∈ C, a+b+c=x := by
  classical
  by_contra! hh
  have h0 : tripleCount A B C x = 0 := by
    unfold tripleCount
    apply Finset.sum_eq_zero
    intro a ha
    apply Finset.sum_eq_zero
    intro b hb
    apply Finset.sum_eq_zero
    intro c hc
    exact if_neg (hh a ha b hb c hc)
  omega


/-- Quantitative triple-convolution criterion, without any division or square
root, from the exact character orthogonality identity. -/
theorem triple_cover_of_fourier_bound
    (A B C : Finset G) (x : G) (δ : ℝ) (_hδ : 0 ≤ δ)
    (hC : ∀ χ, χ ≠ D.trivial → ‖hat D C χ‖ ≤ δ)
    (hstrict : δ^2 * (Fintype.card G : ℝ)^2 * (A.card : ℝ) * (B.card : ℝ) <
      ((A.card : ℝ) * (B.card : ℝ) * (C.card : ℝ))^2) :
    ∃ a ∈ A, ∃ b ∈ B, ∃ c ∈ C, a+b+c=x := by
  classical
  let S : Finset Ξ := Finset.univ.erase D.trivial
  let f : Ξ → ℂ := fun χ => hat D A χ * hat D B χ * hat D C χ * D.char χ (-x)
  let R : ℝ := ∑ χ ∈ S, ‖hat D A χ‖ * ‖hat D B χ‖
  have hR : 0 ≤ R := Finset.sum_nonneg (fun _ _ => by positivity)
  have herr : ‖∑ χ ∈ S, f χ‖ ≤ δ * R := by
    calc
      _ ≤ ∑ χ ∈ S, ‖f χ‖ := norm_sum_le _ _
      _ ≤ ∑ χ ∈ S, δ * (‖hat D A χ‖ * ‖hat D B χ‖) := by
        apply Finset.sum_le_sum
        intro χ hχ
        have hh := hC χ (Finset.mem_erase.mp hχ).1
        simp only [f,norm_mul,D.unit,mul_one]
        calc
          _ ≤ ‖hat D A χ‖ * ‖hat D B χ‖ * δ :=
            mul_le_mul_of_nonneg_left hh (by positivity)
          _ = _ := by ring
      _ = _ := by simp only [R,Finset.mul_sum]
  have hA : ∑ χ ∈ S, ‖hat D A χ‖^2 ≤ (Fintype.card G : ℝ) * (A.card : ℝ) := by
    rw [←parseval D A]
    exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) (fun _ _ _ => sq_nonneg _)
  have hB : ∑ χ ∈ S, ‖hat D B χ‖^2 ≤ (Fintype.card G : ℝ) * (B.card : ℝ) := by
    rw [←parseval D B]
    exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) (fun _ _ _ => sq_nonneg _)
  have hCS : R^2 ≤
      (Fintype.card G : ℝ)^2 * (A.card : ℝ) * (B.card : ℝ) := by
    calc
      _ ≤ (∑ χ ∈ S, ‖hat D A χ‖^2) * ∑ χ ∈ S, ‖hat D B χ‖^2 :=
        Finset.sum_mul_sq_le_sq_mul_sq _ _ _
      _ ≤ ((Fintype.card G : ℝ) * A.card) * ((Fintype.card G : ℝ) * B.card) := by
        exact mul_le_mul hA hB (by positivity) (by positivity)
      _ = _ := by ring
  by_contra! hno
  have hn : tripleCount A B C x = 0 := by
    by_contra hne
    obtain ⟨a,ha,b,hb,c,hc,he⟩ := triple_exists_of_count_pos A B C x
      (Nat.pos_of_ne_zero hne)
    exact hno a ha b hb c hc he
  have hzero : ∑ χ, f χ = 0 := by
    have h := triple_transform D A B C x
    rw [hn] at h
    simpa [f] using h
  have hsep : (∑ χ ∈ S, f χ) + f D.trivial = 0 := by
    rw [←hzero]
    exact Finset.sum_erase_add Finset.univ f (Finset.mem_univ _)
  have hmain : ‖f D.trivial‖ = (A.card : ℝ) * (B.card : ℝ) * C.card := by
    simp [f,hat_trivial,D.trivial_apply]
  have hnorm : ‖f D.trivial‖ = ‖∑ χ ∈ S, f χ‖ := by
    have h := eq_neg_of_add_eq_zero_right hsep
    rw [h,norm_neg]
  have hprod : (A.card : ℝ) * (B.card : ℝ) * C.card ≤ δ*R :=
    hmain.symm.le.trans (hnorm.le.trans herr)
  have hsquare : ((A.card : ℝ) * (B.card : ℝ) * C.card)^2 ≤ (δ * R)^2 :=
    pow_le_pow_left₀ (by positivity) hprod _
  have hbound := mul_le_mul_of_nonneg_left hCS (sq_nonneg δ)
  have hle : ((A.card : ℝ) * (B.card : ℝ) * (C.card : ℝ))^2 ≤
      δ^2 * (Fintype.card G : ℝ)^2 * (A.card : ℝ) * (B.card : ℝ) := by
    calc
      _ ≤ (δ * R)^2 := hsquare
      _ = δ^2 * R^2 := mul_pow _ _ _
      _ ≤ _ := hbound
      _ = _ := by ring
  exact (not_lt_of_ge hle) hstrict


/-- The density version used by the projective geometry argument. If all three sets
have size at least r and the Fourier bound δ satisfies δ |G| < r², then the
sumset A+B+C is the whole additive group. -/
theorem dense_triple_cover
    (A B C : Finset G) (δ r : ℝ) (hδ : 0 ≤ δ) (hr : 0 < r)
    (hA : r ≤ (A.card : ℝ)) (hB : r ≤ (B.card : ℝ)) (hC : r ≤ (C.card : ℝ))
    (hF : ∀ χ, χ ≠ D.trivial → ‖hat D C χ‖ ≤ δ)
    (hthreshold : δ * (Fintype.card G : ℝ) < r^2) (x : G) :
    ∃ a ∈ A, ∃ b ∈ B, ∃ c ∈ C, a+b+c=x := by
  apply triple_cover_of_fourier_bound D A B C x δ hδ hF
  have hAB : r^2 ≤ (A.card : ℝ) * (B.card : ℝ) := by
    rw [pow_two]
    exact mul_le_mul hA hB hr.le (hr.le.trans hA)
  have hC2 : r^2 ≤ (C.card : ℝ)^2 := pow_le_pow_left₀ hr.le hC _
  have hh : (δ * (Fintype.card G : ℝ))^2 < r^2*r^2 := by
    have he := pow_lt_pow_left₀ hthreshold (by positivity) (by decide : (2:ℕ) ≠ 0)
    simpa [pow_two] using he
  have hh' : (δ * (Fintype.card G : ℝ))^2 <
      (A.card : ℝ) * B.card * (C.card : ℝ)^2 :=
    hh.trans_le (mul_le_mul hAB hC2 (by positivity) (by positivity))
  have hab : 0 < (A.card : ℝ) * (B.card : ℝ) :=
    mul_pos (hr.trans_le hA) (hr.trans_le hB)
  have hm := mul_lt_mul_of_pos_right hh' hab
  convert hm using 1 <;> ring


section PrimeVectors

variable (p s : ℕ) [Fact p.Prime]

noncomputable def root : ℂ := Complex.exp (2 * Real.pi * Complex.I / p)

theorem root_primitive : IsPrimitiveRoot (root p) p :=
  Complex.isPrimitiveRoot_exp p (Fact.out : p.Prime).ne_zero

theorem root_norm : ‖root p‖ = 1 := by
  have hh := congrArg norm (root_primitive p).pow_eq_one
  rw [norm_pow,norm_one] at hh
  apply (pow_left_inj₀ (norm_nonneg _) (by norm_num : (0:ℝ) ≤ 1)
    (Fact.out : p.Prime).ne_zero).mp
  simpa using hh

noncomputable def char1 (x : ZMod p) : ℂ := root p ^ x.val

omit [Fact (Nat.Prime p)] in
theorem char1_zero : char1 p 0 = 1 := by simp [char1]

theorem char1_add (x y : ZMod p) : char1 p (x+y) = char1 p x * char1 p y := by
  rw [char1,ZMod.val_add]
  calc
    _ = root p ^ ((x.val+y.val)%p + p*((x.val+y.val)/p)) := by
      rw [pow_add,pow_mul,(root_primitive p).pow_eq_one,one_pow,mul_one]
    _ = _ := by rw [Nat.mod_add_div,pow_add];rfl

theorem char1_norm (x : ZMod p) : ‖char1 p x‖ = 1 := by
  simp [char1,norm_pow,root_norm]

theorem char1_eq_one (x : ZMod p) : char1 p x = 1 ↔ x=0 := by
  rw [char1,(root_primitive p).pow_eq_one_iff_dvd]
  constructor
  · intro h
    exact (ZMod.val_eq_zero x).mp (Nat.eq_zero_of_dvd_of_lt h (ZMod.val_lt x))
  · intro h
    simp [h]

theorem char1_neg (x : ZMod p) : char1 p (-x) = (starRingEnd ℂ) (char1 p x) := by
  have he : char1 p (-x) * char1 p x = 1 := by
    rw [←char1_add,neg_add_cancel,char1_zero]
  have hn : char1 p x ≠ 0 := by
    intro hz
    simpa [hz] using char1_norm p x
  apply mul_right_cancel₀ hn
  rw [he, ←Complex.normSq_eq_conj_mul_self,Complex.normSq_eq_norm_sq,char1_norm]
  norm_num

def dotProd (u v : Fin s → ZMod p) : ZMod p :=
  ∑ i, u i * v i

omit [Fact (Nat.Prime p)] in
theorem dotProd_add_right (u v w : Fin s → ZMod p) :
    dotProd p s u (v+w) = dotProd p s u v + dotProd p s u w := by
  simp [dotProd,Pi.add_apply,mul_add,Finset.sum_add_distrib]

omit [Fact (Nat.Prime p)] in
theorem dotProd_add_left (u v w : Fin s → ZMod p) :
    dotProd p s (u+v) w = dotProd p s u w + dotProd p s v w := by
  simp [dotProd,Pi.add_apply,add_mul,Finset.sum_add_distrib]

theorem dotProd_neg_right (u v : Fin s → ZMod p) :
    dotProd p s u (-v) = -dotProd p s u v := by
  simp [dotProd,Pi.neg_apply,mul_neg,Finset.sum_neg_distrib]

theorem dotProd_basis (v : Fin s → ZMod p) (j : Fin s) :
    dotProd p s (Pi.single j 1) v = v j := by
  classical
  unfold dotProd
  rw [Finset.sum_eq_single j]
  · simp
  · intro i hi hij
    simp [Pi.single_eq_of_ne hij]
  · simp

noncomputable def charVector (u v : Fin s → ZMod p) : ℂ :=
  char1 p (dotProd p s u v)

theorem orthogonality_prime_vectors (x : Fin s → ZMod p) :
    ∑ t : Fin s → ZMod p, charVector p s t x =
      if x = 0 then (Fintype.card (Fin s → ZMod p) : ℂ) else 0 := by
  classical
  by_cases hx : x = 0
  · simp [hx,charVector,dotProd,char1_zero]
  · rw [if_neg hx]
    have hne : ∃ j, x j ≠ 0 := by
      by_contra! h
      apply hx
      funext j
      exact h j
    obtain ⟨j,hj⟩ := hne
    let e : Fin s → ZMod p := Pi.single j 1
    have hnon : charVector p s e x ≠ 1 := by
      rw [charVector,dotProd_basis]
      intro h₁
      exact hj ((char1_eq_one p _).mp h₁)
    have hh : ∑ t : Fin s → ZMod p, charVector p s (t+e) x =
        ∑ t : Fin s → ZMod p, charVector p s t x :=
      Fintype.sum_equiv (Equiv.addRight e) _ _ (fun _ => rfl)
    have hmul : ∑ t : Fin s → ZMod p, charVector p s (t+e) x =
        (∑ t : Fin s → ZMod p, charVector p s t x) * charVector p s e x := by
      rw [Finset.sum_mul]
      apply Finset.sum_congr rfl
      intro t ht
      simp only [charVector,dotProd_add_left,char1_add]
    rw [hmul] at hh
    have hz : (∑ t : Fin s → ZMod p, charVector p s t x) *
        (charVector p s e x - 1) = 0 := by rw [mul_sub,mul_one,hh,sub_self]
    exact (mul_eq_zero.mp hz).resolve_right (sub_ne_zero.mpr hnon)

/-- Actual character dual of the additive prime-field vector space.
    No orthogonality or character-existence axiom is assumed. -/
noncomputable def primeDual : DualSystem
    (G := Fin s → ZMod p) (Ξ := Fin s → ZMod p) where
  char := charVector p s
  trivial := 0
  trivial_apply x := by simp [charVector,dotProd,char1_zero]
  add χ x y := by simp [charVector,dotProd_add_right,char1_add]
  neg χ x := by simp [charVector,dotProd_neg_right,char1_neg]
  unit χ x := char1_norm p _
  orthogonality := orthogonality_prime_vectors p s

/-- Unconditional prime-vector-space triple covering criterion.  The only
    analytic hypothesis remaining is the numerical Fourier norm bound. -/
theorem prime_dense_triple_cover
    (A B C : Finset (Fin s → ZMod p)) (δ r : ℝ)
    (hδ : 0 ≤ δ) (hr : 0 < r)
    (hA : r ≤ (A.card : ℝ)) (hB : r ≤ (B.card : ℝ)) (hC : r ≤ (C.card : ℝ))
    (hF : ∀ χ : Fin s → ZMod p, χ ≠ 0 → ‖hat (primeDual p s) C χ‖ ≤ δ)
    (hthreshold : δ * (Fintype.card (Fin s → ZMod p) : ℝ) < r^2)
    (x : Fin s → ZMod p) :
    ∃ a ∈ A, ∃ b ∈ B, ∃ c ∈ C, a+b+c=x :=
  dense_triple_cover (primeDual p s) A B C δ r hδ hr hA hB hC hF hthreshold x

end PrimeVectors
end FourierTriple

#print axioms FourierTriple.DualSystem
#print axioms FourierTriple.hat
#print axioms FourierTriple.hat_trivial
#print axioms FourierTriple.tripleCount
#print axioms FourierTriple.triple_transform
#print axioms FourierTriple.parseval_complex
#print axioms FourierTriple.parseval
#print axioms FourierTriple.triple_exists_of_count_pos
#print axioms FourierTriple.triple_cover_of_fourier_bound
#print axioms FourierTriple.dense_triple_cover
#print axioms FourierTriple.root
#print axioms FourierTriple.root_primitive
#print axioms FourierTriple.root_norm
#print axioms FourierTriple.char1
#print axioms FourierTriple.char1_zero
#print axioms FourierTriple.char1_add
#print axioms FourierTriple.char1_norm
#print axioms FourierTriple.char1_eq_one
#print axioms FourierTriple.char1_neg
#print axioms FourierTriple.dotProd
#print axioms FourierTriple.dotProd_add_right
#print axioms FourierTriple.dotProd_add_left
#print axioms FourierTriple.dotProd_neg_right
#print axioms FourierTriple.dotProd_basis
#print axioms FourierTriple.charVector
#print axioms FourierTriple.orthogonality_prime_vectors
#print axioms FourierTriple.primeDual
#print axioms FourierTriple.prime_dense_triple_cover
