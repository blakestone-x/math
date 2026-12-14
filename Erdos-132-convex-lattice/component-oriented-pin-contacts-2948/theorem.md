# Three contact charges per pin, and a ten-rank reduction for two nonstars (2948)

A **contact** is a pair at prescribed separation \(m>0\) in a set with all separations at least \(m\). The first result concerns an abstract exposed set and does not require any diameter pattern. The second applies it to an original diameter forest; the third transfers a short-distance reduction to all orders at least 21 with at most ten actual ranks, in the two-nonstar branch. No unrestricted rare-distance conclusion is claimed.

## 1. Component orientation

**Theorem A.** Let \(P,B\) be disjoint finite sets of planar sites with mutual distances in \(P\cup B\) at least \(m\). Call members of \(P\) pins. For each \(Z\in B\) suppose a unit vector \(N_Z\) strictly exposes \(Z\), that is
\[
 N_Z\cdot(Z-W)>0 \qquad(W\in (P\cup B)\setminus\{Z\}).
\]
Take the contact graph on the pins **alone**. For each connected component, suppose the normals of all \(B\)-sites in contact with its pins lie in some common closed arc of length \(120^\circ\). The arc may vary with the component. Then the number \(L\) of contacts incident with at least one pin, counting a pin–pin contact **once**, satisfies
\[
                             L\le 3|P|.
\]
The coefficient cannot be decreased. This uses a different hypothesis from [2905], which obtains \(4|P|-1\) for nonempty \(P\) with a strictly local normal test.

**Proof.** Work in one component; take angle zero along the midpoint direction \(v\) of such an arc, arbitrary if no normal is required. Orient every pin–pin contact toward the lexicographically larger pair of coordinates in the positively oriented orthonormal frame starting with \(v\). Thus an outgoing ray has direction in \((-90^\circ,90^\circ]\), with all ties at vertical handled by the same rule.

At a pin count the outgoing rays and the rays to its contacts in \(B\). Each of the latter rays makes an angle strictly less than \(90^\circ\) with the corresponding normal (exposure against the pin). So all counted directions lift uniquely into \((-150^\circ,150^\circ)\). Successive gaps are at least \(60^\circ\) by the separation of distinct contacts on the radius-\(m\) circle.

Suppose the sorted angles are \(d_1<\dots<d_s\) with \(s\ge4\); use degrees. If the first is outgoing, \(d_2>-30\). If the first is to a \(B\)-site with normal angle \(\alpha\in[-60,60]\), strict exposure against the second contact gives
\[
 \cos(d_1-\alpha)>\cos(d_2-\alpha).
\]
Here \(-120<(d_1+d_2)/2<0\), since \(d_1>-150,\ d_2\ge d_1+60,\ d_2<30\). Therefore \(\alpha-(d_1+d_2)/2\) lies strictly between \(-180\) and \(180\), and the cosine difference forces \(\alpha<(d_1+d_2)/2\le d_2-30\). Again \(d_2>-30\). The reflected last-site calculation gives \(d_{s-1}<30\) if the last ray is to \(B\), and \(d_{s-1}\le30\) if it is outgoing. This contradicts \(d_{s-1}-d_2\ge60\). Summing at most three charges per pin proves the claim.

## 2. Original diameter forests

From now on let \(S\) be \(n\) distinct planar sites, its two largest realized distances scaled to \(D>1\) and one, and \(m\) its minimum. Write \(\mu\) for unordered-pair multiplicity and call a realized distance rare if \(\mu\le n\). A diameter edge has length \(D\); the \(a\) active sites are all their endpoints. The remaining sites, called isolates, consist of the \(i\) pins \(P\) without a unit partner anywhere and the supported sites \(B\) with a unit partner anywhere, possibly another isolate. No isolate-isolate unit pair (cut) is discarded. Write \(f_v\) for the number of original degree-one neighbors of \(v\) in the diameter graph and \(F=\sum_v(f_v-1)_+\).

