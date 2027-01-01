import EntGame.Clip
open scoped BigOperators
namespace EntGame
noncomputable section
open Classical
variable {D T P : Type*} [Fintype D]
variable (g : Game D T P)
def HighCertificate (H : Finset D) (tau : T→P) (h : D→ℝ) (lamPlus : ℝ) : Prop :=
  (∀ t,tau t∈g.maxMoves t) ∧ ∀ i∈H,∀ t∈g.minMoves i,
    lamPlus*Real.exp (h i)≤∑ j∈H,g.weight (tau t) j*Real.exp (h j)
def LowCertificate (H : Finset D) (sigma : D→T) (k : D→ℝ) (lamMinus : ℝ) : Prop :=
  (∀ i,sigma i∈g.minMoves i) ∧ ∀ i∉H,∀ p∈g.maxMoves (sigma i),
    (∀ j∈H,g.weight p j=0) ∧
    (∑ j∈Finset.univ\H,g.weight p j*Real.exp (k j))≤lamMinus*Real.exp (k i)
def lowerVector (H : Finset D) (h : D→ℝ) (R : ℝ) (i : D) := if i∈H then h i else -R
def upperVector (H : Finset D) (k : D→ℝ) (R B : ℝ) (i : D) := if i∈H then 0 else -R+B+k i
omit [Fintype D] in
theorem lower_bounds {H : Finset D} {h : D→ℝ} {R B : ℝ}
    (hR : 0≤R) (hB : B≤R) (hh : ∀ i∈H,-B≤h i ∧ h i≤0) (i : D) :
    -R≤lowerVector H h R i ∧ lowerVector H h R i≤0 := by
  by_cases hi : i∈H
  · simp [lowerVector,hi]; exact ⟨by linarith [(hh i hi).1],(hh i hi).2⟩
  · simp [lowerVector,hi,hR]
omit [Fintype D] in
theorem upper_bounds {H : Finset D} {k : D→ℝ} {R B : ℝ}
    (hR : 0≤R) (hB : B≤R) (hh : ∀ i∉H,-B≤k i ∧ k i≤0) (i : D) :
    -R≤upperVector H k R B i ∧ upperVector H k R B i≤0 := by
  by_cases hi : i∈H
  · simp [upperVector,hi,hR]
  · simp [upperVector,hi]; exact ⟨by linarith [(hh i hi).1],by linarith [(hh i hi).2]⟩
