# Embedded stationary examples for two residual ten-square incidences

**Theorem 2887.** In the unit square there is an embedded regular stationary partition into ten labeled Jordan chambers of area $1/10$ for each of the marked incidences 14427 and 14428 below. Each is the only such stationary drawing with its 19-vector of interior arc lengths in the respective explicit closed radius-$10^{-6}$ cube centered at the rational vector in §1. The square coordinates and wall marks are fixed. The exact perimeter ranges, counting each interior interface once with no wall length, are
\[
\begin{array}{c|cc}
 &\text{strict lower}&\text{strict upper}\\ \hline
14427&4.272435683224&4.272435683225\\
14428&4.247639379689&4.247639379690 .
\end{array}
\]
Both are strictly longer than the certified stationary Cox drawing in [2544][cox], whose length is below $4.229706$ in the same convention. Thus neither of these **particular** drawings is a global minimum. There is no exclusion of other roots of either marked type outside its cube, no proof of instability within its type, and no optimality claim for the Cox drawing.

## 1. Marked data and rational centers

The marks are those of [2856][marks]: wall labels $0,\ldots,7$ run counterclockwise, with tip $W_i$ between $i$ and $i+1\bmod8$, on sides $(B,R,R,T,T,L,L,B)$ in order. Corner owners $1,3,5,7$ are respectively bottom-right, top-right, top-left and bottom-left. Labels 8 and 9 are wall-free. Here are the ascending label pairs, in length-vector order, and the cyclic triples, in vertex order.
\[
\begin{array}{c|l|l}
14427&01,02,06,07,08,09,12,23,29,34,39,45,48,49,56,58,67,68,89
&012,\ 029,\ 067,\ 086,\ 098,\ 239,\ 349,\ 458,\ 489,\ 568\\
14428&01,06,07,08,09,12,19,23,29,34,39,45,48,49,56,58,67,68,89
&019,\ 067,\ 086,\ 098,\ 129,\ 239,\ 349,\ 458,\ 489,\ 568 .
\end{array}
\]
The following are terminating decimals, interpreted exactly as rationals:
```
14427:
0.284364607963049909 0.075019018940982701 0.075019018940982701
0.284364607963049798 0.157386426947540931 0.157386426947541069
0.318528598782455263 0.176165628874004526 0.347887717878407776
0.218380149181117256 0.201936135228628161 0.218380149181117339
0.204697135815909398 0.204697135815909287 0.176165628874004054
0.201936135228628216 0.318528598782455263 0.347887717878408165
0.303704844000526941

14428:
0.246159702235551392 0.079037610112628429 0.295879407658071525
0.145226333063974145 0.202862843545012717 0.256896286207618729
0.129372331153864345 0.233718476449521706 0.344793564824960763
0.266153354347508309 0.125203885355438721 0.214365057482364119
0.235397716704336984 0.151439907440758775 0.194338224689220795
0.188558116100445067 0.297706954844080829 0.336724469863074971
0.303805137610652309
```
These numbers are starting points, not assumed solutions. The proof uses only the following direct residual in the 19 lengths, not a selection of branches from a previous nonlinear chart.

## 2. The residual and its exact relation to the geometry

Let $B$ have one column $e_i-e_j$ for the pair $i<j$, orienting the arc with $i$ on the left and $j$ on the right. Given a positive length vector $\ell$, solve for the pressure $p$ with gauge $p_0=0$ by
\[
 B\,\operatorname{diag}(\ell)\,B^\top p=(\pi/6)b,\qquad
 \tau=\operatorname{diag}(\ell)\,B^\top p .
\]
Every face's smooth turning, with its label on the left, is the sum of its entries of $B\tau$. The defect $b_i$ is $12-2d_i$ for a wall-free label of degree $d_i$; for a wall label it is $8-2d_i$, less an additional 3 when that label owns a corner. Indeed the straight walls have zero curvature and the face exterior turns are $\pi/3$ at each triple, $\pi/2$ at the two tips, and $\pi/2$ at a square corner when present. The two defect lists are respectively $(-4,1,0,-1,0,-1,0,1,2,2)$ and $(-2,-1,2,-1,0,-1,0,1,2,0)$, each summing to zero. The reduced dual graph Laplace matrix is positive definite: its quadratic form is $\sum_{i<j}\ell_{ij}(p_i-p_j)^2$, which is strictly positive on nonzero vectors with $p_0=0$ because the listed dual graph is connected. Thus the reduced pressure solve gives the full displayed equations, including the dropped row.

