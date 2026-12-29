# Verification record

December 29, 2026. Two nonauthor readers independently checked finite-band divergence and commutator identities, degree-by-degree matching, the high-bearing ideal, induction, coefficient grades, moment bounds and analytic truncation/cutoff. Both passed. The author and independent symbolic programs are bundled with their exact outputs; reproduce with:

    node checker.js
    node independent-checker.js

Author: 14 configurations, k=1,2 and t=4,...,10; all recursive target terms high-bearing and exactly matched. One cold audit counted 386,210 convolution contributions, 58,824 coefficient derivative terms, 6,004 residual checks and 66 paired cancellations. The bundled independent audit tested 14 configurations, 24 field/projected commutator identities, 7,658 zero-sum odd scalar terms, 173,467 coefficient frequency/symmetry checks and 472 recursive ideal-target monomials.

The full analytical proof is in manuscript.tex. PDF compiled twice from source and visual review passed across all six pages.

Prior-art gate: latest primary question MO520014 directly checked, plus current searches (2026-09-29 through 2026-12-29) for Haar U/SU trace determinant concealment and total variation, canonical repository search for determinant concealment, and earlier trace-moment and Gaussian-approximation literature credited in the manuscript. No exact stronger match found in the checked results beyond this collection's predecessors; no priority guarantee. This is a companion in the existing research folder, not a duplicate new paper. No external review, Lean formalization, or full o(N) assertion.
