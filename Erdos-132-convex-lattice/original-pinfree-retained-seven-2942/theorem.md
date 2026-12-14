# Original pin-free retained P7 with short true-leaf fans (2942)

Let a finite planar set \(S\) have \(n\) distinct sites and its two largest distances normalized to \(D>1\) and one. Write \(m\) for the original minimum and \(w=\sqrt{D^2-1/4}-\sqrt3/2\). Suppose the original diameter graph is one tree apart from isolates and that its extreme-mate reduction retains \(P_0,\ldots,P_6\). Only strictly intermediate original true leaves are suppressed in this description. Every original diameter-isolate is assumed to have an original unit partner. Such a partner need not be active; no cut restriction is imposed in the first statement. Say that an actual selected seam at \(P_i\) has displacement \(m\) when an original diameter-isolate is unit from the two actual extreme diameter mates \(P_{i-1},P_{i+1}\) and is at distance \(m\) from \(P_i\).

**Theorem.** The original minimum has at most \(n\) unordered pairs, and hence there are two distinct rare distances, under either of these hypotheses:

1. There is an actual selected seam of displacement \(m\), and every original pivot has at most two true diameter-leaf mates.
2. Every original pivot has at most three true diameter-leaf mates, and there is an actual selected seam of displacement \(m\) at one of \(P_1,P_2,P_4,P_5\).

Here rare means occurring on at most \(n\) original unordered pairs. The leaf bounds are bounds on original true leaves at an individual pivot, not just on retained mates. There is no order, palette or unit-richness assumption, and no requirement on additional selected seams.

**Order-21 corollary.** Suppose there is no original unit pair of diameter-isolates and there are no pins (isolates lacking an original unit partner). If the original retained seven-vertex tree has at most two omitted true leaves, then there are two distinct lengths each occurring on at most 21 original pairs. There is no minimum-range hypothesis in the corollary.

## 1. Original minimum pairs and angular notation

The original seven retained vertices form a six-edge path. The purely angular part of [2854 §1][angles], before its separate matching argument, uses the true positive turns, the adjacent Ptolemy constraints and the actual closing gap. It bounds \(D<1.194\) by \(\sqrt{24}\arccos((D+1)/(2D))+2\arccos(1/D)\le\pi\). This part applies to the unsimplified original tree and does not depend on its minimum, palette, or cut status. In particular \(w<.219\). Each retained mate span is strictly below one by [2265 §1][word]; the proof uses a disjoint retained diameter and the strict diagonal comparison on the retained polygon. Distinct true leaves at the same pivot are a nondiameter pair by acyclicity, so their pairwise minor angular separation is less than \(60^\circ\). All their rays hence lie in a common short arc (lift the rays within \(60^\circ\) of one; the lifted extrema are less than \(120^\circ\) apart, so their minor separation equals that lifted difference). For the actual designated seam write \(\ell=|P_{i-1}P_{i+1}|\) and
\[
 m=q(\ell),\qquad q(z)=\sqrt{D^2-z^2/4}-\sqrt{1-z^2/4}.
\]
This is the near unit-circle intersection; the other is outside the pivot's unit disk. The function strictly increases on positive \(z\le1\). Thus \(\sigma=D-1<m<w\). In fact \(\ell>w\): otherwise [2787 A][siblings] would make both extreme mates true leaves, while each internal pivot of the retained path on seven vertices has at least one internal retained neighbor, which is not a true leaf.

The actual minimum pairs with two active ends are consecutive true siblings by [2787 A][siblings] and the increasing chord function along their fan's short arc. The true leaf roster of a pivot therefore splits into runs of consecutive minimum edges, including singleton runs; each run with \(F\) leaves has \(F-1\) such edges. By [2797 parts 1–2][support], which applies because there is a six-edge path, all original active–isolate minimum pairs form a matching: every isolate is supported, by hypothesis, including any cut-only site. Moreover if a true leaf \(X\) is matched to \(Y\), the original unit partner of \(Y\) is the unique diameter mate \(T\) of \(X\). Thus \(Y\) lies on the unit circle of the very same pivot \(T\).

