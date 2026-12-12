# A near-diameter endpoint label forced in the m6/s8 forest

**Proposition.** Suppose eight planar diameter endpoints have a forest of six unit diameter edges and matching number four. Write $\Lambda$ for the largest nonunit endpoint distance. Then
$$
\arccos\Lambda+\arccos\bigl((1+\Lambda)/2\bigr)<\pi/4.
$$
Equivalently,
$$
\Lambda>
\frac{\sqrt2-1+\sqrt{8-4\sqrt2}}{5-2\sqrt2}
=0.8956398903\ldots.
$$
In N17 the matching hypothesis follows from cover number at least four in the bipartite diameter forest. If the largest ambient common length is hidden on the endpoints, then even the second-largest ambient length is above the displayed threshold. This excludes all $m=6,s=8$ configurations failing the threshold, **not every forest in that scope**.

## The two forced switches

The [ordered diameter forest staircase](../diameter-forest-staircase/README.md) has one B-step among five successive steps, since there are two nontrivial components. The matching covers all eight endpoints, so both component orders are even (two and six, or four and four). In this scope degree at most three follows already: a six-vertex tree with degree at least four has at least three leaves at that vertex and so no perfect matching. A four-vertex degree-three tree also has no perfect matching.

The exact word replay retains just BLRLR, BLRRL and LRBLR up to seam shifts and reversal. Its two disjoint switches are the first and second pairs of internal steps after omitting B: respectively LR/LR, LR/RL and LR/LR. For the last word the two switches are in different components. The covered four internal direction gaps are in $(0,\pi/3)$.

Across a switch of two gaps $a,b$, the three unit diameter edges form a three-edge path and the chord between its two remote endpoints is nonunit. Its squared length is
$$
F(a,b)=3-2\cos a-2\cos b+2\cos(a+b).
$$
For example, make the middle direction 1, so the end-to-end chord is, up to sign, $e^{-ia}+e^{ib}-1$ in either switch orientation. For fixed $z=a+b$, this squared length is minimized at $a=b$, because
$$
F(a,b)=1+4\cos^2(z/2)-4\cos(z/2)\cos((a-b)/2).
$$
The minimum is $(2\cos(z/2)-1)^2$, whose base is positive on $z<2\pi/3$. If $\rho$ is the actual remote chord length of the switch, then
$$
a+b\ge 2\arccos((1+\rho)/2)\ge2\arccos((1+\Lambda)/2).
$$
Equality in both bounds requires $a=b$ and $\rho=\Lambda$.

## Two disjoint breaks and the strict endpoint threshold

On the projective circle of unit directions the two component breaks and four internal gaps sum to $\pi$. At either break orient the two disjoint unit edges continuously across that gap, of width $g$. If $p,q$ are the swapped-endpoint lengths in those orientations, the triangle inequality applied to the sum of the two swapped vectors gives
$$
p+q\ge2\cos(g/2).
$$
The swapped lengths are nonunit because they join different diameter components; this includes the wrapped break, at which one edge orientation reverses. Therefore $g\ge2\arccos((p+q)/2)\ge2\arccos\Lambda$. Equality in both bounds would give $p=q=\Lambda$ and equality of the two swapped vectors, hence identical edge midpoints.

Combining the two switch bounds and two break bounds yields the desired inequality weakly. If equality held, all four internal gaps would equal the same $\theta=\arccos((1+\Lambda)/2)\in(0,\pi/3)$, and both break pairs would have identical midpoints. Let $u_i$ denote the oriented unit directions. At an internal L-step the midpoint increment is $-(u_{i+1}-u_i)/2$; at R it is $(u_{i+1}-u_i)/2$.

- For BLRLR or BLRRL, both end midpoints of the five-edge component would equal the midpoint of the isolated unit edge by the two breaks. But putting $q=e^{i\theta}$, its total midpoint increment is an initial unit factor times $(q-1)^2(1+q^2)/2$ for LRLR, or $(q-1)^2(1-q^2)/2$ for LRRL. Neither vanishes for $0<\theta<\pi/3$.
- For LRBLR the two component midpoint increments, in one seam lift, are $(\cos\theta-1)u_{\mathrm{mid},1}$ and $(\cos\theta-1)u_{\mathrm{mid},2}$. Both breaks giving zero displacement would make their sum zero. The two middle directions in an open semicircle cannot be antipodal, contrary to that equation.

Hence equality is impossible. The root formula follows by setting the decreasing left side equal to $\pi/4$ and squaring
$$
\Lambda(1+\Lambda)/2-\sqrt{(1-\Lambda^2)\bigl(1-(1+\Lambda)^2/4\bigr)}=1/\sqrt2.
$$
The equation simplifies to the displayed quadratic, which has a unique positive root.

## Selective and quantitative variants

Retain the actual $\rho_1,\rho_2$ of the two remote switch chords and the paired flank lengths $(p_1,q_1),(p_2,q_2)$ of the two breaks. The proof gives the stronger palette-dependent gate
$$
\sum_{i=1}^2\arccos((1+\rho_i)/2)
+\sum_{i=1}^2\arccos((p_i+q_i)/2)\le\pi/2.
$$
This uses six explicit nonunit endpoint distances. In particular a prescribed nonmaximum label in any one of these slots can be substituted separately in its term.

For four given internal gaps of total $A$, let $V$ be their vector sum of midpoint increments using the signed formulas above and the actual directions. The two break increments sum to $-V$. For a break of width $g$, the parallelogram identity gives the cap $\|\Delta M\|\le\sqrt{\Lambda^2-\cos^2(g/2)}$. As in the [m5/s9 angular lemma](../m5-s9-angular-packing/README.md), the square-root function is concave, including its zero endpoint by continuity. The two break widths sum to $\pi-A$, so
$$
\Lambda^2\ge\cos^2((\pi-A)/4)+\|V\|^2/4.
$$
This is an additional exact coordinate-dependent constraint; no strictness is claimed for this last formula.

## Replay

Run the standalone standard-library Python checker with no arguments. It verifies the three canonical matching words, the two disjoint switch pairs in each, and the polynomial factorizations used in the strict midpoint argument. The trigonometric and geometric proofs above supply the analytic exclusions.
