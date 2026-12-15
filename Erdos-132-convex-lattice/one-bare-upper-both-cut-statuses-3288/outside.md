# Original active fallback at the upper middle scale

## Original augmented scan, without the invalid fallback inequality

Direct primary inputs:
* 3282 §1–3: https://github.com/blakestone-x/math/blob/04ee6b38f79589e605b91c6020a2273564886fe5/Erdos-132-convex-lattice/one-bare-middle-deficit-3282/theorem.md
* 2081 scan §§1–3: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/high-deficit-arbitrary-diameter-forests-2081/scan.md
* 1964 §2: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
* 2594 §3: https://github.com/blakestone-x/math/blob/0cb944c3065cf89875358c0bc211a51baa0b023d/Erdos-132-convex-lattice/many-multiedge-trees-arbitrary-cuts-no-seam-2594/theorem.md

The 2594 §3 diagonal-sum branch does not by itself prove YP=D in the top band: it gives YP>d, hence YP is 1 or D. Instead use the literal augmented scan, including full cut staircases and keeping all original sites. Its polygon word in 2081 scan §3 needs the immediate-flank rule in §2, not the upper-deficit ledger of 2081. At scale D the acute scan applies. On the unhidden scale-one polygon the 2081 §1 transverse junction calculation still works: its numerical term uses the true mate span y<d, and t²<p²/3<δ for the original inward lens displacement t; no need for d²≤1−p. The radial witness has σ²+d²/D<1 even without a positive lower bound on δ in this D range. Unit cut witnesses are actual opposite partners. Thus the compressed/original local ordering has no hidden reinsertion step, and (S2),(S3) at δ≥p are not invoked. Use the geometric exterior/flank ordering already checked in saturated 3282, separated here from the D+d>2 diagonal-sum fallback.

Orient an unlisted polygon pair (x,y) so its row ends before its column starts. From the last row entry (x,j) and first column entry (i,y), each of i−x,y−j is 1 or 2 for a d tie; a 2 passes an actual unit. Set aside pairs internal to one closed jump. A (1,1) pair is the fourth corner of an actual turn, hence unit in saturation (or internal to a jump). A (2,1) pair has word XXY or XZ: XX is omitted-leaf geometry and unavailable when u=0, so XZ is the original one-slot outer terminal-leaf fallback, with the real neighbor-sharing diameter. Reverse/transpose covers (1,2). For a new obstacle YP=1 both scans passed units, so the pair is (2,2), takes TWO genuine shared directed slots, and its noninternal word is exactly XYXY (two inward slots) or XYZ/reflection (one inward and one ordinary slot). The latter permits the last Z to enter an occupied strip. Source: literal final paragraphs of 2081 scan §3. It is not legitimate simply to count a new two-slot contact as the old one-slot fallback.

## XYXY is impossible for all δ<p

This word gives six consecutive original path vertices, with three actual unit fourth corners spanning three edges each. Orient successive diameter vectors projectively with corrected directions increasing (the original two-row order); each consecutive gap is positive and strictly below π/3 because its real same-row mate span is below one. The unit fourth-corner relation at gaps α,β is
\(p=8D²\sin(\alpha/2)\sin(\beta/2)\cos((\alpha+\beta)/2)\).
It is symmetric and strictly increasing in either argument on (0,π/3)² (for example differentiate \(\sin(\alpha/2)\cos((\alpha+\beta)/2)\) and get one half of \(\cos(\alpha+\beta/2)>0\)). Repeated marks hence give actual gaps α,β,α,β.

Put t=α+β, C=cos(t/2), v=(α−β)/2. The centered three-edge alternating vector sum has squared normalized norm \(1+4C²−4C\cos v\), so \(\cos v=C+(p/D²)/(4C)\). The centered five-edge alternating sum has squared actual norm
\(D²[(4C²−1)²+4C²−4C(4C²−1)\cos v]=1−2p\cos t\).
If this is d² with 0<δ<p, then π/3<t<π/2 (use t<2π/3). Both real four-edge chords are non-diameter and have lengths \(4DC\sin(\alpha/2)\) and \(4DC\sin(\beta/2)\). Yet C>√2/2>3/5, C<√3/2; p<51/625 implies \(\cos v<\sqrt3/2+(51/625)/(4(3/5))<11/12\), so \(|v|>2/5\) from \(\cos(2/5)>1−(2/5)^2/2>11/12\). Also t/2>1/2. Thus
\(\sin(\max(\alpha,\beta)/2)>\sin(9/20)>5/12\) by the first two Taylor terms. The larger four-edge chord is >1, contradiction.

## XYZ entering a vacant jump is impossible in the top band

