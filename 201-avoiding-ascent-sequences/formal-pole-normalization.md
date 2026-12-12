# Exact ingredients for normalizing the A202062 counting invariant

These results continue the [formal boundary and invariant criterion](formal-kernel-roots.md) and the [exact kernel-invariant calculation](exact-kernel-invariant.md). They do not yet show that the complete counting invariant has polynomial coefficients in Lean.

| File | Verified content |
| --- | --- |
| [CountingPoleAtZero.lean](CountingPoleAtZero.lean) | The genuine diagonal counting series has (B(0)=0) and ((1-z)B'(0)=z), derived directly from the labeled counting tree. |
| [MovingPoleDivision.lean](MovingPoleDivision.lean) | Synthetic division at a moving formal root preserves the rational polynomial-coefficient model, after regrouping each coefficient; in particular the factor (1-(1-z)x) can be removed when the numerator vanishes at (x=1/(1-z)). |
| [LocalKernelSwap.lean](LocalKernelSwap.lean) | Checked local kernel-root exchange at (x=1+u) with companion (1-u+O(u^2)). A regular local invariant fixed by the swap has no linear term and differs from its constant by a multiple of (u^2), over the nondegenerate field parameters in the theorem. |
| [verify_kernel_invariant_poles.py](verify_kernel_invariant_poles.py) | Exact rational pole and regular-part identities for the concrete invariant expressions with the stated symbolic (B); also replays the earlier critical-value cubic, invariance, and scaled leading terms. |

The Lean files replayed independently on standard-library Lean 4.24.0. First compile the dependencies in [the previous replay directions](formal-kernel-roots.md), then run:

~~~sh
export LEAN_PATH=.
lean LocalKernelSwap.lean
lean CountingPoleAtZero.lean
lean MovingPoleDivision.lean
python3 verify_kernel_invariant_poles.py  # requires SymPy
~~~

The SymPy checks are separate from Lean. The remaining proof obligation is to connect the exact local and rational identities to the common numerator of the actual counting invariant, prove its coefficientwise normalization in Lean, and link to the selected scalar branch.