**Theorem B.** Suppose the original diameter graph is a forest, \(m<D-1\), \(D+m\le\sqrt3\), and each component \(C\) of the pin contact graph, of graph diameter \(r_C\) in edges, satisfies
\[
                   D+(r_C+2)m\le\sqrt3 .
\]
These angular tests are implied by \(D+(i+1)m\le\sqrt3\). Then
\[
                    \mu(m)\le n-a+F+2i .
\]
In particular \(a-F\ge2i\) suffices for two distinct rare lengths, the minimum and diameter. There is no order, rank-count or occupancy restriction.

**Proof.** Choose an actual unit partner \(R_Z\) of each \(Z\in B\). For \(N_Z=Z-R_Z\) we have
\[
 N_Z\cdot (Z-W)\ge |Z-W|^2/2\quad(W\in P\cup B),\qquad
 |N_Z-N_{Z'}|\le D+|Z-Z'|.
\]
Indeed every isolate is within one of \(R_Z\). Two supported neighbors of pins of \(C\), even at different ends of the component, are at distance at most \((r_C+2)m\) by a shortest pin path between their respective contacts. Their normals therefore make smaller angle at most \(120^\circ\). Such a collection fits in a closed \(120^\circ\) arc except possibly when three normals are spaced by exactly \(120^\circ\): lift about any one of them into \([-120,120]\); a spread above 120 must be exactly 240. In that exceptional triple all pairwise normal distances are \(\sqrt3\). Equality in the displayed triangle bound then forces the three partners to be pairwise at diameter, impossible in a forest. This proves the component assumption including the closed endpoint. Theorem A gives \(L\le3i\).

There are at most \(|B|\) contacts within \(B\). For clarity the side argument of [2905, §1][2905] also works with \(D+m=\sqrt3\). Strict exposure makes \(B\) a strictly convex vertex set if \(|B|\ge3\). A nonside contact would have a further vertex on each side. At each such vertex this shortest chord subtends angle at most \(60^\circ\) by the minimum separation. In the triangle with that vertex, strict exposure at the endpoints forces their normals to be separated through that side by strictly more than the sum of the base angles: with a horizontal chord, for an upper vertex the left normal is past the upward vertical to the left by more than the left base angle, the right normal past it to the right by more than the right base angle. Thus both complementary arcs exceed \(120^\circ\), contradicting the normal bound for that pair. Smaller sets need no argument.

A minimum pair with an active end has exactly the same nonempty diameter mate set at both ends: the other end lies at distance at least \(D-m>1\) from each mate. Two common mates would give a cycle. Such pairs are therefore true sibling leaves and at most \(F\) in number: the fan about any mate lies on a radius-\(D\) arc of width at most \(60^\circ\) (lift about one ray and compare the extremes), where a minimum chord cannot skip a leaf. Adding \(F+(n-a-i)+3i\) proves the bound.

**Controls.** The coefficient three in Theorem A is sharp even for original pins of Theorem B. Put \(m=1/20\), one pin at the origin, and
\[
 Z_0=(m,0),\quad Z_\pm=(m/2,\ \pm\sqrt3m/2),\qquad
 R_0=Z_0-(1,0),\quad R_\pm=Z_\pm-(4/5,\ \pm3/5).
\]
The lone diameter is \(R_+R_-=6/5-\sqrt3m>1+m\), the only units are \(Z_jR_j\), and separation is \(m\). Thus there is a cut and the pin has all three contacts. The exact radical comparisons are included in the checker. For arbitrarily many pins take \(q\ge2\) integral, \(m=1/(100q^2)\),
\[
 P=\{m(j+k/2,\sqrt3 k/2):0\le j,k<q,\ j,k\in\mathbb Z\}
\]
and the three sites \((1-m,0),(-1/10-m,0),(-m,0)\). The first two form the unique diameter \(11/10\); first and last give the only unit pair. Indeed each pin has nonnegative first coordinate and squared norm at most \(3(q-1)^2m^2<.03m\), and all distances except those to the first site are below one. The last site has just the origin as pin contact. The triangular lattice has squared separations in positive integer multiples of \(m^2\), with equality to \(m^2\) exactly for index differences \(\pm(1,0),\pm(0,1),\pm(1,-1)\). Hence \(D+(q^2+1)m<\sqrt3\) and \(L=2q(q-1)+(q-1)^2+1\), giving \(L/q^2\to3\). Neither control is asserted sharp for the combined multiplicity estimate.

## 3. Application with ten ranks

**Theorem C.** Suppose \(n\ge21\), there are at most ten realized positive lengths, and the original diameter graph has exactly two components containing edges, both nonstars. Let
\[
 \sigma=D-1,\quad p=D^2-1,\quad w=\sqrt{D^2-1/4}-\sqrt3/2
 \quad\text{so that}\quad p=w^2+\sqrt3 w .
\]
A selection consists of an isolate \(Y\) at unit distance from two diameter mates \(L,R\) of one pivot \(U\). Put \(x=LR\) and
\[
                   q(x)=\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4}.
\]
If there are fewer than two rare lengths, then:

