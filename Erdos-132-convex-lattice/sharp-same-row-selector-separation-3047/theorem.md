# Asymptotically sharp quadratic separation on a diameter path (3047)

**Abstract.** Two same-parity pivots at even path distance \(d\ge4\) have unit junctions separated by more than a quadratic function of \(d\) times the natural seam scale. The leading coefficient is best possible even with both junctions realized by actual diameter-isolates. The proof bounds the product of the two row lengths from below, then compares their turning cost to a closing chord. It is local: no minimum, multiplicity, ambient order, second component, or lower diameter gap is required.

## 1. Statement

Let \(P_0,\ldots,P_{2h}\) be distinct planar points, \(h\ge3\), with
\[
 |P_iP_{i+1}|=D>1,\qquad |P_iP_j|\le1\quad (|i-j|\ge2).
\]
At each of the two pivots next to the endpoints, \(j=1,2h-1\), define \(Y_j\) to be the intersection of the two unit circles about \(P_{j-1},P_{j+1}\) on the same side of the line through the two centers \(P_{j-1},P_{j+1}\) as \(P_j\). Put
\[
 \sigma=D-1,\qquad w=\sqrt{D^2-1/4}-\sqrt3/2,\qquad
 d=2h-2,\qquad p=h(h-1)=d(d+2)/4.
\]

**Theorem.** The canonical unit junctions satisfy
\[
 \boxed{\displaystyle
 |Y_1Y_{2h-1}|>
     \left(3+\frac{2\sqrt3}{\pi^2}(p-6)\right)w
     \ \ge\ (1+p/3)w\ \ge\ (d-1)w .}                              \tag{1}
\]
The leading coefficient \(2\sqrt3/\pi^2\) in \(p\), equivalently \(\sqrt3/(2\pi^2)\) in \(d^2\), cannot be increased with only lower-order changes. No optimality of the additive constant or the individual finite-\(d\) bounds is claimed.

For a longer induced diameter path, take the subpath beginning just before the first specified internal pivot and ending just after the second. Either parity becomes \(1,2h-1\) after relabeling, and reversal merely interchanges the two roles. If the ambient largest and second largest lengths are \(D\) and one, an actual site at unit distance from both specified neighbors is necessarily the canonical junction, as shown below. Intervening junctions need not be realized.

In particular at distance four the two junctions are more than \(3w\) apart. Any walk between them with all steps at most \(w/\sqrt2\) has at least five steps. If the intervening same-parity junction also occurs, the two successive gaps sum to more than \(3w\). These implications involve no transfer of multiplicities to or from a subset.

For context, see the diameter order and junction setup in [2265], the angular budget in [2956], and the distinct-length test under different hypotheses in [3018]. The argument below proves the needed geometry directly. It is a separation theorem, not a resolution of the rare-distance conjecture.

## 2. Two rows and one closing chord

Set \(E_i=(-1)^i(P_{i+1}-P_i)\) for \(0\le i<2h\), and let \(t_j\) be the unsigned angle between \(E_{j-1},E_j\). Write
\[
 z_j=|P_{j-1}P_{j+1}|=2D\sin(t_j/2)\le1,\qquad
 0<t_j<\pi/3.
\]
The vectors turn strictly forward in a half-period after a reflection. Here are details. Opposite turn signs at \(j,j+1\) would give
\[
 |E_{j-1}-E_j+E_{j+1}|^2-D^2
 =2D^2\big((1-\cos t_j)(1-\cos t_{j+1})+\sin t_j\sin t_{j+1}\big)>0,
\]
impossible for the chord over those three edges. Orient \(E_0\) horizontally to the right and the turns positively. Each path vertex is strictly exposed by the disk of radius \(D\) about a diameter mate. Two disjoint diameters cross: otherwise in their strictly convex quadrilateral the sum of the diagonals would exceed the sum \(2D\) of two opposite sides. Since \(P_2\) is below \(E_0\), the crossings with \(P_0P_1\) put successive vertices \(P_3,P_4,\ldots\) alternately above and below it. All \(E_i\) for \(i>0\) have positive vertical component. The positive turns, each below \(\pi/3\), thus have total \(T<\pi\).

