# The exact diameter ratio on odd-order induced paths (3055)

**Abstract.** Among planar realizations of a diameter path on \(2h+1\) vertices, \(h\ge2\), we determine the largest possible ratio of the diameter to the largest nonedge distance. The optimizer is unique up to isometry and reversal after normalization. Its two rows lie on concentric circular arcs, with all three-edge chords and both row-closing chords tight. The proof combines a supporting line for each local chord constraint with inclusion of whole turn intervals in a common angular frame.

## 1. Statement and extremal construction

Let \(P_0,\dots,P_{2h}\) be distinct planar points with
\[
 |P_iP_{i+1}|=D>1,\qquad |P_iP_j|\le1\quad(|i-j|\ge2).
\]
Write \(N=h-\tfrac12\). Define \(t=\pi/(2(N+\lambda))\), and
\[
 R_e=\frac1{2\sin(ht)},\qquad R_o=\frac1{2\sin((h-1)t)} .
\]
Choose the root \(1<\lambda<3/2\) of
\[
            R_e^2+R_o^2+2R_eR_o\cos(3t)=1.                        \tag{1}
\]

**Theorem.** The root exists and is unique in this interval. With \(u(v)=(\cos v,\sin v)\),
\[
 D\le D_*:=\sqrt{R_e^2+R_o^2+2R_eR_o\cos t},
 \qquad
 P_j^*=
 \begin{cases}
 R_e u(jt),&j\ \text{even},\\
 -R_o u(jt),&j\ \text{odd},
 \end{cases}                                                     \tag{2}
\]
and equality holds precisely for this path up to Euclidean isometry and path reversal. In particular \(D_*=\sqrt2\) on five vertices. On eleven vertices \(1.07584137<D_*<1.07584138\).

For an induced diameter path in a larger finite set, normalize by the second largest distinct distance of the original set. The same bound applies to its diameter ratio; equality determines the indicated path, not any additional sites. No unit junction, minimum, multiplicity or component assumption is needed. The three-vertex case has no finite bound, since the base of an isosceles triangle with fixed equal sides can be arbitrarily short.

The rotating-row setup and the alternating form under full saturation appear in [2265, §3][2265]. The two-arc family was used for a different asymptotic extremal problem in [3051, §5][3051]. Here the issue is proving the sharp diameter bound and equality for arbitrary paths, **without** assuming saturation. This result does not assert that the same path minimizes a junction distance at finite order.

**Existence and feasibility.** Write
\[
 R_e=\frac1{2\cos((\lambda-1/2)t)},\qquad
 R_o=\frac1{2\cos((\lambda+1/2)t)} .
\]
For \(1\le\lambda\le3/2\), \(0<(h-1)t<ht<\pi/2\), and \(0<t\le\pi/5\). Multiplying the left side of (1) minus one by
\(4\cos^2((\lambda-1/2)t)\cos^2((\lambda+1/2)t)>0\) gives
\[
 F=\sin^2(2\lambda t)-4\cos t\,(\cos t+\cos(2\lambda t))\sin^2 t .
\]
At \(\lambda=1\) this equals \(-4\cos t\cos(2t)\sin^2t<0\). At \(\lambda=3/2\) it equals \(\sin^2t>0\), by the triple-angle formulas. Take any intervening root.

The rays of (2) are distinct since \(2ht<\pi\). The distances in either row increase strictly with index difference and reach one at the two row ends. Across rows an odd difference \(k\) gives squared distance \(R_e^2+R_o^2+2R_eR_o\cos(kt)\), strictly decreasing for \(1\le k\le2h-1\). Thus consecutive distances equal \(D_*>1\), and all other distances are at most one. In particular
\[
             D_*^2-1=8R_eR_o\cos t\sin^2 t,
\]
which is one when \(h=2\). Importantly, the two closing vectors
\(P^*_{2h}-P^*_0\) and \(P^*_1-P^*_{2h-1}\) are **the same unit vector**: both have bearing \(ht+\pi/2\).

## 2. Supporting lines at the alternating turns

Let \(E_j=(-1)^j(P_{j+1}-P_j)\) for \(0\le j\le2h-1\). After an isometry their lifted bearings have the order
\[
 s_0=0<s_1<\cdots<s_{2h-1}=T<\pi,\qquad
 x_j=s_j-s_{j-1}\in(0,\pi/3).
\]
For completeness, consecutive unsigned turns lie in this interval since \(2D\sin(x_j/2)=|P_{j-1}P_{j+1}|\le1\). Opposite turn signs at two adjacent positions of unsigned sizes \(x,y\) would make the squared chord across those three edges exceed \(D^2\) by \(2D^2((1-\cos x)(1-\cos y)+\sin x\sin y)>0\). Choose positive signs. Each endpoint is strictly exposed by the radius-\(D\) disk about a mate, and disjoint diameters cross by strict diagonal sums in a convex quadrilateral. Thus with \(E_0\) to the right, \(P_2\) is below its line, and \(P_3,P_4,\dots\) alternate above and below by these crossings. All later \(E_j\) have positive vertical component, so the total turn is below \(\pi\) (as in [3047, §2][3047]).