* There are exactly ten actual ranks and at least one selection. Every selection has the same \(x\), and
\[
         1/13<m=UY=q(x),\qquad \sigma<m<w<x<2-D .
\]
The only realized positive length at most \(w\) is \(m\).
* Suppressing strictly intermediate fan mates in the original rolling order gives two paths whose total order \(A\) is at most ten. The number \(u=a-A\) of suppressed sites and the pin count obey \(u+i+1\le j\le A-4\), where \(j\) counts selections (the pair of mates is unordered). Thus \(u+i\le5\). More precisely, the retained orders satisfy the geometric table of [2870].

The rank-count assumption is automatic under failure at \(n=21,22\) in this two-nonstar case. Indeed the diameter graph would be a forest by [2199], with at least six edges, and \(10(n+1)+6>\binom n2\) at these orders. No such automatic rank assertion is made at larger orders. In particular the theorem excludes \(m\le D-1\) for this branch, not its entire complement. It uses no order-21 whole-branch exclusion.

### 3.1. The original count before the minimum comparison

Assume failure. By [2199] the diameter graph is a forest, a third rank \(d\) exists and \(d^2>1-p\); all nondiameter ranks are rich. By [1319], after every nondiameter rank \(\lambda\) the next rank has square at most
\[
                 \max\{(2+\sqrt3)\lambda^2,\ 4\lambda^2-m^2\}.
\]
This includes the last step to \(D\), gives successive ratios below two and first ratio below 1.932, and supplies the squared-step condition with \(3.7321\) in [2715].

Use the original rolling word and extreme-mate paths of [1964, §1][1964]. Every intermediate mate is a true leaf, every pivot of degree at least two keeps both extremes, and the paths have orders at least four because each original nonstar has at least two pivots. At most one retained true leaf is adjacent to any one pivot, so \(F\le u\). All counts here and below refer to the original point set. In particular the suppression does not change any rank or multiplicity being tested.

Two elementary angular bounds will also ensure strict disk feasibility independently of the isolate count. Write \(\psi=\arccos(1/D)\), \(c=\sqrt{1-1/D}\). Use the half-turn calculation of [2870, §§1–2][2870] before its numerical lower bound on \(D\): each ordinary component jump costs at least \(2\psi\) by exchanging heads of the facing diameters (both exchanged lengths are at most one), and consecutive full retained fan turns have product at least \(c^2\) by Ptolemy on an original three-edge path. Thus each block costs at least \(2c\), and a block of order at least five costs at least \(2\sqrt2 c\) by considering three consecutive turns with the middle one paired against both others. Consequently
\[
 \begin{array}{ll}
 4\psi+4c\le\pi &\Longrightarrow D<9/8,\\
 A\ge9:\quad 4\psi+(2+2\sqrt2)c\le\pi &\Longrightarrow D<11/10 .
 \end{array}
\]
At \(9/8\), \(\psi>.47,\ c=1/3\); at \(11/10\), \(\psi>.425,\ c>.301\), by \(\cos z\ge1-z^2/2\); the corresponding lower sums exceed \(22/7\).