Write
\[
 \delta=2\arcsin(m/(2D)),\qquad \beta=2\arcsin(m/2),\qquad
 \epsilon=\beta-\delta.
\]
At a true leaf matched to \(Y\), the angular offset from the mate's leaf ray to its matched isolate ray is \(+\theta\) or \(-\theta\), with
\[
 \cos\theta=\frac{D^2+1-m^2}{2D},\qquad
 \sin\theta=\ell\sin(\delta/2),\qquad 0<\theta<\delta/2 .
\]
Indeed the cosine rule gives the first identity, and the near displacement relation gives \(\ell^2=4-\big((D^2-1-m^2)/m\big)^2\), from which the sine identity follows by squaring. Strictness uses \(m>\sigma\) and \(0<\ell<1\). In addition
\[
 \sin(\epsilon/2)=q(m)\sin(\delta/2)<\ell\sin(\delta/2)=\sin\theta .
\]
The equality is the sine difference identity; the strictness follows from \(q(m)<q(\ell)=m<\ell\). Thus \(0<\epsilon<2\theta\).

## 2. The noncentral remote chord pays the two-step angular loss

This section is needed only for hypothesis 2. Put \(U=P_i\), \(L=P_{i-1}\), \(R=P_{i+1}\) for the designated actual noncentral selection. For \(i=1,2\), choose the original retained diameter edge \(AB=P_5P_6\), and for \(i=4,5\) choose \(AB=P_0P_1\). Both endpoints are outside the five possibly neighboring indices \(i-2,\ldots,i+2\); every contact from \(A,B\) to \(U,L,R\) is thus nondiameter and at most one. The chord \(LR\) is an actual side of the retained convex polygon, since its endpoints are consecutive in one retained row. The diameter \(AB\) crosses both spokes \(UL,UR\) properly by the original diameter crossing test. The two chords \(AB,LR\) are opposite sides of their strict convex quadrilateral. Label its diagonals \(AL,BR\) (exchange \(L,R\) as necessary); both are at most one. Strict diagonal sums give
\[
                  \ell<2-D,\qquad \Delta=2-D-\ell>0.
\]

As in the geometric comparison of [2843 §2][remote], place the diagonal intersection at the origin and write \(A=a e,\ L=-c e,\ B=b f,\ R=-d f\), where \(a,b,c,d>0\), \(a+c,b+d\le1\), and \(\omega\) is the angle between the unit directions \(e,f\). The letters \(a,b,c,d\) in this comparison are diagonal segment lengths. Since \(\ell\le c+d\) and \(a+b\ge D\),
\[
 \Delta\ge a+b-D=\frac{2ab(1+\cos\omega)}{a+b+D}
 \ge \frac{\sigma\sin^2\omega}{4}.
\]
Here \(a,b\le1\) implies \(ab\ge a+b-1\ge\sigma\), \(a+b+D\le4\), and \(\sin^2\omega\le2(1+\cos\omega)\).

Let \(N\) be the midpoint of \(AB\) and let \(h\) be its signed height above \(LR\) toward \(U\). Because \(UA,UB\le1\), the midpoint identity gives \(UN^2\le1-D^2/4\), so
\[
 h\ge\sqrt{D^2-\ell^2/4}-\sqrt{1-D^2/4}
 >\frac{D^2-1+(D^2-\ell^2)/4}{D+1}
 >\sigma .
\]
The last comparison uses \(\ell<2-D\), so \((D^2-\ell^2)/4>\sigma\). The determinant of \(R-L\) and \(N-L\) gives
\[
 h\ell=(cb/2+da/2+cd)|\sin\omega|\le|\sin\omega|,
\]
since \(c(b+d)+d(a+c)\le c+d\le2\). Therefore \(\Delta\ge\sigma h^2\ell^2/4\).

