# Verification

## Scope

Complete fixed-slow-window profiles for a fixed number of unequal macroscopic blocks, symmetric continuous exclusion with P=(1−p)H+pK, deterministic initial configurations. Dense mixed Gaussian formula, sparse finite and infinite microscopic amplitudes across divergent, finite and zero stationary overlap, and full separate extreme-sparse TV critical profile. All initial proportion boundaries permitted. These are limiting statistical distances, not pointwise convergence of densities on changing state spaces. Arbitrary-time two-amplitude scaling is not asserted in this package.

## Independent mathematical audits

Separate internal author and referee roles reconstructed the following:

- Dense profile and boundary-category merging: root and independent stitching referee, with a further independent cold reviewer.
- Diverging sparse overlap Gaussian profile: root and an independent cold reviewer, including macro/rare finite-population CLT, standardized Gram convergence, and exact amplitude.
- Finite and vanishing sparse overlap mixed Gaussian–Poisson and chi-square profile: root and independent stitching referee, including relative equilibrium factorial moments, Charlier and normalized zero-intensity factorial Gram, all-start zero-proportion block replacement, and the initial rare marked factorial bound.
- Diverging fast amplitudes and extreme-sparse full TV: root and independent cold reviewer, including the first-degree chi-square obstruction, overlap-variance separation, exact untouched-label Poisson moments, conditioned graph coupling, TV independence of slow-count submeasures, Bonferroni factorization, and zero-overlap orbit decomposition.

The extreme-sparse conditional untouched proof was independently discovered by two workers; neither author's agreement is counted as a nonauthor audit. Both root and a separate cold reviewer independently passed the result. Exact TV-only threshold is not confused with the earlier stricter joint criterion.

## Exact finite diagnostic

Run:

```sh
node verify.js
```

Expected:

```
{"cases":165,"lowerStrict":165,"upperStrict":90,"pass":true}
```

The checker uses BigInt reduced rational arithmetic, complete-graph exclusion blocks of sizes 2 through 10, all minority particle counts, all marked subset sizes, and rational values x=e^{-s/N_i} in {1/2,2/3,3/4}. It calculates exact inclusion probabilities by polynomial spectral projection interpolation at generator eigenvalues −j(N_i−j+1) and checks the isolation lower bound x^{h(N_i−h)} and negative-association upper bound [a_i/N_i+x^{N_i}(1−a_i/N_i)]^h. Actual author execution recorded all 165 as PASS, strict lower in all and strict upper in 90. This is a finite diagnostic of the key inclusion lemma, not the proof of asymptotic limits. The base companion has separate exact generator diagnostics.

## Attribution and prior

Q. Chen arXiv:2612.48357v1, model and Lemma 2.3 harmonic-inclusion projection from its linear Parseval proof; Borcea–Brändén–Liggett strong Rayleigh/negative association; Hájek finite population CLT; Hoeffding sampling comparison. Classical homogeneous Bernoulli–Laplace transient analysis Donnelly–Lloyd–Sudbury, 1994, and multivariate urn polynomial spectra and chi-square formulas, Khare–Zhou, 2009, DOI10.1214/08-AAP562. Olesker–Taylor–Schmid arXiv:2409.07900v1 already treat homogeneous matched-urn Gaussian/Poisson/coupon-collector TV profiles; Goenka–Prodromidis arXiv:2610.28550v1 treat balanced multicolour multi-urn Gaussian profiles. No novelty asserted for these established cases. The result here is the simultaneous slow/fast fixed unequal-block full configuration geometry, arbitrary initial proportions, joint TV/chi-square profiles and their exact separation.

Exact source and recent/older literature checks located related profiles but not this full mixed fixed-block classification. The canonical repository's own Griffin macroscopic unequal-urn results use simultaneous discrete-time macroscopic swaps and are distinct. The immutable base companion is commit bdb66b56186d49bd7bb5f42f3aedc76581029784. External peer review, formalization and exhaustive priority verification remain pending.
