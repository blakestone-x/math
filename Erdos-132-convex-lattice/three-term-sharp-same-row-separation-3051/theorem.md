# Three terms of the least same-row junction separation (3051)

**Abstract.** For same-parity pivots on a long diameter path, the leading quadratic separation law has a sharp linear and constant correction. We determine all three coefficients with a uniform inverse-length remainder. The lower bound uses an alternating projection estimate that prevents the two rows from accumulating opposite turn deficits. A pair of concentric circular arcs attains the expansion, even if every internal unit junction must be realized.

## 1. Extremal problem and theorem

Fix an integer \(h\ge3\). Let \(P_0,\ldots,P_{2h}\) be distinct planar points with consecutive distances \(D>1\) and all nonconsecutive distances at most one. At each internal \(P_j\) define \(Y_j\) to be the point at distance one from both \(P_{j-1},P_{j+1}\) on the same side of the line of these two centers as \(P_j\). Put
\[
 G=|Y_1Y_{2h-1}|,\quad \sigma=D-1,\quad
 w=\sqrt{D^2-1/4}-\sqrt3/2,\quad N=h-\tfrac12,\quad
 K=\frac{2\sqrt3}{\pi^2}.
\]
The pivot distance in edges is \(2h-2=2N-1\). Let \(M_h\) be the infimum of \(G/w\) over these paths, allowing \(D\) to vary. Let \(M_h^{\rm all}\) be the infimum with the additional requirement that adjoining **all** \(Y_j\), \(1\le j\le2h-1\), gives distinct sites, with every new pair of length at most one and equality only for the two prescribed supports of each junction.

**Theorem.** Both infima have the same expansion:
\[
 \boxed{\displaystyle
 M_h=K(N+\sqrt2)^2-\frac{11\sqrt3}{8}+O(N^{-1}),\qquad
 M_h^{\rm all}=K(N+\sqrt2)^2-\frac{11\sqrt3}{8}+O(N^{-1}).}           \tag{1}
\]
In particular the same holds if only the two endpoint-neighbor junctions must be actual diameter-isolates. The bounds are uniform in the path and scale in the following sense: every admissible path satisfies the lower estimate with a single absolute error constant, and the upper estimate is achieved to this accuracy for each sufficiently large \(h\). The constants at fixed \(h\), uniqueness of an optimizer and the \(N^{-1}\) coefficient are not asserted.

The leading quadratic coefficient was determined in [3047], whose regular polygon construction was sufficient for that purpose. To match the next two terms here, we allow the radii of the two rows to differ. These are statements about a local extremal distance, not about ambient multiplicities.

## 2. Geometry and a uniform near-minimum regime

Use the elementary geometry of [3047, §2][3047]. The alternating diameter vectors \(E_i=(-1)^i(P_{i+1}-P_i)\) have lifted bearings
\[
 s_0=0<s_1<\cdots<s_{2h-1}=T<\pi
\]
after an isometry. Let \(t_j=s_j-s_{j-1}\), \(z_j=|P_{j-1}P_{j+1}|=2D\sin(t_j/2)\),
\(L=\sum_{j\ {\rm odd}}z_j,\ S=\sum_{j\ {\rm even}}z_j\), and
\[
 H=|P_1P_{2h-1}|,\quad p=h(h-1)=N^2-\tfrac14,\quad
 r=\sqrt{\sigma/D},\quad x=\sqrt p\,r,\quad \alpha=\pi/2-T/2.
\]
The estimates we use are
\[
 LS\ge pD\sigma,\quad L+S<DT,\quad
 2D\sin(T/2)\le 1+H\le2,\quad H\ge S\cos(T/2).                    \tag{2}
\]
For clarity, Ptolemy gives \(z_jz_{j+1}\ge D\sigma\). Weight the lower bounds \(z_{2i\pm1}\ge D\sigma/z_{2i}\) (minus first) by \((h-i)/(h-1)\) and \(i/(h-1)\), respectively, for \(1\le i\le h-1\). Each odd span receives total weight one, giving \(L\ge hD\sigma\sum_i(1/z_{2i})/(h-1)\); Cauchy proves the product bound. The closing inequality comes from \(E_0-E_{2h-1}=P_{2h}-P_0+P_1-P_{2h-1}\), and the projection from adding the odd-row chords, whose directions lie within \(T/2\) of \(T/2+\pi/2\). Also
\[
 q_j=|P_jY_j|=\sqrt{D^2-z_j^2/4}-\sqrt{1-z_j^2/4}\le w,\qquad
 w=\frac{2\sigma}{\sqrt3}(1-\sigma/6+O(\sigma^2))<2\sigma/\sqrt3.   \tag{3}
\]
The displacement is the difference of altitudes; the expansion and strict inequality follow from \(w^2+\sqrt3w=2\sigma+\sigma^2\).

