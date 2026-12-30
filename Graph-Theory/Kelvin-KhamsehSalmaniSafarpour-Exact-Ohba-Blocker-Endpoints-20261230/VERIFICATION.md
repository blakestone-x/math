# Verification

## Mathematical checks

The analytic proof for even k≥4 received two independent PASS reviews, including the root review. The separate even review additionally checked 3,235 small pair layouts, with the sole minimum count eight in the all-Z exception. The odd theorem for k≥5 and the k=3 finite certificate received two separate independent PASS reviews. They checked the exact source hypotheses, the strengthened pair and triangle range counts, low-overlap slack argument, exceptional denominator-three case and the zero-width case; the dense packing theorem and its explicit source proof are dependencies, not independently audited here.

The author checker gave 1,291 canonical fixtures, 711,256 recursion nodes, zero covers of cardinality at most six. Independent memoized exact implementations gave 1,291 fixtures, 1,023 immediate forced-count failures, 530,004 recursion calls/nodes and zero covers at most six. Identical fixture counts and equivalent independent replay counts are not added. The author checker supplied here is the executed exact code; the independent checker is also retained as `independent-k3-checker.js`. Both use exact integer masks and complete branching on candidate three-subsets of uncovered four-ranges. The proof in the manuscript explains why these canonical fixtures cover all assignments up to color relabeling and why the search is exhaustive.

## Prior-art checks, December 30, 2026

The exact source was checked in its latest identified version, arXiv:2612.46422v1 (December 29), where Section 9 leaves the endpoint unresolved. The prior construction and asymptotic work of Cano et al., arXiv:2403.06291v3 (February 23, 2026), journal DOI 10.1007/s00373-026-03039-3, were checked. Rolling 90-day and older equivalent-term searches and direct public registry searches for the source IDs, names, Ohba number and fractional blocker produced no matching exact resolution. The canonical repository was checked at main 77972442d950dffecba4c9602f5352d9660c73dd, including changed paths and old DOI/source aliases. These are bounded searches, not proof of absolute priority.

## Scope and limitations

The proof establishes all integral endpoints for this K_(3,b) family. Even fractional equality is established; odd fractional strictness for k≥5 is established; no odd exact fractional minimum is claimed. The finite k=3 certificate is computer-assisted. No claim of peer reviewed acceptance or Lean formalization. 
 Both retained scripts were executed at release, reproducing their exact counts; these repeats are not new fixture counts.


## Subsequent adversarial review of the source dependency (06:54 UTC)

At initial release, the source's dense packing theorem was used as a cited dependency without independent reconstruction of its full proof. A subsequent separate internal reviewer reconstructed the dense three-block packing proof (source Theorem 5.1, Sections 5.2–5.9), including the local packing capacities, matching reachability, deletion-graph rank-two inequalities and saturation, all small-block and zero-width cases, and the exact coefficient/translation certificates. No material defect was identified. This is independent internal review, not external acceptance, and does not make a new theorem claim.

Run `node source-dependency-checker.js` for the retained bounded arithmetic and symbolic diagnostics. The independently executed script checked 48,982,430 bounded parameter-region instances for p≥6, 20 small-parameter exception profiles, and ten exact symbolic coefficient and translated nonnegativity certificates, without unexpected failures. Release replay reproduced the counts. A small-closure rational score is checked numerically with 1e-8 margin; the analytic argument, not a bounded numerical scan, supplies the mathematical justification. The proof's dependence on the cited primary theorem is unchanged.
