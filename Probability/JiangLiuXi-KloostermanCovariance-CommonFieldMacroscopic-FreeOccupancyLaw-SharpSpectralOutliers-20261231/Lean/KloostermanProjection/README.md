# Common-field Kloosterman projection: exact finite-field proof

This is the deterministic arithmetic core of the common-field Kloosterman sample covariance theorem, motivated by Jiang–Liu–Xi arXiv:2612.01584v1. The source studies a distinct-prime model; the common-field projection is a different model. The module uses actual Mathlib finite fields (`Field F`, `Fintype F`) and additive characters `AddChar F R`, with a nontrivial character supplied as in the mathematical theorem. Arithmetic identities are general over field codomains; the normalized matrix theorem assumes characteristic zero, and real matrices follow from actual complex characters.

## Checked results

* Additive character orthogonality, reciprocal change of variable and zero-frequency sums, with actual finite sums. `raw` is the unnormalized Kloosterman sum L(a)=Σ_{w≠0} ψ(w⁻¹+aw); `raw_original` proves equality with Σ_{u≠0} ψ(u+a/u).
* `two_product_fourier` proves exactly Σ_b L(a+b)L(a′+b)ψ(−hb)=qΣ_{w≠0,h}ψ(w⁻¹+(h−w)⁻¹+(a−a′)w+a′h). This is the two-pole phase identity, not an assumption. At h=0, `raw_two_products` proves q(qδ_{aa′}−1). The row sums vanish.
* `U_gram`, `W_orthogonal` give literal matrix U Uᵀ=I−J/q and W Wᵀ=I, where U=L(a+b)/q and W=U+J/q (the Lean definition J is already normalized). `char_norm`, `char_conj`, and `raw_real` prove from finite additive order that each complex character value has norm 1, its conjugate is its value at the negative, and L is real. `Kreal`, `Ureal`, `Wreal` implement the actual paper's real square-root normalization; `Wreal_orthogonal` and `Wreal_symm` are real matrix statements.
* For arbitrary finite column set S, `projection` is Wreal diag(1_S) Wrealᵀ. `projection_idempotent` and `projection_symmetric` prove that it is a real orthogonal projection.
* `fourier_completion` proves additive Fourier inversion summed over S for arbitrary functions, and `completed_two_products` and `completed_error` give exact arithmetic completion for the two-product sums. `exact_centered_projection` proves the explicit centered projection entry formula with the zero-mode constant cancellation and the two rank-one cross terms. `centered_projection_bound` gives a general finite norm inequality in terms of upper bounds A for raw sums and B for nonzero-frequency pole sums.
* `wiener_projection_bound` proves the source entry estimate (C A(S)+4)/√q, with A(S)=q⁻¹Σ_h|Σ_{b∈S}ψ(hb)|, conditional only on the two classical Weil estimates |L(x)|≤2√q and |poleSum(h)|≤C√q for h≠0. No estimate of this kind is assumed in the preceding exact identities.

Weil's character-sum bound, the rational-function pole argument establishing its applicability, finite-field nontrivial-character existence, the asymptotic freeness and Poisson occupancy probability arguments, rank convergence, and the free-compression law remain in the prose paper. No formalization of those results is claimed.

## Reproduce

Use Lean 4.30.0-rc1 (commit 714601ba) and built Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2. Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean ./build.sh`. Fresh source build and independent import-only checker compare 39 reports verbatim, reject warnings, errors, and nonstandard axioms. Author source build exited 0 with exactly 39 reports, standard axioms only; no admissions or native_decide.
