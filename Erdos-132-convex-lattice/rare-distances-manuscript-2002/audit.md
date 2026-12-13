# Independent manuscript-transfer audit: Two rare distances beyond an explicit threshold

Verdict: **PASS** for the frozen paper as a presentation of the stated results, not a claim of best subsequent cutoff, novelty, proof formalization, external refereeing or all-n closure. Internal independent referee, 2026-12-13 UTC.

## Identity

- Four source files in the author's output/pdf directory: SHA256 of sorted sha256sum listing ccdc0efca469ae819281c8bc126d429558abc5226881a526732d0bb82d35a7ce
- README.md 4df23e6eefd954f7cd289ee020c65394cd88fcc51d5d32266a5e0cf7f44df34e
- rare-distances.pdf b87258688126c265d634de43928ca2f957787974704f1325f775ae6ccb7c1a0d
- rare-distances.tex e9769795effe8226a91a8870bda22f3796245f8281f93e478862158e83515858
- references.bib f52cd6df87fe57d6c250202e516c38d0c2a74119d334373f902ecd2478b22c23

The author files were not modified. A separate local copy, rebuilt with an absolute TeX format-file path, produced the same 14-page PDF byte-for-byte (447,365 bytes). Inspected the page montage, source and URL/pin structure; no clipped equations or missing pages observed. Link-target inspection is not a claim that each remote endpoint was live-tested.

## Mathematical transfer

1. Pages 2–5: the ordered anchor triples precede their pins; rank strictness and within-frame injection use this restriction. Rank spans telescope with multiplicity two. The integral upper bound for the squared weight sum has the correct direction on the unit interval left of each integer, giving normalized lower energy 3u²v/(16D³). Noncongruent frame pairs yield genuine quadratic loci with five-point uniqueness on a strictly convex chain, including the nonscalar residual case. The direct-motion comparison uses one Cauchy bound across all congruence classes and counts all center fibers, including coincident starts. The normalized square-root terms 100H²/(99u²), 21/√u, 1/u, 2/√v match 1989.
2. Page 6: the 15/16+ε application uses fixed 0<ε<1/16 and D≤Cn; it invokes 1799 with δ=2ε, not at the endpoint. It is independent of the numerical result and does not claim to be the later two-anchor argument.
3. Pages 7–8: assuming at most one rare length, the positive distance count is ≤n/2 and second length is rich. The second-distance host union has >2n/3 sites. Either the diameter-end class supplies the projected long arc, or the nonactive class does via the unit cut or the no-cut matching (1974), removal of at most 100 assignments and the open complement estimate (1968). The needed chain size u+v+2 ≤ n/6−58 leaves the stated margins. The cutoff n≥10^36 and H≤n/25600 give incompatible >0.000999 and <0.000980 normalized bounds.
4. Pages 9–11: 1596 §2 is used only at K=1, Q=15, with 2^96·15^6 <10^36. The one-versus-two target comparison is split at 0.65 of maximum shell mass; each chosen target has >n/40000 sites. The angular grid count is 4t+8, with rank/plane multiplicity two and the affine quadruple test confined to unmatched pairs. Figure 2 has cos(y)=cos(x)/2+3/8 for the displayed radii. Relative sums ≤1.347+0.17+0.425=1.942 or ≤1.279+4·0.17/1.65²+0.425<1.954 are both strictly below 1.99. No numerical threshold in this passage relies on a hidden asymptotic constant.
5. Pages 12–13 are an alternative proof guide to 1984, not a standalone new proof or finite-cutoff input. The coarse block telescoping repeats each run only in its own strip, dimension is fixed before n, and the motion and 1978 shift arguments are cited. Davis is credited as previous, stronger work for that alternative scope.
6. Page 14 and README: independently cold-ran all three packet checkers and matched their output and hashes. Diagnostics concern triangular weight arithmetic (4,753 checks), ordered open-arc triples (547,512), and finite grids (19,956), not a numerical exhaustive proof. SHA256 of theorem.md / verify.py / replay.txt concatenations: 1989 417154cf68382b85e11c3ea4f186ef5ae376c525cf17b80dca1a7f2720e28783; 1990 a9675bd0a564f78539f702ed03910f7aab31f661f56d96e33b73e461be4215af; 1992 c710f0105dea1f77bad845bad20bd1b478f39b1e77aee50f8885d347facbb8c6.

The PDF proves the earlier 10^36 threshold; README points out the later 10^24 result as separate work. Newer thresholds should be announced separately, not attributed to this PDF.
