# Sealed quarter-pocket stability and a strict bound on repeated interfaces

**Theorem 2881.** Let a finite geometric partition of an open rectangle be an $L^1$-local minimizer of internal perimeter for its fixed full label areas. Count each true internal interface once and no wall length. Labels may have disconnected components. As in the fixed-endpoint variation theorem [2722][cycles], suppose the interfaces are embedded positive-length circular arcs, straight segments or isolated circles, forming a finite network. Open edges have distinct endpoints; at any vertex each outgoing tangent ray is distinct, and the only contacts with the rectangle boundary are designated transverse tips on smooth wall pieces. The rectangle corners themselves are not interface tips.

Assume there is a pure quarter-disk chamber $D$ of radius $r>0$ at a rectangle corner, of label $i$, with its closure away from the two other sides. Its full circular crosscut is one actual interface edge, and there is a uniform relative exterior collar assigned almost everywhere to a different label $j$. In particular, no other interface is allowed to pass through the collar or the two tips. For the tests below, select actual other interfaces having positive distance, including their endpoints, from the closed pocket crosscut. The chosen interfaces can meet **one another** at their prescribed vertices.

Orient each selected interface arbitrarily initially, with label incidence column $b_e=e_{\rm left}-e_{\rm right}$. Here $e_i$ is the $i$th coordinate vector and $B=(b_e)_e$. Give each chosen interface its fixed-endpoint area weight $w_e$ from [2722][cycles] (or its fixed-center area weight for an isolated circle). Positive weight means a straight or minor open arc, zero weight a semicircle, and negative weight a major open arc or full circle. For every real signed pocket flux $x$ and other fluxes $z$,
\[
   x(e_i-e_j)+Bz=0
   \quad\Longrightarrow\quad
   z^\top\operatorname{diag}(w_e)z\ \ge\ \frac{2}{\pi r^3}x^2.             \tag{1}
\]
Thus a cycle using this additional edge on labels $i,j$ and otherwise only selected nonpositive-weight edges is impossible, with parallel edges counted as a two-edge cycle.

In particular every selected other interface between labels $i,j$ is an open minor circular arc. Let $\beta_e$ be its positive half-turn. For the entire selected subcollection of repeated interfaces,
\[
                     \boxed{\ \sum_{e}(\tan\beta_e-\beta_e)<\pi/4.\ }     \tag{2}
\]
This is strict, including the equality case of the quadratic test. In particular any one such repeated interface has turn $2\beta_e<2\beta_*$, where $\beta_*$ is the unique root of $\tan\beta_*-\beta_*=\pi/4$ in $(0,\pi/2)$; $1.078<\beta_*<1.079$. The statement allows distant interfaces between different physical chambers of the same two labels.

## 1. Exact fluxes, one supported change at a time

In coordinates from its corner, the quarter disk has area $A_0=\pi r^2/4$. For a signed change $y$ of small magnitude, replace it by the concentric quarter disk of area $A_0+y$. If $y>0$, the new annular strip consumed from the outside is entirely in the exterior collar and is relabeled from $j$ to $i$. If $y<0$, the vacated strip is relabeled from $i$ to $j$. The strict clearance to the far walls and the collar permit both signs; no wall trace is charged. Indeed, the radial displacement tends uniformly to zero, and every changed point on an interior ray is within that displacement of the old circular crosscut. The new and old endpoints lie on the same adjacent wall pieces. No other graph portion is changed. The two one-sided constant labels at the old and new arcs make the only length increment the difference of their circular lengths. Consequently the full label change is exactly $y(e_i-e_j)$ and the new charged length of the seam is
\[
 p(y)=\sqrt{\pi(A_0+y)},\qquad
 p'(0)=1/r,\quad p''(0)=-2/(\pi r^3),\quad p'''(0)=12/(\pi^2r^5).         \tag{3}
\]

For a chosen other edge use an area increment $v_e$ in the signed Green area closed by its reverse chord, or use the signed area increment of a fixed-center circle. The sign transfers exactly $v_e$ to the left label and $-v_e$ to the right label. The two-point geometry and the exact signed area formula from [2722][cycles] give an analytic dependence of length $\ell_e(v_e)$ through $v_e=0$, with $\ell_e'(0)=\kappa_e$, the original signed curvature, and $\ell_e''(0)=w_e$. These constraints are exact, not only first-order. For open edges the signed half-turn $\theta\in(-\pi,\pi)$ is a strictly increasing analytic area coordinate, including at $\theta=0$ and at the semicircles. For an isolated circle the radius is allowed to vary near its original positive value.