For any such path,
\[
 2D\sin(T/2)=|E_0-E_{2h-1}|
 =|(P_{2h}-P_0)+(P_1-P_{2h-1})|\le2.                             \tag{3}
\]
For the reference path of (2), equality holds by the two parallel, identically oriented unit closings. Denote its total turn by \(T_*\). Hence \(D\ge D_*\) implies \(T\le T_*\), strictly if \(D>D_*\).

On the reference path the turns alternate \(a,b,\ldots,a\) with \(a+b=2t\). Indeed \(E^*_{j+2}\) is obtained from \(E^*_j\) by rotation through \(2t\), so two consecutive turns sum to \(2t\). The span formulas give
\[
 \sin(a/2)=R_e\sin t/D_*,\qquad
 \sin(b/2)=R_o\sin t/D_*.
\]
Thus \(a<b\). The corresponding cosines are \((R_o+R_e\cos t)/D_*\) and \((R_e+R_o\cos t)/D_*\).

Every three-edge chord with adjacent turns \(x,y\) has squared length
\[
 D^2\big[1-8\sin(x/2)\sin(y/2)\cos((x+y)/2)\big].
\]
On the square \((0,\pi/3)^2\) put
\[
 f(x,y)=\log\sin(x/2)+\log\sin(y/2)+\log\cos((x+y)/2).
\]
This is strictly concave by the strictly concave separate sine-log terms and concavity of log cosine there. Its partial derivatives are positive: for example \(2f_x=\cot(x/2)-\tan((x+y)/2)>0\). List each pair with the odd-index turn first, using symmetry. If \(D\ge D_*\), its chord bound gives
\[
 f(x,y)\ge\log((1-D^{-2})/8)\ge f(a,b)
\]
since all reference three-edge chords are unit. The upper tangent at \((a,b)\) now yields
\[
 R(x-a)+(y-b)\ge0,\qquad R=f_x(a,b)/f_y(a,b).                      \tag{4}
\]
This inequality is strict for any pair differing from \((a,b)\), and for every pair if \(D>D_*\).

## 3. The slope has just the required size

We claim
\[
 1<R\le h/(h-1),\quad\text{strict on the right if }h\ge3.            \tag{5}
\]
Set \(k=R_o/R_e=\sin(ht)/\sin((h-1)t)>1\) and \(q=\cos(2t)/\cos t\). From the half-angle sines and cosines above,
\[
 R=\frac{k+q}{1/k+q},\qquad R-1=\frac{k^2-1}{1+kq}.
\]
If \(h=2\), then \(k=2\cos t\) and \(R=2\) exactly.

For \(h\ge3\), \(t<\pi/(2h+1)\le\pi/7\) so \(q>1/2\). The ratio \(\sin(ht)/\sin((h-1)t)\) decreases in \(t\), since \(v\cot v\) decreases on \((0,\pi/2)\). At \(u=\pi/(2h+2)<t\) this gives
\[
 k<\frac{\cos u}{\cos(2u)},\qquad 0<u\le\pi/8.
\]
The function
\[
 \frac{(\cos u/\cos(2u))^2-1}{u^2}
 =\left(\frac{\tan u}{u}\right)^2\frac{3-\tan^2 u}{(1-\tan^2u)^2}
\]
increases there: both factors increase, the last as a function of \(z=\tan^2u\) with derivative \((5-z)/(1-z)^3\). Also \((h-1)u^2\le2(\pi/8)^2\) by \((h-3)^2\ge0\). Therefore
\[
 (h-1)(k^2-1)<2\big((\cos(\pi/8)/\cos(\pi/4))^2-1\big)
 =\sqrt2<3/2<1+kq.
\]
This proves (5).

## 4. The nested intervals force equality

Suppose \(D\ge D_*\). Write \(A_i=x_{2i-1}-a\) for \(1\le i\le h\), \(B_j=x_{2j}-b\) for \(1\le j<h\), and put \(A=\sum_i A_i,\ \Delta=T-T_*\le0\). For each even position (4) gives both
\[
                 R A_j+B_j\ge0,\qquad R A_{j+1}+B_j\ge0 .
\]
Remove any one odd position \(i\). The remaining turns pair off adjacently on its two sides. Sum the corresponding inequalities to get
\[
 R A_i\le\Delta+(R-1)A,\qquad
 [1-(h-1)(R-1)]A\le h\Delta                                      \tag{6}
\]
where the second inequality sums the first over \(i\).

