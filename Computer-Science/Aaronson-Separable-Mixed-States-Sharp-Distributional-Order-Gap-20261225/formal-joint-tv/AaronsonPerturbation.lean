module
public import AaronsonCap

@[expose] public section
namespace AaronsonCap
open scoped BigOperators
open Finset

variable (q : ℕ) [NeZero q]

/-- First-A then B joint law for local kernels with general intermediate
    computational diagonal mass (including positive off-diagonal mass). -/
noncomputable def perturbedAB (A B : ZMod q → ZMod q → ZMod q → ℝ)
    (a j b h : ZMod q) : ℝ := A b h a * B h j b / (q:ℝ)^2

theorem perturbedAB_mass (A B : ZMod q → ZMod q → ZMod q → ℝ)
    (ha : ∀ b a,(∑ h : ZMod q,A b h a)=1)
    (hb : ∀ h b,(∑ j : ZMod q,B h j b)=1) :
    jointSum q (perturbedAB q A B)=1 := by
  have hq : (0:ℝ)<q := by exact_mod_cast (Nat.pos_of_ne_zero (NeZero.ne q))
  unfold jointSum perturbedAB
  have h : ∀ a : ZMod q,
      (∑ j : ZMod q,∑ b : ZMod q,∑ h : ZMod q,A b h a*B h j b/(q:ℝ)^2) =
      ∑ b : ZMod q,∑ h : ZMod q,∑ j : ZMod q,A b h a*B h j b/(q:ℝ)^2 := by
    intro a
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro b _
    exact Finset.sum_comm
  simp_rw [h]
  have h1 : ∀ a b h : ZMod q,
      (∑ j : ZMod q,A b h a*B h j b/(q:ℝ)^2)=A b h a/(q:ℝ)^2 := by
    intro a b h
    simp only [div_eq_mul_inv,← Finset.sum_mul,← Finset.mul_sum,hb,mul_one]
  have h2 : ∀ a b : ZMod q,(∑ h : ZMod q,A b h a/(q:ℝ)^2)=1/(q:ℝ)^2 := by
    intro a b
    simp only [div_eq_mul_inv,← Finset.sum_mul,ha]
  simp_rw [h1,h2]
  simp only [sum_const,Finset.card_univ,ZMod.card,nsmul_eq_mul]
  field_simp

theorem jointTV_triangle (P Q T : ZMod q → ZMod q → ZMod q → ZMod q → ℝ) :
    jointTV q P T ≤ jointTV q P Q+jointTV q Q T := by
  unfold jointTV jointSum
  have h : (∑ a : ZMod q,∑ j : ZMod q,∑ b : ZMod q,∑ h : ZMod q,|P a j b h-T a j b h|)
      ≤ ∑ a : ZMod q,∑ j : ZMod q,∑ b : ZMod q,∑ h : ZMod q,
        (|P a j b h-Q a j b h|+|Q a j b h-T a j b h|) := by
    apply Finset.sum_le_sum
    intro a _
    apply Finset.sum_le_sum
    intro j _
    apply Finset.sum_le_sum
    intro b _
    apply Finset.sum_le_sum
    intro h _
    exact abs_sub_le _ _ _
  simp_rw [Finset.sum_add_distrib] at h
  linarith

theorem jointTV_symm (P Q : ZMod q → ZMod q → ZMod q → ZMod q → ℝ) :
    jointTV q P Q=jointTV q Q P := by
  unfold jointTV jointSum
  simp_rw [abs_sub_comm]

/-- The post-B marginal condition forces a cap on the dominant input
    conditional probabilities, without any continuity hypothesis. -/
theorem dominant_probability_cap (B : ZMod q → ZMod q → ZMod q → ℝ)
    (L e : ℝ) (hL : 0<L) (he : 0≤e)
    (hn : ∀ h j b,0≤B h j b)
    (hfinal : ∀ h j,(∑ b : ZMod q,(if h=b then L else e)*B h j b)=1) :
    ∀ b j,B b j b≤1/L := by
  intro b j
  have h := hfinal b j
  have hh : L*B b j b ≤ ∑ i : ZMod q,(if b=i then L else e)*B b j i := by
    have hle := Finset.single_le_sum
      (f:=fun i : ZMod q=>(if b=i then L else e)*B b j i)
      (fun i _=>mul_nonneg (by split_ifs <;> linarith) (hn b j i))
      (Finset.mem_univ b)
    simpa using hle
  rw [h] at hh
  exact (le_div_iff₀ hL).mpr (by simpa [mul_comm] using hh)

