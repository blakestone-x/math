# One nontrivial diameter component at nineteen points

**Theorem.** Let nineteen distinct Euclidean plane points have a diameter graph with precisely one nontrivial connected component. Then two different positive distances each occur on at most nineteen unordered pairs.

We allow arbitrary diameter isolates and every possible second-distance pair between them. There is no minimum-gap or hull-size assumption. The result concerns one nontrivial diameter component, not the unrestricted nineteen-site problem or the whole Erdős–Pach conjecture. Its new synthesis uses the published seam obstruction and the local seven-site test, not any unfinished vacancy chart.

## 1. The active count and the visible gaps

Suppose there were a failure, and call a length *rare* when its multiplicity is at most nineteen on unordered pairs. By [2199][forest] its diameter graph is a forest. Exactly nine lengths occur by [1016][nine]. Write \(a\) for the original number of diameter endpoints, the *actives*. The sole nontrivial component is a tree, so there are \(a-1\) diameter pairs; the diameter is rare. Each of the other eight lengths occurs on at least twenty pairs, giving
\[
 a-1+8\cdot20\le\binom{19}{2}=171,\qquad a\le12.
\]
The corollary of [2249][six] excludes all cases with \(a\le6\). Consequently \(7\le a\le12\), and in particular there are at least two diameter isolates. Normalize the second length to one and write \(D>1\) for the diameter. The rich-distance bound [1319][gap] gives the ratios at most two up to one, as required in the nine-slot palette of [2541][seam]. That palette and the one required by [2302, §1][local] have the same slots, simply indexed differently. No ratio between one and \(D\) is used.

Call a pair of diameter isolates at length one a *cut*. A *double* in this proof is a diameter isolate that is not a cut endpoint and has two active unit partners. The unit disks at the active sites have an interior intersection: the midpoint of any two distinct diameter isolates is strictly inside each disk, since both isolates are in every disk. By [2255][arcs] §2 there are no triple tight contacts; each visible center owns one connected, positive tight arc; the invisible centers are exactly the strictly intermediate fan mates. The tight arcs occur in the cyclic order of the visible centers: subtracting the unit-disk inequalities shows that the reversed outward normal at a contact strictly exposes its own center among the centers. A double is therefore a junction of two adjacent tight arcs. These arcs use consecutive visible centers. For three or more visible centers there is at most one junction per successive gap, since an arc is connected and belongs to one circle. The subsequent no-cut count only needs this last statement when there are two doubles and just one jump; a reduced tree of at least two edges has at least three visible centers by the retained-path construction of [1964][matching] §3.

For the symbolic order of the active polygon use [1867][word], the lexicographically ordered unwrapped cells \((i,j)\) for diameter pairs, \(i<j<i+a\). In a half-period each unoriented diameter is represented once, and \((i,j)\mapsto(j,i+a)\) shifts by one half-period. A single step advances one coordinate; a simultaneous step advances both and is called a *jump*. In a run of repeated single steps the fixed coordinate is a diameter pivot and the advancing coordinate lists its consecutive mates. Its strictly intermediate mates are leaves, as their indices occur just once in that coordinate. Deleting them changes only the list of possible junctions and never the original pair count. Each internal gap of the retained list lies in such a fan and has two ends sharing a diameter pivot: it is a *seam*. Other retained gaps are original jump shores, since an intermediate mate cannot border a jump.

No double selects a seam. If \(U\) is the pivot and \(L,R\) the seam ends then \(UL=UR=D\) and \(LR\le1\), since \(LR=D\) would make a triangle in the diameter forest. If a double \(X\) selected this seam, then \(XL=XR=1\) and \(U,L,R,X\) would satisfy all the hypotheses of [2541][seam]. These are four distinct sites since \(X\) is a diameter isolate and the labels \(U,L,R\) are active. That local theorem would give at most eighteen sites, contrary to nineteen. This use of the seam theorem includes every minimum gap.

## 2. With a cut

Use [1960][ledger] §§1–2 in this case. The cut-open order has exactly one jump, which is occupied by cuts. A double cannot select either side of the occupied jump: a cut crossing that jump separates its two proposed supports by its line, and the two unit edges of a double are disjoint from the cut and must both cross it. There is no other jump, and §1 forbids the seams. Hence the double count \(j\) of [1960][ledger] is zero.

Let \(N\) be the number of unit pairs, \(g\ge1\) the number of cut graph components on the cut endpoints, \(i\) the unsupported count, \(u\) the repeated single-step count, and \(k\ge0\) the missing slot count of [1960][ledger]. There is one occupied jump and one component with at least two edges. Thus its original-set identity (1) gives
\[
      N-19=0+2-g-i-1-u-k=1-g-i-u-k\le0.
\]
The unit length is rare, contradicting failure. No cut-open count is used in the next case.

## 3. No cut: saturating the sole closing jump

Write \(s,r\) for the jump and single-step counts per actual half-period of the unwrapped word [1867][word]. The \(a-1\) distinct diameter pairs give \(s+r=a-1\), whereas the total coordinate advance gives \(2s+r=a\). Thus \(s=1\). There are \(a-2>0\) singles, all in one block. Let \(u\) count repeated steps and \(e\) the actual number of active unit pairs. The marks in [1867][word], “Where marks can occur”, are the two crossed legs at the jump and the opposite corners at switches of unlike consecutive singles. There are \(r-1-u\) such switches. Therefore the missing-slot count is \(k=a-1-u-e\ge0\).

