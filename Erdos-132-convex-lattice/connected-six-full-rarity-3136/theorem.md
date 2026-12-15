# Two rare distances for every connected retained six-path through eleven labels (3136)

**Abstract.** For one diameter tree reducing to six vertices, the rich-unit count and a gap between short ranks leave three local geometries in addition to the known three-equal-selection obstruction. The ordinary junctions produce an isosceles trapezoid. A single suppressed terminal leaf can instead reveal an alternating inner path, with the true endpoint restored from the minimum. In the remaining cut case, projected widths of an intersection of unit disks rule out the near-heptagonal boxes. All populations, labels and multiplicities refer to the original set.

Let \(S\) consist of \(n\) distinct planar sites. Scale the largest and second largest distances to \(D>1\) and one. A distance is **rare** if it occurs on at most \(n\) original unordered pairs. Active sites are endpoints of diameter pairs, and isolates have no diameter mate. A cut is a unit pair of isolates, and a pin is an isolate with no unit partner anywhere. The retained path of a diameter tree is obtained by suppressing only the true leaves strictly intermediate among the diameter mates of a pivot. Both extreme mates are retained.

**Theorem.** Suppose \(n\ge19\), at most eleven distinct positive distances occur, and the diameter graph apart from isolates is one tree with retained path \(P_0,\ldots,P_5\) in path order. Then two distinct distances are rare. There is no restriction on cuts, pins, suppressed leaves or the minimum.

**Corollary.** For \(19\le n\le24\) the distance-count restriction can be dropped. The diameter is rare, and a failure with at least twelve lengths would need at least \(5+11(n+1)>\binom n2\) pairs. Neither the theorem nor the corollary addresses all diameter graphs at these orders.

## 1. Separate local obstructions

Here are the exact local statements used below. In each, assume only \(n\ge19\), at most eleven distinct positive distances, all successive distance ratios at most two, and an induced diameter path \(P_0,\ldots,P_5\): its edges have length \(D\) and every other path pair has length at most one. A selection at \(j\in\{1,2,3,4\}\) is an actual diameter-isolate \(Y_j\) with \(Y_jP_{j-1}=Y_jP_{j+1}=1\). Write \(q_j=Y_jP_j\) and \(m\) for the minimum distance of the whole set. No such set can have any of the following three geometries.

* **A (type 0, cut width).** All three lengths \(P_jP_{j+3}\), \(0\le j\le2\), are one, two distinct pivots have selections, and the intersection \(K\) of the six closed unit disks centered at the path vertices contains two points at mutual distance one. In particular an actual cut suffices. There is no equality or minimum condition on the two displacements.
* **B (type 1, restored sibling).** A true leaf \(V\) with diameter mate \(P_1\) lies strictly between \(P_0,P_2\) on their short fan arc about \(P_1\), with \(VP_0=m\). The three lengths \(VP_3,P_1P_4,P_2P_5\) are one. Two distinct pivots have selections on the **original** path with both displacements \(m\). No cut hypothesis is needed.
* **C (type 2, trapezoid).** Both legs \(P_0P_4,P_1P_5\) are unit. There are diameter-isolates \(X,Y\) unit from the pairs \(P_0,P_5\) and \(P_1,P_4\), respectively, with \(XY<1\). At least one pivot has a selection. There is no minimum requirement on its displacement.

These statements will be proved in §§4–7; they do not assume a failure of rarity. Separately, [3135][3135] rules out three equal selected displacements on this path under the same population, rank and ratio assumptions.

## 2. The original ledgers and all minimum regimes

Assume a failure of the theorem. The diameter is rare and all other lengths are rich, so the ratio condition follows from [1319][1319]. Write \(u\) for the number of suppressed leaves, \(i\) for the pin count, \(s=u+i\), \(a_0=6+u\) for the active count and \(B=n-6-u-i\) for the number of supported isolates (isolates with a unit partner, possibly an isolate). Put \(\sigma=D-1\) and \(w=\sqrt{D^2-1/4}-\sqrt3/2\).

