# One occupied jump: two diameter components at nineteen sites

A distance is **rare** on nineteen distinct planar sites if at most
nineteen unordered pairs realize it. Normalize the largest two
distinct distances to \(D>1\) and one. A **cut** is a unit pair
of diameter isolates. Use the diameter cells opened at a cut:
a **jump** advances both active coordinates, including at the wrap
with the coordinates exchanged. It is occupied if a cut joins its
two open shores, as in [1960, §1][1960].

**Theorem (computer-assisted).** If there are exactly two nontrivial
diameter components and exactly one of their two jumps is occupied,
then there are two distinct rare distances.

**Corollary.** Every nineteen-site set with exactly two nontrivial
diameter components and **at least one cut** has two distinct rare
distances. Indeed [2554] treats the other possibility, two occupied jumps.

A single occupied jump can contain many cuts. We impose no minimum
gap, diameter cap, third-rank condition or hull-size restriction.
The result is not a statement about graphs without cuts or arbitrary
nineteen-site sets.

The proof uses three local obstructions. The first two are [2302,
Theorem 1][2302] and [2309, §1][2309], *not* their no-cut applications.
The third is the [uncapped eight-site lemma](chart.md), which removes
both the scale cap and the minimum restriction from the cut–double
chart in [2337, §3][2337]. No cut–cut chart is used.

## 1. Every supported double selects a vacant side

Suppose the conclusion fails. Write \(A\) for the \(a\) diameter
endpoints, \(C\) for the \(c\) cut endpoints, \(E\) for the remaining
diameter isolates with unit partners, and \(I\) for the \(i\) sites
with neither a unit nor a diameter partner. Call lengths below one low.

We use [1960, §§1–2][1960] on the **original** set. The active
sites and the cut endpoints are strict hull vertices. A cut crosses
each diameter and each disjoint unit pair in relative interiors.
In particular every pair on one of the two open active chains
between its endpoints is low. Reading both chains forwards, the
diameters are cells ordered coordinatewise, with steps advancing
one coordinate or both. Between jumps each new edge adds one site
to the current component. The graph is a forest; the two components
give two blocks separated by a jump, the other jump being the wrap
at the chosen cut. The jump inside this reading is vacant.

By [2215] we may assume at least one component is not a star;
a single edge counts as a star. The diameter has \(a-2<19\)
pairs, so each other length has at least twenty. At most eight
nondiameter lengths fit in the 171 pairs. By [1319], each rich
length has its next larger length at most twice as large. Prepend
halvings of the smallest length if necessary: all distances belong
to a palette
\[
 0<\lambda_1<\cdots<\lambda_7<\lambda_8=1<\lambda_9=D,
 \qquad \lambda_{r+1}\le2\lambda_r\quad(1\le r\le7).
 \tag{1}
\]
There is no condition here on \(D/1\).

A run of identical single steps lists the mates of one pivot.
Its intermediate mates are leaves: each is bracketed by strict
advances in its own coordinate. Omit these \(u\) leaves for the
description of gaps only. Each such leaf corresponds to one
repetition of a single step immediately following the same type.
The extremes of the fan remain. The retained components are paths:
every pivot retains two mates, and each original nonstar retains
a path on at least four vertices. The jump shores are unchanged
because no omitted leaf borders a jump. Each other gap is between
two mates of a common pivot, a **seam**.

A site of \(E\) has all its unit partners in \(A\). The intersection
of the active unit disks has interior by the midpoint of two cut
endpoints of a common cut. Thus [2255, §2][2255] applies with radius
one: there is no triple contact, and the positive connected tight
arcs are precisely those of the retained centers. They occur in
center order since the negative outward normal at a tight point
strictly exposes its center among all centers. Every **double**
(site in \(E\) with two unit partners) is an arc junction, so it
selects a gap of consecutive retained centers, at most once per
gap. There are more than two retained centers.

* No seam can be selected. Its ends have distance at most one,
  since a diameter between them would complete a triangle.
  Their pivot and the common unit contact in palette (1) would
  give at most eighteen sites by [2541].
* No occupied shore can be selected. Its endpoints are on
  opposite sides of a cut through that shore. Both support
  segments from an \(E\)-double would have to cross this cut,
  so their active ends would be on the same side.

Only the two sides of the vacant jump remain. Denote their number
of selections by \(j\le2\). The doubles are low to all sites except
their two supports: they are diameter isolates, have no cut partner
and have exactly the two active contacts specified.

## 2. Spending the slots on the original list