For the lower bound we may suppose
\[
                       G/w\le K(N+\sqrt2)^2,                         \tag{4}
\]
since otherwise the stated lower estimate already holds. In the rest of the lower-bound proof all implicit constants are absolute on this class for \(N\) sufficiently large. No optimizing sequence or minimizer is assumed.

First \(2x<T<\pi\) by (2) and \(L+S\ge2\sqrt{LS}\), so \(r=O(N^{-1})\), \(\sigma=r^2/(1-r^2)=O(N^{-2})\). From (3) and (4),
\[
 H\le G+2w\le(4/\pi^2+O(N^{-1}))p\sigma.                           \tag{5}
\]
If \(T\le\pi/2\), then \(H/(p\sigma)>\cos(T/2)/T\ge\sqrt2/\pi>4/\pi^2\) by (2), impossible for large \(N\). Thus \(T>\pi/2\) and \(H/D>\sqrt2-1>4/\pi^2\). Since \(p\sigma/D=x^2\), (5) forces \(x>1\). Now
\[
 2\sin x <(1+H)/D\le1+(4/\pi^2+O(N^{-1}))x^2.
\]
The concave function \(2\sin v-1-4v^2/\pi^2\) is positive at one and zero at \(\pi/2\). Its secant on this interval shows \(\pi/2-x=O(N^{-1})\). Consequently
\[
 r=\frac{\pi}{2N}+O(N^{-2}),\qquad
 \alpha=O(N^{-1}),\qquad H=1-O(N^{-2}),\qquad G=1+O(N^{-2}).
\]
Here \(H\ge2D\cos\alpha-1\), and \(|G-H|\le2w\).

Inserting the last estimate back into (4), using \(w<2\sigma/\sqrt3\), gives
\[
 \frac1\sigma\le\frac4{\pi^2}(N+\sqrt2)^2+O(1),\qquad
 \frac1r\le\frac2\pi(N+\sqrt2)+O(N^{-1}).
\]
On the other hand \(\cos\alpha\le1/D=1-r^2\), so \(\alpha\ge\sqrt2r\). We obtain
\[
 \sqrt2r\le\alpha<\pi/2-\sqrt p\,r
     \le\sqrt2r+O(N^{-2}),\qquad
 0\le1-H\le2D(1-r^2-\cos\alpha)=O(N^{-3}).                         \tag{6}
\]
The last gain of one power uses \(\alpha=\sqrt2r+O(N^{-2})\) and the quadratic cosine expansion.

## 3. Alternating projections recover the missing fraction of a turn

Write \(\tau=2\arcsin(r/2)\). Adjacent turns satisfy \(t_j+t_{j+1}\ge2\tau\), since Ptolemy gives \(\sin(t_j/2)\sin(t_{j+1}/2)\ge r^2/4\), and the product does not exceed \(\sin^2((t_j+t_{j+1})/4)\). Removing any odd turn leaves \(h-1\) disjoint adjacent pairs. Since \(T\le\pi-2\sqrt2 r\) and \(\pi/(2r)\le N+\sqrt2+O(N^{-1})\),
\[
 T-2N\tau\le O(N^{-2}),\qquad
 t_j\le T-(2N-1)\tau\le\tau+O(N^{-2})\quad(j\ {\rm odd}).            \tag{7}
\]

**Balance estimate.** In fact
\[
                         T\ge2N\tau-O(N^{-3}).                       \tag{8}
\]
Suppose \(\delta=2N\tau-T>0\). The same pairing gives \(t_j\le\tau-\delta\) for every odd index. Each even turn is therefore at least \(\tau+\delta\).

