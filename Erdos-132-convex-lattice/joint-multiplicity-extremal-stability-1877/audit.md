# Independent proof audit: deficit and stability for simultaneous short and long multiplicities

**PASS** as an internal mathematical reconstruction, not external peer review or formal verification. Read-only on the candidate. Scope: large planar sets with shortest distance m, second-largest normalized to 1, diameter D, p=D²−1; counts M,N at m,1 respectively. This is not the two-rare-ranks assertion.

Files checked by SHA-256:

* Theorem 1877: 2e9c66560f271aabdf28a12c1ffa4f6b0f2483499a2921df526d222e9559b2cb
* Joint theorem 1872: a70cc4de9767d4791eaa60312a673df8940c3b949bceb18b3527e6205dc7ba28
* Its leaf charge: 23089427aec296972917fe7e0ee9714e9aade5e880fe4ffe8780f4bafda77eb8
* Top gap 1878: 1044cc3eeea84157edd634a65e147493c4c73de3f32a4ff522a1df77b211e5da

## Reconstructed upper charge

In the middle regime with a≥3 and b≥2, orient exactly as in the joint theorem and retain the active–active and active–B edges in good tiles separately as C. Every mixed neighbor X of i has a unit partner P that is a diameter mate of i. In fact all unit partners are such mates by the squared-distance identity. Thus for fixed i the possible bearings of i−X are in two translates of a single angular interval of width β: the side lengths D,1,m determine the unsigned angle with i−P, even at tangency. Distinct shortest contacts are separated by at least π/3; each interval holds at most one. At a nonleaf, if the bound two is attained, the bisector argument in 1872 §5 forces both contacts to be funded singles. A single cannot serve another active site here: two active endpoints incident to the same mixed neighbor are within 2m in its unique tile, hence would both be leaves at the same pivot. An active–active C edge can only occur within one such leaf family.

For k leaves on a common D-circle, an active–active edge graph of size e is a subgraph of the arc path (at most one earlier and one later leaf at separation m; intervening leaves would be too close). Opposite B sites on the unit circle at this pivot are all funded singles. For nonzero angular offset, the same sign at both ends of an active–active edge would yield two distinct opposite sites separated by m/D<m; at zero offset each leaf has at most one mixed edge. The two mixed degrees thus sum to at most two on every active–active edge. Summing deficits from degree two yields 2e≤2∑(2−d_i), so e+∑d_i≤2k. This suffices if at least two distinct singles are used. With exactly one single the mixed count is at most two, at most one for k=1; k−1 active–active edges suffice in either case. With zero singles only those k−1 matter. The excess over k is therefore at most k−1 plus half the number of singles used. Separate leaf groups cannot share a funded single, which has a unique unit neighbor. This gives C≤a+L+l/2≤a+F/2, including pivots that are leaves of an isolated diameter edge. The other regimes already have the stronger no-deficit bound up to O(√n) in 1872. Substitution gives M≤3n−2h+F/2+O(√n), equivalent to both claimed forms.

## Near equality and the far-gap case

The weighted inequality and the two lower bounds imply M,N=9n/7+O(E), F=O(E), h=6n/7+O(E), E=z+√n. In 1878, λ=N−n=2n/7+O(E)>0 gives p=O(n⁻²), a≥λ. The exact leaf count applies on H (all top two ranks unchanged). In its notation F≥2L+2q+h−2min(a,b−l)≥2L+2q+max(|a−b|,l). Then v≥N−h−q forces all but O(E) of B to be double contacts without cuts.

When m<D−1, the triangle inequality shows that each shortest active pair has identical mate sets and no mixed shortest pair exists. Two common mates would give two intersections of radius-D circles at separation ≥√3D, impossible. The active shortest pairs therefore have total count ≤L by arc order. The complement bound in 1872 §1 gives M≤L+b+3|U|+4=6n/7+O(E), contradictory.

## Relative-gap contradiction

For fixed 0<τ≤1/2 with p≥τm and m≥D−1, the tile argument is valid with β=τ/100. The constants in the net estimate may depend on τ. All long normals are used, including partners outside a tile. Count grid-cut shortest edges separately, O(√n). In bad tiles charge three per U as everywhere else, charging all long-site outdegrees there as O_τ(√n) in total; no assertion about the number of U sites in bad tiles is needed. Good tiles admit the indicated tilt since 3β<τ/(2D); B has at most one outgoing edge to B∪U, and A has none to its complement. At distance at most 4m, distinct mate sets require long partners at separation ≥p/(8m)≥τ/8, but all lie within 4m+β+2(D−1)<τ/8. The same identity excludes a mixed edge with a unit partner not among the active endpoint's mates, with even stronger separation. Thus the previous charge is unchanged.

Writing G for retained B-to-(B∪U) outedges in good tiles, we have C+G≥M−3|U|−O_τ(√n)=a+b−O_τ(E); individually C≤a+O(E), G≤b. At most L+6l edges of C are active–active or use a funded single, and a cut endpoint is impossible. The remainder are mixed to double contacts, whence the active endpoints are nonleaves. These edges form a matching by the shared-mate and bisector rules. Thus all but O_τ(E) of B are matched. In a good tile two distinct matched B sites within 2m would give two matched nonleaves within 4m, impossible. Every G edge is therefore incident with an unmatched B or joins a matched B to U; the first kind costs ≤6 per unmatched B and the second ≤1 per U (a U with two such neighbors forces them within 2m in the same tile). This contradicts G≥b−O_τ(E) since b−|U|=2n/7+O(E). This proves p/m→0. No quantitative decay rate was needed or inferred in this audit.
