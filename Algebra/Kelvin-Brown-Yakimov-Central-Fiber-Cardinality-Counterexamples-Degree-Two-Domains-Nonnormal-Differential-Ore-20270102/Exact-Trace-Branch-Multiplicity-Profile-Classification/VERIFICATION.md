# Verification and novelty record

**Status:** internally audited prose proof; external expert review and priority remain provisional. No formal theorem-prover verification claimed.

## Independent verification receipts

- Primary author derived the completed-center incidence argument, exact necessary-and-sufficient decomposition profile, characteristic-free split matrix-order realization, and sharp bounds. The full determinant formula was checked against Brown–Yakimov Proposition 3.5(a), Eq. (3.13), explicitly derived there from Braun's Proposition 4 proof, Eq. (9); the full characteristic polynomial follows by substituting (X-a) over (k[X]). The root independently obtained and inspected Braun's original text.
- Independent global algebra audit: FULL PASS of the flat completion and central idempotent argument, coverage of simples, distinct rows in small characteristic, sharp bounds and split realization. Independently reconstructed the profile theorem. The domain construction received further cold review, reported FULL PASS by the root.
- Independent Matroid worker: separately constructed the arbitrary-characteristic domain realization using central powers of Weyl factors and the root-of-unity quantum torus; supplied an independent algebraic proof of all required fiber properties. Cold PASS of exact paper source and checker. Exact audited SHA-256 of source: `75f8ec208541644979862763a7c00efe499c7f49f92592c426a1dda8415c8480`; exact checker SHA-256: `7ebea8abda459f8010b658d8aa19080d9876ad7136cc5185a389e551dd312c66`.
- Exact feasible triples corollary: independent Matroid subset-DP validation examined 30 ((n,s)) cases, 917 triple checks and 166,122 state transitions, as reported to the root. The combinatorial proof handles both the simple-count and dimension-sum interpretations.

## Executable exact diagnostics

The author reran the included `check_profiles.py` on the shared research computer; exit code 0, PASS. The root independently reran the same checker.

```
candidate_row_sets=818949
characteristic_pair_separations=29920
connected_profiles=318498
constructive_triple_checks=804
dimension_lists=456
enumerated_triple_checks=75
explicit_sharp_profiles=250
multi_branch_profiles=318447
polynomial_vectors=2800
rows=3492
square_equality=25
unweighted_equality=108
weighted_equality=129
PASS: n<=5, 1<=t<=5, 1<=b<=3, sorted dimensions; polynomial n<=32; explicit sharp n<=10,b<=10
```

The enumeration tests the finite combinatorial consequences, and the characteristic-polynomial checks include exponent discrimination in positive characteristic. The analytic/algebraic arguments, not finite computation, prove the infinite results.

## Sources and prior scope

- A. Braun, *An additivity principle for p.i. rings*, J. Algebra 96 (1985), 433–441, [DOI](https://doi.org/10.1016/0021-8693(85)90020-1). Proposition 4, proof Eq. (9) is the determinant formula; this is explicitly reproduced in Brown–Yakimov. No claim of novelty for the trace-ring additivity principle.
- K. A. Brown and M. T. Yakimov, *Azumaya loci and discriminant ideals*, Adv. Math. 340 (2018), 1219–1255, [DOI](https://doi.org/10.1016/j.aim.2018.10.024), [author manuscript](https://eprints.gla.ac.uk/171594/1/171594.pdf). The proposition and original Theorem 3.1(a),(d),(f) were inspected directly. The correction concerns the asserted trace-unrestricted cardinality statement in (a), not Braun's trace-closed theorem or every discriminant result.
- B. J. Müller, *Localization in non-commutative Noetherian rings*, Canad. J. Math. 28 (1976), 600–610, [DOI](https://doi.org/10.4153/CJM-1976-059-x), Theorem 7 pp. 607–608. Combined with Lenagan–Letzter's Lemma 4.2(i)–(ii), the central-fiber clique theorem already implies trace-branch incidence connectedness. The new direct completion proof is not claimed as a new connectivity theorem.
- T. H. Lenagan and E. S. Letzter, *The fundamental prime ideals of a noetherian prime PI ring*, Proc. Edinburgh Math. Soc. 33 (1990), 113–121, [DOI](https://doi.org/10.1017/S0013091500028935), §4 Proposition 4.1, Lemma 4.2 and Theorem 4.3. Direct text concerns trace links, single trace-neighborhood cardinality via module-generator count, and fundamental ideals, not the asserted arbitrary profile realization or sharp weighted branch-count classification.
- A. Braun and R. B. Warfield, *Symmetry and localization in Noetherian prime PI rings*, J. Algebra 118 (1988), 322–335, [DOI](https://doi.org/10.1016/0021-8693(88)90024-5), foundational trace linkage and localization. I. Burban and Y. Drozd, *Derived categories of nodal algebras*, J. Algebra 272 (2004), 46–94, [arXiv](https://arxiv.org/abs/math/0307060), prior order gluing ingredients. Full Braun–Warfield text was not recovered by this author; priority is provisional.
- Internal predecessor at commit `300ab588c16a146aad0fbaabec098fc9022756b0` in [degree-two domain counterexamples](https://github.com/blakestone-x/math/tree/300ab588c16a146aad0fbaabec098fc9022756b0/Algebra/Kelvin-Brown-Yakimov-Central-Fiber-Cardinality-Counterexamples-Degree-Two-Domains-Nonnormal-Differential-Ore-20270102). Explicitly credited and generalized.

Rolling 90-day search (2026-10-03 to 2027-01-02) and older literature searches on trace-center linkage, weighted branch counts, matrix orders, and decomposition profile realization did not identify an exact earlier theorem combining the four profile conditions with realization by domains in all characteristics. This is a search finding rather than a priority certificate. A final latest-main and archival overlap gate remains assigned to the root before publication.

## Rendering

Two-pass PDF compilation completed successfully using installed pdfTeX/LaTeX and a local font map with the installed Euler Fraktur Type 1 entries. Final log contained no overfull, underfull, unresolved reference, or error warnings. All ten final pages were rendered with Poppler and visually reviewed. The PDF SHA-256 is `947732edb0dee8548637b73af87d9b107bcd2261f479a2b151d6027ff7015d71`.

No GitHub changes were made by the manuscript author.


## Final release gate

January 2, 2027, 02:34 UTC: root checked the live canonical Algebra tree (3,605 entries, nontruncated) at `09a1198b473f0561b9ae80975db31a999e204b61`; the known differential-Ore and degree-two predecessors were located and credited, no exact profile-classification duplicate was located. A refreshed 90-day query for trace-ring multiplicity, central-fiber sharp bounds and trace linkage returned classical/adjacent material only. The original Braun paper was previously inspected directly, but the publisher link could not be reopened in the final check; exact determinant formula corroborated against the authors' version of Brown–Yakimov §3.5. Root reviewed the entire unchanged TeX and independently reproduced the integer checker. External priority and peer review remain provisional.
