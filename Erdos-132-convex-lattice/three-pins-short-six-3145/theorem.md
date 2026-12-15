# Three-pin normal contacts and the short minimum on a connected six-path (3145)

**Abstract.** We bound minimum contacts incident to three pins by nine under two coupled size inequalities. A triangle-perimeter estimate prevents the contact normals from wrapping around the circle, and the perpendicular bisector of the endpoint pins separates their supported contacts, with one possible shared site. A perimeter budget on the original active and supported polygons puts both remaining short-minimum six-path rosters in this range at every order at least 25. This part uses no bound on the number of distinct distances.

Normalize the two largest distances of a finite set of distinct planar sites to \(D>1\) and one, and denote the least distance by \(m\). A **rare** distance occurs on at most \(n\) unordered pairs, where \(n\) is the number of sites. Active sites have diameter mates, and the other sites are isolates. The supported isolates \(\mathcal B\) have unit partners anywhere in the set. The other isolates, with no unit partner, are pins. A cut is a unit pair of isolates. A contact is a pair at distance \(m\).

**Three-pin lemma.** Suppose there is no diameter triangle and
\[
              m\le M=.1755,\qquad D+2m\le C=1.572.                 \tag{1}
\]
For any set of at most three pins, the contacts within that set and from it to \(\mathcal B\) number at most three times the size of the set, counting each pair once. No contact to an outside pin is charged.

**Six-path theorem.** Suppose \(n\ge19\) and the diameter graph apart from isolates is one tree retaining the six-vertex path \(P_0,\ldots,P_5\), where only the true leaves strictly intermediate among diameter mates at each pivot are suppressed. If \(m\le D-1\), there are two distinct rare distances, with or without cuts. There is no palette hypothesis.

In fact a failure must have \(m>D-1\) and an actual selection, with every selected displacement equal to \(m\). A selection is an original isolate unit from both extreme diameter mates of a pivot; the displacement is its distance to the pivot. For \(19\le n\le24\) we cite [3136][3136], which already excludes this tree in every minimum regime at those orders. The proof for \(n\ge25\) is analytic and does not import a small-order classification. It does **not** rule out all \(m>D-1\) cases at larger orders.

## 1. Normal angles and numerical margins

We first prove the three-pin lemma. For each \(Z\in\mathcal B\) choose one unit partner \(T_Z\), possibly an isolate, and put \(N_Z=Z-T_Z\). For every other isolate \(W\), its distance from \(T_Z\) is at most one, strictly less if \(W\) is a pin. Consequently
\[
 N_Z\cdot(Z-W)\ge |Z-W|^2/2,\qquad
 |Z-W|\le |N_Z-N_W|\le D+|Z-W|\quad(W\in\mathcal B).            \tag{2}
\]
The lower chord bound follows by adding the two exposure inequalities. The first inequality strictly exposes \(Z\) among all isolates and is itself strict against a pin. The normals are in the cyclic order of their vertices, since each is an interior supporting direction at its own vertex.

Use degrees for angles in §§1–3. Write \(\beta=2\arcsin(m/2)\); then \(0<\beta<12^\circ\), and distinct normal directions of supported sites are at least \(\beta\) apart. Under (1) the following strict bounds hold:
\[
\begin{aligned}
 D+3m &<2\sin61^\circ, &D+4m &<2\sin74.5^\circ,\\
 D+3m &<2\sin(60^\circ+\beta/2),\\
 D+(2+\sqrt3)m &<2\sin(60^\circ+\beta),\\
 D+4m &<2\sin(60^\circ+3\beta/2).                              \tag{3}
\end{aligned}
\]
For the first row use \(C+M=1.7475\) and \(C+2M=1.923\). For the last three rows the left sides are at most \(C+km\) for \(k=1,\sqrt3,2\), respectively. Writing angles in radians when differentiating, the derivative of \(2\sin(\pi/3+j\arcsin(m/2))\) is at most \(j/(2\sqrt{1-M^2/4})<k\) for the corresponding \(j=1,2,3\). Thus the endpoint \(M\) suffices. The [rational checks](verify.py) include these comparisons.

