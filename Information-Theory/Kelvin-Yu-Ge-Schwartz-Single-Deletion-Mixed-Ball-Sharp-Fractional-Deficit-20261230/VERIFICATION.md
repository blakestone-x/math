# Verification

**Scope:** fixed integers $q\ge3$, $q\le D\le2q-2$, asymptotic as $n\to\infty$. Sharp order $\Theta_{q,D}(n^{D-q+3/2})$, not an exact coefficient or finite maximum. The comparison polynomial is the eventual cyclic local-alignment count, not the actual cyclic ball cardinality.

## Primary dependencies
- Yu–Ge–Schwartz, [arXiv:2612.45649v1](https://arxiv.org/html/2612.45649v1), submitted December 28, 2026, latest version observed when preparing this proof.
  - Theorem 1.1 and lines 63–69: reduction from anticodes to mixed balls, leading coefficient and unique single-deletion maximizer in the stated range.
  - Equations (16)–(17): local rejection rule and bound on short competing intervals.
  - Equations (18)–(19): periodic repetition construction and short-repeat collision lower bound.
  - Lines 518–535, equation (20): local replacement comparator, valid for arbitrary same-length centers independently of extremality.
  - Lines 538–554: prior broken-period center and general-purpose collision estimate. Its exponent $D-q+2-1/q$ is sharpened here using one-deletion transitions.
- Abbasian–Mirmohseni–Nasiri Kenari, [arXiv:2410.15290v1](https://arxiv.org/html/2410.15290v1), Theorem 2 and Remark 1, gives the single-deletion double-insertion cardinality in terms of run/intersection statistics. The concluding section leaves its extrema open. This is genuine prior for $D=3$, not prior for the fractional extremal scale.
- Bar-Lev–Etzion–Yaakobi, IEEE TIT 69 (2023), 2324–2340, treats fixed-length Levenshtein radius-one balls, including binary $D=2$ outside the theorem.

## Independent internal audits

Two nonauthor analytical reviews independently passed the core and the optional polynomial argument.

1. Flagship review: checked source version, alignments with fewer edits, short-repeat inequality, periodic interval counting and injectivity of reconstructed representation pairs, the shortest interval/no opposite (q)-offset argument, both transition cases, and the reverse cyclic comparison. Separately passed polynomiality via bounded edit clusters, local-budget preservation, phase relabeling and stars-and-bars.
2. Near-term independent review: reconstructed the uniform lower bound, interval splitting, deletion/insertion balance, synchronous-copy run counts, short prefix/suffix clustering and one-deletion localization. Independently checked all boundary cluster and translation cases for the eventual polynomial. Confirmed adjacent Abbasian–Mirmohseni–Nasiri Kenari prior and its open extremal question.

Both receipts were frozen on December 30, 2026 before manuscript assembly. These are independent internal mathematical checks, not external peer review or a machine-formalized proof. No numerical experiments are represented as verification of this asymptotic statement.

## Priority and limitations
Exact source IDs, recent 90-day and older literature and available proof registries were screened before and after proof development; no matching sharp fractional-extremum result was identified. The canonical repository and internal historical work were checked for overlap. Priority is provisional, not a first-solution assertion. The source's local count, mixed-ball diameter theorem, leading asymptotic, local comparison estimates and broken cyclic center remain credited. No claims are made for more than one deletion, the case $q=2$, $D<q$, or $D\ge2q-1$; no precise fractional coefficient or exact maximizers are established.
