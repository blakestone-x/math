import ShiftedTableau
import StableAlternant
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Instances.Matrix
import Mathlib.Topology.Algebra.Monoid
import Mathlib.Topology.Order.DenselyOrdered
import Mathlib.Tactic.Continuity
namespace GindikinContinuity
noncomputable section
open Polynomial Matrix GindikinRemainder GindikinDeterminant
open scoped BigOperators Topology
open Filter Set
theorem coeff_mul_cont (F G : ℝ→PowerSeries ℝ)
    (hF : ∀ n, Continuous (fun x=>PowerSeries.coeff n (F x)))
    (hG : ∀ n, Continuous (fun x=>PowerSeries.coeff n (G x))) (n : ℕ) :
    Continuous (fun x=>PowerSeries.coeff n (F x*G x)) := by
  simp_rw [PowerSeries.coeff_mul]
  exact continuous_finset_sum _ (fun k _=>(hF k.1).mul (hG k.2))

theorem coeff_inv_cont (F : ℝ→PowerSeries ℝ) (hc : ∀ x,(F x).constantCoeff=1)
    (hF : ∀ n, Continuous (fun x=>PowerSeries.coeff n (F x))) (n : ℕ) :
    Continuous (fun x=>PowerSeries.coeff n (F x)⁻¹) := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    have heq : (fun x=>PowerSeries.coeff n (F x)⁻¹) = (fun x=>if n=0 then 1 else -∑ k ∈ Finset.antidiagonal n, if k.2<n then PowerSeries.coeff k.1 (F x)*PowerSeries.coeff k.2 (F x)⁻¹ else 0) := by
      funext x
      rw [PowerSeries.coeff_inv,hc,inv_one,neg_mul,one_mul]
    rw [heq]
    by_cases hn : n=0
    · simp only [if_pos hn]
      exact continuous_const
    · simp only [if_neg hn]
      apply Continuous.neg
      apply continuous_finset_sum
      intro k hk
      by_cases h : k.2<n
      · simp only [if_pos h]
        exact (hF k.1).mul (ih k.2 h)
      · simp only [if_neg h]
        exact continuous_const

theorem alphabet_factor_coeff_cont (f : ℝ→ℝ) (hf : Continuous f) (n : ℕ) :
    Continuous (fun x=>PowerSeries.coeff n (ps (1-C (f x)*X))) := by
  simp only [ps,Polynomial.coe_sub,Polynomial.coe_one,Polynomial.coe_mul,Polynomial.coe_C,Polynomial.coe_X,
    map_sub,PowerSeries.coeff_one,PowerSeries.coeff_C_mul,PowerSeries.coeff_X]
  exact continuous_const.sub (hf.mul continuous_const)

theorem alphabet_product_coeff_cont (b : ℝ→ℕ→ℝ) (hb : ∀ i,Continuous (fun x=>b x i))
    (m n : ℕ) :
    Continuous (fun x=>PowerSeries.coeff n (ps ((alphabetPoly (b x) m).reflect m))) := by
  induction m generalizing n with
  | zero =>
    simp only [alphabet_reverse,Finset.range_zero,Finset.prod_empty,ps,Polynomial.coe_one]
    exact continuous_const
  | succ m ih =>
    simp_rw [alphabet_reverse,Finset.prod_range_succ]
    have hh : (fun x=>PowerSeries.coeff n (ps ((∏ i ∈ Finset.range m,(1-C (b x i)*X))*(1-C (b x m)*X)))) =
      (fun x=>PowerSeries.coeff n (ps (∏ i ∈ Finset.range m,(1-C (b x i)*X))*ps (1-C (b x m)*X))) := by
      funext x; simp only [ps,Polynomial.coe_mul]
    rw [hh]
    apply coeff_mul_cont
    · intro k
      simpa only [alphabet_reverse] using ih k
    · exact alphabet_factor_coeff_cont _ (hb m)

