# Five shared coordinates: coincident axial markers

A strict partial result toward Jarry–Bolduc's positive-basis cosine-measure conjecture (Conjecture 2.6, [arXiv:2612.30920v1](https://arxiv.org/abs/2612.30920)). In the exact normalized Gale class with simplex extreme rows and five nonextreme occurrences, if all five axial minima can be selected from at most four distinct crossing groups, then the polar squared radius satisfies `R² > Σ d_i² + 15.001`, for arbitrary positive residual group dimensions.

The proof compresses three separate singleton crossing groups into one scalar aggregate, retains a rigorous weighted trace inequality, and completes five rational interval trees. One-group exclusion is analytical. All five computed charts are independently replayed.

- `paper.tex`: mathematical manuscript.
- `coincident-checker.js`: first four charts, run explicitly with indices 0–3.
- `aggregate-checker.js`: final chart, run without arguments.
- `VERIFICATION.md`: exact replay and scope.

The five-distinct actual-cutter case and other deficit-five Gale branches remain open in this work. This is not a complete size-(2n-5) theorem. It extends the [complete deficit-four predecessor](https://github.com/blakestone-x/math/tree/224ca3004ac5d9205786226519b369f6862f7e9b). Older centered cone-volume results of Liu and Schejter, and the prior canonical Gale reduction, are credited in the manuscript.

[Manuscript PDF](paper.pdf) · [TeX](paper.tex) · [Verification](VERIFICATION.md)
