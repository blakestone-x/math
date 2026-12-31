import PrimeForms.Ratio
import Mathlib.NumberTheory.Padics.Hensel
namespace PrimeForms
open scoped BigOperators
open Polynomial
set_option linter.unusedSectionVars false
variable (p : ℕ) [Fact p.Prime]

local notation "Q" => Padic p
local notation "Z" => PadicInt p

theorem integral_iff (x : Q) : x∈PadicInt.subring p ↔ ‖x‖≤1 := Iff.rfl

theorem padic_fraction (z : Q) (hz : z≠0) :
    ∃ a b : Q,a∈PadicInt.subring p ∧ b∈PadicInt.subring p ∧ a≠0 ∧ b≠0 ∧ z=a/b := by
  by_cases h : ‖z‖≤1
  · exact ⟨z,1,h,(PadicInt.subring p).one_mem,hz,one_ne_zero,by simp⟩
  · refine ⟨1,z⁻¹,(PadicInt.subring p).one_mem,?_,one_ne_zero,inv_ne_zero hz,?_⟩
    · rw [integral_iff,norm_inv]
      exact inv_le_one_of_one_le₀ (le_of_not_ge h)
    · simp

theorem integral_infinite : (↑(PadicInt.subring p) : Set Q).Infinite := by
  have h : (Set.range (fun n : ℕ => (n:Q))).Infinite :=
    Set.infinite_range_of_injective (Nat.cast_injective (R:=Q))
  apply h.mono
  rintro x ⟨n,rfl⟩
  exact (integral_iff p _).mpr (by simpa [PadicInt.norm_def] using PadicInt.norm_le_one (n:Z))

theorem exists_small_padic (δ : ℝ) (hδ : 0<δ) :
    ∃ c : Q,c≠0 ∧ ‖c‖<δ ∧ ‖c‖≤1 := by
  have hp : Nat.Prime p := Fact.out
  have hp' : 1<(p:ℝ) := by exact_mod_cast hp.one_lt
  have hp0 : (p:Q)≠0 := Nat.cast_ne_zero.mpr hp.ne_zero
  have hinv : (p:ℝ)⁻¹<1 := inv_lt_one_of_one_lt₀ hp'
  obtain ⟨N,hN⟩ := exists_pow_lt_of_lt_one hδ hinv
  refine ⟨(p:Q)^N,pow_ne_zero _ hp0,?_,?_⟩
  · simpa [norm_pow,Padic.norm_p] using hN
  · rw [norm_pow,Padic.norm_p]
    exact pow_le_one₀ (by positivity) hinv.le

theorem integral_scale_vector {n : ℕ} (v : Fin n→Q) :
    ∃ c : Q,c≠0 ∧ ∀ i,c*v i∈PadicInt.subring p := by
  let B := (∑ i : Fin n,‖v i‖)+1
  have hB : 0<B := by dsimp [B]; positivity
  obtain ⟨c,hc,hsmall,hc1⟩ := exists_small_padic p (1/B) (by positivity)
  refine ⟨c,hc,?_⟩
  intro i
  have hvi : ‖v i‖≤B := by
    have hh := Finset.single_le_sum (f:=fun i=>‖v i‖) (fun _ _=>norm_nonneg _) (Finset.mem_univ i)
    dsimp [B]; linarith
  rw [integral_iff,norm_mul]
  calc
    _ ≤ ‖c‖*B := mul_le_mul_of_nonneg_left hvi (norm_nonneg _)
    _ ≤ 1 := (le_div_iff₀ hB).mp hsmall.le

theorem padic_norm_sum_le {ι : Type*} (s : Finset ι) (f : ι→Z) (δ : ℝ) (hδ : 0≤δ)
    (h : ∀ i∈s,‖f i‖≤δ) : ‖∑ i∈s,f i‖≤δ := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [hδ]
  | @insert i s hi ih =>
    rw [Finset.sum_insert hi]
    exact (PadicInt.nonarchimedean _ _).trans (max_le (h i (by simp)) (ih (fun j hj=>h j (by simp [hj]))))

theorem poly_eval_norm_le (U : Polynomial Z) (δ : ℝ) (hδ : 0≤δ)
    (h : ∀ i,‖U.coeff i‖≤δ) (x : Z) : ‖U.eval x‖≤δ := by
  rw [Polynomial.eval_eq_sum_range]
  apply padic_norm_sum_le p _ _ δ hδ
  intro i hi
  rw [norm_mul,norm_pow]
  exact (mul_le_mul_of_nonneg_left (pow_le_one₀ (norm_nonneg _) (PadicInt.norm_le_one x)) (norm_nonneg _)).trans (by simpa using h i)

theorem poly_deriv_coeff_norm_le (U : Polynomial Z) (δ : ℝ) (h : ∀ i,‖U.coeff i‖≤δ) (i : ℕ) :
    ‖U.derivative.coeff i‖≤δ := by
  rw [Polynomial.coeff_derivative,norm_mul]
  exact (mul_le_mul_of_nonneg_left (PadicInt.norm_le_one _) (norm_nonneg _)).trans (by simpa using h (i+1))

