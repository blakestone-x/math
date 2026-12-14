# The strict seam-free many-component case at order 22 (2954)

**Theorem.** Let \(S\) be 22 distinct planar sites. Normalize the two largest distinct realized distances to \(D>1\) and one. Call a positive realized length **rare** if it occurs on at most 22 original unordered pairs. Let \(h\) count the components containing edges in the original diameter graph, and let \(m\) be the original minimum distance. Suppose \(h\ge3\),
\[
                 m<w=\sqrt{D^2-1/4}-\sqrt3/2 ,
\]
and no original diameter-isolate is unit from two distinct diameter mates of an original pivot (no actual selected seam). Then two different lengths are rare. There is no imposed palette, cut count, pin count, or fan size. This does not treat a selected seam, the weak original minimum band \(m\ge w\), fewer components, or unrestricted order 22.

The order-21 predecessor [2686][prior] supplies original geometric ingredients for the count, not a theorem on the order-22 set. At 22 the count leaves an equality roster on nine original active sites. The new step here excludes that roster by the original supported minimum path, its exact diameter-partner positions, and the angular separation of actual diameter vectors. We keep all original sites, including the true omitted leaf when it exists.

## 1. Scale, actual unit budget, and minimum contact inputs

Assume failure. The original diameter graph is a forest by [2199][forest], so its diameter is rare and every nondiameter length occurs at least 23 times. If there were at least eleven distinct positive distances, the three or more actual diameter pairs and the ten other rich labels would require at least \(3+10\cdot23=233>\binom{22}{2}\) pairs. Thus there are at most eight actual lengths below one, with successive ratios at most two through one by [1319][ratio]. No ranks or points are transferred to a smaller set.

If all original components are stars, apply [2183][stars3] for three and [2086][stars4] for more. Every original nonstar supplies two vertex-disjoint diameter edges; take these and one actual diameter from each of two other components. There are four distinct projective directions. Each gap between representatives from different components costs at least \(2\psi\), \(\psi=\arccos(1/D)\), since exchanging heads gives two cross-component chords each at most one. The at most one gap within the same component costs at least \(2\tau\), \(\tau=\arccos((D+1)/(2D))\), since its two exchanged chords cannot both be diameter edges in the forest. As \(\tau\le\psi\), this gives \(3\psi+\tau\le\pi/2\). At \(D=1.1\) the cosine of that sum is
\[
                 \frac{7770-279\sqrt{903}}{22\cdot1331}<0 .
\]
The angles are increasing, hence \(D<1.1\), as in the geometric part of [2686 §1][prior].

Put \(p=D^2-1=w^2+\sqrt3 w\). At \(D=1.1\) the value \(w=\sqrt3/15\) would give \(p=16/75>.21\). The ratio \(w/D\) increases with \(w\), since \((D/w)^2=1+\sqrt3/w+1/w^2\) decreases. We will use
\[
            w<\sqrt3/15<3/25,\qquad
            D/m>D/w>9.5,\qquad 8m<2\sqrt p.                \tag{1}
\]
Indeed \( (1.1)/(\sqrt3/15)=33/(2\sqrt3)>9.5\); and \(15w<\sqrt3\) gives \(16w^2<p\). The strict center feasibility for the original active unit disks also holds because the original active bounding box center lies within \(D/\sqrt2<1\) of all its centers.

Let \(a\) be the original active count, \(i\) the original isolates with no unit partner, \(B=22-a-i\) the supported isolates, and \(c\) the number of actual cut endpoints. A cut is a real unit pair of diameter-isolates. Let \(r\) count ordinary jumps occupied by cuts and \(g\) count components of the cut graph on those actual endpoints, with \(c\ge2r,\ g\ge r\); set \(c=r=g=0\) without cuts. Let \(\beta\) count components with at least two diameter edges, \(s_\star\) the multiedge stars, and \(u\) the strictly intermediate original true fan leaves omitted only to describe the visible order. Thus \(\beta-s_\star\ge1\). A retained path is the original component after suppressing just these true leaves, not a smaller counting set. Let \(j\) count noncut isolates with exactly two actual active unit partners. Let \(M,L,K\) denote missing crossed unit legs at vacant jumps, missing original switch marks, and missing cut arms.

