import FoldCert
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Algebra.InfiniteSum.NatInt
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Push

namespace FoldAnalytic
noncomputable section
open Finset
open scoped BigOperators

def logTerm (m j : ℕ) : ℝ := 2*(1/(2*(j:ℝ)+1))*(1/(2*(m:ℝ)-1))^(2*j+1)
def logRatio (m : ℕ) : ℝ := Real.log ((m:ℝ)/((m:ℝ)-1))

theorem logTerm_nonneg (m j : ℕ) (hm:2≤m) : 0≤logTerm m j := by
  have hm' : (2:ℝ)≤m := by exact_mod_cast hm
  unfold logTerm
  have hb : 0<2*(m:ℝ)-1 := by linarith
  positivity

theorem logTerm_hasSum (m : ℕ) (hm:2≤m) : HasSum (logTerm m) (logRatio m) := by
  have hm' : (2:ℝ)≤m := by exact_mod_cast hm
  have ha : 0<(m:ℝ)-1 := by linarith
  have hh := Real.hasSum_log_one_add_inv ha
  have hfun : logTerm m = (fun j : ℕ => (2 : ℝ) * (1 / (2 * j + 1)) * (1 / (2*((m:ℝ)-1)+1)) ^ (2*j+1)) := by
    funext j
    unfold logTerm
    rw [show 2*((m:ℝ)-1)+1=2*(m:ℝ)-1 by ring]
  rw [hfun]
  have he : (m:ℝ)/((m:ℝ)-1)=1+((m:ℝ)-1)⁻¹ := by field_simp; ring
  rw [logRatio,he]
  exact hh

theorem log_partial_lower (m : ℕ) (hm:2≤m) :
    (∑ j∈range 8,logTerm m j)≤logRatio m := by
  have hh:=logTerm_hasSum m hm
  rw [←hh.tsum_eq]
  exact hh.summable.sum_le_tsum _ (fun j _=>logTerm_nonneg m j hm)

theorem log2_tail_majorant (j : ℕ) :
    logTerm 2 (j+8)≤(2/(17*3^17):ℝ)*(1/9:ℝ)^j := by
  unfold logTerm
  push_cast
  have hden : (17:ℝ)≤2*((j:ℝ)+8)+1 := by nlinarith [show (0:ℝ)≤j from Nat.cast_nonneg _]
  have h0 : (0:ℝ)<2*((j:ℝ)+8)+1 := by positivity
  have hfrac : (1:ℝ)/(2*((j:ℝ)+8)+1)≤1/17 := (div_le_div_iff₀ h0 (by positivity)).2 (by linarith)
  have hp : (1/(2*(2:ℝ)-1))^(2*(j+8)+1)=((1/3:ℝ)^17)*(1/9:ℝ)^j := by
    rw [show 2*(j+8)+1=17+2*j by omega,pow_add,pow_mul]
    norm_num
  rw [hp]
  calc
    _ ≤ 2*(1/17:ℝ)*((1/3:ℝ)^17*(1/9:ℝ)^j) :=
      mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hfrac (by norm_num)) (by positivity)
    _ = _ := by ring

theorem log2_upper :
    Real.log 2≤(∑ j∈range 8,logTerm 2 j)+2/(17*3^17*(1-(1/3:ℝ)^2)) := by
  have hh := logTerm_hasSum 2 (by decide)
  have hs : Summable (fun j=>logTerm 2 (j+8)) := (summable_nat_add_iff 8).2 hh.summable
  have hg := (hasSum_geometric_of_lt_one (by norm_num : (0:ℝ)≤1/9) (by norm_num : (1/9:ℝ)<1)).mul_left (2/(17*3^17):ℝ)
  have ht := hs.tsum_le_tsum log2_tail_majorant hg.summable
  rw [hg.tsum_eq] at ht
  have he := hh.summable.sum_add_tsum_nat_add 8
  rw [hh.tsum_eq] at he
  norm_num [logRatio] at he
  linarith

#print axioms logTerm_nonneg
#print axioms logTerm_hasSum
#print axioms log_partial_lower
#print axioms log2_tail_majorant
#print axioms log2_upper

def massTerm (m j : ℕ) : ℝ := 1/(((j:ℝ)+2)*((m:ℝ)*((j:ℝ)+2)-1))
def mass (m : ℕ) : ℝ := ∑' j,massTerm m j
def baseMass : ℝ := ∑' j : ℕ,1/((j:ℝ)+2)^2
def gain (i : ℕ) : ℝ := logRatio (i+2)*mass (i+2)

theorem massTerm_nonneg (m j : ℕ) (hm:2≤m) : 0≤massTerm m j := by
  have hm' : (2:ℝ)≤m := by exact_mod_cast hm
  have hj : (0:ℝ)≤j := Nat.cast_nonneg _
  have hb : 0<(m:ℝ)*((j:ℝ)+2)-1 := by nlinarith
  unfold massTerm
  positivity

