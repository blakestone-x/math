import SharpWitness
import Mathlib.NumberTheory.EulerProduct.Basic
import Mathlib.NumberTheory.Harmonic.Bounds
import Mathlib.NumberTheory.Primorial
import Mathlib.Data.Nat.Totient

noncomputable section

namespace DivisorWindow
open BigOperators Finset Nat

theorem ratio_totient_product (n : ℕ) (hn : 0<n) :
    (n:ℝ)/(n.totient:ℝ)=∏ p∈n.primeFactors,(1-(p:ℝ)⁻¹)⁻¹ := by
  have h := congrArg (fun r : ℚ => (r:ℝ)) (Nat.totient_eq_mul_prod_factors n)
  push_cast at h
  have hφ : (n.totient:ℝ)≠0 := by exact_mod_cast (Nat.totient_pos.mpr hn).ne'
  have hn' : (n:ℝ)≠0 := by exact_mod_cast hn.ne'
  rw [Finset.prod_inv_distrib]
  apply (div_eq_iff hφ).mpr
  rw [h]
  have hp : (∏ p∈n.primeFactors, (1-(p:ℝ)⁻¹))≠0 := by
    intro hz
    rw [hz,mul_zero] at h
    exact hφ h
  field_simp [hp,hn']

theorem primorial_factors (k : ℕ) : (primorial k).primeFactors=(k+1).primesBelow := by
  unfold primorial Nat.primesBelow
  exact Nat.primeFactors_prod (fun p hp=>(Finset.mem_filter.mp hp).2)

theorem primeFactor_ratio_ge_one (p : ℕ) (hp : p.Prime) : 1≤(1-(p:ℝ)⁻¹)⁻¹ := by
  have hp' : (1:ℝ)<p := by exact_mod_cast hp.one_lt
  have hi : (p:ℝ)⁻¹<1 := inv_lt_one_of_one_lt₀ hp'
  rw [← one_div]
  apply (le_div_iff₀ (show 0<1-(p:ℝ)⁻¹ by linarith)).mpr
  have := inv_nonneg.mpr (show 0≤(p:ℝ) by positivity)
  simpa only [one_mul] using (show 1-(p:ℝ)⁻¹≤1 by linarith)

theorem ratio_monotone_dvd (a b : ℕ) (ha : 0<a) (hb : 0<b) (h : a∣b) :
    (a:ℝ)/(a.totient:ℝ)≤(b:ℝ)/(b.totient:ℝ) := by
  rw [ratio_totient_product a ha,ratio_totient_product b hb]
  apply Finset.prod_le_prod_of_subset_of_one_le (Nat.primeFactors_mono h hb.ne')
  · intro p hp
    exact (primeFactor_ratio_ge_one p (Nat.prime_of_mem_primeFactors hp)).trans' zero_le_one
  · intro p hp _
    exact primeFactor_ratio_ge_one p (Nat.prime_of_mem_primeFactors hp)

theorem harmonic_primorial (k : ℕ) :
    (harmonic k:ℝ)≤(primorial k:ℝ)/((primorial k).totient:ℝ) := by
  classical
  let f : ℕ→ℝ := fun n=>(n:ℝ)⁻¹
  have hsum {p : ℕ} (hp : p.Prime) : Summable (fun n : ℕ=>‖f (p^n)‖) := by
    have hsmall : ‖(p:ℝ)⁻¹‖<1 := by
      rw [Real.norm_eq_abs,abs_of_nonneg (by positivity)]
      exact inv_lt_one_of_one_lt₀ (by exact_mod_cast hp.one_lt)
    convert summable_geometric_of_norm_lt_one hsmall using 1
    funext n
    simp [f,inv_pow]
  obtain ⟨hs,hp⟩ := EulerProduct.summable_and_hasSum_smoothNumbers_prod_primesBelow_tsum
    (f:=f) (by simp [f]) (fun {m n} _=>by simp [f,mul_inv_rev,mul_comm])
    (fun h=>hsum h) (k+1)
  have he : ∀ p∈(k+1).primesBelow, (∑' n : ℕ,f (p^n))=(1-(p:ℝ)⁻¹)⁻¹ := by
    intro p hp'
    have hprime := Nat.prime_of_mem_primesBelow hp'
    simpa [f,inv_pow] using tsum_geometric_of_lt_one
      (show 0≤(p:ℝ)⁻¹ by positivity)
      (inv_lt_one_of_one_lt₀ (show (1:ℝ)<p by exact_mod_cast hprime.one_lt))
  have hprod : (∏ p∈(k+1).primesBelow,∑' n : ℕ,f (p^n))=(primorial k:ℝ)/((primorial k).totient:ℝ) := by
    rw [ratio_totient_product _ (primorial_pos k),primorial_factors]
    exact Finset.prod_congr rfl he
  rw [hprod] at hp
  let emb : (Finset.Icc 1 k : Set ℕ) → (k+1).smoothNumbers := fun n=>
    ⟨n.val,Nat.mem_smoothNumbers_of_lt (by have := (Finset.mem_Icc.mp n.property).1; omega)
      (by have := (Finset.mem_Icc.mp n.property).2; omega)⟩
  have hi : Function.Injective emb := fun x y h=>Subtype.ext (congrArg (fun z : (k+1).smoothNumbers=>z.val) h)
  have hle := hs.of_norm.sum_le_tsum ((Finset.Icc 1 k).attach.image emb)
    (fun n _=>show 0≤f n by dsimp [f]; positivity)
  rw [Finset.sum_image hi.injOn,hp.tsum_eq] at hle
  change (∑ n∈(Finset.Icc 1 k).attach, ((n.val:ℕ):ℝ)⁻¹)≤_ at hle
  rw [Finset.sum_attach (Finset.Icc 1 k) (fun n : ℕ=>(n:ℝ)⁻¹)] at hle
  simpa [harmonic_eq_sum_Icc,Rat.cast_sum,Rat.cast_inv,Rat.cast_natCast] using hle

theorem primorial_ratio_log (k : ℕ) :
    Real.log (k+1:ℕ)≤(primorial k:ℝ)/((primorial k).totient:ℝ) :=
  (log_add_one_le_harmonic k).trans (harmonic_primorial k)

theorem arithmetic_sharp_witness (L : ℕ) (hL : 0<L) :
    ∃ d : ℕ, 2*L≤d ∧ d≤3*L ∧
      Real.log (Nat.log 4 L+1:ℕ) ≤ (d:ℝ)/(d.totient:ℝ) := by
  let k := Nat.log 4 L
  let Q := primorial k
  have hQp : 0<Q := primorial_pos _
  have hQL : Q≤L := (primorial_le_four_pow k).trans (Nat.pow_log_le_self 4 hL.ne')
  let d := Q*(2*L/Q+1)
  have hmod := Nat.div_add_mod (2*L) Q
  have hrem := Nat.mod_lt (2*L) hQp
  have hd : d=Q*(2*L/Q)+Q := by dsimp [d]; ring
  have hdlo : 2*L≤d := by omega
  have hdhi : d≤3*L := by omega
  have hdp : 0<d := by omega
  refine ⟨d,hdlo,hdhi,?_⟩
  exact (primorial_ratio_log k).trans (ratio_monotone_dvd Q d hQp hdp ⟨_,rfl⟩)

end DivisorWindow

namespace DivisorWindow
open BigOperators Finset Nat

theorem elementary_loglog_lower (L : ℕ) (hL : 4≤L) :
    loglogScale L / 3 ≤ Real.log (Nat.log 4 L+1:ℕ) := by
  let k := Nat.log 4 L
  have hk : 1≤k := by
    have h := Nat.lt_pow_succ_log_self (show 1<4 by decide) L
    change L<4^(k+1) at h
    by_contra H
    have hz : k=0 := by omega
    simp [hz] at h
    omega
  have hk' : (2:ℝ)≤(k+1:ℕ) := by exact_mod_cast (show 2≤k+1 by omega)
  have hl : 0<(L:ℝ) := by exact_mod_cast (show 0<L by omega)
  have hL' := Nat.lt_pow_succ_log_self (show 1<4 by decide) L
  have hpow : (L:ℝ)<(4:ℝ)^(k+1) := by exact_mod_cast hL'
  have hlog := Real.log_lt_log hl hpow
  rw [Real.log_pow] at hlog
  have h4 : Real.log 4≤2 := by
    rw [show (4:ℝ)=(2:ℝ)^2 by norm_num,Real.log_pow]
    norm_num
    linarith [Real.log_le_sub_one_of_pos (by norm_num : 0<(2:ℝ))]
  have h3 : Real.log 3≤2 := by linarith [Real.log_le_sub_one_of_pos (by norm_num : 0<(3:ℝ))]
  have hlog3 : Real.log (3*(L:ℝ))≤((k+1:ℕ):ℝ)^3 := by
    rw [Real.log_mul (by norm_num) hl.ne']
    have hh := mul_le_mul_of_nonneg_left h4 (show 0≤((k+1:ℕ):ℝ) by positivity)
    nlinarith [sq_nonneg (((k+1:ℕ):ℝ)-2),mul_nonneg (show 0≤((k+1:ℕ):ℝ)-2 by linarith) (sq_nonneg (((k+1:ℕ):ℝ)-2))]
  have hpos : 0<Real.log (3*(L:ℝ)) := lt_trans zero_lt_one (log3_gt_one L (by exact_mod_cast (show 1≤L by omega)))
  have hh := Real.log_le_log hpos hlog3
  rw [Real.log_pow] at hh
  norm_num at hh
  change loglogScale L/3≤Real.log (k+1:ℕ)
  unfold loglogScale
  push_cast
  linarith

theorem unconditional_sharp_lower (L : ℕ) (hL : 4≤L) :
    ∃ (d : ℕ) (hd : d≠0), letI : NeZero d := ⟨hd⟩
      ∃ f : ZMod d→ℂ, GcdEven f ∧
      (∀ x,(f x).im=0 ∧ 0≤(f x).re ∧ (f x).re≤1) ∧ 0<variance f ∧
      4*loglogScale L/(9*Real.pi^2*(L:ℝ))≤
        avgNormSq (fun x=>win L f x-mean f)/variance f := by
  obtain ⟨d,hdlo,hdhi,ht⟩ := arithmetic_sharp_witness L (by omega)
  have hd0 : d≠0 := by omega
  letI : NeZero d := ⟨hd0⟩
  have ht' := (elementary_loglog_lower L hL).trans ht
  obtain ⟨f,he,hr,hv,hl⟩ := lower_from_totient_witness (d:=d) L (by omega) hdlo hdhi (loglogScale L/3) ht'
  refine ⟨d,hd0,f,he,hr,hv,?_⟩
  convert hl using 1
  ring

end DivisorWindow

#print axioms DivisorWindow.ratio_totient_product
#print axioms DivisorWindow.primorial_factors
#print axioms DivisorWindow.primeFactor_ratio_ge_one
#print axioms DivisorWindow.ratio_monotone_dvd
#print axioms DivisorWindow.harmonic_primorial
#print axioms DivisorWindow.primorial_ratio_log
#print axioms DivisorWindow.arithmetic_sharp_witness
#print axioms DivisorWindow.elementary_loglog_lower
#print axioms DivisorWindow.unconditional_sharp_lower
