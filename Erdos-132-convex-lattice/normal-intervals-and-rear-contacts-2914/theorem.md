# Disjoint normal arcs and a two-rear contact bound for planar minimum graphs (2914)

Let \(P,B\) be disjoint finite sets of planar sites with all pairwise distances at least \(m>0\). Sites of \(P\) are called pins. A contact is a pair at distance \(m\). Fix, once for each \(Z\in B\), a unit normal \(N_Z\) strictly exposing it among all sites:
\[
          N_Z\cdot(Z-W)>0 \quad(W\in(P\cup B)\setminus\{Z\}).
\]
Write \(H_j\) for the assumption that whenever \(Z,Z'\in B\) have \(|Z-Z'|\le jm\), their chosen normals have smaller angular separation strictly below \(120^\circ\).

Let \(i=|P|\). For a pin \(Y\) write \(d_Y,k_Y\) for its counts of contacts in \(P,B\), respectively. Let \(t\) count pins with \(k_Y=3\), and \(L\) count contacts in \(P\cup B\) with at least one end in \(P\), each unordered pair counted once.

**Contact theorem.**

1. Under \(H_2\), every \(k_Y\le3\) and \(t\le5\). Five is attainable, even under \(H_4\). In fact the three-contact pins have pairwise disjoint open normal arcs of width greater than \(60^\circ\). Under \(H_j\) for \(j\ge2\), any two such pins have distance strictly greater than \((j-2)m\).
2. Under \(H_4\),
\[
                      L\le\left\lfloor\frac{7i+t}{2}\right\rfloor.                 \tag{1}
\]
Part 2 is an upper bound, not a sharpness assertion. The two hypotheses are deliberately separated.

**Diameter-forest consequence.** Normalize the largest and second-largest realized lengths of \(n\) distinct planar sites to \(D>1\) and one. Let their minimum be \(m<D-1\), and the diameter graph be a forest. Write \(a\) for its number of active sites (diameter endpoints), \(f_v\) for the number of true degree-one neighbors of \(v\), and \(F=\sum_v(f_v-1)_+\). Take as pins the diameter-isolates without any unit partner, and as \(B\) the other isolates. In this notation write \(\mu(m)\) for the original number of minimum pairs. If \(D+4m<\sqrt3\), then
\[
 \mu(m)\le n-a+F+\left\lfloor\frac{5i+t}{2}\right\rfloor,\qquad
                         t\le\min(5,i).                                         \tag{2}
\]
In particular, \(a-F\ge\lfloor(5i+t)/2\rfloor\) suffices for two distinct distances occurring at most \(n\) times, namely the minimum and the diameter. One may instead declare all isolates without an **active** unit partner to be pins, recomputing \(i,t,B\) accordingly. No unit-cut restriction is imposed.

The scale \(D+4m<\sqrt3\) is automatic here if the diameter graph has four disjoint edges. For example, if one component contains a path on \(r\ge6\) vertices and another contains an edge, then \(a-F\ge r+2\), and \(r+2\ge\lfloor(5i+t)/2\rfloor\) suffices. These are conditional results, not a solution of unrestricted Erdős–Pach #132.

## 1. Contact rays and open normal intervals

Rescale to \(m=1\) for the contact theorem. Use degrees through §3 and write \(e_\theta=(\cos\theta,\sin\theta)\). A family of unit normals with pairwise smaller separations below \(120\) lies on an arc of length strictly below \(120\): lift within \(120\) on either side of one normal. The extreme spread is below \(240\), so the pairwise test forces it below \(120\). This argument includes wrap across zero.

Contact rays at a pin have mutual angular gaps at least \(60\) by minimum separation, so \(d+k\le6\). A \(B\)-neighbor's fixed normal strictly prefers its own ray to every other contact ray by scalar product. In any chosen sublist of at least two rays, this places the normal strictly inside its angular cell between the two adjacent gap midpoints. Cells have width at least \(60\) and occur in the order of their rays. These are the local normal-cell observations of [2249 §2][local] and [2900 §2][previous]. Under \(H_2\) the \(B\)-contact normals at one pin fit in an arc shorter than \(120\). Four such contacts would require traversal of at least two entire intervening cells, impossible.