Use the true cyclic order P,Q,E,U,V,F. The three turn diameters are PU,QU,QV, with PV=1. The next diameter EF and the two actual marked legs QF=VE=1 give, by Ptolemy, \(y=VF\ge p\) since QE≤1. The candidate contact is PF=d. Set \(z=PQ\). The original mark bound
\[
 p=2z\,(UV)\cos(\arcsin(z/(2D))+\arcsin(UV/(2D)))
 \le 2z B\sqrt{1-B²/(4D²)}
\]
uses actual UV≤d≤B and monotonicity of \(w\sqrt{1-w²/(4D²)}\) up to one. Hence \(z²\ge Z_0=p²/k\), \(k=4B²-B^4/D²\). Both z,y≤B. Place Q=(0,0), V=(D,0). P and F lie on the same side of QV, P=(D−cos α,sin α), F=(cos β,sin β) for acute α,β, by the two unit marks and original nonzero side spans. Consequently
\[
 PF²-(1-p)=2((D-\cos\alpha)(D-\cos\beta)-\sin\alpha\sin\beta),
\quad
 R(z²)=(D-\cos\alpha)/\sin\alpha
       =(p+z²)/\sqrt{4z²-(p-z²)²},
\]
and likewise for y. If PF=d and δ<p then \(R(z²)R(y²)>1\). But \(R(X)^2\) decreases up to X=p and then increases, since its derivative has sign X−p. The radicands are positive at the interval endpoints Z0,p²,B², and between, by concavity (for Z0 use 2<k<4). Thus only products at z² in {Z0,B²}, y² in {p²,B²} need testing. Both R(p²),R(B²)<1 directly (p<.082, B>.96). For testing R(Z0), expand the cross-multiplied positive difference as
\[
 H(Z,W)=[4Z-(p-Z)^2][4W-(p-W)^2]-(p+Z)^2(p+W)^2.
\]
At W=p² it is minus a positive factor times
\(3\sigma^9+22\sigma^8+59\sigma^7+40\sigma^6-146\sigma^5-156\sigma^4+327\sigma^3+44\sigma²-43\sigma-6\).
At W=B² it is minus a positive factor times
\(4\sigma^7+16\sigma^6+7\sigma^5+24\sigma^4+126\sigma^3+21\sigma²-15\sigma-3\).
These expansions come by substituting D=1+σ, B=1−σ and Z0=p²/k. Exact factors respectively are \(4\sigma^5(1+\sigma)^2(2+\sigma)^4/[(1-\sigma)^4(3+\sigma)^2(1+3\sigma)^2]\) and \(16\sigma^3(1+\sigma)^2(2+\sigma)^2/[(1-\sigma)^2(3+\sigma)^2(1+3\sigma)^2]\). Each polynomial is negative because the sum of its positive monomials at σ=1/25 is below 1 and its constant term is −6 or −3. Thus both end products are strictly <1, contradiction.

## XYZ entering an occupied jump is genuinely possible locally

This is a six-site exact weak-minimum configuration, not a conjecture counterexample or even a realization of the full saturated forest. Take
\(D=103/100,\ C=9999/10001,\ S=200/10001,\ Q=(0,0),V=(D,0),P=(D-C,S),F=(C,S)\).
Let U be the lower intersection of radius-D circles centered at Q,P and E the lower intersection of unit circles centered at V,F. For two centers X,Y with q=|Y−X| and common radius r, each intersection is algebraic:
\[
 (X+Y)/2 \pm (-(Y-X)_y,(Y-X)_x)\sqrt{r²-q²/4}/q.
\]
The lower choices have certified coordinate brackets
\(U_x\in(.583686,.583687), U_y\in(-.848653,-.848651)\),
\(E_x\in(.462879,.462880), E_y\in(-.823636,-.823634)\); these bounds follow by squaring positive rational bounds for the common radical factor in the displayed formula. The cyclic order Q,E,U,V,F,P is strict (each successive edge has all four other vertices strictly on the same side, verified by these rational brackets). Exact diameters are QV,QU,PU; exact units QF,PV,EV,EF. PF=d=2C−D is in (.969600,.969601). All other distances lie respectively in these strict rational intervals:
QE (.94478,.94481), QP (.03621,.03623), EU (.12335,.12339), EP (.94810,.94814), UV (.95884,.95888), UF (.96315,.96320), VF (.03621,.03623).
Thus min >.03621, above the weak threshold (which is <.035, since \(p<.035(.035+\sqrt3)\)); \(d<2−D=.97\) and \(d²>2−D²\), so the top-middle band is met. The augmented original word is XYZ with occupied singleton E–F, and the mixed P–F pair genuinely consumes its two shared slots. No local exclusion can follow from the strip's two marked arms and the adjacent marked turn alone.

## Exact idle-leaf payment for the occupied mixed slot

In the actual mixed occupied word P,Q,E,U,V,F, E–F is the first opposite actual cut pair at the oriented occupancy, VE=QF=1 are real arms, and V is the original terminal leaf with actual two polygon neighbors U (same-row seam across the two mates of Q) and F (first cut on the ordinary side). There can be no other initial cut in this scan position: E,F are first by the directed staircase construction. The pairs QE and UV are ≤d: UV is an original same-row span; QE is a same-shore active/cut pair, not an arm or cut (the original unit classification permits none there). The relevant unit rays lie in the strict V wedge by the ordinary visibility geometry.

