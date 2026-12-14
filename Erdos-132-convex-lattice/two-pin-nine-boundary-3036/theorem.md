# Two pins: a contact bound and a nine-vertex matched-boundary test (3036)

Let \(S\) have \(n\) distinct planar sites. A realized positive length is **rare** if at most \(n\) unordered pairs have that length. Normalize the two greatest lengths to \(D>1\) and one. Assume the diameter graph, apart from isolates, is one tree. Its vertices are active. Isolates with any unit partner are supported; the others are pins. Cuts are actual unit pairs of isolates. Suppress just the strictly intermediate original true leaf mates in each diameter fan [1964, §1][1964]; write \(r\) for the retained path order and \(u\) for the number suppressed. All multiplicities refer to the original set.

**Theorem.** Suppose
\[
      r\ge9,\qquad 21\le n\le r+13,\qquad
      S\text{ realizes at most ten lengths}.
\]
If there are exactly two pins, \(S\) has two distinct rare lengths. At \(n=21,22\) no palette hypothesis is needed. Arbitrary cuts, hidden leaves and selected spans are allowed.

**Separate local conclusion.** If \(r\ge8,\ D\ge16/15,\ m<w\), for any two pins there are at most six minimum pairs between these two pins and the active or supported sites, **including** the pair of pins itself if minimum. Contacts to other pins are not counted. No population or palette hypothesis is required for this conclusion. Here \(m\) is the least distance and \(w=\sqrt{D^2-1/4}-\sqrt3/2\).

The main test evaluates forward and reverse transitions between nonconsecutive marked diameters. This does not assert a new diameter component or an actual cut at a skipped vertex. We use the connected sibling-interval argument of [2962] and adapt the projection and cyclic-order proof of [2989] without applying that source's two-component or cut-free counts.

## 1. Two-pin contact bound

Call minimum pairs contacts. Assume the local hypotheses. By [2849], \(D<1.143,\ m<.162\), and active–isolate contacts form a matching, including at pins. Each supported site \(Y\) has a unit normal \(N_Y=Y-R\) from any actual unit partner \(R\), possibly an isolate. It strictly exposes \(Y\) among isolates because
\[
           N_Y\cdot(Y-Z)\ge |Y-Z|^2/2
\]
for any other isolate \(Z\). The normal-cell argument of [2249, §2][2249] with \(D+3m<\sqrt3\) gives each pin at most three supported contacts, and adjacent pins cannot both have three supported contacts. If a pin has an active contact, it has at most two supported contacts by [2963, §1][2963] since \(D<4/3\). Thus each has at most three nonpin contacts.

It remains to exclude adjacent pins \(P,Q\) with three nonpin contacts each. At least one, say \(P\), has an active contact \(X\), hence two supported contacts. Take a diameter mate \(T\) of \(X\), \(s=PT,\ e=(T-P)/s\). Since \(w<2(D-1)/\sqrt3<7(D-1)/6\) by its quadratic,
\[
                  1>s\ge D-m>1-m/7>.97 .
\]
For an isolate contact of \(P\) with unit ray \(v\), the disk about \(T\) gives
\[
          v\cdot e\ge (s^2+m^2-1)/(2sm)>-1/(7s)>-1/6.
\]
Thus these rays lift into \((-105^\circ,105^\circ)\) about \(e\). For **every** supported \(Y\) within \(2m\) of \(P\), including those in contact with \(Q\),
\[
           |se+N_Y|\le D+2m,\qquad N_Y\cdot e<1/8
\]
by \((D+2m)^2<1+.97^2+2(.97)/8\). Thus all their normals lift within \(100^\circ\) of \(-e\).

Order the rays of the two supported contacts and \(Q\) at \(P\) in this lift about \(e\). Successive gaps are at least \(60^\circ\) by the minimum, so the middle ray is within \(45^\circ\) of \(e\). If it is supported, its normal must lie strictly between the adjacent angle bisectors, hence within \(75^\circ\) of \(e\), impossible. Indeed strict exposure prefers that ray in scalar product among three equal-radius points, giving exactly the open nearest-direction cell. Consequently the ray \(PQ\) is within \(45^\circ\) of \(e\).