Let \(\beta\) count the components with at least two edges.
At the vacant jump \((W,R)\to(N,S)\) let \(d\) be the number
of missing unit legs among \(WS,NR\). The ordinary sides are
\(WN,RS\). Let \(b\) count missing internal marks at switches
between unlike single steps on the original list. At the occupied
jump the two shores have lists of cut endpoints. The four arm
slots join the first on each list to the opposite starting active
and the last to the opposite ending active. A singleton supplies
both its slots. Let \(k\) count missing arms, and \(g\ge1\) the
number of components of the cut graph on \(C\).

Use the slot identity of [1960][1960], with its two vacancy counts
\(k_A=b+d,\ k_C=k\) and one occupied jump. In the terminology
of [2355][2355], the vacant score is \(j-d\), but we rederive
the threshold here for two components without the weak minimum
assumption. The active units, cuts, arms and units at \(E\)
respectively give
\[
\begin{aligned}
 N&=(a-\beta-u-2-b-d)+(c-g)+(4-k)+(19-a-c-i+j),\\
 N-19&=j-d+1-\beta-\Delta,\qquad
 \Delta=u+i+b+(g-1)+k\ge0 .
\end{aligned}
\]
In particular \(j-d\ge\beta+\Delta\). The full list is
\[
\begin{array}{c|cc|c|c|c}
 \text{type}&j&d&\beta&\Delta&N\\\hline
 F_2&2&0&1&0&21\\
 F_2&2&0&1&1&20\\
 F_2&2&0&2&0&20\\
 F_1&1&0&1&0&20\\
 A_2&2&1&1&0&20
\end{array}
\]
In the second row exactly one of the five displayed defects is
one. In particular the first three rows do **not** all permit
us to assume a marked internal run or full arms.

## 3. Fully marked vacancies

Choose cyclic orientation so that a nonstar block ends at the
vacancy. Exchange chains if necessary so its last step advances
the first coordinate. This is on the original list, whether or
not the other component is a single edge. Denote the final two
cells and first cell after the vacancy by
\[
                   (Z,R),\ (W,R),\ (N,S).
\]
The five actives have cyclic order \(W,N,R,S,Z\): the first
chain contains \(Z,W,N\) in order, the second \(R,S\). We have
\(WR=RZ=NS=D\), and \(WN,RS,WZ\) are low by the chains.
Moreover \(ZN,ZS\le1\) because the two sites of either pair
belong to different components. There is no requirement that
these two inequalities be strict for the first local result.

**\(F_2\).** Now \(WS=NR=1\), and the two doubles give
\(XW=XN=YR=YS=1\). Their other contacts among the seven are low
by §1. These are exactly the hypotheses of [2302, Theorem 1][2302],
which allows \(ZN,ZS\le1\) and unrestricted palette ranks at
the twelve other sites. This is impossible. In particular it
does not matter if \(Z\) was an intermediate mate, one slot was
missed elsewhere, or the second component also had multiple edges.

**\(F_1\).** Here \(\Delta=0\), so the nonstar is an unpruned
path and every internal switch is marked. There is one more
preceding cell, giving
\[
              (Z,V),\ (Z,R),\ (W,R),\ (N,S),
              \qquad WV=WS=NR=1.
\]
The first three cells exist even on a four-vertex path. The six
distinct actives occur as \(W,N,V,R,S,Z\) up to reflection.
As in the terminal argument of [2317, §2][2317], within-chain
pairs \(WN,RS,WZ,VR,ZN,VS\) are low. By the strict diagonal-sum
inequalities on \(W,R,S,Z\) and \(W,N,V,R\),
\[
 WR+ZS<WS+RZ=1+D,\qquad WR+VN<WV+NR=2 .
\]
Thus both remaining pairs \(ZS,VN\) are low. The one double
selects either \(WN\) or \(RS\) and is low to the other four
actives, furnishing exactly mode zero or one of [2309, §1][2309].
Again twelve further sites of arbitrary ranks are allowed. This
is impossible.

## 4. A vacancy with one marked leg

Only \(A_2\) remains. Here \(\beta=1,\Delta=0\). The original
components are a path on \(t\ge4\) **vertices** and a single
edge; the number of path edges is \(t-1\). Every arm occurs.
Choose the orientation anew, reading the single edge first:
\[
 (W,R)\ \longrightarrow\ (N,S),\ldots,(P,Q).
\]
The arrow is the vacancy. Exchange chains and rename the two
doubles if needed to put the unit leg at \(WS\), so \(NR<1\).
On the path the first and last diameter edges have disjoint
endpoints. Indeed its alternating single steps advance both
coordinates at least once. At the shortest \(t=4\) there are
just two such steps, one of each type. Thus \(W,N,P\) are
distinct on the first chain and \(R,S,Q\) on the second.