theorem hInt_cont (a b : ℝ→ℕ→ℝ) (ha : ∀ i,Continuous (fun x=>a x i))
    (hb : ∀ i,Continuous (fun x=>b x i)) (M N : ℕ) (k : ℤ) :
    Continuous (fun x=>hInt (a x) (b x) M N k) := by
  unfold hInt
  by_cases hk : 0≤k
  · simp only [if_pos hk,hSeries]
    apply coeff_mul_cont
    · exact alphabet_product_coeff_cont a ha M
    · intro n
      apply coeff_inv_cont
      · intro x
        exact refl_const_one _ (alphabet_monic _ _) _ (alphabet_degree _ _)
      · exact alphabet_product_coeff_cont b hb N
  · simp only [if_neg hk]
    exact continuous_const

theorem JT_det_cont (a b : ℝ→ℕ→ℝ) (ha : ∀ i,Continuous (fun x=>a x i))
    (hb : ∀ i,Continuous (fun x=>b x i)) (M l m : ℕ) (lam : Fin l→ℕ) :
    Continuous (fun x=> (JacobiTrudi (a x) (b x) M l m lam).det) := by
  apply Continuous.matrix_det
  apply continuous_pi
  intro i
  apply continuous_pi
  intro j
  exact hInt_cont a b ha hb M (l+m) ((lam i:ℤ)-i.val+j.val)
end
end GindikinContinuity
namespace GindikinPositivity
open GindikinTableau GindikinRemainder GindikinDeterminant GindikinContinuity
open scoped Topology
open Filter Set
noncomputable section
def ClassicalAlternantTableauFormula (a : ℕ→ℝ) (M l m : ℕ) (lam : Fin l→ℕ) : Prop :=
  ∀ b : ℕ→ℝ, Function.Injective (fun i : Fin (l+m)=>b i.val) →
    (EvalCols l m b (altCols a M l m (partitionExponents l m lam))).det/(VandDesc l m b).det =
      factorialTableau lam a M (fun i : Fin (l+m)=>b i.val)

theorem distinct_schur_positive (a b : ℕ→ℝ) (M l m d : ℕ) (lam : Fin l→ℕ)
    (hl : 0<l) (hshape : Antitone lam) (hlam : ∀i,0<lam i) (hd : l≤d)
    (hN : M+d-1≤l+m) (hb : ∀i : Fin (l+m),0≤b i.val)
    (hord : Antitone (fun i : Fin (l+m)=> b i.val))
    (hshift : ∀k (_hk:k<M) (hi:k+d-1<l+m), a k≤b (⟨k+d-1,hi⟩ : Fin (l+m)).val)
    (hbinj : Function.Injective (fun i : Fin (l+m)=>b i.val))
    (hclassic : ClassicalAlternantTableauFormula a M l m lam) :
    0≤(JacobiTrudi a b M l m lam).det := by
  have hM : M≤m+1 := by omega
  have h := stable_partition_quotient a b M l m hl hM lam hlam hbinj
  rw [hclassic b hbinj] at h
  rw [←h]
  exact factorial_tableau_nonneg hshape hd hN a _ hb hord hshift

def perturb (N : ℕ) (b : ℕ→ℝ) (eps : ℝ) (i : ℕ) : ℝ :=
  b i+eps*((N:ℝ)-i)

theorem perturbed_injective (b : ℕ→ℝ) (N : ℕ) {eps : ℝ} (heps : 0<eps)
    (hord : Antitone (fun i : Fin N=>b i.val)) :
    Function.Injective (fun i : Fin N=>perturb N b eps i.val) := by
  intro i j h
  by_contra hne
  rcases lt_or_gt_of_ne hne with hij|hji
  · have hb := hord hij.le
    have hi : (i.val:ℝ) < j.val := by exact_mod_cast hij
    have hmul : 0<eps*((j.val:ℝ)-i.val) := mul_pos heps (sub_pos.mpr hi)
    unfold perturb at h
    nlinarith
  · have hb := hord hji.le
    have hi : (j.val:ℝ) < i.val := by exact_mod_cast hji
    have hmul : 0<eps*((i.val:ℝ)-j.val) := mul_pos heps (sub_pos.mpr hi)
    unfold perturb at h
    nlinarith