Put \(z_1=m/(2D)\), \(z_2=m/2\), and \(L_*=\sin(\delta-\beta/2)/\sin(\delta/2)\). Expanding the sine, then rationalizing the corresponding cosine difference, gives
\[
 2-D-L_*=
 \frac{2(z_1-z_2)^2}{1-z_1z_2+\sqrt{(1-z_1^2)(1-z_2^2)}}.
\]
The denominator exceeds one, since \(m<.219\). From the increasing quadratic \(w^2+\sqrt3w=D^2-1\) one gets \(w<2\sigma/\sqrt3\). Consequently the displayed loss is strictly below \(2\sigma^4/3\), since \(|z_1-z_2|=m\sigma/(2D)\). If \(\ell\ge4/5\), then \(\Delta>(4/25)\sigma^3>(2/3)\sigma^4\) because \(\sigma<1/5\). If \(\ell<4/5\), then \(\Delta>2-1.194-.8=.006> (2/3)(1/5)^4\). Thus \(L_*>\ell\) in either case. Since \(\sin\theta=\ell\sin(\delta/2)\), comparing the sines on the increasing short branch gives
\[
                         2\delta-2\theta>\beta. 
\]
This comparison needs one actual noncentral selected seam of common displacement \(m\); it imposes no inequality on a nonexistent remote edge for the central pivot.

## 3. Each matched-leaf successor interval pays a different missing supported side

For this argument let \(B\) be all original isolates, all supported by assumption. Every one lies in \(K=\bigcap_{W\in S}\overline B(W,1)\), since all its distances are at most one, and is on the boundary at any actual unit partner. This includes cut-only supported sites. If there are two distinct sites in \(K\), it has interior because their midpoint lies strictly in every one of the finitely many defining disks. The body is strictly convex. Every supported site is strictly exposed by the normal of its chosen unit partner disk, so its convex hull order agrees with the boundary order of \(K\). More explicitly, a chord of this body cuts the two complementary open boundary arcs into opposite open half-planes; hence the adjacent supported boundary points along \(K\) are exactly consecutive supported hull sites. The pointwise [2249 §2][hull] normal argument gives that its minimum contacts are hull sides: for a minimum pair the two support normals differ by at most \(D+m<\sqrt3\), while skipping supported sites on both sides of the chord would require normal separation over \(120^\circ\) through both sides. For at most two supported sites use their one unordered pair when there are two.

Within a true sibling run take two successive matched leaves \(t\) leaf steps apart. Under hypothesis 1, \(t\le1\); under hypothesis 2, \(t\le2\). Their isolate partners lie on the common pivot's unit circle with increasing angular separation \(t\delta+\eta_t-\eta_0>0\), where both offsets are in \(\{-\theta,\theta\}\). This is the minor arc: the leaf directions are on the short fan arc and here \(t\delta+2\theta<3\delta<\pi\). Both partners lie in every original unit disk. For any other disk center, its allowed portion on the pivot unit circle is a shorter-than-semicircle arc containing the two endpoints, hence contains their unique minor connecting arc. That arc is therefore a boundary arc of \(K\). All intervening supported hull vertices **on this arc** are on the same pivot circle, regardless of whether some were supported only by actual isolate unit pairs. If the intervening supported boundary chain were entirely minimum, its angle would be \(p\beta\) for some positive integer \(p\), since each actual side follows a subarc of length below a semicircle.

For \(t=1\) anything other than the two outward offsets gives an angular gap at most \(\delta<\beta\), contradicting the minimum distance between the two isolate partners. The outward gap \(\delta+2\theta\) lies strictly between \(\beta\) and \(2\beta\) by \(0<\epsilon<2\theta<\delta\); hence not all sides are minimum. For \(t=2\), §2 gives that the gap is strictly above \(\beta\), and it is below \(3\beta\) because \(2\theta<\delta<\beta\). Thus the only possible all-minimum chain would have \(p=2\). Its endpoint equation then requires \(\eta_t-\eta_0=2\epsilon>0\), forcing the outward offsets and \(\epsilon=\theta\). The one intervening supported site would then have zero angular offset from the middle actual leaf: its direction is \(-\theta+\beta=\delta\) relative to the first leaf's ray. Its distance to that middle leaf would be \(D-1<m\), impossible. This eliminates the last all-minimum possibility, with the equality case explicitly used.

