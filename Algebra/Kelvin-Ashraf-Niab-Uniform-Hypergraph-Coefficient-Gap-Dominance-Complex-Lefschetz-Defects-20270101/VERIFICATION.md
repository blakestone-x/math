# Verification and boundaries

Two independent analytical reviewers, including fresh reconstruction of the local switching and exact incidence multiplicity count, passed the frozen hypergraph theorem, matching-degree obstruction and exponential cokernel extension. They checked minimal forbidden edges (including singleton and duplicate-edge cases), independent local repair, preservation of outside addability, preimage multiplicity and dimension inequality, as well as diagonal scaling and all-field rank-minor argument. Final typeset manuscript underwent separate fidelity review before release.

Raw author diagnostic executed in JavaScript V8. Terminal output is exactly:

```text
{"graphCount":33867,"faceCount":1277992,"coverCount":3066859,"matchCount":33867,"funcCount":200275,"rowCount":939732,"hyperCount":168,"repairChecks":9174} PASS
```

All graph masks on 1–6 labelled vertices, 168 deterministic rank-at-most-four hypergraphs of order 4–10 (including singleton/nonminimal/duplicate edges). Exact integer combinatorics. No floating-point inference. These finite checks do not establish the large-order bound, which is proven analytically.

## Prior scope
- Ashraf–Niab arXiv:2612.37463v1 Theorems 4.11 and 5.3: path/cycle cases and characteristic-zero setup; Definitions 4.5, 4.7–4.8 and Propositions 4.9–4.10 provide the signed transversal functional credited explicitly.
- Beaton–Brown arXiv:2012.11813 and Omar arXiv:2601.14494v1 (Proposition 2, Eq.2.1 and Section 4): coefficient normalization, closed-neighborhood hypergraph interpretation, and criteria for unimodality or central maximizing index. Burcroff–O'Brien arXiv:2110.00709: upper domination number and nonincreasing tail. The present uniform displaced positive tail is distinct.
- Dao–Nair arXiv:2112.09434v4, Nguyen–Tran arXiv:2310.14368v2: related squarefree-reduction and independence-complex WLP results.
- Evidence Press 10.5281/zenodo.24511988 and 10.5281/zenodo.24733204, versions 0.1.0-candidate, source checked at pinned GitHub TeX: first Section 9 repair lemma concerns non-dominating sets missing exactly one neighborhood in low-overlap near-regular constructions; second treats deep peak spacing and mode–average gaps, not uniform coefficient decay a linear distance below half. These are unrefereed claims, not externally verified here. Recent source check (rolling 90 days ending Jan. 1, 2027) and older literature search did not locate the exact theorem; this is not an exhaustive novelty certification.

No formal proof assistant certificate or external specialist review claimed. No assertion of general domination-polynomial unimodality or exact Lefschetz rank spectrum.

