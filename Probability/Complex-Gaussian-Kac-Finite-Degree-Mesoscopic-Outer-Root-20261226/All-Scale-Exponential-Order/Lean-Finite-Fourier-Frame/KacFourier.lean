import Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar
import Mathlib.Analysis.Fourier.FiniteAbelian.Orthogonality
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic
open Finset ZMod AddChar
set_option linter.unusedVariables false
open scoped ComplexConjugate
namespace KacFourier
noncomputable section
variable {m : ℕ} [NeZero m]

def dftPlus (b : ZMod m → ℂ) (j : ZMod m) : ℂ := ∑ r, b r * stdAddChar (r*j)

theorem char_orthogonality (r s : ZMod m) :
    ∑ j, stdAddChar (r*j)*conj (stdAddChar (s*j)) = if r=s then (m:ℂ) else 0 := by
  simp_rw [←AddChar.inv_apply_eq_conj,←AddChar.map_neg_eq_inv,←AddChar.map_add_eq_mul,←sub_eq_add_neg,←sub_mul]
  split_ifs with h
  · simp [h,ZMod.card]
  · exact AddChar.sum_eq_zero_of_ne_one (ZMod.isPrimitive_stdAddChar m (sub_ne_zero.mpr h))

theorem dft_parseval (b : ZMod m → ℂ) :
    ∑ j, ‖dftPlus b j‖^2 = (m:ℝ)*(∑ r,‖b r‖^2) := by
  have H : (∑ j, dftPlus b j * conj (dftPlus b j)) = (m:ℂ)*(∑ r,b r*conj (b r)) := by
   calc
    _ = ∑ j : ZMod m, ∑ r : ZMod m, ∑ s : ZMod m,
      (b r*conj (b s))*(stdAddChar (r*j)*conj (stdAddChar (s*j))) := by
        unfold dftPlus
        simp_rw [map_sum,map_mul,sum_mul,mul_sum]
        apply sum_congr rfl
        intro j hj
        apply sum_congr rfl
        intro r hr
        apply sum_congr rfl
        intro s hs
        ring
    _ = ∑ r : ZMod m, ∑ s : ZMod m,
      (b r*conj (b s))*∑ j : ZMod m, stdAddChar (r*j)*conj (stdAddChar (s*j)) := by
        rw [sum_comm]
        apply sum_congr rfl
        intro r hr
        rw [sum_comm]
        simp_rw [mul_sum]
    _ = _ := by
        simp_rw [char_orthogonality]
        simp [←mul_sum,mul_comm]
  simp_rw [Complex.mul_conj,Complex.normSq_eq_norm_sq] at H
  exact_mod_cast H

def fiber (m : ℕ) [NeZero m] (A : Finset ℕ) (r : ZMod m) := A.filter (fun k : ℕ => (k:ZMod m)=r)
def sample (m : ℕ) [NeZero m] (A : Finset ℕ) (b : ℕ → ℂ) (j : ZMod m) : ℂ :=
  ∑ k ∈ A,b k*stdAddChar ((k:ZMod m)*j)

theorem sample_fiber (A : Finset ℕ) (b : ℕ → ℂ) (j : ZMod m) :
    sample m A b j = dftPlus (fun r => ∑ k ∈ fiber m A r,b k) j := by
  unfold sample dftPlus
  symm
  simp_rw [sum_mul]
  calc
    _ = ∑ r : ZMod m, ∑ k ∈ fiber m A r, b k*stdAddChar ((k:ZMod m)*j) := by
      apply sum_congr rfl
      intro r hr
      apply sum_congr rfl
      intro k hk
      rw [(mem_filter.mp hk).2]
    _ = _ := sum_fiberwise_of_maps_to (g:=fun k : ℕ => (k:ZMod m)) (fun k hk => mem_univ (k:ZMod m)) _

theorem alias_parseval (A : Finset ℕ) (b : ℕ → ℂ) :
    ∑ j : ZMod m, ‖sample m A b j‖^2 =
    (m:ℝ)*∑ r : ZMod m, ‖∑ k ∈ fiber m A r,b k‖^2 := by
  simp_rw [sample_fiber,dft_parseval]

theorem sum_complex_cauchy (A : Finset ℕ) (a b : ℕ → ℂ) :
    ‖∑ k ∈ A,a k*b k‖^2 ≤ (∑ k ∈ A,‖a k‖^2)*(∑ k ∈ A,‖b k‖^2) := by
  have h := norm_sum_le A (fun k => a k*b k)
  simp_rw [norm_mul] at h
  have h0 : 0≤∑ k ∈ A,‖a k‖*‖b k‖ := sum_nonneg fun _ _ => mul_nonneg (norm_nonneg _) (norm_nonneg _)
  calc
    _ ≤ (∑ k ∈ A,‖a k‖*‖b k‖)^2 := by nlinarith [norm_nonneg (∑ k ∈ A,a k*b k)]
    _ ≤ _ := sum_mul_sq_le_sq_mul_sq A _ _

