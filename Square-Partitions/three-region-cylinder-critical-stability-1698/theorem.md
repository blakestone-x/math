# Four competing cylinder partitions and a cubic stability singularity

## 1. Statements

Let $E$ be a measurable partition of the free-wall cylinder $(0,1)\times(\mathbb R/H\mathbb Z)$ into three labeled areas
$$
.5806\le A_i\le.581,\qquad H=A_1+A_2+A_3 .
$$
Write $L=\tfrac12\sum_i P(E_i;C_H)$ and $m$ for the minimum of $L$ at these areas. Use the following **four** comparison families:

* $S$: transverse strips in all cyclic orders and phases, $M_S=3$.
* $C_i$ for $i=1,2,3$: the half-chain of [the unequal-volume comparison, §2](../three-region-cylinder-unequal-phase-1695/theorem.md), with label $i$ occupying the winding region and the other two volumes giving the disk areas. Use both walls, both cyclic orientations and all phases. Its length $M_i$ is the function $\mathcal L$ there with the two disk volumes as arguments in increasing order.

Distances are sums of label symmetric differences. Write $d_F(E)$ for distance to family $F$, $g_F=M_F-m$ for its gap, and $d_{\rm opt}$ for distance to the union of minimizing families. The comparison family $C_i$ is defined even when the winding label is not a largest one. The [classification](../three-region-cylinder-unequal-phase-1695/theorem.md) gives $m=\min_F M_F$ and all minimizers.

**Theorem 1 (uniform full gaps).** For all these data
$$
L-m\ge\min_{F\in\{S,C_1,C_2,C_3\}}\{g_F+10^{-6}d_F(E)^2\}. \tag{1}
$$
The small common constant is not claimed sharp; the coefficient of every gap is one. Put
$$
\mathcal B=\sup_{0<L-m<\infty}\frac{d_{\rm opt}(E)^2}{L-m},\qquad
W=\max_{F:\,g_F>0}\frac{D_F^2}{g_F},
\qquad D_F=\max_{P\in F}d_{\rm opt}(P),
$$
with $W=0$ for an empty maximum. Then
$$
W\le\mathcal B\le W+10^6. \tag{2}
$$
In particular $\mathcal B$ at the four-family tie is finite.

**Theorem 2 (every straight volume perturbation through the tie).** Define
$$
c=\pi/6+\sqrt3/4,\quad g=\pi/6-\sqrt3/4,\quad
H_*=\frac5{3c},\quad p_*=\frac{H_*}{2},\quad a_*=\frac{H_*}{3},
$$
$$
D=8\left[(2/3-cp_*)p_*/3
+p_*^2\int_{1/6}^{1/2}\sqrt{1-v^2}\,dv\right]=1.5094787841\ldots .
$$
Take any nonzero fixed vector $u_1\le u_2\le u_3$ and put
$$
A_i=a_*+\tau u_i,\quad \tau\downarrow0,\quad
U=u_1+u_2+u_3,\quad
s_i=\frac c5(7U-6u_i).
$$
Only sufficiently small positive $\tau$ are considered. In the cases below, “largest chains” means all $C_i$ with $u_i=u_3$.

* If $s_3>0$, only strips minimize and $\mathcal B=D^2/(s_3\tau)+O(1)$.
* If $s_3<0$, only the largest chains minimize and
  $$
  \mathcal B=\frac1\tau\max\left(\left\{\frac{D^2}{-s_3}\right\}
     \cup\left\{\frac{H_*^2}{s_i-s_3}:u_i<u_3\right\}\right)+O(1).
  $$
* If $s_3=0$, necessarily $U>0$. Put $z=\tau U$, $w=(u_2-u_1)/U$ and define
  $$
  \Theta(w)=\frac5{3H_*^2}-\frac{w^2}{4F_*},\qquad
  w_*=\sqrt{\frac{20F_*}{3H_*^2}}=1.9791874204\ldots
  $$
  with $F_*>0$ specified in §5. For $w\ne w_*$,
  $$
  \mathcal B=\frac{D^2}{|\Theta(w)|z^2}+O(z^{-1}).
  $$
  Only strips minimize for $w<w_*$, only the largest chains for $w>w_*$. At the exceptional split $w=w_*$ only the largest chains minimize and
  $$
  \mathcal B=\frac{D^2}{\chi z^3}+O(z^{-2}),\qquad
  \frac{D^2}{\chi}=6.5870559386\ldots , \tag{3}
  $$
  where $\chi>0$ is also given in §5.

