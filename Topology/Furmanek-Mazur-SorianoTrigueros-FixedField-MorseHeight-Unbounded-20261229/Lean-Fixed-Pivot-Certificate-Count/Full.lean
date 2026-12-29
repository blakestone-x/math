import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.LinearAlgebra.Matrix.Block
import Mathlib.LinearAlgebra.Matrix.SchurComplement
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Nat.Choose.Cast
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic
namespace MorseCount
open Matrix
open scoped BigOperators

abbrev Mat (n m : ℕ) (K : Type*) := Matrix (Fin n) (Fin m) K
abbrev StrictLower (s : ℕ) := {ij : Fin s × Fin s // ij.2 < ij.1}

def lowerSigmaEquiv (s : ℕ) : StrictLower s ≃ Σ i : Fin s, Fin i.val where
  toFun ij := ⟨ij.1.1,⟨ij.1.2.val,ij.2⟩⟩
  invFun ij := ⟨(ij.1,⟨ij.2.val,lt_trans ij.2.isLt ij.1.isLt⟩),ij.2.isLt⟩
  left_inv ij := by rcases ij with ⟨⟨i,j⟩,h⟩; rfl
  right_inv ij := by rcases ij with ⟨i,j⟩; rfl

theorem strict_lower_card (s : ℕ) : Fintype.card (StrictLower s)=s*(s-1)/2 := by
  rw [Fintype.card_congr (lowerSigmaEquiv s),Fintype.card_sigma]
  simp only [Fintype.card_fin]
  exact (Fin.sum_univ_eq_sum_range id s).trans (Finset.sum_range_id s)

def pivotGood {s : ℕ} {K : Type*} [Zero K] (A : Mat s s K) : Prop :=
    (∀i j : Fin s,i < j → A i j=0) ∧ ∀i : Fin s,A i i≠0

instance {s : ℕ} {K : Type*} [Zero K] [DecidableEq K] (A : Mat s s K) : Decidable (pivotGood A) :=
    inferInstanceAs (Decidable ((∀i j : Fin s,i < j → A i j=0) ∧ ∀i : Fin s,A i i≠0))

abbrev Pivot (s : ℕ) (K : Type*) [Zero K] := {A : Mat s s K // pivotGood A}

def pivotFill {s : ℕ} {K : Type*} [Zero K]
    (d : Fin s→{x : K // x≠0}) (l : StrictLower s→K) : Mat s s K :=
  fun i j => if i=j then (d i).val else if hji : j < i then l ⟨(i,j),hji⟩ else 0

theorem pivotFill_good {s : ℕ} {K : Type*} [Zero K]
    (d : Fin s→{x : K // x≠0}) (l : StrictLower s→K) : pivotGood (pivotFill d l) := by
  constructor
  · intro i j h
    simp [pivotFill,ne_of_lt h,not_lt_of_ge h.le]
  · intro i
    simp [pivotFill,(d i).property]

def pivotEquiv (s : ℕ) (K : Type*) [Zero K] :
    Pivot s K ≃ ((Fin s→{x : K // x≠0}) × (StrictLower s→K)) where
  toFun A := (fun i => ⟨A.1 i i,A.2.2 i⟩,fun ij => A.1 ij.1.1 ij.1.2)
  invFun z := ⟨pivotFill z.1 z.2,pivotFill_good _ _⟩
  left_inv A := by
    apply Subtype.ext
    ext i j
    by_cases hij : i=j
    · subst j
      simp [pivotFill]
    · by_cases hji : j < i
      · simp [pivotFill,hij,hji]
      · have hlt : i < j := lt_of_le_of_ne (le_of_not_gt hji) hij
        simp [pivotFill,hij,hji,A.2.1 i j hlt]
  right_inv z := by
    apply Prod.ext
    · funext i
      apply Subtype.ext
      simp [pivotFill]
    · funext ij
      simp [pivotFill,Ne.symm (ne_of_lt ij.2),ij.2]

theorem nonzero_card (K : Type*) [Zero K] [Fintype K] [DecidableEq K] :
    Fintype.card {x : K // x≠0}=Fintype.card K-1 := by
  rw [Fintype.card_subtype_compl (fun x : K => x=0)]
  have h : Fintype.card {x : K // x=0}=1 := by
    let e : {x : K // x=0} ≃ Unit :=
      ⟨fun _ => (),fun _ => ⟨0,rfl⟩,fun x => Subtype.ext x.property.symm,fun _ => rfl⟩
    rw [Fintype.card_congr e,Fintype.card_unit]
  rw [h]

theorem pivot_count (s : ℕ) (K : Type*) [Zero K] [Fintype K] [DecidableEq K] :
    Fintype.card (Pivot s K)= (Fintype.card K-1)^s * (Fintype.card K)^(s*(s-1)/2) := by
  rw [Fintype.card_congr (pivotEquiv s K),Fintype.card_prod,Fintype.card_fun,Fintype.card_fun,
    nonzero_card,Fintype.card_fin,strict_lower_card]

theorem matrix_count (n m : ℕ) (K : Type*) [Fintype K] :
    Fintype.card (Mat n m K)=Fintype.card K^(n*m) := by
  change Fintype.card (Fin n → Fin m → K)=_
  rw [Fintype.card_fun,Fintype.card_fun,Fintype.card_fin,Fintype.card_fin,←pow_mul,Nat.mul_comm]

/- For fixed pivot and side blocks, Schur-complement congruence is
   literal translation of the bottom-right free matrix. -/
noncomputable def schurEquiv {s t : ℕ} {K : Type*} [Field K]
    (A : Mat s s K) (B : Mat s t K) (C : Mat t s K) :
    Mat t t K ≃ Mat t t K where
  toFun D := D-C*A⁻¹*B
  invFun X := X+C*A⁻¹*B
  left_inv D := by simp
  right_inv X := by simp

noncomputable def schurRestrictedEquiv {s t : ℕ} {K : Type*} [Field K]
    (A : Mat s s K) (B : Mat s t K) (C : Mat t s K) (P : Mat t t K→Prop) :
    {D : Mat t t K // P (D-C*A⁻¹*B)} ≃ {X : Mat t t K // P X} where
  toFun D := ⟨D.1-C*A⁻¹*B,D.2⟩
  invFun X := ⟨X.1+C*A⁻¹*B,by simpa using X.2⟩
  left_inv D := by apply Subtype.ext; simp
  right_inv X := by apply Subtype.ext; simp

theorem schur_event_count {s t : ℕ} {K : Type*} [Field K] [Fintype K] [DecidableEq K]
    (A : Mat s s K) (B : Mat s t K) (C : Mat t s K)
    (P : Mat t t K→Prop) [DecidablePred P] :
    Fintype.card {D : Mat t t K // P (D-C*A⁻¹*B)} =
      Fintype.card {X : Mat t t K // P X} :=
  Fintype.card_congr (schurRestrictedEquiv A B C P)

/- Fixed block Schur patterns with a chosen triangular pivot. Their
   exact total count is the product of pivot count, independent side
   blocks, and the residual event count. -/
abbrev Blocks (s t : ℕ) (K : Type*) :=
    Mat s s K × Mat s t K × Mat t s K × Mat t t K

def blockGood {s t : ℕ} {K : Type*} [Field K]
    (P : Mat t t K→Prop) (z : Blocks s t K) : Prop :=
    pivotGood z.1 ∧ P (z.2.2.2-z.2.2.1*z.1⁻¹*z.2.1)

noncomputable def blockCertificateEquiv {s t : ℕ} {K : Type*} [Field K]
    (P : Mat t t K→Prop) :
    {z : Blocks s t K // blockGood P z} ≃
      Pivot s K × Mat s t K × Mat t s K × {X : Mat t t K // P X} where
  toFun z := (⟨z.1.1,z.2.1⟩,z.1.2.1,z.1.2.2.1,
    ⟨z.1.2.2.2-z.1.2.2.1*z.1.1⁻¹*z.1.2.1,z.2.2⟩)
  invFun z := ⟨(z.1.1,z.2.1,z.2.2.1,z.2.2.2.1+z.2.2.1*z.1.1⁻¹*z.2.1),
    z.1.2,by simp [z.2.2.2.2]⟩
  left_inv z := by apply Subtype.ext; simp
  right_inv z := by
    apply Prod.ext
    · rfl
    · apply Prod.ext
      · rfl
      · apply Prod.ext
        · rfl
        · apply Subtype.ext; simp

noncomputable instance {s t : ℕ} {K : Type*} [Field K] [DecidableEq K]
    (P : Mat t t K→Prop) [DecidablePred P] (z : Blocks s t K) : Decidable (blockGood P z) :=
    inferInstanceAs (Decidable (pivotGood z.1 ∧ P (z.2.2.2-z.2.2.1*z.1⁻¹*z.2.1)))

theorem fixed_block_count {s t : ℕ} {K : Type*} [Field K] [Fintype K] [DecidableEq K]
    (P : Mat t t K→Prop) [DecidablePred P] :
    Fintype.card {z : Blocks s t K // blockGood P z} =
      ((Fintype.card K-1)^s * (Fintype.card K)^(s*(s-1)/2)) *
        (Fintype.card K)^(s*t) * (Fintype.card K)^(t*s) *
        Fintype.card {X : Mat t t K // P X} := by
  rw [Fintype.card_congr (blockCertificateEquiv P)]
  simp only [Fintype.card_prod,pivot_count,matrix_count]
  ring


/- Literal four-block split of a full square matrix. -/
def sumBlocksEquiv (s t : ℕ) (K : Type*) :
    Matrix (Fin s⊕Fin t) (Fin s⊕Fin t) K ≃ Blocks s t K where
  toFun M := (M.toBlocks₁₁,M.toBlocks₁₂,M.toBlocks₂₁,M.toBlocks₂₂)
  invFun z := Matrix.fromBlocks z.1 z.2.1 z.2.2.1 z.2.2.2
  left_inv M := Matrix.fromBlocks_toBlocks M
  right_inv z := by rcases z with ⟨A,B,C,D⟩; rfl

def fullBlocksEquiv (s t : ℕ) (K : Type*) :
    Mat (s+t) (s+t) K ≃ Blocks s t K :=
    (Matrix.reindex finSumFinEquiv.symm finSumFinEquiv.symm).trans (sumBlocksEquiv s t K)

/- A predetermined sequence of pivot sizes. This is the finite matrix
   certificate in the source proof, independent of adaptive choices. -/
def succeeds {K : Type*} [Field K] :
    (ss : List ℕ) → Mat ss.sum ss.sum K→Prop
  | [],_ => True
  | s::ss,M =>
    let z := fullBlocksEquiv s ss.sum K M
    blockGood (succeeds ss) z

noncomputable instance {K : Type*} [Field K] (ss : List ℕ) :
    DecidablePred (@succeeds K _ ss) := Classical.decPred _

def freeExponent : List ℕ→ℕ
  | [] => 0
  | s::ss => s*(s-1)/2+s*ss.sum+ss.sum*s+freeExponent ss

noncomputable def fullCertificateEquiv {K : Type*} [Field K] (s : ℕ) (ss : List ℕ) :
    {M : Mat (s+ss.sum) (s+ss.sum) K // succeeds (s::ss) M} ≃
      {z : Blocks s ss.sum K // blockGood (succeeds ss) z} where
  toFun M := ⟨fullBlocksEquiv s ss.sum K M.1,M.2⟩
  invFun z := ⟨(fullBlocksEquiv s ss.sum K).symm z.1,by
    change blockGood (succeeds ss) (fullBlocksEquiv s ss.sum K ((fullBlocksEquiv s ss.sum K).symm z.1))
    rw [Equiv.apply_symm_apply]
    exact z.2⟩
  left_inv M := by apply Subtype.ext; exact (fullBlocksEquiv s ss.sum K).symm_apply_apply M.1
  right_inv z := by apply Subtype.ext; exact (fullBlocksEquiv s ss.sum K).apply_symm_apply z.1

theorem fixed_sequence_count (K : Type*) [Field K] [Fintype K] [DecidableEq K] (ss : List ℕ) :
    Fintype.card {M : Mat ss.sum ss.sum K // succeeds ss M} =
      (Fintype.card K-1)^ss.sum * (Fintype.card K)^freeExponent ss := by
  induction ss with
  | nil =>
    let e : {M : Mat ([] : List ℕ).sum ([] : List ℕ).sum K // succeeds [] M} ≃ Mat 0 0 K :=
      ⟨fun M => M.1,fun M => ⟨M,True.intro⟩,fun _ => rfl,fun _ => rfl⟩
    rw [Fintype.card_congr e,matrix_count]
    simp [freeExponent]
  | cons s ss ih =>
    change Fintype.card {M : Mat (s+ss.sum) (s+ss.sum) K // succeeds (s::ss) M}=_
    rw [Fintype.card_congr (fullCertificateEquiv s ss),fixed_block_count,ih]
    simp only [List.sum_cons,freeExponent,pow_add]
    ring

def upperCount (ss : List ℕ) : ℕ := (ss.map (fun s => s.choose 2)).sum

/- Above-diagonal zeros, diagonal nonzeros and free entries account
   for all n² positions. This yields the exact iid finite field mass. -/
theorem exponent_partition (ss : List ℕ) :
    freeExponent ss+upperCount ss+ss.sum=ss.sum^2 := by
  induction ss with
  | nil => rfl
  | cons s ss ih =>
    simp only [freeExponent,upperCount,List.map_cons,List.sum_cons] at ih ⊢
    have htwo : 2*s.choose 2+s=s^2 := by
      have he := (Nat.cast_choose_two (K:=ℝ) s)
      have hh : (2*s.choose 2+s : ℕ)=(s^2 : ℕ) := by
        exact_mod_cast (show (2:ℝ)*(s.choose 2:ℝ)+s=(s:ℝ)^2 by
          rw [he]; ring)
      exact hh
    have he := Nat.choose_two_right s
    rw [←he]
    nlinarith

theorem fixed_sequence_total_positions (K : Type*) [Field K] [Fintype K] [DecidableEq K]
    (ss : List ℕ) :
    (Fintype.card {M : Mat ss.sum ss.sum K // succeeds ss M}) *
      (Fintype.card K)^(upperCount ss+ss.sum) =
      (Fintype.card K-1)^ss.sum * (Fintype.card K)^(ss.sum^2) := by
  rw [fixed_sequence_count]
  rw [mul_assoc,←pow_add]
  have he := exponent_partition ss
  rw [show freeExponent ss+(upperCount ss+ss.sum)=ss.sum^2 by omega]

/- Composition Cauchy bound, stated for actual ordered lists of sizes. -/
theorem square_difference_sum (x : ℝ) (ss : List ℝ) :
    2*x*ss.sum≤(ss.map (fun y => y^2)).sum+(ss.length:ℝ)*x^2 := by
  induction ss with
  | nil => simp
  | cons y ss ih =>
    simp only [List.sum_cons,List.map_cons,List.length_cons,Nat.cast_add,Nat.cast_one]
    nlinarith [sq_nonneg (x-y)]

theorem list_cauchy (ss : List ℝ) :
    ss.sum^2≤(ss.length:ℝ)*(ss.map (fun x => x^2)).sum := by
  induction ss with
  | nil => simp
  | cons x ss ih =>
    simp only [List.sum_cons,List.map_cons,List.length_cons,Nat.cast_add,Nat.cast_one]
    have he := square_difference_sum x ss
    nlinarith

theorem upper_count_real (ss : List ℕ) :
    (2:ℝ)*(upperCount ss:ℝ) =
    ((ss.map (fun s : ℕ => (s:ℝ)^2)).sum)-(ss.sum:ℝ) := by
  induction ss with
  | nil => simp [upperCount]
  | cons s ss ih =>
    simp only [upperCount,List.map_cons,List.sum_cons,Nat.cast_add] at ih ⊢
    rw [Nat.cast_choose_two]
    nlinarith

theorem composition_square (ss : List ℕ) :
    (ss.sum:ℝ)^2≤(ss.length:ℝ)*(2*(upperCount ss:ℝ)+ss.sum) := by
  have he := list_cauchy (ss.map (fun s : ℕ => (s:ℝ)))
  have hsum : (ss.map (fun s : ℕ => (s:ℝ))).sum=(ss.sum:ℝ) := by
    exact (Nat.cast_list_sum ss).symm
  simp only [List.length_map,List.map_map] at he
  rw [hsum] at he
  have hu := upper_count_real ss
  have hEq : (ss.map (fun s : ℕ => (s:ℝ)^2)).sum = 2*(upperCount ss:ℝ)+ss.sum := by linarith
  change (ss.sum:ℝ)^2≤(ss.length:ℝ)*(ss.map (fun s : ℕ => (s:ℝ)^2)).sum at he
  rwa [hEq] at he

theorem composition_layer_bound (ss : List ℕ) (R : ℕ)
    (hR : 0<R) (hr : ss.length≤R) :
    ((ss.sum:ℝ)^2/R-(ss.sum:ℝ))/2≤(upperCount ss:ℝ) := by
  have he := composition_square ss
  have hp : 0<(R:ℝ) := by positivity
  have hn : 0≤2*(upperCount ss:ℝ)+(ss.sum:ℝ) := by positivity
  have hc : (ss.length:ℝ)≤(R:ℝ) := by exact_mod_cast hr
  have hbound := he.trans (mul_le_mul_of_nonneg_right hc hn)
  have hdiv := (div_le_iff₀ hp).2 (show (ss.sum:ℝ)^2≤
    (2*(upperCount ss:ℝ)+(ss.sum:ℝ))*R by simpa [mul_comm] using hbound)
  linarith


theorem pivot_det_nonzero {s : ℕ} {K : Type*} [Field K] (A : Mat s s K)
    (h : pivotGood A) : A.det≠0 := by
  have hL : A.BlockTriangular OrderDual.toDual := by intro i j hij; exact h.1 i j hij
  rw [Matrix.det_of_lowerTriangular A hL]
  exact Finset.prod_ne_zero_iff.mpr (fun i _ => h.2 i)

theorem schur_det_exact {s t : ℕ} {K : Type*} [Field K]
    (A : Mat s s K) (B : Mat s t K) (C : Mat t s K) (D : Mat t t K)
    (h : pivotGood A) :
    (Matrix.fromBlocks A B C D).det = A.det * (D-C*A⁻¹*B).det := by
  letI := Matrix.invertibleOfIsUnitDet A (isUnit_iff_ne_zero.mpr (pivot_det_nonzero A h))
  rw [Matrix.det_fromBlocks₁₁,Matrix.invOf_eq_nonsing_inv]

theorem fullBlocks_det {s t : ℕ} {K : Type*} [Field K]
    (M : Mat (s+t) (s+t) K) :
    let z := fullBlocksEquiv s t K M
    (Matrix.fromBlocks z.1 z.2.1 z.2.2.1 z.2.2.2).det=M.det := by
  dsimp [fullBlocksEquiv,sumBlocksEquiv]
  rw [Matrix.fromBlocks_toBlocks,Matrix.det_submatrix_equiv_self]

theorem successful_nonzero_det {K : Type*} [Field K] (ss : List ℕ)
    (M : Mat ss.sum ss.sum K) (h : succeeds ss M) : M.det≠0 := by
  induction ss with
  | nil => simp
  | cons s ss ih =>
    let z := fullBlocksEquiv s ss.sum K M
    have h' : blockGood (succeeds ss) z := h
    have hd := ih (z.2.2.2-z.2.2.1*z.1⁻¹*z.2.1) h'.2
    have he := schur_det_exact z.1 z.2.1 z.2.2.1 z.2.2.2 h'.1
    have hm : (Matrix.fromBlocks z.1 z.2.1 z.2.2.1 z.2.2.2).det=M.det :=
      fullBlocks_det (s:=s) (t:=ss.sum) M
    rw [←hm,he]
    exact mul_ne_zero (pivot_det_nonzero z.1 h'.1) hd

theorem fixed_sequence_probability (K : Type*) [Field K] [Fintype K] [DecidableEq K]
    (ss : List ℕ) :
    (Fintype.card {M : Mat ss.sum ss.sum K // succeeds ss M}:ℝ) /
      (Fintype.card K : ℝ)^(ss.sum^2) =
    (((Fintype.card K : ℝ)-1)/(Fintype.card K : ℝ))^ss.sum /
      (Fintype.card K : ℝ)^upperCount ss := by
  have hq : 0<(Fintype.card K : ℝ) := by exact_mod_cast (Fintype.card_pos : 0<Fintype.card K)
  have hq1 : 1≤Fintype.card K := Fintype.card_pos
  have he := fixed_sequence_total_positions K ss
  have her : (Fintype.card {M : Mat ss.sum ss.sum K // succeeds ss M}:ℝ) *
      (Fintype.card K : ℝ)^(upperCount ss+ss.sum) =
      ((Fintype.card K : ℝ)-1)^ss.sum * (Fintype.card K : ℝ)^(ss.sum^2) := by
    exact_mod_cast he
  rw [div_pow]
  apply (div_eq_div_iff (pow_ne_zero _ hq.ne') (pow_ne_zero _ hq.ne')).2
  -- clear the nested denominator directly using the exact count identity
  rw [div_mul_eq_mul_div]
  apply (eq_div_iff (pow_ne_zero _ hq.ne')).2
  rw [mul_assoc,←pow_add]
  exact her

end MorseCount

#print axioms MorseCount.strict_lower_card
#print axioms MorseCount.pivotFill_good
#print axioms MorseCount.nonzero_card
#print axioms MorseCount.pivot_count
#print axioms MorseCount.matrix_count
#print axioms MorseCount.schur_event_count
#print axioms MorseCount.fixed_block_count
#print axioms MorseCount.fixed_sequence_count
#print axioms MorseCount.exponent_partition
#print axioms MorseCount.fixed_sequence_total_positions
#print axioms MorseCount.square_difference_sum
#print axioms MorseCount.list_cauchy
#print axioms MorseCount.upper_count_real
#print axioms MorseCount.composition_square
#print axioms MorseCount.composition_layer_bound
#print axioms MorseCount.pivot_det_nonzero
#print axioms MorseCount.schur_det_exact
#print axioms MorseCount.fullBlocks_det
#print axioms MorseCount.successful_nonzero_det
#print axioms MorseCount.fixed_sequence_probability

