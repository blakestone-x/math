import Mathlib.Tactic
open Finset BigOperators
namespace NeriBlock
variable {F : Type} [Field F] [Fintype F] [DecidableEq F]
def affinePair (i j : F) (ab : F × F) : F × F :=
  (ab.1+i*ab.2,ab.1+j*ab.2)
def affineInverse (i j : F) (xy : F × F) : F × F :=
  let B := (xy.2-xy.1)/(j-i)
  (xy.1-i*B,B)
omit [Fintype F] [DecidableEq F] in
theorem affine_left (i j : F) (h : i ≠ j) :
    Function.LeftInverse (affineInverse i j) (affinePair i j) := by
  intro ⟨A,B⟩
  have hh : j-i ≠ 0 := sub_ne_zero.mpr h.symm
  have he : (A+j*B-(A+i*B))/(j-i)=B := by
    field_simp; ring
  change (A+i*B-i*((A+j*B-(A+i*B))/(j-i)),(A+j*B-(A+i*B))/(j-i)) = (A,B)
  rw [he]
  simp
omit [Fintype F] [DecidableEq F] in
theorem affine_right (i j : F) (h : i ≠ j) :
    Function.RightInverse (affineInverse i j) (affinePair i j) := by
  intro ⟨x,y⟩
  have hh : j-i ≠ 0 := sub_ne_zero.mpr h.symm
  apply Prod.ext
  · simp [affinePair,affineInverse]
  · change x-i*((y-x)/(j-i))+j*((y-x)/(j-i))=y
    field_simp; ring
def affineEquiv (i j : F) (h : i ≠ j) : (F × F) ≃ (F × F) :=
 ⟨affinePair i j,affineInverse i j,affine_left i j h,affine_right i j h⟩

def twoTimes (i j : F) (abcd : (F × F) × (F × F)) : (F × F) × (F × F) :=
  ((abcd.1.1+i*abcd.1.2,abcd.2.1+i*abcd.2.2),
   (abcd.1.1+j*abcd.1.2,abcd.2.1+j*abcd.2.2))
def twoTimesInverse (i j : F) (xy : (F × F) × (F × F)) : (F × F) × (F × F) :=
  (affineInverse i j (xy.1.1,xy.2.1),affineInverse i j (xy.1.2,xy.2.2))
omit [Fintype F] [DecidableEq F] in
theorem twoTimes_left (i j : F) (h : i ≠ j) :
  Function.LeftInverse (twoTimesInverse i j) (twoTimes i j) := by
  intro ⟨⟨A,B⟩,⟨C,D⟩⟩
  apply Prod.ext
  · exact affine_left i j h (A,B)
  · exact affine_left i j h (C,D)
omit [Fintype F] [DecidableEq F] in
theorem twoTimes_right (i j : F) (h : i ≠ j) :
  Function.RightInverse (twoTimesInverse i j) (twoTimes i j) := by
  intro ⟨⟨u,v⟩,⟨x,y⟩⟩
  have h1 := affine_right i j h (u,x)
  have h2 := affine_right i j h (v,y)
  apply Prod.ext <;> apply Prod.ext
  · simpa only [twoTimes,twoTimesInverse,affinePair] using congrArg (fun z : F×F => z.1) h1
  · simpa only [twoTimes,twoTimesInverse,affinePair] using congrArg (fun z : F×F => z.1) h2
  · simpa only [twoTimes,twoTimesInverse,affinePair] using congrArg (fun z : F×F => z.2) h1
  · simpa only [twoTimes,twoTimesInverse,affinePair] using congrArg (fun z : F×F => z.2) h2
def twoTimesEquiv (i j : F) (h : i ≠ j) : ((F × F) × (F × F)) ≃ ((F × F) × (F × F)) :=
  ⟨twoTimes i j,twoTimesInverse i j,twoTimes_left i j h,twoTimes_right i j h⟩

variable (χ : F → ℝ) (hχ : ∀ x y, χ (x+y) = χ x * χ y)
variable (h0 : χ 0 = 1) (hneg : ∃ z, χ z = -1)
omit [DecidableEq F] in
include hχ hneg in
theorem character_sum_zero : ∑ x : F, χ x = 0 := by
  obtain ⟨z,hz⟩ := hneg
  have he : (∑ x : F, χ (x+z)) = ∑ x : F, χ x := by
    apply Fintype.sum_equiv (Equiv.addRight z) _ _
    intro x; rfl
  simp only [hχ,hz, mul_neg, mul_one, sum_neg_distrib] at he
  linarith
include hχ h0 hneg in
theorem character_line_sum (t : F) :
    (∑ i : F, χ (i*t)) = if t=0 then (Fintype.card F : ℝ) else 0 := by
  by_cases ht : t = 0
  · simp [ht,h0]
  · rw [if_neg ht]
    have he : (∑ i : F, χ (i*t)) = ∑ x : F, χ x := by
      apply Fintype.sum_equiv (Equiv.mulRight₀ t ht) _ _
      intro x; rfl
    rw [he,character_sum_zero χ hχ hneg]