Let
\[
 L=\sum_{j\ {\rm odd}}z_j,\qquad S=\sum_{j\ {\rm even}}z_j,
 \qquad H=|P_1P_{2h-1}|,\qquad G=|Y_1Y_{2h-1}|,
\]
with indices \(1\le j\le2h-1\). The key inequalities are
\[
 \begin{split}
 LS&\ge pD\sigma,\qquad L+S<DT,\\
 2D\sin(T/2)&=|E_0-E_{2h-1}|\le1+H\le2,\qquad
 H\ge S\cos(T/2).
 \end{split} \tag{2}
\]
Indeed Ptolemy on each three-edge subpath gives \(D^2\le z_jz_{j+1}+D\). For each \(1\le r\le h-1\) both \(z_{2r-1}\) and \(z_{2r+1}\) are therefore at least \(D\sigma/z_{2r}\). Give these two inequalities weights \((h-r)/(h-1)\) and \(r/(h-1)\). Each odd span receives total weight one. Thus
\[
 L\ge\frac h{h-1}D\sigma\sum_{r=1}^{h-1}\frac1{z_{2r}}
 \ge\frac{h(h-1)D\sigma}{S}.
\]
The strict turn inequality follows from \(2\sin(t/2)<t\). For the closing chord use \(E_0-E_{2h-1}=P_{2h}-P_0+P_1-P_{2h-1}\). For the last projection, the successive odd-row chords are \(E_{2r}-E_{2r-1}\), pointing along the mean of the two lifted bearings **plus** \(\pi/2\); project onto bearing \(T/2+\pi/2\).

For \(j=1,2h-1\), the displacement \(P_j-Y_j\) has the mean bearing of \(E_{j-1},E_j\) and length
\[
 q_j=\sqrt{D^2-z_j^2/4}-\sqrt{1-z_j^2/4}\le w .
\]
Indeed both diameter vectors point toward \(P_j\), and the difference of these altitudes increases with the span. The other unit intersection would give their sum, at least \(\sqrt{D^2-1/4}+\sqrt3/2>D\). Finally
\[
 w^2+\sqrt3w=\sigma^2+2\sigma,\qquad w<2\sigma/\sqrt3              \tag{3}
\]
by substituting \(2\sigma/\sqrt3\) into the increasing left-hand quadratic.

## 3. All longer windows: \(h\ge4\)

Assume the first strict inequality of (1) fails. Define
\[
 x=\sqrt{p\sigma/D},\qquad c=4/\pi^2,\qquad
 b=10/\sqrt3-6c,\qquad W=cp+b.
\]
By (2), \(2x<T<\pi\). Since \(W=(2/\sqrt3)(5+(2\sqrt3/\pi^2)(p-6))\), the displacement bound and (3) give
\[
 H\le G+2w<W\sigma,\qquad
 2\sin x<2\sin(T/2)<1+\frac{W-1}{p}\,x^2.
\]
Since \(p\ge12\) and \(b>1\), we have \(W/p<.684\) and \((W-1)/p<.601\). Also \(\sin x<1/D=1-x^2/p\) by (2). Consequently
\[
 2\sin x<1+.601x^2,\qquad
 (1+b)\sin x<b+cx^2.                                             \tag{4}
\]
The second inequality uses \(x^2/p<1-\sin x\) in the term \((b-1)x^2/p\).

These inequalities force \(x<.8\). The first left side minus right side is strictly concave and positive at \(.8,1.15\); the second difference is strictly concave, positive at \(1.15\) and exactly zero at \(\pi/2\). This excludes the entire remaining range.

Now \(\sin(T/2)<(1+.601x^2)/2\), so \(\cos(T/2)>.72\). By the projection in (2),
\[
 y=\frac{S}{p\sigma}<\frac{.684}{.72}=.95,\qquad
 T>\frac{L+S}{D}\ge\frac1y+yx^2>\frac1{.95}+.95x^2.
\]
Here \(1/y+yx^2\) decreases for \(0<y\le .95\), since \(x<.8\). But the derivative of \(\arcsin\) from \(1/2\) to \((1+.601x^2)/2\) is below \(1/.72\). Hence
\[
 T<2\arcsin((1+.601x^2)/2)
 \le\pi/3+(.601/.72)x^2<1/.95+.95x^2,
\]
a contradiction.

