import Jain.Charpoly
import Jain.BranchDerivative
open scoped Matrix
open Polynomial Filter Topology
namespace Jain

theorem entry_charEval {n : ℕ} (M : Matrix (Fin n) (Fin n) ℂ) (a b : Fin n) (z ell : ℂ) :
    (entryShift M a b z).charpoly.eval ell =
      charEval M.charpoly (cofactorPolynomial M a b) z ell := by
  rw [affine_charpoly]
  simp [charEval]

-- Actual regular holomorphic local eigenvalue branches of a one-entry matrix perturbation.
def actualFiber {n : ℕ} (M : Matrix (Fin n) (Fin n) ℂ) (a b : Fin n) (w : ℂ) : Set (ℂ × ℂ) :=
  {r | ∃ (f g : ℂ → ℂ) (df dg : ℂ),
    f r.1=r.2 ∧ g r.1=r.2+w ∧ w ≠ 0 ∧
    HasDerivAt f df r.1 ∧ HasDerivAt g dg r.1 ∧ dg-df ≠ 0 ∧
    (∀ᶠ t in 𝓝 r.1, (entryShift M a b t).charpoly.eval (f t)=0) ∧
    (∀ᶠ t in 𝓝 r.1, (entryShift M a b t).charpoly.eval (g t)=0) ∧
    (entryShift M a b r.1).charpoly.derivative.eval r.2 ≠ 0 ∧
    (entryShift M a b r.1).charpoly.derivative.eval (r.2+w) ≠ 0}

theorem char_derivative_eval {n : ℕ} (M : Matrix (Fin n) (Fin n) ℂ) (a b : Fin n) (z ell : ℂ) :
    (entryShift M a b z).charpoly.derivative.eval ell =
      charDerivative M.charpoly (cofactorPolynomial M a b) z ell := by
  rw [affine_charpoly,derivative_add,derivative_mul]
  simp [charDerivative]

theorem actualFiber_subset {n : ℕ} (M : Matrix (Fin n) (Fin n) ℂ) (a b : Fin n) (w : ℂ) :
    actualFiber M a b w ⊆ regularPair M.charpoly (cofactorPolynomial M a b) w := by
  intro r hr
  obtain ⟨f,g,df,dg,hf,hg,hw,hfd,hgd,hder,hfr,hgr,hfs,hgs⟩ := hr
  simp_rw [entry_charEval] at hfr hgr
  rw [char_derivative_eval] at hfs hgs
  have hneq : f r.1 ≠ g r.1 := by rw [hf,hg]; exact fun he => hw (by linear_combination -he)
  have hfs' : charDerivative M.charpoly (cofactorPolynomial M a b) r.1 (f r.1) ≠ 0 := by rwa [hf]
  have hgs' : charDerivative M.charpoly (cofactorPolynomial M a b) r.1 (g r.1) ≠ 0 := by rwa [hg]
  have H := pair_branch_is_regular M.charpoly (cofactorPolynomial M a b) r.1 f g df dg
    hfd hgd hfr hgr hfs' hgs' hneq hder
  simp [hf,hg] at H
  exact (show (r.1,r.2)=r from Prod.eta r) ▸ H

theorem actual_regular_valence {n : ℕ} (M : Matrix (Fin n) (Fin n) ℂ) (a b : Fin n) (w : ℂ) :
    (actualFiber M a b w).Finite ∧ (actualFiber M a b w).ncard ≤ 2*n-2 := by
  obtain ⟨hF,hC⟩ := one_entry_regular_valence M a b w
  have hsub := actualFiber_subset M a b w
  exact ⟨hF.subset hsub,(Set.ncard_le_ncard hsub hF).trans hC⟩
end Jain

#print axioms Jain.entry_charEval
#print axioms Jain.char_derivative_eval
#print axioms Jain.actualFiber_subset
#print axioms Jain.actual_regular_valence
