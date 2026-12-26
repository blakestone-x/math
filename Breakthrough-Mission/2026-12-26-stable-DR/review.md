# Evidence and open checks

26 December 2026. This is a proposed proof. The reviews below are independent passes by AI agents within the same research session. No external referee or formal proof assistant has certified the limiting argument.

**Correction of the initial search below.** The [second review](../2026-12-26-survival-limits/README.md#correction-and-literature-comparison) records earlier binary proofs proposed by Zhang and Cui and Bo Chen, which this historical report missed. It also records the subsequent end-to-end checks and manuscript corrections.

## Why this target

The [preceding probability handoff](https://github.com/blakestone-x/math/blob/c11d98f5c6b60487b26b17c7f371c291cedf7a48/Probability/Derrida-Retaux-Critical-Profile-and-Free-Energy-20261226/HANDOFF.md) identified heavy tails as a separate unresolved direction. The finite-third-moment question required a literature correction. [Kortchemski, Hexagon 2612.02330v2](https://hexagonmath.org/2612.02330v2) already reports a critical-window result in that class. The initial laws considered here have infinite tilted third moment.

Two other candidates were [the one-third conjecture for finite posets](https://arxiv.org/abs/2609.30888) and [Frankl's union-closed sets conjecture](https://arxiv.org/abs/2608.25147). The first has a recent improvement to the general lower bound. The second has new structural restrictions at low height. For the heavy-tail question we had a concrete way to bypass the missing moment and a precise predicted constant for comparison.

The search included arXiv, web-indexed mathematical manuscripts, Hexagon, GitHub and the literature listed in [the introduction](context.md). Terms included the model name with stable systems, heavy tails, Bessel profile, survival probability, infinite third moment, regular variation, discrete scaling and critical window. The closest general pure-power product result located is [Chen–Shi, Theorem 1.1](https://arxiv.org/pdf/2006.06140#page=3). Compare [Shmalo's explicit exponent-three example](https://github.com/yspennstate/derrida-retaux-critical-survival) and [the more general bracket](https://github.com/yspennstate/derrida-retaux-survival-constant). No equivalent proof was identified in this pass. Search coverage cannot establish priority.

## Mathematical review

- **Discrete to continuum.** A separate reviewer checked the exact centering, the sign in the nonlinear comparison, the record-minimum argument, dyadic domination, the early-time error, compactness and the Bessel coefficient at both exceptional indices. The bound on the nonlinear remainder now explicitly states the small-argument range.
- **Critical product.** Two reviewers noted that the broad wording of Chen–Shi Lemma 5.1 should not be used outside the critical setting. The manuscript now derives the estimate directly using the critical generating function identity. Another pass checked (P) and the extension to laws with irregular atoms.
- **Inverse argument.** The reviewer checked the sign convention, vanishing of common null spaces, integrability, the finite-endpoint problem, normal-family argument, identification via the Weyl function and removal of the time reparametrization. The external input is [Eckhardt, Kostenko and Teschl, Theorem 2.2](https://arxiv.org/pdf/1412.0277#page=4). The comparison for the scale function is required on the whole positive half-line.
- **Lattice argument.** A separate review challenged ties in the largest-input bound, the inner induction, the terminal envelope, moving boundary strips, the zero end of the limiting density and the survival normalization. A follow-up pass reviewed the dyadic shortcut and the two families of counterexamples.
- **Limits of the evidence.** No decisive flaw was reported in those passes. The proof is analytic. Component reviews can share a mistaken premise and the programs cover only finite identities and numerical consistency. Lean was unavailable in this environment. A fresh review of the final assembled statement, proof and priority is still due.

## Replay from this directory

```sh
python3 check_lattice.py
python3 check_scaling.py
OPENBLAS_NUM_THREADS=1 python3 experiment.py
pdflatex -halt-on-error paper.tex
pdflatex -halt-on-error paper.tex
```

Use Python 3.10 or later with assertions enabled. The first program uses only the standard library. The second requires mpmath. The third requires NumPy and SciPy. The paper uses a standard TeX Live installation. [Observed versions and outputs](checks.txt) are included.

The exact lattice test computes triangular prefixes of unbounded critical laws. It compares direct polynomial multiplication with the meeting-time sum. The 12 laws span two, three and four inputs and exponents 2.5, 3, 3.5 and 4. It checks 504 positive-site recursions, 16,256 distinct tuples and 2,400 tied cases in the largest-input test.

The scaling checker uses rational arithmetic for the discrete identities at 240 choices of arity, support and transform argument. It separately evaluates a monotonicity diagnostic and checks the differential equation and small-time Bessel response at high precision. The 16 numerical cases include indices 0.99, 1, 1.01 and 2. High precision alone gives no rigorous error enclosure.

The floating-point experiment uses the binary version of the initial laws in the exact checker. It reports scaled survival at 128, 512 and 2,048 generations. The padding comparison tests sensitivity to the retained prefix length. It gives no bound on error in the predicted limit. At exponent 4 the scaled value is still about 3.466 at 2,048 generations versus a proposed limit of 4. No convergence rate is claimed.

## Approaches to avoid repeating

A finite third-order Taylor coefficient need not exist. A self-similar form imposed at the start cannot exclude other subsequential limits. One convolution at a fixed time can retain lattice irregularities. Even regular variation of the truncated third moment can coexist with sparse jumps that invalidate pointwise survival. Each of these issues must be addressed before making the corresponding inference.
