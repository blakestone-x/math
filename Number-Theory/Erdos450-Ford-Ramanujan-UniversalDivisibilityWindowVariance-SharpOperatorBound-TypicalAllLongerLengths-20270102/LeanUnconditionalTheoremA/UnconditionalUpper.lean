import ElementaryLower
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.EulerProduct.Basic
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.SumIntegralComparisons
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.Complex.ExponentialBounds

noncomputable section

namespace DivisorWindow
open Nat Finset BigOperators

theorem primeLog_weighted_count (k : ℕ) :
    (∑ p∈(k+1).primesBelow,Real.log p*((k/p:ℕ):ℝ))≤(k:ℝ)*Real.log k := by
  classical
  let S := (k+1).primesBelow
  have hcount (p : ℕ) : (∑ m∈Finset.range k,if p∣m+1 then Real.log p else 0)=Real.log p*((k/p:ℕ):ℝ) := by
    rw [← Finset.sum_filter,Finset.sum_const,card_multiples,nsmul_eq_mul,mul_comm]
  simp_rw [← hcount]
  rw [Finset.sum_comm]
  calc
    _ ≤ ∑ _m∈Finset.range k,Real.log k := by
      apply Finset.sum_le_sum
      intro m hm
      rw [← Finset.sum_filter,← Real.log_prod]
      · have hdiv : (∏ p∈S.filter (fun p=>p∣m+1),p)∣m+1 :=
          prod_primes_dvd _ (fun p hp=>(Nat.prime_of_mem_primesBelow (Finset.mem_filter.mp hp).1).prime)
            (fun p hp=>(Finset.mem_filter.mp hp).2)
        have hprodpos : 0<∏ p∈S.filter (fun p=>p∣m+1),p :=
          Finset.prod_pos (fun p hp=>(Nat.prime_of_mem_primesBelow (Finset.mem_filter.mp hp).1).pos)
        rw [← Nat.cast_prod]
        apply Real.log_le_log (by exact_mod_cast hprodpos)
        exact_mod_cast (Nat.le_of_dvd (by omega) hdiv).trans (by have := Finset.mem_range.mp hm; omega)
      · intro p hp
        exact_mod_cast (Nat.prime_of_mem_primesBelow (Finset.mem_filter.mp hp).1).ne_zero
    _ = _ := by simp [nsmul_eq_mul]

theorem primeLog_sum (k : ℕ) :
    ∑ p∈(k+1).primesBelow,Real.log p=Chebyshev.theta k := by
  simp [Chebyshev.theta_eq_sum_Icc,Nat.primesBelow,Nat.range_succ_eq_Icc_zero]

theorem weighted_primeLog_bound (k : ℕ) (hk : 0<k) :
    (∑ p∈(k+1).primesBelow,Real.log p/(p:ℝ))≤Real.log k+Real.log 4 := by
  have hkp : 0<(k:ℝ) := by exact_mod_cast hk
  have hh := primeLog_weighted_count k
  have hθ := Chebyshev.theta_le_log4_mul_x (show 0≤(k:ℝ) by positivity)
  rw [← primeLog_sum k] at hθ
  apply (mul_le_mul_iff_right₀ hkp).mp
  rw [Finset.mul_sum,mul_add]
  calc
    _≤∑ p∈(k+1).primesBelow,Real.log p*(((k/p:ℕ):ℝ)+1) := by
      apply Finset.sum_le_sum
      intro p hp
      have hpr := Nat.prime_of_mem_primesBelow hp
      have hpp : 0<(p:ℝ) := by exact_mod_cast hpr.pos
      have hlog : 0≤Real.log p := Real.log_nonneg (by exact_mod_cast hpr.one_le)
      have hd := Nat.div_add_mod k p
      have hr := Nat.mod_lt k hpr.pos
      have hd' : (p:ℝ)*((k/p:ℕ):ℝ)+((k%p:ℕ):ℝ)=k := by exact_mod_cast hd
      have hr' : ((k%p:ℕ):ℝ)<p := by exact_mod_cast hr
      have hle : (k:ℝ)/(p:ℝ)≤((k/p:ℕ):ℝ)+1 := (div_le_iff₀ hpp).mpr (by nlinarith)
      calc
        _=Real.log p*((k:ℝ)/(p:ℝ)) := by ring
        _≤_ := mul_le_mul_of_nonneg_left hle hlog
    _≤_ := by
      simp_rw [mul_add,mul_one,Finset.sum_add_distrib]
      nlinarith

