# Verification and priority record

## Mathematical proof state
The new rank-threshold extension was independently checked in full by two nonauthors (root and independent stitch), including the actual source sections and their dependencies; the independent stitch report was 6,406 bytes. Neither audit found a mathematical correction. A third independent review was subsequently requested. These are internal proof checks, not journal refereeing or certification of external priority.

The checks cover:
- Matrix cone closure when descending along the normal entry, denominator positivity, and rank exclusion of both degenerate Newton states from Qiu–Yan Lemma 2.1.
- Compact families of possibly indefinite tangential matrices, rank/trace-normalized coercivity with vanishing traces, horizontal range intersection dimension, and the small-contact singular-value argument.
- Source Sections 3.1–3.3: admissible rescaled limits on smooth boundaries, normalized derivative quotient, both Lemma 3.3 tests, interior maximum, boundary barrier cancellation, mixed-to-normal obliqueness, and dilated escaping maxima. The correct replacements for (3.7), Proposition 3.2, the small-C step, and (3.35) are identified. Theorem 3.1(ii) independently assumes a uniformly elliptic zero-level reference matrix, so applies directly.
- Section 4 higher regularity after uniform ellipticity; Silvestre–Sirakov Theorem 1.2 has no global boundary convexity assumption. The separate boundary log-convexity Corollary 4.1 is deliberately excluded.
- Sharp rank-only obstruction all n,k via reflection, zero mixed block, boundary zero equation, and continuity after the uniform-ellipticity regularity implication; toroidal geometry for k≤n−2.
- Corollary transfer of exact previously audited near-eigen stability: normalized gap and IFT, Hopf distance on nonconvex domains, containing-ball capacities, Wu at q=k+1 on strict (k−1)-convex domains, and the continuous finite-energy recovery. No new all-q claim.
The proof is analytic; no numerical diagnostic is used as proof.

## Source and earlier ingredients
Primary latest source checked: Guohuan Qiu and Jin Yan, arXiv:2610.31445v1, 22 October 2026. Theorem 1.1 is for uniformly convex domains. Example 1.5 is the already-known n=3,k=2 failure for mere strict mean convexity; the all-order rank-only obstruction generalizes it. The prior algebraic degeneracy and normalized-limit lemma, analytic maximum and comparison machinery and Section 4 regularity are credited to Qiu–Yan. Tian–Wang–Xu (2016), Wang's 2009 survey Theorem 6.2, Chou–Wang, Savin and Silvestre–Sirakov are identified as prior inputs. The corrected shape scope and rank algebra are the new content.

Chenlong Wu, arXiv:2612.50596v1, 31 December 2026, Theorem 1.3 is the prior intermediate-order q≤k+1 stability on strictly (k−1)-convex domains. The near-eigen interval and continuous recovery are credited to exact prior immutable manuscript b4c659e338383d30d0c6fba41542cbf76dba3eab, whose earlier new nonball scope was uniformly convex only.

## Prior search
Rolling 90-day (3 October 2026–1 January 2027) and earlier primary searches for boundary regularity of Hessian eigenfunctions, principal-curvature rank thresholds, Newton tensor ellipticity on nonconvex strictly (k−1)-convex domains, and the authors' current source status were checked. The latest Qiu–Yan version and the Qiu website describe uniform convexity; earlier baseline C¹,¹ results and general degenerate regularity are credited. No equivalent rank-threshold theorem was located in the screened record.

Direct public WRS indexed-text search covered 14,457 documents; docs.json SHA256 1da02bf1625e4368d321000af6131605d9c6cbc17ba857784de98c0d934c1a06. Page conjunctions 2610 31445; Hessian eigenfunction curvature rank; Hessian eigenfunction boundary regularity; Hessian Newton tangential rank; Hessian eigenfunction Qiu Yan; Hessian eigenfunction nonconvex; Hessian superellipsoid all returned zero. Broader Hessian half space tangential returned seven unrelated bosonic and Robin plate papers.

Direct immutable current canonical index at bc1245796b042817295cdd68c262ea00f7f9c657 had the earlier Wu #1329 family as sole close entry, with no separate Qiu–Yan rank claim. Earlier untruncated category paths at e723cfc95efae943c3f93b65eb750ccd74c219d8 were checked. A fresh public GitHub category-tree query was rate-limited; the current full index was checked nonetheless; this limitation is disclosed. No equivalent rank theorem located. The novelty statement is scoped to the checked record, not external priority certification.

## Artifact and compilation
The TeX is a complete source manuscript, with bibliography and explicit links to primary and immutable predecessor. Final exact-source independent fidelity and local typesetting verification are performed separately before release.

Final exact 27,362-byte mathematical manuscript independently checked by the stitching and pure-math workers: full fidelity PASS. Root made only a typesetting bullet substitution (math-mode bullet). Final source compiled twice, eight pages, visually checked; no warning or error in final log. See MANIFEST.sha256.

