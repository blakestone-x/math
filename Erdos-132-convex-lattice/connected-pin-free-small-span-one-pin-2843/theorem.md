# Pin-free and small-span one-pin connected diameter trees at order 21 (2843)

Let \(S\) be 21 distinct planar sites. Normalize the two largest distances to \(D>1\) and one, and put \(m=\min_{X\ne Y}|XY|\), \(\sigma=D-1\). A distance is **rare** if at most 21 unordered pairs realize it. Assume that apart from isolates the original diameter graph is one tree, and that its retained extreme-mate path has \(r\ge8\) vertices. Suppression of strictly intermediate true leaves is descriptive only. Assume no unit pair of diameter-isolates, and call an isolate with no original unit partner a **pin**. A selected seam is an isolate unit from two actual extreme diameter mates of a retained pivot; its mate span is the chord between these mates.

**Theorem.** There are two distinct rare distances in either of the following scopes:
1. There are no pins.
2. There is exactly one pin and some actual selected seam has mate span \(\ell\) satisfying \(\ell^2<D\sigma\).

There is no bare-path assumption. The one-pin statement does not include equality or the wider span. Neither statement covers multiple pins, shorter retained paths, other component counts, or unrestricted order 21.

## 1. Original scales and a connected remote diameter

Put \(w=\sqrt{D^2-1/4}-\sqrt3/2\). If \(m\le w/\sqrt2\), use [2780][p8] at \(r=8\) and [2778][p9] at \(r\ge9\): \(w<2\sigma/\sqrt3\) gives \(m<\sigma\), and those statements concern the original retained path and the no-cut regime. Hence assume \(m>w/\sqrt2\) and failure. By [2793][common] there are exactly ten original labels, the selected-seam displacement is the original minimum \(q=m\in(\sigma,w)\), and \(m>1/13\). This gives \(D>16/15\) from \(D^2=1+2m\sqrt{1-\ell^2/4}+m^2\) and the strict span bound \(\ell<1\). The common span follows from strict monotonicity of the near displacement at fixed \(D\). Also \(\ell>w>m\): by [2787][siblings] a shorter mate span would join two true sibling leaves, but both retained extreme mates of a pivot cannot be true leaves in a nonstar tree, as all intermediate mates are leaves. This is the local observation in [2803][span]. These are properties of the original set, not of the supported isolates on their own.

Here the needed upper scale is proved directly for the **connected** diameter word. Write the retained path as \(P_0,\ldots,P_{r-1}\). In the retained order of [2265, §§1–2][order] before its gap hypothesis, the oriented edge directions are \(E_k=(-1)^k(P_{k+1}-P_k)/D\), and their successive positive turns spend less than one half-turn. Let \(\psi=\arccos(1/D)\). If \(r\) is even, \(D(E_0-E_{r-2})=(P_1-P_{r-1})+(P_{r-2}-P_0)\); if \(r\) is odd, the corresponding sum is \((P_{r-1}-P_0)+(P_1-P_{r-2})\). Both displayed legs in either case are at most one, since they are nondiameter by the original induced path. The total internal angle is therefore at most \(\pi-2\psi\).

For consecutive internal turns \(\alpha,\gamma\), their two mate spans have product at least \(D(D-1)\) by Ptolemy on the actual consecutive three-edge subpath: the outer diameters cross and the endpoint contact is at most one because a diameter there would close a cycle. Thus
\[
 \sin(\alpha/2)\sin(\gamma/2)\ge (1-1/D)/4,\qquad
 \alpha\gamma\ge\tau^2,\quad \tau=\arccos((D+1)/(2D)).
\]
The second implication follows from concavity of \(\log\sin(e^x)\) on the band (differentiate and use \(\sin t\cos t<t\)). The first six turns contain three disjoint adjacent pairs; their total is at least \(6\tau\). Therefore \(6\tau+2\psi\le\pi\). At \(D=1.143\), alternating cosine lower bounds give \(\tau>711/2000,\ \psi>1011/2000\), and the resulting sum exceeds \(3.144>22/7\). Both angles increase with \(D\). Hence, without any two-component gap bound,
\[
       D<1.143<7/6,\qquad m<w<.162<1/5,\qquad D+3m<\sqrt3.              \tag{1}
\]

