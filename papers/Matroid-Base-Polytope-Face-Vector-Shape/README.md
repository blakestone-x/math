# Integrated review: matroid base-polytope non-unimodality

**Prior-formula attribution:** [Zixuan He, *Face and flag enumeration for split matroid independence polytopes*, 8 December 2026, WRS-P004375-v1](https://worldresearchstate.com/research/papers/WRS-P004375/v/1/) ([DOI](https://doi.org/10.5281/zenodo.24958899)), Theorem 2, already gives connected split independence-polytope face enumeration. Credit He for that prior formula where used in the profile arguments. The two earlier He face-enumeration manuscripts do not themselves answer Question 3.4 on non-unimodality; the concrete geometric and connectivity results here retain provisional priority. See [exact prior-art correction](../Ferroni-Schroeter-Face-Enumeration/PRIORITY-CORRECTION.md).

This single paper consolidates the strongest results from the Ferroni–Schröter Question 3.4 workstream. It is a human-review draft rather than a submitted or peer-reviewed publication.

## Results

1. Sharp minimum sizes in the **full sparse-paving class**: first log-concavity failure at 44 elements; first unimodality failure at 46 elements. The lower bounds use exact finite rational certificates, not enumeration of matroids.
2. An explicit integer-representable 47-element, rank-22, 22-connected sparse paving matroid with two strict peaks (dimensions 17 and 20).
3. For any fixed p ≥ 2, arbitrary large integer-representable matroids with p separated interior peaks and connectivity proportional to size N, with any fixed proportion below 1/(2(p+2)).
4. For infinitely many N, integer-representable examples with simultaneous connectivity and number of peaks at least c√N for some absolute c > 0. No optimality claim.

The latter two use analytic face-profile and concentration proofs; they allow flat peak blocks with strictly lower neighbors. The explicit examples have strict peaks. Theorems concern geometric faces, not the independent-set f-vector, Whitney numbers, Ehrhart h*, or tropical subdivision face vectors.

## Reproduce

Node 18 or later, no dependencies:

```sh
node sparse-paving-face-vector-sharp-minimal-sizes-exact-checker-0224.js
node real-representable-nonunimodal-exact-checker-0218.js
```

Expected terminal line: PASS (both). Full outputs included. The first checks 226,916 bounded rational polygons, 11,688 quadratics, and the n=44/n=46 witnesses; the second checks the n=47 subset-sum count and six face values. Math and source scopes were independently cold-audited internally, including the integrated proof and individual component proofs (receipts included). This does not constitute external peer review or complete formal verification.

## Source and distinction

Original question and exact sparse-paving face formula: Ferroni–Schröter, *Face enumeration for split matroid polytopes*, Combinatorics, Probability and Computing 34 (2025), 528–544, https://doi.org/10.1017/S0963548325000021, Question 3.4 and Corollary 2.10. Earlier rank-two disconnected sparse-paving classification credited to Ferroni–Jochemko–Schröter, arXiv:2106.08183. Standard rank-polytope and probabilistic methods credited in the manuscript.

## Human-review checklist

- Read the 12-page integrated PDF; the independently audited individual notes remain available as historical components.
- Review the exact theorem scopes (sparse-paving minimal sizes are not global matroid minima; asymptotic peak plateaus allowed).
- Replay both programs; record the output. The underlying matrix determinants are symbolic interpolation proofs, not numerical tests.
- Request external referee-style mathematical review, especially the profile and slice argument, before making priority claims.
- Compare fresh literature against the named question and related 0/1-polytope and fixed-field subproblems.
- Confirm authorship, AI-use disclosure, categories and ancillary-file requirements before any external submission. No external submission, contact, prize claim or public announcement is undertaken by this package.


- [Integrated 12-page paper](Matroid-Base-Polytope-Nonunimodality-Sharp-Thresholds-Quantitative-Connectivity-Integrated-Review-0231.pdf)
- [LaTeX](Matroid-Base-Polytope-Nonunimodality-Sharp-Thresholds-Quantitative-Connectivity-Integrated-Review-0231.tex) · [independent integrated audit](Matroid-Base-Polytope-Nonunimodality-Sharp-Thresholds-Quantitative-Connectivity-Integrated-Cold-Audit-0231.md)
- [Original connected sparse paving counterexample](../../Matroid-Theory/Nonunimodal-Matroid-Base-Polytope-Face-Vectors-0205/README.md), [sharp threshold proofs](../../Matroid-Theory/Sparse-Paving-Sharp-Minimum-Sizes-Face-Vector-Failures-0224/README.md) and [quantitative theorem](../../Matroid-Theory/Square-Root-Many-Peaks-Integer-Matroids-0227/README.md).
