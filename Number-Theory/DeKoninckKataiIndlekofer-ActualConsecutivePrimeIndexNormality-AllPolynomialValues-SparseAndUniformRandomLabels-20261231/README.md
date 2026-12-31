# Actual consecutive-prime-index normality for all polynomial values

Two distinct random models:

- Sparse set Q, independently retaining each prime with probability \(1/\log\log p\): the full untruncated sequence \(\omega_Q(F(p_j))\) modulo every q is normal exactly when F has a factor other than t; \(\Omega_Q(F(p_j))\) is normal exactly when q is coprime to the gcd of multiplicities of all non-t factors.
- Standard independent uniform qth roots of unity at primes, extended completely multiplicatively: both sequences \(f(F(n))\) and \(f(F(p_j))\) are fully normal exactly when the gcd of q and all factor multiplicities is one.

For joint polynomial vectors, the exact factor-multiplicity matrix rank criterion governs actual prime indices (omit the factor t in the sparse model), and the exact translation-orbit Laurent rank criterion governs ordinary integer indices. The latter also suffices on any prechosen locally positive-density integer subsequence. Even in deficient-rank cases, prime-index vector laws are iid uniform on a content coset; ordinary integer-index block laws are uniform on the translated incidence subgroup, with an explicit algebraic random-process model.

These are **actual consecutive prime indices**, rather than fixed integer shifts of a common prime seed. The proof isolates private intermediate prime divisors via the actual bounded gaps and resultants, then uses conditional expectation and Efron–Stein variance. All polynomial degrees and residue moduli simultaneously; fixed prime progressions as well.

The uniform model gives qualitative all-degree full-block normality extending the quadratic random arithmetic-function setting of Indlekofer–Kátai–Klesov (2012). It does not reproduce their stronger quantitative quadratic rate or prove unthinned Liouville normality.

[Paper](manuscript.pdf) · [TeX](manuscript.tex) · [Verification](VERIFICATION.md)