For a pin with three \(B\)-contacts, use just those three rays. Take the shortest closed arc containing their normals and orient it counterclockwise. This arc is unique because all three fit strictly inside a semicircle; its interior is the pin's **normal interval**. Lift the contact rays in the corresponding order to \(\theta_1<\theta_2<\theta_3<\theta_1+360\). The entire middle cell is traversed with both endpoints strictly inside the interval. Its width is \((\theta_3-\theta_1)/2\). In particular
\[
       60<\text{width of interval}<120,\qquad
                      \theta_3-\theta_1<240.                                    \tag{3}
\]

### Disjointness, including common contacts

Let \(Y,Y'\) be different pins with three \(B\)-contacts each. If two contacts \(A,B_0\) were common, the two pins would be the opposite intersections of the unit circles at \(A,B_0\). The smaller angle \(\theta\) of these contact rays at either pin satisfies \(2\cos(\theta/2)=|Y-Y'|\ge1\), so \(\theta\le120\). The two fixed normals at \(A,B_0\) occur in the same linear order in both pins' short lifts, since the arcs have length less than \(120\). In that order the counterclockwise ray angles at the two centers are \(\theta\) and \(360-\theta\) in some order: the centers are on opposite sides of \(AB_0\). This contradicts the strict \(240\) bound in (3). Thus there is at most one common contact.

Every exclusive contact is strictly on its own pin's side of the perpendicular bisector of \(YY'\), by the minimum distance bound. A common contact lies on that bisector. The five or six distinct contact sites are all strictly exposed, so occur in convex polygon order, which agrees with the cyclic order of their fixed outward normals. To see the latter, the open exposing cone at each vertex lies between the outward normals of its entering and leaving sides, and those side normals turn in order. The bisector cuts through the polygon separating the two nonempty exclusive groups, meeting its boundary only twice. Thus, up to cyclic shift and reversal, the word for the two triples is
\[
              A\,A\,A\,B\,B\,B\quad\text{or}\quad A\,A\,H\,B\,B ,
\]
where \(H\) belongs to both triples. Here the letters indicate membership only.

If the two open normal intervals overlap, cut the direction circle outside both closed arcs, possible since their total width is below \(240\). In this linear order one triple then contains both extreme sites of the union. Indeed cutting between the two blocks away from \(H\) gives disjoint interiors (at most the endpoint \(H\) in common). Cutting inside an exclusive block puts its own letters first and last. Cutting next to \(H\) can leave \(H\) first or last, and it belongs also to the triple at the other extreme.

Consequently at least five distinct sites have normals in one such closed arc, whose extreme sites are unit contacts of the same pin. For consecutive sites in increasing angular order, strict exposure gives a negative dot product of their forward chord with the first normal and a positive one with the next. Since their angular separation is below \(120\), the chord direction lies strictly between their positive tangents (normal rotated by \(90\)). Its projection onto the positive tangent at the midpoint direction of the entire arc is therefore greater than \(1/2\), by the minimum chord length one. At least four such steps give a projection greater than two, whereas the extreme sites are at most two apart. This proves disjointness of the open intervals.

