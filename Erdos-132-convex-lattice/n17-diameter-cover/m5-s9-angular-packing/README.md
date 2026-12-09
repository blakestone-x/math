# Angular packing for the m5/s9 diameter forest

**Lemma.** Let nine diameter endpoints form a two-edge path and three isolated unit edges, with the normalization and fork-first order from the [cross-palette floor proof](../forest-m5-s9-cross-palette-floor/README.md). Write $\ell=d(A_0,A_1)\in(0,1)$ for the two-leaf fork chord, and write $\Lambda$ for the largest nonunit distance observed anywhere among these nine endpoints. Then
$$
\arcsin(\ell/2)+4\arccos\Lambda<\pi/2,
\qquad
\Lambda^2>\frac{2+\sqrt{2+\ell}}{4}+\frac{\ell^2}{64}.
$$
In particular $\Lambda>\cos(\pi/8)$. No N17 palette ratios or frequency assumptions are needed for the inequality.

There is also a more selective inequality for the four flank pairs
$$
\begin{aligned}
(p_1,q_1)&=(d(A_1,B_1),d(A_2,B_0)),\\
(p_2,q_2)&=(d(A_2,B_2),d(A_3,B_1)),\\
(p_3,q_3)&=(d(A_3,B_3),d(A_4,B_2)),\\
(p_4,q_4)&=(d(A_4,A_0),d(B_3,B_0)).
\end{aligned}
$$
It is
$$
\arcsin(\ell/2)+\sum_{i=1}^4\arccos((p_i+q_i)/2)\le\pi/2.
$$
These constraints impose a lower bound on the near-diameter labels actually observed on the endpoint set, rather than only on the ambient second-longest distance.

## Proof

Use the projective circle of unoriented diameter directions. Its five extrema appear in the staircase order $A_0B_0$, $A_1B_0$, $A_2B_1$, $A_3B_2$, $A_4B_3$ from the fork-first seam. The fork's nonwrapped angular gap is $2\arcsin(\ell/2)$, since the two leaves lie on the unit circle about $B_0$. The other four gaps $g_i>0$ join disjoint consecutive diameter edges, including the wrapped gap from $A_4B_3$ back to $A_0B_0$. The five gaps sum to $\pi$.

For one of the disjoint gaps, orient its two unit edges into a continuous lift over that gap, writing its endpoints as $a,b$ and $c,d$ with unit vectors $b-a$ and $d-c$. For the wrapped gap this reverses the first fork arm, which explains the same-chain pair $(p_4,q_4)$. The two swapped vectors $d-a$ and $b-c$ have lengths $p_i,q_i$ and sum $(b-a)+(d-c)$. Thus
$$
p_i+q_i\ge\left|(b-a)+(d-c)\right|=2\cos(g_i/2).
$$
Taking inverse cosines and summing proves the selective inequality.

Every swapped pair is nonunit because the diameter edges have disjoint endpoints and lie in distinct nontrivial components. If equality held in the uniform bound $\arcsin(\ell/2)+4\arccos\Lambda\le\pi/2$, all four gap bounds would be equalities. In each pair both lengths would equal $\Lambda$, and triangle equality would make the two swapped vectors equal. Their difference is twice the difference of the unit-edge midpoints. Thus all five unit edges would have one midpoint because the four disjoint gaps form a path joining the two fork arms through all isolated edges. The arms have the same endpoint and are distinct, so they cannot share a midpoint. The bound is strict.

Put $x=\arccos\Lambda$. The strict bound implies $0<4x<\pi/2$ and
$$
8\Lambda^4-8\Lambda^2+1=\cos(4x)>\ell/2.
$$
Taking the larger quadratic branch gives the uncorrected threshold $\Lambda^2>(2+\sqrt{2+\ell})/4$. Midpoint displacement yields the stated quantitative improvement.

Write $M_i$ for the midpoints along the disjoint-gap path, beginning and ending at the two fork arms. For a gap $g$, the two swapped vectors are $W+\Delta M$ and $W-\Delta M$ where $|W|=\cos(g/2)$. By the parallelogram identity and their common upper cap,
$
|\Delta M|^2\le \Lambda^2-\cos^2(g/2).
$
The midpoint path connects two points at distance $\ell/2$, whence
$
\ell/2\le \sum_i f(g_i)\le4f\big((\pi-2\arcsin(\ell/2))/4\big),
\qquad f(g)=\sqrt{\Lambda^2-\cos^2(g/2)}.
$
The second inequality is Jensen on the nonnegative domain of $f$. The function is strictly concave on its positive part: with $z=\cos g$, the second-derivative numerator has the sign of
$
-z^2+(4\Lambda^2-2)z-1<0.
$
Concavity extends continuously to its zero endpoint. Equality would require all four gaps equal, all midpoint steps attaining their common positive bound, and all midpoint steps collinear by triangle equality. Attaining the bound forces both swapped lengths to equal $\Lambda$, so their equal norms make $\Delta M$ perpendicular to $W$ and parallel to the corresponding unit-vector difference. The four equal-gap differences have strictly different successive directions, contradicting collinearity. Thus
$
\Lambda^2>\cos^2\big((\pi-2\arcsin(\ell/2))/8\big)+\ell^2/64
=\frac{2+\sqrt{2+\ell}}4+\frac{\ell^2}{64}.
$
The last identity is the half-angle formula.

## Useful exact admissibility filters

- In squared variables $K=\ell^2$, $L=\Lambda^2$, put $X=4L-2-K/16$. The sharpened threshold is equivalent to the polynomial pair $X>0$, $X^2-2>0$, together with $(X^2-2)^2>K$.
- Even without inverse cosines the stronger flank data imply the necessary algebraic inequality $\ell/2+\sum_i\sqrt{2-p_i-q_i}<11/7$. This uses $\arcsin(\ell/2)\ge\ell/2$, $1-\cos t\le t^2/2$, and $\pi<22/7$.
- If $\Lambda'$ is the second-largest observed nonunit endpoint length, and any of the eight flank slots is not $\Lambda$, the selective inequality implies $\arcsin(\ell/2)+3\arccos\Lambda+\arccos((\Lambda+\Lambda')/2)\le\pi/2$. Thus a palette violating this last bound forces all eight flank slots to take the largest observed label. This is a necessary rank filter, not an assertion that its saturated case is impossible.