Use the margin lemma of [2956, §2][2956]. For a connected group of pins, if the normals at all its supported contacts lie on one arc of width strictly below \(120^\circ+\beta\), the charged count is at most three per pin on average. Only the inequalities (2), their strictness against pins and the minimum spacing enter that argument, not the retained order in the theorem of [2956]. In brief, orient pin–pin contacts lexicographically forward along the arc midpoint and its positive perpendicular. Outgoing rays lift into \((-90^\circ,90^\circ]\) and rays to supported contacts into \((-150^\circ,150^\circ)\). At a pin, four such rays in increasing order would put the second strictly above \(-30^\circ\) and the penultimate at most \(30^\circ\), impossible since successive separations are at least \(60^\circ\). For an extreme supported ray these bounds use the exposure inequality against the next ray, as in (5) below. This applies to an induced subgroup, ignoring pin edges leaving it.

## 2. Why the normals cannot wrap

For each pin, call the supported contacts its group and write \(k\) for their number. Within one group the normal chords are at most \(C<\sqrt3\). The directions fit in a single arc shorter than \(120^\circ\): lift about any one, so the spread is below \(240^\circ\) and cannot reach \(120^\circ\) by the pairwise chord bound. Thus \(k\le3\).

We need a common lift for several groups. Consider a pin adjacent by contacts to one or two other pins. Include its group and the groups of those neighbors. For the moment suppose the central group is nonempty, and fix a normal in it as angle zero. Lift all the other directions within \(122^\circ\) of zero, possible since the corresponding supported sites are at distance at most \(3m\) from the fixed site, by the pin contacts. This uses (2) and (3).

Suppose two lifted directions differ by at least \(180^\circ\). Equality is impossible since the largest possible normal chord is \(D+4m<2\). Together with the fixed normal the two directions form a triangle around the origin. Its successive circular gaps are all below \(180^\circ\); two are below \(122^\circ\), and the third is below \(149^\circ\) by (3). Their sum is \(360^\circ\). The perimeter of this unit-circle triangle is therefore at least
\[
         2(\sin74.5^\circ+\sin61^\circ+\sin44.5^\circ)>5.07.     \tag{4}
\]
Indeed, in decreasing order the first partial sum of the gaps is at most \(149^\circ\), the first two total at most \(271^\circ\). The triple \((149^\circ,122^\circ,89^\circ)\) is more spread out. Transferring angle from a smaller gap to a larger one only decreases the sum of the concave chord function \(2\sin(\theta/2)\) on this range.

On the other hand, write each of the three normals as
\[
                  N_Z=Y+(Z-Y)-T_Z,
\]
where \(Y\) is the pin of its group, using the central pin for the fixed normal. The three chosen pins, with repetitions allowed, have perimeter at most \(4m\): the two distances from the central pin are at most \(m\). The three displacement vectors \(Z-Y\) lie on a radius-\(m\) circle and have perimeter at most \(3\sqrt3\,m\) by concavity of the chord function on the full circle. The three partners \(T_Z\) have perimeter at most \(2D+1\), since they cannot form a diameter triangle; repetitions cause no problem. By the triangle inequality the perimeter of the normal triangle is at most
\[
             4m+3\sqrt3\,m+2D+1\le2C+1+3\sqrt3\,M<5.06,
\]
contradicting (4). Thus the lifted spread is below \(180^\circ\), and every lifted difference really is the smaller angle.

In particular for two adjacent pins, and likewise for a triangle of three pins, the total normal spread is below \(120^\circ+\beta\) by the \(3m\) bound and (3). Use any nonempty group as center; if all groups are empty the contact count is immediate. The margin lemma bounds each adjacent pair's two group sizes by five in total, since their internal edge is charged too. It also proves the lemma for the pin triangle and all connected components of order one or two.