For \(0\le s\le T\) let \(g(s)=\cos(s-T/2)\), and put
\[
 I_j=\int_{s_{j-1}}^{s_j}g(s)\,ds,\qquad
 a_j=(g(s_{j-1})+g(s_j))/2 .
\]
Let \(I_o,I_e\) be the sums for odd and even \(j\). Projection onto bearing \(T/2-\pi/2\) sends \(E_{j-1}-E_j\) to \(D I_j\). Thus \(D I_o\) is the projection of \(P_{2h}-P_0\), and \(D I_e\) that of \(P_1-P_{2h-1}\). Both are at most one, while \(I_o+I_e=2\cos\alpha\). By (6),
\[
 I_o\ge 2\cos\alpha-(1-r^2)=1-O(N^{-2}),\qquad
 I_o-I_e\ge2\cos\alpha-2(1-r^2)=-O(N^{-3}).
\]

Since \(0\le -g''=g\le1\), the trapezoid error satisfies \(0\le I_j-t_ja_j\le t_j^3/12\), by integrating the interpolation error bounded by \((s-s_{j-1})(s_j-s)/2\). The total **odd** error is \(O(N^{-2})\) by (7); for even indices only the lower bound is needed. In particular
\(I_o\le\tau\sum_{j\ {\rm odd}}a_j+O(N^{-2})\), so \(\sum_j a_j\) is bounded below by a positive constant times \(N\). Alternating the trapezoids cancels every interior endpoint:
\[
 \begin{split}
 I_o-I_e
 &\le \tau\sum_j(-1)^{j+1}a_j-\delta\sum_j a_j+O(N^{-2})\\
 &=\tau\cos(T/2)-\delta\sum_j a_j+O(N^{-2}).
 \end{split}
\]
Now \(\tau\cos(T/2)=O(N^{-2})\), proving \(\delta=O(N^{-3})\). This establishes (8).

## 4. The lower expansion

By (6), (8) and \(\tau=r+r^3/24+O(r^5)\),
\[
 \pi/2=\alpha+T/2\ge(N+\sqrt2)r+Nr^3/24-O(N^{-3}).
\]
Divide by \(r\), then square. The cross term uses \(r=\pi/(2N)+O(N^{-2})\):
\[
 \frac1{r^2}\ge
 \frac4{\pi^2}\left((N+\sqrt2)^2+\frac{N(N+\sqrt2)r^2}{12}\right)-O(N^{-1})
 =\frac4{\pi^2}(N+\sqrt2)^2+\frac1{12}-O(N^{-1}).
\]
Hence
\[
 \frac1\sigma=\frac1{r^2}-1\ge
              \frac4{\pi^2}(N+\sqrt2)^2-\frac{11}{12}-O(N^{-1}).     \tag{9}
\]
At each endpoint-neighbor pivot the span is \(O(N^{-1})\) by (7). Rationalizing the two radicals in (3) gives \(q_j=\sigma(1+O(N^{-2}))\) there, since the ratio to \(\sigma\) is \(D+1\) divided by the sum of the radicals. Thus (6) gives \(G\ge1-2\sigma-O(N^{-3})\). Finally (3) and (9) imply
\[
 \frac Gw\ge\frac{\sqrt3}{2}\left(\frac1\sigma-2+\frac16\right)-O(N^{-1})
 \ge K(N+\sqrt2)^2-\frac{11\sqrt3}{8}-O(N^{-1}).
\]
All Taylor expansions here are at zero on arguments bounded uniformly by a constant times \(1/N\) or \(1/N^2\), and \(r\) is bounded below by a positive multiple of \(1/N\). This completes the uniform lower estimate.

## 5. An admissible two-arc family at every order

For \(1\le\lambda\le2\) set
\[
 t=\frac{\pi}{2(N+\lambda)},\qquad
 R_e=\frac1{2\sin(ht)}=\frac1{2\cos((\lambda-1/2)t)},\quad
 R_o=\frac1{2\sin((h-1)t)}=\frac1{2\cos((\lambda+1/2)t)}.
\]
We have \(ht<\pi/2\) and \(0<R_e<R_o<1\); indeed \((\lambda+1/2)t\le5\pi/18<\pi/3\) for \(N\ge5/2\). Write \(u(v)=(\cos v,\sin v)\) and take
\[
 P_j=
 \begin{cases}
 R_e u(jt),&j\ {\rm even},\\
 -R_o u(jt),&j\ {\rm odd}.
 \end{cases}
\]
These rays are distinct since \(2ht<\pi\). Within each row the distances increase with the index difference, and the end-to-end distance is exactly one. Across rows a difference \(k\) (odd) gives squared distance
\[
 C_k^2=R_e^2+R_o^2+2R_eR_o\cos(kt).
\]
These decrease strictly for \(1\le k\le2h-1\).

