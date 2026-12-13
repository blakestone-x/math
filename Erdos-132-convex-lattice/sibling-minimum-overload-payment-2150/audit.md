# 2150 independent technical review: PASS

Exact SHA-256, concatenation in the listed order:

    43fdb05eca16afd6825840340d46525bfb718162ff51e382f08b91efaf7dda9d  theorem.md
    53bcaeaf33ca442467d74d808f39c56181e213997d36da9272e9106da29ab781  examples.md
    d2855db2aa3b27e618d35982ee712d0185c0978243043cd15e73dfdb955b722d  verify.py
    fe5f35bc3ff07d5e75652d690a255a07ca31a65864b68f0f10b5f4ae487dc23b  replay.txt
    concatenation 1d7604df7a6a6415b745d19958ba9ae99eea482fe03058c0b220d1c61d1c8bd4

I checked the local dependencies of 2106, 2120, 2140 separately from their stronger global assumptions. The active nonsibling and scale tests need the forest and component hypotheses here, not separation of other sibling leaves. The leaf's inactive minimum contact must be unit from its mate. A second unit support gives either angular separation at that contact at least 120 degrees, impossible, or separation strictly above 60 degrees, forcing a D,D,1 triangle. Its unit disks are contained in the equilateral three-disk body in the sense of intersection, by inserting the apex along the perpendicular bisector. A disjoint component contradicts the width-one bound.

The singleton-support path decomposition survives equality at $s+m=\sqrt3$: incomparable supports force projection separation at least $s>D$, proper inclusion gives squared separation strictly above $d^2$ even with the weak angle bound, and two shared supports give separation above $D$. One path is spent per participating pivot that needs it, never per leaf. Distinct support labels prevent reuse; the pivot itself is counted as an additional missing incidence only for $g_v\ge2$, when at least three mates are present. These payments are disjoint from the free vertices and the multiple-support reserve. The perpendicular-bisector calculation gives $p=m^2+\sqrt3m$ in the shared sibling contact, which therefore spends just one path at $m=w$.

For the further count the strict condition is correctly retained for the mixed-neighbor cone and the 2120 inheritance test. The all-I supported subgraph has at most one edge per vertex on average by the radius-$d$ layer bound. The six-neighbor case at an unsupported center forces an all-B or all-I ring; opposite witnessed vertices force separation at least $\sqrt3(d-m)>D$. Thus at least three neighbors are in class zero, giving charge at most $9/2$ at a degree-six center under half charges for internal edges. Summing the separate ledger gives (3), not unconditional rarity.

Examples: fixed $k$ permits a strict limiting margin for all background nondiameters (largest absolute dot product $4/5$). The two cluster angular steps alternate on the outer radius, and the nearer unit-circle partner is unique since its angular displacement is below half the inner spacing. This gives exactly $5k-1$ minimum pairs and only $2k$ unit pairs. The residual is genuinely needed; these are not double-rich examples. The shared witness has one unit pair and three minimum pairs. Isolated-mode cold replay matched all bytes: 14 disjoint examples (14,430 pairs), 12 shared examples (540), 3,756 ledger rows. I reran altered exact inputs with parameter $1/(997k)$ for $k=1,\ldots,9,13,15,19,24$, and rational $m=1/\mathrm{den}$ on all twelve shared examples, additionally checking unit and diameter totals: 16,217 and 540 pairs passed.

Internal mathematical audit, not external peer review.