## 4. The seven-vertex window: \(h=3\)

Here \(p=6\). We must rule out \(G\le3w\). First \(D<1.194\): Jensen's inequality for \(\arcsin\) and (2) give
\[
 10\arcsin\!\left(\frac{\sqrt{6\sigma/D}}5\right)
 \le 10\arcsin\!\left(\frac{L+S}{10D}\right)\le T\le2\arcsin(1/D).
\]
At \(D=1.194\) the left endpoint is above \(1.986\), the right below it, and the endpoints move in opposite directions.

The two odd-row chords \(P_3-P_1,P_5-P_3\) differ in bearing by
\(\delta=t_2/2+t_3+t_4/2\). The endpoint displacement bearings differ by
\(\Omega=T-(t_1+t_5)/2\). As \(z_1+z_5\ge D\sigma(1/z_2+1/z_4)\ge4D\sigma/S\),
\[
 \begin{split}
 H&\ge S\cos(\delta/2),\\
 \delta&<T-4\sigma/S-S/(2D)\le T-\sqrt{8\sigma/D},\\
 \Omega&<T-2\sigma/S.
 \end{split} \tag{5}
\]
The first inequality projects onto the bisector of the two chord directions; the second uses \(\delta=T-t_1-t_5-(t_2+t_4)/2\). Since both displacements have lengths in \([0,w]\), their difference has norm at most \(w\max(1,2\sin(\Omega/2))\): maximize the convex norm over the four corners of the square of lengths. Thus under \(G\le3w\),
\[
 H\le w\left(3+\max(1,2\sin(\Omega/2))\right)\le w(3+2/D),          \tag{6}
\]
using (2), \(\Omega<T\) and \(D<2\).

We next show
\[
             H<B\sigma,\qquad S<A\sigma,\qquad B=5.11,\quad A=5.69. \tag{7}
\]
These two coarse estimates need only the following two rows of rational constants. All decimals in this proof are exact.

| \(a\) | \(b_0\) | \(W_0\) | \(Q\) | \(F_a\) | \(M\) | \(R\) | \(c_0\) |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1.11 | 1.155 | 5.775 | 1.048 | 1.657 | 1.048 | .865 |
| 1.11 | 1.194 | 1.137 | 5.46 | 1.62 | 2.015 | .904 | .899 |

For \(a\le D\le b_0\), the row satisfies
\[
 (W_0^2-1)(a-1)+1.732W_0>2,\qquad (3+2/a)W_0\le Q .
\]
Thus \(w<W_0\sigma\) by (3), and \(H<Q\sigma\) by (6). By (2) the total turn is bounded by
\[
 F(D)=2\arcsin\left(\frac{1+\min(1,Q(D-1))}{2D}\right).
\]
For \(a\le D\le e=\min(b_0,1+1/Q)\), put \(u=(D-1)/D\). Then \(F=2\arcsin((1+(Q-1)u)/2)\) is increasing and convex in \(u\), and \(F-\sqrt{8u}\) is convex as well. Beyond \(e\), if that interval exists, both decrease. The endpoint checks
\[
 F(a)<F_a,\quad F(e)<M,\quad
 F_a-\sqrt{8(a-1)/a}\le R,\quad M-\sqrt{8(e-1)/e}\le R
\]
therefore yield \(T<M,\ \delta<R\) by (5). In each row \(\cos(R/2)>c_0\). Consequently \(S<Q\sigma/c_0\) and \(\Omega<M-2c_0/Q\). Reusing (6) now gives
\[
 H<C\sigma,\quad S<(C/c_0)\sigma,\qquad
 C=W_0\big(3+\max(1,2\sin((M-2c_0/Q)/2))\big).
\]
The two checks \(C<B,\ C/c_0<A\) prove (7).