If \(u=0\) and there is no cut, the **bare path, no-cut** corollary of [2293][2293] applies directly. No decorated or cut case uses that corollary. Hence assume either \(u>0\) or a cut.

The original active order and positive arcs in [2265, §§1–2][2265] and the ledger of [2946, §1][2946] before any displacement guard have the following consequences. Every selecting unit disk contains all the mates of its pivot, so tight mates are its two actual extremes. Suppressed leaves cannot support an isolate. Each selection uses a distinct isolate and each pivot has at most one selecting site; write \(b\le4\) for the number of selected pivots.

* **No cut.** Let \(L\) count missing original switches among the three unlike-step corners; these use actual neighboring spokes in the diameter word, not chords introduced by suppression. Let \(F\) count missing legs among \(P_0P_4,P_1P_5\) and \(O\) missing ordinary doubles on \(P_0P_5,P_1P_4\). The active unit count is \(5-L-F\), and the number of double-supported isolates is \(b+2-O\). Thus
\[
  n+1\le\mu(1)=5-L-F+B+b+2-O,\qquad s+L+F+O\le b.             \tag{1}
\]
The switch candidate and ordinary side \(P_1P_4\) of the bare path represent different tests: unit length versus an isolate supported by that pair.
* **Cut.** There is one ordinary jump and it is occupied. In the original [1960, identity (1)][1960], let \(g\ge1\) count cut-graph components, \(k\) count unused original switches plus missing outer cut-arm slots, and \(j_E\) count doubly supported isolates not incident to a cut. There is one multiedge component and the straight-step defect is \(u\). Hence
\[
  1\le\mu(1)-n=j_E+1-g-i-u-k,\qquad s+g+k\le j_E\le b.       \tag{2}
\]
For the last inequality, an ordinary double not incident to a cut would have both its unit edges crossing a cut separating its two active support endpoints, impossible. This is the original occupied-jump argument of [2946, §1][2946]; there is no assumption that the cut is unique.

In particular \(1\le b\le4,\ s\le4\), and \(B\ge9\). At span \(z_j=P_{j-1}P_{j+1}<1\), the near unit intersection gives
\[
 \sigma<q_j=Q(z_j^2):=
 \frac{D^2-1}{\sqrt{D^2-z_j^2/4}+\sqrt{1-z_j^2/4}}
 <w<2\sigma/\sqrt3 .                                          \tag{3}
\]
The local bounds of [3135, §1][3135] use only an induced six-path, one selection and the ratio/palette conditions for
\[
  m\ge1/512,\quad 1+1/600<D,\qquad
  (4+2\sqrt2)\sqrt{(D-1)/D}\le\pi,\qquad z_jz_{j+1}\ge D(D-1).
                                                                    \tag{4}
\]
Indeed the span product is Ptolemy on consecutive triples of edges; the two disjoint turn pairs cost at least \(4\sqrt{(D-1)/D}\) and the closing legs cost at least \(2\sqrt{2(D-1)/D}\). In particular \(D<1.274\): at \(1.274\) the square on the left exceeds 10, using \(\sqrt2>1.414\). Also \(D+m<\sqrt3\) by (3).

**Two-short-rank bound.** For each selection we have
\[
                   q_j=m\qquad\text{or}\qquad q_j\ge\sqrt2\,m.       \tag{5}
\]
Suppose \(m<q_j<\sqrt2 m\), and call pairs of length at most \(q_j\) short. The following parts of the short-pair count of [2946, §§3–4][2946] require no absolute displacement cutoff.