end DivisorWindow

namespace DivisorWindow
open BigOperators Finset Filter

theorem real_pseries_upper (s : ℝ) (hs : 1<s) :
    (∑' n : ℕ,(n:ℝ)^(-s))≤1+1/(s-1) := by
  have hsum := Real.summable_nat_rpow.mpr (show -s< -1 by linarith)
  have htail : Summable (fun n : ℕ=>((n+2:ℕ):ℝ)^(-s)) :=
    (summable_nat_add_iff 2).mpr hsum
  have htailbound : (∑' n : ℕ,((n+2:ℕ):ℝ)^(-s))≤1/(s-1) := by
    apply le_of_tendsto' htail.hasSum.tendsto_sum_nat
    intro N
    have hanti : AntitoneOn (fun x : ℝ=>x^(-s)) (Set.Icc 1 (1+(N:ℝ))) :=
      fun x hx y hy hxy=>Real.rpow_le_rpow_of_nonpos (by have := hx.1; linarith) hxy (by linarith)
    have hh := AntitoneOn.sum_le_integral hanti
    have hsum' : (∑ i∈Finset.range N,((i+2:ℕ):ℝ)^(-s))=
        ∑ i∈Finset.range N,(1+((i+1:ℕ):ℝ))^(-s) := by
      apply Finset.sum_congr rfl
      intro i hi
      push_cast; congr 1; ring
    rw [hsum']
    apply hh.trans
    rw [integral_rpow (Or.inr ⟨by linarith,by simp⟩),Real.one_rpow]
    have hpos : 0<s-1 := by linarith
    rw [show -s+1=-(s-1) by ring,div_neg,← neg_div]
    apply (div_le_div_iff_of_pos_right hpos).mpr
    have := Real.rpow_nonneg (show 0≤1+(N:ℝ) by positivity) (-(s-1))
    linarith
  have hfull := hsum.sum_add_tsum_nat_add 2
  rw [Finset.sum_range_succ,Finset.sum_range_one,Nat.cast_zero,Nat.cast_one,Real.zero_rpow (by linarith : -s≠0),Real.one_rpow,zero_add] at hfull
  rw [← hfull]
  exact add_le_add_right htailbound 1

end DivisorWindow

namespace DivisorWindow
open BigOperators Finset Nat

theorem weighted_primeLog_bound_two (k : ℕ) (hk : 2≤k) :
    (∑ p∈(k+1).primesBelow,Real.log p/((p:ℝ)-1))≤6*Real.log k := by
  have h := weighted_primeLog_bound k (by omega)
  have h4 : Real.log 4≤2*Real.log k := by
    rw [show (4:ℝ)=(2:ℝ)^2 by norm_num,Real.log_pow]
    norm_num
    exact Real.log_le_log (by norm_num : 0<(2:ℝ)) (show (2:ℝ)≤k by exact_mod_cast hk)
  calc
    _≤∑ p∈(k+1).primesBelow,2*(Real.log p/(p:ℝ)) := by
      apply Finset.sum_le_sum
      intro p hp
      have hp2 : (2:ℝ)≤p := by exact_mod_cast (Nat.prime_of_mem_primesBelow hp).two_le
      have hpp : 0<(p:ℝ) := by linarith
      have hp1 : 0<(p:ℝ)-1 := by linarith
      have hlog : 0≤Real.log p := Real.log_nonneg (by linarith)
      rw [← mul_div_assoc]
      apply (div_le_div_iff₀ hp1 hpp).mpr
      nlinarith [mul_nonneg hlog (show 0≤(p:ℝ)-2 by linarith)]
    _≤_ := by rw [← Finset.mul_sum]; linarith

theorem pseries_product_bound (k : ℕ) (s : ℝ) (hs : 1<s) :
    (∏ p∈(k+1).primesBelow,(1-(p:ℝ)^(-s))⁻¹)≤1+1/(s-1) := by
  let f : ℕ→ℝ := fun n=>(n:ℝ)^(-s)
  have hsum : Summable f := Real.summable_nat_rpow.mpr (by linarith)
  have hf : ∀ n,0≤f n := fun n=>Real.rpow_nonneg (by positivity) _
  have hsn : Summable (fun n=>‖f n‖) := by simpa [Real.norm_eq_abs,abs_of_nonneg (hf _)] using hsum
  have he := EulerProduct.prod_primesBelow_tsum_eq_tsum_smoothNumbers (f:=f)
    (by simp [f]) (fun {m n} _=>by simp [f,Nat.cast_mul,Real.mul_rpow (by positivity : 0≤(m:ℝ)) (by positivity : 0≤(n:ℝ))]) hsn (k+1)
  have hgeom (p : ℕ) (hp : p∈(k+1).primesBelow) :
      (∑' n : ℕ,f (p^n))=(1-(p:ℝ)^(-s))⁻¹ := by
    have hpr := Nat.prime_of_mem_primesBelow hp
    have hsmall : (p:ℝ)^(-s)<1 := Real.rpow_lt_one_of_one_lt_of_neg (by exact_mod_cast hpr.one_lt) (by linarith)
    have hnon : 0≤(p:ℝ)^(-s) := Real.rpow_nonneg (by positivity) _
    convert tsum_geometric_of_lt_one hnon hsmall using 1
    congr 1
    funext n
    dsimp [f]
    rw [Nat.cast_pow,← Real.rpow_natCast_mul (by positivity : 0≤(p:ℝ)),← Real.rpow_natCast,← Real.rpow_mul (by positivity : 0≤(p:ℝ))]
    congr 1; ring
  rw [show (∏ p∈(k+1).primesBelow,(1-(p:ℝ)^(-s))⁻¹)=(∏ p∈(k+1).primesBelow,∑' n : ℕ,f (p^n)) by
    exact Finset.prod_congr rfl (fun p hp=>(hgeom p hp).symm),he]
  exact (Summable.tsum_subtype_le f (k+1).smoothNumbers hf hsum).trans (real_pseries_upper s hs)

end DivisorWindow

namespace DivisorWindow
open BigOperators Finset Nat

theorem prime_factor_compare (p : ℕ) (hp : p.Prime) (ε : ℝ) (he : 0<ε) :
    (1-(p:ℝ)⁻¹)⁻¹≤Real.exp (ε*Real.log p/((p:ℝ)-1)) * (1-(p:ℝ)^(-(1+ε)))⁻¹ := by
  have hp1 : (1:ℝ)<p := by exact_mod_cast hp.one_lt
  have hpp : 0<(p:ℝ) := by linarith
  have hden : 0<1-(p:ℝ)⁻¹ := by linarith [inv_lt_one_of_one_lt₀ hp1]
  have hden' : 0<1-(p:ℝ)^(-(1+ε)) := by
    linarith [Real.rpow_lt_one_of_one_lt_of_neg hp1 (show -(1+ε)<0 by linarith)]
  have hlog : 0≤Real.log p := Real.log_nonneg hp1.le
  have hexp : 1-ε*Real.log p≤(p:ℝ)^(-ε) := by
    rw [Real.rpow_def_of_pos hpp]
    linarith [Real.add_one_le_exp (Real.log p*(-ε))]
  have hpow : (p:ℝ)^(-(1+ε))=(p:ℝ)⁻¹*(p:ℝ)^(-ε) := by
    rw [show -(1+ε)=(-1)+(-ε) by ring,Real.rpow_add hpp,Real.rpow_neg_one]
  have hratio : (1-(p:ℝ)^(-(1+ε)))/(1-(p:ℝ)⁻¹) ≤ 1+ε*Real.log p/((p:ℝ)-1) := by
    rw [hpow]
    apply (div_le_iff₀ hden).mpr
    have hm := mul_le_mul_of_nonneg_left hexp (inv_nonneg.mpr hpp.le)
    apply le_trans (show 1-(p:ℝ)⁻¹*(p:ℝ)^(-ε)≤1-(p:ℝ)⁻¹*(1-ε*Real.log p) by linarith)
    have heq : (1+ε*Real.log p/((p:ℝ)-1))*(1-(p:ℝ)⁻¹)=1-(p:ℝ)⁻¹*(1-ε*Real.log p) := by
      field_simp [hpp.ne',show (p:ℝ)-1≠0 by linarith]
      ring
    rw [heq]
  have hh := hratio.trans (by simpa [add_comm] using Real.add_one_le_exp (ε*Real.log p/((p:ℝ)-1)))
  rw [← one_div (1-(p:ℝ)⁻¹),← one_div (1-(p:ℝ)^(-(1+ε))),mul_one_div]
  exact (div_le_div_iff₀ hden hden').mpr (by simpa using (div_le_iff₀ hden).mp hh)

theorem prime_product_upper (k : ℕ) (hk : 2≤k) :
    (∏ p∈(k+1).primesBelow,(1-(p:ℝ)⁻¹)⁻¹)≤Real.exp 6*(1+Real.log k) := by
  let ε := (Real.log k)⁻¹
  have hlog : 0<Real.log k := Real.log_pos (by exact_mod_cast (show 1<k by omega))
  have he : 0<ε := inv_pos.mpr hlog
  have hweighted := weighted_primeLog_bound_two k hk
  have hsum : ∑ p∈(k+1).primesBelow,ε*Real.log p/((p:ℝ)-1)≤6 := by
    simp_rw [mul_div_assoc]
    rw [← Finset.mul_sum]
    have hh := mul_le_mul_of_nonneg_left hweighted he.le
    dsimp [ε] at hh
    rwa [show (Real.log k)⁻¹*(6*Real.log k)=6 by field_simp [hlog.ne']] at hh
  calc
    _ ≤ ∏ p∈(k+1).primesBelow,Real.exp (ε*Real.log p/((p:ℝ)-1))*(1-(p:ℝ)^(-(1+ε)))⁻¹ := by
      apply Finset.prod_le_prod
      · intro p hp
        have hpp : (1:ℝ)<p := by exact_mod_cast (Nat.prime_of_mem_primesBelow hp).one_lt
        exact inv_nonneg.mpr (by linarith [inv_lt_one_of_one_lt₀ hpp])
      · intro p hp
        exact prime_factor_compare p (Nat.prime_of_mem_primesBelow hp) ε he
    _ = Real.exp (∑ p∈(k+1).primesBelow,ε*Real.log p/((p:ℝ)-1))*(∏ p∈(k+1).primesBelow,(1-(p:ℝ)^(-(1+ε)))⁻¹) := by rw [Finset.prod_mul_distrib,← Real.exp_sum]
    _ ≤ Real.exp 6*(1+1/((1+ε)-1)) := by
      apply mul_le_mul (Real.exp_le_exp.mpr hsum) (pseries_product_bound k (1+ε) (by linarith))
      · apply Finset.prod_nonneg
        intro p hp
        have hh := Real.rpow_lt_one_of_one_lt_of_neg (show (1:ℝ)<p by exact_mod_cast (Nat.prime_of_mem_primesBelow hp).one_lt) (show -(1+ε)<0 by linarith)
        exact inv_nonneg.mpr (by linarith)
      · positivity
    _ = _ := by dsimp [ε]; field_simp [hlog.ne']; ring

end DivisorWindow

namespace DivisorWindow
open BigOperators Finset Nat

theorem prime_factor_exp (p : ℕ) (hp : p.Prime) :
    (1-(p:ℝ)⁻¹)⁻¹≤Real.exp (1/((p:ℝ)-1)) := by
  have hp' : (1:ℝ)<p := by exact_mod_cast hp.one_lt
  have he : (1-(p:ℝ)⁻¹)⁻¹=1+1/((p:ℝ)-1) := by
    have h0 : (p:ℝ)≠0 := by linarith
    have h1 : (p:ℝ)-1≠0 := by linarith
    have h2 : 1-(p:ℝ)⁻¹≠0 := by linarith [inv_lt_one_of_one_lt₀ hp']
    field_simp [h0,h1,h2]
    ring
  rw [he]
  simpa [add_comm] using Real.add_one_le_exp (1/((p:ℝ)-1))

theorem factor_card_log (n : ℕ) (hn : 0<n) :
    (n.primeFactors.card:ℝ)*Real.log 2≤Real.log n := by
  calc
    _=∑ _p∈n.primeFactors,Real.log 2 := by simp [nsmul_eq_mul]
    _≤∑ p∈n.primeFactors,Real.log p := by
      apply Finset.sum_le_sum
      intro p hp
      exact Real.log_le_log (by norm_num) (by exact_mod_cast (Nat.prime_of_mem_primeFactors hp).two_le)
    _=Real.log (∏ p∈n.primeFactors,(p:ℝ)) := by
      rw [Real.log_prod]
      intro p hp
      exact_mod_cast (Nat.prime_of_mem_primeFactors hp).ne_zero
    _≤Real.log n := by
      rw [← Nat.cast_prod]
      apply Real.log_le_log
      · exact_mod_cast Finset.prod_pos (fun p hp=>(Nat.prime_of_mem_primeFactors hp).pos)
      · exact_mod_cast Nat.le_of_dvd hn (Nat.prod_primeFactors_dvd n)

theorem large_factors_upper (n k : ℕ) (hn : 1<n) (hk : Real.log n≤(k:ℝ)) :
    (∏ p∈n.primeFactors.filter (fun p=>¬p≤k),(1-(p:ℝ)⁻¹)⁻¹)≤
       Real.exp (2/Real.log 2) := by
  have hlog : 0<Real.log n := Real.log_pos (by exact_mod_cast hn)
  have hl2 : 0<Real.log 2 := Real.log_pos (by norm_num)
  let S := n.primeFactors.filter (fun p=>¬p≤k)
  have hs : (∑ p∈S,1/((p:ℝ)-1))≤2/Real.log 2 := by
    calc
      _≤∑ _p∈S,2/Real.log n := by
        apply Finset.sum_le_sum
        intro p hp
        have hpr := Nat.prime_of_mem_primeFactors (Finset.mem_filter.mp hp).1
        have hp2 : (2:ℝ)≤p := by exact_mod_cast hpr.two_le
        have hkp : (k:ℝ)<p := by exact_mod_cast (lt_of_not_ge (Finset.mem_filter.mp hp).2)
        have hp' : Real.log n≤(p:ℝ) := hk.trans hkp.le
        apply (div_le_div_iff₀ (by linarith : 0<(p:ℝ)-1) hlog).mpr
        linarith
      _ = (S.card:ℝ)*(2/Real.log n) := by simp [nsmul_eq_mul]
      _≤(n.primeFactors.card:ℝ)*(2/Real.log n) := by
        apply mul_le_mul_of_nonneg_right _ (by positivity)
        exact_mod_cast Finset.card_le_card (Finset.filter_subset _ _)
      _≤_ := by
        have h := factor_card_log n (by omega)
        rw [← mul_div_assoc]
        apply (div_le_div_iff₀ hlog hl2).mpr
        nlinarith
  calc
    _≤∏ p∈S,Real.exp (1/((p:ℝ)-1)) := by
      apply Finset.prod_le_prod
      · intro p hp
        have hpr := Nat.prime_of_mem_primeFactors (Finset.mem_filter.mp hp).1
        exact (primeFactor_ratio_ge_one p hpr).trans' zero_le_one
      · intro p hp
        exact prime_factor_exp p (Nat.prime_of_mem_primeFactors (Finset.mem_filter.mp hp).1)
    _≤_ := by rw [← Real.exp_sum]; exact Real.exp_le_exp.mpr hs

theorem all_totient_ratio_bound (n : ℕ) (hn : 3≤n) :
    (n:ℝ)/(n.totient:ℝ)≤Real.exp (6+2/Real.log 2)*(loglogScale n+2) := by
  let k := ⌈Real.log (n:ℝ)⌉₊
  have hlog : 1<Real.log n := by
    rw [← Real.log_exp 1]
    exact Real.log_lt_log (Real.exp_pos 1) (Real.exp_one_lt_three.trans_le (by exact_mod_cast hn))
  have hk : 2≤k := by
    have h : 1<k := Nat.lt_ceil.mpr (by simpa using hlog)
    omega
  have hkc : Real.log n≤(k:ℝ) := Nat.le_ceil _
  have hkupper : (k:ℝ)<Real.log n+1 := Nat.ceil_lt_add_one (by linarith)
  let S := n.primeFactors.filter (fun p=>p≤k)
  let R := n.primeFactors.filter (fun p=>¬p≤k)
  have hs : (∏ p∈S,(1-(p:ℝ)⁻¹)⁻¹)≤Real.exp 6*(1+Real.log k) := by
    have hss : S⊆(k+1).primesBelow := by
      intro p hp
      have hpr := Nat.prime_of_mem_primeFactors (Finset.mem_filter.mp hp).1
      exact Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (Nat.lt_succ_of_le (Finset.mem_filter.mp hp).2),hpr⟩
    have hh := Finset.prod_le_prod_of_subset_of_one_le (f:=fun p : ℕ=>(1-(p:ℝ)⁻¹)⁻¹) hss
      (fun p hp=>(primeFactor_ratio_ge_one p (Nat.prime_of_mem_primeFactors (Finset.mem_filter.mp hp).1)).trans' zero_le_one)
      (fun p hp _=>primeFactor_ratio_ge_one p (Nat.prime_of_mem_primesBelow hp))
    exact hh.trans (prime_product_upper k hk)
  have hr := large_factors_upper n k (by omega) hkc
  have hR : 0≤∏ p∈R,(1-(p:ℝ)⁻¹)⁻¹ := Finset.prod_nonneg
    (fun p hp=>(primeFactor_ratio_ge_one p (Nat.prime_of_mem_primeFactors (Finset.mem_filter.mp hp).1)).trans' zero_le_one)
  have hG : 0<loglogScale n := loglogScale_pos n (by exact_mod_cast (show 1≤n by omega))
  have hklog : Real.log k≤loglogScale n+1 := by
    have hle : (k:ℝ)≤2*Real.log (3*(n:ℝ)) := by
      rw [Real.log_mul (by norm_num) (by positivity : (n:ℝ)≠0)]
      have h3 := Real.log_nonneg (by norm_num : (1:ℝ)≤3)
      linarith
    calc
      _≤Real.log (2*Real.log (3*(n:ℝ))) := Real.log_le_log (by exact_mod_cast (show 0<k by omega)) hle
      _=Real.log 2+loglogScale n := by rw [Real.log_mul (by norm_num) (by have := log3_gt_one n (by exact_mod_cast (show 1≤n by omega)); linarith),loglogScale]
      _≤_ := by linarith [Real.log_le_sub_one_of_pos (by norm_num : 0<(2:ℝ))]
  rw [ratio_totient_product n (by omega),← Finset.prod_filter_mul_prod_filter_not _ (fun p=>p≤k)]
  change (∏ p∈S,(1-(p:ℝ)⁻¹)⁻¹)*(∏ p∈R,(1-(p:ℝ)⁻¹)⁻¹)≤_
  calc
    _≤(Real.exp 6*(1+Real.log k))*Real.exp (2/Real.log 2) := by
      apply mul_le_mul hs hr hR
      have h : 0≤Real.log (k:ℝ) := Real.log_nonneg (by exact_mod_cast (show 1≤k by omega))
      exact mul_nonneg (Real.exp_pos _).le (by linarith)
    _≤_ := by
      rw [Real.exp_add]
      calc
        _ = (Real.exp 6*Real.exp (2/Real.log 2))*(1+Real.log k) := by ring
        _≤_ := mul_le_mul_of_nonneg_left (by linarith) (by positivity)

theorem elementary_mertens_envelope :
    ∃ M : ℝ,0≤M ∧ ∀ n : ℕ,1<n → (n:ℝ)/(n.totient:ℝ)≤M*loglogScale n := by
  let G := loglogScale 1
  have hG : 0<G := loglogScale_pos 1 le_rfl
  let A := Real.exp (6+2/Real.log 2)
  let M := A*(1+2/G)+2/G
  have hA : 0<A := Real.exp_pos _
  have hM : 0≤M := by dsimp [M]; positivity
  refine ⟨M,hM,?_⟩
  intro n hn
  have hnG : G≤loglogScale n := loglogScale_mono 1 n le_rfl (by exact_mod_cast hn.le)
  have hnGp : 0≤loglogScale n := (hG.le.trans hnG)
  have hle : 2≤2/G*loglogScale n := by
    have hh := mul_le_mul_of_nonneg_left hnG (by positivity : 0≤2/G)
    rw [div_mul_cancel₀ _ hG.ne'] at hh
    exact hh
  by_cases h : 3≤n
  · apply (all_totient_ratio_bound n h).trans
    dsimp [M]
    change A*(loglogScale n+2)≤(A*(1+2/G)+2/G)*loglogScale n
    nlinarith [mul_le_mul_of_nonneg_left hle hA.le,mul_nonneg (show 0≤2/G by positivity) hnGp]
  · have h2 : n=2 := by omega
    subst n
    norm_num [Nat.totient_prime Nat.prime_two]
    change (2:ℝ)≤(A*(1+2/G)+2/G)*loglogScale 2
    nlinarith [mul_nonneg (show 0≤A*(1+2/G) by positivity) hnGp]

end DivisorWindow

namespace DivisorWindow

theorem unconditional_universal_upper :
    ∃ C : ℝ,0<C ∧ ∀ (P : ℕ) [NeZero P] (L : ℕ),0<L →
      ∀ f : ZMod P→ℂ,GcdEven f →
        avgNormSq (fun x=>win L f x-mean f)≤C*loglogScale L/(L:ℝ)*variance f := by
  obtain ⟨M,hM,hbound⟩ := elementary_mertens_envelope
  have hG : 0<loglogScale 1 := loglogScale_pos 1 le_rfl
  refine ⟨M+(1+M)/loglogScale 1,by positivity,?_⟩
  intro P hP L hL f hf
  exact universal_from_mertens L hL M hM hbound f hf

theorem unconditional_theorem_A :
    (∃ C : ℝ,0<C ∧ ∀ (P : ℕ) [NeZero P] (L : ℕ),0<L →
      ∀ f : ZMod P→ℂ,GcdEven f →
        avgNormSq (fun x=>win L f x-mean f)≤C*loglogScale L/(L:ℝ)*variance f) ∧
    (∀ L : ℕ,4≤L → ∃ (d : ℕ) (hd : d≠0), letI : NeZero d := ⟨hd⟩
      ∃ f : ZMod d→ℂ, GcdEven f ∧
      (∀ x,(f x).im=0 ∧ 0≤(f x).re ∧ (f x).re≤1) ∧ 0<variance f ∧
      4*loglogScale L/(9*Real.pi^2*(L:ℝ))≤
        avgNormSq (fun x=>win L f x-mean f)/variance f) :=
  ⟨unconditional_universal_upper,unconditional_sharp_lower⟩

end DivisorWindow

#print axioms DivisorWindow.primeLog_weighted_count
#print axioms DivisorWindow.primeLog_sum
#print axioms DivisorWindow.weighted_primeLog_bound
#print axioms DivisorWindow.real_pseries_upper
#print axioms DivisorWindow.weighted_primeLog_bound_two
#print axioms DivisorWindow.pseries_product_bound
#print axioms DivisorWindow.prime_factor_compare
#print axioms DivisorWindow.prime_product_upper
#print axioms DivisorWindow.prime_factor_exp
#print axioms DivisorWindow.factor_card_log
#print axioms DivisorWindow.large_factors_upper
#print axioms DivisorWindow.all_totient_ratio_bound
#print axioms DivisorWindow.elementary_mertens_envelope
#print axioms DivisorWindow.unconditional_universal_upper
#print axioms DivisorWindow.unconditional_theorem_A