Use the original word [1964][word], cut identity [1960][cuts] and arc description [2255 §2][visibility], with strict feasibility just proved. In particular no triple tight center occurs; omitted leaf disks are strict and doubles occupy actual consecutive visible junctions. An internal selected junction would be a selected seam, contrary to the premise. At a cut-occupied jump an ordinary side cannot be selected: its original active ends are strictly separated by a real cut and both unit contacts from a noncut double would have to cross that same cut properly. Therefore all \(j\) double sites lie at vacant jumps. The original ledger, including the direct no-cut evaluation, gives
\[
 1+\beta+u+i+L+(g-r)\le j-M+r-K, \qquad
 j\ge1+\beta+u+i-r,\qquad j\le B-c.                         \tag{2}
\]
Indeed the original active unit slots, cut edges, cut arms and other supported contacts are bounded above, respectively, by \(a-\beta-u-2r-M-L,\ c-g,\ 4r-K,\ B-c+j\). Summing and using \(\mu(1)\ge23\) gives (2). These unit contacts and subtractions refer to the original sites; no omitted vertex can become a counted pair.

Each vacant jump incident to a multiedge component contributes at most one to \(j-M\) by the explicitly order-\(\ge21\) local Theorem A of [2604][full]. Its hypotheses, forest, actual at most eight low ranks and factor two, were checked above; it does not require absence of other cuts or use exact order 21. A bare-bare vacant jump contributes at most two, and each occupied jump contributes at most one to \(r-K\). With \(h=3\) and \(\beta\ge1\) there is at most one bare-bare vacancy, so
\[
                            h=3\quad\Longrightarrow\quad u+i\le2.       \tag{3}
\]
This follows from the bound \(j-M+r-K\le4\) and (2), including arbitrary cut multiplicity.

## 2. Minimum count and the original equality roster

The active-active minimum pairs are consecutive true sibling leaves by [2787 A][siblings]; skipping any leaf between them on their short mate arc violates the minimum. Their original total is at most \(u+s_\star\): a nonstar retains at most one true leaf at each pivot, a multiedge star retains two extremes, and a bare edge has no sibling pair. Use [2221, case (a)][minimum] on the original \(D<1.1,\ m<w\) set. Its active-to-supported min contacts form a matching, and every original support of a matched isolate is a diameter mate of the matched active. Hence neither a cut endpoint (it has a nonactive support), nor a double (it would be a selected seam), can pay such a mixed minimum. There are at most \(B-c-j\) of them. The contribution of minimum pairs with at least one pin is at most \(3i+\ell\) for
\[
                      \ell=|E(G)|-\operatorname{vc}(G),
\]
where \(G\) is the minimum graph on the \(i\) original pins and \(\operatorname{vc}\) is minimum vertex-cover size, by [2221 part 2][minimum]. In particular \(\ell=0\) for \(i\le2\), and \(\ell\le3\) for \(i\le4\). For the latter bound at four vertices, \(K_4\) is not a minimum graph in the plane; with at least four edges its cover size is at least two, while with at most three edges the assertion is immediate.

### The supported minimum graph still has no cycle at this population

The original active count is at least \(2h+2\) since there is a nonstar. If \(a=8\) then \(h=3\) and the original graph consists of one bare four-vertex path plus two edges, already covered by all-order [2180][hinge]. Thus \(a\ge9\) and \(B\le13\). Also \(B\ge2\): a cut supplies two supported sites; when there is no cut (2) forces at least two doubles in \(B\).

By the local boundary part of [2221 part 3][minimum], each supported minimum edge joins consecutive vertices of the strict supported convex polygon. The sites are strictly exposed by the tangents to their actual unit support disks. For fewer than three supported sites there is no cycle; otherwise a cycle of such edges would run through all \(B\) vertices, with perimeter \(Bm\). Choose an actual unit support of each site and use the outward unit normal from that support to the site. These normals are in the same cyclic order. The norm of the difference between adjacent normals is at most \(D+m<\sqrt2\); their minor angle is below \(\pi/2\). The actual positive cyclic gap is below \(4\pi/3\): each endpoint normal lies strictly inside an outward normal cone of width at most \(2\pi/3\), because its two incident sides have length \(m\) and the angle between them is at least \(\pi/3\). Thus each actual normal gap is below \(\pi/2\). The concave unit-circle chord lower bound on that interval yields perimeter at least \(4\sqrt2\) for the polygon of these unit normals. In any projection its width is at most the supported polygon's width plus \(D\), because each normal is its supported site minus its original support, whose width is at most \(D\). Integrating widths over a half-turn bounds the normal polygon perimeter by \(Bm+\pi D\). But
\[
                 Bm+\pi D<13(3/25)+(22/7)(11/10)<4\sqrt2
\]
by (1). This is the original order-22 perimeter check; [2221]'s limited no-cycle size is not assumed at \(B=12,13\). The supported minimum graph therefore has at most \(B-1\) edges.