If \(Q\) also has an active contact, the reversed argument gives a mate \(T'\) with \(T'-Q\) within \(45^\circ\) of \(QP\). Thus \(T-P,T'-Q\) differ in direction by over \(90^\circ\); their vector difference has norm exceeding \(.97\sqrt2>D+m\), a contradiction by the triangle inequality.

Otherwise \(Q\) has three supported contacts. Lift their normals and the direction \(QP\) about \(-e\). Every normal is within \(100^\circ\) of this center and \(QP\) within \(45^\circ\). The three normals have lifted spread below \(120^\circ\): their pairwise chords are at most \(D+2m<\sqrt3\), and the lift has width below \(200^\circ\), excluding a complementary difference above \(240^\circ\). Relative to \(QP\), the same lifted normals therefore lie in \((-145^\circ,145^\circ)\) with spread below \(120^\circ\).

For precision take the four equal-radius rays at \(Q\) starting with \(QP\), then the supported contacts in positive angular order, with consecutive gaps \(a,b,c,d\) in degrees, each at least 60, summing to 360. Their three support normals in the \(0\)-to-\(360\) lift must lie in the successive open cells
\[
 (a/2,a+b/2),\quad(a+b/2,a+b+c/2),\quad
 (a+b+c/2,360-d/2).
\]
The first has angle below \(210\), the third above \(150\). In the preceding signed lift the first is therefore positive, the third negative. If the middle normal is positive, the interval from the third to the middle through zero contains the complete cells of \(QP\) and the first supported contact. If negative, the interval from the middle to the first contains the complete cells of the third supported contact and \(QP\). Each cell has width at least 60, contradicting the strict spread bound. This proves the local conclusion.

## 2. Main hypotheses and original scale

Now suppose failure under the main hypotheses. The diameter is rare since its graph is a tree apart from isolates. Every other label therefore occurs on at least \(n+1\) original pairs. With at least eight diameter pairs, eleven labels would require \(8+10(n+1)>\binom n2\) at \(n=21,22\), giving the qualification in the statement.

The two-pin bounds of [2956] exclude \(m\le D-1\) since \(r\ge9\). There is an actual selected seam by [2689] at \(n=21\) and [2949] at larger orders: an isolate unit from both extreme diameter mates of an internal retained pivot. Since \(D-1>w/\sqrt2\), [2946, §§2,5][2946] gives common displacement \(m>1/13\) to the selecting isolate, \(m<w\) and \(D>16/15\). Thus §1 applies. Each selected span has the same value \(x\), where
\[
 m=q(D,x)=\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4},\qquad
                           w<x<2-D.                               \tag{1}
\]
The lower bound follows from [2787 A][2787] because the extreme mates cannot both be true leaves. For the upper bound use [2962, §2][2962]: there is a retained diameter outside the five-index neighborhood of the selected pivot, and the two exchanged diagonals for it and the selected span have lengths at most one. Their strict diagonal-sum inequality gives \(D+x<2\). No comparison of \(x^2\) with \(D(D-1)\) is assumed.

Write \(\tau=\arccos((D+1)/(2D)),\ \psi=\arccos(1/D)\). The alternating oriented retained diameters in the forward order have positive consecutive bearing turns \(t_j<\pi/3\) with
\[
                 \sum_j t_j+2\psi\le\pi,\qquad
                 t_jt_{j+1}\ge\tau^2                              \tag{2}
\]
by [2849, §1][2849]. They include the actual intermediate fan portions. Seven successive turns spend at least \(\sqrt{48}\,\tau\): the odd and even geometric means have product at least \(\tau^2\) by weighting the six adjacent products with \((3,1,2,2,1,3)/12\), then use AM–GM with the four and three terms. Hence \(D<1.117\).

Put \(C=1/m-1/D,\ L=(1+x/D)/C,\ U=(2+x/D)/C\). The rational gates in §6 give
\[
 m<.13,\quad D>8m,\quad J:=2(D-2m)\sin\psi/m-2x/D>4,\quad
 LU<D(D-1),\quad D(D-1)/L>.45 .                                 \tag{3}
\]