def signVector (u v : F) (k : F) : ℝ := χ (k*u+v)
include hχ h0 hneg in
theorem temporal_sum (A B C D k : F) :
    (∑ i : F, signVector χ (A+i*B) (C+i*D) k) =
      if k*B+D=0 then (Fintype.card F : ℝ)*χ (k*A+C) else 0 := by
  have h : ∀ i : F, k*(A+i*B)+(C+i*D) = (k*A+C)+i*(k*B+D) := by intro i; ring
  simp only [signVector,h,hχ]
  rw [← mul_sum,character_line_sum χ hχ h0 hneg]
  split_ifs <;> ring
omit [Fintype F] [DecidableEq F] in
theorem unique_mode (B D : F) (hB : B ≠ 0) :
    ∃! k : F, k*B+D=0 := by
  refine ⟨-D/B, ?_, ?_⟩
  · field_simp; ring
  · intro y hy
    apply (eq_div_iff hB).mpr
    linear_combination hy

theorem twoTime_fiber (i j : F) (h : i ≠ j) (xy : (F×F)×(F×F)) :
    (univ.filter fun abcd => twoTimes i j abcd = xy).card = 1 := by
  classical
  have he : (univ.filter fun abcd => twoTimes i j abcd = xy) = {twoTimesInverse i j xy} := by
    ext z
    simp only [mem_filter,mem_univ,true_and,mem_singleton]
    constructor
    · intro hz
      have hleft := twoTimes_left i j h z
      rw [← hz]
      exact hleft.symm
    · intro hz
      rw [hz]
      exact twoTimes_right i j h xy
  rw [he,card_singleton]

variable (hsign : ∀ x, χ x = 1 ∨ χ x = -1)
omit [Field F] [Fintype F] [DecidableEq F] in
include hsign in
theorem character_abs (x : F) : |χ x| = 1 := by
  rcases hsign x with h | h <;> simp [h]

noncomputable def qNorm (q : ℝ) (z : F → ℝ) : ℝ := (∑ k : F, |z k| ^ q) ^ (1/q)
noncomputable def scaledVector (q : ℝ) (u v : F) (k : F) : ℝ :=
   (Fintype.card F : ℝ)^(-1/q)*signVector χ u v k
omit [DecidableEq F] in
theorem card_pos_real : 0 < (Fintype.card F : ℝ) := by
  exact_mod_cast Fintype.card_pos (α := F)