For each edge $ij$, the start is the triple with cyclic adjacency $j$ then $i$, or the wall tip with that ordered occurrence; the end is the opposite occurrence. Set the outgoing direction at $W_0$ to $\pi/2$ into the square. At each triple, the bearings of outgoing arcs increase by $2\pi/3$ as their left labels follow the listed cyclic order. Traversing an arc adds its signed turn to its tangent, then adds $\pi$ to obtain the reverse outgoing tangent at its end. These rules propagate bearings along the saved 17-edge internal spanning tree. The two additional internal edges and the wall tips impose no new angular constraints: the checker proves this exactly, not by angle comparison at the approximate drawings. Each omitted-edge bearing difference and each propagated tip bearing minus the stated inward bearing has form $k\pi/6+\sum q_e\tau_e$ with integer coefficients. The checker reconstructs integer label potentials $u$ such that $q=B^\top u$ by following the dual adjacency edges, verifies all edges, and verifies $k+u\cdot b$ is a multiple of 12. Hence the angles agree modulo $2\pi$ for every positive length vector, using precisely the pressure equations above. The eight inward bearings in wall-tip order are $(\pi/2,\pi,\pi,3\pi/2,3\pi/2,0,0,\pi/2)$.

For an oriented arc of start angle $\alpha$ and signed turn $\tau$, use displacement
\[
            \ell\,\operatorname{sinc}(\tau/2)\,
                    (\cos(\alpha+\tau/2),\sin(\alpha+\tau/2)).
\]
Propagate points along the same spanning tree, initially putting $W_0$ at the origin and then translating horizontally to make the $x$ coordinate of $W_6$ zero. This fixes the actual coordinate gauges $y(W_0)=x(W_6)=0$. The first four residuals are the two coordinate mismatches of each of the two omitted internal edges. The next six require the proper normal coordinate at the other six wall tips. No tangent is inferred from just a chord at these steps; the above bearings define the actual arcs.

For the remaining nine residuals use label areas $0,\ldots,8$, each minus $1/10$ and multiplied by 5. For an arc $X$ to $Y$, its oriented Green contribution is
\[
       \frac{\det(X,Y)}{2}
       +\frac{\ell^2(\tau-\sin\tau)}{2\tau^2},
\]
with the continuous value zero for the second term at $\tau=0$. This follows from the signed circular segment against the chord; reversal negates both terms. Compute it off the zero set at the tree positions (if a discarded-edge displacement does not close, the area expression is simply the specified analytic residual there). The wall contribution is the oriented straight wall segment, or the two segments through the known corner for a corner owner. The area of label 9 is redundant once the arcs are embedded and the other areas fixed, because the ten faces then partition the square.

Every actual stationary drawing with the given marking and lengths in the cube must yield this same pressure, these bearings modulo $2\pi$, and these tree positions, hence a zero of the residual. Conversely, a zero in the cube reconstructs all straight/circular arcs, and the next section certifies that it is embedded. The signs of $B^\top p$ give the prescribed curvature jumps. The $120^\circ$ angles balance the three endpoint tangents, and wall tips are perpendicular; the first variation of length therefore equals the pressure pairing with the first variation of label areas (wall terms vanish for wall-tangent motion). In particular the zero gives stationarity for area-preserving variations.

## 3. Rational interval test and embedding

The exact data file supplies the integer chart matrices (including the directed graph, tree, cycle checks, pressure gauge and angles) and a rational 19-by-19 preconditioner $C$ for each length cube. The code reconstructs the chart from the marks and checks the saved rows. The preconditioner has integer numerator entries with denominator $10^{12}$; no assumed invertibility, approximation quality or trust in its method of selection is needed. Everything is directly certified by the product test.

