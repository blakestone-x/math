# Verification and source comparison

The frozen 11,922-byte proof passed two fresh independent mathematical cold audits (root and prior research lanes). They reconstructed the forced center cascade, separator isolation, exact optimum shift and L-reduction, hard/soft clause encoding and cardinality count, the auxiliary-clause multiplicity gadget, and the parity pairing proof of the line-graph deficiency identity. The four-page PDF was compiled with two clean TeX passes and visually inspected.

## Finite exact diagnostic

Run `python verify.py`. The script checks 160 exhaustive small forcing-matching/path-cycle optimum transfers (including nonperfect forcing matchings), using direct primary matching enumeration. It independently enumerates all 1,099 labelled simple graphs on one through five vertices, computes maximum matchings in their conflict graphs by exact recursion, checks the odd-edge-component deficiency formula and verifies 10,312 matching soft-clause count identities. All passed; the general proof is in the paper.

## Prior

- Kumar–Majumdar–Sharma, [arXiv:2612.38699v1](https://arxiv.org/html/2612.38699v1), actual Theorem 1 and Section 3: unweighted hardness with primary P4/P3 components and forcing components of order at most three (abstract gives the looser four), plus Lemma 1 plain feasibility via 2-SAT. These results are credited.
- [Previous exact own disjoint-P4/perfect forcing theorem](https://github.com/blakestone-x/math/blob/3cf05aad94a7820affdd72e5735ed69251f89cfa/Combinatorics/Kumar-Majumdar-Sharma-MMFG-P4-Perfect-Forcing-Matching-20261225/manuscript.md) is the explicit hardness input. The previous text was read in full and contains no single path/cycle or deficiency-parameter algorithm.
- Darmann et al., DAM159(2011)1726–1735, [DOI](https://doi.org/10.1016/j.dam.2010.12.016), actual [primary manuscript](https://optimization-online.org/wp-content/uploads/2009/10/2422.pdf) §7 Thm12: weighted matching with perfect forcing pairs, distinct from unweighted cardinality. Weighted hardness at the zero-defect parameter already follows from their even-edge primary C4/P3 construction.
- Razgon–O'Sullivan [Almost 2-SAT](https://arxiv.org/abs/0801.1300) and Sumner [Graphs with 1-factors](https://doi.org/10.1090/s0002-9939-1974-0323648-6) are classical antecedents. The present contribution is the exact reduction to Almost 2-SAT with the matching-partition deficit, not a new Almost 2-SAT or claw-free matching theorem.
- Direct repository, live WRS catalog and focused current/historical connected-path/cycle and matching-deficiency searches found no matching answer beyond the prior results explicitly distinguished above.

