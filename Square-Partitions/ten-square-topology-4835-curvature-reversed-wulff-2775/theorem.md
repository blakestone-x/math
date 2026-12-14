# Curvature-reversed Wulff bounds rule out the marked one-interior square topology 4835 (2775)

In the open unit square prescribe ten labeled areas \(1/10\). Internal perimeter \(L\) counts each interface once and omits wall length. Consider the following **specified** regular stationary incidence with one geometric chamber for each label, each an open Jordan disk. Interior edges are circular or straight, with three distinct labels and \(120^\circ\) sectors at every interior junction. Every open interface arc is in the open square, and its only possible wall contacts are its stated perpendicular tips in open sides. There are nine wall runs in counterclockwise order, labeled \(0,\ldots,8\). Their marked word is \(001010101\): starting on the bottom side, 0 touches only the current side, while 1 owns the next corner and continues on the next side. Label 9 is wall-free. There is exactly one interface per edge in
\[
01,07,08,09,12,13,19,23,34,39,45,49,56,57,59,67,78,79 ,
\]
and no other interfaces. Equivalently the interior neighbors of 9 are \(0,1,3,4,5,7\) in their cyclic order, and the additional three outer triangles of the chamber adjacency graph are \(123,567,780\). Index 4835 is just shorthand for this named incidence.

**Theorem.** Every such stationary partition satisfies \(L\ge 4.234540355\). In particular no global minimizer of the ten equal-area square problem has this incidence. The proof neither requires nor implies that all global minimizers have connected labels, and says nothing about their other possible topologies.

For the final implication, [2673][reg] supplies regularity and pressures for actual global minimizers, and [2681][holes] supplies Jordan chambers. The independently certified rational competitor in [2543][upper] has \(L<4.229706<4.234540355\). The rest of this proof is a lower bound for the explicitly stated stationary class, not an optimality assertion for any competitor.

## 1. Signed Wulff and reversal of the direction order of an arc

Let \(J\) denote rotation by \(+\pi/2\). For a convex polygon \(K\) (including a point or segment), write \(h_K\) for its support function, homogeneously extended to vectors. For a closed oriented piecewise smooth walk \(\Gamma\), write
\[
  E_K(\Gamma)=\int h_K(-J\,d\Gamma),\qquad
  A(\Gamma)=\tfrac12\int\det(\Gamma,d\Gamma).
\]
The first is the integral of the right-normal support against length, the second signed Green area. We use
\[
             E_K(\Gamma)\ \ge\ 2\sqrt{|K|\,|A(\Gamma)|}.                 \tag{1}
\]
For completeness, translate \(K\) to contain zero, which does not alter the integral on a closed walk. For a counterclockwise simple polygon (1) is the planar anisotropic isoperimetric inequality: apply Brunn–Minkowski to the polygon plus \(\epsilon K\); its outside fringe is bounded above by the strips of width \(\epsilon h_K\) on its edges plus \(O(\epsilon^2)\) vertex neighborhoods. This strip upper bound holds for reentrant vertices as well, by taking the last intersection with the polygon along each displacement in \(\epsilon K\). For a clockwise polygon use the reflected body \(-K\) on the outward normals, with the same area. Subdivide a polygonal walk at every intersection and at endpoints of collinear overlaps, retaining each directed occurrence. The resulting balanced directed multigraph decomposes into simple cycles with no repeated vertex before closing. Except for zero-area backtracks, they are simple geometric polygons after subdivision. The signed areas add, and \(\sum\sqrt{|A_j|}\ge\sqrt{|\sum A_j|}\) proves (1). Inscribed polygonal approximation of a piecewise smooth walk converges uniformly with derivatives converging in \(L^1\) when parameterized at constant speed on each piece; Green area and the support integral converge. For area-zero \(K\) the translated nonnegative integrand proves the same bound. This is the signed and asymmetric argument also used in [2634, §2][signed]; no collapsed Cox topology result is required.

