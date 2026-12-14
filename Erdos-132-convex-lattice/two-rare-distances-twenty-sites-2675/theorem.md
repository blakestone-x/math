# Two rare distances on twenty planar sites

**Theorem.** In every set of twenty distinct points of the Euclidean plane, there are two **different realized positive distances** each occurring on at most twenty unordered pairs.

This is the order-twenty case of [Erdős–Pach #132](https://www.erdosproblems.com/132), not a proof at arbitrary order. The proof combines earlier geometric results with two residual arguments. A strict minimum leaves just one candidate contact count before a seven-site obstruction. In the remaining weak case, the two jumps beside a single diameter force one of several forbidden local patterns. None of the arguments infer multiplicity on a subset from multiplicity on the original set.

## 1. Reduction and case ledger

Call a length *rare* if its unordered multiplicity is at most twenty, and *rich* otherwise. Suppose the conclusion fails. By [2199][b2199] the diameter graph is a forest and there are at least three distinct distances. The diameter is therefore rare and every smaller realized distance occurs at least 21 times. There are at least two diameter pairs by [1930][b1930]. There are **at most nine** lengths, because
\[
                      2+9\cdot21>\binom{20}{2}.
\]
No classification of eight-distance sets is needed.

Scale the second largest distance to one. Write \(D>1\) for the diameter, \(m\) for the minimum positive distance, and
\[
 p=D^2-1,\qquad
 w_*=\sqrt{D^2-1/4}-\sqrt3/2,\qquad w_*^2+\sqrt3w_*=p.
\]
Call distances below one *low*. By [1319][b1319] each ratio of successive lengths through one is at most two. Prepend successive halvings of the smallest if necessary to obtain the permitted list
\[
 0<\lambda_1<\cdots<\lambda_7<\lambda_8=1<D,\qquad
 \lambda_{j+1}\le2\lambda_j\quad(1\le j\le7).                 \tag{1}
\]
The list need not be filled, and (1) imposes no ratio at the last step to \(D\).

A *component* below means a diameter component containing an edge. Call its vertices *active*; all other sites are diameter isolates. A *cut* is a unit pair between isolates. Write \(h=\beta+f\) for the number of components, with \(\beta\) containing at least two edges and \(f\) single edges. A single edge counts as a star. Each cut occupies one of the \(h\) jumps between consecutive component blocks in the cyclic diameter list, including the wrap; see [1960 §1][b1960] and §2 below. Let \(r\) count the occupied jumps, not the individual cuts. Thus \(r=0\) iff there are no cuts. The strict and weak ranges are respectively \(m<w_*\) and \(m\ge w_*\).

Apply these rows **in order**, stopping at the first applicable one. An earlier theorem giving two rare lengths contradicts the assumption outright.

| Conditions | Exclusion |
|---|---|
| \(h=1\), any minimum and cuts | [2563][b2563], one component |
| \(h=2,\ r=0\), either range | [2564, item 1][b2564] |
| \(h=2,\ r=1\), either range | [2570][b2570] |
| \(h=2,\ r=2\), either range | [2572][b2572] |
| \(h\ge3,\ f=0\), any minimum and cuts | [2564, item 2][b2564] |
| \(h\ge3\), all stars | [2183, all-deficit corollary][b2183] for three, [2086][b2086] for four or more |
| \(h\ge3\), nonstar present, strict, with or without cuts | §3 below |
| \(h\ge3\), weak, no cut | [2569][b2569] |
| Weak with cuts, \(\beta=1,\ f=2\) | [2574][b2574] |
| Weak with cuts, \(\beta=1,\ f\ge3\) | [2578][b2578] |
| Weak with cuts, \(\beta\ge2,\ f\ge2\) or \(\beta\ge3,\ f=1\) | [2581][b2581] |
| Weak with cuts, \(\beta=2,\ f=1\), nonstar present | §4 below |

Indeed the small-palette results in the first five rows hold from order nineteen with at most nine distances, without any strictness or minimum hypothesis. In particular one-occupied and no-cut cases at \(h=2\) require no inference about the growth of a support count after adding a point. The four cited fixed-order weak results all include equality. Once the all-star and \(f=0\) rows have been removed, \(h\ge3\) requires \(\beta,f\ge1\) and \(\beta+f\ge3\), yielding exactly the listed weak-cut alternatives.

**Rule for the local certificates.** When a local result below asks for nineteen sites, keep its named sites and fill to nineteen arbitrarily from the twenty. A named diameter and a named unit pair remain, (1) still holds as an *allowed* list, and in the weak range the new minimum is still at least \(w_*\). We use no nineteen-site global rarity or richness premise, no new gap test on the sublist of realized lengths, and no preservation of the diameter graph, hull size or contact counts after deletion. Only expressly prescribed pairs and cyclic orders must persist, and these are properties of the named points themselves.

## 2. Common accounting for the two residual cases

Here \(h\ge3\) and there is a nonstar. Choose diameter segments in three different components. Two projective directions have separation at most \(\pi/3\). Orient these two vectors to make that angle. Their sum has length at least \(\sqrt3 D\); exchanging heads does not change the sum and gives two vectors of length at most one, by component separation. Thus
\[
                            D\le2/\sqrt3<1.16.                \tag{2}
\]

### Active paths, marks and arms

We recall the part of [1964 §§1–2][b1964] and [1960 §§1–2][b1960] used here. Let \(A\) be the \(a\) active vertices. They are strictly exposed by diameter disks at their mates. In the cyclically indexed active polygon list the ordered diameter cells \((x,y)\), \(x<y<x+a\), including translates by \(a\), in lexicographic order. Disjoint diameters cross, so both coordinates are nondecreasing. Every index occurs in both, and steps advance one coordinate by one or both by one. A half-period sends \((x,y)\) to \((y,x+a)\). A simultaneous advance is a *jump*. The forest has \(a-h\) edges, so the \(a\) coordinate advances in a half-period give \(h\) jumps. Starting just after a jump, each run between jumps forms one component, successive single steps attaching new vertices. The two lists of coordinates over this half-period cover the active sites once, in cyclic order.

At a jump \((W,R)\to(N,S)\) call \(WN,RS\) the ordinary sides and \(WS,NR\) the crossed legs. A pivot's diameter mates form a fan. Suppress the \(u\) strictly intermediate mates over all fans, in the sense of [1964 §1][b1964]. These are distinct leaves, one per repetition of the same single step. No jump loses an endpoint. Each component retains a path: every original vertex of degree at least two keeps both extremes, and only leaves are removed. The retained path has two vertices for a single edge, three for a multiedge star and at least four for any nonstar (at least two vertices of degree at least two). Write \(e\) for the number of multiedge stars, so \(\beta-e\ge1\).

Let \(C\) consist of the \(c\) endpoints of cuts; let \(g\) count the connected components of the cut graph on \(C\). With no cuts put \(c=g=r=0\). A cut endpoint is strictly exposed by the unit disk at its cut partner. A cut crosses every diameter and every disjoint unit pair, and all pairs of other sites on the same closed side of its line are low, by [1960 §1][b1960]. Thus \(A\cup C\) is in strictly convex position. Cutting the cyclic order at a cut gives two chains of actives, with diameters going between them, and the chosen cut in the wrap jump. Each occupied jump has two *shores*, the ordered lists of cut endpoints in its two ordinary gaps. The cut cells there are monotone, beginning first-first and ending last-last. The gaps belong to unique steps. There are \(c-g\) cuts, \(g\ge r\), \(c\ge2r\). In particular endpoints at different jumps do not form a unit pair.

The available unit marks within \(A\) are the two crossed legs per unoccupied jump (a *vacancy*) and one mark per switch between unlike consecutive single steps. This is the row-column mark rule of [1964 §2][b1964], with occupied jumps removed by [1960 §2][b1960]. There are \(a-2h-\beta-u\) switches, since there are \(a-2h\) singles, of which \(\beta\) start runs and \(u\) repeat. The ordinary sides at every jump are low: they are between components, and are edges of the active polygon, so a diameter in a third component is disjoint and noncrossing with them. If a side had length one, the two diagonals of these four points would total more than \(D+1\) while both are at most one. Write \(M\) for the missing crossed legs at vacancies and \(L\) for missing switch marks. The active unit contribution is at most
\[
                        a-\beta-u-2r-M-L.
\]
A switch for three successive cells \((Z,V),(Z,R),(W,R)\) tests the mark \(WV\). At an occupied jump there are four possible unit *arms* between \(C\) and \(A\): the first cut endpoint on each shore to the starting active vertex of the opposite shore, and the last to the ending active vertex there. If a shore is a singleton it offers both. These are all possibilities by [1960 §2][b1960]; let \(K\) count the missing arms. No occupied jump contributes a crossed leg.

### Double contacts and the unit inequality

Let \(B\) be the \(b\) isolates with a unit partner, including \(C\), and let \(I\) be the \(i\) other isolates. Then \(b=20-a-i\). A site of \(E=B\setminus C\) has only active unit partners. The intersection of the closed unit disks at \(A\) has interior: the center of an axis-aligned bounding box is within \(D/\sqrt2<1\) of every active site. By [2255 §2][b2255] there are no triple contacts, and the visible circles give one positive arc each, at precisely the retained active vertices. Their order agrees cyclically with that of the retained centers. Indeed at an interior point \(X\) of the arc at \(P\), the vector \(P-X\) strictly exposes \(P\) among the centers: for \(Q\ne P\),
\[
              (P-X)\cdot(Q-P)<-\tfrac12|Q-P|^2
\]
by expanding \(|Q-X|^2<|P-X|^2\). Thus the reversed outward normals run through the supporting directions of the active polygon in order. Since there are at least three visible centers, each contact of two circles corresponds to a different consecutive gap.

Consequently every site of \(E\) has one or two unit partners; the \(j\) double contacts select distinct gaps in the retained cyclic order. A non-jump gap joins two mates of a pivot, since suppression only collapses runs of like steps. Their mutual distance is at most one (no diameter triangle). The nine-slot obstruction [2541][b2541] forbids a common unit partner of two such mates under (1) at any order at least nineteen. At an occupied jump neither ordinary side can be selected: its ends lie on opposite sides of a cut at that jump, and the two unit contacts from a site of \(E\) would both have to cross the cut. Hence
\[
                    j\le \min\{2(h-r),\,b-c\}.                \tag{3}
\]
Each double is low to every site except its two supports.

Adding the four unit contributions gives
\[
 21\le (a-\beta-u-2r-M-L)+(c-g)+(4r-K)+(20-a-c-i+j),
\]
or
\[
          j-M+r-K\ \ge\ 1+\beta+u+i+L+(g-r).                 \tag{4}
\]

### A local obstruction at a vacancy

A vacancy incident to a multiedge component cannot have **both** crossed legs unit and **both** ordinary sides selected. Read towards the vacancy from this component, reversing the order and exchanging the two coordinate chains as needed. The last two original cells and the next are
\[
                      (Z,R),(W,R),(N,S).
\]
Use original cells here, even if a fan has intermediate leaves. The five sites occur in cyclic order \(W,N,R,S,Z\) up to reflection, and \(WR=RZ=NS=D\). In addition to the low ordinary sides, \(WZ\) is low: it joins consecutive active sites in one fan, is not a diameter by acyclicity, and a diameter in another component would give the same diagonal-sum contradiction as for the ordinary sides were \(WZ=1\). Both \(ZN,ZS\) are at most one by component separation. We have \(WS=NR=1\), and the two doubles \(X,Y\) have precisely \(XW=XN=YR=YS=1\), with all their other pairs low. These are exactly the seven measured sites of [2302 §1, Theorem 1][b2302], which permits \(ZN\) or \(ZS\) to be unit and leaves twelve further sites unrestricted apart from (1). The retention rule gives a contradiction, **without** any minimum condition.

## 3. Strict minimum: \(m<w_*\)

Since \(h\ge3\) and a nonstar is present, \(a\ge2h+2\ge8\). At \(a=8\) there are just a four-vertex path and two single edges, excluded by [2180][b2180]. Thus \(a\ge9\) and \(b\le11\). Also \(b\ge2\): with cuts use \(c\ge2\), and without cuts use (4) and \(\beta\ge1\).

We bound the minimum pairs in four disjoint classes.

* **Inside \(A\).** By the active test in [2106 §1][b2106] before imposing sibling separation, at \(D<5/4\) only two leaves sharing a pivot can be this close. Explicitly, for a non-diameter pair without a common mate the Ptolemy or projection estimate there gives separation at least \(p\) or \(p/D\), both above \(w_*\). With a common mate and a nonleaf endpoint the three-edge path estimate there gives separation above \(w_*\). For each pivot the minimum pairs between its leaves must be consecutive among those leaves in their short fan arc; a skipped leaf would be closer. A nonstar with \(u_s\) suppressed leaves has \(2+u_s\) leaves split among at least two pivots (the two ends of its retained path have different neighbors). A multiedge star has \(2+u_s\) leaves in one group. A single edge contributes nothing. Thus at most \(u+e\) minimum pairs lie inside \(A\).

* **Between \(A\) and \(B\).** Use [2221, mixed theorem, case (a)][b2221], applicable by (2) and \(m<w_*\). Such pairs form a matching, and every unit partner of a matched isolate must be a diameter mate of its matched active vertex. A cut endpoint cannot match since it has an isolate partner. A double in \(E\) cannot match by [2541][b2541] applied to its two supports at this common pivot. There are at most \(b-c-j\) pairs.

* **Inside \(B\).** The same [mixed theorem, part 3][b2221] gives maximum degree two and no minimum cycle on at most eleven vertices. Since \(2\le b\le11\), there are at most \(b-1\) edges.

* **Touching \(I\).** Let \(G_I\) be the minimum graph induced on \(I\), and put \(\ell=|E(G_I)|-\tau(G_I)\), where \(\tau\) denotes minimum vertex-cover size. The [mixed theorem, part 2][b2221] bounds edges from \(I\) to \(A\cup B\) by \(3i-\tau(G_I)\). This gives at most \(3i+\ell\) edges touching \(I\), counting internal edges just once.

From \(j\ge1+\beta+u+i-r\) and \(j\le b-c\) we obtain
\[
             2i\le19-a-u-\beta-c+r\le9,
\]
so \(i\le4\). For \(i\le3\) we have \(\ell\le1\), by considering the triangle or its subgraphs. For \(i=4\), four equidistant planar sites are impossible, so there are at most five edges. Four or more edges require a cover of at least two vertices. Thus \(\ell\le3\).

The minimum is rich. Summing and substituting once more for \(b,j\) gives
\[
 \begin{aligned}
 21&\le u+e+(b-c-j)+(b-1)+3i+\ell,\\
 2a+(\beta-e)+(c-r)&\le17+\ell.                             \tag{5}
 \end{aligned}
\]
The left side of (5) is at least 19, forcing \(i=4\) and \(a=9\). Hence \(h=3\), and
\[
                    5+u+\beta-r\le j\le2(3-r)
\]
forces \(u=0,\ \beta=1,\ r=0,\ j=6\). The graph apart from isolates is one bare five-vertex path and two single edges. In (4) all six selections are needed and no mark may be missing. At either jump beside the five-vertex path both legs are unit and both sides selected, contradicting §2. This proves the strict row of the ledger.

## 4. Weak minimum with cuts, two multiedge trees and one single edge

Here \(\beta=2,\ f=1,\ h=3,\ r\ge1,\ m\ge w_*\), with a nonstar present. We give the order-twenty saturation and population argument explicitly. The local patterns and the angular calculation are adapted from [2334][b2334] and [2337][b2337]; **their global order-nineteen conclusions are not being applied.**

For each vacancy count its selections minus its missing legs. Every vacancy borders a multiedge component. By the obstruction at the end of §2 its score is at most one. Equality has just two forms:

* \(F_1\): both legs unit and one selected side;
* \(A_2\): one leg unit and both sides selected.

For each occupied jump count one minus its missing arms, at most one. The three scores sum to the left side of (4), whose right side is at least three. Thus every score is one, and
\[
                   u=i=L=K=0,\qquad g=r.                   \tag{6}
\]
All components are bare paths, all switch marks are present, and all four arms at every occupied jump are unit. Write \(t_1\ge t_2\ge2\) for the **edge counts** of the two longer paths. If \(t_1\le3\), the possibilities \((2,2),(3,2),(3,3)\) are excluded respectively by [2183][b2183], [2180][b2180], [2172][b2172]. Hence \(t_1\ge4\), and \(a=t_1+t_2+4\ge10\). The all-order scale lemma [2334 §1][b2334], using a nonstar tree, three components and a cut, gives
\[
                              p<159/1000.                 \tag{7}
\]

We inspect the two jumps adjacent to the single edge.

### Both vacant

The third jump must be occupied. The vacancy next to the longer path cannot be \(F_1\). Read towards the single edge from that path, orienting the chains so the last three path cells and the single edge are
\[
                   (Z,V),(Z,R),(W,R),(N,S).
\]
This is possible because the path is bare, so its single steps alternate. The cyclic order is \(W,N,V,R,S,Z\) up to reflection. We have \(ZV=ZR=WR=NS=D\), and \(WV=1\) by (6). If the vacancy is \(F_1\), then \(WS=NR=1\). Take a cut at the third jump for the wrap. Each of \(WN,RS,WZ,VR,ZN,VS\) is low since the corresponding endpoints are on a common chain. Also
\[
                 WR+ZS<WS+RZ,\qquad WR+VN<WV+NR
\]
by strict convexity, so \(ZS,VN\) are low. The single selected double has exactly its two unit contacts at \(WN\) or \(RS\), all its other pairs low. Thus all unlisted pairs of the seven sites are low. This contradicts [2309 §1][b2309] with twelve further sites, by the retention rule. The vacancy in question is therefore \(A_2\).

Now **relabel** the three consecutive cells at the two vacancies as
\[
                 (Z,T),(W,R),(N,S)
\]
with the single edge in the middle and the \(A_2\) vacancy on the left. Exchange chains if needed so the right vacancy selects \(WN\); it has at least one selection. In cyclic order \(Z,W,N,T,R,S\) exactly the three diameters \(ZT,WR,NS\) occur, since the edges are in distinct components. The low sides \(ZW,TR,WN\) carry three distinct doubles with exactly those contacts, mutually low and within one of all six sites. Apply [2291 §1, Theorem 1][b2291] with its letters
\[
                        (B,P,K,F,Q,O)=(Z,W,N,T,R,S).
\]
Indeed eleven sites remain after the six and these three doubles. At most two of the eleven are further diameter mates of the six, since each of the outer diameters is a terminal edge of a bare path and the middle is a whole component. Any six of the other sites serve as the required auxiliaries: within one of the six letters and low to all three doubles. Their mutual distances are unrestricted. The theorem forces **both** \(ZR,WT\) low, impossible for the left \(A_2\).

### One occupied, one vacant

Read towards the single edge \((W,R)\) from the occupied jump. Let \(ZT\) be its last-last cut, with \(Z\) preceding \(W\) and \(T\) preceding \(R\), and let \((N,S)\) be the next diameter. The cyclic order is \(W,N,T,R,S,Z\) up to reflection. We have
\[
                WR=NS=D,\qquad ZT=RZ=WT=1.
\]
The arms give no same-shore units \(WZ,RT\); both pairs are low. So are \(ZN,ZS,TN,TS\), as \(N,S\) belong to the third component, and the ordinary sides \(WN,RS\).

For \(F_1\), add \(WS=NR=1\) and one double at \(WN\) or \(RS\). All other pairs among the seven are low. This is the forbidden [Cut-F pattern, 2334 §2][b2334]. For \(A_2\), exchange chains if needed so \(WS=1\), \(NR\) low, and add both doubles at \(WN,RS\). All other pairs among the eight are low. This is the forbidden [C–A₂ pattern, 2337 §§2–3][b2337]. The two tests use (1), (7) and the weak minimum. The retention rule supplies the remaining twelve or eleven sites respectively without further restrictions.

### Both occupied

At least one of the four adjoining shores is a singleton. Otherwise \(c\ge8\), so the hull has at least \(a+c\ge18\) strict vertices. If its number of vertices is \(H\), the Altman–Fishburn theorem gives at least \(\lfloor H/2\rfloor\) distances among them. At most nine are allowed, so \(H=18\) or \(19\) and equality holds. By the equality classification the polygon is regular or, for \(H=18\), possibly a regular 19-gon minus one vertex. See [Fishburn (1995)](https://www.sciencedirect.com/science/article/pii/092577219400020V) and the precise combined statement in [Amit–Claude, Theorem 9](https://hexagonmath.org/pdf/2610.00534v3#page=7). Every vertex is then a diameter endpoint: in the even regular case use the opposite vertex, and in the odd case at least one of the two farthest vertices remains. The diameter of the hull is that of the original set, even with extra sites on its edges or in its interior. This contradicts the exposed but inactive cut endpoints.

We need a sharper scale than (7). Choose the two terminal diameters of the longer path, one diameter of the other path and the single edge. These four diameters induce just those edges since \(t_1\ge4\). Add the last-last and first-first cuts immediately before and after the single edge. The six chosen chords are disjoint in endpoints and pairwise properly crossing. Their projective order is the order of first ends on the hull: crossing makes the endpoint list repeat on the opposite ends, and for positively ordered \(P_i,P_j,Q_i,Q_j\) the determinant of \(Q_i-P_i,Q_j-P_j\) is positive, so the directed angles increase within a half-turn. The cuts flank the single edge in this order. In particular they are not neighboring directions, including at the wrap, since the other three diameters lie on the complementary portion.

For a projective angular gap \(\theta\), orient the two chord vectors to form that angle, reversing one at the wrap if necessary. Exchanging heads gives two cross lengths at most one by inducedness or inactivity. A diameter-cut gap therefore satisfies \(D^2+1+2D\cos\theta\le4\) and a diameter-diameter gap satisfies \(2D\cos(\theta/2)\le2\). With
\[
            \chi=\arccos((2-p)/(2D)),\qquad \psi=\arccos(1/D)
\]
four gaps cost at least \(\chi\) each and two at least \(2\psi\) each, hence \(\chi+\psi\le\pi/4\). Both angles increase with \(p\) in (7). At \(p=1/8\),
\[
 \cos(\chi+\psi)
   =\frac{2-p-p\sqrt{8-p}}{2(1+p)}
   <\frac7{10}<\frac1{\sqrt2}
\]
using \(\sqrt{63/8}>14/5\). Thus \(p<1/8\).

Reverse and exchange the chains as necessary so the singleton shore is on the left in the second coordinate. Write \((A,B)\) for the terminal diameter before the left jump and \((W,R)\) for the single edge, using local letters for sites. Let \(ZT\) be the left last-last cut with \(T\) the singleton, and \(NS\) the right first-first cut. The cyclic order, omitting \(B\), is \(W,N,T,R,S,A,Z\) up to reflection. All arms are present, the singleton providing **both** \(AT,WT\). Thus
\[
                WR=D,\qquad ZT=RZ=WT=NS=RN=WS=AT=1.
\]
Every other pair among the seven is low. Indeed \(WZ,RT,WN,RS,AZ\) are excluded by the arm rule and \(AR\) is an occupied crossed leg. The pair \(AW\) lies on one chain at the right cut. Neither \(AN\) nor \(AS\) is an arm since \(A\) is in neither component adjoining that jump. The four pairs between the two cuts cannot be unit because cuts do not join different jumps. Finally \(AB=D\) and \(B\) is within one of \(W,R,Z,T,N,S\), using component separation and inactivity. This is exactly [C–C, 2337 §§2,4][b2337] at \(p\le1/8\) and weak minimum with eleven further sites. The retention rule gives the last contradiction.

The ledger is exhausted, proving the theorem. \(\square\)

## 5. Scope and reproduction

The numerical references are to public antecedents at [commit 68d307d31c0f](https://github.com/blakestone-x/math/tree/68d307d31c0f8a2e2431eaa07c0f9f6067158c95). [antecedents.sha256](antecedents.sha256) records the 26 directly cited source files, with paths relative to that repository root. To check those bytes, run `sha256sum -c /path/to/antecedents.sha256` from a clean checkout of that commit. This list pins the cited statements and proofs; external literature and the underlying computations in their own directories retain their original dependencies.

The additional work here is the exhaustive scope ledger, the common contact budget applied at twenty, the strict minimum count and the weak two-path population and pattern transfer. The geometric inputs, including the earlier computer-assisted local obstructions, are imported results rather than searches repeated here. In particular:

| Source used locally | Named sites | Additional sites | Extra conditions beyond (1) and named data |
|---|---:|---:|---|
| [2541][b2541] | 4 | full set | at least 19 sites |
| [2302 §1][b2302] | 7 | 12 | none |
| [2309 §1][b2309] | 7 | 12 | none |
| [2291 §1][b2291] | 9 | 6 qualifying auxiliaries | auxiliary bounds checked in §4 |
| [2334 §2][b2334] | 7 | 12 | weak minimum, \(p\le159/1000\) |
| [2337 §§2–3][b2337] | 8 | 11 | weak minimum, \(p\le159/1000\) |
| [2337 §§2,4][b2337] | 8 | 11 | weak minimum, \(p\le1/8\) |

Run `python3 -I -B verify.py` and compare with [replay.txt](replay.txt). This supplementary check enumerates the abstract case split (including unrealizable choices), computes the small graph excess, tests the strict ledger before the local obstruction and the weak jump-score alternatives, and checks elementary capacity and angle inequalities using integers and rational numbers. The counts are not counts of point configurations. This script does not prove the imported geometric theorems or the transfers.

[b1319]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[b1930]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/unique-diameter-two-rare-distances-1930/theorem.md
[b1960]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[b1964]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[b2086]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/diameter-star-forests-all-deficits-2086/theorem.md
[b2106]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/minimum-distance-rarity-supported-forests-2106/theorem.md
[b2172]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/three-components-two-hinges-2172/theorem.md
[b2180]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/three-components-one-hinge-2180/theorem.md
[b2183]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/three-diameter-stars-low-deficit-2183/theorem.md
[b2199]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[b2221]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/strict-gap-matched-seam-geometry-2221/mixed.md
[b2255]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
[b2291]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/six-auxiliary-sites-three-diameter-full-legs-and-weak-no-cut-forests-2291/theorem.md
[b2302]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/n19-two-nonstar-diameter-trees-weak-no-cuts-2302/theorem.md
[b2309]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/three-diameter-one-selected-full-jump-obstruction-2309/theorem.md
[b2334]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/n19-weak-cut-arm-obstruction-and-multiedge-count-2334/theorem.md
[b2337]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/n19-weak-cuts-two-multiedge-trees-and-one-edge-2337/theorem.md
[b2541]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/nine-slot-diameter-seam-obstruction-2541/theorem.md
[b2563]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/connected-nine-labels-all-orders-2563/theorem.md
[b2564]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/two-no-cut-and-multiedge-small-palette-2564/theorem.md
[b2569]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/twenty-weak-no-cut-many-components-2569/theorem.md
[b2570]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/one-occupied-jump-nine-labels-all-orders-2570/theorem.md
[b2572]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/both-occupied-jumps-nine-distance-transfer-2572/theorem.md
[b2574]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/twenty-weak-one-multiedge-two-edges-cut-2574/theorem.md
[b2578]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/twenty-weak-one-multiedge-many-edges-cut-2578/theorem.md
[b2581]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/twenty-remaining-weak-mixed-cut-2581/theorem.md