## 3. The path of three pins

Only a connected pin path \(P,Q,R\) can remain. If its charge exceeds nine, its three group sizes total at least eight. Each size is at most three and adjacent sizes sum to at most five, forcing exactly \((3,2,3)\). We can lift jointly using the middle pin \(Q\). If the spread is below \(120^\circ+\beta\) there is nothing to prove. Otherwise the outermost normals must belong to the endpoint groups, one to each, since pairs in the same or adjacent groups have smaller angular distance by (3). Neither extreme is shared by both endpoint groups.

Each endpoint group has normal width at least \(60^\circ+\beta\). Center its own interval at zero, so its normals have angles in \((-60^\circ,60^\circ)\). Lift the three contact rays from that pin into \((-150^\circ,150^\circ)\) by (2), and order them \(d_1<d_2<d_3\). Consecutive gaps are at least \(60^\circ\). For the normal angle \(\alpha\) at the first contact, use (2) against the second contact. Put \(g=d_2-d_1\), \(z=(d_1+d_2)/2\); expanding gives
\[
             2m\sin(g/2)\sin(z-\alpha)
                 \ge2m^2\sin^2(g/2).                          \tag{5}
\]
Here \(60^\circ\le g<300^\circ\) gives \(\sin(z-\alpha)\ge m/2\). We have \(z-\alpha>-90^\circ\) by exposure against the pin, and \(z<60^\circ\) since \(d_3<150^\circ\) forces \(d_2<90^\circ\). Thus \(z-\alpha<120^\circ\) and \(z-\alpha\ge\beta/2\). Reflecting for the last ray gives a normal difference at least \((d_3-d_1)/2+\beta\ge60^\circ+\beta\).

The endpoint groups are separated by the perpendicular bisector of \(PR\), except for possible shared contacts: a supported site at distance \(m\) from \(P\) is no closer to \(R\), with equality exactly for a shared contact. The two radius-\(m\) circles already meet at the pin \(Q\), so there is at most one shared supported site. In the cyclic order of the supported hull, the arc from the least lifted extreme to the greatest, taken in increasing normal order, contains all the endpoint contacts. Its two ends are strictly on opposite sides of the bisector. This line intersects the convex polygon boundary exactly twice, once on each arc between these opposite-side extremes: it cannot be a supporting line or contain a boundary edge. Along the specified arc there is therefore just one transition. The endpoint normal intervals cannot overlap except at a shared site.

* With no shared contact the gap between intervals is at least \(\beta\) by (2). The total spread is at least \(120^\circ+3\beta\), whereas its two extreme supported sites are within \(4m\), contradicting (3).
* With a shared support \(W\), we have \(QW\ge m\) and \(PR^2+QW^2=4m^2\) by the two intersecting circles. Thus \(PR\le\sqrt3\,m\), the extreme supported sites are within \((2+\sqrt3)m\), and the total spread is at least \(120^\circ+2\beta\), again contradicting (3).

This proves the three-pin lemma, also for disconnected pin sets by summing over their contact components. \(\square\)

## 4. Six-path reductions without a palette bound

By the corollary of [3136][3136], only \(n\ge25\) needs proof. Suppose a failure. Then the diameter is rare and every other length is rich (more than \(n\) pairs). Recall the original counts from [2265, §§1–2][2265] and [2946, §1][2946], before any minimum or displacement guard. Write \(u\) for the number of suppressed true leaves, \(i\) for the number of pins, \(B=|\mathcal B|=n-6-u-i\) and \(b\le4\) for the number of selected pivots. With no cut the active unit count is at most five and there are at most \(b+2\) double-supported isolates. With a cut the only ordinary jump is occupied, costing one further place by the original cut identity in [2946, §1][2946]. Thus
\[
                   u+i+\mathbf{1}_{\{\text{cut exists}\}}\le b.      \tag{6}
\]
A bare path without a cut is already excluded by [2293, corollary][2293]. Consequently \(b\ge1\).