theorem perturbed_antitone (b : ℕ→ℝ) (N : ℕ) {eps : ℝ} (heps : 0≤eps)
    (hord : Antitone (fun i : Fin N=>b i.val)) : Antitone (fun i : Fin N=>perturb N b eps i.val) := by
  intro i j hij
  have hb := hord hij
  have hi : (i.val:ℝ) ≤ j.val := by exact_mod_cast hij
  have hmul : 0≤eps*((j.val:ℝ)-i.val) := mul_nonneg heps (sub_nonneg.mpr hi)
  unfold perturb
  nlinarith

theorem perturbed_ge (b : ℕ→ℝ) (N : ℕ) {eps : ℝ} (heps : 0≤eps) {i : ℕ} (hi : i<N) :
    b i≤perturb N b eps i := by
  have h : (i:ℝ)≤N := by exact_mod_cast hi.le
  unfold perturb
  linarith [mul_nonneg heps (sub_nonneg.mpr h)]

theorem shifted_schur_positive (a b : ℕ→ℝ) (M l m d : ℕ) (lam : Fin l→ℕ)
    (hl : 0<l) (hshape : Antitone lam) (hlam : ∀i,0<lam i) (hd : l≤d)
    (hN : M+d-1≤l+m) (hb : ∀i : Fin (l+m),0≤b i.val)
    (hord : Antitone (fun i : Fin (l+m)=> b i.val))
    (hshift : ∀k (_hk:k<M) (hi:k+d-1<l+m), a k≤b (⟨k+d-1,hi⟩ : Fin (l+m)).val)
    (hclassic : ClassicalAlternantTableauFormula a M l m lam) :
    0≤(JacobiTrudi a b M l m lam).det := by
  let f : ℝ→ℝ := fun eps=>(JacobiTrudi a (perturb (l+m) b eps) M l m lam).det
  have hcont : Continuous f := by
    apply JT_det_cont (fun _=>a) (perturb (l+m) b) (fun _=>continuous_const)
    intro i
    unfold perturb
    exact continuous_const.add (continuous_id.mul continuous_const)
  have hf : ∀ eps : ℝ,0<eps→0≤f eps := by
    intro eps heps
    exact distinct_schur_positive a _ M l m d lam hl hshape hlam hd hN
      (fun i=>(hb i).trans (perturbed_ge b _ heps.le i.isLt))
      (perturbed_antitone b _ heps.le hord)
      (fun k hk hi=>(hshift k hk hi).trans (perturbed_ge b _ heps.le hi))
      (perturbed_injective b _ heps hord) hclassic
  haveI : NeBot (𝓝[Set.Ioi (0:ℝ)] 0) := nhdsWithin_Ioi_neBot le_rfl
  have hh : 0≤f 0 := by
    apply ge_of_tendsto (hcont.continuousAt.continuousWithinAt : Tendsto f (𝓝[Set.Ioi (0:ℝ)] 0) (𝓝 (f 0)))
    filter_upwards [self_mem_nhdsWithin] with eps heps
    exact hf eps heps
  have he : perturb (l+m) b 0=b := by funext i; simp [perturb]
  simpa [f,he] using hh
end
end GindikinPositivity
namespace GindikinPositivity
open GindikinTableau GindikinRemainder GindikinDeterminant GindikinContinuity
open scoped BigOperators Topology
open Filter Set
noncomputable section

theorem factorial_tableau_cont {l N : ℕ} (lam : Fin l→ℕ) (a : ℕ→ℝ) (M : ℕ) (b : ℝ→Fin N→ℝ)
    (hb : ∀i,Continuous (fun x=>b x i)) :
    Continuous (fun x=>factorialTableau lam a M (b x)) := by
  classical
  unfold factorialTableau
  apply continuous_finset_sum
  intro T hT
  unfold weight
  exact continuous_finset_prod _ (fun u hu=>(hb (T u)).sub continuous_const)