theorem massTerm_bound (m j : ℕ) (hm:2≤m) :
    massTerm m j≤(2/(m:ℝ))*(1/((j:ℝ)+2)^2) := by
  have hm' : (2:ℝ)≤m := by exact_mod_cast hm
  have hj : (0:ℝ)≤j := Nat.cast_nonneg _
  have hu : 0<(j:ℝ)+2 := by positivity
  have hm0 : 0<(m:ℝ) := by linarith
  have hb : 0<(m:ℝ)*((j:ℝ)+2)-1 := by nlinarith
  have ht : (m:ℝ)*((j:ℝ)+2)/2≤(m:ℝ)*((j:ℝ)+2)-1 := by nlinarith
  unfold massTerm
  calc
    _ ≤ 1/(((j:ℝ)+2)*((m:ℝ)*((j:ℝ)+2)/2)) :=
      div_le_div_of_nonneg_left (by norm_num) (by positivity) (mul_le_mul_of_nonneg_left ht hu.le)
    _ = _ := by field_simp

theorem baseMass_summable : Summable (fun j : ℕ=>1/((j:ℝ)+2)^2) := by
  have hs := (Real.summable_one_div_nat_pow (p:=2)).2 (by decide)
  have hh := (summable_nat_add_iff 2).2 hs
  simpa [Nat.cast_add] using hh

theorem mass_summable (m : ℕ) (hm:2≤m) : Summable (massTerm m) :=
  Summable.of_nonneg_of_le (fun j=>massTerm_nonneg m j hm) (fun j=>massTerm_bound m j hm)
    (baseMass_summable.mul_left (2/(m:ℝ)))

theorem mass_nonneg (m : ℕ) (hm:2≤m) : 0≤mass m := tsum_nonneg (fun j=>massTerm_nonneg m j hm)

theorem mass_bound (m : ℕ) (hm:2≤m) : mass m≤(2/(m:ℝ))*baseMass := by
  have h := (mass_summable m hm).tsum_le_tsum (fun j=>massTerm_bound m j hm)
    (baseMass_summable.mul_left (2/(m:ℝ)))
  rw [tsum_mul_left] at h
  exact h

theorem logRatio_nonneg (m : ℕ) (hm:2≤m) : 0≤logRatio m := by
  have hm' : (2:ℝ)≤m := by exact_mod_cast hm
  unfold logRatio
  apply Real.log_nonneg
  apply (le_div_iff₀ (by linarith : 0<(m:ℝ)-1)).2
  linarith

theorem logRatio_bound (m : ℕ) (hm:2≤m) : logRatio m≤2/(m:ℝ) := by
  have hm' : (2:ℝ)≤m := by exact_mod_cast hm
  have hm0 : 0<(m:ℝ) := by linarith
  have hb : 0<(m:ℝ)-1 := by linarith
  have h := Real.log_le_sub_one_of_pos (div_pos hm0 hb)
  unfold logRatio
  calc
    _ ≤ (m:ℝ)/((m:ℝ)-1)-1 := h
    _ = 1/((m:ℝ)-1) := by field_simp; ring
    _ ≤ _ := (div_le_div_iff₀ hb hm0).2 (by linarith)

theorem gain_nonneg (i : ℕ) : 0≤gain i :=
  mul_nonneg (logRatio_nonneg (i+2) (by omega)) (mass_nonneg (i+2) (by omega))

theorem gain_bound (i : ℕ) : gain i≤(4*baseMass)*(1/((i:ℝ)+2)^2) := by
  have hM : 0≤baseMass := tsum_nonneg (fun j=>by positivity)
  have hh := mul_le_mul (logRatio_bound (i+2) (by omega)) (mass_bound (i+2) (by omega))
    (mass_nonneg (i+2) (by omega)) (by positivity : 0≤2/((i+2:ℕ):ℝ))
  unfold gain
  exact hh.trans (by push_cast; field_simp; ring_nf; rfl)

theorem gain_summable : Summable gain :=
  Summable.of_nonneg_of_le gain_nonneg gain_bound (baseMass_summable.mul_left _)

#print axioms massTerm_nonneg
#print axioms massTerm_bound
#print axioms baseMass_summable
#print axioms mass_summable
#print axioms mass_nonneg
#print axioms mass_bound
#print axioms logRatio_nonneg
#print axioms logRatio_bound
#print axioms gain_nonneg
#print axioms gain_bound
#print axioms gain_summable

theorem cast_exactEll (m : ℕ) (hm:2≤m) :
    (FoldCert.exactEll m:ℝ)=∑ a∈range 8,logTerm m a := by
  unfold FoldCert.exactEll
  push_cast
  apply Finset.sum_congr rfl
  intro a ha
  unfold logTerm
  rw [Nat.cast_sub (by omega : 1≤2*m)]
  push_cast
  have h0 : (0:ℝ)<2*(m:ℝ)-1 := by
    have hh : (2:ℝ)≤m := by exact_mod_cast hm
    linarith
  have h1 : (0:ℝ)<2*(a:ℝ)+1 := by positivity
  rw [div_pow,one_pow]
  field_simp