For any two distinct mates \(L,R\) of \(U\), an exterior diameter crosses both spokes properly. Thus \(L,R\) are on the same side of its line, and \(LR\) and the exterior diameter are opposite sides of a strict quadrilateral. Its diagonals are across components and at most one, so \(x=LR<2-D\) by strict diagonal sum. For a selection the two unit circles give \(UY=q(x)\): the other intersection would be farther than one from \(U\). Rationalizing shows \(q\) strictly increases for \(0\le x\le1\), whence \(\sigma<q(x)<w\). By [2797, part 1][2797] every unit partner of \(Y\) is an actual diameter mate of \(U\); in particular \(Y\) is not a cut endpoint.

Here is the original count, spelling out the population-independent use of [2782, §1][2782] and [2788, §1][2788]. In the lifted half-period there are two ordinary jumps, with the two single-step symbols interchanged across the half-period seam. Each ordinary jump advances both coordinates; each internal single advances just one, giving a gap between two mates of the fixed pivot. The \(u\) repeated-axis defects are precisely the suppressed leaves. After their runs are collapsed there are \(A-4\) internal advances and four ordinary sides, the latter two per ordinary jump.

The active unit disks have common interior: the midpoint of the active bounding box is within \(D/\sqrt2<1\) of every active site. By [2255, §2][2255] the intersection has no triple contacts and exactly the retained centers give positive boundary arcs. They occur in cyclic active order: at an interior point of a positive arc the negative outward normal strictly exposes its center among the active centers (expand the strict disk inequalities for every other center), and the normal order on a convex boundary agrees with the cyclic vertex order. Thus an isolate with two active unit partners selects the corner at one retained gap, uniquely. In particular a selection uses the original two fan extremes: intermediates cannot support a corner, and mates in a fan are consecutive in the rolling order. No distinct isolate can select the same gap because two adjacent positive arcs of this boundary with at least three arcs have just one shared endpoint. Each internal pair determines its unique pivot by acyclicity. This gives \(j\le A-4\).

Write \(r\) for the number of ordinary jumps occupied by actual cuts, not the number of cuts. A noncut isolate with two active unit partners cannot select an ordinary side at an occupied jump: the two ends of that side lie on opposite sides of an actual cut line and both unit pairs would have to cross the cut properly by [1960, §1][1960]. Write \(J\) for the number of noncut doubles on vacant ordinary sides and \(M\) for the number of missing crossed unit legs of vacant jumps. Then [1960, (1)][1960] gives, with \(N=\mu(1)\),
\[
                       N-n\le j+J-M+r-2-u-i.                       \tag{1}
\]
Indeed the number of multiedge components is two, the number of noncut doubles is \(j+J\), the unused active slots include the \(M\) misses, and the cut graph has at least \(r\) nontrivial components. With no cuts the same inequality follows from the active mark count in [1867, “Where marks can occur”][1867] and [1964, §2][1964]: there are at most \(a-2-u-M\) active unit pairs and exactly \(n-a-i+j+J\) mixed ones. The active mark rule uses only active vertices.

Each vacant jump contributes at most one to \(J-M\). To see the role of the palette, read the last two original diameter cells of the preceding nonstar and the facing cell as
\((Z,R),(W,R),(N_0,S_0)\), interchanging coordinates and lifting at the wrap as necessary. These five distinct actives are in cyclic order \(W,N_0,R,S_0,Z\) up to reversal. The two ordinary sides \(WN_0,RS_0\) are strictly below one. Indeed neither is a crossed leg here or at the other jump (the terminal cells at the two ends of a nonstar are disjoint), nor an internal switch, so the active mark rule forbids a unit there. Also \(WZ<2-D\) by the exterior-diameter comparison, and \(ZN_0,ZS_0\le1\) by component separation. The only way to contribute two is to have both crossed unit legs \(WS_0,N_0R\) and both noncut doubles on the ordinary sides. Those doubles have only their named two unit partners and are strictly below one to each other. This gives exactly the forbidden seven-site pattern [2598], applicable to at least 21 sites with at most eight subunit ranks and the stated ratio bounds. Therefore \(J-M\le2-r\). Equation (1) and \(N>n\) give
\[
                   1+i+u\le j\le A-4 .                            \tag{2}
\]