## 3. Allocate the three losses

Set \(a=r+u\) and let \(B=n-a-2\) count the supported isolates. A match is an active–supported contact. These form a matching, and every actual unit partner of a matched isolate is a diameter mate of its active partner [2797, parts 1–2][2797], since there is a six-edge path. In particular matched isolates are never cut endpoints; actual cut endpoints still count in \(B\) and on its boundary. The original support-normal lemma [2249, §2][2249] puts all supported isolates in strict convex position, and every contact among them on a hull side, since \(D+3m<\sqrt3\).

Every active–active contact joins consecutive true sibling leaves by [2787 A][2787] and strict chord monotonicity in each fan. At most one leaf per fan was retained, so there are at most \(u\) such contacts. Already \(n+1\le u+2B+6\) using §1, the matching and at most \(B\) supported–supported contacts (also true for \(B\le2\)), hence \(B\ge r-3\ge6\).

Group each nonleaf active separately and each fan's true leaves into runs of consecutive sibling contacts, including singletons. Let \(d\) count groups without a match. In a run of \(f\) leaves with \(l\) matches, the \(f-1+l\) contacts involving these leaves apart from pin contacts are offset by \((l-1)_+\) distinct nonminimum supported sides. Specifically, charge one such side on the partner interval of each successive matched pair within the run, as proved in [2962, §§2–3][2962]. That local proof uses the actual connected remote diameter, \(D<7/6,\ m<1/5\), (1), strictly subunit sibling chords and the ten-label bound. It uses the boundary of the intersection of **all original unit disks**, so all intervening supported sites, even cut-only ones, are included. It does not count pin contacts or require pin absence.

A charged side corresponding to \(k\) sibling steps has length at most \((k+1)m\). Indeed a leaf step has angular size \(\delta=2\arcsin(m/(2D))\); each matched partner on the common unit circle shifts in bearing by \(\theta<\delta/2,\ \sin\theta=xm/(2D)\) by (1) and the cosine rule. The partner arc is shorter than \((k+1)\delta<\pi\) since \(k\delta\le\pi/3\). Its chord is at most \(2(k+1)\sin(\delta/2)\), as is every side on the interval. Assign the charged side cost \(k+1\), and each minimum side cost one. The charges' sibling step ranges are disjoint, so the total extra cost is at most \(u\). Let \(F\) count the other nonminimum sides, called breaks, each with baseline one and unrestricted length.

After charges, each run contributes \(f-\mathbf1_{l=0}\) to the active-involved nonpin count against the initial \(B\)-side budget. Each nonleaf contributes one or zero according to matching. Thus
\[
 n+1\le\mu(m)\le a+B+6-d-F=n+4-d-F,\qquad
 d+F\le3,\qquad B+u=n-r-2\le11.                                 \tag{4}
\]

## 4. Nine active roles and the direction of a jump

Keep the path's internal vertices. For each unmatched terminal leaf replace it by a matched true leaf of its own run if one exists. This is only a choice of landmarks, not a modification of \(S\). The chosen path is still induced by acyclicity, its alternating bearing order persists since each changed end shortens the terminal fan angle, and at most \(d\) vertices are unmatched. Choose nine consecutive vertices \(P_0,\ldots,P_8\) on it. Let \(h\le d\) of them be unmatched. If \(F=0\), the supported perimeter is at most \(11m\). Among four disjoint path edges at least one has both ends matched. Its partners are separated by at least \(D-2m>6m\), requiring perimeter \(>12m\), impossible. Thus \(h\le2,\ F\le3-h\).

The nine active sites occur in cyclic order
\[
                           0,2,4,6,8,1,3,5,7
\]
up to reflection by the alternating path order of [1964, §1][1964] and [2265, §1][2265]. This order also follows by restricting the directed diameter cells to this induced path: in one half-period the eight transitions have total coordinate increase nine, hence exactly one simultaneous step. The seven remaining shared-end steps traverse the path, alternating the advancing coordinate.