Their widths are strictly greater than \(60\), proving \(t\le5\). Under \(H_j\), if \(|Y-Y'|\le j-2\), every pair of contacts from the two triples is at distance at most \(j\). A single arc shorter than \(120\) would contain both intervals, impossible.

### Five triples are possible

Put five pins at \(R e_\phi\) for \(\phi=0,72,144,216,288\). At each add three sites \(R e_\phi+e_{\phi+s}\) for \(s=-60,0,60\); take their normals at \(\phi-31,\phi,\phi+31\) respectively. Each strictly exposes its site within that cluster, by the adjacent ray bisectors and positive projection from the pin. Each normal has projection at least \(R\cos31\) on its own pin and at most \(R\cos41\) on every other pin. Choose \(R\) so large that \(R(\cos31-\cos41)>2\) and \(2R\sin36>6\). Then exposure is global, different clusters are farther than four apart, and within a cluster minimum separation is one and the normal span is \(62\). Thus \(H_4\) holds with \(t=5\).

## 2. Full pins and their rear sites

Assume \(H_4\). Call a pin **full** if \(d+k=6\), so its six contacts form a regular hexagon. At such a pin any \(B\)-contact has its normal strictly within \(30\) of its ray. We will repeatedly use this consequence:

> For any collection of \(B\)-contacts at full pins, if all the \(B\)-sites are within two of a single point, the directions of their individual rays from their respective full pins fit on one arc shorter than \(180\).

Indeed their normals fit on an arc shorter than \(120\), which we enlarge by \(30\) at either end. This also works if one \(B\)-site is used more than once: its fixed normal must work for every occurrence.

Call a full pin with \(k\ge2\) a **source**. At one source the \(B\)-directions occupy at most three consecutive hexagon positions. Two adjacent full pins cannot both be sources. To check, place them at \(0,e_0\). Their two common contacts \(e_{\pm60}\) are each midpoints of the two outer sites on the same horizontal line in the union of their hexagons, so cannot be strictly exposed. The two centers are pins. Thus the possible \(B\)-directions for the first full pin are \(120,180,240\), and those for the second are \(-60,0,60\). These sets are disjoint, whereas the common-arc test permits only three distinct hexagon directions.

For a source at the origin, define its **rear pins** by these two cases, up to rotation and reflection.

* **Centered.** The \(B\)-rays are \(-60,60\), with \(0\) optional. The sole rear pin is \(R=e_{180}\).
* **Adjacent.** The \(B\)-rays are \(0,60\) only. The rear pins are \(R=e_{180}\) and \(R'=e_{240}\).

In both cases \(R\) has three occupied pin rays \(-60,0,60\): the other endpoints are \(e_{240},0,e_{120}\), where \(0\) here denotes the origin. Thus any \(B\)-contact at \(R\) must have its ray in \([120,240]\).

In the centered case, such a contact's normal must be strictly in \((90,270)\), by comparison with the rays at \(60\) and \(300\). But the source's contacts at \(-60,60\) have normals strictly in \((-90,-30),(30,90)\). All three sites are within two of \(R\), so their common short normal arc forces the third normal strictly into \((-90,90)\), a contradiction. Thus \(k_R=0\).

In the adjacent case, the source's normals are in \((-30,30),(30,90)\), so all further \(B\)-contact normals at either rear must be in \((-90,150)\) in the common lift. If \(R\) has two \(B\)-rays \(\alpha<\beta\) in \([120,240]\), with \(\beta-\alpha\ge60\), the normal of the latter lies strictly between \((\alpha+\beta)/2\ge150\) and \((\beta+300)/2\le270\), impossible. Hence \(k_R\le1\), and also \(k_{R'}\le1\) by reflection. If \(R\) is full with \(k_R=1\), its only possible \(B\)-direction is \(120\), since the open cells of \(180,240\) do not meet \((-90,150)\). For \(R'\) the reflected direction is \(-60\). The two rears cannot both be full with one \(B\)-contact, since these opposite directions fail the common-arc test. All \(B\)-sites used here are within two of \(R\) because the two rears are adjacent.

## 3. Sharing and the count

Fix a pin \(R\) serving as rear to one or more sources. Write \(\alpha\) for the ray to a source from \(R\). At \(R\) the rays \(\alpha-60,\alpha,\alpha+60\) are all occupied by pins, as just proved (including the reflected choice of rear). Therefore the smaller angle between rays to two such sources is at least \(120\): an angle of \(60\) would make the sources adjacent, and an angle strictly between \(60\) and \(120\) violates separation at a flank. A smaller angle is forbidden by minimum separation.

For two sources, rotate and reflect so that these rays are \(0,\beta\) with \(120\le\beta\le180\). If \(120<\beta<180\), the two occupied flank rays \(60,\beta-60\) have forbidden separation. So \(\beta\) is \(120\) or \(180\). Relative to its own source, the \(B\)-directions in the fixed plane are
\[
 \{\alpha-60,\alpha+60\},\quad
 \{\alpha-60,\alpha,\alpha+60\},\quad
 \{\alpha,\alpha+60\},\quad
 \{\alpha,\alpha-60\}.
\]
All their contact sites lie within two of \(R\). In the centered case at direction \(0\), the two directions \(-60,60\) force the common open semicircle to lie in \((-120,120)\) modulo \(360\); the other list always includes a direction outside this interval. By symmetry neither source can be centered. With two adjacent-type lists, the radial directions themselves exclude \(\beta=180\), and at \(\beta=120\) both secondary directions must be \(60\) to avoid opposite directions. There cannot be a third source: its radial ray would be separated by at least \(120\) from each of the other two, and the three cannot lie in one open semicircle.

In the shared case \(R\) has pins on rays \(-60,0,60,120,180\). If it were full with one \(B\)-contact, that direction would be \(240\), opposite the common secondary direction \(60\). Also neither source's **other** rear can be full with one \(B\)-contact: for the source at direction \(0\) this would contribute \(-60\), opposite \(120\), and for the source at \(120\) it would contribute \(180\), opposite \(0\). These comparisons again use only sites within two of \(R\), since each other rear is adjacent to \(R\).

Now give each pin the integer balance
\[
    w_Y=7-d_Y-2k_Y+\mathbf1_{\{k_Y=3\}},\qquad
               \sum_{Y\in P} w_Y=7i-2L+t.
\]
The only negative balances are precisely the sources, each at \(-1\). A rear has balance at least one unless it is full with one \(B\)-contact, in which case its balance is zero. No rear is a source. A centered source charges its sole rear one unit. An adjacent-type source charges its two rears half a unit each if both balances are positive, and otherwise charges one to its unique positive rear. A zero rear never receives a charge. A shared rear has positive balance and can only receive two halves, since neither other rear has zero balance. Every deficit is thus covered, even with shared sites, proving (1).

## 4. Diameter forests and automatic scale

Return to the original normalization. Take either pin convention of the statement. Every \(Z\in B\) has a unit partner \(T_Z\), possibly another isolate when allowed by the convention. Every other isolate \(W\) has \(|W-T_Z|\le1\), so
\[
  N_Z=Z-T_Z,\quad N_Z\cdot(Z-W)\ge |Z-W|^2/2,\quad
                        |N_Z-N_{Z'}|\le D+|Z-Z'|.
\]
Thus \(D+4m<\sqrt3\) supplies \(H_4\). As in [2249 §2][local], a minimum pair within \(B\) is a consecutive side in convex order. Indeed skipped vertices on both sides would each see the shortest chord under angle at most \(60\) degrees; strict exposure puts the two endpoint normals beyond the base angles on that side, giving both complementary normal gaps greater than \(120\) degrees, impossible. Thus there are at most \(|B|=n-a-i\) such pairs, also when \(|B|\le2\).

A minimum pair with one active endpoint has identical nonempty diameter mate sets: every mate is at least \(D-m>1\) from the other endpoint. Two common mates give a cycle, so the pair consists of true sibling leaves. At one pivot the leaves occupy an arc of width at most \(60\) degrees by the diameter bound; a minimum chord cannot skip another leaf on that arc. There are at most \(F\) such pairs and no active–isolate minimum. Adding (1) gives (2). The diameter is rare by acyclicity.

For the automatic scale use radians. Choose four disjoint diameter edges, and list their unoriented line directions cyclically modulo \(\pi\). Put
\[
   \tau=\arccos((D+1)/(2D)),\qquad \psi=\arccos(1/D).
\]
At each forward gap \(\theta\in[0,\pi]\), orient the two vectors separately to realize that gap. Their sum has length \(2D\cos(\theta/2)\), and swapping heads preserves the sum. At most one exchanged edge can be diametral, else a four-cycle, so \(\theta\ge2\tau\) even when testing a zero gap. At least one cyclically neighboring pair has **no** diameter between the two edges' endpoints: the forest on those eight endpoints has at most seven edges and four have already been chosen. Thus one gap is at least \(2\psi\). This gives \(6\tau+2\psi\le\pi\). At \(D=1.143\) the two angles exceed \(.3555,.5055\), respectively, by the cosine lower polynomial through degree six, as in [2900 §1][previous]. The lower combination exceeds \(22/7\), and both angles increase with \(D\). Thus \(D<1.143\) and \(D+4m<5D-4<1.715<\sqrt3\).

Finally \(a-F\) adds over the nontrivial components. It counts the vertices left upon keeping one true leaf per nonempty family at its original mate and all nonleaves, so it gives two on a single edge or a star. A path of at least four vertices contains at most one true leaf from any one family, hence gives a lower bound by its vertex count (keep its leaves when making the choice). This proves the path-plus-another-edge example since the first six path vertices supply three disjoint diameters.

The proof uses the earlier support-normal method, not any fixed-order exclusion. The auxiliary checks cover cyclic block splits, discrete full-pin directions, count balances and the scale constants, not a sampled search for the continuous statements. No priority claim is made.

    sha256sum -c 2914.sha256
    python3 -IB verify.py | diff -u replay.txt -

[local]: https://github.com/blakestone-x/math/blob/142b8a38a600782577065ec4c939a86139518692/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md
[previous]: https://github.com/blakestone-x/math/blob/c3e151c6abeda471e4cb31aa399d1c5aa4e96733/Erdos-132-convex-lattice/all-order-connected-no-cut-short-minimum-2900/theorem.md
