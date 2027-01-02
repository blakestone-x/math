# Verification record

**Status:** Complete prose proof, independently internally audited; external review and originality priority remain provisional. No Lean formalization is claimed.

## Mathematical audits

The exact frozen candidate, 14,462 bytes, received three complete independent mathematical checks on 2027-01-02 UTC:
- Root mathematical reconstruction: PASS. Separable splitting, inner tangent via dual-number conjugation, Amitsur coefficient closure, finite-field determinant derivative arguments, each of the three matrix-order constructions, normalization in characteristic p, and Peirce-product obstruction.
- Binary lane cold audit: FULL PASS. No mathematical correction requested.
- Matroid lane cold audit: FULL PASS. In particular the finite coefficient ring follows using words of bounded length at most the PI degree in finitely many module generators; ordinary determinants in characteristic two differentiate to zero because transpose-paired contributions coincide. All three explicit pinches and the idempotent-fixing inner correction were independently checked.

The final manuscript preserves those proofs. Editorial changes spell out precise normality and split-prime-order scope and annotate adjacent prior bibliography. No new theorem was added after audits. These are internal independent reasoning checks, not external expert acceptance.

## Prior and nonduplication

- Braun, J. Algebra 96 (1985), 433–441, and Amitsur's universal matrix characteristic-polynomial formula are credited.
- Brown–Yakimov 2018, arXiv:1702.04305v4, §3.8(a), is direct contextual source. No explicit numbered open conjecture is claimed.
- Brown–Yakimov, Poisson Trace Orders, IMRN 2024 (4), 2965–2998, DOI 10.1093/imrn/rnad086, Theorems 3.1–3.2, C and 4.2: normal-center reduced trace compatibility, derivation stability and base change. Existing splitting-field argument explicitly attributed.
- Nguyen–Trampel–Yakimov, arXiv:1603.02585, §3.7–3.10: determinant stability mechanisms; finite-field no-interpolation treatment is given, not claimed as the sole new result.
- Brown–Gordon Poisson-order definition and Poisson-core context are credited.
- Kaledin, arXiv:math/0310173v1, Theorem 1.5, published 2009 DOI 10.1134/S008154380901009X, proves characteristic-zero Poisson normalization. The positive-characteristic normalization counterexample deliberately does not contradict this. Direct primary text and exact bibliographic record verified.
- Internal predecessor: entry 1364, Complete-Corrected-No-Trace-Closure-Discriminant-Framework at immutable commit 2515151ee0d48ee21401bc397996bee5d3dde4c8. The corrected Azumaya and branch-minimum trace-rank contraction assertions are invoked, not claimed anew.
- Final live canonical main gate: f56fbb5871c46190e6f3f52fe47d5babb39d2586. Full recursive Algebra tree verified untruncated (3,887 entries); exact #1364 parent folder listing includes earlier arithmetic/Loewy/scheme-transfer/valuation companions but no Poisson trace ring lift or contracted-Poisson-discriminant result. Global tree was truncated (47,672 entries), hence not asserted exhaustive; relevant complete Algebra tree was used. Initial live/index-archive gate and final targeted 90-day (October 3, 2026–January 2, 2027) plus older primary literature searches found adjacent prior, not exact coefficient-ring/three-obstruction formulation. Priority provisional.
- No domain transfer of the Poisson structure is claimed; counterexamples are split PI orders. Main positive theorem covers all fields and arbitrary prime affine PI orders finite over actual center.

## Exact build

Final paper.tex SHA256 bc40573a55fdaa6049a4f1ff98c27ba7bdbcdcdf7e195424386ab97278120c16 (20,924 bytes).
Final paper.pdf SHA256 1146432630d5f975ab66bd4cb1969286776574e7034c1ff76b6ba713c710c710.

Compiled twice using pdfTeX 1.40.26 with the available TeX Live 2025 prebuilt pdflatex format; six letter pages. Second pass reports no warnings, overfull or underfull boxes. Rendered all six pages and visually inspected final contact sheet; no clipped text or broken formula layout. Rebuild in normal TeX Live using:
```sh
pdflatex -interaction=nonstopmode -halt-on-error paper.tex
pdflatex -interaction=nonstopmode -halt-on-error paper.tex
```
The manuscript is mathematical evidence; no numerical experiment, code checker, or formal Lean verification is substituted for its proofs.