theorem shifted_factorial_identity (a b : ℕ→ℝ) (M l m : ℕ) (lam : Fin l→ℕ)
    (hl : 0<l) (hM : M≤m+1) (hlam : ∀i,0<lam i)
    (hord : Antitone (fun i : Fin (l+m)=>b i.val))
    (hclassic : ClassicalAlternantTableauFormula a M l m lam) :
    (JacobiTrudi a b M l m lam).det=factorialTableau lam a M (fun i : Fin (l+m)=>b i.val) := by
  let f : ℝ→ℝ := fun eps=>(JacobiTrudi a (perturb (l+m) b eps) M l m lam).det
  let g : ℝ→ℝ := fun eps=>factorialTableau lam a M (fun i : Fin (l+m)=>perturb (l+m) b eps i.val)
  have hfc : Continuous f := by
    apply JT_det_cont (fun _=>a) (perturb (l+m) b) (fun _=>continuous_const)
    intro i
    unfold perturb
    exact continuous_const.add (continuous_id.mul continuous_const)
  have hgc : Continuous g := by
    apply factorial_tableau_cont
    intro i
    unfold perturb
    exact continuous_const.add (continuous_id.mul continuous_const)
  haveI : NeBot (𝓝[Set.Ioi (0:ℝ)] 0) := nhdsWithin_Ioi_neBot le_rfl
  have heq : f =ᶠ[𝓝[Set.Ioi (0:ℝ)] 0] g := by
    filter_upwards [self_mem_nhdsWithin] with eps heps
    have hinj := perturbed_injective b _ heps hord
    have hh := stable_partition_quotient a (perturb (l+m) b eps) M l m hl hM lam hlam hinj
    rw [hclassic _ hinj] at hh
    exact hh.symm
  have hh := tendsto_nhds_unique
    ((hfc.continuousAt.continuousWithinAt : Tendsto f (𝓝[Set.Ioi (0:ℝ)] 0) (𝓝 (f 0))))
    ((hgc.continuousAt.continuousWithinAt : Tendsto g (𝓝[Set.Ioi (0:ℝ)] 0) (𝓝 (g 0))).congr' heq.symm)
  have he : perturb (l+m) b 0=b := by funext i; simp [perturb]
  simpa [f,g,he] using hh
theorem tilted_JT_positive (a b : ℕ→ℝ) (M l m d : ℕ) (lam : Fin l→ℕ)
    (hl : 0<l) (hshape : Antitone lam) (hlam : ∀i,0<lam i) (hd : l≤d)
    (hN : M+d-1≤l+m) (hb : ∀i : Fin (l+m),0≤b i.val)
    (ha : ∀ i<M,0≤a i)
    (hord : Antitone (fun i : Fin (l+m)=> b i.val))
    (hshift : ∀k (_hk:k<M) (_hi:k+d-1<l+m), a k≤b (k+d-1))
    {L : ℝ} (hL : 0≤L)
    (hclassic : ClassicalAlternantTableauFormula (fun i=>GindikinTilt.tilt L (a i)) M l m lam) :
    0≤(JacobiTrudi (fun i=>GindikinTilt.tilt L (a i)) (fun i=>GindikinTilt.tilt L (b i)) M l m lam).det := by
  exact shifted_schur_positive _ _ M l m d lam hl hshape hlam hd hN
      (fun i=>GindikinTilt.tilt_nonneg hL (hb i))
      (GindikinTilt.tilt_antitone hL _ hb hord)
      (fun k hk hi=>GindikinTilt.tilt_order hL (ha k hk) (hshift k hk hi)) hclassic
end
end GindikinPositivity

#print axioms GindikinContinuity.coeff_mul_cont
#print axioms GindikinContinuity.coeff_inv_cont
#print axioms GindikinContinuity.alphabet_factor_coeff_cont
#print axioms GindikinContinuity.alphabet_product_coeff_cont
#print axioms GindikinContinuity.hInt_cont
#print axioms GindikinContinuity.JT_det_cont
#print axioms GindikinPositivity.distinct_schur_positive
#print axioms GindikinPositivity.perturbed_injective
#print axioms GindikinPositivity.perturbed_antitone
#print axioms GindikinPositivity.perturbed_ge
#print axioms GindikinPositivity.shifted_schur_positive
#print axioms GindikinPositivity.factorial_tableau_cont
#print axioms GindikinPositivity.shifted_factorial_identity
#print axioms GindikinPositivity.tilted_JT_positive
