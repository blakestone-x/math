# Five-chord sum chamber: zero and one extreme contact excluded

**Proposition.** In a seventeen-point set with at most eight distances, a degree-four true crossing cannot have a supporting short arc with \(z=x+y\), \(x\ne y\), and exactly zero or one extreme contact. The reflected sum chamber \(x=y+z\) is equivalent. The [two-contact packet](diameter-degree-four-d5-sum-two-contacts.md) closes the last contact flag; thus any degree-four vertex on such a sum-chamber arc would contradict the true crossing forced by the matching in \(G-O\). This eliminates the five-chord sum chamber and its reflected orientation, not the distinct adjacent-equal-gap five-chord chambers.

Here \(s=x+y=z\), \(\delta=2s\), and the old nonunit angular labels are \(x,y,s,s+y,\delta\). The [necessary-two-novel result](diameter-degree-four-d5-sum-two-novel-necessary.md) says that both distinct novel angles \(n_1<n_2\) appear among the two lists. Consequently the full eight squared distance labels are available.

## 1. Shared phase and exact support covers

Use the [two-contact reconstruction proof](diameter-degree-four-d5-sum-two-contacts.md#2-endpoint-reconstruction-without-a-fully-known-anchor-pair), now with zero or one unit tag. Each endpoint still has at least two assigned old labels (including the unit label if it contacts): there are four anchor incidences, with at most two distinct novel incidences. Thus the negative-root two-circle reconstruction is available on each side, even without two completely assigned anchors. Intersect all applicable interval enclosures and transfer updated novel squared boxes between endpoints. The strict contraction profile and rotor inequalities, exact Fourier–Motzkin projection and the directed inverse-derivative radius covers are the same as in the two-contact proof, with equality phases explicitly retained if compatible. Two-sided unit-triangle rotor tests are only used where the contact exists. A matching near or far tag at equal radii forces the other opposite pair to match, again by equality of angular deviation functions at equal radius.

In the one-contact case, advance from any of that endpoint's old nonunit labels (at most \(\delta\)) to the unit label: contraction gives \(\pi/3<2\delta\). In the zero-contact case, use one old tag at each endpoint: all incidences at \(Q\) have angle at most \(2\delta\), since the span from its old tag is at most \(\delta\). The triangle through a known old incidence at \(P\) then yields \(1<3\delta\). The replay therefore uses scales \([1/2,22/21]\) and \([1/3,22/21]\), respectively. Likewise the homogeneous upper bounds for \(n_2\) can be taken as \((44/21)\delta\) and \((22/7)\delta\), respectively. Reject any box whose largest possible \(\cos\delta\) is \(\le1/2\) since the arc must have \(\delta<\pi/3\).

When the two near and two far tags match, reflect across \(O A_2\), which exchanges \(A_0,A_3\). The oriented two-circle root is unique, so \(P,Q\) are reflections of each other. Put \(P=(H,-1/2),Q=(H,1/2)\) in the midpoint frame. Both common tag values supply directed enclosures of \((H-\cos s)^2\):
\[
 S_{\rm far}-(1/2+\sin s)^2,\qquad
 S_{\rm near}-(1/2-\sin s)^2 .
\]
Intersect them and use the minus root for \(H\). This is a separate exact constraint even when neither endpoint has a unit tag.

## 2. Two direct inequalities at the short-gap limit

First, the profile condition \(p_2=y\) and \(p_0=x\) or \(p_1=x\) is impossible at every phase. Indeed one near old length \(\ell_x\) gives \(r_P\ge1-\ell_x\) by the reverse triangle inequality at its anchor. The angular deviation of \(P\) to \(A_2\) is at least \(s\), so \(|P-A_2|^2\ge r_P S_s\). The prescribed value \(S_y\) would give
\[
 S_s-S_y\le\ell_x S_s.
\]
But the exact chord difference is \(S_s-S_y=2\ell_x\sin((s+y)/2)\), and \(2\sin((s+y)/2)>\ell_s>S_s\).

Second, the symmetric case with near tag \(x\) and far tag \(s+y=2s-x\) is impossible. By the two midpoint expressions,
\[
 S_{2s-x}-S_x=2\sin s.
\]
The left side is \(4\sin s\sin(s-x)\), so \(\sin y=1/2\). This contradicts \(y<s<\pi/6\). Both exclusions use the exact gap identity \(z=x+y\), not a numerical limit.

## 3. Full-palette size checks

The [two-band check](diameter-degree-four-d5-sum-two-contacts.md#3-exact-enlargement-and-boundary-gates) also works when it is \(y\) that is tiny, with \(x,s,s+y\) in the medium band and \(\delta\) in the high band. In either version there is just one short distance at most \(1/4\), and all other labels have length strictly above \(1/2\). The directed enclosure may also use the [same full-palette extension criterion](diameter-degree-four-d5-sum-two-contacts.md#3-exact-enlargement-and-boundary-gates) when needed.

A new three-band gate applies when \(\ell_x\le1/8\), the squared chord values \(S_y,S_s\) lie within \(1/1000\) of \(0.12061\), those for \(s+y,\delta\) within \(1/1000\) of \(0.46791\), and both novel squares lie in one of these bands or within \(1/1000\) of \(1\). For the band at \(1\), the lower bound alone is sufficient since the diameter is one. Exact outward determinant evaluation of the doubled three-vector Gram matrix for a quadruple leaves only 127 of the \(3^6\) local band assignments. Begin with all sorted triples on the first triangle and extend one vertex at a time with every possible incident label assignment, checking all newly completed quadruples against that local table. No six-point assignment survives. Sorting the initial triangle's edges loses no case: every permutation of its three edges is induced by its vertex permutations. The integer directed endpoints are scaled by \(10^5\); every term of the squared-distance determinant has degree three.

In that three-band gate the least other distance is at least \(\sqrt{0.11961}>1/4\ge 2\ell_x\). Thus the relation of being at distance \(\ell_x\) or coinciding is an equivalence relation on a candidate point set. Each class is equilateral and has at most three points; one representative per class uses only the three bands. There are at most five classes by the exact six-point certificate, hence at most fifteen points overall. All constants and inequalities in this gate are checked over the entire directed phase cell.

## Replay

| Contacts | Raw strict patterns | After rotor | Radius/span exclusions | Exact closures | Directed cells |
|---|---:|---:|---:|---:|---:|
| Zero | 1602 | 1602 | 594 | 1008 | 26,526 |
| One | 1179 | 674 | 142 | 532 | 35,706 |

Maximum depths are 21 and 22. Each successful replay prints the exact-profile ledger SHA256 as well as the closure totals, and fails on any unresolved limit. Standard Python 3, no external packages.

`python diameter-degree-four-d5-sum-zero-one-contacts.py | diff -u diameter-degree-four-d5-sum-zero-one-contacts-replay.txt -`