Read the occupied wrap from \((P,Q)\) to \((R,W)\).
Take its last cut endpoints, \(T\) in the shore \(P\) to \(R\)
and \(Z\) in the shore \(Q\) to \(W\). They form an actual
cut: among the coordinatewise ordered cut cells the final one
has both last indices since every listed endpoint is used.
This works for singleton shores as well. The terminal arms
are \(WT=RZ=1\). By [1960, §2][1960], the only active unit
partners possible at \(T\) are \(Q,W\), and at \(Z\) they
are \(P,R\). In particular none is \(N\) or \(S\), even if
both shores are singletons.

The six strict vertices occur as \(W,N,T,R,S,Z\). With the
two doubles \(X,Y\), the full prescription among the eight is
\[
\begin{array}{c|l}
 D& WR,NS\\
 1& WS,ZT,RZ,WT,XW,XN,YR,YS\\
 \text{low}& WN,RS,XY,NR,WY,SX,RX,NY, WZ,RT,\\
 & ZN,ZS,ZX,ZY,TN,TS,TX,TY .
\end{array}
\]
Indeed \(WN,RS\) are low on the chains; \(NR\) is the missing
leg. The arm rule supplies the six other low cut-to-active
pairs. All remaining low entries follow from §1 for the doubles.
There are eleven unmeasured sites; in particular no hypothesis
is imposed on their contacts to \(P,Q\).

This is precisely the [eight-site lemma](chart.md), a contradiction.
The theorem follows without a comparison between the minimum
and any function of the diameter. \(\square\)

## Verification

Run the following on 64-bit Linux with Python 3.11 and GCC C++20:

~~~sh
python3 -IB verify.py > actual.txt
diff -u replay.txt actual.txt
~~~

[roles.py](roles.py) is a check of the ledger and readings, not a
replacement for the proofs. With two components the original
single-step words have total length \(a-4\le13\) since a cut
uses at least two sites. The check ranges over all 212,993 words
with a divider, tests the score and space requirements including
\(a+j+i+2g\le19\), and verifies the terminal orders and possible
arm endpoints for the surviving rows. The subsequent three sweeps
are described in the [local certificate](chart.md).

[1319]: https://github.com/blakestone-x/math/blob/192c9978dc09d680ff20a3c86fa8ec128251d29b/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[1960]: https://github.com/blakestone-x/math/blob/192c9978dc09d680ff20a3c86fa8ec128251d29b/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[2215]: https://github.com/blakestone-x/math/blob/192c9978dc09d680ff20a3c86fa8ec128251d29b/Erdos-132-convex-lattice/two-diameter-stars-all-jumps-2215/theorem.md
[2255]: https://github.com/blakestone-x/math/blob/192c9978dc09d680ff20a3c86fa8ec128251d29b/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
[2302]: https://github.com/blakestone-x/math/blob/192c9978dc09d680ff20a3c86fa8ec128251d29b/Erdos-132-convex-lattice/n19-two-nonstar-diameter-trees-weak-no-cuts-2302/theorem.md
[2309]: https://github.com/blakestone-x/math/blob/192c9978dc09d680ff20a3c86fa8ec128251d29b/Erdos-132-convex-lattice/three-diameter-one-selected-full-jump-obstruction-2309/theorem.md
[2317]: https://github.com/blakestone-x/math/blob/192c9978dc09d680ff20a3c86fa8ec128251d29b/Erdos-132-convex-lattice/n19-two-multiedge-diameter-trees-weak-with-cuts-2317/theorem.md
[2337]: https://github.com/blakestone-x/math/blob/192c9978dc09d680ff20a3c86fa8ec128251d29b/Erdos-132-convex-lattice/n19-weak-cuts-two-multiedge-trees-and-one-edge-2337/theorem.md
[2355]: https://github.com/blakestone-x/math/blob/192c9978dc09d680ff20a3c86fa8ec128251d29b/Erdos-132-convex-lattice/n19-weak-cuts-one-multiedge-tree-and-two-edges-2355/theorem.md
[2541]: https://github.com/blakestone-x/math/blob/192c9978dc09d680ff20a3c86fa8ec128251d29b/Erdos-132-convex-lattice/nine-slot-diameter-seam-obstruction-2541/theorem.md
[2554]: https://github.com/blakestone-x/math/blob/315d0d61135b9ebd2e018a6e24130f4dffb9fb93/Erdos-132-convex-lattice/nineteen-site-two-occupied-jumps-two-components-2554/theorem.md
