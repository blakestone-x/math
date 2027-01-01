# Verification and priority scope

## Mathematical review
The exact 15,642-byte frozen proof received independent nonauthor mathematical PASS reviews, including separate reconstruction by two reviewers and the coordinating root. The reviews verified the even and odd Kneser walk conditions (including p=2q), rational endpoint spin/palette equivalence, junction-tree gluing with zero-probability separator events, the single parameter-column Cramer argument, mixture bound and exact rational eventual phase, and complete-graph concave envelope and both central thresholds. The proof is analytic and finite algebraic; no Lean or numerical proof is claimed. The final TeX received an independent nonauthor full mathematical fidelity check. The root coordinator made a precision-only edit to the complete-graph segment range, already proved in the audited text, then recompiled and inspected the exact output.

## Prior work
Direct source Chen–MacGillivray–Naserasr–Nasserasr arXiv:2612.50640v1 Proposition 5.1 (original odd-subdivision independence estimate) checked. Pirnazar–Ullman JGT 39(3), 2002, 201–217, exact Kneser walk criterion as quoted in Hajiabolhassan–Taherkhani arXiv:1104.4411v1 Theorem D; their Theorem 3 upper bound and known strict K10 length-three example are credited. Šámal arXiv:0911.2589v3, DMTCS 17(2), 2015, classical cubical fractional cut-covering number is credited, as are junction-tree consistency and standard LP theory.

Original novelty screening: immutable canonical main 8827cf0c, untruncated relevant category trees and latest index searched; only unrelated Naserasr exact-distance-square-root and high-girth box results. The latter manuscript was inspected. Rolling 90-day and older exact source searches and WRS public full-text index (14,457 version records; seven conjunctive searches, zero matches) yielded adjacent known ingredients but no matching exact law. This is limited search-based novelty, not external priority or peer-review acceptance.

## Exact diagnostic
Literal author JS and output replayed byte-identically with Node, exit 0:
- 2,078,544 explicit Kneser walk comparisons across p=2..10, 1≤q≤p/2, all start/end q-subsets and tested lengths 0..12.
- 1,984 complete graph cases n=3..64, odd T=1..63, exact rational arithmetic; 1,616 eventual formula checks.
- PASS, zero discrepancies. These diagnostics complement the proof and do not establish arbitrary cases alone.

## Build
Double pdfLaTeX compile, final 5 pages with no unresolved-reference or box warnings; all rendered pages inspected.

SHA-256:
- paper.tex: 9b10f95963b6ec6235f22f28fa4d66a92e7e0d71c9dbfdcdf80ac7b68daaaa73
- paper.pdf: f85cc8ec5b95c82b080667375b8823832fe5f502b69f7d709de12c12b472c4fc
- checker.js: 6d6b3b9964fd0a928a8711e36bc9922d9ab19e63f1d09b6039767cca54ef60d5
- checker-output.txt: c68ebe5f84852b622dae184616463576c130c7e825287c6ccc1a16ab7f8783c0

Release replay: Node checker reproduced output byte-for-byte, exit zero; revised pdfLaTeX second pass clean, all five pages rendered and inspected. Dated October 3, 2026–January 1, 2027 and older primary review refreshed; actual changes through 9e42366a no matching subdivision scope.