For a selected pivot \(U=P_i\) with mates \(L=P_{i-1},R=P_{i+1}\), choose a retained diameter edge \(AB\) entirely outside the indices \([i-2,i+2]\). Such an edge exists: at most five indices are excluded and the at least three remaining indices are in two intervals, one of which contains consecutive indices. All six contacts of \(A,B\) to \(U,L,R\) are at most one, since nonconsecutive retained sites cannot be diameter neighbors in the original tree. The chord \(LR\) is a side of the retained convex polygon, so \(AB,LR\) are opposite sides of their strict quadrilateral, while \(AB\) crosses both original spokes \(UL,UR\). Its two exchanged diagonals have length at most one; the strict diagonal-sum inequality gives \(D+\ell<2\).

We also need a separate fact for **any** two true sibling leaves \(X,X'\) of a retained pivot \(T=P_j\). Choose a retained diameter with both indices outside \([j-1,j+1]\), which again exists. It avoids \(X,X',T\), so all four exchanged distances to \(X,X'\) are at most one since each leaf has only mate \(T\). To see that the retained edge cannot cross \(XX'\), consider the open active polygon arc from \(X\) to \(X'\) not containing \(T\). A vertex on this arc is strictly inside the angular wedge between the rays \(TX,TX'\) by strict convexity. A diameter starting there and disjoint from \(TX,TX'\) could not cross both spokes: its intersection with the closed wedge is an interval and it starts strictly inside. But disjoint diameters do cross properly. Thus neither of the chosen diameter endpoints can lie on that arc, so its chord and \(XX'\) are opposite sides of a strict quadrilateral. The same diagonal inequality proves
\[
                        |XX'|<2-D<1.                           \tag{2}
\]
This does not require the two siblings themselves to be retained.

## 2. A strict supported-successor gap in the connected configuration

Write \(\delta=2\arcsin(m/(2D))\), \(\beta=2\arcsin(m/2)\). Since the tree contains a retained six-edge path, [2797][match] gives that original active–supported minimum pairs form a matching, and the supported partner of a matched true leaf is unit from that leaf's unique diameter mate. Its offset from the leaf direction is \(\pm\theta\), with
\[
 0<\theta<\delta/2,\qquad \sin\theta=\ell\sin(\delta/2).
\]
Indeed apply the cosine rule and \(D^2=1+m^2+2m\sqrt{1-\ell^2/4}\); the sine identity follows by squaring, with positive angle since \(m>\sigma\). This is the same metric setup as the local argument of [2819][runs].

We must show \(2\delta-2\theta>\beta\) without using a diameter in a different component. Use the actual remote \(AB\) from §1. At the diagonal intersection relabel so \(A=O+a e,L=O-c e,B=O+b f,R=O-d f\) for positive \(a,b,c,d\), unit \(e,f\) enclosing angle \(\omega\), and \(a+c,b+d\le1\). Put \(\Delta=2-D-\ell\). Then
\[
 \Delta\ge a+b-D=\frac{2ab(1+\cos\omega)}{a+b+D}
 \ge\frac{(D-1)\sin^2\omega}{4}.
\]
Use \(a,b\le1\), \(ab\ge a+b-1\ge D-1\), \(a+b+D\le4\), and \(\sin^2\omega\le2(1+\cos\omega)\). If \(h_0\) is the height of the midpoint of \(AB\) above \(LR\) toward \(U\), the contacts \(UA,UB\le1\) give
\[
 h_0\ge \sqrt{D^2-\ell^2/4}-\sqrt{1-D^2/4}.
\]
The cross product with \(R-L\) gives \(h_0\ell=(cb/2+da/2+dc)|\sin\omega|\le|\sin\omega|\), using \(cb+da+2dc\le c+d\le2\). These are the actual chord computations of [2812, §2][margin], now with a remote edge in the same original tree. If \(D<9/8\), \(D>16/15,\ell<14/15\) give \(h_0>1/10\); if \(D\ge9/8,\ell<7/8\), they give \(h_0>1/6\). Thus at \(\ell\ge4/5\) the lower bounds on \(\Delta\) are respectively \(1/9375\) and \(1/1800\), strict. At \(\ell<4/5\) it is directly greater than \(1/30\).