### 3.2. Original radial transfer

Fix any selection. The local theorem of [2541] excludes a palette of at most nine ranks here: if necessary prepend successive halvings of the minimum to its comparison list only. Thus there are exactly ten actual ranks. For clarity, the lower gap \(UY>1/18\) from [2695, §§1–2][2695] transfers by the **population proof**, not by applying a 21-site failure assertion to a subset. With the actual ten labels, the same third-rank seed, \(0<x<1\), and \(Y\) an isolate, each of the \(n-2\) original sites besides \(U,Y\) has radial lengths \(r'=UT>s'=YT\) with \(r'-s'\le UY\), as in §1 there. If \(UY\le1/18\), §2 defines the same lower-index word of allowable radial pairs. At most two sites occupy each pair of radii, so at least ten possible pairs are necessary since \(n-2\ge19\). The word bounds use only the ranks and this test, two-circle intersections, diameter and the seam coordinates. The exact [2695 checker] gives 11,934 words, 10,283 with enough possible pairs, 43 after interval bounds and maximum final population **18** on those 43. The count is an upper bound for the entire radial population, contradicting \(n-2\ge19\). No conclusion from its §3 is used.

The local theorem of [2715] now excludes \(1/18<UY\le1/13\) on the original sites, with the squared-step and low-deficit premises checked above. Since \(x<1\),
\[
 D^2=1+2q(x)\sqrt{1-x^2/4}+q(x)^2
  >1+\frac{34641}{20000\cdot13}+\frac1{169}
  >(106731/100000)^2 .
\]
The geometric theorem of [2870] therefore bounds the retained orders by \((4,4),(4,5),(4,6),(5,5)\) up to order, dropping the last two choices for one occupied jump and retaining only the first for two. In particular
\[
            A\le10,\qquad u+i\le5,\qquad A\ge5+i+u\ge2i.          \tag{3}
\]

### 3.3. Counting the short end

Suppose first \(m<\sigma\). If \(i\le3\) then \(D+(i+1)m<13/8<\sqrt3\). If \(i\ge4\), then \(A\ge9\) by (3), so \(D<11/10\), \(i\le5\), and \(D+(i+1)m<17/10<\sqrt3\). Since \(a-F\ge A\ge2i\), Theorem B contradicts failure.

It remains that \(m\ge\sigma\). We give the short-pair comparison of [2788, §§2–3][2788] with both nonstar savings. Substitution in \(p=w^2+\sqrt3 w=2\sigma+\sigma^2\) gives
\[
                w<2\sigma/\sqrt3\le 2m/\sqrt3<\sqrt2 m .
\]
By [2787, Theorem A][2787] at most \(F\le u\) active pairs have length at most \(w\). On the \(I=n-a\ge6\) isolates all chords of length at most \(w\) form a plane graph: a crossing would have a quadrilateral angle at least \(90^\circ\) and opposite diagonal at least \(\sqrt2m\); an edge cannot contain another site since \(w<2m\). Every supported isolate is strictly exposed among isolates, so the outer hull has at least \(I-i\) vertices. The Euler triangulation bound gives at most \(3I-3-(I-i)=2I-3+i\) edges; collinear isolates allow at most \(I-1\).