omit [DecidableEq F] in
include hsign in
theorem scaled_norm (q : ℝ) (hq : 0 < q) (u v : F) :
    qNorm q (scaledVector χ q u v) = 1 := by
  let M := (Fintype.card F : ℝ)
  have hM : 0 < M := card_pos_real (F := F)
  have hpow : 0 < M^(-1/q) := Real.rpow_pos_of_pos hM _
  have hterm : ∀ k : F, |scaledVector χ q u v k|^q = M⁻¹ := by
    intro k
    change |M^(-1/q) * χ (k*u+v)|^q = M⁻¹
    rw [abs_mul,abs_of_pos hpow,character_abs χ hsign,mul_one,← Real.rpow_mul hM.le]
    have he : (-1/q)*q = (-1:ℝ) := by field_simp
    rw [he,Real.rpow_neg hM.le,Real.rpow_one]
  unfold qNorm
  simp only [hterm,sum_const,nsmul_eq_mul]
  change (M*M⁻¹)^(1/q) = 1
  rw [mul_inv_cancel₀ hM.ne',Real.one_rpow]

include hχ h0 hneg hsign in
theorem block_peak (q : ℝ) (hq : 0 < q) (A B C D : F) (hB : B ≠ 0) :
    qNorm q (fun k => ∑ i : F, scaledVector χ q (A+i*B) (C+i*D) k) =
      (Fintype.card F : ℝ)^(1-1/q) := by
  let M := (Fintype.card F : ℝ)
  have hM : 0 < M := card_pos_real (F := F)
  obtain ⟨k,hk,huniq⟩ := unique_mode B D hB
  have hval : ∀ l : F, (∑ i : F, scaledVector χ q (A+i*B) (C+i*D) l) =
      if l*B+D=0 then M^(1-1/q)*χ (l*A+C) else 0 := by
    intro l
    simp only [scaledVector,← mul_sum,temporal_sum χ hχ h0 hneg]
    split_ifs
    · change M^(-1/q)*(M*χ (l*A+C)) = M^(1-1/q)*χ (l*A+C)
      have hp : M^(-1/q)*M = M^(1-1/q) := by
        calc
          _ = M^(-1/q)*M^(1:ℝ) := by rw [Real.rpow_one]
          _ = M^(-1/q+1) := (Real.rpow_add hM _ _).symm
          _ = _ := by ring_nf
      rw [← mul_assoc,hp]
    · ring
  have hterm : ∀ l : F, |∑ i : F, scaledVector χ q (A+i*B) (C+i*D) l|^q =
      if l = k then (M^(1-1/q))^q else 0 := by
    intro l
    rw [hval]
    by_cases hl : l = k
    · subst l
      rw [if_pos hk,if_pos rfl,abs_mul,abs_of_pos (Real.rpow_pos_of_pos hM _),
        character_abs χ hsign,mul_one]
    · have hn : l*B+D ≠ 0 := fun h => hl (huniq l h)
      rw [if_neg hn,if_neg hl,abs_zero,Real.zero_rpow hq.ne']
  unfold qNorm
  simp only [hterm]
  rw [sum_ite_eq' _ _]
  simp only [mem_univ,if_true]
  rw [← Real.rpow_mul (Real.rpow_nonneg hM.le _) ]
  have he : q*(1/q)=1 := by field_simp
  rw [he,Real.rpow_one]

omit [DecidableEq F] in
include hχ hneg in
theorem centered_sign (k u : F) : ∑ v : F, signVector χ u v k = 0 := by
  simp only [signVector,hχ,← mul_sum,character_sum_zero χ hχ hneg,mul_zero]
omit [DecidableEq F] in
include hχ hneg in
theorem centered_scaled (q : ℝ) (k : F) :
    ∑ u : F, ∑ v : F, scaledVector χ q u v k = 0 := by
  simp only [scaledVector,← mul_sum,centered_sign χ hχ hneg,mul_zero,sum_const_zero]

theorem bad_slope_card :
    (univ.filter fun abcd : (F×F)×(F×F) => abcd.1.2 = 0).card =
      Fintype.card F ^ 3 := by
  classical
  let embed : F × (F×F) → (F×F)×(F×F) := fun z => ((z.1,0),z.2)
  have he : (univ.filter fun abcd : (F×F)×(F×F) => abcd.1.2 = 0) = univ.image embed := by
    ext z
    rcases z with ⟨⟨A,B⟩,C,D⟩
    simp [embed,eq_comm]
  have hi : Function.Injective embed := by
    rintro ⟨A,C,D⟩ ⟨A',C',D'⟩ h
    simpa [embed] using h
  rw [he,card_image_of_injective _ hi]
  simp [Fintype.card_prod]
  ring
theorem good_slope_probability :
    ((univ.filter fun abcd : (F×F)×(F×F) => abcd.1.2 ≠ 0).card : ℝ) /
      (Fintype.card ((F×F)×(F×F)) : ℝ) = 1 - 1/(Fintype.card F : ℝ) := by
  have hcount := card_filter_add_card_filter_not (s := (univ : Finset ((F×F)×(F×F))))
    (fun abcd => abcd.1.2 = 0)
  rw [bad_slope_card,card_univ] at hcount
  let n := Fintype.card F
  have hn : 0 < n := Fintype.card_pos
  have he : Fintype.card ((F×F)×(F×F)) = n^4 := by
    simp [Fintype.card_prod,n]; ring
  rw [he] at hcount ⊢
  push_cast
  have hc : (n:ℝ)^3 + ((univ.filter fun abcd : (F×F)×(F×F) => abcd.1.2 ≠ 0).card : ℝ) = (n:ℝ)^4 := by
    exact_mod_cast hcount
  have hn' : (n:ℝ) ≠ 0 := by exact_mod_cast hn.ne'
  field_simp
  nlinarith

include hχ h0 hneg hsign in
theorem endpoint_peak (q : ℝ) (hq : 2 < q) (A B C D : F) (hB : B ≠ 0) :
    qNorm q (fun k => ∑ i : F, scaledVector χ q (A+i*B) (C+i*D) k) =
      (Fintype.card F : ℝ)^(1/(q/(q-1))) := by
  rw [block_peak χ hχ h0 hneg hsign q (by linarith) A B C D hB]
  congr 1
  have hq0 : q ≠ 0 := by linarith
  have hq1 : q-1 ≠ 0 := by linarith
  field_simp
end NeriBlock
#print axioms NeriBlock.affine_left
#print axioms NeriBlock.affine_right
#print axioms NeriBlock.twoTimes_left
#print axioms NeriBlock.twoTimes_right
#print axioms NeriBlock.character_sum_zero
#print axioms NeriBlock.character_line_sum
#print axioms NeriBlock.temporal_sum
#print axioms NeriBlock.unique_mode
#print axioms NeriBlock.twoTime_fiber
#print axioms NeriBlock.character_abs
#print axioms NeriBlock.card_pos_real
#print axioms NeriBlock.scaled_norm
#print axioms NeriBlock.block_peak
#print axioms NeriBlock.centered_sign
#print axioms NeriBlock.centered_scaled
#print axioms NeriBlock.bad_slope_card
#print axioms NeriBlock.good_slope_probability
#print axioms NeriBlock.endpoint_peak