theorem fiber_geom_bound (n : ℕ) (q : ℝ) (hq : 0≤q) (hq1 : q<1) (r : ZMod m) :
    ∑ k ∈ fiber m (range n) r, q^k ≤ 1/(1-q^m) := by
  let S := fiber m (range n) r
  have hm : m≠0 := NeZero.ne m
  have hqM : q^m<1 := pow_lt_one₀ hq hq1 hm
  have hinj : Set.InjOn (fun k : ℕ => k/m) ↑S := by
    intro i hi j hj h
    have h1 : (i:ZMod m)=r := (mem_filter.mp hi).2
    have h2 : (j:ZMod m)=r := (mem_filter.mp hj).2
    have hmod : i%m=j%m := by
      have H := congrArg ZMod.val (h1.trans h2.symm)
      simpa [ZMod.val_natCast] using H
    change i/m=j/m at h
    calc
      i = i%m+m*(i/m) := (Nat.mod_add_div i m).symm
      _ = j%m+m*(j/m) := by rw [hmod,h]
      _ = j := Nat.mod_add_div j m
  have hsub : S.image (fun k : ℕ => k/m) ⊆ range n := by
    intro x hx
    obtain ⟨k,hk,rfl⟩ := mem_image.mp hx
    have hkn := mem_range.mp (mem_filter.mp hk).1
    exact mem_range.mpr ((Nat.div_le_self k m).trans_lt hkn)
  have hpow (k : ℕ) : q^k≤(q^m)^(k/m) := by
    rw [←pow_mul]
    have H : q^k=q^(k%m)*q^(m*(k/m)) := by rw [←pow_add,Nat.mod_add_div]
    rw [H]
    exact mul_le_of_le_one_left (pow_nonneg hq _) (pow_le_one₀ hq hq1.le)
  have hsum : ∑ k ∈ S,q^k ≤ ∑ k ∈ S,(q^m)^(k/m) :=
    sum_le_sum (fun k _ => hpow k)
  calc
    _ ≤ _ := hsum
    _ = ∑ k ∈ S.image (fun k : ℕ => k/m),(q^m)^k := (sum_image hinj).symm
    _ ≤ ∑ k ∈ range n,(q^m)^k := sum_le_sum_of_subset_of_nonneg hsub (fun k _ _ => pow_nonneg (pow_nonneg hq _) _)
    _ ≤ _ := by
      rw [geom_sum_eq hqM.ne]
      have hden : 0<1-q^m := sub_pos.mpr hqM
      rw [show (q^m)^n-1 = -(1-(q^m)^n) by ring,
        show q^m-1 = -(1-q^m) by ring, neg_div_neg_eq]
      exact div_le_div_of_nonneg_right (by linarith [pow_nonneg (pow_nonneg hq m) n]) hden.le

theorem weighted_frame (n : ℕ) (a b : ℕ → ℂ) (q : ℝ) (hq : 0≤q) (hq1 : q<1)
    (hd : ∀ k<n,‖b k‖^2≤q^k) :
    ∑ j : ZMod m, ‖sample m (range n) (fun k => a k*b k) j‖^2 ≤
    (m:ℝ)/(1-q^m)*(∑ k ∈ range n,‖a k‖^2) := by
  rw [alias_parseval]
  let C := 1/(1-q^m)
  have hC : 0≤C := div_nonneg zero_le_one (sub_nonneg.mpr (pow_le_one₀ hq hq1.le))
  have hF (r : ZMod m) : ∑ k ∈ fiber m (range n) r,‖b k‖^2≤C := by
    calc
      _ ≤ ∑ k ∈ fiber m (range n) r,q^k :=
        sum_le_sum (fun k hk => hd k (mem_range.mp (mem_filter.mp hk).1))
      _ ≤ _ := fiber_geom_bound n q hq hq1 r
  have hB (r : ZMod m) :
      ‖∑ k ∈ fiber m (range n) r,a k*b k‖^2 ≤ C*∑ k ∈ fiber m (range n) r,‖a k‖^2 := by
    calc
      _ ≤ (∑ k ∈ fiber m (range n) r,‖a k‖^2)*(∑ k ∈ fiber m (range n) r,‖b k‖^2) := sum_complex_cauchy _ a b
      _ ≤ _ := by rw [mul_comm C]; exact mul_le_mul_of_nonneg_left (hF r) (sum_nonneg fun _ _ => sq_nonneg _)
  have H := sum_le_sum (fun r (_ : r∈(univ:Finset (ZMod m))) => hB r)
  rw [←mul_sum] at H
  have E : ∑ r : ZMod m,∑ k ∈ fiber m (range n) r,‖a k‖^2 = ∑ k ∈ range n,‖a k‖^2 :=
    sum_fiberwise_of_maps_to (g:=fun k : ℕ => (k:ZMod m)) (fun k hk => mem_univ (k:ZMod m)) _
  rw [E] at H
  calc
    _ ≤ (m:ℝ)*(C*∑ k ∈ range n,‖a k‖^2) := mul_le_mul_of_nonneg_left H (Nat.cast_nonneg m)
    _ = _ := by dsimp [C]; ring

