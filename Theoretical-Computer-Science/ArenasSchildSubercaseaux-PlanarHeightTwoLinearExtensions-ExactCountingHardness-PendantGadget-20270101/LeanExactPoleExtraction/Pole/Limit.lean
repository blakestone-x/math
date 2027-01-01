import Pole.AllPrefix
import Mathlib.Analysis.SpecialFunctions.Pow.Real
namespace Pole
noncomputable section
open Classical Finset Filter Topology
variable {U : Type*} [Fintype U] {n h : ℕ}
def t0 : ℝ := -1/3
def den (S : Fin n→Finset U) (σ : Equiv.Perm (Fin n)) (J : Finset U) (k : ℕ) (t : ℝ) : ℝ :=
  k+t*c S σ J k+d S σ J k
omit [Fintype U] in theorem den_zero_iff (S : Fin n→Finset U) (σ : Equiv.Perm (Fin n)) (J : Finset U) (k : ℕ) :
    den S σ J k t0=0 ↔ vanish S σ J k := by
  have he : den S σ J k t0=(((k:ℚ)-c S σ J k/3+d S σ J k:ℚ):ℝ) := by
    unfold den t0
    push_cast
    ring
  rw [he,Rat.cast_eq_zero]
  rfl
omit [Fintype U] in theorem den_factor (S : Fin n→Finset U) (hS : ∀ i,(S i).card=3)
    (σ : Equiv.Perm (Fin n)) (J : Finset U) {k : ℕ} (hv : vanish S σ J k) (t : ℝ) :
    den S σ J k t=(k:ℝ)*(1+3*t) := by
  obtain ⟨hc,hd⟩ := (vanish_iff S hS σ J k).mp hv
  unfold den
  rw [hc,hd]
  push_cast
  ring

def term (S : Fin n→Finset U) (σ : Equiv.Perm (Fin n)) (J : Finset U) (t : ℝ) : ℝ :=
  (-1/t)^J.card * ∏ k ∈ Finset.Icc 1 n,(den S σ J k t)⁻¹

def regularFactor (S : Fin n→Finset U) (σ : Equiv.Perm (Fin n)) (J : Finset U) (k : ℕ) (t : ℝ) : ℝ :=
  if vanish S σ J k then (k:ℝ)⁻¹ else (den S σ J k t)⁻¹

def regularTerm (S : Fin n→Finset U) (σ : Equiv.Perm (Fin n)) (J : Finset U) (h : ℕ) (t : ℝ) : ℝ :=
  (1+3*t)^(h-(vanIndices S σ J).card) * ((-1/t)^J.card * ∏ k ∈ Finset.Icc 1 n,regularFactor S σ J k t)
omit [Fintype U] in theorem regularFactor_cont (S : Fin n→Finset U) (σ : Equiv.Perm (Fin n)) (J : Finset U) (k : ℕ) :
    ContinuousAt (regularFactor S σ J k) t0 := by
  unfold regularFactor
  split_ifs with hv
  · exact continuousAt_const
  · apply ContinuousAt.inv₀
    · exact (continuous_const.add (continuous_id.mul continuous_const) |>.add continuous_const).continuousAt
    · exact fun he=>hv ((den_zero_iff S σ J k).mp he)
omit [Fintype U] in theorem regularTerm_cont (S : Fin n→Finset U) (σ : Equiv.Perm (Fin n)) (J : Finset U) (h : ℕ) :
    ContinuousAt (regularTerm S σ J h) t0 := by
  unfold regularTerm
  apply ContinuousAt.mul
  · exact ((continuous_const.add (continuous_const.mul continuous_id)).pow _).continuousAt
  · apply ContinuousAt.mul
    · apply ContinuousAt.pow
      exact continuousAt_const.div continuousAt_id (by norm_num [t0])
    · generalize (Finset.Icc 1 n)=A
      induction A using Finset.induction_on with
      | empty=>simpa using (continuousAt_const : ContinuousAt (fun _ : ℝ=>(1:ℝ)) t0)
      | insert k A hk ih=>
        simp_rw [Finset.prod_insert hk]
        exact (regularFactor_cont S σ J k).mul ih
/- At every nonsingular external point the cancelled expression is identical. -/
omit [Fintype U] in theorem scaled_eq_regular (S : Fin n→Finset U) (hS : ∀ i,(S i).card=3)
    (σ : Equiv.Perm (Fin n)) (J : Finset U) (h : ℕ) (hh : (vanIndices S σ J).card≤h)
    (t : ℝ) (ht : 1+3*t≠0) : (1+3*t)^h*term S σ J t=regularTerm S σ J h t := by
  let V := vanIndices S σ J
  have hprod : (∏ k ∈ Finset.Icc 1 n,(den S σ J k t)⁻¹) =
      (∏ k ∈ Finset.Icc 1 n,regularFactor S σ J k t) * ((1+3*t)⁻¹)^(V.card) := by
    have he : ∀ k∈Finset.Icc 1 n,(den S σ J k t)⁻¹=regularFactor S σ J k t *
        (if vanish S σ J k then (1+3*t)⁻¹ else 1) := by
      intro k hk
      unfold regularFactor
      split_ifs with hv
      · rw [den_factor S hS σ J hv,mul_inv]
      · simp
    rw [Finset.prod_congr rfl he,Finset.prod_mul_distrib,Finset.prod_ite,Finset.prod_const,Finset.prod_const_one,mul_one]
    rfl
  rw [term,regularTerm,hprod]
  change (1+3*t)^h * ((-1/t)^J.card * (_ * ((1+3*t)⁻¹)^V.card)) =
    (1+3*t)^(h-V.card) * ((-1/t)^J.card * _)
  rw [inv_pow]
  have hpow : (1+3*t)^h=(1+3*t)^(h-V.card)*(1+3*t)^V.card := by rw [←pow_add,Nat.sub_add_cancel hh]
  rw [hpow]
  field_simp
end
end Pole

#print axioms Pole.t0
#print axioms Pole.den
#print axioms Pole.den_zero_iff
#print axioms Pole.den_factor
#print axioms Pole.term
#print axioms Pole.regularFactor
#print axioms Pole.regularTerm
#print axioms Pole.regularFactor_cont
#print axioms Pole.regularTerm_cont
#print axioms Pole.scaled_eq_regular
