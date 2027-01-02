import FWUniversal
import Mathlib.Data.Real.Sqrt
import Mathlib.Data.Finset.Max

noncomputable section
open scoped Matrix


noncomputable section
namespace FactorWidthSaturation

def discriminant (a b c : ℝ) := Real.sqrt ((a-b)^2+4*c^2)
def radius (a b c : ℝ) := (|a+b|+discriminant a b c)/2

theorem discriminant_sq (a b c : ℝ) :
    (discriminant a b c)^2=(a-b)^2+4*c^2 :=
  Real.sq_sqrt (by positivity)

theorem discriminant_nonneg (a b c : ℝ) : 0≤discriminant a b c := Real.sqrt_nonneg _

theorem abs_diff_le_disc (a b c : ℝ) : |a-b|≤discriminant a b c := by
  have h1 := discriminant_sq a b c
  have h2 := discriminant_nonneg a b c
  have h3 := sq_abs (a-b)
  nlinarith [abs_nonneg (a-b),sq_nonneg c]

theorem radius_nonneg (a b c : ℝ) : 0≤radius a b c := by
  unfold radius
  exact div_nonneg (add_nonneg (abs_nonneg _) (discriminant_nonneg _ _ _)) (by norm_num)

theorem radius_pos_of_nonzero (a b c : ℝ) (h : a≠0 ∨ b≠0 ∨ c≠0) : 0<radius a b c := by
  by_contra! hh
  have h1 := discriminant_nonneg a b c
  have h2 := abs_nonneg (a+b)
  have h3 : discriminant a b c=0 := by unfold radius at hh; linarith
  have h4 : |a+b|=0 := by unfold radius at hh; linarith
  have h5 := discriminant_sq a b c
  rw [h3] at h5
  have h6 : a+b=0 := abs_eq_zero.mp h4
  have h7 : a-b=0 := by nlinarith [sq_nonneg (a-b),sq_nonneg c]
  have h8 : c=0 := by nlinarith [sq_nonneg (a-b),sq_nonneg c]
  have ha : a=0 := by linarith
  have hb : b=0 := by linarith
  tauto

theorem scaled_block_psd (a b c R s : ℝ) (hR : 0<R) (hs : s=1 ∨ s= -1)
    (hr : radius a b c≤R) :
    0≤(R+s*a)/R ∧ 0≤(R+s*b)/R ∧
      0≤((R+s*a)/R)*((R+s*b)/R)-(s*c/R)^2 := by
  have hd := abs_diff_le_disc a b c
  have hdn := discriminant_nonneg a b c
  have hds := discriminant_sq a b c
  have ht : discriminant a b c≤2*R+s*(a+b) := by
    unfold radius at hr
    rcases hs with rfl|rfl <;> nlinarith [abs_le.mp (le_refl |a+b|)]
  have ha : 0≤R+s*a := by
    rcases hs with rfl|rfl <;> nlinarith [le_abs_self (a-b),neg_le_abs (a-b)]
  have hb : 0≤R+s*b := by
    rcases hs with rfl|rfl <;> nlinarith [le_abs_self (a-b),neg_le_abs (a-b)]
  have hs2 : s^2=1 := by rcases hs with rfl|rfl <;> norm_num
  have hsq : (discriminant a b c)^2≤(2*R+s*(a+b))^2 :=
    pow_le_pow_left₀ hdn ht 2
  have hdet : 0≤(R+s*a)*(R+s*b)-(s*c)^2 := by
    have he : 4*((R+s*a)*(R+s*b)-(s*c)^2) =
        (2*R+s*(a+b))^2 - ((a-b)^2+4*c^2) := by
      rcases hs with rfl|rfl <;> ring
    linarith
  refine ⟨div_nonneg ha hR.le,div_nonneg hb hR.le,?_⟩
  rw [div_mul_div_comm,div_pow,← pow_two,← sub_div]
  exact div_nonneg hdet (sq_nonneg R)

theorem scaled_block_singular (a b c R s : ℝ) (_hR : 0<R) (hs : s=1 ∨ s= -1)
    (htrace : s*(a+b)= -|a+b|) (hr : radius a b c=R) :
    ((R+s*a)/R)*((R+s*b)/R)-(s*c/R)^2=0 := by
  have hds := discriminant_sq a b c
  have hh : 2*R+s*(a+b)=discriminant a b c := by unfold radius at hr; linarith
  have he : 4*((R+s*a)*(R+s*b)-(s*c)^2) =
      (2*R+s*(a+b))^2 - ((a-b)^2+4*c^2) := by
    rcases hs with rfl|rfl <;> ring
  rw [hh,hds,sub_self] at he
  have hd : (R+s*a)*(R+s*b)-(s*c)^2=0 := by linarith
  rw [div_mul_div_comm,div_pow,← pow_two,← sub_div,hd,zero_div]

def upperFactor (a b c : ℝ) : Fin 2→Fin 2→ℝ :=
  if 0<a then ![![Real.sqrt a,c/Real.sqrt a],![0,Real.sqrt (b-c^2/a)]]
  else ![![0,Real.sqrt b],![0,0]]

theorem upperFactor_gram (a b c : ℝ) (ha : 0≤a) (hb : 0≤b) (hd : 0≤a*b-c^2) :
    (∑ l : Fin 2, upperFactor a b c l 0 ^2)=a ∧
    (∑ l : Fin 2, upperFactor a b c l 1 ^2)=b ∧
    (∑ l : Fin 2,upperFactor a b c l 0*upperFactor a b c l 1)=c := by
  by_cases h : 0<a
  · have hs : Real.sqrt a≠0 := Real.sqrt_ne_zero'.mpr h
    have hsq := Real.sq_sqrt ha
    have hrem : 0≤b-c^2/a := by
      rw [sub_nonneg,div_le_iff₀ h]
      nlinarith
    simp [upperFactor,h,Fin.sum_univ_two,Real.sq_sqrt ha,Real.sq_sqrt hrem]
    constructor
    · field_simp
      nlinarith [Real.sq_sqrt ha]
    · field_simp
  · have hz : a=0 := by linarith
    have hc : c=0 := by rw [hz] at hd; nlinarith [sq_nonneg c]
    simp [upperFactor,hz,hc,Fin.sum_univ_two,Real.sq_sqrt hb]

theorem upperFactor_singular (a b c : ℝ) (_ha : 0≤a) (_hb : 0≤b) (hd : a*b-c^2=0) :
    upperFactor a b c 1=0 := by
  funext i
  fin_cases i
  · by_cases h : 0<a <;> simp [upperFactor,h]
  · by_cases h : 0<a
    · have hh : b-c^2/a=0 := by field_simp; nlinarith
      simp [upperFactor,h,hh]
    · simp [upperFactor,h]

end FactorWidthSaturation

#print axioms FactorWidthSaturation.discriminant
#print axioms FactorWidthSaturation.radius
#print axioms FactorWidthSaturation.discriminant_sq
#print axioms FactorWidthSaturation.discriminant_nonneg
#print axioms FactorWidthSaturation.abs_diff_le_disc
#print axioms FactorWidthSaturation.radius_nonneg
#print axioms FactorWidthSaturation.radius_pos_of_nonzero
#print axioms FactorWidthSaturation.scaled_block_psd
#print axioms FactorWidthSaturation.scaled_block_singular
#print axioms FactorWidthSaturation.upperFactor
#print axioms FactorWidthSaturation.upperFactor_gram
#print axioms FactorWidthSaturation.upperFactor_singular
