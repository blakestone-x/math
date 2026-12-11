# Two exact diameter-eleven-cycle exclusions in the balanced h12 unique-diameter lane

**Theorem.** The two full hull second-distance masks in `cases.json` cannot occur in a nineteen-point exactly-nine-distance counterexample with twelve strict hull vertices and unique diameter06.

The shorter diameter step is6. These are only two particular balanced masks; this is not a balanced-sector closure. The analytic contradiction is independent of unfinished rank-search chambers.

## Exact witnesses

Hull labels are0,...,11 in cyclic order. The fresh generator lists767 full d-masks of size at least13 under the necessary unique-diameter constraints. Zero-based full-mask indices179 and131 are the two cases here. They correspond to residual terminal indices265 and308 respectively in the exploratory grouped ledger; those terminal indices are labels only and are not a proof dependency.

* In full mask179, delete diameter endpoint6. The remaining eleven hull sites contain the simple d-edge cycle

      0,5,11,4,10,3,9,2,8,1,7,0.

* In full mask131, delete diameter endpoint0. The remaining eleven hull sites contain the simple d-edge cycle

      1,6,11,5,10,4,9,3,8,2,7,1.

The complete thirteen-edge d-masks are preserved exactly in `cases.json`. The verifier regenerates all767 masks, checks equality with the named full masks, checks every displayed edge and distinct vertex, and independently confirms that after deletion the cycle edges have cyclic step5 on the eleven remaining hull labels.

## Population-free contradiction

Deleting one endpoint of the unique diameter removes the only pair at the global largest distance D. The eleven selected hull sites therefore have at most eight distinct distances, all at most d. The displayed cycle edges have length d, so d is their diameter. Hence they form a simple diameter cycle of length eleven with at most eight distances.

The first, population-free theorem of the published C11 packet states that every such cycle is a regular eleven-gon. It is pinned here at commit `b43c10571132b56bee1bfb4ba75b43a527375414`, [`../n18-eight-c11-1006/theorem.md`](../n18-eight-c11-1006/theorem.md). Although that packet's title mentions eighteen points, its first theorem is explicitly population-free. Its rank-only checker uses55 chord variables, ordered distance ranks at most8, strict quadrilateral inequalities and SSS, without n18 nonextreme counts, population inequalities, or a population-specific circle cap. Its separate extension/saturation theorem is not invoked.

Thus eleven vertices of the original nineteen-point configuration would be cocircular. This contradicts the published n19 exactly-nine counterexample circle cap9 at commit `c0c62c26449a55f7cdfccd157c848d67cd617e17`, [`../n19-nine-circle10-1022/theorem.md`](../n19-nine-circle10-1022/theorem.md). Each of the two masks is therefore impossible, regardless of how its other ranks might be assigned.

## Replay and limits

Run `python3 verify.py`. Only Python's standard library is required. This checks the two exact combinatorial witnesses and their location in a freshly regenerated767-mask census. It does not rerun or reprove the pinned C11 regularity theorem or circle-cap theorem; their stated scopes are explicit dependencies.

The fresh h12 census uses seven nonextremes and the population-free unique-diameter off-hull bound7, so the hull d-mask threshold is13. The contradiction for either displayed mask needs only that its thirteen marked pairs are at d and that06 is the unique D. No exploratory cutoff is treated as an exclusion, and no other balanced mask is claimed excluded here.