1. By [2787, Theorem A][2787] short active pairs are true sibling leaves. No skipped mate is possible: the skipped chord is at least \(2m\sqrt{1-m^2/(4D^2)}\ge\sqrt3m\). Each pivot has at most one retained true leaf mate. Hence at most \(u\) short active pairs occur.
2. On the \(I=n-a_0\) isolates the short graph is planar. A crossing would give a quadrilateral with a right or obtuse angle, forcing a diagonal at least \(\sqrt2 m\); a site inside an edge would require length at least \(2m\). Every supported isolate is strictly exposed by a unit partner's disk, so the hull has at least \(I-i\) vertices. Triangulation gives at most \(2I-3+i\) edges.
3. At any active site the directions of short isolate partners lie within \(\rho=\arcsin(1/(2D))\) of a fixed diameter mate ray. At distance \(l\le w\), the cosine lower bound \((D^2-1+l^2)/(2Dl)\) decreases to \(\cos\rho\) at \(w\). Two partner directions have mutual cosine at most \(1-m^2/(2q_j^2)<3/4\): the cosine bound for two radii in \([m,q_j]\) is increasing in each radius since \(q_j^2<2m^2\). Thus at most two fit in the cone of width \(2\rho<60^\circ\).

The total is at most \(2n-3+s\le2n+1\), too few for two rich lengths. This proves (5). If \(m\ge\sigma\), (3) gives \(q_j<\sqrt2m\), so **all** selections have \(q_j=m>\sigma\), explicitly excluding equality \(m=\sigma\).

**Minimum contacts.** Two supported isolates at distance \(m\) are consecutive on their hull, so there are at most \(B\) such pairs. To recall the local argument of [2249, §2][2249], for each supported \(Z\) choose a unit partner \(R_Z\), possibly an isolate, and set \(N_Z=Z-R_Z\). For any other isolate \(W\),
\[
       N_Z\cdot(Z-W)\ge |Z-W|^2/2,\qquad
       |N_Z-N_W|\le D+|Z-W|\quad(W\text{ supported}).
\]
If a minimum chord skips vertices on both sides, the angle at a skipped vertex is at most \(60^\circ\) because its opposite side is shortest. Strict exposure then makes the endpoint normal arc through that side exceed the sum of the two base angles, at least \(120^\circ\). Both normal arcs would exceed \(120^\circ\), impossible since \(D+m<\sqrt3\).

If \(m<\sigma\), every \(q_j>m\), hence \(m\le q_j/\sqrt2<\sqrt{2/3}\,\sigma\) by (3) and (5). Thus \(D+2m<1.274+.548\cdot .817<\sqrt3\). Each pin has at most three supported minimum neighbors: their normals have pairwise chord below \(\sqrt3\), so lie on one arc shorter than \(120^\circ\) (lift about one of them). A neighbor's normal strictly prefers its own contact direction over all the other directions by the displayed inequality. The contact directions are at least \(60^\circ\) apart. Four such normals on the arc would traverse two entire direction cells between adjacent bisectors, each at least \(60^\circ\) wide, impossible. This is the pointwise test in [2249], without an independence assumption on different pins. No active–isolate minimum is possible by the triangle inequality through a diameter mate. Active minima are consecutive sibling leaves by [2787], at most \(u\). Hence
\[
 n+1\le\mu(m)\le u+B+3i+\binom i2=n-6+2i+\binom i2,
 \qquad i\ge3 .                                                  \tag{6}
\]

If \(m>\sigma\) and \(i=0\), there must be an active minimum. Otherwise the supported pairs give at most \(B\), and each active site contributes at most one mixed minimum because its cone above has width below \(60^\circ\). This would give at most \(B+a_0=n\). Therefore \(u\ge1\); if \(u=1\) the minimum must join its sole suppressed leaf \(V\) to a retained true leaf at the same pivot, by [2787]. The only retained true leaves are \(P_0,P_5\). Thus, up to reversal, \(V\) is strictly inside the fan of \(P_1\) and **\(VP_0=m\)**.

## 3. Original-case table and terminal restoration

This table is exhaustive, read in order. “Full ordinary” means \(F=O=0\). Outside the first row a selection exists by (1) or (2).