Charge one actually missing minimum hull side in each such arc. Arcs of consecutive matched partners within the same fan and across different runs in that fan have disjoint interiors: distinct original leaf rays are at least \(\delta\) apart, and offsets have magnitude \(\theta<\delta/2\), so the original leaf order is strictly preserved at all partners. The same true side cannot be charged at two different pivot circles: their two distinct common unit-circle points would have separation \(\sqrt{4-|TT'|^2}>1\) since \(|TT'|\le D<\sqrt3\), whereas original isolates are mutually at most one. With exactly two supported sites the one unordered pair cannot be paid twice by these same incidence arguments; with at most one no charge is needed.

Each run with \(F\) original true leaves and \(M\) matched leaves contributes \(F-1+M\) active-involved minimum pairs and charges \((M-1)_+\) distinct missing supported sides, leaving at most \(F\). Each true leaf belongs to exactly one original fan. Each remaining active site meets at most one minimum isolate by the matching and no active–active minimum. Thus the supported boundary bound plus the active charge is at most \(|B|+|\{\text{active sites}\}|=n\). The original diameter is rare by the tree edge count and distinct from the minimum. This proves the theorem.

## 4. Original order-21 corollary

In a hypothetical failure the unit must be rich, since the original diameter tree gives a rare diameter. At \(m\le w/\sqrt2\) use the original small-minimum corollary of [2882][small] (no cuts, zero pins). Otherwise [2793][normal] supplies at least one actual selected seam with displacement \(q=m\), the same for all actual selections. No actual unit cut means the original support ledger in [2882 §1][small] gives
\[
 \mu(1)=e+(14-u)+J,\qquad e\le6,\qquad J\le b+2,
\]
where \(u\) is the omitted leaf count and \(b\) the number of actual selected internal pivots. At most one retained true leaf belongs to any fan because the retained endpoints have distinct mates. Thus for \(u\le1\) every original fan has at most two true leaves and hypothesis 1 applies. For \(u=2\) every original fan has at most three true leaves, and \(22\le\mu(1)\le20+b\), so at least two different original pivots are selected. Only one retained pivot is central. At least one actual qualifying noncentral selection therefore exists, and hypothesis 2 applies. In either case the original minimum is rare, contradiction. The result does not cover a pin-containing configuration under these hypotheses, or make an unrestricted order-21 claim.

The proof is analytic. The companion exact rational verifier checks scale, denominator signs and the remote-index selection:
 
    sha256sum -c 2942.sha256
    python3 -IB verify.py | diff -u replay.txt -

[angles]: https://github.com/blakestone-x/math/blob/c72fd2815176a9f6bae9c9adba82248e8411e675/Erdos-132-convex-lattice/retained-seven-mixed-matching-2854/theorem.md
[word]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[siblings]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[support]: https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/short-mixed-support-matching-2797/theorem.md
[remote]: https://github.com/blakestone-x/math/blob/1712cee6927e4166023da12545a10ce53961cae9/Erdos-132-convex-lattice/connected-pin-free-small-span-one-pin-2843/theorem.md
[hull]: https://github.com/blakestone-x/math/blob/142b8a38a600782577065ec4c939a86139518692/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md
[small]: https://github.com/blakestone-x/math/blob/003211d45f4222878c9a92614e707e584f983dae/Erdos-132-convex-lattice/n21-retained-p7-large-omissions-no-cut-2882/theorem.md
[normal]: https://github.com/blakestone-x/math/blob/b1fb7a55243b636c58522271b1115691ac9feabb/Erdos-132-convex-lattice/connected-short-rank-band-2793/theorem.md
