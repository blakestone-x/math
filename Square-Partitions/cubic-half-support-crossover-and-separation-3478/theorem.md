# Exact Double Slab–Cylinder String crossover for axially separated labels in the cubic three-torus

## Theorem

Let \(A,B,E\) partition the unit cubic three-torus with prescribed volumes \((u,u,1-2u)\), and count interfaces once. Restrict the competitors to those in which **one pair of disjoint coordinate half-period slabs supports \(A\) and \(B\) on opposite sides**, respectively, modulo null sets. No reflection or symmetry of the two sets is assumed, and they need not fill their half-slabs. The separating axis and translations of the half-periods can be chosen by the competitor.

For \(0.543\le 2u\le0.544\) the exact minimum in this class is
\[
                  \min\{\,3,\ 4u+\pi/3+\sqrt3/2\,\}.                 \tag{1}
\]
Below \(u_C=(3-\pi/3-\sqrt3/2)/4\) only the coordinate Cylinder String minimizes; above \(u_C\) only the coordinate Double Slab minimizes; at \(u_C\) exactly these two families minimize, up to translations and the coordinate choices. In particular the two halves cannot choose different geometries at the tie. The sets are classified modulo null sets.

This is an unrestricted global result **inside the stated support class**. It does not prove that a global cubic minimizer belongs to that class. It shows, for example, that a strictly better three-dimensional competitor would have to interleave the equal labels in the sense of failing every such coordinate separation.

## 1. Wall traces and reduction to one scalar function

Fix one supporting direction, denoted \(\xi\), and its two half-periods. For either small label, call it \(G\) in this section, work in its open half-slab \(S=(0,1/2)\times T^2\), with \(T^2\) the unit square flat two-torus. Its cost charged to that half is
\[
                   P(G;S)+\tfrac12 \big(|\operatorname{tr}_0G|+
                                              |\operatorname{tr}_{1/2}G|\big).
                                                                    \tag{2}
\]
In the interior only \(G\) and \(E\) can occur, so the perimeter term is exact there. At a separating wall, the interface is exactly the union of the occupied traces of \(A,B\): two occupied traces make an \(A\)-\(B\) interface, just one makes an interface with \(E\), and neither gives none. The finite-perimeter gluing formula therefore bounds the total perimeter below by the sum of (2), with equality if and only if the two occupied traces agree a.e. on each wall. This is the reason reflection is unnecessary.

Let \(f(\xi)=|G_\xi|\) where \(G_\xi\subset T^2\) is the measure-theoretic slice. Then \(0\le f\le1,\ f\in BV(0,1/2)\) and \(\int_0^{1/2} f=u\). Its endpoint traces are the areas of the two wall traces, by the BV trace theorem or one-sided \(L^1\) slice trace. Write
\[
 g(v)=2\min\{\sqrt{\pi v},1,\sqrt{\pi(1-v)}\}.
\]
This is the sharp scalar perimeter profile of the square \(T^2\). In the strict plateau \(1/\pi<v<1-1/\pi\), the only equality sets are bands perpendicular to a coordinate axis. One elementary derivation starts with a smooth scalar minimizer, available by the usual two-dimensional perimeter regularity. If it has a noncontractible boundary loop, homology cancellation gives at least two such loops, and each has length at least 1. Equality at 2 forces exactly two parallel shortest coordinate geodesics. If all boundary loops are contractible, take the maximal embedded disks bounded by them; they have disjoint interiors and their exterior is connected. One of the labels is contained in these disks, so their total area is at least \(\min(v,1-v)\). Lifting each disk and applying the planar isoperimetric inequality bounds the sum of their perimeters below by \(2\sqrt{\pi\min(v,1-v)}\). A band always realizes 2, and the appropriate disk fits in the square torus whenever the disk score wins. This is also the flat-torus case of [HHM].