/-- Pointwise overlap lower estimate on the matching events. -/
theorem product_overlap_lower (q' L x p : ℝ)
    (hq : 0<q') (hL : 0<L) (hLq : L≤q') (hx : 0≤x) (hx1 : x≤1)
    (hp : 0≤p) (hpc : p≤1/L) :
    (L/q')*(x*p)≤min (1/q') (x*p) := by
  have hrat : L/q'≤1 := (div_le_iff₀ hq).mpr (by simpa using hLq)
  have hxp : 0≤x*p := mul_nonneg hx hp
  have hLpc : p*L≤1 := (le_div_iff₀ hL).mp hpc
  have hLxp : x*p*L≤1 := by
    calc
      _ = x*(p*L) := by ring
      _ ≤ 1*(p*L) := mul_le_mul_of_nonneg_right hx1 (mul_nonneg hp (le_of_lt hL))
      _ ≤ _ := by simpa using hLpc
  apply le_min
  · apply (le_div_iff₀ hq).mpr
    have he : (L/q'*(x*p))*q'=x*p*L := by field_simp <;> ring
    rw [he]
    exact hLxp
  · calc
      _ ≤ 1*(x*p) := mul_le_mul_of_nonneg_right hrat hxp
      _ = _ := one_mul _

/-- Matching diagonal overlap of perturbed AB with the forced unperturbed
    reference exactly equals a finite capped-product table. -/
theorem perturbed_reference_overlap (A B : ZMod q → ZMod q → ZMod q → ℝ)
    (ha : ∀ b h a,0≤A b h a) (hb : ∀ h j b,0≤B h j b) :
    jointSum q (fun a j b h=>min (referenceJoint q a j b h) (perturbedAB q A B a j b h)) =
      (∑ a : ZMod q,∑ j : ZMod q,∑ b : ZMod q,min (1/(q:ℝ)) (A b b a*B b j b))/(q:ℝ)^2 := by
  have hq : (0:ℝ)<q := by exact_mod_cast (Nat.pos_of_ne_zero (NeZero.ne q))
  have hm : ∀ a j b : ZMod q,
      (∑ h : ZMod q,min (referenceJoint q a j b h) (perturbedAB q A B a j b h))
        = min (1/(q:ℝ)) (A b b a*B b j b)/(q:ℝ)^2 := by
    intro a j b
    classical
    rw [Finset.sum_eq_single b]
    · simp only [referenceJoint,perturbedAB,eq_self,if_pos]
      have he : (1/(q:ℝ)^3)=(1/(q:ℝ))/(q:ℝ)^2 := by field_simp
      rw [he]
      by_cases hh : 1/(q:ℝ) ≤ A b b a*B b j b
      · rw [min_eq_left hh, min_eq_left ((div_le_div_iff_of_pos_right (sq_pos_of_pos hq)).mpr hh)]
      · have hh' := le_of_lt (lt_of_not_ge hh)
        rw [min_eq_right hh', min_eq_right ((div_le_div_iff_of_pos_right (sq_pos_of_pos hq)).mpr hh')]
    · intro i hi hne
      simp only [referenceJoint,if_neg hne,zero_div,perturbedAB]
      exact min_eq_left (div_nonneg (mul_nonneg (ha b i a) (hb i j b)) (sq_nonneg _))
    · simp
  unfold jointSum
  simp_rw [hm]
  simp only [div_eq_mul_inv,← Finset.sum_mul]

/-- A lower bound (L/q)^2 on probability overlap, stronger than the
    coupling estimate 1−2(1−L/q) in the reviewed manuscript. -/
theorem perturbedAB_distance_bound (A B : ZMod q → ZMod q → ZMod q → ℝ)
    (L e : ℝ) (hL : 0<L) (hLq : L≤q) (he : 0≤e)
    (ha : ∀ b h a,0≤A b h a) (hb : ∀ h j b,0≤B h j b)
    (hA : ∀ b a,(∑ h : ZMod q,A b h a)=1)
    (hB : ∀ h b,(∑ j : ZMod q,B h j b)=1)
    (hdiag : ∀ b,(∑ a : ZMod q,A b b a)=L)
    (hfinal : ∀ h j,(∑ b : ZMod q,(if h=b then L else e)*B h j b)=1) :
    jointTV q (referenceJoint q) (perturbedAB q A B)≤1-(L/(q:ℝ))^2 := by
  have hq : (0:ℝ)<q := by exact_mod_cast (Nat.pos_of_ne_zero (NeZero.ne q))
  have hcap := dominant_probability_cap q B L e hL he hb hfinal
  have hA1 : ∀ b a,A b b a≤1 := by
    intro b a
    have h := Finset.single_le_sum (f:=fun h : ZMod q=>A b h a)
        (fun i _=>ha b i a) (Finset.mem_univ b)
    rw [hA] at h
    exact h
  have hsum : (∑ a : ZMod q,∑ j : ZMod q,∑ b : ZMod q,
      ((L/(q:ℝ))*(A b b a*B b j b))) ≤
      ∑ a : ZMod q,∑ j : ZMod q,∑ b : ZMod q,min (1/(q:ℝ)) (A b b a*B b j b) := by
    apply Finset.sum_le_sum
    intro a _
    apply Finset.sum_le_sum
    intro j _
    apply Finset.sum_le_sum
    intro b _
    exact product_overlap_lower _ L _ _ hq hL hLq (ha b b a) (hA1 b a) (hb b j b) (hcap b j)
  have hsum_eq : (∑ a : ZMod q,∑ j : ZMod q,∑ b : ZMod q,
      ((L/(q:ℝ))*(A b b a*B b j b)))=L^2 := by
    rw [Finset.sum_comm]
    have h : ∀ j : ZMod q,
        (∑ a : ZMod q,∑ b : ZMod q,(L/(q:ℝ))*(A b b a*B b j b))=
        ∑ b : ZMod q,(L/(q:ℝ))*(L*B b j b) := by
      intro j
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro b _
      simp only [← Finset.mul_sum,← Finset.sum_mul,hdiag]
    simp_rw [h]
    rw [Finset.sum_comm]
    have h2 : ∀ b : ZMod q,(∑ j : ZMod q,(L/(q:ℝ))*(L*B b j b))=(L/(q:ℝ))*L := by
      intro b
      simp only [← Finset.mul_sum,hB,mul_one]
    simp_rw [h2]
    simp only [sum_const,Finset.card_univ,ZMod.card,nsmul_eq_mul]
    field_simp
    <;> ring
  rw [hsum_eq] at hsum
  have hbound : (L/(q:ℝ))^2 ≤
      (∑ a : ZMod q,∑ j : ZMod q,∑ b : ZMod q,min (1/(q:ℝ)) (A b b a*B b j b))/(q:ℝ)^2 := by
    rw [div_pow]
    exact (div_le_div_iff_of_pos_right (sq_pos_of_pos hq)).mpr hsum
  rw [jointTV_overlap q _ _ (referenceJoint_mass q) (perturbedAB_mass q A B hA hB),
    perturbed_reference_overlap q A B ha hb]
  linarith


/-- Full-rank perturbation's all-dimensional finite joint-law bound.
    Input assumptions are exactly the observed first and second Born
    marginals together with nonnegative local stochastic kernels. -/
theorem perturbed_order_gap (hq : 2≤q) (e : ℝ) (he0 : 0≤e) (he1 : e<1)
    (A B X R : ZMod q → ZMod q → ZMod q → ℝ)
    (ha : ∀ b h a,0≤A b h a) (hb : ∀ h j b,0≤B h j b)
    (hA : ∀ b a,(∑ h : ZMod q,A b h a)=1)
    (hB : ∀ h b,(∑ j : ZMod q,B h j b)=1)
    (hdiag : ∀ b,(∑ a : ZMod q,A b b a)=(q:ℝ)-((q:ℝ)-1)*e)
    (hfinal : ∀ h j,(∑ b : ZMod q,
      (if h=b then (q:ℝ)-((q:ℝ)-1)*e else e)*B h j b)=1)
    (hx : ∀ a j b,0≤X a j b) (hr : ∀ j b a,0≤R j b a)
    (hsx : ∀ a j,(∑ b : ZMod q,X a j b)=1)
    (hsr : ∀ j a,(∑ b : ZMod q,R j b a)=1) :
    let D := 1-((Nat.sqrt q:ℝ)/(q:ℝ)+(1-(Nat.sqrt q:ℝ)/Real.sqrt (q:ℝ))^2)
    let d := e*((q:ℝ)-1)/(q:ℝ)
    D-(2*d-d^2)≤jointTV q (perturbedAB q A B) (reverseJoint q X R) ∧
    D-2*d≤jointTV q (perturbedAB q A B) (reverseJoint q X R) := by
  dsimp only
  have hp : (0:ℝ)<q := by exact_mod_cast (show 0<q by omega)
  have hq1 : (1:ℝ)<q := by exact_mod_cast (show 1<q by omega)
  let L := (q:ℝ)-((q:ℝ)-1)*e
  have hL : 0<L := by
    change 0<(q:ℝ)-((q:ℝ)-1)*e
    have h := mul_pos (sub_pos.mpr he1) hp
    nlinarith
  have hLq : L≤q := by
    change (q:ℝ)-((q:ℝ)-1)*e≤q
    nlinarith [mul_nonneg (sub_nonneg.mpr (le_of_lt hq1)) he0]
  have h1 := perturbedAB_distance_bound q A B L e hL hLq he0 ha hb hA hB hdiag hfinal
  have h2 := (exact_joint_TV q hq).1 X R hx hr hsx hsr
  have ht := jointTV_triangle q (referenceJoint q) (perturbedAB q A B) (reverseJoint q X R)
  have heq : L/(q:ℝ)=1-e*((q:ℝ)-1)/(q:ℝ) := by
    unfold L
    field_simp
    <;> ring
  rw [heq] at h1
  constructor
  · nlinarith
  · nlinarith [sq_nonneg (e*((q:ℝ)-1)/(q:ℝ))]

#print axioms perturbed_order_gap
#print axioms perturbedAB_mass
#print axioms jointTV_triangle
#print axioms jointTV_symm
#print axioms dominant_probability_cap
#print axioms product_overlap_lower
#print axioms perturbed_reference_overlap
#print axioms perturbedAB_distance_bound
end AaronsonCap