| Minimum | Original configuration | Forced data or reason | Exit |
|---|---|---|---|
| Any | No cut, \(u=0\) | Bare path, no unit pair of isolates | [2293][2293] |
| \(m=\sigma\) | Any remaining | (3), (5) force \(q_j=m>\sigma\) | impossible |
| \(m<\sigma\) | No cut, \(u\ge1\) | (1), (6): \(u=1,i=3,b=4,L=F=O=0\) | C |
| \(m<\sigma\) | Cut | (2), (6): \(u=0,i=3,b=4,g=1,k=0\) | A |
| \(m>\sigma\) | \(b\ge3\) | All displacements equal \(m\) | [3135][3135] |
| \(m>\sigma\) | No cut, \(u\ge1,\ b\le2\), full ordinary | Both legs and both actual ordinary doubles | C |
| \(m>\sigma\) | No cut, \(u\ge1,\ b\le2\), not full ordinary | (1): \(b=2, u=1,i=0,L=0,F+O=1\) | B |
| \(m>\sigma\) | Cut, \(b\le2,\ s=0\) | No active sibling, contrary to the pin-free minimum count | impossible |
| \(m>\sigma\) | Cut, \(b\le2,\ s\ge1,\ u=0\) | (2): \(b=2,i=1,g=1,k=0\) | A |
| \(m>\sigma\) | Cut, \(b\le2,\ s\ge1,\ u\ge1\) | (2): \(b=2,u=1,i=0,g=1,k=0\) | B |

For A in the table, the three switches of the bare path are literal lag-three chords, and both cut endpoints lie in \(K\). Any two selectors suffice, even in the four-selector short case. For C, the absence of cuts gives \(XY<1\). No assumption is made in either case that the chosen displacement is minimum.

For B, the pin-free argument above forces the **original** terminal sibling minimum. After reversal if needed the diameter word starts, in oriented cells,
\[
  (P_0,P_1),\ (V,P_1),\ (P_2,P_1),\ (P_2,P_3),\
  (P_4,P_3),\ (P_4,P_5).
\]
The first two advances are on the same side. The three unlike-step corners are \(VP_3,P_1P_4,P_2P_5\); all are unit by \(L=0\) or \(k=0\). Thus \(V,P_1,\ldots,P_5\) gives an **inner** alternating path. At least one of the two original selected pivots is in \(2,3,4\), where its actual mate pair is unchanged. Its displacement determines \(m\). We restore \(P_0\) on the far side of \(V\) from \(P_2\) before measuring the original selectors. In particular a selection at 1 uses \(P_0,P_2\), never \(V,P_2\). There is no assertion of a rich length on a smaller set.

## 4. Common local conventions

We now prove the three statements of §1. The path order and support facts in [2265, §§1–2][2265] can be applied to the induced path and its specified isolates alone, exactly as in [3135, §1][3135]. In that restriction the second distance really is one, the diameter graph is the bare path apart from isolates, and the original geometric facts precede any minimum-gap assumption. Thus:

* Up to reflection the strict cyclic order is \(P_0,P_2,P_4,P_1,P_3,P_5\), each span \(z_j<1\), and only path lags three and four may be unit.
* Each indicated double has just the two named path contacts, by the positive arcs and absence of triple junctions. All the marked isolates are distinct. A selected isolate lies strictly between its pivot and the midpoint of its two mates, so is at distance strictly below one from every other isolate by strict convexity. In B the open fan arc containing \(V\) lies strictly inside each selecting disk by the short-arc argument of [2265, §2][2265].
* The geometric and ratio bounds (3), (4) hold for these local hypotheses, without richness. If \(J(x,y)=(-y,x)\), the near selector at \(j\) is
\[
 P_j+\frac{Q(z_j^2)}{2\sqrt{D^2-z_j^2/4}}
           (P_{j-1}+P_{j+1}-2P_j).                           \tag{7}
\]
The checker measures its displacement directly and all its other distances to marked sites except the two fixed units. In C it also measures the other distances of both ordinary doubles, including \(XY\).