theorem poly_deriv_eval_norm_le (U : Polynomial Z) (δ : ℝ) (hδ : 0≤δ)
    (h : ∀ i,‖U.coeff i‖≤δ) (x : Z) : ‖U.derivative.eval x‖≤δ :=
  poly_eval_norm_le p _ δ hδ (poly_deriv_coeff_norm_le p U δ h) x

theorem scaled_coeff_small (u : Polynomial Q) (h0 : u.eval 0=0) (δ : ℝ) (hδ : 0<δ) :
    ∃ c : Q,c≠0 ∧ ‖c‖≤1 ∧ ∀ i,‖(u.comp (Polynomial.C c*Polynomial.X)).coeff i‖≤δ := by
  let B := (∑ i∈Finset.range (u.natDegree+1),‖u.coeff i‖)+1
  have hB : 0<B := by dsimp [B]; positivity
  obtain ⟨c,hc,hsmall,hc1⟩ := exists_small_padic p (δ/B) (by positivity)
  refine ⟨c,hc,hc1,?_⟩
  intro i
  rw [Polynomial.comp_C_mul_X_coeff]
  by_cases hi : i=0
  · subst i
    have hh : u.coeff 0=0 := (Polynomial.coeff_zero_eq_eval_zero _).trans h0
    simp [hh,hδ.le]
  · by_cases hd : i≤u.natDegree
    · have hco : ‖u.coeff i‖≤B := by
        have hh := Finset.single_le_sum (f:=fun i=>‖u.coeff i‖) (fun _ _=>norm_nonneg _) (Finset.mem_range.mpr (by omega : i<u.natDegree+1))
        dsimp [B]; linarith
      have hpow : ‖c‖^i≤‖c‖ := by
        obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero hi
        rw [pow_succ]
        exact (mul_le_mul_of_nonneg_right (pow_le_one₀ (norm_nonneg _) hc1) (norm_nonneg _)).trans_eq (one_mul _)
      rw [norm_mul,norm_pow]
      calc
        _ ≤ B*‖c‖ := mul_le_mul hco hpow (by positivity) hB.le
        _ ≤ δ := by rw [mul_comm]; exact (le_div_iff₀ hB).mp hsmall.le
    · rw [Polynomial.coeff_eq_zero_of_natDegree_lt (by omega),zero_mul,norm_zero]
      exact hδ.le

noncomputable def integralPoly (u : Polynomial Q) (h : ∀ i,‖u.coeff i‖≤1) : Polynomial Z :=
  ∑ i∈Finset.range (u.natDegree+1),Polynomial.C (R:=Z) (⟨u.coeff i,h i⟩ : Z)*Polynomial.X^i

theorem integralPoly_map (u : Polynomial Q) (h : ∀ i,‖u.coeff i‖≤1) :
    (integralPoly p u h).map (PadicInt.Coe.ringHom (p:=p))=u := by
  unfold integralPoly
  rw [Polynomial.map_sum]
  simp only [Polynomial.map_mul,Polynomial.map_C,Polynomial.map_pow,Polynomial.map_X]
  exact u.as_sum_range_C_mul_X_pow.symm

theorem integralPoly_coeff (u : Polynomial Q) (h : ∀ i,‖u.coeff i‖≤1) (i : ℕ) :
    ((integralPoly p u h).coeff i : Q)=u.coeff i := by
  have hh := congrArg (fun f : Polynomial Q=>f.coeff i) (integralPoly_map p u h)
  simpa [Polynomial.coeff_map] using hh

theorem integralPoly_eval (u : Polynomial Q) (h : ∀ i,‖u.coeff i‖≤1) (x : Z) :
    ((Polynomial.eval x (integralPoly p u h):Z):Q)=u.eval (x:Q) := by
  calc
    _ = ((integralPoly p u h).map (PadicInt.Coe.ringHom (p:=p))).eval (x:Q) := by
      rw [Polynomial.eval_map]
      simpa using (Polynomial.hom_eval₂ (integralPoly p u h) (RingHom.id Z) (PadicInt.Coe.ringHom (p:=p)) x)
    _ = _ := by rw [integralPoly_map]

end PrimeForms

#print axioms PrimeForms.integral_iff
#print axioms PrimeForms.padic_fraction
#print axioms PrimeForms.integral_infinite
#print axioms PrimeForms.exists_small_padic
#print axioms PrimeForms.integral_scale_vector
#print axioms PrimeForms.padic_norm_sum_le
#print axioms PrimeForms.poly_eval_norm_le
#print axioms PrimeForms.poly_deriv_coeff_norm_le
#print axioms PrimeForms.poly_deriv_eval_norm_le
#print axioms PrimeForms.scaled_coeff_small
#print axioms PrimeForms.integralPoly_map
#print axioms PrimeForms.integralPoly_coeff
#print axioms PrimeForms.integralPoly_eval