Here $0\le w\le5/2$ in the tangent case $s_3=0$, and every value occurs. For example the cubic direction with $U=1$ is $u=(-1/12-w_*/2,-1/12+w_*/2,7/6)$. These statements concern straight paths, not all paths in the volume variables.

Two transverse examples illustrate why all four families matter:

* At equal areas $A_i=H/3$ the result on either side is $\mathcal B=D^2/(c|H-H_*|)+O(1)$ with $D^2/c=2.3818721113\ldots$.
* Transferring $\tau$ from one label to another at **fixed** $H_*$ gives $\mathcal B=H_*^3/(2\tau)+O(1)$. The leading rival is then another winding label, not the strips.

## 2. Why the full-gap estimate holds for all label roles

Use exact-area finite polygonal networks first. If $L-m\ge10^{-4}$, (1) follows from $d_F\le2H<3.5$ for a minimizing family. Otherwise $L<3.0001$. If no face winds, the [flux estimate](../sharp-universal-cylinder-strip-threshold-1677/flux.md) precludes the absence of a span, since $2L\ge3(2+1/5000)$ would follow. The [split-rectangle proof of 1677, §3](../sharp-universal-cylinder-strip-threshold-1677/theorem.md) then gives $L\ge3$ and
$$
d_S(E)\le4\sqrt{6(L-3)+(L-3)^2}+10(L-3)^2/\pi\le11\sqrt{L-3}.
$$
Only that proof's nonwinding crossing branch is used, which does not require the three-label comparison gap to be positive. If a winding face also spans, the two disk labels and the complementary bound in 1677 §2 give $2L\ge(2+\sqrt2)\sqrt{2\pi\cdot.5806}>6.0002$, impossible. Two distinct winding faces are likewise excluded by [1671, §2](../sharp-three-region-cylinder-transition-1671/theorem.md).

Suppose therefore the winding face has label $i$ and there is no span. We apply [the unequal-volume proof, §§3–4](../three-region-cylinder-unequal-phase-1695/theorem.md) with $A\le B$ the actual **two remaining original volumes**, not necessarily the two smallest overall. Here are the checks for this use:

1. The topological reduction and the initial signed tests of [1671](../sharp-three-region-cylinder-transition-1671/theorem.md) depend on the minimum $a=\min A_i$ only. That face keeps its loop through recoloring. Its complementary disk labels have lost at most $\delta$ each. The initial bound (6) of the unequal-volume proof uses $L-(cH+4a/H)<.01$, valid because $H\ge3a$ gives $cH+4a/H>2.9901$. If this excess is negative, the winding branch is already excluded.
2. In the comparison construction of that proof, the scalar box uses only $.57735<A\le.581$, $A\le B\le A+.011$ and $1.732<H<1.78$. The bounds remain strict at $A=.581$ by the rational guards there. In particular all three comparison chains are admissible. The auxiliary $\Phi\le3$ there was used to secure the scalar box, not in the subsequent comparison.
3. The term $P=A'_X-A+\delta+A'_Y-B+\delta$ is nonnegative, and is at most the corresponding sum using $a$ for both assigned volumes. All estimates through (12) there thus apply with these prescribed roles, without permuting the winding label.

We retain that proof's notation: $d$ is the model junction coordinate, $z_j$ the actual two coordinates, $\Delta=t-T_1$ the first outer-arc increment error, $Q$ the total length-minus-test-integral error, $\sigma$ the recoloring length saving, $Z=Q+P+\sigma$. Put $v=L-M_i$. The result is
$$
v\ge .8Z+.4\Delta^2,\qquad
|z_j-d|\le2.2\sqrt Z+.2|\Delta|.
\tag{4}
$$
We have $v<.01$ by $M_i\ge m\ge\min(3,cH+4a/H)>2.9901$. Thus $|\Delta|\le1.59\sqrt v$, $|z_j-d|\le2.8\sqrt v$. We show
$$
d_{C_i}(E)\le577\sqrt v. \tag{5}
$$

## 3. From the signed tests to symmetric difference