Put \(\sigma=D-1\) and \(w=\sqrt{D^2-1/4}-\sqrt3/2\). The following scale-free estimates are recalled to avoid importing the ratio or palette assumptions in [3136]. At each selected span \(z<1\), the near intersection gives
\[
 \sigma<q=\sqrt{D^2-z^2/4}-\sqrt{1-z^2/4}<w<2\sigma/\sqrt3.
\]
For adjacent turns \(t,r\) of the alternating diameter vectors, Ptolemy on the four actual sites gives
\[
            (2D\sin(t/2))(2D\sin(r/2))\ge D(D-1).
\]
Indeed the outer two diameter edges cross and the three-step chord is at most one. Thus the two disjoint turn pairs give total turn at least \(4\sqrt{\sigma/D}\). The total turn is below \(\pi\) and the two closing legs of length at most one give a further angular cost \(2\arccos(1/D)\), by subtracting the terminal oriented diameter vectors as in [3136, §2][3136]. Hence
\[
         (4+2\sqrt2)\sqrt{\sigma/D}\le\pi,\qquad D<1.274 .             \tag{7}
\]

For each selection, \(q=m\) or \(q\ge\sqrt2m\). To recall the two-short-rank argument in [3136, §2][3136], if \(m<q<\sqrt2m\), count all pairs at most \(q\). At most \(u\) active pairs are possible: they are true sibling leaves by [2787, Theorem A][2787], and a skipped chord is at least \(\sqrt3m\). The isolate graph on \(I=n-6-u\) isolates is straight-line planar since crossing would force a diagonal at least \(\sqrt2m\); \(B=I-i\) sites are strictly exposed, giving at most \(2I-3+i\) edges. At each active site at most two isolate partners fit. Indeed their rays lie in a cone of width \(2\arcsin(1/(2D))<60^\circ\) about a diameter mate ray by the mate's unit disk and \(q<w\), while their mutual cosine is at most \(1-m^2/(2q^2)<3/4\). These local estimates total at most \(2n-3+u+i\le2n+1\), too few for two rich lengths. This proves the assertion. In particular \(m\ge\sigma\) forces every selected displacement \(q=m>\sigma\), excluding equality \(m=\sigma\).

Now suppose \(m<\sigma\). Every selected displacement satisfies \(q\ge\sqrt2m\), so
\[
 m<w/\sqrt2<\sqrt{2/3}\,\sigma,\qquad D+2m<\sqrt3
\]
by (7). Minimum pairs inside \(\mathcal B\) are hull sides: a chord skipping a vertex on each side would have the two endpoint normals separated through each side by more than \(120^\circ\), since each skipped vertex sees a shortest side at angle at most \(60^\circ\). This contradicts (2) and \(D+m<\sqrt3\); see the pointwise argument in [2249, §2][2249]. Also a single pin has at most three supported contacts by \(D+2m<\sqrt3\) and the single-group arc argument in §2 above. No mixed active–isolate minimum is possible by the triangle inequality through a diameter mate. The active minima are consecutive true siblings, at most \(u\) in total. For \(i\le2\) we would get
\[
              \mu(m)\le u+B+3i+\binom i2
                       =n-6+2i+\binom i2\le n-1.
\]
Combining \(i\ge3\), (6), and the bare no-cut exclusion leaves just
\[
\begin{array}{c|cccc}
 &u&i& b & B\\ \hline
 \text{cut}&0&3&4&n-9\\
 \text{no cut}&1&3&4&n-10 .
\end{array}                                                        \tag{8}
\]

## 5. Coupling the two original perimeters

