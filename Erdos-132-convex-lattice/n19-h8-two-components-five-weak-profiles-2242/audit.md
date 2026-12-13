# Independent internal audit: five weak-gap octagon profiles

**PASS**, limited to the profiles and all original hypotheses of theorem.md. I wrote the earlier local-list antecedent 2232 but did not contribute to this proof, census or radial obstruction. I reconstructed the list kernels rather than assuming a transfer of the 2232 theorem. This is an internal review, not a formal proof or external peer review.

## Byte and replay checks

SHA-256, terminal line breaks included:

    d6c846fe87b33dec1e4689cea2414f3eb90c729d3b1643873f8be210b2f290b3  theorem.md
    444b1fd72400ba92cf62381971ed9e3a4ffe4f2a00897b31911bb4d04d445ef6  verify.py
    420fb274157abe44df223bdf3d5186a4a975f535b96a75e5b818e6f985140cd7  replay.txt
    b18358aba0b6833cd73a1265ee4840e00c112fb8a3b0bd9fd42d80c8155e2e34  raw concatenation sorted by filename

Author replay matched exactly. My [independent checker](independent.py) (Python 3.10+ with assertions, [expected output](independent.txt)) takes six edges directly out of the 28 possible, tests the component degree multisets, starts the local obstruction from adjoining selected transitions, and computes admissibility by literally erasing high entries and retaining the ends of each row.

For the independent census, truncate the singles in each row to zero, one, or two extremes. For any other target all these singles either survive together or are erased together; thus an omitted internal single cannot tie and cannot change whether a retained candidate occupies an end. Controllers depend only on supports, not multiplicities. Restoring additional singles preserves cyclic order. For each truncated code with f two-ended rows and l extra singles, count the weak compositions of l over those f rows, or one when f=l=0. This recovers all 132,990 uncompressed allocations and is checked against the stars-and-bars total for every mask and interior count.

## Mathematical checks

* I checked the hypotheses of 2160, 1319 and the 1832 local theorem. In particular the latter takes an **induced** matching on six original letters, not just three disjoint edges in the reduced polygon. The three distinct selected doubles are present among the eleven inactives, permitting ten mutually low sites containing all three. All sufficiently rich labels refer to the original set. The five dihedral classes include both nonisomorphic trees of degree list 3,2,2,1,1,1. Counts before and after the six-letter test are (11,0), (11,0), (11,2), (67,6), (11,11).
* Intermediate leaves are strictly redundant for K. In the positive-arc construction FZ²=(1−l)²D²+lRZ²>1, while 1−l+l²D²<1 follows from D(D−1)<1. Convexity covers actual inactive sites as required for visibility in the surviving cases. For a seam f(x)=√(D²−x²/4)−√(1−x²/4) is strictly increasing for x>0, so x<1 strictly excludes selection even if m=w.
* After the mask reduction the entire active polygon survives, every side is low, and every ordinary jump has a unit leg. The outward secondary circle intersection misses the facing diameter mate. The radial comparison works equally for unselected junctions because the tested site is actual, within one of each active site. At a single, the larger endpoint distance must be **strictly** above d for a tie, so the endpoint is unselected. Union over its possible controlling supports is appropriate, and the reverse test is separately required. In the sole allowed positive interior count, every active site has a double witness, so 1908 limits that pin to two active targets.
* The incidence census gave 132,944 rows below twenty. In sixteen rows for P6 plus an edge a pair of independent boundary diameters would not cross. The remaining thirty, all P4 plus P4, break down into eight requiring only the first displayed radial conflict, eight only the reversed one, and fourteen requiring both. I verified the diameters, legs and selected pairs afresh in each orientation.
* In that radial comparison the opposite selected junction cannot be below the baseline of a true hull edge. Thus h≥F(y), equivalently x≤2y, including the boundary case. The opposite double separation gives δ≤p/√3 by the two derivative integrals. The angle-sum cut at D=1.12 has cosine (1325−√(159·327))/1568<1/√2. Hence (3−2D)/D>1/√3 and NZ<d strictly. The other single has its sole support away from W,R,S. It sees the radial step strictly below d by convexity and the chosen junction strictly below d by control. The first single lies between them when NX=d, ruling out the extra tie in both readings.

No material gap found. This review does not address any other octagon or nineteen-site profile.