For \(0<S\le A\sigma\), the function \(S+6D\sigma/S\) decreases, since \(A^2\sigma<6D\) even at the upper endpoint and \(\sigma/D\) increases. Thus
\[
 DT>L+S\ge S+6D\sigma/S> A\sigma+6D/A.
\]
As \(T<\pi\), (2) and (7) force
\[
 J(D):=2D\sin\!\left(\frac3A+\frac{A(D-1)}{2D}\right)-1-B(D-1)<0 .
\]
This is impossible: \(J\) is concave on \([1,1.194]\), with second derivative \(-A^2/(2D^3)\) times the sine displayed above, and both endpoint values exceed \(1/250\). This proves the strict inequality in (1). The two simpler bounds follow from \(6\sqrt3>\pi^2\), \(p\ge6\), and \((d-4)(d-6)\ge0\) for even \(d\ge4\).

## 5. Sharpness of the leading coefficient with actual selections

For every \(h\ge3\) let \(N=2h+3\), \(\alpha=\pi/(2N)\), and \(R_*=1/(2\cos(3\alpha))\). Take the vertices \(R_*u_j\) of the regular \(N\)-gon in diameter-cycle order: \(u_j\) has bearing \(2\pi(h+1)j/N\). The step \(h+1\) is coprime to \(N\). Keep just \(P_j=R_*u_j\) for \(0\le j\le2h=N-3\), deleting two consecutive cycle vertices. The remaining diameter graph is the induced path. The two largest distances of the full polygon are
\[
 D=2R_*\cos\alpha=\frac{\cos\alpha}{\cos3\alpha}>1,\qquad
 2R_*\cos3\alpha=1 ,
\]
and both survive: indices differing by three in the cycle have angular step \(\pi-3\pi/N\) modulo \(2\pi\), giving the second length.

At each \(j=1,2h-1\), the two mates \(P_{j\pm1}\) are the vertices nearest in angle to \(-u_j\), at angular offset \(2\alpha\). Adjoin \(Y_j=\rho u_j\), where \(\rho\) solves
\[
 \rho^2+R_*^2+2\rho R_*\cos(2\alpha)=1 .
\]
Since \(N\ge9\), \(R_*<1\); the left side increases from \(R_*^2\) to \(D^2\) on \([0,R_*]\). Hence \(0<\rho<R_*\), and this is the same-side unit junction (the center line has projection \(-R_*\cos(2\alpha)\) on \(u_j\)). Exactly those two mates are farthest among path vertices and at distance one. The two new sites are distinct and
\[
 |Y_1Y_{2h-1}|=(\rho/R_*)|P_1P_{2h-1}|<1.
\]
Thus all new pairs are nondiameters, the prescribed unit contacts are actual, and neither largest length changes.

As \(h\to\infty\),
\[
 \sigma=\frac{2\sin(2\alpha)\sin\alpha}{\cos3\alpha}
 \sim \frac{\pi^2}{N^2},\qquad
 \frac w\sigma\longrightarrow\frac2{\sqrt3},\qquad
 pw\longrightarrow\frac{\pi^2}{2\sqrt3}.
\]
Dividing (1) and the strict upper bound one by \(pw\) now squeezes \(G/(pw)\) to \(2\sqrt3/\pi^2\). This proves the stated leading-order sharpness.

## 6. Reproduction

Run `sha256sum -c 3047.sha256` and `python3 -IB verify.py | diff -u replay.txt -`. The verifier uses rational arithmetic for the inequalities above, with \(3.14<\pi<22/7\), alternating Taylor bounds for sine (degrees seven and five) and cosine (degree six) on \([0,1.15]\), and \(\arcsin v\ge v+v^3/6\) for \(0\le v<1\). In particular the two rows bound continuous intervals by convexity; they are not samples. The regular-polygon construction and the geometric argument are analytic. The hashes in `antecedents.tsv` identify the contextual references, not additional computational assumptions.

[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2956]: https://github.com/blakestone-x/math/blob/0a953cb285ab3647033e753c3e7b9f6d476abc9c/Erdos-132-convex-lattice/connected-half-path-pin-threshold-2956/theorem.md
[3018]: https://github.com/blakestone-x/math/blob/3184284940e0f89587b465041f552dfa1845c44d/Erdos-132-convex-lattice/selected-seven-path-nine-lengths-3018/theorem.md
