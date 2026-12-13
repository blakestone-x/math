# Quadratic stability of seven equal areas in a square

Let $Q=(0,1)^2$. For measurable, labeled partitions $P=(P_i)_{i=1}^7$ of $Q$ up to null sets put
$$
 L(P)=\tfrac12\sum_i{\rm Per}(P_i;Q),\qquad
 e(P)=\tfrac12\sum_i\big||P_i|-1/7\big|,\qquad
 d(P,F)=\tfrac12\sum_i|P_i\triangle F_i|.
$$
Thus $L$ counts each interior interface once and ignores the wall. The distance $d$ is the **area whose label changes**, not twice this area. Let $L_7$ be the minimum for $e=0$, and $\mathcal O$ the orbit of the minimizing seven-cell wheel under the eight isometries of the square and all label permutations. Let $D(F)=\min_{P\in\mathcal O}d(F,P)$.

**Theorem (computer-assisted quantitative stability).** Every equal-area partition satisfies
$$
 \boxed{\quad L(F)-L_7\ \ge\ \frac{D(F)^2}{10000}.\quad} \tag{1}
$$
No topology, connectedness or regularity of $F$ is assumed. Equality occurs exactly in $\mathcal O$. The exponent two cannot be decreased. The constants are not claimed optimal.

More generally put $\Phi=L+9e$, $\tau=.00175$, $T=3.2808$. For **all** partitions with $e(F)\le\tau$,
$$
 \Phi(F)-L_7\ \ge\ \min\{T-L_7,\ g(D(F))\},\qquad
 g(s)=
 \begin{cases}
 s^2/20,&0\le s\le .01,\\
 .001s-.000005,&s\ge .01.
 \end{cases} \tag{2}
$$
In particular (1) holds in this tube with $\Phi$ replacing $L$, and the larger constant $1/20$ works if $D(F)\le .01$. Infinite perimeter is harmless.

The proof gives a quantitative response to perturbations too. If $R$ on the equal-area partitions is $\eta$-Lipschitz in $d$, $0\le\eta\le.001$, and $\sup R-\inf R<T-L_7$, every equal-area minimizer $G$ of $L+R$ is a regular wheel, with
$$
 D(G)\le10\eta,\qquad 0\le L(G)-L_7\le10\eta^2. \tag{3}
$$
This does not assert uniqueness after perturbation. In particular we do not assume $R$ invariant under relabeling or square symmetries.

## 1. Background and precise inputs