The angle-product calculation above applies verbatim, so mixed PF=d forces y=VF<p even with actual cuts (the calculation only uses the z lower bound and rules out all y in [p,B]). To obtain z<p, use QF=EF=EV=1 and QV=D. At F the rays to E and Q make angles respectively a,b with FV, where
\[
 \cos a=y/2,\quad \cos b=(y²-p)/(2y),\quad b>a.
\]
Both rays are on the same side of FV by cyclic order. Thus \(b-a\le 2\arcsin(B/2)\) as QE≤d≤B. With \(b\le a+2\arcsin(B/2)\) (cosine is decreasing on these comparison angles, both below π), the exact cosine addition gives
\[
 p\le B²y²/2 + 2yB\sqrt{(1-y²/4)(1-B²/4)} .
\]
Since y<p<.082, the left difference before squaring is positive. Hence \(B²y²(p+4-B²-y²)\ge p²\), in particular \(y²\ge Y_0=p²/k_c\), \(k_c=B²(p+4-B²)=(1-\sigma)^2(3+4\sigma)\). To exclude z≥p, compare R at the endpoints {Y0,B²} and {p²,B²}. For H(Y0,p²) and H(Y0,B²) as defined above, the positive differences respectively are minus the following polynomials times the respective positive rational factors
\[
 4\sigma^5(1+\sigma)^2(2+\sigma)^4/[(1-\sigma)^4(4\sigma+3)^2],\quad
 16\sigma^3(1+\sigma)^2(2+\sigma)^2/[(1-\sigma)^2(4\sigma+3)^2]:
\]
\[
 4\sigma^6+27\sigma^5-46\sigma^4-15\sigma^3+40\sigma²+5\sigma-6,
 \qquad
 4\sigma^5-8\sigma^4+4\sigma^3+18\sigma²+3\sigma-3.
\]
Positive monomials at 1/25 sum to less than 1. Thus all products there are <1, contradicting PF=d unless z<p.

Prove UE<d rigorously. For \(t\in[m_0,p]\), let \(A(t)=(p+t²)/(2Dt)\), \(G(t)=\sqrt{1-A(t)^2}\). It follows from monotonicity on this interval and \(p=m_0(m_0+\sqrt3)\) that
\[
 1/2<A(t)<.915,\quad .4<G(t)<\sqrt3/2<.867.
\]
Here \(m_0<.048,\sqrt3/2<.867\), p<.0816, D<1.04. In Q=(0,0),V=(D,0) frame, choose the lower actual intersections U and E. With \(x=P_x\), \(u=P_y\), \(x'=D-F_x\), \(u'=F_y\), and \(L_D=\sqrt{D²-z²/4}, L_1=\sqrt{1-y²/4}\), the exact coordinates are
\[
 U=(x/2+L_DG(z),\,u/2-L_DA(z)),\quad
 E=(D-x'/2-L_1G(y),\,u'/2-L_1A(y)).
\]
The choices are literal by the side of QV, and \(UQ=UP=D,\ EV=EF=1\). Both \(L_D,L_1>.999\); \(0<x,u<z<p,\ 0<x',u'<y<p\). Horizontally, \(U_x-E_x<p-D+(D+1)(.867)<.82\) (monotone in D up to 1.04); the reverse is <\(1.04-2(.999)(.4)<.82\). Vertically both coordinates lie in (−.952,−.458) since \(p/2<.041\). Therefore
\(UE²<(.82)^2+(.494)^2=.916436<1-.0816<d²\).
All numerical constants in this addendum are terminating rationals.

Now the mixed P–F pair occupies the ordinary slot V→F, and its other slot is inward at pivot Q. Charge this pair solely to the idle base allowance at V; this does NOT assert that the second actual slot is available physically (only drop that extra debit in the upper bound). To check no other debit at V:
1. No supported noncut site T is unit to V. Since F is a cut site and T is noncut, TF≤d. Since U and V are the two actual mates of Q, TU would be a selected seam if unit, so TU≤d. On the actual inner angular wedge with endpoint rays VU and VF, every unit ray closer to U strictly increases its distance to F (their angles stay in an interval of length less than π). Active P is a true unit ray at V with PU=D and PF=d. TU≤d<PU forces TF>PF=d, contradiction. This excludes both singles and ordinary doubles at V.
2. No other ordinary-slot debit by shared-slot capacity. The outward slot V→U could only be an original one-slot XZ fallback, or a cut exit, or the already excluded supported contact. In the actual directed original word the XZ fallback on this specific outward slot uses the genuine mark VE, so it is precisely UE=d. A cut exit taking this slot must be unit to V and opposite neighbor F by 2594 §3's local slot classification. The unique eligible inside wedge unit junction is E, again requiring UE=d. Both fail strictly. A two-inward slot was excluded above and in any case cannot be outward at V. A second mixed charge cannot use V as pivot since V is a leaf, and V has exactly one ordinary side. Thus the sole mixed debit uses the existing allowance one at that terminal leaf without displacing any single, cut-exit or old-fallback charge.

The included verifier checks all four endpoint polynomials and the convex six-site local example using exact rational interval arithmetic.