The verifier encloses arithmetic on an outward grid of denominator $10^{72}$, including Gaussian elimination with strictly positive interval pivots for the pressure solve. It bounds $\pi$ by the alternating Machin sums. It reduces sine and cosine arguments by a fixed multiple of $\pi/2$ on each evaluated interval (the resulting entire interval is tested inside $[-1,1]$), and evaluates the elementary rational Taylor polynomials with an outward remainder. For $\operatorname{sinc}$ and $(\tau-\sin\tau)/\tau^2$ it uses their Taylor series, continuous at zero; it also encloses their first derivatives by the differentiated series and the explicit tail bounds. Standard first-order interval differentiation of these operations encloses every Jacobian entry on the entire cube. The checker verifies the following upper bounds for the infinity norm and center correction:
\[
\begin{array}{c|cc}
&\|I-C\,DF\|_\infty&\|C F(\ell_0)\|_\infty\\ \hline
14427 & .265426415 & 1142/10^{18}\\
14428 & .154137138 & 453/10^{18}.
\end{array}
\]
In either case the correction plus the displayed contraction factor times $10^{-6}$ is strictly smaller than $10^{-6}$. Thus $\ell\mapsto\ell-CF(\ell)$ maps its closed cube strictly inside itself and is a contraction there. $C$ is nonsingular because $C\,DF$ is an invertible square matrix by the first bound. Its unique fixed point in the cube is therefore the unique zero there. Moreover its distance from $\ell_0$ is bounded by the center correction divided by one minus the contraction factor. Summing the 19 enclosed lengths with that tighter bound gives the strict numerical ranges in the theorem. No floating point operations or optimizer enter this proof.

The geometry checks use the **entire** radius-$10^{-6}$ cube and then the exact closure at its zero. The checker verifies positive lengths, $\lvert\tau_e\rvert<1$, all interior vertices strictly inside the square, exact wall normals at a zero and strictly ordered wall tips. For each edge it bounds its image on each of 24 equally spaced closed parameter intervals, using the same arc formula with $\tau$ replaced by $t\tau$ and $\ell$ by $t\ell$. For interior edges every such box is strictly in the square. For each edge with a wall endpoint these boxes prove the three other wall inequalities. The missing inequality, strict away from the tip, follows because the traversal from that tip begins along the inward normal and the tangent stays within one radian of that normal all the way. All nonincident pairs of edges have disjoint boxes on every pair of parameter intervals, for 141 pairs in each graph. At a common interior triple the partial arc chord stays in the cone about its outgoing bearing of half-width $\lvert\tau_e\rvert/2<1/2$; this follows immediately from the positive sinc factor for every partial displacement. The three such cones are disjoint except at their vertex because the bearings are $2\pi/3$ apart. Thus incident arcs cannot cross or overlap either. Each individual arc is simple from its signed turn range, and no two edges share a wall tip.

The augmented embedded square-wall graph has 22 vertices (ten triples, eight tips and four corners) and 31 edges (19 real and 12 wall), is connected, and has ten bounded faces by Euler's formula. At a triple the given cyclic order ensures the oriented boundary of each left label continues on the next corresponding edge; wall-tip sides are likewise fixed by the wall order. The checker independently verifies that every labeled boundary walk is one directed cycle in this augmented graph. Since there are precisely ten such bounded faces and the marked boundary cycles exhaust their oriented boundaries, they are the ten desired Jordan chambers. The assigned areas are therefore actual areas, not signed areas of an unembedded algebraic drawing.

## Replay and scope

Run `sha256sum -c 2887.sha256` and `python3 -IB verify.py | diff -u replay.txt -` in the packet directory. The only mathematical source inputs are the public marked incidences [2856][marks] and the exact feasible-length comparison [2544][cox]; no earlier length-cube or stationary proof is a dependency of our residual or root test. This certifies two exact local stationary drawings and verifies both are too long to win. It leaves global root exclusion for each marked incidence and the unrestricted square problem open.

[marks]: https://github.com/blakestone-x/math/blob/6475d26513c6ede58ed39b13e57262836fcc12fa/Square-Partitions/ten-square-two-residual-incidences-finite-branch-2856/theorem.md
[cox]: https://github.com/blakestone-x/math/blob/f6fe5f51a93f36440f939bb8e3c7853792a5ead6/Square-Partitions/ten-square-stationary-circular-competitor-2544/README.md