The \(9-h\) marked supported partners have that same order with the unmatched indices deleted. Here is the local order proof of [2989, §4][2989] in the presence of cuts. For each matched chosen \(X\) its partner \(Y_X\) has an actual unit support \(T_X\), necessarily a diameter mate of \(X\) by [2797]. The direction of \(X-T_X\) strictly exposes \(X\) on the full active hull. The direction of \(Y_X-T_X\) strictly exposes \(Y_X\) on the full supported hull. Their bearings differ by \(\theta<\delta/2\) as in §3. In the full periodic list of oriented original diameters [1964], bearings follow the increasing endpoint order: within a fan this is the fan order, for disjoint successive edges it follows from alternating endpoints and the positive determinant. Successive bearings meeting at an end differ by at least \(\delta\) by the original minimum. At a disjoint step the two exchanged chords are nondiameters (either diameter would give an intervening cell), so the sum of the directed diameters has norm at most two, giving gap at least \(2\psi>\delta\). This includes the periodic seam. Thus the small shifts cannot change order. Actual cut endpoints, although not matched, are among the supported boundary sites in all intervening intervals.

For two marked vertices \(i,j\), let \(c(i,j)\) be the total side cost in the indicated positive boundary direction between their partners. If the interval contains any break give it infinite cost. Otherwise their separation is at most \(m c(i,j)\). The following tests use only lower bounds on such costs.

1. **Diameter.** If \(i,i+1\) are marked, both directed costs are at least seven, since their partners are separated by at least \(D-2m>6m\).
2. **Adjacent turns.** Write \(z_j=|P_{j-1}P_{j+1}|\) and \(c_j=c(j-1,j+1)\), taking \(c_j=\infty\) when an endpoint is unmarked. Then \(c_j\ge Cz_j-x/D\). Thus \(c_j+c_{j+1}\ge4\): if one costs only one then its span is at most \(L\), forcing the other span above \(U\) by (3) and \(z_jz_{j+1}\ge D(D-1)\) from Ptolemy on those three actual path edges. The other cost is then at least three.
3. **Two disjoint marked diameters.** For edge \(i\) let \(e_i,o_i\) denote its even and odd ends. Suppose edges \(i<j,\ j-i\ge2\) have all four ends marked. Then
\[
\begin{array}{ll}
 c(e_i,e_j)+c(o_i,o_j)\ge5 & (j-i\ge3),\\
 c(e_j,o_i)+c(o_j,e_i)\ge5 & (j-i\ge2).
\end{array}                                                        \tag{5}
\]

To verify the projected bounds, let \(V_i=P_{o_i}-P_{e_i}\). The forward transition is \(V_i\to V_j\). If \(j-i\ge3\), neither exchanged head chord is a diameter, since their indices differ by at least two. Thus \(|V_i+V_j|\le2\). The reverse transition is **\(V_j\to -V_i\)**, changing the even tail to the earlier odd end and the odd head to the earlier even end. The sum \(V_j-V_i\) has norm at most two for \(j-i\ge2\), since it is the sum of the two exchanged chords within the same parity classes. Each transition's angle \(\phi\) is therefore at least \(2\psi\); the reverse angle is the supplement of the forward one. No forward gap-two comparison is used.

For either transition, the difference of its two vectors projects to \(2D\sin(\phi/2)\) perpendicular to the angular bisector. By the cosine rule through **any** diameter mate and (1), the displacement of a matched site to its partner makes angle at most \(\arcsin(x/(2D))\) with the ray to that mate. Its absolute projection is at most \(m(\sin(\phi/2)+x/(2D))\) by angle addition. After paying four such errors the remaining difference is bounded by the sum of the two marked partner chords for the indicated changing ends. Their cost sum is therefore at least \(2(D-2m)\sin(\phi/2)/m-2x/D\ge J>4\), proving (5) by integrality. For a shared-end turn the common endpoint cancels identically, even when unmarked. There are just two errors, and \(z_j=2D\sin(\phi/2)\) gives \(c_j\ge Cz_j-x/D\) as used above.

## 5. Exhaust the link costs