If an oriented circular arc \(\gamma:[0,\ell]\to\mathbb R^2\) goes from \(P\) to \(Q\), define its **tangent-order reversal** by
\[
               \widetilde\gamma(s)=P+Q-\gamma(\ell-s).
\]
It goes from \(P\) to \(Q\) and \(\widetilde\gamma'(s)=\gamma'(\ell-s)\), so every integrated support is unchanged. The signed circular segment, measured by closing the arc with its chord in the reverse direction, changes sign; this also follows from the orientation-preserving central inversion fixing the chord midpoint and reversal of path orientation. For signed turn \(\theta\), the signed segment is
\[
             S(\ell,\theta)=\frac{\ell^2}{2}\frac{\theta-\sin\theta}{\theta^2}
\]
with its continuous value zero at \(\theta=0\). Thus, if \(\theta<0\), this replacement in a closed walk raises its signed area by
\[
                \ell^2 F(-\theta),\qquad F(w)=\frac{w-\sin w}{w^2},
                \quad F(0)=0.                                        \tag{2}
\]
We apply (1) to the modified **walk only**. It need not stay in the square or be embedded, and this is not an area-preserving competitor construction. One can select any subset of negatively turned arcs; its gains add because endpoints are unchanged. Positive signed area and unchanged integrated support yield a stricter bound from (1).

## 2. The stationary turns that are needed

Orient the boundary of each chamber counterclockwise. On an interface with its own chamber \(i\) on the left and chamber \(j\) on the right, unit-tension stationarity means its signed curvature is \(p_i-p_j\), with pressure convention \(dL=\sum_i p_i\,d|E_i|\). The pressure does not depend on where one starts to integrate the arc; its signed turn in this orientation is \(\ell_{ij}(p_i-p_j)\). At a triple each chamber has exterior turn \(+\pi/3\); at each of its perpendicular wall tips it has turn \(+\pi/2\), and if it owns a corner it has one further \(+\pi/2\). Its arcs form one Jordan boundary. Thus the turning theorem gives
\[
   \sum_j\ell_{ij}(p_i-p_j)=\tfrac{\pi}{6}b_i,\qquad
   (b_0,\ldots,b_9)=(0,0,1,0,-1,0,1,-2,1,0).                           \tag{3}
\]
In this count a wall chamber of graph degree \(d_i\) has \(d_i-1\) triples on its off-wall path; chamber 9 has \(d_9\) triples. The wall itself has zero arc curvature.

Every individual signed interface turn satisfies \(|\theta|\le\pi/2\). For a nonzero turn, take a pressure threshold strictly between the two endpoint labels' pressures, and sum (3) over the labels strictly above it. Internal terms cancel, and every outward edge term has nonnegative sign. The given edge's absolute turn cannot exceed the total \((\pi/6)\sum_{i\ {\rm above}} b_i\), at most \(\pi/2\) by the three positive entries of \(b\). Pressure ties yield zero turn and require no threshold. This is a necessary constraint on actual stationary geometry, not on arbitrary positive directions in a Wulff relaxation.

## 3. Three explicitly parametrized corner shapes

The corner owners \(c=2,6,8\) each have precisely two interfaces to a common triple. Use local right-angle coordinates with the geometric corner at the origin and with the bottom axis along the CCW **next** side from the corner; the left axis points back along the old side. Let \(u,v\) be the lengths from the bottom and left tips into the triple, and \(a,b\) their signed smooth turns in those directions. The first orientation is the chamber's orientation, the second the reverse. Equation (3) gives
\[
       b=a-\pi/6,\qquad -\pi/3\le a\le\pi/2 .
\]
Put
\[
 s(w)=\frac{\sin w}{w},\quad k(w)=\frac{1-\cos w}{w},\quad
 B(w)=\frac{w-\sin w\cos w}{w^2},
\]
with the continuous limits \(s(0)=1\), \(k(0)=B(0)=0\). The triple coordinates and wall lengths are
\[
 x=v s(b),\quad y=u s(a),\qquad
 w_{\rm new}=x+u k(a),\quad w_{\rm old}=y-v k(b).                       \tag{4}
\]
Indeed the bottom arc starts along \(+e_y\), so its displacement is \((-u k(a),u s(a))\); the left arc starts along \(+e_x\), so its displacement is \((v s(b),v k(b))\). The signed area formula is
\[
 \frac1{10}=uvs(a)s(b)+\frac{u^2}{2}B(a)-\frac{v^2}{2}B(b).              \tag{5}
\]
To derive it, the straight-chord polygon has area \((w_{\rm new}y+xw_{\rm old})/2\). Add \(S(u,a)-S(v,b)\); the terms \(k(w)s(w)+F(w)\) combine to \(B(w)\). This includes straight arcs exactly.