Now add the four disjoint types of original minimum pairs, substitute \(B=22-a-i\), and use (2):
\[
 23\le u+s_\star+(B-c-j)+(B-1)+3i+\ell,\qquad
                   2a+(\beta-s_\star)+(c-r)\le19+\ell.          \tag{4}
\]
The physical inequality \(j\le B-c\) in (2) also gives
\[
                             2i\le21-a-u-\beta-c+r.             \tag{5}
\]
If \(h\ge4\), then \(a\ge10\). With \(i\ge5\), (5) forces \(a=10,i=5,\beta=1,u=c=r=0\). With \(i\le4\), (4) and \(\ell\le3\) again force \(a=10\). In either case \(h=4\) and the original nontrivial graph is a bare four-vertex path plus three disjoint edges. This is an all-order [2157][hinges] case, with arbitrary original cuts. This excludes \(h\ge4\).

If \(h=3\), (3) gives \(\ell=0\). Equation (4) and \(a\ge9\) thus force \(a=9\), \(\beta-s_\star=1\), and \(c-r=0\); since \(c\ge2r\), there is no cut. If the original nonstar has four sites, the other components have three and two, and [2180][hinge] applies. The remaining nonstar has five original sites and the two other components are single edges. The five-site nonstar is either an original bare \(P_5\) (\(u=0\)), or a retained \(P_4\) with one original intermediate true leaf (\(u=1\)). In the latter tree its degree-three pivot has two true leaf mates and one nonleaf mate; one of the true leaf mates is the suppressed one.

Equality now holds in every charge in (4), since the last inequality is an equality and was obtained by upper bounding a sum of disjoint counts. Here \(\beta=1,s_\star=0,r=c=0\), whence
\[
 j=2+u+i,\qquad B=13-i,\qquad
     B-j=11-u-2i\ \text{original actives are matched to supported isolates}. \tag{6}
\]
All \(B-1\) permitted supported minimum sides are realized. The supported isolates are therefore an original minimum path with precisely its closing cyclic side missing; denote the successive site positions by \(0,\ldots,B-1\). This path is genuine, including all its doubles as original vertices whether or not they are matched.

## 3. Geometric inequalities on the actual minimum path

The following use only the length \(m\) on each actual consecutive path edge. If two matched actives are at diameter and their supported partners occupy positions \(l<t\), the partners are at least \(D-2m\) apart and at most \((t-l)m\) apart. By (1),
\[
                                t-l\ge8.                        \tag{7}
\]
For \(B=12\) every endpoint position of such an edge must be one of \(0,1,2,3\) or \(8,9,10,11\). For \(B=11\) the possible endpoint positions are \(0,1,2\) or \(8,9,10\). Orient an actual matched diameter from the active partnered to the lower position toward the one partnered to the upper. Its vector differs by at most \(2m\) from the corresponding direction vector between its two supported partners. Two such support direction vectors for intervals \([l,t]\), \([l',t']\) differ in norm by at most
\[
                             (|l-l'|+|t-t'|)m,                 \tag{8}
\]
by traversing the actual short path between each pair of endpoints. If the two original diameter vectors \(v,v'\) are from different components, exchanging heads gives \(|v+v'|\le2\). The parallelogram identity, in these very orientations, gives
\[
                              |v-v'|\ge2\sqrt p.                \tag{9}
\]
This is independent of whether the matched edges themselves form any larger matching.

## 4. Exclude the original bare five-path

When \(u=0,i=0\), (6) requires eleven matched actives, more than all nine original actives. For \(u=0,i=1\), all nine actives are matched, and each has an actual matched diameter neighbor. But \(B=12\) allows only eight different endpoint positions by (7), impossible.

For \(u=0,i=2\), \(B=11\), exactly seven actives are matched, and two are unmatched. If there are matched diameter edges from two different components then the endpoint positions in the two groups of three give \(|l-l'|+|t-t'|\le4\). By (8) their original vectors differ by at most \(8m<2\sqrt p\), contrary to (9). Hence at most one component has any matched diameter edge. Deleting all matched diameter edges from a five-vertex path requires at least two unmatched actives (take two vertex-disjoint terminal edges). Deleting also an edge of one bare two-vertex component would require one more unmatched vertex. Thus the sole possible component with matched diameter edges is the \(P_5\), both bare components lose one mate, and the entire \(P_5\) is matched.