Choose lifts of the two disk boundaries and align the first model junction's ordinate with that of the actual one. Each outer-arc endpoint ordinate is then within $|\Delta|$ of its target. Each unit test $V$ on an arclength curve $\gamma$ of length $\ell$ satisfies
$$
\int|\gamma'-V|\,ds\le\sqrt{2\ell Q}.
$$
The right side is at most $1.66\sqrt v$ for an outer arc and $1.79\sqrt v$ for a seam by $\ell\le1.10,1.27$ respectively. The arc fields point upward and the seam fields rightward. Hence overshoot beyond the endpoint range in $y$ on an arc, or in $x$ on a seam, costs at most the respective bound.

On an arc of actual increment $t_i$ map the normalized ordinate $(y-y_{\rm start})/t_i$, clipped to $[0,1]$, to the corresponding fraction of the ideal arc's ordinate interval. This changes $y$ by at most $(1.66+1.59)\sqrt v$. The horizontal error is at most
$$
\left(2.8+2.3\sqrt{5/4}+1.18(1.66)+\frac{.14}{.987}(1.59)\right)\sqrt v
<8\sqrt v.
$$
Indeed, in order these terms bound the junction error, the oscillation of the actual arc's tested graph offset in the endpoint estimate of the unequal-volume proof, the clipping error (slope at most $.76/\sqrt{1-.76^2}<1.18$), and the rescaling of the graph bulge with the same dimensionless angle. The bulge is proportional to the increment with coefficient at most $(1-\cos\theta_i)/(2\sin\theta_i)<.14/.987$.

On a seam ending at $x=z_j$, map $x$ to $x'=d\min(1,x/z_j)$ on the model seam. The interior vertex has $z_j>0$. The horizontal error is at most $(2.8+1.79)\sqrt v<5\sqrt v$. With $M=r-l$ the actual seam pressure difference, let
$$
f_M(x)=\int_0^x\frac{M u}{\sqrt{1-M^2u^2}}\,du .
$$
The oscillation of $y\mp f_M(x)$ is at most $1.79\sqrt v/\sqrt{1-.35^2}<1.92\sqrt v$ by orthogonality to the seam field. Also $|\partial_M f_M|\le1/[2(1-.35^2)^{3/2}]<.61$, $|f'_{M_*}|<.014$ at the model pressure difference, and $|M-M_*|\le2.88|\Delta|$. Comparing at both the endpoint and the running point gives a vertical error at most
$$
\left(1.59+1.92+2(.61)(2.88)(1.59)+.014(2.8+5)\right)\sqrt v<10\sqrt v .
$$
Join the wall intervals linearly between their corresponding endpoints. The entire disk boundary therefore has a continuous pointwise correspondence to its model at distance at most $\rho=12\sqrt v$. The parametrization on the model may backtrack, but each of its four pieces stays on the corresponding simple piece with the correct endpoints; it is homotopic there to the ordinary traversal relative to the endpoints.

For any point farther than $\rho$ from the model boundary the straight-line homotopy preserves winding number. Thus the disk difference lies in its $\rho$-neighborhood, up to null sets. For a rectifiable curve of length $P_0$ this neighborhood has area at most $2P_0\rho+\pi\rho^2$: for a polygonal path sweep a disk along successive segments, paying only a rectangle's area beyond the previous endpoint disk; pass to uniform inscribed approximations with radii tending down to $\rho$. The model disk has perimeter below four (outer arc at most $.91/.86$, seams each below $.61/.99$, wall interval below $.92$). Since $\rho\le1.2$, the tube costs at most $12\rho$. Projection modulo $H$ cannot increase the difference, and the complement costs at most the sum for the two disks. Undoing the repair costs at most $4\sigma^2/\pi$ by [1671, §3](../sharp-three-region-cylinder-transition-1671/theorem.md): here $\sigma\le1.25v<.0125$, so a recoloring with a spanning or winding face's much larger saving is impossible. We get $d_{C_i}\le48\rho+4\sigma^2/\pi\le577\sqrt v$. This proves (5), hence (1) on the finite networks.

The [exact-area periodic bridge](../sharp-universal-cylinder-strip-threshold-1677/theorem.md) and continuity of family distances in measure give (1) for arbitrary partitions. All families at fixed data are compact. For (2), a nonminimizing rival itself yields its ratio as a lower bound. Conversely, choose a family $F$ realizing the right-hand minimum in (1), put $y=d_F(E)$, and apply the triangle inequality. If $g_F>0$, then
$$
\frac{d_{\rm opt}(E)^2}{L-m}
\le\frac{(D_F+y)^2}{g_F+10^{-6}y^2}
\le \frac{D_F^2}{g_F}+10^6
$$
by Cauchy–Schwarz. For a minimizing family the bound $10^6$ follows directly. This gives (2).