Set \(z_1=m/(2D)\), \(z_2=m/2\), and \(L_*=\sin(\delta-\beta/2)/\sin(\delta/2)\). From the sine difference identity,
\[
 2-D-L_*=\frac{2(z_1-z_2)^2}{1-z_1z_2+\sqrt{(1-z_1^2)(1-z_2^2)}}.
\]
In \(D<9/8\) use \(m<w<1/6\) to bound the fraction by \(144/(143\cdot11664)<1/9375\); under (1) the weaker bound is \(1/4851<1/1800\) using \(|z_1-z_2|<1/70\). These also cover the \(\ell<4/5\) case. Hence \(L_*>\ell\). The argument \(\delta-\beta/2\) is in \((-\pi/2,\pi/2)\), and its sine is positive. Comparison with \(\sin\theta\) proves \(2\delta-2\theta>\beta\), as required.

## 3. Transfer of the supported-hull count

Form the hull of the supported original isolates only; the pin, if present, is not in this roster. There are at least seven supported isolates because the palette count gives at most twelve diameter edges, hence at most thirteen actives, and there is at most one pin. All supported sites are strictly exposed by their unit support disks. The original local normal arguments in [2249 §2][normal] with (1) show that supported minimum contacts are hull sides and a pin has at most three supported minimum neighbors.

Consider consecutive **supported** matches in a run of consecutive true-leaf minima. All intermediate leaves of that run remain actual even if a pin happens to match one of them. The unit arc between the two supported partners about their common pivot lies in all original unit disks: each other distinct disk's admissible arc is shorter than a semicircle and contains both ends. The support-normal maximizer in the pivot disk is unique, putting all intervening supported hull sites on that arc. This is the local arc argument of [2812 §3][margin]; it neither needs exposition of a pin nor imposes richness in a point-deleted set.

The remaining local [2819 §§1–3][runs] argument now applies unchanged. Its inputs are the original ten labels, \(m<1/5,\ D<7/6,\ m<\ell<1\), the two-radius offsets, the strict two-step angle proved in §2, and the bound on the true-leaf chords proved in (2). To specify the transfer, for matched leaves \(t\) leaf-steps apart an all-minimum supported chain of \(p\) edges first forces \(p=t-1\) and \(t\delta=(t-1)\beta+2\theta\) with opposite inward offsets, using signed angular offsets and exclusion of a contact below \(m\). The case \(t=1\) is impossible and \(t=2\) violates the strict angle bound. For \(t\ge3\) the local chord comparisons in that proof give nine distinct subunit lengths; the only use of an exterior component in placing the true-leaf lengths below one has been replaced by (2). So each successor interval charges a missing supported hull side. These sides are distinct within a fan by angular order and across fans because two different unit centers at distance at most \(D\) cannot have two common isolates: the circle intersections would be farther than one because \(D<\sqrt3\).

If no pin exists, a run of \(F\) true leaves with \(L>0\) supported matches contributes \(F-1+L\) minimum pairs meeting it but charges \(L-1\) distinct missing supported sides, costing at most \(F\). With \(L=0\) the run already costs at most \(F\). Other actives each meet at most one mixed minimum, and there are no other active–active minima by [2787][siblings]. Thus the original supported-side budget plus these active slots is at most the sum of the original active and isolate counts, namely 21. This contradicts failure.

## 4. One pin in the small-span region

Let \(P\) be the sole pin. Call a retained pivot blocked if it has no isolate at the minimum. At a nonblocked pivot, the disk from a minimum isolate of radial distance \(m\) confines all diameter-mate directions to the cone of half-angle \(\arccos(\sqrt{D^2-\ell^2/4}/D)\); this is the cosine rule and the actual common seam equation. Every original mate span there is at most \(\ell\). Adjacent nonblocked retained pivots would have two mate spans with product at most \(\ell^2<D\sigma\), contradicting the original Ptolemy product of §1. Thus at least \(B=\lfloor(r-2)/2\rfloor\ge3\) retained pivots are blocked.