At any active site \(X\) with diameter mate \(T\), an isolate at distance \(t\le w\) has direction making angle less than \(\pi/6\) with \(XT\), since its distance to \(T\) is at most one and
\[
 \frac{p+t^2}{2Dt}\ge\frac{p+w^2}{2Dw}
 =\sqrt{1-\frac1{4D^2}}>\frac{\sqrt3}{2}.
\]
For two such neighbors the cosine of their angular separation is at most \(1-m^2/(2w^2)<5/8\): the bound \((t^2+t'^2-m^2)/(2tt')\) increases in both entries on \([m,w]^2\) because \(w^2<2m^2\). Their directions are more than \(4/5\) radians apart since \(\cos(4/5)\ge17/25\). Hence at most two such neighbors occur. Each nonstar has a pivot with mate spread at least \(c>1/4\) by the adjacent-product bound. There the two cones leave at most one such neighbor, since their intersection has width less than \(\pi/3-1/4<4/5\) or is empty.

Thus the total number of pairs of length at most \(w\) is at most
\[
                u+(2I-3+i)+(2a-2)=2n-5+u+i\le2n .
\]
Two distinct rich labels in this band would require at least \(2n+2\) pairs. Every selected displacement \(q(x)\) is in the band, as is \(m\); all must therefore equal \(m\), and the span \(x\) is common by strict monotonicity. In particular \(m>\sigma\). Finally \(x>w\) by [2787, Theorem A][2787]: the two retained extreme mates at any selection cannot both be true leaves in a nonstar. This proves Theorem C.

## Reproduction and scope

See [the pinned sources](sources.md) for antecedents and exactly which parts transfer. The accompanying standard-library script verifies the numerical margins, both control calculations (the lattice also by a finite regression), and the integer bounds from the retained table. It is not an enumeration of arbitrary configurations. The original radial certificates remain separate dependencies.

~~~sh
sha256sum -c 2948.sha256
python3 -IB verify.py | diff -u replay.txt -
~~~

[1319]: https://github.com/blakestone-x/math/blob/e9dbab501892bbed99b693c6f9c6c8c154da6b52/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[1867]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/second-distance-occupancy-defect-1867/theorem.md
[1960]: https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[1964]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[2199]: https://github.com/blakestone-x/math/blob/15df35347889770b84ee129b79f08935beb58a63/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[2255]: https://github.com/blakestone-x/math/blob/1d1a0f6e0d2fe92a229e74fe0b529409df8df5df/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
[2541]: https://github.com/blakestone-x/math/blob/192c9978dc09d680ff20a3c86fa8ec128251d29b/Erdos-132-convex-lattice/nine-slot-diameter-seam-obstruction-2541/theorem.md
[2598]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/eight-low-f2-obstruction-rank-safe-2598/theorem.md
[2695]: https://github.com/blakestone-x/math/blob/1df88bc60e5b94d3b36742e90f04faf3f7e1d1c0/Erdos-132-convex-lattice/twentyone-selected-seam-radial-gap-2695/theorem.md
[2715]: https://github.com/blakestone-x/math/blob/5f822ce6167d29e8d96cd1a877b37a3464a95868/Erdos-132-convex-lattice/generic-signed-radial-band-2715/theorem.md
[2782]: https://github.com/blakestone-x/math/blob/d4914dfbd782ce7a1956a72d98ab90e5cf8ee081/Erdos-132-convex-lattice/n21-two-components-short-minimum-2782/theorem.md
[2787]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[2788]: https://github.com/blakestone-x/math/blob/239f3e92f8ecc31b805578251a19e1e6aa647dee/Erdos-132-convex-lattice/n21-two-components-equality-minimum-2788/theorem.md
[2797]: https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/short-mixed-support-matching-2797/theorem.md
[2870]: https://github.com/blakestone-x/math/blob/7e180dc7081df9d7015630e2a62d7f4369d04b6b/Erdos-132-convex-lattice/two-component-retained-order-ceiling-2870/theorem.md
[2905]: https://github.com/blakestone-x/math/blob/03582f2d44945e8d4b5e1c09b7a3f0a6b43d2cc4/Erdos-132-convex-lattice/strict-pin-contact-budget-2905/theorem.md
[2695 checker]: https://github.com/blakestone-x/math/blob/1df88bc60e5b94d3b36742e90f04faf3f7e1d1c0/Erdos-132-convex-lattice/twentyone-selected-seam-radial-gap-2695/verify.py