There are \(k=9-h\) cyclic links between successive marked partners. At most \(f=3-h\) links contain breaks. Mark exactly \(f\) unrestricted links by padding arbitrarily. Each consumes at least its one baseline. The remaining positive integer link costs sum to at most \(11-f\) by (4); increase them if necessary to have equality. Both relaxations only increase the tested costs. Thus all cases are covered by
\[
          \binom9h\binom{k}f\binom{11-f-1}{k-f-1}
\]
rows at each \(h=0,1,2\). No symmetry reduction is needed. The checker represents unrestricted links by 100, exceeding every tested threshold.

The 1,764, 14,112 and 31,752 rows leave respectively zero, two and zero possibilities. The two are reversals. In the representative missing index 3 the marked order and forward costs from each vertex to the next are
\[
 (0,2,4,6,8,1,5,7),\qquad (1,4,1,1,\infty,1,\infty,1).
\]
In particular \(z_1,z_5\le L\), so \(z_2,z_4\ge D(D-1)/L>.45\). The chords from \(P_1\) to \(P_3\) and \(P_3\) to \(P_5\) point in directions differing by
\[
                    t_2/2+t_3+t_4/2<2\pi/3
\]
because they are successive same-row differences of the alternating diameter vectors, \(t_2+t_3+t_4<\pi\), and \(t_3<\pi/3\). Their sum has length above \((z_2+z_4)/2>.45\) by projecting on the bisector. But \(c(1,5)=1\) forces \(P_1P_5\le3m<.39\) through the two marked partners. This excludes the last rows.

## 6. Reproduction

Run `sha256sum -c 3036.sha256` and `python3 -IB verify.py | diff -u replay.txt -`. No placement approximation occurs in the role test.

At \(D=1.117\), the degree-six alternating lower cosine polynomial gives \(\tau>.325,\ \psi>.4617\), violating \(\sqrt{48}\tau+2\psi\le\pi<22/7\). For (3), use 512 closed bins \([d,e]\) between \(16/15\) and \(1.117\). Bound \(x\) above by \(X=2-d\) and \(m\) by \(M\), an outward upper bound for \(q(e,X)\) with square roots rounded at denominator \(10^{11}\). Monotonicity of \(q\) in both variables and \(C\ge1/M-1/d\) give the stated directed tests. The wider normal constants of §1 use \(\sin(10^\circ)>\sin(1/6)>1/8\) and \(\sin(15^\circ)>1/6\).

[1964]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[2249]: https://github.com/blakestone-x/math/blob/142b8a38a600782577065ec4c939a86139518692/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2689]: https://github.com/blakestone-x/math/blob/9734c335a79aefbf5816e050a2e60e42f6da9ca7/Erdos-132-convex-lattice/twentyone-one-two-components-no-seam-2689/theorem.md
[2787]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[2797]: https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/short-mixed-support-matching-2797/theorem.md
[2849]: https://github.com/blakestone-x/math/blob/21566dda63a1ea2a9e77cf4dfeb414da819c5d4a/Erdos-132-convex-lattice/connected-long-mixed-matching-2849/theorem.md
[2946]: https://github.com/blakestone-x/math/blob/4542eb9ce520bd9e2eaee64645f421f5c3096495/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[2949]: https://github.com/blakestone-x/math/blob/585a942ac7d5a92ca35e6b0deb41fb8307b18a1c/Erdos-132-convex-lattice/beyond-order-21-original-seam-presence-2949/theorem.md
[2956]: https://github.com/blakestone-x/math/blob/0a953cb285ab3647033e753c3e7b9f6d476abc9c/Erdos-132-convex-lattice/connected-half-path-pin-threshold-2956/theorem.md
[2962]: https://github.com/blakestone-x/math/blob/3b3a3c0655ca99f5d10a1cbdeb39533175ba73b2/Erdos-132-convex-lattice/order-free-connected-pin-free-one-pin-2962/theorem.md
[2963]: https://github.com/blakestone-x/math/blob/b5e4de3d6f1fb2986feb7c7f49ea7b35b4e72ebb/Erdos-132-convex-lattice/matched-diameter-perimeter-2963/theorem.md
[2989]: https://github.com/blakestone-x/math/blob/703ae4d835bdbc103a5e93846778f5c16818bf8e/Erdos-132-convex-lattice/n22-cut-free-matched-boundary-one-pin-2989/theorem.md