theorem exactEll_real_nonneg (m : ℕ) (hm:2≤m) : 0≤(FoldCert.exactEll m:ℝ) := by
  rw [cast_exactEll m hm]
  exact Finset.sum_nonneg (fun a _=>logTerm_nonneg m a hm)

theorem exactInner_real_nonneg (m : ℕ) : 0≤(FoldCert.exactInner m:ℝ) := by
  exact_mod_cast FoldCert.exactInner_nonneg m

theorem exactInner_real_lower (m : ℕ) (hm:2≤m) : (FoldCert.exactInner m:ℝ)≤mass m := by
  have hS : (0:ℝ)<FoldCert.S := by norm_num [FoldCert.S]
  have hfin : (FoldCert.exactInner m:ℝ)≤∑ j∈range 1000,massTerm m j := by
    unfold FoldCert.exactInner FoldCert.inner
    push_cast
    rw [div_eq_mul_inv,Finset.sum_mul]
    apply Finset.sum_le_sum
    intro j hj
    let d := (j+2)*(m*(j+2)-1)
    have hd : 0<d := by
      dsimp [d]
      have hb : 2≤m*(j+2) := by
        have hh := Nat.mul_le_mul hm (show 1≤j+2 by omega)
        omega
      exact Nat.mul_pos (by omega) (by omega)
    have hd' : (0:ℝ)<d := by exact_mod_cast hd
    change (((FoldCert.S/d:ℕ):ℝ)/FoldCert.S)≤massTerm m j
    have he : (d:ℝ)=((j:ℝ)+2)*((m:ℝ)*((j:ℝ)+2)-1) := by
      unfold d
      have hmj : 1≤m*(j+2) := by
        have hh := Nat.mul_le_mul hm (show 1≤j+2 by omega)
        omega
      rw [Nat.cast_mul,Nat.cast_sub hmj]
      push_cast
      ring
    unfold massTerm
    rw [←he]
    apply (div_le_div_iff₀ hS hd').2
    have h := Nat.div_mul_le_self FoldCert.S d
    simpa using (show (((FoldCert.S/d:ℕ):ℝ)*(d:ℝ))≤(FoldCert.S:ℝ) by exact_mod_cast h)
  exact hfin.trans ((mass_summable m hm).sum_le_tsum _ (fun j _=>massTerm_nonneg m j hm))

theorem upperLogTwo_real_bound : Real.log 2≤(FoldCert.upperLogTwo:ℝ) := by
  unfold FoldCert.upperLogTwo
  push_cast
  rw [cast_exactEll 2 (by decide)]
  exact log2_upper

theorem explicit_constant_bound_from_certificate (hcert : FoldCert.upperLogTwo -
    (∑ i∈range 99, FoldCert.exactInner (i+2)*FoldCert.exactEll (i+2)) < (13:ℚ)/100) :
    Real.log 2-(∑' i,gain i)<(13:ℝ)/100 := by
  have hc : (FoldCert.upperLogTwo:ℝ)-
      (∑ i∈range 99, (FoldCert.exactInner (i+2):ℝ)*(FoldCert.exactEll (i+2):ℝ)) < (13:ℝ)/100 := by
    have hh : ((FoldCert.upperLogTwo - (∑ i∈range 99,FoldCert.exactInner (i+2)*FoldCert.exactEll (i+2)):ℚ):ℝ) < (((13:ℚ)/100):ℝ) := by exact_mod_cast hcert
    push_cast at hh
    exact hh
  have hsum : (∑ i∈range 99,(FoldCert.exactInner (i+2):ℝ)*(FoldCert.exactEll (i+2):ℝ))≤∑' i,gain i := by
    refine le_trans (Finset.sum_le_sum (fun i _=>?_)) (gain_summable.sum_le_tsum _ (fun i _=>gain_nonneg i))
    have hl := log_partial_lower (i+2) (by omega)
    rw [←cast_exactEll (i+2) (by omega)] at hl
    have hi := exactInner_real_lower (i+2) (by omega)
    unfold gain
    rw [mul_comm (logRatio _)]
    exact mul_le_mul hi hl (exactEll_real_nonneg (i+2) (by omega)) (mass_nonneg (i+2) (by omega))
  linarith [upperLogTwo_real_bound]

#print axioms cast_exactEll
#print axioms exactEll_real_nonneg
#print axioms exactInner_real_nonneg
#print axioms exactInner_real_lower
#print axioms upperLogTwo_real_bound
#print axioms explicit_constant_bound_from_certificate


theorem explicit_constant_bound : Real.log 2-(∑' i,gain i)<(13:ℝ)/100 :=
  explicit_constant_bound_from_certificate FoldCert.explicit_rational_certificate

#print axioms explicit_constant_bound

end
end FoldAnalytic