## 4. The two distinct distances between model families

At $(a_*,a_*,a_*)$ all four families minimize. At fixed data the wall reflection, cyclic reflection and cyclic translation act transitively on each family, preserving labels. For example any two cyclic orders of three labels agree up to cyclic shift and reversal. Distances between these compact orbits are thus constant on either input orbit after minimization over the other. At the tie they are
$$
\operatorname{dist}(S,C_i)=D,\qquad
\operatorname{dist}(C_i,C_j)=H_*\quad(i\ne j). \tag{6}
$$

To see this put $p=p_*$, $a=a_*=2p/3$. With the winding label on the right, the combined width of the two left cells is the $p$-periodic function
$$
f(y)=2/3-cp+\sqrt{p^2-(y-p/2)^2},\qquad 0\le y\le p.
$$
Each left label occupies one half-period of the **cylinder**, length $p$, and $\int_0^p f=a$. The minimum of $f$ exceeds $1/2$, its maximum is below one and its range is $(1-\sqrt3/2)p$.

In a strip competitor let $J$ have length $a$ and carry the winding label. The wrongly labeled area is at least $2\int_J f$: all the left material within $J$ and all the right material outside $J$ are mismatched, these two amounts being equal by volume. The integral is minimized by centering $J$ at a seam of the left pair, since $f$ increases with distance from the nearest seam. The two remaining strip slots can then be placed entirely within the correct respective half-periods: starting at $a/2=p/3$, the first ends at $p$. Thus the summed symmetric difference is exactly $4\int_J f$. Integrating the two halves of $J$ gives $D$ as stated.

For two different winding labels, the one remaining label is a disk on both sides of the comparison. If their disks are on **opposite walls**, each winding-to-disk overlap has area $p-a=a/2$, independently of phase: a target disk has width above $1/2$ and covers the full opposing winding width on its length-$p$ interval. For the common disk label, the overlap density on the intersection of its two intervals is $f(y)+\widetilde f(y)-1>0$, where $\widetilde f$ is a shifted or reflected copy. Even on the entire first interval its integral is $2a-p=a/2$, attained when the two intervals coincide. The total overlap is then $3a/2$. If the disks are on the **same wall**, the common disk overlap is at most $a$ and each winding-to-disk overlap at most $p$ times the range of $f$. As $2p(1-\sqrt3/2)p<a/2$, this is strictly worse. The resulting minimum summed difference is $2(3a-3a/2)=H_*$, proving (6).

For the perturbed volumes the corresponding pairwise distances equal their values in (6) plus $O(\tau)$. To check uniformity in phase, identify all cylinders with the unit-period one by $y/H$. Their area measures then differ from unit Lebesgue measure by the factor $H$. The [model formulas](../three-region-cylinder-unequal-phase-1695/theorem.md) and the two nonsingular scalar equations there give smooth dependence of each fixed-order shape on the data near equality. In particular each boundary point under linear rescaling of its graph parameter moves by $O(\tau)$; the tube argument above, or direct integration of the graphs, gives $O(\tau)$ change in area. Translation and reflection preserve this bound, hence so does minimization over placements. Equal disk volumes pose no singularity: changing their order reflects the construction and one may work with the signed smooth continuation of $\xi$ near zero. The same distance estimates hold to unions of competing minimizing families, using their relevant pairwise minima.

## 5. The local length expansion