The cost (2) is bounded below by
\[
 \mathcal E(f)=
   \int_0^{1/2}\sqrt{g(f)^2+f_\xi^2}\,d\xi+|D^s f|(0,1/2)
               +\tfrac12(f(0)+f(1/2)).                              \tag{3}
\]
Indeed push the vector measure \((|\nu_y|,-\nu_\xi)\) from the reduced boundary in \(S\) to the \(\xi\) interval, where \(y\) denotes the two \(T^2\) coordinates. Its first component is \(P_{T^2}(G_\xi)\,d\xi\) by BV slicing, and its second is \(Df\) by testing against functions of \(\xi\). Its total variation is at most \(P(G;S)\), since \((|\nu_y|,-\nu_\xi)\) has norm one on that boundary. This gives (3) by \(P_{T^2}(G_\xi)\ge g(f(\xi))\), with the full singular variation, not just jumps.

We prove the sharp scalar bound
\[
               \mathcal E(f)\ \ge\ \min\{3/2,\ 2u+(\pi/3+\sqrt3/2)/2\}.          \tag{4}
\]

## 2. Central range: a sharp axial calibration

If the essential range of \(f\) lies in \([1/\pi,1-1/\pi]\), then \(g(f)=2\) a.e. Set \(\rho(\xi)=1/2-2\xi\), and pair the graph integrand with the unit vector \((\sqrt{1-\rho^2},\rho)\). Pair also \(D^s f\) with \(\rho\). Integration by parts, including the half-wall terms, gives
\[
   \mathcal E(f)\ge 2u+2\int_0^{1/2}\sqrt{1-\rho^2}\,d\xi
             =2u+(\pi/3+\sqrt3/2)/2 .
\]
Equality requires no singular variation since \(|\rho|\le1/2\), and equality in the absolutely continuous pairing gives \(f'=2\rho/\sqrt{1-\rho^2}\). Thus there is only one equality function of the prescribed mass:
\[
  f(\xi)=x-\sqrt3/2+\sqrt{1-4(\xi-1/4)^2},
       \qquad x=2u-(\pi/3-\sqrt3/2)/2 .                             \tag{5}
\]
Throughout \(2u\in[.543,.544]\) this lies strictly in the plateau; for example \(0.451<x<0.455\) and \(f_{\max}<0.589\). The band slices with this width and fixed center give the two circular arcs of a Cylinder String half. They attain (3).

## 3. Arbitrary range: a level-crossing dual

Let \(r=\operatorname{ess\,inf} f\), \(R=\operatorname{ess\,sup} f\), and \(\mu=2u\). Thus \(r\le\mu\le R\). If \(r=R\) the central case applies. Take any affine function \(m(v)\le g(v)\) on \([r,R]\). Put
\[
 S(v)=\sqrt{1-(\max(m(v),0)/g(v))^2}
\]
where \(g>0\), and use \(S=1\) at endpoints where \(g=0\) (then \(m\le0\)). We claim
\[
 \mathcal E(f)\ \ge\
  r+\tfrac12 m(\mu)+\int_r^R\min\{\,2S(v),\,S(v)+1/2\,\}\,dv .        \tag{6}
\]
For the absolutely continuous term in (3), the scalar product inequality gives
\(\sqrt{g(f)^2+f_\xi^2}\ge m(f)+S(f)|f_\xi|\), also when \(m(f)\le0\). For the singular term, use the primitive \(H\) of \(S\), with \(0\le H'\le1\). The scalar BV chain rule gives
\[
    |D(H(f))|\le S(f)|f_\xi|\,d\xi+|D^s f|.
\]
In particular, at a jump the full interval between its two traces is paid for by the jump variation, and the needed charge \(|H(f^+)-H(f^-)|\) is no larger. This treats endpoints \(f=0,1\) without dividing by their zero profile. Affinity gives \(\int m(f)=m(\mu)/2\).

For almost every level \(v\in(r,R)\), its strict superlevel set in the interval is a finite union of intervals (or has infinite perimeter, which cannot improve the bound). The two labels on the level's one-dimensional interval both have positive measure by the meaning of \(r,R\). If \(b(v)\in\{0,1,2\}\) of the two boundary traces are above \(v\), the interior transition count \(n(v)\) is at least 2 for \(b=0,2\), and at least 1 for \(b=1\), by counting parity. Coarea of the nondecreasing primitive \(H\) gives a charge \(\int S(v)n(v)\,dv\) in \(|D(H(f))|\); this follows also by the monotone substitution in BV coarea, with flat parts of \(H\) contributing zero. The wall term charges \(\tfrac12 b(v)\) at every level. Below \(r\) both endpoint traces are above \(v\), so this contributes \(r\). The cost on \((r,R)\) is at least the displayed minimum in (6), pointwise. This proves the lower bound without assuming monotonicity, smoothness, or a bound on the number of jumps of \(f\).

## 4. The nearly pure corner is analytic

Suppose \(r\le0.02,\ w:=1-R\le0.02\). In (6) use half the chord of \(g\) between \(r\) and \(R\):
\[
 m(v)=\sqrt\pi\big((1-t)\sqrt r+t\sqrt w\big),\qquad
                  t=\frac{v-r}{R-r}.
\]
Concavity of \(g\) gives \(0\le m/g\le1/2\), so \(S\ge\sqrt3/2\) and the integrand in (6) is \(S+1/2\). Since \(1-\sqrt{1-y^2}\) lies below its endpoint chord on \(0\le y\le1/2\),
\[
                1-S(v)\ \le(2-\sqrt3)m(v)/g(v).
\]
Also \(\int_0^1 1/g(v)\,dv=1/2+1/\pi\), and symmetry gives \(\int_0^1 v/g(v)\,dv=\int_0^1(1-v)/g(v)\,dv=1/4+1/(2\pi)\). In the nearly pure range, \(1-t\le(1-v)/.96\), \(t\le v/.96\), so the total loss in replacing the integrand by \(3/2\) is at most
\[
        \sqrt\pi\,(\sqrt r+\sqrt w)
        \frac{(2-\sqrt3)(1/4+1/(2\pi))}{.96}.
\]
At \(v=\mu\), \(t\ge.523\) and \(1-t\ge.436\). Since \(\sqrt\pi>1.7,\ \pi>3,\ 2-\sqrt3<.27\), the net positive square-root coefficients after including \(m(\mu)/2\) exceed \(0.17\) and \(0.24\), respectively. Thus (6) gives
\[
     \mathcal E(f) \ge
        1.5 +0.17\sqrt r +0.24\sqrt w-\tfrac12 r-\tfrac32 w
        \ \ge\ 1.5 .
\]
The last inequality is strict unless \(r=w=0\), since \(\sqrt{.02}<.142\). At \(r=0,R=1\) take \(m=0,S=1\); equality in (3) and its pairing forces \(g(f)=0\) a.e., i.e. \(f\) is 0 or 1 a.e. The interval variation counts unit jumps. With the half-wall traces included, cost \(3/2\) is possible only with one jump and opposite pure traces, so \(f\) is 1 on an interval abutting exactly one wall and 0 elsewhere. Its volume fixes the interval length. This is the Double Slab half. Notice that a pure jump is allowed here and is not approximated by an assumed smooth transition.

## 5. Certificate for the remaining ranges

If the range is not central, either \(r\le 1/\pi\) or \(R\ge1-1/\pi\). Because \(\mu\in[.543,.544]\) and \(1/\pi<.319\), all such ranges are covered by the two rectangles
\[
 (r,R)\in [0,.319]\times[.543,1]
              \quad\text{or}\quad [0,.544]\times[.681,1].
\]
The gap \(R-r\) stays positive on these rectangles. The attached short checker covers each in closed rectangles of edge at most \(0.01\), bypassing only rectangles entirely in the analytic corner of §4. It verifies a strictly greater than \(3/2\) bound in (6) **over each full remaining rectangle and the full allowed \(\mu\) interval**, as follows.

Use the directed scale \(Q=10^8\). An alternating-series Machin bound verifies \(\pi>3.14159265>1000/319\). On a parameter rectangle \([r_0,r_1]\times[R_0,R_1]\), take two fixed integer endpoint witnesses for \(m(r),m(R)\), respectively no larger than the downward lower bound for \(g\) at either endpoint of the corresponding \(r\)- or \(R\)-interval. Since \(g\) is concave, these witnesses ensure \(m(v)\le g(v)\) along the whole normalized path \(v=(1-t)r+tR\). Candidate search checks the complete finite lattice with spacing \(1/4\), measured from each available upper endpoint down to \(-1\), and includes zero. If needed it checks a fixed finer lattice with spacing \(1/32\) around the four best coarse witnesses, clipped to the allowed ranges. This search is deterministic. Its only purpose is to find a witness: each accepted value is independently lower bounded by the following directed operations, and any failure leaves an assertion rather than an uncovered rectangle.

The \(\mu\)-fraction \(t_\mu=(\mu-r)/(R-r)\) is enclosed using the corner values with \(\mu\) endpoints, rounded outward and clipped to \([0,1]\). For example, decreasing \(\mu\), increasing \(R\), and then increasing \(r\) gives a lower bound; any formal value below zero can be clipped. Likewise for the upper bound (where a formal value above one is clipped). Hence the smaller of the two affine evaluations bounds \(m(\mu)\) from below. For the correction integral divide the normalized \(t\)-interval into 512 equal parts. On a part \([t_0,t_1]\), \(v\) is enclosed by \((1-t_0)r_0+t_0 R_0\) and \((1-t_1)r_1+t_1 R_1\), rounded outward. The minimum of the two downward endpoint \(g\) evaluations bounds \(g\) from below by concavity. Round the maximum of \(m\) at the two \(t\)-endpoints upwards, clip it below at zero, and round its ratio to that lower \(g\) upwards, clipping at 1 by \(m\le g\). If the lower \(g\) is zero and the upper \(m\) positive, a ratio of 1 is safe (in integer units the positive numerator is at least one before this clipping). If the upper \(m\) is nonpositive, the ratio is zero. The resulting downward square root is a lower bound for \(S\), and hence for both increasing charge functions \(2S,S+1/2\). Multiply their normalized lower integral by the smaller gap \(R_0-r_1\). Finally add \(r_0\) and the lower half of \(m(\mu)\). Every arithmetic decision uses these rational integer bounds. The square-root library value merely suggests its integer witness, which is checked against both neighboring squares. All products fit signed 64-bit arithmetic: coordinate products use mesh index at most 512, affine and ratio numerators have magnitude at most \(2Q^2\), squared-root inputs are at most \(4Q^2\), and the accumulated charge is divided by 512 before multiplication by the range length.

The cold replay checks 1,468 low-tail rectangles and 1,756 high-tail rectangles, plus four analytically covered corner rectangles in each list. The least strict gaps over \(1.5\) are respectively \(5591/10^8\) and \(3120305/10^8\). Thus any noncentral range outside the nearly pure corner has \(\mathcal E(f)>1.5\). The integer witnesses certify complete rectangles, not a sample at centers or only the listed rational volumes.

Together §§2–5 prove (4), and characterize equality at every \(\mu\) in the asserted interval: only (5) if it has smaller value; only the pure step if it has smaller value; either profile in the tie.

## 6. From the scalar equality cases to three-dimensional geometry

The pure step half already specifies the entire labeled set in that half. For the central equality case (5), equality in (3) implies \(P_{T^2}(G_\xi)=2\) for almost every \(\xi\), since the integrand is strictly increasing in that slice perimeter. Thus the slices are coordinate bands. Equality in the projection vector norm forces the pointwise vector \((|\nu_y|,-\nu_\xi)\) on the reduced boundary to agree with the normalized pushforward direction \((2,f')/\sqrt{4+f'^2}\). To see this, pair with that unit direction as a function of \(\xi\); every surface point contributes at most one, and equality of the integrated values gives pointwise saturation a.e. Consequently the pushforward of \(|D_\xi 1_G|\) is exactly \(|f'|\,d\xi\). BV slicing in the \(\xi\)-direction now gives an \(L^1(T^2)\)-Lipschitz representative of the slices, since the mismatch between two slices is at most the integral of \(|f'|\) between them.

The two coordinate orientations of bands of widths in the strict positive range of (5) are separated in \(L^1(T^2)\): for perpendicular bands of widths \(a,b\), their mismatch is \(a+b-2ab\), uniformly positive here. Therefore the slices all have one coordinate orientation. The center of the resulting moving circle interval is continuous; locally lift its two endpoints \(l_-(\xi),l_+(\xi)\) to real functions. Their local Lipschitz bounds follow from the slice \(L^1\) bound, because nearby intervals with overlapping interiors in one lift have mismatch equal to the sum of the two endpoint motions in absolute value. Their interior perimeter is
\[
       \int\big(\sqrt{1+(l_-')^2}+\sqrt{1+(l_+')^2}\big)\,d\xi .
\]
Strict convexity in the pair \(-l_-',l_+'\) (whose sum is \(f'\)) gives equality with \(\int\sqrt{4+(f')^2}\) only if \(-l_-'=l_+'\) a.e. Thus the center stays fixed, and the half is exactly the desired circular-arc band, with no slice shape changes or orientation switching.

The two half-slab costs add to the lower bound (1), and the trial geometries attain it: a pure step in each half adjacent to their common occupied wall gives Double Slab; the two matched bands of profile (5) give Cylinder String. In any equality case the wall traces must coincide. For two pure steps this requires the same occupied wall. For two central bands it requires the same orientation and center. A pure half and a central half cannot have equal wall traces: the former has trace areas 0 and 1, while the latter has the single value \(x\in(0,1)\) at both. This proves all assertions, including at the tie.

## References and reproduction

- [HHM] H. Howards, M. Hutchings, and F. Morgan, [The isoperimetric problem on surfaces](https://users.wfu.edu/howards/papers/isoperimetricmonthly.pdf), the flat-torus single-bubble comparison. Section 1 also recalls the elementary geometry behind the specific square profile used here.
- [C] M. Carrión Álvarez, J. Corneli, G. Walsh, and S. Beheshti, [Double Bubbles in the Three-Torus](https://genevieve.walsh.math.tufts.edu/papers/corneliproofs.pdf), §§2–3: the two model shapes and numerical phase proposal, not the sharp global comparison under the support restriction proved here.
- [B] [The Double Slab persists across all scalar slab ties on the cubic three-torus](https://github.com/blakestone-x/math/blob/a164ad28b801cb4a02a254321af95ccfebba8655/Square-Partitions/cubic-double-slab-coexistence-3409/theorem.md), §3: the same candidate crossing by explicit competitor areas; its unrestricted upper and quotient comparisons do not establish the present lower bound for arbitrary competitors in the half-support class.
- Companion `verify.py` SHA-256 `1cd8cda89e04105385119e671305bb7198053a8173b77cb37c81d2fb469d2536` and `replay.txt` SHA-256 `c472e7b1f341ae8e7fccd61d45d14719bac994cb2ab73829c4a3d05b5b163733`. Run `python3 verify.py` with NumPy and assertions enabled. There are no input files, downloaded bounds, numerical-optimization assumptions, or randomness.

Primary literature screened December 17, 2026. No claim of historical priority, external peer review, or unrestricted cubic phase classification is made.
