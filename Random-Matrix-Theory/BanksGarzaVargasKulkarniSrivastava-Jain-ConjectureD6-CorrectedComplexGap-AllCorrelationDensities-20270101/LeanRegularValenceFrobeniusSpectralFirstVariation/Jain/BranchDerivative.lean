import Jain.Valence
import Mathlib.Analysis.Calculus.Deriv.Polynomial
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Complex.Basic
open Polynomial Filter Topology
namespace Jain

-- Differentiating the actual locally constant characteristic-root equation.
theorem implicit_branch_derivative (p q : ℂ[X]) (z : ℂ) (f : ℂ→ℂ) (d : ℂ)
    (hd : HasDerivAt f d z)
    (hroot : ∀ᶠ t in 𝓝 z, charEval p q t (f t)=0)
    (hsimple : charDerivative p q z (f z) ≠ 0) :
    d=branchDerivative p q z (f z) := by
  have h1 : HasDerivAt (fun t => p.eval (f t)) (p.derivative.eval (f z)*d) z :=
    (p.hasDerivAt (f z)).comp z hd
  have h2 : HasDerivAt (fun t => q.eval (f t)) (q.derivative.eval (f z)*d) z :=
    (q.hasDerivAt (f z)).comp z hd
  have h3 := h1.add ((hasDerivAt_id z).mul h2)
  have h3' : HasDerivAt (fun t => charEval p q t (f t))
      (p.derivative.eval (f z)*d+(1*q.eval (f z)+z*(q.derivative.eval (f z)*d))) z := h3
  have hzero : HasDerivAt (fun t => charEval p q t (f t)) 0 z :=
    (hasDerivAt_const z (0:ℂ)).congr_of_eventuallyEq hroot
  have he := h3'.unique hzero
  unfold branchDerivative
  apply (eq_div_iff hsimple).2
  unfold charDerivative
  linear_combination he

theorem pair_branch_is_regular (p q : ℂ[X]) (z : ℂ) (f g : ℂ→ℂ) (df dg : ℂ)
    (hf : HasDerivAt f df z) (hg : HasDerivAt g dg z)
    (hrf : ∀ᶠ t in 𝓝 z, charEval p q t (f t)=0)
    (hrg : ∀ᶠ t in 𝓝 z, charEval p q t (g t)=0)
    (hsf : charDerivative p q z (f z) ≠ 0) (hsg : charDerivative p q z (g z) ≠ 0)
    (hneq : f z ≠ g z) (hder : dg-df ≠ 0) :
    (z,f z) ∈ regularPair p q (g z-f z) := by
  have hdf := implicit_branch_derivative p q z f df hf hrf hsf
  have hdg := implicit_branch_derivative p q z g dg hg hrg hsg
  have hrf' := mem_of_mem_nhds hrf
  have hrg' := mem_of_mem_nhds hrg
  have he : f z+(g z-f z)=g z := by ring
  refine ⟨sub_ne_zero.mpr hneq.symm,hrf',?_,hsf,?_,?_⟩
  · change charEval p q z (f z+(g z-f z))=0; rw [he]; exact hrg'
  · change charDerivative p q z (f z+(g z-f z)) ≠ 0; rwa [he]
  · change branchDerivative p q z (f z+(g z-f z))-branchDerivative p q z (f z) ≠ 0
    rwa [he,←hdf,←hdg]

end Jain

#print axioms Jain.implicit_branch_derivative
#print axioms Jain.pair_branch_is_regular