theorem lower_subsolution {H : Finset D} {tau : T→P} {h : D→ℝ}
    {R B alpha lam lamPlus : ℝ} (hR : 0≤R) (hB : B≤R)
    (ha : 0≤alpha) (_ha1 : alpha≤1) (hlam : 0<lam) (hplus : lam≤lamPlus)
    (hh : ∀ i∈H,-B≤h i ∧ h i≤0) (hc : HighCertificate g H tau h lamPlus) :
    ∀ i,lowerVector H h R i≤clipped g R alpha (Real.log lam) (lowerVector H h R) i := by
  intro i
  by_cases hi : i∈H
  · have hb : h i+Real.log lam≤bellman g (fun j=>(1-alpha)*lowerVector H h R j) i := by
      apply Finset.le_inf'
      intro t ht
      have hrow : lam*Real.exp (h i)≤row g (tau t) (fun j=>(1-alpha)*lowerVector H h R j) := by
        calc
          _ ≤ lamPlus*Real.exp (h i) := mul_le_mul_of_nonneg_right hplus (Real.exp_nonneg _)
          _ ≤ ∑ j∈H,g.weight (tau t) j*Real.exp (h j) := hc.2 i hi t ht
          _ ≤ ∑ j∈H,g.weight (tau t) j*Real.exp ((1-alpha)*lowerVector H h R j) := by
            apply Finset.sum_le_sum
            intro j hj
            apply mul_le_mul_of_nonneg_left _ (g.weight_nonneg _ _)
            apply Real.exp_le_exp.mpr
            rw [lowerVector,if_pos hj]
            nlinarith [mul_nonpos_of_nonneg_of_nonpos ha (hh j hj).2]
          _ ≤ _ := Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ H)
            (fun j _ _ => mul_nonneg (g.weight_nonneg _ _) (Real.exp_nonneg _))
      have hs := Real.log_le_log (mul_pos hlam (Real.exp_pos _)) hrow
      rw [Real.log_mul hlam.ne' (Real.exp_ne_zero _),Real.log_exp,add_comm] at hs
      exact hs.trans (Finset.le_sup' (fun p => score g p (fun j=>(1-alpha)*lowerVector H h R j)) (hc.1 t))
    have hv : lowerVector H h R i = h i := if_pos hi
    have hclip : clip R (h i)=h i := clip_of_mem (by linarith [(hh i hi).1]) (hh i hi).2
    calc
      lowerVector H h R i = clip R (h i) := hv.trans hclip.symm
      _ ≤ _ := clip_mono R (by linarith : h i≤bellman g (fun j=>(1-alpha)*lowerVector H h R j) i-Real.log lam)
  · rw [lowerVector,if_neg hi]
    exact (clip_bounds hR _).1
theorem upper_supersolution {H : Finset D} {sigma : D→T} {k : D→ℝ}
    {R B alpha lam lamMinus : ℝ} (hR : 0≤R) (hB : B≤R)
    (ha : 0≤alpha) (_ha1 : alpha≤1) (hlamMinus : 0<lamMinus)
    (hmargin : alpha*R≤Real.log lam-Real.log lamMinus)
    (hk : ∀ i∉H,-B≤k i ∧ k i≤0) (hc : LowCertificate g H sigma k lamMinus) :
    ∀ i,clipped g R alpha (Real.log lam) (upperVector H k R B) i≤upperVector H k R B i := by
  intro i
  by_cases hi : i∈H
  · rw [upperVector,if_pos hi]
    exact (clip_bounds hR _).2
  · have hb : bellman g (fun j=>(1-alpha)*upperVector H k R B j) i ≤
          -R+B+k i+Real.log lamMinus+alpha*R := by
      refine (Finset.inf'_le _ (hc.1 i)).trans ?_
      apply Finset.sup'_le
      intro p hp
      have hcp := hc.2 i hi p hp
      have hrow : row g p (fun j=>(1-alpha)*upperVector H k R B j)≤
          Real.exp (-R+B+alpha*R)*(lamMinus*Real.exp (k i)) := by
        unfold row
        have hsum : (∑ j∈Finset.univ\H,g.weight p j*Real.exp ((1-alpha)*upperVector H k R B j))=
            ∑ j : D,g.weight p j*Real.exp ((1-alpha)*upperVector H k R B j) := by
          apply Finset.sum_subset (Finset.sdiff_subset)
          intro j _ hj
          have hjH : j∈H := by by_contra h; exact hj (Finset.mem_sdiff.mpr ⟨Finset.mem_univ j,h⟩)
          simp [hcp.1 j hjH]
        rw [← hsum,← mul_assoc]
        calc
          _ ≤ ∑ j∈Finset.univ\H, g.weight p j*(Real.exp (-R+B+alpha*R)*Real.exp (k j)) := by
            apply Finset.sum_le_sum
            intro j hj
            have hjH := (Finset.mem_sdiff.mp hj).2
            apply mul_le_mul_of_nonneg_left _ (g.weight_nonneg _ _)
            rw [← Real.exp_add]
            apply Real.exp_le_exp.mpr
            rw [upperVector,if_neg hjH]
            have hh : 0≤B+k j := by linarith [(hk j hjH).1]
            nlinarith [mul_nonneg ha hh]
          _ = Real.exp (-R+B+alpha*R)*∑ j∈Finset.univ\H,g.weight p j*Real.exp (k j) := by
            rw [Finset.mul_sum]
            apply Finset.sum_congr rfl
            intro j _
            ring
          _ ≤ _ := by rw [mul_assoc]; exact mul_le_mul_of_nonneg_left hcp.2 (Real.exp_nonneg _)
      have hs := Real.log_le_log (row_pos g p _) hrow
      rw [Real.log_mul (Real.exp_ne_zero _) (mul_ne_zero hlamMinus.ne' (Real.exp_ne_zero _)),
        Real.log_mul hlamMinus.ne' (Real.exp_ne_zero _),Real.log_exp,Real.log_exp] at hs
      unfold score
      linarith
    have hv : upperVector H k R B i=-R+B+k i := if_neg hi
    have hbd := upper_bounds hR hB hk i
    have hclip : clip R (upperVector H k R B i)=upperVector H k R B i := clip_of_mem hbd.1 hbd.2
    calc
      clipped g R alpha (Real.log lam) (upperVector H k R B) i ≤ clip R (upperVector H k R B i) := by
        apply clip_mono
        rw [hv]
        linarith
      _ = _ := hclip
end
end EntGame

#print axioms EntGame.HighCertificate
#print axioms EntGame.LowCertificate
#print axioms EntGame.lowerVector
#print axioms EntGame.upperVector
#print axioms EntGame.lower_bounds
#print axioms EntGame.upper_bounds
#print axioms EntGame.lower_subsolution
#print axioms EntGame.upper_supersolution