The minimizing layout was a numerical candidate of [Cox and Flikkema (2010), Figure 1 and Table 1](https://pure.aber.ac.uk/ws/portalfiles/portal/149345/cox_flikkema_v17i1r45.pdf). For background on the selection principle see [Cicalese and Leonardi](https://arxiv.org/abs/1007.3899), and for quantitative results in other cluster geometries see [Cicalese, Leonardi and Maggi on planar double bubbles](https://arxiv.org/abs/1211.3698) and [Caroccia and Maggi on the honeycomb theorem](https://arxiv.org/abs/1410.6128). Here a distance penalty selects a regular network. We control the moving junctions by a quantitative estimate for a system of **approximate** wheel equations. Isolation of an exact stationary point by itself would not give (1).

Our square inputs are the following three results at [revision a7744a99](https://github.com/blakestone-x/math/tree/a7744a99d2204683b931ba74971276840d320b65/Square-Partitions). The manifest digests below are SHA-256.

* [2406](../seven-equal-area-square-bounds-and-connected-topology-2406/theorem.md): the relative isoperimetric estimate for unions and the generic finite approximation in §5. Digest **ff6c41c60c734fc090d3d0dec4e355c6dcc22fe4041d18c68b4d755f8b567757**.
* [2418](../seven-equal-area-square-minimizer-topology-2418/theorem.md): the **finite-network gate** of §1, the approximation consequence of §2 and the numerical cut bound of §3. Digest **96bb2af0ac92f305532b5fb06c6af34b70c9c8dee64759a017740b8115733eb9**. This includes the corrected large-satellite gate.
* [2425](../seven-equal-area-square-exact-wheel-2425/theorem.md) together with its two predecessors: all minimizers form $\mathcal O$,
$$
 3.280726464272935999978909165<L_7<3.280726464272935999978909166,
$$
and the normalized root lies within $10^{-31}$ in each variable of its specified rational center. We also use its [coverage](../seven-equal-area-square-exact-wheel-2425/coverage.md) §§1–5 for notation, direct edge bounds, electrical comparison, Taylor inequalities, rational dual checks and whole-class index symmetries, and its interval differentiation rules. Digest **2dca46329f02805ebcbfca7f0771062f2081838ed5f5cc2f857ad2dbbdaad2c1**; see [the exact dependency manifest](2425.sha256). We do **not** apply its exact-stationarity box to a nonstationary wheel.

The gate says: for a finite network with $e\le E=.002$ and $\Phi<T$, choose a largest face of each label as core. If $z$ is the total area of all the other faces, then $e+z<\gamma=1/700$. One can absorb those faces, changing labels on area at most $z$, leaving a hexagonal wheel with double tips on opposite sides, saving length at least $\sqrt{\pi z}/4$. The new mass error is at most $e+z$. By finite approximation any partition with $e\le\tau$ and $\Phi<T$ has $e\le\gamma<\tau$; only convergence of the areas is needed.

## 2. Selection with an arbitrary Lipschitz perturbation

Let $R$ now be defined on the entire tube $e\le\tau$ and $\eta$-Lipschitz in $d$, $0\le\eta\le .001$. Minimize $\Phi+R$ over this tube. Minimizers exist by compactness in $BV$, lower semicontinuity and continuity of the remaining terms: $R$ is bounded since the diameter is at most one. Consider **any** such minimizer $G$ with $\Phi(G)<T$. We claim it is an exact-area wheel and
$$
 D(G)\le10\eta. \tag{4}
$$
Only the unperturbed value $\Phi(G)$ is required to be below $T$.

First $e(G)\le\gamma<\tau$. Changing labels on area $v$ changes $9e+R$ by at most $(9+\eta)v$, for competitors in the tube. For clarity, repeat the reflection step of 2418 with this changed constant. Reflect all labels evenly into the other eight square tiles of $A=(-1,2)^2$. Use the seventh label as the exterior chamber, continuing it outside $A$. The resulting planar cluster has finite perimeter, and matching traces give zero perimeter along the internal mirror lines. Choose $r_0$ with $\pi r_0^2<\tau-\gamma$. A competitor differing compactly inside a ball $B\Subset A$ of radius below $r_0$ restricts on each tile, after transport, to an admissible competitor on $Q$. Indeed its changed area there is below $\tau-\gamma$. Sum the separate comparisons, keep the competitor's nonnegative mirror charges and cancel outside the change. The relative cluster perimeter in $B$ is at most the competitor's plus $(9+\eta)/2$ times the sum of all seven symmetric-difference areas, including the exterior. This works even if $R$ is nonlocal: each comparison is to the original $G$ on one square.

By [Cicalese, Leonardi and Maggi, (1.12), (1.15), Definition 5.1 and Theorem 5.2](https://arxiv.org/pdf/1409.6652), the reflected representative has locally finite $C^{1,1}$ arcs meeting only at triple points with three $120^\circ$ sectors. A triple on a mirror would exchange two distinct labels under reflection. At a regular mirror point the invariant tangent must be perpendicular to the mirror since a tangent along it would exchange labels. At a square corner perpendicularity to both mirrors is impossible. Local finiteness, compactness of the closed square and transversality give a finite network on restriction, with only distinct open-wall tips. In particular regularity was proved for $G$, not assumed for the original competitor.

To avoid any smoothness convention in the finite gate, approximate these arcs by inscribed polygonal arcs, retaining the endpoints and all incidences. This is possible because near each junction the outgoing arcs lie in disjoint narrow cones, near a tip the arc is transverse to the wall, and away from these neighborhoods each arc is locally a regular graph with consistently oriented projection. A finite cover and positive separation of nonlocal parameter pairs exclude new intersections for fine subdivisions. Closed loops are handled in cyclic charts. The polygonal networks $G_n$ have the same faces and labels, converging in area and length: the chords converge uniformly, the lengths converge by regularity, and face membership off the original network is eventually unchanged by the small embedded deformation (equivalently, by winding numbers of the boundary walks). Thus $d(G_n,G)\to0$. The gate applies eventually. The satellite areas $z_n$ converge to $z$ since sums and finite maxima are continuous, with $e(G)+z\le\gamma$.

If $z>0$, let $G_n'$ be the repaired polygonal networks. They are in the tube. Then
$$
 \limsup_n[(\Phi+R)(G_n')-(\Phi+R)(G)]
 \le (9+\eta)z-\sqrt{\pi z}/4<0,
$$
since $d(G_n',G_n)\le z_n$ and $16(9+.001)^2\gamma<\pi$. This contradicts minimality. If $z=0$, there is just one positive-area face per label, since every face is open. The polygonal networks also have one face per label and hence already have the required wheel incidence by the gate. So does $G$.

## 3. A common pressure list without differentiability of the perturbation

Orient each edge, and let $v_j$ be the normal speed along edge $j$ under a smooth vector field compactly supported in $Q$, with the normal pointing **out of the chamber on its left**. Write $b_i$ for the derivative of chamber area and $\ell$ for the derivative of length. If $\kappa_j$ is the signed turning curvature of the oriented edge, then
$$
 \ell=\sum_j\int_j\kappa_jv_j,\qquad
 \sum_i p_i b_i=\sum_j\int_j(p_{\rm left}-p_{\rm right})v_j .
$$
For length, integration by parts along $C^{1,1}$ arcs gives the stated sign, and the endpoint terms cancel by the triple angles. For the flow $G_s$ we need only
$$
 d(G_s,G)\le |s|\sum_j\int_j|v_j|+o(|s|).
$$
Indeed changed points must be swept by the moving boundaries, up to null sets. The area formula on each swept arc bounds that area by the integral of the absolute Jacobian, whose value at time zero is the absolute normal speed in arc-length coordinates. Endpoints sweep zero area.

Let $Z$ be the set of labels of exact mass, and let $\sigma_i=\operatorname{sign}(|G_i|-1/7)$ for $i\notin Z$. The tube constraint is strict. Both signs of the flow and the Lipschitz bound on $R$ give
$$
 \left|\ell+\frac92\sum_{i\notin Z}\sigma_i b_i\right|
 \le \frac92\sum_{i\in Z}|b_i|+\eta\sum_j\int_j|v_j| . \tag{5}
$$
This uses neither a derivative of $R$ nor an assumption on how another partition intersects an edge.

The linear functional inside the absolute value factors through the image of the field in $\mathbb R^Z\oplus L^1(\bigsqcup_j j)$ given by $((b_i)_{i\in Z},(v_j)_j)$: it vanishes on the kernel by (5). Extend by Hahn–Banach with the bound on the right (for $\eta=0$ discard the speed factor). Duality gives simultaneously
$$
 \ell=\sum_i p_i b_i+\sum_j\int_j\psi_jv_j,\qquad
 p_i=-\tfrac92\sigma_i\ (i\notin Z),\qquad
 |p_i|\le\tfrac92\ (i\in Z),\qquad |\psi_j|\le\eta\quad\text{a.e.}
$$
Testing inside a single open edge shows
$$
 |\kappa_j-(p_{\rm left}-p_{\rm right})|\le\eta\quad\text{a.e.} \tag{6}
$$
For example, the vector measure on a compact subarc with density $(\kappa_j-p_{\rm left}+p_{\rm right}-\psi_j)$ times the normal vanishes against smooth fields there. The normal is a unit vector. Exhaust the open edge by such tests. The same pressures work across the whole network. If $e(G)>0$, both an excess and a deficit label occur, so the pressure span equals nine.

### The cut argument with curvature errors

The signed integrated curvatures of the positively oriented chamber boundaries are fixed by Jordan turning. Excluding the corner and junction turns, the center has load zero, the two caps have load $\pi/3$ each, and the four corner chambers have load $-\pi/6$ each, exactly as in 2418. For a set of chambers, the internal contributions cancel even for nonconstant curvature. Order pressures decreasingly. With $P_k$ the relative perimeter of the first $k$ chambers' union and $\Delta_k$ the drop to the next pressure, the sum of their loads is at least
$$
 (\Delta_k-\eta)P_k .
$$
Indeed (6) is used **only on the cut**. In particular the load error costs at most $\eta$ times that relative perimeter.

Set $r_1=\sqrt{\pi(1/7-E)}$, $r_2=\sqrt{\pi(2/7-E)}$. If a highest-pressure chamber chosen first is a cap, $P_1\ge\sqrt2\,r_1$ by reflecting it in its sole wall. Otherwise its nonpositive load gives $\Delta_1\le\eta$, which is stronger than needed. The other cuts have lower bounds $r_2,1,1,r_2,r_1$ in order by the square relative isoperimetric estimate, since the mass deviation for every subset is at most $E$. Bound the load sums by the sums of the respective numbers of largest loads, independently of their pressure order. The pressure span is thus at most
$$
 6\eta+\frac{\pi/3}{\sqrt2\,r_1}
 +\frac{2\pi/3}{r_2}+\frac{2\pi}3+\frac\pi2
 +\frac{\pi/3}{r_2}+\frac{\pi/6}{r_1}
 <6\eta+8.894<9
$$
by the scalar bound of 2418. This contradiction proves $e(G)=0$.

We now have an embedded wheel with all areas exact, $L(G)<T$, the specified angles, and (6). By the [quantitative wheel lemma](sensitivity.md), $D(G)\le10\eta$. This finishes (4). The lemma covers all such wheels, not just a family converging in a prescribed parametrization.

## 4. From selected networks to all competitors

Fix $F$ with $e(F)\le\tau$ and $\Phi(F)<T$. Let
$$
 V(t)=\min_{e(P)\le\tau}\big(\Phi(P)+t\,d(P,F)\big),\qquad 0\le t\le .001 .
$$
At every minimizer $P_t$ we have $\Phi(P_t)\le V(t)\le\Phi(F)<T$ by comparison with $F$. Therefore (4) gives $e(P_t)=0$ and $D(P_t)\le10t$. At $t=0$ this also proves $V(0)=L_7$. No choices of symmetry, labeling or minimizer are required to vary continuously with $t$.

For $t,t+h$ in the interval, $h>0$, compare at the minimizer for the **larger** slope:
$$
 V(t+h)-V(t)\ge h\,d(P_{t+h},F)
 \ge h\big[D(F)-10(t+h)\big].
$$
The second inequality is the triangle inequality with a nearest orbit member to $P_{t+h}$, keeping the labels fixed for the first distance. Right Riemann sums give
$$
 \Phi(F)-L_7\ge V(s)-V(0)\ge sD(F)-5s^2,\qquad 0\le s\le.001 .
$$
Use $s=\min\{D(F)/10,.001\}$. This proves the $g$ estimate when $\Phi(F)<T$. Otherwise the bound $T-L_7$ holds outright, giving (2).

For every $F$ the average area of agreement with a fixed minimizer under uniformly permuting its seven labels is $1/7$. Thus $D(F)\le6/7$. For $.01\le D\le6/7$,
$$
 .001D-.000005\ge .0005D>.0001D^2.
$$
The far comparison uses the precise upper endpoint, not the rounded perimeter:
$$
 3.2808-3.280726464272935999978909166
 > \frac1{10000}\left(\frac67\right)^2.
$$
For $D\le .01$, $g(D)\le .000005<T-L_7$. This proves all claimed inequalities and makes (1) strict for $D>0$. Since the orbit is finite, $D=0$ means equality up to null sets with an orbit member.

## 5. Sharp power and Lipschitz response

Take an optimizer $P_*$ and an interior regular point of one arc. In a disk meeting no other arc choose a smooth compactly supported divergence-free field with nonzero normal component there, for example a constant vector near the point extended by cutting off its linear stream function and taking the rotated gradient. The flow preserves area, so $P_s$ has all areas exact. Its length is twice differentiable in $s$ by integrating the deformed arc-length densities, and minimality gives $L(P_s)-L_7=O(s^2)$. Choose a nonnegative smooth test function supported near the point where the speed has one strict sign, positive at the point. Its integral over an adjacent chamber has nonzero first derivative by boundary flux, so $d(P_s,P_*)\ge c|s|$ for small $s$ and some $c>0$. The finite orbit, after removing duplicates, has positive separation from its other members, and $d(P_s,P_*)\to0$. Thus $D(P_s)=d(P_s,P_*)$ for small $s$. A uniform positive bound with exponent less than two is impossible even locally.

Finally for (3), extend the given $R$ to the tube by the infimum of $R(F)+\eta d(P,F)$ over exact-area $F$, clipped to $[\inf R,\sup R]$. This preserves the values, Lipschitz bound and oscillation. Every minimizer $G$ of the extended penalized problem has $\Phi(G)\le L_7+\sup R-\inf R<T$. Hence (4) holds; in particular all these minimizers have exact masses, so the minima coincide and every minimizer of the original problem is among them. For a closest $P_*\in\mathcal O$, comparison gives $L(G)-L_7\le R(P_*)-R(G)\le\eta D(G)$. This proves (3).

## Reproduction

This proof uses the three pinned results in §1 as theorems. The **new** check needs their last packet, 2425, as an unchanged sibling directory. In Bash, from this directory with Python 3 and assertions enabled:

~~~
set -e -o pipefail
python3 -B verify.py | diff -u verify.txt -
~~~

The [checker](verify.py) verifies the 2425 file hashes before importing the code. It runs the exact initial box calculation, seven updated rational dual rounds from [row indices](supports.json), interval sensitivity bounds and the scalar margins. See the [proof of the numerical step](sensitivity.md) and [expected replay](verify.txt). No optimization library is needed. For a full replay of the earlier results follow each packet's own reproduction instructions in the order 2406, 2418, 2425.
