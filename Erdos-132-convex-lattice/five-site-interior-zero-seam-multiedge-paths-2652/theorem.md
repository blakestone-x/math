# Zero third-distance degree at interior seams in the multiedge forest band (2652)

Let a finite planar set have diameter graph, apart from isolates, a forest of \(k\ge3\) nontrivial components, **each an actual path on at least three vertices**. In particular no fan mate is suppressed. Normalize the first two distances to \(D>1\) and \(1\), write \(d<1\) for the third, and set \(p=D^2-1,\ \delta=1-d^2\). A selected seam at a path pivot is an isolate unit to that pivot's two diameter mates. In a component \(P_1,\ldots,P_t\), call its pivot interior when it is \(P_u\) with \(3\le u\le t-2\). The two other possible pivots are terminal (coinciding at the pivot of a three-vertex path). Let \(j_s\) be the selected seam count and \(e\) the number of selected terminal sites, counting a fork pivot only once.

**Theorem.**
1. If \(\delta\le139p/200\), every selected seam at an interior pivot has **zero original degree at distance \(d\)**.
2. If \(\delta\le2p/3\), the notation of [2602][forest] gives
\[
       \mu(d)\le n-2r'-\Omega-(j_s-e),
        \qquad r=\mu(1)-n,\quad r'=r-j_s .
\]
Thus \(\mu(d)\le n\) whenever \(2(j_s-r)\le\Omega+j_s-e\); the diameter is a distinct rare distance. In particular, if every selected seam is interior, then \(r\ge j_s/2\) suffices in this deficit band, regardless of the sign of \(r'\).

There is no minimum, palette, order or cut-count premise. The bound from [2602][forest] is used only within its existing range \(\delta\le2p/3\); Part 1 alone has the larger numerical range. There is no assertion for terminal seams, hidden fans, or arbitrary diameter graphs.

## 1. Local five-site exclusion

Consider five consecutive sites \(X_0,\ldots,X_4\) of a diameter path. Take \(X_1=0\) in the complex plane, reflect to make the oriented diameter directions increase, and write
\[
 \begin{aligned}
 X_0&=D e^{-ia},& X_2&=D e^{ia},\\
 X_3&=D(e^{ia}-e^{i(a+2b)}),&
 X_4&=D(e^{ia}-e^{i(a+2b)}+e^{i(a+2b+2c)}).
 \end{aligned}
\]
Here \(0<a,b,c<\pi/6\) are the three half-turns. In a strict diameter path order the advances alternate the moving endpoint, so the signed diameter vectors turn in one sense; each turn has half-angle \(<\pi/6\) because its two-step chord is \(2D\) times the corresponding sine and is below one. The hypotheses for the local lemma are:
* \(1<D\le2/\sqrt3\), the switch \(X_1X_4=1\), and \(X_0X_3\le1\);
* each two-step chord \(X_iX_{i+2}\), and \(X_0X_4\), is at most \(d<1\).

Write \(Y\) for the inward unit junction of \(X_0,X_2\). We show that if \(YX_4=d\), necessarily \(1-d^2>139p/200\).

Put \(q=8\sin b\sin c\cos(b+c)\), \(\phi=a+2b+c\). The marked \(X_1X_4\) gives by expansion \(1=D^2(1-q)\). In particular \(0<q\le1/4\) and \(p=q/(1-q)\). The other three-step length has square
\[
       |X_0X_3|^2=D^2\{1-8\sin a\sin b\cos(a+b)\}\le1 .
\]
Thus \(\sin a\cos(a+b)\ge\sin c\cos(c+b)\). The derivative of \(\sin x\cos(x+b)\) is \(\cos(2x+b)>0\) in the stated angular domain, hence \(a\ge c\). This does not require that the other switch be marked.

The seam has positive real coordinate
\[
          \rho=D\cos a-\sqrt{1-D^2\sin^2a}
               =\frac{p}{D\cos a+\sqrt{1-D^2\sin^2a}},
\]
since it is the unit intersection toward the mates from \(X_1\). The projection of \(X_4\) onto this ray is \(D\cos a-2D\sin c\sin\phi\), while \(|X_4|=1\). Subtracting squares yields
\[
            1-|YX_4|^2=p(1-S),\qquad
          S=\frac{4\sin c\sin\phi}
                  {\cos a+\sqrt{1-q-\sin^2 a}}.                        \tag{1}
\]
Here the divisor in \(S\) is positive throughout the actual domain; in particular \(1-q-\sin^2 a\ge1/2\). If \(YX_4=d\), our conclusion is equivalent to \(S<61/200\). Moreover \((1-q)d^2=1-2q+qS\). The two-step and four-step chord squared bounds, in the same normalization, are
\[
 \begin{split}
             4\sin^2 x&\le 1-2q+qS \qquad (x=a,b,c),\\
  4(\sin^2a+\sin^2c+2\sin a\sin c\cos\phi)&\le1-2q+qS.                 \tag{2}
 \end{split}
\]
For the last identity use \(X_4-X_0=2iD(\sin a+e^{i\phi}\sin c)\). Both tests use the original upper bound \(d\), not a post-deletion rank.

### Closed rational certificate

The [checker](verify.py) exhausts (1)–(2) by proving that no point of their domain has \(S\ge61/200\). For \(x,y,z=\tan(a/2),\tan(b/2),\tan(c/2)\), use the **closed** root box \([0,67/250]^3\), which contains the entire closed angular range because \(\tan(\pi/12)=2-\sqrt3<67/250\). It includes zero turns as limit points; no positive lower bound on \(p\) or on any turn is used by the computation. The only square root is enclosed by rational integer square-root endpoints with denominator \(10^{12}\). The enclosing box is bisected in a longest dimension until one of the stated necessary tests fails.

For reproducibility, the pointwise sine and cosine are \(s(u)=2u/(1+u^2)\), \(c(u)=(1-u^2)/(1+u^2)\). For \(a,b,c\) the parameter intervals are below one, so \(s\) increases and \(c\) decreases. Clip the sine caps at \(1/2\). Evaluate \(q\) by the product with \(\cos(b+c)=\cos b\cos c-\sin b\sin c\); clip its interval to \([0,1/4]\). The tangent of \(\phi/2\) is the tangent sum of \((a+c)/2\) and \(b\), with respective tangents \((x+z)/(1-xz)\) and \(2y/(1-y^2)\). Their product is \(<1\) even at the upper root-box corner. The sum tangent therefore increases in each of \(x,y,z\) and has exact rational endpoint bounds. On that interval \(c\) decreases; for \(s\) use both endpoint values and upper value one if the interval includes one, avoiding any monotonicity assumption past one.

All exclusions are strict infeasibility of a necessary bound: the box cannot satisfy \(a\ge c\) or the sine caps; its \(q\) lower endpoint exceeds \(1/4\); its square-root radicand is nonpositive; its \(S\) upper endpoint is strictly below \(61/200\); or the lower endpoint of a left side in (2) exceeds the upper endpoint of its right side. In particular a boundary equality of a geometry or deficit condition is not discarded by rounding. There are 2,733 nodes and 1,367 rejected leaves through depth 28, with no unclosed box. This proves the local conclusion including the inclusive exclusion at \(\delta=139p/200\).

## 2. Application to a selected interior seam

We verify the local type, without importing any numerical premise from a global theorem. The original active order and marks are those of [1867][marks] and [2602 §1][forest]. Within a path every active unit mark must be at a switch position, between sites three path edges apart: a unit active pair in one component is the fourth corner of two consecutive **unlike** single diameter-list advances. The three actual corners are a three-edge path. Intercomponent active marks belong only to a transition. Consequently the two-step spans and the same-path four-step chord in §1 are all below unit (they are not diameters either), hence at most \(d\). The shape and the turn sign in §1 are precisely the alternating path cells of the original word. No occupied-jump assumption is needed.

Packing one disjoint diameter from each of three components gives \(D\le2/\sqrt3\). For \(\delta\le139p/200\) the original acute and visibility premises still hold: \(p\le1/3\) gives \(D^2<2d^2<1+d^2\), and \(D+d>2\) follows from \(139(D+1)/200<3-D\). Use only the geometric analysis at the beginning of [2602 §3][forest], not its numerical degree cap. A contact from a selected seam to an active vertex is an immediate flank of its two consecutive supports in the active polygon. The proof uses the unit witnesses, the exterior side comparison, and the acute scan \(D^2<1+d^2\) of [2594 §2][many], and consequently the target is within the two unit disks of the supports by the two-step bound. All inactive sites automatically lie in those disks. Height subtraction makes any such site strictly closer to the seam than to the pivot, so a \(d\)-neighbor must be unit to the pivot (the two diameter mates are already unit to the seam). This implication uses no cap of \(2p/3\) or any assumption on the minimum.

It remains to exclude a nonactive unit-at-pivot target. Put \(w=\sqrt{D^2-1/4}-\sqrt3/2<p/\sqrt3\). Two adjacent virtual seam junctions are strictly within \(d\) by the original local expansion of [2609 §4][adjacent]; its signed height argument uses only crossing outboard diameters, original radii \(<w\), and \(\delta\le p-2w^2\). Here \(p-2w^2>p-2p^2/3\ge7p/9>139p/200\), so this guard holds. For a single at an interior pivot its two support-arc brackets are precisely those adjacent virtual seams. Their strict bounds clip the entire intervening single arc into the seam's open \(d\)-disk. A different selected seam unit to this pivot has an adjacent pivot and is strict by the same inequality. Ordinarily supported doubles and cut arms can only use terminal supports at jumps, not this pivot; a pin is never unit to it. These exhaust the nonactive candidates in a diameter forest of actual paths, with no hidden leaves.

Thus a \(d\)-candidate of an interior seam has to be a marked active switch flank \(P_{u+3}\) or \(P_{u-3}\) if the index exists. For the plus case take the five sites \(P_{u-1},P_u,P_{u+1},P_{u+2},P_{u+3}\); the marked right flank is \(X_1X_4=1\). All conditions of §1 were just checked. The reflected minus case gives the same five-site conditions. Its conclusion contradicts \(\delta\le139p/200\), proving Part 1. This argument is independent of a receiving-column deficit or a length-dependent choice of windows.

## 3. Consequence for the all-order multiedge ledger

Use the exact [2602 (1) and (3)][forest] formula in its own original band \(\delta\le2p/3\). With no hidden vertices its structural saving is
\[
  \Omega=k-a_3+b_{\rm sw}+b_{\rm leg}-B_*+2\ell+
                          \sum_{\text{occupied }g}|w_g-2|,\qquad
  B_*=\sum_{\text{vacant }g} f_g\,{\bf1}_{\{i>0,\ b_g=2\}}.
\]
Here \(a_3\) counts the three-vertex components, \(b_{\rm sw}\) missing original switches, \(b_{\rm leg}=\sum b_g\) missing vacant legs, \(\ell\) simultaneous cut-cell steps, \(w_g\) missing arms at occupied jumps, \(f_g\) vacant ordinary sides without an actual double, and \(i\) pins. In that formula \(Z\) counts selected seams with no \(d\)-neighbor outside the hidden leaves. There are no hidden leaves here, and Part 1 proves \(Z\ge j_s-e\). Thus the asserted bound follows from \(\mu(d)\le n-2r'-\Omega-Z\). This is a lower bound on the old \(Z\) itself; one must not add it to the old \(Z\), count a removed pair a second time, or borrow an interior deficit. The formulas place no restriction on the sign of \(r'\). The inequality \(2(j_s-r)\le\Omega+j_s-e\) gives the stated rarity, and when \(e=0\) this is implied by \(r\ge j_s/2\) since \(\Omega\ge0\).

## 4. Exact wider-scale control

This is a local control for §1, not an example fulfilling the \(k\ge3\) hypothesis. Take rational half-angle tangents \(1/200,1/10\) for \(\alpha,\beta\) respectively, \(D=(1-8\sin\alpha\sin\beta\cos(\alpha+\beta))^{-1/2}\), \(k_0=2D\sin\beta\), and \(c_0=\alpha+\beta\). In centered coordinates let
\[
 \begin{aligned}
 X_0&=k_0(\sin c_0+i\cos c_0),& X_1&=De^{-i\alpha},& X_2&=0,\\
 X_3&=\overline{X_1},&X_4&=\overline{X_0},&
 Y&=X_0/2+\sqrt{1-k_0^2/4}\,e^{-ic_0}.
 \end{aligned}
\]
The oriented path half-turns are \(\beta,\alpha,\beta\). The four consecutive \(D\)-identities follow from \(D^2\) at the central edges and \(X_0\cdot X_1=k_0^2/2\) at the outer left edge, with reflection at the right. The \(X_0X_3,X_1X_4\) switches are unit: their squared lengths are \(D^2\{1-8\sin\alpha\sin\beta\cos(\alpha+\beta)\}\). The perpendicular intersection gives \(YX_0=YX_2=1\). The [control checker](controls.py) confirms all these are the exact high classes and all remaining distances other than \(YX_4\) are below \(99/100\). The planar order is \(X_2,X_4,X_1,X_3,X_0\) for the active path, with ten positive ordered triple determinants. The only third-rank pair is \(YX_4\), with \(9933/10000<d<9935/10000\) and \(79/10000<m<81/10000\). In particular the original low ratio is \(<17/10\), but \(\delta>139p/200\). Thus a closed five-site far flank is genuinely possible at a wider deficit, despite the strict nondegenerate geometry.

Run **sha256sum -c 2652.sha256**, **python3 -IB verify.py | diff -u replay.txt -**, and **python3 -IB controls.py | diff -u controls-replay.txt -**. The cover proves an exact real geometric exclusion using the five-site formulas, not a sampling inference. No priority claim or global Erdős #132 resolution is asserted.

[marks]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/second-distance-occupancy-defect-1867/theorem.md
[many]: https://github.com/blakestone-x/math/blob/0cb944c3065cf89875358c0bc211a51baa0b023d/Erdos-132-convex-lattice/many-multiedge-trees-arbitrary-cuts-no-seam-2594/theorem.md
[forest]: https://github.com/blakestone-x/math/blob/a396ac9b32f22a9c0dfcaeff4039136c0118790d/Erdos-132-convex-lattice/multiedge-forest-seam-transfer-zero-surplus-2602/theorem.md
[adjacent]: https://github.com/blakestone-x/math/blob/2f132939b896b042b51e614617d324c74d8100df/Erdos-132-convex-lattice/bare-path-edge-negative-retained-surplus-full-arms-legs-2609/theorem.md