Consider the five partner positions for this \(P_5\) in the two groups allowed by (7). Reversing the supported minimum path if necessary, its size-three parity consists of all low positions \(0,1,2\); the other parity uses two of \(8,9,10\). Low position 2 has only one eligible high neighbor, position 10, so 2 is an endpoint of the \(P_5\) and 10 is its path neighbor. High position 8 also has only one eligible low neighbor, so cannot be either of the two internal high positions. Thus the other high position is 9. The two terminal original diameter directions oriented as in §3 have corresponding supported vectors whose low ends differ by at most two seats, and high ends by one seat. Their original vector difference is therefore at most \(7m\) by (8).

On the other hand the original rolling diameter directions in this actual component advance by three positive angular increments \(\theta_1,\theta_2,\theta_3\) in a single half-period (original word [1964][word]). To see the relevant angle order, the two strict original extremal hull vertices advance monotonically in their cyclic rows as the projection direction turns. Any diameter pair gives unique projection extremes, so its two signed endpoints are in the lexicographic order of the lifted word; choose its half-period to contain the whole component. Each chosen orientation from low to high seats is the same alternating path orientation, or its simultaneous reversal, since edges of this connected \(P_5\) alternate between the two seat groups. Thus the angle between its first and last signed diameter vectors is \(\theta_1+\theta_2+\theta_3<\pi\). Ptolemy on each actual three-edge subpath gives
\(\sin(\theta_j/2)\sin(\theta_{j+1}/2)\ge(1-D^{-1})/4=\sin^2(\tau/2)\);
the two outer diameters cross properly, and the original end chord is at most one. Concavity and monotonicity of \(x\mapsto\log\sin(e^x/2)\) on the physical angle interval yield \(\theta_j\theta_{j+1}\ge\tau^2\). Minimizing \(\theta_2+2\tau^2/\theta_2\) gives a sum at least \(2\sqrt2\tau\). The two actual terminal diameter vectors differ by at least
\[
                            2D\sin(\sqrt2\tau)>7w,             \tag{10}
\]
a contradiction. For the strict numerical comparison, \(D<1.1\) gives \(\tau<.32\) by the degree-four cosine upper bound. Hence
\(\sin(\sqrt2\tau)\ge\sqrt2\tau(1-\tau^2/3)>(4/3)\sin\tau\).
The square of \((8/3)D\sin\tau\) is
\[
  (16/9)(3D+1)(D-1)>(32/9)(w^2+\sqrt3w)>49w^2 ,
\]
the last inequality following from \(409w<32\sqrt3\) at \(w<3/25\). This proves (10) throughout the strict scale, not just at one endpoint.

## 5. Exclude the original one-intermediate-leaf four-path

Here \(u=1\). By (3), \(i\le1\); if \(i=0\), (6) would require ten matched actives, impossible. Hence \(i=1,B=12\), with exactly eight matched and one unmatched original active. Equality in the sibling count means that the two true leaves \(X,X'\) with a common original pivot \(T\) have \(XX'=m\). Let \(U\) denote the other nonleaf pivot.

### A true missing boundary side if both siblings are matched

At least one of \(T,U\) is matched. It has two original diameter mates with a chord strictly greater than \(w\) by [2787 A][siblings], because one of those two mates is nonleaf. Any matched nonleaf forces \(m>D-1\): equality in the radius-one disk triangle inequality would put all its diameter mate rays in the same direction, impossible for distinct mates. There is consequently a unique synthetic span \(x_m\in(0,1)\) determined by
\[
                 m=q(x_m),\quad
 q(x)=\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4},
\]
since \(m<w\). This parameter is not assumed to correspond to any actual selected seam. For the matched nonleaf, the cosine rule with its matched isolate and every diameter mate confines the mate rays to angle \(\arcsin(x_m/(2D))\) about the matched ray. This follows directly by substituting \(m=q(x_m)\) in \((D^2+m^2-1)/(2Dm)=\sqrt{1-x_m^2/(4D^2)}\). Thus every mate chord there is at most \(x_m\), and the genuine large chord just found gives \(x_m>w>m\).

