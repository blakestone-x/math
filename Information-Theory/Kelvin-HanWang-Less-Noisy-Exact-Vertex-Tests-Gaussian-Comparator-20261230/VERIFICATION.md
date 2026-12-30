# Verification and limitations

## Analytic reviews

Two independent mathematical reconstructions passed the complete core, including:

- The adjoint-product characterization, affine-in-prior reduction to vertices, and necessity of finite ordered row chi-square divergences using the Riesz representation theorem.
- The all-prior posterior mean order, relative entropy and less-noisy equivalences (including the measurable-output result of Makur–Polyanskiy), boundary priors, and conditional coordinatewise comparisons for dependent input sequences.
- The uniform replacement covariance Gram formula, exact threshold monotonicity and endpoints, binary closed formula, improved sufficient strength-only bound, Gaussian likelihood-ratio product, and regular-simplex eigenvalue reductions.
- Scope and primary prior distinctions: the earlier all-prior minimax, general chi-square comparison and symmetric square vertex mechanism are credited; no priority claim is made for those.

These are independent internal proof reviews, not external peer review or formal proof-assistant certification.

## Exact finite diagnostic

Run `node verify_vertex.js`. The deterministic diagnostic uses reduced rational arithmetic with JavaScript BigInt and exact principal-minor determinants. It constructs 480 positive rational stochastic channel pairs across K = 2–4 and output sizes 2–5, alternating diagonally biased comparators. It excludes 80 singular comparator instances; of 400 invertible pairs, 260 pass every vertex test and 140 fail. For the 260 vertex-pass pairs it checks all denominator-5 grid priors: 5,760 exact tests including 4,560 boundary priors, zero violations.

The diagnostic was independently implemented and replayed. Expected output:
```
{ tested: 400, passed: 260, failed: 140, checks: 5760, boundChecks: 4560, detSkip: 80 }
```
The checker tests sufficient-direction finite examples only; it does not replace the theorem or certify the failure direction on arbitrary priors.

Checker SHA-256: `1f06ec40cd19d28a8d0940e0b85bf93e441cdcb722211ae3bbc0d579fd65fd99`.

The five-page manuscript was compiled twice without warnings or box overflows; all rendered pages were inspected.

Independent root replay of the exact checker SHA above reproduced all counts; root also compiled the identical TeX twice and inspected all five rendered pages, no undefined references or overfull warnings.