Choose \(\lambda\) to make \(C_3=1\). Such a choice exists for every \(h\ge3\). In fact, multiplying \(C_3^2-1\) by the positive product
\(4\cos^2((\lambda-1/2)t)\cos^2((\lambda+1/2)t)\) gives
\[
 F=\sin^2(2\lambda t)-4\cos t\,(\cos t+\cos(2\lambda t))\sin^2 t .
\]
At \(\lambda=1\), \(F=-4\cos t\cos(2t)\sin^2 t<0\), since \(t\le\pi/7\). At \(\lambda=2\),
\[
 F=4\cos t\sin^2t\big((4\cos t-2)\cos^2(2t)+1-\cos t\big)>0
\]
since \(t\le\pi/9\). Continuity gives a root between them; take any such root. The path now has precisely its consecutive distances equal to \(D=C_1>1\) and all other distances at most one.

**Adjoining every junction.** For an internal pivot \(P_j\) on radius \(R\), write \(R'\) for the other radius. On its ray choose the unique radius \(\rho\in(0,R)\) satisfying
\[
                \rho^2+(R')^2+2\rho R'\cos t=1.
\]
The left side strictly increases from \((R')^2<1\) to \(D^2>1\). The two adjacent mates have projection \(-R'\cos t\) on this ray, so this is precisely \(Y_j\). Among the opposite row, the distance formula and strict decrease in \(k\) give equality one exactly for those two mates. Within its own row \(Y_j\) is strictly closer than one to every original vertex: it is a strict convex combination of \(P_j\) and the origin, and those vertices have radius \(R<1\). The same convex combination, tested against any other new junction, gives a strict distance below one, because the latter is within one of \(P_j\) and has radius below one. All points are distinct by the distinct rays and the strict radial contractions. This checks all pairs and gives exactly the required support contacts on the original scale.

## 6. The matching expansion

The equation \(F=0\) reads \(4(\lambda^2-2)t^2+O(t^4)=0\), uniformly for \(1\le\lambda\le2\). Hence \(\lambda=\sqrt2+O(t^2)\) and
\[
 t^{-2}=\frac4{\pi^2}(N+\sqrt2)^2+O(N^{-1}),\qquad
 R_eR_o=\tfrac14(1+\tfrac94t^2+O(t^4)).
\]
For the product, the relative quadratic coefficient is \(\lambda^2+1/4\). Subtracting \(C_3^2\) from \(C_1^2\) yields
\[
 D^2-1=2R_eR_o(\cos t-\cos3t)=2t^2+\tfrac{17}6t^4+O(t^6).
\]
Consequently \(\sigma=t^2+\tfrac{11}{12}t^4+O(t^6)\), so (9) is attained up to \(O(N^{-1})\). The odd-row end chord is one. Its two junctions are obtained by the same radial contraction; their displacement is \(q=\sigma(1+O(t^2))\) by (3) since their spans are \(2R_e\sin t\). As \(R_o=1/2+O(t^2)\),
\[
 G=1-q/R_o=1-2\sigma+O(t^4).
\]
Dividing by (3) gives \(G/w=K(N+\sqrt2)^2-11\sqrt3/8+O(N^{-1})\). This is an upper bound for \(M_h^{\rm all}\), while \(M_h\le M_h^{\rm all}\), proving (1).

## 7. Checks

Run `sha256sum -c 3051.sha256` and `python3 -IB verify.py | diff -u replay.txt -`. The rational checker verifies the scalar inequalities used to enter the near-minimum regime and the coefficient arithmetic, with \(3.14<\pi<22/7\), \(\sin 1>1-1/6\). The uniform asymptotic estimates, existence for every order and all contact checks are analytic. The pinned reference records the rolling geometry and the preceding leading-order theorem.

[3047]: https://github.com/blakestone-x/math/blob/64b4ae125275bab076ef079e724b10606b3fc1e3/Erdos-132-convex-lattice/sharp-same-row-selector-separation-3047/theorem.md