There are no inactive–inactive unit pairs. Any inactive unit partners of an active site are in the unit-disk intersection, and an inactive site itself has zero, one, or two active unit partners by §1. If \(i\) is the number of unsupported sites and \(j\) the number of doubles, the exact active–inactive count is \(19-a-i+j\) on the original site set. The seam exclusion leaves only the two sides of the sole closing jump available to select, so \(j\le2\). Consequently
\[
       N-19=(a-1-u-k)+(19-a-i+j)-19=j-1-i-u-k\le1 .
\]
Unit richness forces \(j=2,\ i=u=k=0,\ N=20\). Both ordinary sides of the closing jump are selected by actual doubles, both its crossed legs are marked, and all the internal switch marks occur. The sole original tree is a bare path: the steps alternate since \(u=0\), so each next edge adds a new vertex at the new endpoint of the preceding edge. This also follows from the path construction in [1964][matching] §3, by starting immediately after the unique jump. No sites were pruned in this saturated case.

## 4. Exact wrap and the seven actual roles

Label the path from one terminal as \(v_1=W,v_2=R,v_3=Z,\ldots,v_a\). Read its block toward \(W\); choose the alternate half-period if necessary so the last single step advances the first coordinate (on that translate the roles of the two coordinates exchange). The block consists of \(e_{a-1},\ldots,e_1\), in this order. The cell \(e_j\) has physical entries \((v_j,v_{j+1})\) for odd \(j\), and \((v_{j+1},v_j)\) for even \(j\). These orientations follow backwards from \(e_1=(W,R)\), \(e_2=(Z,R)\), and alternation.

If the first lifted cell is \((x_0,y_0)\), the next half-period starts at \((y_0,x_0+a)=(N,S)\) by the actual orientation exchange. The jump advances both coordinates by one. Thus its preceding cell is \((y_0-1,x_0+a-1)=(W,R)\), and the preceding single step comes from \((y_0-2,x_0+a-1)=(Z,R)\). There are at least two advances in each coordinate in the block because there are at least five alternating singles. It follows that \(W<N<R<S<Z+a\) in these lifted indices: the two coordinate blocks have lengths at least three, so \(Z\ge x_0+1\) and \(R>y_0=N\). The strict convex cyclic order required by the local theorem is exactly \(W,N,R,S,Z\) up to reflection. This is not a wrap obtained by copying the first block without the orientation exchange.

The following table also gives all ordinary and optional pair separations in the **diameter path graph**, not in Euclidean units:

| Path order \(a\) | Physical \(N,S\) as path indices | Graph distances \(WN,RS,WZ,ZN,ZS\) |
|---:|---|---|
| 7 | 6,7 | 5,5,2,3,4 |
| 8 | 8,7 | 7,5,2,5,4 |
| 9 | 8,9 | 7,7,2,5,6 |
| 10 | 10,9 | 9,7,2,7,6 |
| 11 | 10,11 | 9,9,2,7,8 |
| 12 | 12,11 | 11,9,2,9,8 |

In particular \(WR=NS=RZ=D\), and \(WS=NR=1\) by the two jump marks. The only other candidate active unit marks are the internal switch marks of [1867][word]: each of those uses the two endpoints of a three-edge path run. The ordinary pairs \(WN,RS\) have graph distances at least five and four respectively, and \(WZ\) has graph distance two. They are neither diameter edges, switch marks, nor closing-jump legs, so all three are strictly below one. Also \(ZN,ZS\le1\) because neither is a diameter edge. The lower bound \(a\ge7\) matters here: the six-vertex case need not have \(RS\) low from this reasoning, and was disposed of by [2249][six].

The two selected sites \(X,Y\) have \(XW=XN=YR=YS=1\). They are distinct and have exactly these supports, by the no-triple-contact result, and no diameter edges since they are isolates. They are mutually low since there is no cut. Every required low pair among the seven actual sites \(W,N,R,S,Z,X,Y\) is now verified. These are all the hypotheses of [2302, Theorem 1][local], even though the two terminal edges here belong to the same path. The local theorem has no component, scale, or gap assumption, and allows **all** palette ranks for distances involving the twelve other sites, both to the seven and to one another. In particular extra diameter pairs at unmeasured path vertices pose no population-filter restriction. It excludes the seven-site configuration and proves the no-cut case.

The optional [diagnostic](verify.py) verifies the half-period decoder, all six parity rows, the allowed mark types and the exact slot count. Run **python3 -IB verify.py** and compare [replay.txt](replay.txt). The diagnostic does not search over point configurations.

[forest]: https://github.com/blakestone-x/math/blob/15df35347889770b84ee129b79f08935beb58a63/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[nine]: https://github.com/blakestone-x/math/blob/9be77e00b5c7106374fffa787fb50f4613e05994/notes/Fathom-proof-batch-2026-12-11-1016utc.md
[six]: https://github.com/blakestone-x/math/blob/142b8a38a600782577065ec4c939a86139518692/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md
[gap]: https://github.com/blakestone-x/math/blob/e9dbab501892bbed99b693c6f9c6c8c154da6b52/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[seam]: https://github.com/blakestone-x/math/blob/192c9978dc09d680ff20a3c86fa8ec128251d29b/Erdos-132-convex-lattice/nine-slot-diameter-seam-obstruction-2541/theorem.md
[arcs]: https://github.com/blakestone-x/math/blob/1d1a0f6e0d2fe92a229e74fe0b529409df8df5df/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
[matching]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[word]: https://github.com/blakestone-x/math/blob/3b8e5f03d4b62b62ed6b30e83f6a4e6c19a5abc2/Erdos-132-convex-lattice/second-distance-occupancy-defect-1867/theorem.md
[ledger]: https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[local]: https://github.com/blakestone-x/math/blob/f039c2b78563d01eeba5711043a8f6de28d99530/Erdos-132-convex-lattice/n19-two-nonstar-diameter-trees-weak-no-cuts-2302/theorem.md