If \(h=2\), the left coefficient in (6) vanishes. Thus \(\Delta=0\), and the two original inequalities both hold with equality. By strictness in (4) the turns are exactly those of the reference path and \(D=D_*\).

Now \(h\ge3\). By (5) and (6), \(A\le0\) and every \(A_i\le0\). It follows that **each actual adjacent pair has turn sum at least the reference sum**: for either odd neighbor \(i\) of \(j\),
\[
                     A_i+B_j\ge-(R-1)A_i\ge0.
\]
Every prefix of even length and every suffix of even length is made of such pairs. In particular
\[
 s_{2j}\ge s^*_{2j},\qquad
 T-s_{2j-1}\ge T_*-s^*_{2j-1}\qquad(1\le j<h).
\]
Center the two bearing lists at \(T/2\) and \(T_*/2\), respectively. Since \(T\le T_*\), we have interval inclusion
\[
 I_j=[s_{2j-1}-T/2,\ s_{2j}-T/2]\ \supseteq\
 I_j^*=[s^*_{2j-1}-T_*/2,\ s^*_{2j}-T_*/2] .
\]
Both ends extend strictly if \(T<T_*\).

Project \(P_1-P_{2h-1}=\sum_{j=1}^{h-1}(E_{2j-1}-E_{2j})\) onto bearing \(T/2-\pi/2\). This gives the first sum below, since the projection of a vector of bearing \(s\) is \(-D\sin(s-T/2)\). On the reference path the chosen projection is exact: \(E^*_0-E^*_{2h-1}\) has bearing \(T_*/2-\pi/2\) and is twice that unit closing vector. Thus
\[
 1\ \ge\ |P_1P_{2h-1}|\ \ge\
 D\sum_j\int_{I_j}\cos v\,dv
 \ \ge\ D\sum_j\int_{I_j^*}\cos v\,dv
 = D/D_*\ \ge\ 1.                                                 \tag{7}
\]
Every interval is in \((-\pi/2,\pi/2)\), so strict enlargement strictly increases the integral. Consequently \(D=D_*\), \(T=T_*\), and all these intervals agree exactly. Their endpoints give all interior bearings; the first and last are already known. With fixed lengths and alternating signs the successive displacements now reconstruct the reference path up to isometry.

This proves both the upper bound and the equality assertion, with the same conclusion when the path is read in reverse. If two different roots in (1) existed in the specified interval, the proof with each as reference would give equal diameters and identical turn lists. The sum of the first two turns fixes \(2t\), hence \(\lambda\), a contradiction. This proves uniqueness of the root as well.

## 5. Exact evaluation

The theorem is analytic for every \(h\ge2\). For evaluating its constant, put \(z=\cos t\), with Chebyshev polynomials \(T_j(\cos t)=\cos(jt)\), \(U_j(\cos t)=\sin((j+1)t)/\sin t\). Since \(2\lambda t=\pi-(2h-1)t\), the equation \(F/\sin^2t=0\) and the diameter identity in §1 give
\[
 U_{2h-2}(z)^2-4z(z-T_{2h-1}(z))=0,\qquad
 D_*^2=1+\frac{2z}{U_{h-1}(z)U_{h-2}(z)}.
\]
The indicated root is the unique one in
\((\cos(\pi/(2h+1)),\cos(\pi/(2h+2)))\).
The factors in the denominator are positive and nondecreasing in \(z\) there, since \(\sin(mt)/\sin t\) is nonincreasing in \(t\) for \(1\le m\le h\) by the same cotangent test.

Run `sha256sum -c 3055.sha256` and `python3 -IB verify.py | diff -u replay.txt -`. The supplemental checker brackets \(z\) and \(D_*\) for odd orders 5 through 29 with rational arithmetic: it locates each bracket inside the required cosine interval using \(3.14<\pi<22/7\) and alternating Taylor bounds, checks opposite polynomial signs, and bounds numerator and denominator separately. No sampled path or finite table is used in the proof of optimality.
[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[3047]: https://github.com/blakestone-x/math/blob/64b4ae125275bab076ef079e724b10606b3fc1e3/Erdos-132-convex-lattice/sharp-same-row-selector-separation-3047/theorem.md
[3051]: https://github.com/blakestone-x/math/blob/1d91f5e0cb52f2e142cf0ac103f2ad34713e35c5/Erdos-132-convex-lattice/three-term-sharp-same-row-separation-3051/theorem.md