To see the joint tests are permitted, take a sufficiently small collar of the pocket separated from the compact other modified edges. Around the other edges use the disjoint tubes and vertex cones of [2722][cycles]: finitely many nonincident portions have positive separation, shared endpoints stay fixed, and their distinct tangent rays permit the modified arcs to retain their prescribed incidences in smaller pairwise disjoint cones. At wall tips the cones stay inside the rectangle by transversality, and full circles are separated from all other interfaces. In particular the selected sweeps do not overlap the pocket operation. The competitors keep the same phases outside these patches and tend to the original in $L^1$. If $x(e_i-e_j)+Bz=0$, choosing $y=tx$ and $v_e=tz_e$ preserves all areas, exactly, for both signs of small $t$. Its total length is a constant plus
\[
                              p(tx)+\sum_e\ell_e(tz_e).
\]
The first derivative must vanish and the second must be nonnegative. Equations (3) and $\ell_e''(0)=w_e$ give (1). If the additional edge and other nonpositive edges form an undirected cycle, orient the circulation around that cycle. It gives $|x|=1$ and $\sum w_e z_e^2\le0$, contradicting (1).

## 2. The parallel area-channel bound

Now let every selected edge separate $i$ and $j$ and orient it with $i$ on the left. For any one edge the test $x=1,z_e=-1$ and all other $z=0$ is admissible as just proved. Its first-order condition gives $\kappa_e=p'(0)=1/r$. Its second-order condition forces $w_e>0$. Thus it is not straight, and is an open minor arc with signed positive half-turn $\theta=\beta_e\in(0,\pi/2)$.

For a chord $c>0$ the general formula of [2722][cycles], simplified for a minor arc, is
\[
 w_e=\frac{4\cos\theta\,\sin^3\theta}
            {c^3(\sin\theta-\theta\cos\theta)}
     =\frac{\kappa_e^3}{2(\tan\theta-\theta)},\qquad
 \kappa_e=\frac{2\sin\theta}{c}.                                         \tag{4}
\]
The empty selected collection satisfies (2) automatically. Otherwise put $C=\sum_e w_e^{-1}>0$. For $x=1$, (1) holds throughout $\sum_e z_e=-1$. By Cauchy–Schwarz the minimum of $\sum_e w_e z_e^2$ on this affine hyperplane is $1/C$ and is attained at $z_e=-w_e^{-1}/C<0$. Thus $1/C\ge2/(\pi r^3)$, which by (4) is the nonstrict version of (2).

For the strictness, assume that equality holds and use exactly this minimizing flux line. At each other edge regard $w_e$ as a function of its own signed area with its chord fixed. With $T=\tan\theta-\theta$,
\[
 \frac{d}{d\theta}\log w_e=3\cot\theta-\frac{\tan^2\theta}{T}<0:
 \qquad
 T=\int_0^{\tan\theta}\frac{u^2}{1+u^2}\,du
   <\frac{\tan^3\theta}{3}.
\]
The derivative of the signed area in $\theta$ is strictly positive, so $\ell_e'''(0)<0$. Now the third derivative on our exact area-preserving line is
\[
                     p'''(0)+\sum_e\ell_e'''(0)z_e^3>0.
\]
The first derivative vanishes by stationarity and the second by the assumed equality. The cubic Taylor term with the displayed strict sign decreases perimeter on the $t<0$ side, a contradiction. This gives (2), independent of numerical bounds on angles. The rational replay only brackets $\beta_*$: monotonicity follows from $(\tan\beta-\beta)'=\tan^2\beta>0$, and the endpoint signs use alternating Taylor enclosures and a Machin bracket for $\pi$.

## Context and limits

The fixed-endpoint area change and the underlying possibility of combining disjoint directions extend the classical variational method in [Wichiramala, Sections 4.3 and 6.1][wich]. The exact finite-rectangle coefficient being composed here is the public [2722][cycles]. No priority claim is made. This note supplies a necessary local stability test for a partition with the stated physical pocket and collar. It does not assert that such a pocket occurs, that arbitrary label fragmentation must disappear, or that a specified network is optimal.

Reproduce the optional exact numerical bound using `sha256sum -c 2881.sha256` and `python3 -IB verify.py > /tmp/2881-replay.txt; diff -u replay.txt /tmp/2881-replay.txt`.

[cycles]: https://github.com/blakestone-x/math/blob/51feff2b709e590ba978bc9e1cb7a2fcee4da418/Square-Partitions/rectangle-fixed-endpoint-label-cycle-stability-2722/theorem.md
[wich]: https://doi.org/10.1515/crll.2004.011