Let \(p_A,p_B\) be the perimeters of the convex hulls of the original active sites and of the supported isolates, respectively. All these sites are exposed within their respective sets, and every cross distance between the sets is at most one. Thus projected widths in any one direction sum to at most two, by taking the two opposite cross differences. Integration over a half-circle gives
\[
                      p_A+p_B\le2\pi.                               \tag{9}
\]
For a polygon, twice its projected width equals the sum of absolute projections of its edge vectors by convexity; integrating proves the formula directly. Also \(p_B\ge Bm\).

The two ordinary sides \(P_0P_5,P_1P_4\) of the active polygon have product at least \(D^2-1\), by Ptolemy on the crossing terminal diameters and the other two chords of length at most one. They are unchanged by an intermediate leaf. The four remaining sides when \(u=0\) are the spans of the four turns, so two disjoint adjacent products are each at least \(D\sigma\).

When \(u=1\), the original polygon has **five** such span sides, one retained span having split into two. The five raw turns have four adjacencies; just one is straight (successive moves of the same side of the diameter word), and the other three are switches. Each switch gives a three-edge path of actual diameter edges with distinct sites, so its two raw spans again have product at least \(D\sigma\). Numbering adjacencies \(1,\ldots,4\), if the straight one is \(1,2,3,4\), respectively, use the disjoint pairs of adjacencies \((2,4),(1,3),(1,4),(1,3)\). The unused raw span is at least \(m\). This argument uses the original order in [2265, §1][2265], without replacing the original perimeter by a perimeter after deletion. In both rows of (8), AM–GM and (9) now give
\[
 H(D)+(n-9)m\le2\pi,\qquad
 H(D)=4\sqrt{D(D-1)}+2\sqrt{D^2-1}.                            \tag{10}
\]

Here is where order 25 enters: \(B+u=n-9\ge16\) in **both** rows. Put \(D_0=1.221\); then \(D_0+2M=C\). For \(D\le D_0\), \(m<w(D_0)/\sqrt2<M\). For \(D\ge D_0\), use
\[
 H(D_0)+16M>44/7>2\pi,\qquad
 H'(D)=\frac{2(2D-1)}{\sqrt{D(D-1)}}+\frac{2D}{\sqrt{D^2-1}}>8
                       \quad(D_0\le D\le1.274).
\]
Both derivative terms decrease, as is seen by squaring each separately. Equation (10) therefore yields \(m<M-(D-D_0)/2\) on this interval. In either case \(m<M\) and \(D+2m<C\).

The three-pin lemma now bounds all pin-incident isolate contacts by nine, because the original diameter tree has no triangle. Thus
\[
                       \mu(m)\le u+B+9=n
\]
in (8), a contradiction. This proves the six-path theorem. \(\square\)

## Exact numerical checks

All decimals above are rationals. The [checker](verify.py) uses integer square-root brackets and direct rational comparisons. For the trigonometric bounds use \(3.14<\pi<22/7\), also checked by the signs of the sine series inside \((3,4)\). For gap angle \(a\) in degrees use the sine lower polynomial through degree seven at \(3.14a/360\). In particular the chords for \(122^\circ,149^\circ,89^\circ\) exceed \(1.748,1.926,1.401\), respectively. The three endpoint margins in (3) use the ordinary multiple-angle formulas at \(\sin(\beta(M)/2)=M/2\). The [source roster](sources.tsv) pins the seven texts. The checker enumerates no planar configurations.

    sha256sum -c 3145.sha256
    python3 -IB verify.py | diff -u replay.txt -

[2249]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2293]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/bare-six-vertex-diameter-path-strict-no-cuts-all-orders-2293/theorem.md
[2787]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[2946]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[2956]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/connected-half-path-pin-threshold-2956/theorem.md
[3136]: https://github.com/blakestone-x/math/blob/3607729f1e6d57afb2cc3a8403487da30f3e1146/Erdos-132-convex-lattice/connected-six-full-rarity-3136/theorem.md