For one chain let $A,B$ be the disk volumes in increasing order, $P=A+B$, $D_0=B-A$, $p=H/2$ and
$$
d=P/H-gp,\qquad
F(H,P)=2\sqrt3\,d^2p+2dp^2+2gp^3-\tfrac43d^3.
$$
In this section $d$ denotes the junction coordinate at **equal** disk volumes $P/2$, not the displaced one. Put
$$
F_*=F(H_*,2a_*),\qquad
F'_*=\left.\frac{d}{dz}F(H_*+z,2a_*-z/6)\right|_{z=0},\qquad
\chi=\frac5{3H_*^2}\left(\frac1{H_*}-\frac{F'_*}{F_*}\right).
$$
We claim, uniformly near the tie,
$$
\mathcal L(H,A,B)
=cH+\frac{2P}{H}-\frac{D_0^2}{4F(H,P)}+O(D_0^4). \tag{7}
$$

Use the chain equations (2)–(5) of [the comparison proof](../three-region-cylinder-unequal-phase-1695/theorem.md). At fixed $H,P$, write $d_\xi$ for the actual junction coordinate, so $d_0=d$. The equations extend analytically through $\xi=0$ by the implicit function theorem; the apparent singularity of $G(\xi)$ is removable by its integral representation. Changing $\xi$ to $-\xi$ swaps the two roles: the spacing shift $x$ and the signed difference $D_0$ are odd, $d_\xi$ even. At zero
$$
x'(0)=\sqrt3 p+p^2/(2d),\qquad
G'(\pi/6)=1/2-2\sqrt3\,g,\qquad J'(0)=1/3 .
$$
Differentiating the signed difference equation gives
$$
D_0'(0)=(2d+4gp)x'(0)+2p^2G'(\pi/6)-4d^2/3
       =F(H,P)/d>0 .
$$
Here $\xi$ is the independent variable. By stationarity of the comparison function $W$ in that proof, the length derivatives in $A,B$ are the two pressures $r_*,l_*$. Therefore at fixed $H,P$,
$$
\partial_{D_0}\mathcal L=(l_*-r_*)/2
  =-\frac{\sin\xi}{2d_\xi}
  =-\frac{D_0}{2F(H,P)}+O(D_0^3).
$$
Integration from the equal-volume value proves (7). Analyticity on a common neighborhood supplies the uniform remainder.

## 6. Directional singularities

For $C_i$ we have $P=H-A_i=2a_*+\tau(U-u_i)$. Thus (7) gives
$$
M_i=3+\tau s_i+O(\tau^2),\qquad
s_i=cU+\frac{2}{H_*}(U-u_i)-\frac{4}{3H_*}U
=\frac c5(7U-6u_i).
$$
Labels with equal $u_i$ have identical chain costs along the whole path. The smallest slope among the chains is $s_3$. For $s_3>0$ only strips minimize near zero; for $s_3<0$ only the largest chains minimize. In this latter case all the strictly smaller-volume winding labels have distance $H_*+O(\tau)$ to the minimizing union, while the strips have distance $D+O(\tau)$. Inserting their first-order gaps in (2) proves the first two cases of Theorem 2.

If $s_3=0$, then $u_3=7U/6$. Since $u_3\ge U/3$ and $u\ne0$, necessarily $U>0$. Put $z=\tau U$. The disk sum and difference for $C_3$ are $2a_*-z/6$ and $wz$. Ordering the labels gives $0\le w\le5/2$, and the directions $(-1/12-w/2,-1/12+w/2,7/6)$ realize that full interval. The first two terms of (7) have the exact identity
$$
c(H_*+z)+\frac{2(2a_*-z/6)}{H_*+z}-3
=\frac{5z^2}{3H_*^2(1+z/H_*)}.
$$
Consequently
$$
M_3-3=
\Theta(w)z^2+
\left(-\frac{5}{3H_*^3}+\frac{w^2F'_*}{4F_*^2}\right)z^3
+O(z^4). \tag{8}
$$
At $w=w_*$ the quadratic term vanishes and the cubic coefficient is $-\chi<0$. To verify the sign, along the specified path $d'(0)=-5/(6H_*)-g/2=-\pi/6$ and $p'(0)=1/2$. Thus at the tie
$$
F'_*=-\frac{\pi}{6}(4\sqrt3 dp+2p^2-4d^2)
+\frac12(2\sqrt3 d^2+4dp+6gp^2).
$$
The [rational enclosures](replay.txt) give $1.7835<F_*<1.7836$, $-.1000<F'_*<-.0999$ and $.3459<\chi<.3460$. In particular $0<w_*<5/2$.

All chains not tied with the largest volume have a strictly positive first-order separation in this last case. Hence the leading rival in (2) is the contest between the strips and largest chains. Its distance is $D+O(z)$, its gap given by the absolute value of (8). This proves both higher-order cases including (3). For the two transverse examples, $u=(1/3,1/3,1/3)$ or its negative gives $s_i=\pm c$; $u=(-1,0,1)$ gives $s_3=-1/p_*$, $s_2=0$, $s_1=1/p_*$. Here $H_*>D$, so the other winding label indeed sets the leading constant. This completes the proof.

See [sources and reproducibility](sources.md), [exact interval checker](check.py) and [replay](replay.txt). These constants are singular limits for the best reciprocal stability constant, not an assertion that $10^{-6}$ is the best uniform local coefficient.