The two measured selectors of A and B have masks \(\sum 2^{j-1}\) over their marked indices. In A reversal leaves masks \(3,5,6,9\) (pairs \(12,13,23,14\)); B uses all six masks \(3,5,6,9,10,12\) because the sibling side has been fixed. In C one selection suffices; reversal reduces to pivot 1 or 2. Additional selectors or other sites not used as anchors are included in the remaining population.

## 5. Alternation, cut width and restoration

For A use \(U=P_0\); for B use \(U=V\). The path \(U,P_1,\ldots,P_5\) is induced and all its lag-three chords are unit. The alternating diameter vectors turn in one sense, with turns below \(\pi/3\); the square of a three-edge chord at successive turns \(t,r\) is
\[
 D^2(1-8\sin(t/2)\sin(r/2)\cos((t+r)/2)).
\]
This decreases strictly with either turn, by \(\cos(t+r/2)>0\) and its symmetric counterpart. Hence the turns alternate \(t,r,t,r\), using only the elementary rotation and three-step calculation in [2265, §3][2265], not that section's closing-leg assumption.

Use \(a=\sin(t/2), b'=\sin(r/2)\) in \([0,1/2]\), and write \(c=\cos(t/2), d=\cos(r/2)\), \(f=e^{it},g=e^{ir}\). In the code the second parameter \(b'\) is called b. Put \(x=2Da,\ y=2Db'\). The switch equation and coordinates in the complex plane are
\[
\begin{split}
 D^{-2}&=1-8ab'(cd-ab'),\\
 P_1&=0,\quad P_2=-D,\quad U=P_2+x(a+ic),\quad P_3=y(-b'+id),\\
 P_4&=P_2+xg(a-ic),\qquad P_5=P_3+ygf(-b'+id).
\end{split}                                                       \tag{8}
\]
Indeed the successive alternating vectors are \(D\) times \(\bar f,1,g,gf,g^2f\). The squared spans in order are \(x^2,y^2,x^2,y^2\) before any restoration.

**A: the cut-width condition.** A necessary condition is \(\operatorname{diam}(K)\ge1\). Here \(P_1=0\), so \(K\subseteq[-1,1]^2\). For efficiency the test is invoked only at primary depth at least 16 and when the lower diameter endpoint exceeds the grid floor of \(1.22\); skipping it elsewhere is a relaxation.

Cover the square by the \(64^2\) closed cells \([i,i+1]\times[j,j+1]\) in units of \(1/32\), \(-32\le i,j<32\). Discard a cell only if its squared-distance lower bound to some path site is **strictly** above one. For each of the eight unoriented directions
\[
 (1,0),(2,1),(1,1),(1,2),(0,1),(1,-2),(1,-1),(2,-1),
\]
write the direction as \((r,s')\), so \(r\ge0\). The cell projection, still in grid units and unnormalized, is exactly
\[
 [ri+s'j+\min(0,s'),\quad ri+s'j+r+\max(0,s')].
\]
Let \(H\) be the maximum upper minus the minimum lower across retained cells, separately per direction. Reject if no cell remains, or if **every** direction has
\[
              16H^2<15\cdot32^2(r^2+(s')^2).
\]
Indeed consecutive directions modulo \(\pi\) have gaps at most \(\arctan(1/2)\). A segment of length one has some absolute normalized projection with square at least
\[
 \cos^2\big(\tfrac12\arctan(1/2)\big)
 = (1+2/\sqrt5)/2>15/16.
\]
The enclosing widths make that impossible. No diameter of the primary box's center configuration is substituted for a box bound.

**B: the true endpoint.** Use a marked index among \(2,3,4\) for \(m\); the checker takes 3 if present and otherwise uses the common span \(y\) of indices 2 and 4. Put \(e=m/(2D)=\sin(\gamma/2)\), \(l=\sqrt{1-e^2}\). The true first turn is \(t+\gamma\) since the leaf \(V\) is strictly intermediate. Thus
\[
 P_0=V+m(\sin(t+\gamma/2),\cos(t+\gamma/2)),\qquad
 z_1=2D(al+ce).
\]
The other spans are unchanged. The anchor list keeps \(V\) as well as \(P_0\). The checker uses \(VP_0=m,\ VP_2=x,\ VP_1=D,\ VP_3=1\); it permits unit as a relaxation for \(VP_4,VP_5\) and for \(P_0P_3\). It intersects the squared minimum range with the displacement interval at **both** marked original pivots.

## 6. The ordinary trapezoid

For C put \(A=P_0,\ B'=P_1,\ E=P_4,\ F'=P_5\), in cyclic order \(A,E,B',F'\). The two equal diameters \(AB'=EF'=D\) and equal legs \(AE=B'F'=1\) force reflection symmetry of these four sites across the perpendicular bisector of \(AF'\). In fact the triangles \(AEF'\) and \(F'B'A\) are congruent and \(E,B'\) lie on the same side of \(AF'\). Choose
\[
 A=(-x/2,0),\quad F'=(x/2,0),\quad B'=(y/2,h),\quad E=(-y/2,h).
\]
Here \(0<x,y\le1\). Let \(\delta=(x-y)/2,\ c=(x+y)/2\). The equations give
\[
 |\delta|\le1/2,\qquad h=\sqrt{1-\delta^2},\qquad
 c=\sqrt{D^2-1+\delta^2},\qquad x=c+\delta,\quad y=c-\delta .
\]
The two actual ordinary isolates must be
\[
 X=(0,\sqrt{1-x^2/4}),\qquad Y=(0,h-\sqrt{1-y^2/4}).
\]
The other choices have vertical separation greater than one from the opposite row since \(h\ge\sqrt3/2\).

The third parameter, besides \(D,\delta\), is \(t=\sin(\theta_1/2)\in[0,1/2]\) for the original first turn. Write \(k=\sqrt{1-t^2}\). The cyclic order is clockwise with \(A,F'\) as drawn. Rotate \(A-B'\) clockwise by \(\theta_1\) about \(B'\) to obtain \(P_2-B'\). Hence
\[
 W=2t(ct-hk,\ ck+ht),\qquad P_2=A+W,\qquad v=E-P_2=(\delta,h)-W .
\]
The two diameter circles at \(P_2,E\) determine \(P_3\). It lies to the right of the oriented polygon edge \(P_2E\), so
\[
       P_3=E-\tfrac12 v-\sqrt{D^2-|v|^2/4}\,J(v/|v|).
\]
By (4), \(D(D-1)\le |v|=z_3<1\), so this division is bounded away from zero. The components of the unit vector can be intersected with \([-1,1]\). No presumed switch equality or relative size of \(x,y\) was used.

## 7. Exact rank and population checks

The [checker](verify.cpp) and its [source diff](source.diff) from the [public 3135 verifier][3135c] accompany this proof. The interval and rank routines are unchanged, as is the population cover except for accepting eight or nine anchors. The principal details are included here to specify their application.

* Every parameter box uses closed endpoints in units of \(2^{-34}\). Products use all four corners with signed 128-bit intermediates; quotients on positive denominators use an outward reciprocal interval. For square roots a floating-point seed is corrected by exact integer tests to the floor, then one grid unit is added for an upper bound. Clipping radicands at zero is used only for nonnegative true quantities. The integer bounds and assertions of [3135, §4][3135] are retained. In particular signed products of endpoints bounded by \(2^{61}\) fit in the working type. The outer diameter interval rounds \(1+1/600\) down and \(1.3\) up, using (4); in (8) the switch expression is first intersected with \([100/169,1]\) rounded outward. Primary subdivision uses the first widest coordinate and a shared floor midpoint, with an assertion failure for a live depth-40 box.
* Fixed diameters and units are not counted as low. The four span squares are bounded by \([1/512^2,1]\) and the adjacent product test (4); the remaining nonconsecutive path pairs are measured except fixed switches or legs. A unit is allowed for unresolved path lags three and four when the interval contains one. All other anchor comparisons are as specified in §§4–6. In A and C a selected displacement only supplies an **upper** bound on \(m\); in B it equals \(m\). The same selector distance can be enclosed both by (3) and by coordinates, with both intervals required to be hit, which does not require different labels.
* As in [3135, §3][3135], the forced low squared intervals, sorted by upper endpoint, require at most nine low ranks. Starting from the greatest permitted first rank (bounded also by the first interval's upper endpoint), advance greedily when an interval lies above the current rank. Each new rank is the smaller of four times the preceding rank and that interval's upper endpoint. Such a greedy rank dominates the corresponding true rank: if the current interval remains above the greedy value then its true hit is at a later index, bounding the next true rank from above. Reject if more than nine ranks are needed or fourfold growth cannot reach one by rank ten. With \(s'\) strictly disjoint ordered low intervals, the lower endpoint at zero-based index \(j\) divided by \(4^{9-s'+j}\) and rounded down gives a further lower bound on \(m^2\).
* The origin is a path site in A and B and a midpoint of two sites in C, so every additional site lies in \([-2,2]^2\). At depth at least 16, cover it by closed quarter-squares. For a possible site in a square, reject for an anchor distance forced below the minimum bound or above the diameter, permit any anchor contact meeting one or \(D\), and test all remaining low intervals jointly with the base list. Merge retained squares into rectangles only when the bounding rectangle has squared diagonal strictly below the lower bound for \(m^2\). A new unmerged square is recorded when its side squared is below that bound divided by 256; otherwise subdivide. Each such rectangle contains at most one original site. A has eight anchors and requires at least eleven additional sites; B and C have nine anchors and require at least ten. Reaching this many rectangles or exceeding 7,500 auxiliary visits keeps the primary box for further subdivision. Only a completed cover by too few rectangles excludes it.

The [replay](replay.txt) gives the following totals, with separate counts by mask and reason in the file.

| Type | Masks | Primary visits | Maximum depth | Auxiliary visits | Open |
|---|---|---:|---:|---:|---:|
| A | 3, 5, 6, 9 | 85,524 | 22 | 13,928,390 | 0 |
| B | 3, 5, 6, 9, 10, 12 | 27,082 | 17 | 68,777 | 0 |
| C | 1, 2 | 159,890 | 25 | 61,350,703 | 0 |

This proves the three local obstructions and, by the original-case table, the theorem. \(\square\)

**Regression.** Deliberately disable the cut-width rejection until depth 31 in A. The remaining boxes in mask order number \(7,5,7,7\), all near the heptagonal value \(a=b'=\sin(\pi/14)\). For instance, the first box of mask 3 in grid units is
\[
 a\in[3822583808,3822714880],\qquad b'\in[3822583808,3822845952].
\]
The [regression transcript](regression.txt) records every retained box and checks that the width test excludes the entire box. These are unresolved boxes of a **weaker finite test**, not asserted realizations or counterexamples. The proof run never treats a depth limit as an exclusion.

**Reproduction.** Use C++20 with signed 128-bit integer support and assertions enabled:

    sha256sum -c 3136.sha256
    g++ -O3 -std=c++20 verify.cpp -o verify
    ./verify | diff -u replay.txt -
    ./verify regression | diff -u regression.txt -

The [source roster](sources.tsv) pins eight mathematical texts and the preceding verifier.

[1319]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[1960]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[2249]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2293]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/bare-six-vertex-diameter-path-strict-no-cuts-all-orders-2293/theorem.md
[2787]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[2946]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[3135]: https://github.com/blakestone-x/math/blob/ee4846d03ef73a0c3b88570a15aec739e30ebb0f/Erdos-132-convex-lattice/three-selections-six-population-3135/theorem.md
[3135c]: https://github.com/blakestone-x/math/blob/ee4846d03ef73a0c3b88570a15aec739e30ebb0f/Erdos-132-convex-lattice/three-selections-six-population-3135/verify.cpp