def radialWeight (s l : ℝ) (w : ℂ) (k : ℕ) : ℂ :=
  Complex.exp (-(k:ℂ)*((s+2*l:ℝ)-l*w))

def localDifference (s l : ℝ) (w : ℂ) (n : ℕ) (a : ℕ → ℂ) (j : ZMod m) : ℂ :=
  (Real.sqrt l:ℂ)*sample m (range n) (fun k => a k*radialWeight s l w k) j

theorem radial_weight_bound (s l : ℝ) (w : ℂ) (hs : 0≤s) (hl : 0<l)
    (hw : w.re≤1) (k : ℕ) :
    ‖radialWeight s l w k‖^2≤ (Real.exp (-2*(s+l)))^k := by
  unfold radialWeight
  rw [Complex.norm_exp, ←Real.exp_nat_mul, ←Real.exp_nat_mul]
  apply Real.exp_le_exp.mpr
  push_cast
  simp only [Complex.mul_re,Complex.neg_re,Complex.neg_im,Complex.natCast_re,Complex.natCast_im,
    Complex.sub_re,Complex.sub_im,Complex.ofReal_re,Complex.ofReal_im,zero_mul,sub_zero]
  norm_num
  have H := mul_nonneg (Nat.cast_nonneg k : (0:ℝ)≤k) (mul_nonneg hl.le (sub_nonneg.mpr hw))
  nlinarith

theorem local_frame (s l : ℝ) (w : ℂ) (hs : 0≤s) (hl : 0<l)
    (hw : w.re≤1) (hml0 : (1:ℝ)/2 ≤ (m:ℝ)*l) (hml1 : (m:ℝ)*l≤1)
    (n : ℕ) (a : ℕ → ℂ) :
    ∑ j:ZMod m, ‖localDifference s l w n a j‖^2 ≤
      (1/(1-Real.exp (-1)))*(∑ k ∈ range n,‖a k‖^2) := by
  let q := Real.exp (-2*(s+l))
  have hq : 0≤q := (Real.exp_pos _).le
  have hq1 : q<1 := by
    dsimp [q]
    rw [← Real.exp_zero]
    exact Real.exp_lt_exp.mpr (by linarith)
  have hF := weighted_frame (m:=m) n a (radialWeight s l w) q hq hq1
    (fun k _ => radial_weight_bound s l w hs hl hw k)
  have hqM : q^m≤Real.exp (-1) := by
    dsimp [q]
    rw [←Real.exp_nat_mul]
    apply Real.exp_le_exp.mpr
    have H := mul_nonneg (Nat.cast_nonneg m : (0:ℝ)≤m) hs
    nlinarith only [H,hml0]
  have hden : 0<1-Real.exp (-1) := by
    exact sub_pos.mpr (by simpa using Real.exp_lt_exp.mpr (show (-1:ℝ)<0 by norm_num))
  have hden' : 0<1-q^m := lt_of_lt_of_le hden (sub_le_sub_left hqM 1)
  have hA : 0≤∑ k ∈ range n,‖a k‖^2 := sum_nonneg (fun _ _ => sq_nonneg _)
  simp_rw [localDifference,norm_mul,Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg (Real.sqrt_nonneg l),
    mul_pow,Real.sq_sqrt hl.le,←mul_sum]
  calc
    _ ≤ l*((m:ℝ)/(1-q^m)*(∑ k ∈ range n,‖a k‖^2)) := mul_le_mul_of_nonneg_left hF hl.le
    _ = ((m:ℝ)*l/(1-q^m))*(∑ k ∈ range n,‖a k‖^2) := by ring
    _ ≤ _ := by
      apply mul_le_mul_of_nonneg_right _ hA
      exact (div_le_div_of_nonneg_right hml1 hden'.le).trans
        (div_le_div_of_nonneg_left zero_le_one hden (sub_le_sub_left hqM 1))

theorem grid_character (k : ℕ) (j : ZMod m) :
    stdAddChar ((k:ZMod m)*j) =
      Complex.exp (2*(Real.pi:ℂ)*Complex.I*((k*j.val:ℕ):ℂ)/(m:ℂ)) := by
  have he : ((k*j.val:ℕ):ZMod m)=(k:ZMod m)*j := by push_cast; rw [ZMod.natCast_zmod_val]
  rw [←he]
  exact_mod_cast (ZMod.stdAddChar_coe (N:=m) ((k*j.val:ℕ):ℤ))

#print axioms grid_character
#print axioms local_frame
#print axioms radial_weight_bound
#print axioms weighted_frame
#print axioms fiber_geom_bound
#print axioms char_orthogonality
#print axioms alias_parseval
#print axioms sum_complex_cauchy
end
end KacFourier