Suppose both siblings are matched to distinct supported isolates \(Y,Y'\). Their sole original unit support is \(T\) by [2221][minimum], as each true leaf has only that diameter mate. Put \(\delta=2\arcsin(m/(2D))\), their angular separation on the radius-\(D\) circle. On the unit circle about \(T\), each partner ray has offset \(\pm\theta\) from its own leaf, where the cosine rule gives
\[
     \cos\theta=\frac{D^2+1-m^2}{2D},\qquad 2D\sin\theta=mx_m<m .
\]
In particular \(0<\theta<\delta/2\). The rays are in the same order, and their gap is \(<2\delta\). Any offset choice other than both outward would give gap \(\le\delta\) and chord \(\le m/D<m\), impossible. If their chord equals \(m\), the outer chord \(XX'\) and inner chord \(YY'\) of equal length have identical transverse endpoint coordinates \(\pm m/2\) about their common bisecting radius. Their radial separation would be \(XY=q(m)=m\). Strict monotonicity of \(q\) would imply \(x_m=m\), already excluded. Thus \(YY'>m\).

These two actual supported partners are adjacent on the supported convex hull. The short unit-circle arc about \(T\) between their rays lies within every disk of radius one centered at an original site: each other disk clips that circle in a short arc and contains both partner endpoints. For any exposing normal in the open interval between the two endpoint normals, the point of this arc with that normal is the unique maximizer of projection in the whole unit disk at \(T\), hence also in the intersection of the original unit disks. Any intervening supported hull site chooses such a strictly exposing normal (normal cones are in the original convex order), and being a maximizer via its own support disk it would equal that arc point. But an intermediate actual site along the arc would require angular gap at least \(4\arcsin(m/2)>2\delta\), contradicting the true endpoint gap. This proves the missing-side fact directly at the present three-component/no-selected scope; the adjacent mechanism in [2803 §4][arccompare] is not applied as its global one/two-component theorem.

Thus if both siblings are matched, \(Y,Y'\) are precisely the endpoints at positions \(0,11\) of the one missing-side minimum path. The common pivot \(T\) cannot be matched, since the partner at one position would have to be at least eight positions away from each endpoint by (7). Thus \(T\) is the only unmatched active. The two bare edges and the actual diameter remaining on the other side of the five-site nonstar are three disjoint matched diameter edges. Their partners must fill all remaining six extreme seats \(1,2,3,8,9,10\), because 0 and 11 are taken by the sibling partners. But position 3 cannot be an endpoint of any permitted edge to those high positions. This excludes the case with both siblings matched.

If one sibling is unmatched, it is the unique unmatched active. The eight other actives induce a bare four-vertex path and two disjoint edges, with a perfect actual diameter matching of four pairs. All eight partner positions for this matching must be precisely the four low and four high extreme positions. The sum of the four positional gaps is \(32\), and each is at least eight, so all are exactly eight. The four low positions \(0,1,2,3\) are therefore paired respectively to \(8,9,10,11\). At least one consecutive pair of these four matching edges comes from different original components, since the matching covers all three components. Their supported direction vectors differ by at most \(2m\) by (8), and the original ones by at most \(6m<2\sqrt p\), contradicting (9).

These exhaust the original equality rosters, proving the theorem.

## Reproduction

    sha256sum -c 2954.sha256
    python3 -IB verify.py | diff -u replay.txt -

The companion is a rational sign check and a small exact verification of the supported-path index recipes. Neither the original analytic proof nor the transferred 22-site contact inequalities rely on a numerical search. No originality, external peer-review, formal-verification, or unrestricted order-22 claim is made.

[ratio]: https://github.com/blakestone-x/math/blob/679e446f12ad18f83039a92e270f0a33454f5549/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[cuts]: https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[word]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[stars4]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/diameter-star-forests-all-deficits-2086/theorem.md
[hinges]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/mixed-diameter-hinges-and-stars-2157/theorem.md
[hinge]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/three-components-one-hinge-2180/theorem.md
[stars3]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/three-diameter-stars-low-deficit-2183/theorem.md
[forest]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[minimum]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/strict-gap-matched-seam-geometry-2221/mixed.md
[visibility]: https://github.com/blakestone-x/math/blob/1d1a0f6e0d2fe92a229e74fe0b529409df8df5df/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
[full]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/eight-low-full-vacancy-unit-count-2604/theorem.md
[siblings]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[prior]: https://github.com/blakestone-x/math/blob/9344b3809c79e480128dfe8d573fdff7562aa0f0/Erdos-132-convex-lattice/twentyone-strict-no-seam-many-components-2686/theorem.md
[arccompare]: https://github.com/blakestone-x/math/blob/1201dabdd607625fed3483c662698a384b2a9db7/Erdos-132-convex-lattice/n21-common-seam-beyond-short-band-2803/theorem.md
