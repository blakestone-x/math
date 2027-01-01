import GlobalBinary
import Primitive
import Scale
noncomputable section
namespace Orthoscheme
theorem square_three_impossible {a d : ℕ} (ha : 0<a) (hd : 0<d) : d^2≠3*a^2 := by
  intro he
  haveI : Fact (Nat.Prime 3) := ⟨by norm_num⟩
  have H := congrArg (padicValNat 3) he
  rw [padicValNat.pow _ hd.ne',padicValNat.mul (by norm_num) (pow_ne_zero _ ha.ne'),
    padicValNat_self,padicValNat.pow _ ha.ne'] at H
  omega
def OneRationalAngleRigidity : Prop :=
  ∀ a b c : ℝ, 0<a → 0<b → 0<c →
    dehnTensor a c (Real.sqrt (a^2+b^2+c^2)) (Real.arctan (c/b)) (Real.arctan (a/b))
      (Real.arctan (b*Real.sqrt (a^2+b^2+c^2)/(a*c)))=0 →
    (rationalPi (Real.arctan (c/b)) ∨ rationalPi (Real.arctan (a/b)) ∨
      rationalPi (Real.arctan (b*Real.sqrt (a^2+b^2+c^2)/(a*c)))) →
    a=b ∧ b=c
theorem primitive_integer_slice_rational_acute {a c d : ℕ}
    (ha : 0<a) (hc : 0<c) (hd : a^2+c^2<d^2)
    (hangle : integerSliceAngleCondition a c d)
    (hplaces : AllNormalizedPlaces) (hprim : Nat.gcd (Nat.gcd a d) c=1) :
    let B:=Real.sqrt ((d:ℝ)^2-(a:ℝ)^2-(c:ℝ)^2)
    rationalPi (Real.arctan ((c:ℝ)/B)) ∨ rationalPi (Real.arctan ((a:ℝ)/B)) := by
  rcases at_most_one_odd_shared_gcd ha hc hd hangle hplaces hprim with hcommon|hcommon
  · left
    have H := primitive_integer_zero_forces_rational_angle_or_impossible hc ha (by simpa [add_comm] using hd)
      (integer_slice_swap hangle) hplaces (primitivity_swap hprim) hcommon
    simpa only [sub_right_comm] using H
  · right
    exact primitive_integer_zero_forces_rational_angle_or_impossible ha hc hd hangle hplaces hprim hcommon
theorem integer_slice_no_solution_from_one_angle
    (hplaces : AllNormalizedPlaces) (hOne : OneRationalAngleRigidity)
    {a c d : ℕ} (ha : 0<a) (hc : 0<c) (hd : a^2+c^2<d^2) :
    ¬integerSliceAngleCondition a c d := by
  intro hangle
  obtain ⟨A,C,D,hA,hC,hD,hprim,hangle'⟩ := primitive_integer_slice_reduction ha hc hd hangle
  have hrat := primitive_integer_slice_rational_acute hA hC hD hangle' hplaces hprim
  let B:=Real.sqrt ((D:ℝ)^2-(A:ℝ)^2-(C:ℝ)^2)
  have hD' : (A:ℝ)^2+(C:ℝ)^2<(D:ℝ)^2 := by exact_mod_cast hD
  have hB : 0<B := Real.sqrt_pos.mpr (by linarith)
  have hB2 : B^2=(D:ℝ)^2-(A:ℝ)^2-(C:ℝ)^2 := Real.sq_sqrt (by linarith)
  have hD0 : (0:ℝ)<D := by
    have H : (0:ℝ)≤D := by positivity
    nlinarith
  have hds : Real.sqrt ((A:ℝ)^2+B^2+(C:ℝ)^2)=(D:ℝ) := by
    rw [hB2,show (A:ℝ)^2+((D:ℝ)^2-(A:ℝ)^2-(C:ℝ)^2)+(C:ℝ)^2=(D:ℝ)^2 by ring,Real.sqrt_sq hD0.le]
  have hdehn := (integer_dehn_iff hA (c:=C) (d:=D)
    (A:=Real.arctan ((C:ℝ)/B)) (C:=Real.arctan ((A:ℝ)/B)) (D:=Real.arctan (B*D/((A:ℝ)*C)))).mpr hangle'
  have hey : dehnTensor (A:ℝ) (C:ℝ) (Real.sqrt ((A:ℝ)^2+B^2+(C:ℝ)^2))
    (Real.arctan ((C:ℝ)/B)) (Real.arctan ((A:ℝ)/B))
    (Real.arctan (B*Real.sqrt ((A:ℝ)^2+B^2+(C:ℝ)^2)/((A:ℝ)*C)))=0 := by rw [hds]; exact hdehn
  have H := hOne (A:ℝ) B (C:ℝ) (by exact_mod_cast hA) hB (by exact_mod_cast hC) hey
    (hrat.elim Or.inl (fun h => Or.inr (Or.inl h)))
  obtain ⟨hAB,hBC⟩ := H
  have he : (D:ℝ)^2=3*(A:ℝ)^2 := by nlinarith [hB2,congrArg (fun x : ℝ => x^2) hAB,congrArg (fun x : ℝ => x^2) hBC]
  exact square_three_impossible hA (by exact_mod_cast hD0) (by exact_mod_cast he)

theorem classification_from_one_angle_and_places
    (hplaces : AllNormalizedPlaces) (hOne : OneRationalAngleRigidity)
    {a b c : ℝ} (ha : 0<a) (hb : 0<b) (hc : 0<c)
    (hz : dehnTensor a c (Real.sqrt (a^2+b^2+c^2))
      (Real.arctan (c/b)) (Real.arctan (a/b))
      (Real.arctan (b*Real.sqrt (a^2+b^2+c^2)/(a*c)))=0) : a=b ∧ b=c := by
  by_cases hrat : rationalPi (Real.arctan (c/b)) ∨ rationalPi (Real.arctan (a/b)) ∨
      rationalPi (Real.arctan (b*Real.sqrt (a^2+b^2+c^2)/(a*c)))
  · exact hOne a b c ha hb hc hz hrat
  · push Not at hrat
    have hcomp := dehn_all_irrational_commensurable ha hb hc hz hrat.1 hrat.2.1 hrat.2.2
    obtain ⟨A,C,D,hA,hC,hD,hangle⟩ := rank_one_integer_reduction ha hb hc hcomp hz
    exact False.elim (integer_slice_no_solution_from_one_angle hplaces hOne hA hC hangle.1 hangle.2)
end Orthoscheme
#print axioms Orthoscheme.square_three_impossible
#print axioms Orthoscheme.OneRationalAngleRigidity
#print axioms Orthoscheme.primitive_integer_slice_rational_acute
#print axioms Orthoscheme.integer_slice_no_solution_from_one_angle
#print axioms Orthoscheme.classification_from_one_angle_and_places