Set \(r=u/(u+v)\in[0,1]\) and \(z=6a/\pi\in[-2,3]\). Then (5) gives \(u+v=\sqrt{1/(10Q(r,z))}\), where
\[
 Q=r(1-r)s(a)s(b)+\big(r^2B(a)-(1-r)^2B(b)\big)/2 .
\]
On an actual candidate we also have \(x,y,w_{\rm new},w_{\rm old}\in[0,1]\). Since \(s(w)\ge2/\pi\) for \(|w|\le\pi/2\) by concavity of sine on \([0,\pi/2]\) and evenness of \(s\), (4) gives \(u,v\le\pi/2\). Thus \(u+v\le\pi\) directly, with no premise on the total interface perimeter or the individual curvatures. The code uses \(Q\ge 1/(10\pi^2)\) for actual candidates, avoiding division by small interval endpoints.

## 4. Charging the corner shapes without double counting

The verifier contains ten integer lists divided by \(10^6\); take their convex hulls \(K_i\). For each graph edge it checks \(|p-q|^2\le1\) for all cross-vertices \(p\in K_i,\ q\in K_j\), sufficient by convexity for
\[
                  h_{K_i}(n)+h_{K_j}(-n)\le1
\]
for every unit \(n\). For side \(w\) with outward normal \(n_w\), define \(Z_w=\max_i h_{K_i}(n_w)\) over its indicated wall-run labels. Put \(B_0=\sum_i2\sqrt{|K_i|/10}-\sum_w Z_w\). The difference \(L-B_0\) is exactly the sum of three groups: edge gaps \(\ell_e-\int(h_{K_i}(n)+h_{K_j}(-n))\,ds\), wall gaps \(w_{i,w}(Z_w-h_{K_i}(n_w))\), and chamber deficits \(E_{K_i}(\partial E_i)-2\sqrt{|K_i|/10}\). The edge signs are opposite, and wall lengths on each side sum to one. All terms in these groups are nonnegative by compatibility, the definition of \(Z_w\), and (1).

At each of \(c=2,6,8\), use the two incident edge gaps, its own chamber deficit and its wall gaps. The supports of \(K_c\) cancel exactly from this subtotal. If the next and preceding wall-run labels are \(i=c+1\) and \(j=c-1\) modulo 9, the two remaining integrated supports are from \(K_i\) and \(K_j\) at the normals opposite the corner chamber's right normals. These normals start at \(-e_x\) at the bottom tip and at \(-e_y\) at the left tip. They sweep through \(a\) and \(b\) respectively. The latter uses the left-to-triple parameterization but retains the same oriented normal field, starting at \(-e_y\) as seen by the neighboring label.

For each corner calculation separately, temporarily translate the whole body collection by the same vector \(v_c\) satisfying \(v_c\cdot n_{\rm new}=-Z_{\rm new}\) and \(v_c\cdot n_{\rm old}=-Z_{\rm old}\). This absorbs the two wall terms: the change in the subtotal with the concomitant change of wall maxima is \(\int_{\partial E_c}v_c\cdot n\,ds=0\). Let \(H_i(a),H_j(b)\) be the averages of the translated supports over these sweeps (at zero turn use the initial normal). Its subtotal is
\[
       u(1-H_i(a))+v(1-H_j(b))-2\sqrt{|K_c|/10}.                        \tag{7}
\]

From the next neighbor's perspective the turn on the bottom arc is \(-a\), and from the preceding neighbor's perspective the turn on the left arc is \(b\). Hence their additional gains in (2) are \(D_i=u^2F(\max(a,0))\) and \(D_j=v^2F(\max(-b,0))\), respectively. Add to (7), for \(m=i,j\), the nonnegative improvement
\[
        2\sqrt{|K_m|}\big(\sqrt{1/10+D_m}-\sqrt{1/10}\big).               \tag{8}
\]
The three corner subtotals use disjoint edges, distinct own deficits, and disjoint wall pieces. Among their neighboring labels the only repeated one is 7, whose \(K_7\) has verified area zero, so its (8) is identically zero. Thus the positive gains (8) use the deficits of distinct labels \(0,1,3,5\), none belonging to the three selected corners. There is no double count, and the other nonnegative terms can be discarded. This use of curvature reversal is where the estimate exceeds a certificate using only prescribed wall runs and additive support functions.

## 5. Exact integral and interval replay

