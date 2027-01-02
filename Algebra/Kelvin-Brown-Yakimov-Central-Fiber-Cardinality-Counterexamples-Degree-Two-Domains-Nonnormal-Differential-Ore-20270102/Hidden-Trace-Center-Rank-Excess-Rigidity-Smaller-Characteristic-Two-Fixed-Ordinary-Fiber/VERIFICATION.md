# Verification receipt

## Frozen proof and audits

- Rank-excess proof note: 15,825 bytes, independently cold-audited by coupled and fixed-surface workers, both PASS, and reviewed by lead. The theorem is unconditional in the finite prime PI order scope, arbitrary characteristic. Audit checked rank-one relation line, trace additivity, minimal row generators, unimodular functional, localization, generic characteristic-polynomial division and the transpose regular action. Reviewer-required correction limits generalized matrix identities to symbolic identities in generic characteristic which specialize; standard polynomial (s_{2e}) and geometric monic degree-(e) annihilator are valid after any residue extension.
- Smaller degree-two construction proof note: 13,482 bytes; independent cold coupled and fixed-surface PASS, lead mathematical PASS. Audits checked full scalar mixtures, parity/colon tests, monomial survival of (ds_i) and (db\lambda), exact (K_6\ltimes k^h), constant table and square-zero matrix quotient.
- Final integrated original TeX: 29,272 bytes, SHA256 `327cb03888bc6ffcbd387ca41dc1bb8258d2f18a1e2f566cf8bf797de38c822f`. Two independent final fidelity PASS including the explicit coefficient-length bound from the degree-(m) monic annihilator and the symmetric polynomial of all ordered (n)-tuples of its roots. The lead separately reviewed both core proofs. No external peer review.
- Typesetting-only correction: `split`→`aligned` on a displayed two-column identity (two environment names only, +4 bytes). Independent final reviewer and lead requested exact scope clarification after the first condition of Theorem 1: "In this discrepancy case, after any extension..." (+26 bytes). No other edits between the audited 29,272-byte source and final 29,302-byte source, verified by literal replacements. Final SHA256 `f9658027a8fd83cafb8a84b71eb9ecb37dd69979db99668e14f635807d76ee89`.
- All source claims preserve the distinction between (B) and (D), rank and ordinary generator counts, branch-local vs original fiber, generic characteristic and residue characteristic. No minimality claim between lower bound 6 and upper bound 20 in degree two, no bound for all rank excesses at least two, no generic multiplicativity assertion for arbitrary lifted relation actions.

## Reproducible checks

Ran `python3 check.py` on (h=1,2,3,4), all nonnegative total-degree grades through six, independently deriving the original and actual scalar intersections from exact binary matrix-span ranks. A dimension computation confirms no omitted polynomial mixtures within the bounded spaces. Results:

- 4,209 candidate scalar monomials for each scalar intersection; 8,418 membership tests across both.
- 480 trace, determinant and determinant polarization checks.
- 144 full constant-algebra product checks, 108 bounded coefficient-fiber product checks, and 128 bounded actual-fiber product checks.
- All four constant algebras have degree dimensions [1,1,2,2,0,0,0] (total 6). The residue matrix coefficient algebra has dimension 6 and image span rank 10, giving square-zero module dimension 14.
- Every ordinary fiber dimension 20; every coefficient fiber length 6; actual lengths 7,8,9,10 equal (6+h).

The checker is exact finite supporting evidence only, not proof for all h or of the rank-excess theorem. The general algebraic proof is in the manuscript. No Lean formalization claimed.

`check.py` SHA256 `359e796a7a04d56ee502f9106c8be112b76c6fc0b98c58228329fe89fe01cabf`, `check.json` SHA256 `cae0a6de6dff9b5ee0cdb4fe85d29570db4f2c2ba1433621b2e27cb9f51d5897`. Replay must match exact output.

## Typesetting

pdfTeX 1.40.26, two final successful passes, 9 pages, no warning/overfull messages in final run. All pages rendered with Poppler and visually inspected. Final PDF SHA256 `38e0e60650d92f6c9ca5eeab5226ec3554bac33f849f4c9b63d5e0a8b5ce4610`. The build uses the standard LaTeX article, geometry, AMS and hyperref packages. `pdflatex paper.tex` twice is a normal TeX Live reproduction path.

## Source and novelty gate

Live main checked `bbb74b178def7f6a93fd6088a0c5922c34f3b27d` (January 2 18:14:47 UTC); its intervening Fathom results were unrelated. Prior degree-two example immutable `cce4e34a5adf5991b959b0e30a578ffef66814cd` and all modular degrees at least three immutable `6a5ab444203fbad0a330ca985e6314a716369a93`. Both are credited rather than counted anew. The new theorem improves the dimension-28 upper example to 20 and the lower obstruction from rank to rank+1 in all characteristics.

Rolling October 4, 2026 through January 2, 2027 and older searches included "PI algebras trace ring center free module summand rank one relation minimal generators ordinary central fiber", "order PI trace center coefficient center rank one syzygy minimal number generators", and "rank one syzygy finite algebra free summand unital algebra trace minimal generator number trace ring PI order generator excess". Independent source comparison and lead second gate found adjacent classical results, no matching exact theorem in the searched record. Primary references: Brown–Yakimov, [arXiv:1702.04305](https://arxiv.org/abs/1702.04305); Lindo, [arXiv:1603.08576](https://arxiv.org/abs/1603.08576), Prop. 2.8(iii); Chenevier [arXiv:0809.0415](https://arxiv.org/abs/0809.0415), Lemma 1.12(ii), Corollary 1.14; Amitsur–Levitzki 1950 standard polynomial identity. The free-summand interpretation of ordinary module trace ideal, generic reduced trace, Amitsur coefficient law and standard identity are classical. New candidate statements are the rank-excess geometric obstruction and the smaller exact unbounded example. Literature screening is bounded and does not establish absolute originality.

- Coordinating director independently reran the final exact checker byte-for-byte and visually inspected all nine final PDF pages. Final dated prior screen 2027-01-02 included current canonical main c60974fb0c6ec49ec554bc51257624aaf3cbc0cb, previous degree-28 result, and public searches for rank-excess trace-center rigidity, fixed ordinary fiber cardinality in characteristic two, and Amitsur/finite trace ring bounds. Classical Cayley–Hamilton determinant trick and Brown–Yakimov/Procesi scope are credited; bounded returned literature yielded no exact duplicate. External priority provisional.