Let \(C\) be the number of supported minimum neighbors of \(P\), and \(e\) the number of true-leaf sibling runs that have both a supported match and a pin match. A pin has at most two active minimum contacts, and if it has two, they are leaves of **distinct adjacent** diameter mates by [2809][two], since \(2m<D\). Thus there is at most one pin contact in any one true-leaf roster. The run accounting of §3 charges one extra only in the \(e\) runs; with no supported match, the slack in \(F-1\) pays a possible pin match. The blocked pivots are nonleaves contributing no mixed minimum, and there is no pin–pin pair. Consequently
\[
                        \mu(m)\le 20+C+e-B.
\]
For zero or one active contact at the pin, \(C\le3,e\le1\). For two such contacts, the local acute-semicircle argument of [2836 §2][one] requires only the actual mate adjacency and the strict common span inequality, not two components: rationalizing gives \(m-\sigma<m^2/2\), so each actual mate \(T\) has \(PT\ge D-m\) and \(PT^2+m^2>1\). Every supported minimum ray of \(P\) is strictly acute toward each \(T\) since its distance to each \(T\) is at most one. The two mate rays at \(P\) have separation greater than \(60^\circ\) because their endpoints are at diameter and have pin radii strictly below one. Their acute semicircle intersection has width below \(120^\circ\), so \(C\le2\); also \(e\le2\). In either case \(C+e\le4\), and \(B\ge3\) gives \(\mu(m)\le21\). This is the second contradiction. No two-component roster or acute-wing \(D<11/10\) gate from [2836][one] is imported.

The proof is analytic. Run \(\texttt{python3 -IB verify.py}\) and compare [replay.txt](replay.txt) for rational guards and the finite range of possible remote-edge indices. This is not a claim about unrestricted pins or about the full order-21 case.

[p8]: https://github.com/blakestone-x/math/blob/952335c6ca00a93f5e2d7a2d666d965c8c22f276/Erdos-132-convex-lattice/retained-p8-no-cut-small-minimum-2780/theorem.md
[p9]: https://github.com/blakestone-x/math/blob/b744d09d8d0fcc20ed7489d0ebc9488f0fb4f52b/Erdos-132-convex-lattice/strong-minimum-contact-and-p9-2778/theorem.md
[common]: https://github.com/blakestone-x/math/blob/b1fb7a55243b636c58522271b1115691ac9feabb/Erdos-132-convex-lattice/connected-short-rank-band-2793/theorem.md
[order]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[span]: https://github.com/blakestone-x/math/blob/1201dabdd607625fed3483c662698a384b2a9db7/Erdos-132-convex-lattice/n21-common-seam-beyond-short-band-2803/theorem.md
[runs]: https://github.com/blakestone-x/math/blob/3169cb40ffa95cb904057528ec8fa966844a0dfe/Erdos-132-convex-lattice/n21-no-pins-all-sibling-runs-2819/theorem.md
[margin]: https://github.com/blakestone-x/math/blob/700db6b6f14f28a4f1b43dacb7d8b77e82ed13fc/Erdos-132-convex-lattice/n21-no-pins-short-sibling-runs-2812/theorem.md
[match]: https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/short-mixed-support-matching-2797/theorem.md
[normal]: https://github.com/blakestone-x/math/blob/142b8a38a600782577065ec4c939a86139518692/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md
[siblings]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[two]: https://github.com/blakestone-x/math/blob/e5d1c0af1c9e3343d59a7c9e1ac34e1c38b07d87/Erdos-132-convex-lattice/shared-mixed-minimum-p4-2809/theorem.md
[one]: https://github.com/blakestone-x/math/blob/ead423236e32d98d5a926ac25b403d71cc562fe0/Erdos-132-convex-lattice/one-pin-two-nonstars-small-span-2836/theorem.md
