# Source and verification notes

## Source and priority (2026-12-31)

Bonamy, Dvořák, Michel and Mikšaník, [arXiv:2601.15082v1](https://arxiv.org/html/2601.15082v1), lines 53–61, define domination tied to 2-independence and pose Problem 2. The general characterization is not claimed; the present result addresses all fixed-boxicity classes and general prescribed orthant range spaces. The source treats sparse monotone classes, not this dense geometric family.

The geometric orthant set-cover problem itself is studied by Bringmann, Kisfaludi-Bak, Pilipczuk and van Leeuwen, [ESA 2019 paper 26](https://doi.org/10.4230/LIPIcs.ESA.2019.26), with prior complexity and approximation results. Classical LP duality, Erdős–Szekeres, Ramsey's theorem and finite-VC set-cover theory are ingredients. The new asserted scope is the polynomial relation to pair packing in arbitrary fixed dimension, not fractional covering rounding in isolation.

Low-dimensional context is explicitly credited: Ene–Har-Peled–Raichel, [arXiv:1107.2949](https://arxiv.org/abs/1107.2949), Theorem 3.11/Corollary 4.5 in the current arXiv preprint, establish constant-factor fractional packing rounding for selected halfspaces in R³ subject to point capacities. Har-Peled–Kaplan–Sharir–Smorodinsky, [arXiv:1410.3154](https://arxiv.org/abs/1410.3154), Theorem 2.1, establish linear-size halfspace epsilon-nets in R³. A rank-exponential incidence representation turns 3D orthant systems and their transposes into 3D halfspace systems, giving the linear bound from these established results. The Chen–Pach–Szegedy–Tardos 2009 Delaunay independence theorem and Tomon 2026 result give unbounded ratios for prescribed orthants in dimensions ≥4 via an exact pair-rectangle embedding; this is not claimed as a first discovery.

Focused author/source, historical and 90-day searches for orthant packing–transversal bounds, domination tied to 2-independence in fixed boxicity, and the exact source identifier did not locate the general fixed-dimensional polynomial bound. Direct AIRR5012/WRS14045 exact source and scope scans returned no matching result. The user repository's source-identifier and phrase searches likewise returned no matching prior proof. The 2011 packing paper's planar rectangle rounding is bicriterion (capacity two), so is not a strict pair-packing bound.

## Verification and scope

Two mathematical reconstructions checked the normalized fractional optimum, collision probability, conditioning on at most D coordinate witnesses, sampling union bound, weak multidimensional monotone subsequence including ties, Ramsey estimate, weighted dual-grid rounding at cumulative-probability jumps, and relative box-graph incidence. The proof covers finite labelled multisets and arbitrary prescribed finite range families covering the point set, including repeated geometric coordinates. Empty ground sets are separately trivial. The phase statement in low dimensions is derived from credited established results. The theorem's polynomial constants are explicit but not optimal.

## Reproduction

Run `python3 check.py` (standard library). The program exhaustively enumerates small tied cumulative weight systems and tests random labelled point supports and positive integer weights in dimensions 1–6, using exact integer mass comparisons to check quantile losses, preservation of heavy orthant incidence, and the coordinate-max witness property. Expected output:

```
PASS quantile_queries=99072; heavy=21159; witness_cases=3000
```

These finite diagnostics are supplemental; the proof is analytical and does not rely on them. Compile `manuscript.tex` with `pdflatex` twice.