Write \(n(t)=R_t n_0\) along a positively swept normal interval. On a supporting vertex \(q\), an antiderivative of \(q\cdot n\) is \(-q\cdot Jn\). Choose the initial support vertex just **after** the starting direction (at a tie maximize the tangent projection). At each swept polygon edge with CCW edge vector \(d\), the switch in antiderivatives contributes \(|d|\). Equivalently, with initial vertex \(q_0\),
\[
 \int_0^t h_K(R_\xi n_0)\,d\xi
  =q_0\cdot J(n_0-n(t))
    +\sum_{\text{edge normals swept by }t}
        \big(|d|-n(t)\cdot(-Jd)\big).                                   \tag{9}
\]
Indeed the end support vertex is \(q_0+\sum d\), so this is the telescoping formula. An edge exactly at the end contributes zero; a starting tie has already been handled by the initial one-sided choice. A negative sweep reduces to a positive one by reflecting the body through the line of \(n_0\). The body can be a point, in which case the sum is empty. Every nonconstant term in the sum is nonnegative. For activation of an edge normal within the first quarter-turn, the code tests the oriented cross product against \(n(t)\); if it cannot certify the edge is not yet swept, adding the nonnegative outward upper bound for that term is safe.

For an interval of target turns, average support is Lipschitz with constant \(\max_{p\in K}|p|/2\): express it as \(\int_0^1 h_K(R_{\xi t}n_0)\,d\xi\), use \(|R_\phi n_0-R_\psi n_0|\le|\phi-\psi|\), and integrate \(\xi\). This also handles tiny turns without division, since the start value plus this bound encloses the average.

The verifier uses fixed-point intervals of denominator \(10^{15}\) with directed integer floors and ceilings. It proves its interval for \(\pi\) by Machin's identity and alternating arctangent sums. Straight-limit Taylor series for \(s,k,B,F,\cos,\sin\) have an explicitly checked absolute remainder on \(|t|\le8/5\). On \([0,\pi/2]\), \(s\) decreases and the odd functions \(k,B,F\) increase. For example the sign of \(B'\) is the sign of \(2\cos t(\sin t-t\cos t)\); the signs for \(k',F'\) follow from \(t\sin t-1+\cos t\ge0\) and \(2\sin t-t(1+\cos t)\ge0\). Evenness of \(s\) and oddness of the other three give range endpoints across zero.

The code covers the full closed \((r,z)\) rectangles by adjacent binary splits with overlapping boundary, discards a box only by failure of a necessary inequality from (4)–(5) and the derived cap \(u+v\le\pi\), and otherwise evaluates a lower bound on (7)+(8). It expands (8) as \(2\sqrt{|K_m|}D_m/(\sqrt{1/10+D_m}+\sqrt{1/10})\) at the nonnegative lower endpoint of \(D_m\). The final outward floors, in ordinary perimeter units, are
\[
\begin{array}{c|r|r}
 &\text{boxes checked}&\text{floor}\\ \hline
 B_0&-&4.219039620\\
 c=2&7955&0.010000454\\
 c=6&14563&0.001500057\\
 c=8&10017&0.004000223
\end{array}
\]
Summing the internal fixed-point bounds before displaying the decimal floors gives \(L\ge4.234540355\) on the stated stationary class. No short-length hypothesis or separate curvature cap was used.

## Reproduction

```sh
sha256sum -c SHA256SUMS
python3 -IB verify.py | diff -u replay.txt -
```

Use ordinary Python 3 with assertions enabled. The data are literal integer vertex arrays inside the script. The script's signed circular-segment and swept diamond checks are diagnostics alongside the interval proof. [Source pins](sources.md) record exactly what is imported. No held or private earlier archive is used. This is an exclusion of one named topology, not an enumeration of all minimizing topologies, a proof of global optimality, a novelty-priority claim, or external peer review.

[reg]: https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[holes]: https://github.com/blakestone-x/math/blob/7aae7e293fb1d606ec9ce9cc52e5c1bc627c7fb6/Square-Partitions/rectangle-no-holes-global-minimizers-2681/theorem.md
[upper]: https://github.com/blakestone-x/math/blob/93a4c6484635a5d9f23fdc0275fa4405edb562f4/Square-Partitions/ten-equal-area-square-fragmentation-and-construction-2543/theorem.md
[signed]: https://github.com/blakestone-x/math/blob/b93a6f29c9be4ef1848d31d450d5a4bf98768cc9/Square-Partitions/ten-square-three-zero-asymmetric-wulff-2634/README.md
