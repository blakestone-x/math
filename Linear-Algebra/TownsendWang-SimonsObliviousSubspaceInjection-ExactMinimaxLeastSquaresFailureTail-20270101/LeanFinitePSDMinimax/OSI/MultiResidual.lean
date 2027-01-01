import OSI.Schur
import OSI.FiniteTail
open scoped BigOperators
namespace OSI

-- The actual simultaneous residual-column inequality in a diagonal design eigenbasis.
theorem multiple_residual {ι κ : Type*} [Fintype ι] [Fintype κ]
    {α M : ℝ} (ha : 0<α) (hM : 0 ≤ M) (c : ι→ℝ) (b : κ→ι→ℝ) (Y : κ→ℝ)
    (hc : ∀ i, 0 ≤ c i ∧ c i ≤ M)
    (H : ∀ j, diagPSD c (b j) (Y j)) :
    (∑ j,∑ i,(b j i/(α+c i))^2) ≤ loss α (min M α) (∑ j,Y j) := by
  calc
    _  ≤  ∑ j,loss α (min M α) (Y j) :=
      Finset.sum_le_sum fun j _ => diagonal_pointwise ha hM hc (H j)
    _ = _ := by unfold loss; rw [Finset.sum_mul,Finset.sum_div]

-- Actual finite pointwise PSD data for every good atom, with the two trace budgets
-- stated directly in its design eigenbasis and residual coordinates.
theorem finite_psd_tail {Ω ι : Type*} [Fintype Ω] [Fintype ι]
    (good : Finset Ω) (w M Y : Ω→ℝ) (c b : Ω→ι→ℝ)
    {α β d δ t : ℝ} (ha : 0<α) (hb : 0<β) (hd : 0<d) (ht : 0<t)
    (hδ : 0 ≤ δ) (hδ1 : δ<1)
    (hw : ∀ a, 0 ≤ w a) (hTot : ∑ a,w a=1) (hg : (∑ a∈good,w a)=1-δ)
    (hM : ∀ a∈good, 0 ≤ M a ∧ M a ≤ ∑ i,c a i)
    (hc : ∀ a∈good, ∀ i, 0 ≤ c a i ∧ c a i ≤ M a)
    (hPSD : ∀ a∈good, diagPSD (c a) (b a) (Y a))
    (hX : (∑ a∈good,w a*(∑ i,c a i)) ≤ d*β) (hY : (∑ a∈good,w a*Y a) ≤ β) :
    tailWeight w (fun a => ∑ i,(b a i/(α+c a i))^2) t  ≤ 
      δ+min (1-δ) (F α β d t) := by
  apply finite_tail good w (fun a => min (M a) α) Y _ ha hb hd ht hδ hδ1 hw hTot hg
  · intro a ha'; exact ⟨le_min (hM a ha').1 ha.le,min_le_right ..⟩
  · intro a ha'; exact psd_Y_nonneg (hPSD a ha')
  · intro a ha'; exact diagonal_pointwise ha (hM a ha').1 (hc a ha') (hPSD a ha')
  · calc
      _  ≤  ∑ a∈good,w a*(∑ i,c a i) :=
        Finset.sum_le_sum fun a ha' => mul_le_mul_of_nonneg_left
          ((min_le_left _ _).trans (hM a ha').2) (hw a)
      _  ≤  _ := hX
  · exact hY
end OSI

#print axioms OSI.multiple_residual
#print axioms OSI.finite_psd_tail
