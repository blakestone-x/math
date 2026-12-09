# Six turn deficits on a seven-diameter trunk: necessary profiles and no repeated maximum

Let seven distinct planar points in diameter-cycle order have unit diameter and at most eight distances. In the usual star orientation the signed direction changes are $\pi-a_i$, where $0<a_i<\pi/3$ and $\sum a_i=\pi$. These are the usual odd diameter-trunk conditions and do not require a degree bound outside the seven points. Suppose exactly six different deficits occur. Then the largest occurs only once.

## Exact profile ledger

Write $0<x_1<\cdots<x_6<\pi/3$ for the different deficits and let $d$ be the repeated rank. The six two-step squared lengths are $S_x=2-2\cos x$. With unit diameter they already use seven labels. All remaining trunk distances are squared three-step lengths
$$
F(a,b)=3-2\cos a-2\cos b+2\cos(a+b)
       =1-8\sin(a/2)\sin(b/2)\cos((a+b)/2).
$$
There is at most one other label. An absent or outside-only novel label can be placed in a formal gap without assigning any pair to it. Each distinct unordered adjacent pair of ranks contributes one $F$.

The function $F$ strictly decreases in each argument, because $\sin(a+b)>\sin a$ for $a,b<\pi/3$. Consequently distinct coordinatewise comparable pairs must get strictly reversed labels. Also $F(a,\pi/3)=S_{\pi/3-a}$, so $F(a,b)\le S_c$ implies both $a+c>\pi/3$ and $b+c>\pi/3$.

Choose one of the seven formal novel gaps among the six side labels. Apply the two endpoint inequalities to every old label, and to every novel label with an old label directly above it. Normalize by $\pi/3$. The ordered closed polytope obtained from the weak constraints has $y_i\in[0,1]$, $y_i\le y_{i+1}$ and selected $y_i+y_j\ge1$. A physical assignment at multiplicity-weighted sum $3$ can be contracted slightly toward the origin while preserving every strict endpoint inequality. Thus the closed polytope then has a vertex at weighted sum less than $3$. At any vertex, the active constraints identify coordinates, make pairs complementary, or anchor them at 0 or 1. A component without an anchor is freely variable unless it contains a cycle with an odd number of complementary relations, which forces $1/2$. Therefore every vertex is half-integral. The checker enumerates the doubled nondecreasing coordinates in $\{0,1,2\}$ of weighted sum less than 6, all seven gaps, and all 180 dihedrally distinct words for each repeated rank.

This gives 117, 375, 456, 225, 22, 8 necessary assignments for repeated ranks 1 through 6. A row consists of a ranked word, its novel gap, and the labels assigned to the increasing lexicographic list of distinct adjacent pair types.

### Seven exact linear rejections

The supplementary inequalities are in units of $\pi$. Include strict order, the extreme angle bounds, and aperture $x_6>\pi/5$. To see the aperture, if $x_6\le\pi/5$, then for every nonloop $F(a,b)>F(x_6,x_6)\ge S_{x_6}$. All nonloops would have to use the one above-side label, and any two sharing a type have different $F$ by strict monotonicity. A single matching cannot be the connected type graph on six types.

- If $F(a,b)\ge S_c$ with $a\le b$, then $2a+c<2\pi/3$. Indeed $\sqrt{F(a,b)}\le 2\cos a-1<2\sin(\pi/3-a)$. For the strict inequality the difference $\frac12+(\frac{\sqrt3}2-1)\cos a-\frac12\sin a$ is 0 at $\pi/3$ and strictly decreases throughout the open interval, because $(1-\sqrt3/2)\tan a<1/2$. This applies to a novel label with an old label directly below it.
- If $F(a,b)\le S_c$ with $c\le b$ and $a<b$, then $b>\pi/5$; if $a=b$, the strict requirement $c<b$ gives the same result. Compare $F(b,b)=(2\cos b-1)^2$ to $S_b$. Similarly $F(a,b)\ge S_c$ with $c\ge a$ and $a<b$ (or $a=b<c$) requires $a<\pi/5$. The crossing value uses $2\cos(\pi/5)=(1+\sqrt5)/2$.
- For two different pairs with $a\le c\le d\le b$, if $F(a,b)\le F(c,d)$ then $a+b>c+d$. With sum $s$ and spread $t$, $F=1+4\cos^2(s/2)-4\cos(s/2)\cos(t/2)$ is strictly decreasing in $s$ on $0<s<2\pi/3$ and strictly increasing in nonnegative spread. The enclosing pair has strictly larger spread.

For strict inequalities $R_i x>b_i$ with multiplicity weights $m$ and $m\cdot x=1$, the source verifies seven explicit witnesses with positive rational weights $\lambda_i$ summing to 1 and
$$
\sum_i\lambda_i R_{ij}\le m_j\sum_i\lambda_i b_i
$$
coordinatewise. Since $x\ge0$, this contradicts strict feasibility. Standard-library Python suffices; no LP or floating-point decision is needed. The seven witnesses leave 131 words and 1,196 necessary assignments, including all eight repeated-maximum rows. The only repeated ranks with cyclic separation three are fourth and fifth.

## The repeated maximum is impossible

The eight repeated-maximum rows have cyclic word $(a_1,a_4,a_3,a_2,A,M,M)$ with $A=a_5$, $M=a_6$. In both novel gaps we have $F(A,M)=S_A$ and $F(a_2,A)\le S_M$. Also each of $a_1,\dots,a_4$ is an endpoint of a pair assigned a length at most $S_M$; use $(a_1,M)$, $(a_2,A)$ and $(a_3,a_4)$. The endpoint cut gives $A>\pi/6$ and $a_j>\pi/3-M$ for the first four ranks. Thus
$$
\pi=2M+A+\sum_{j=1}^4a_j>2M+\pi/6+4(\pi/3-M)=3\pi/2-2M,
$$
and $M>\pi/4$.

Set $z=e^{iM}$, $v=e^{iA}$, $w=1-v+ve^{ia_2}$, and $w_0=z^{-1}-z^{-2}$. The equality $F(A,M)=S_A$ gives $|1+z(v-1)|^2=|v-1|^2$, hence $\Re(z(v-1))=-1/2$. With $t=v-1$, use $|t|^2=-2\Re t$, $1+z^2=2z\cos M$, and $|w_0|^2=2-2\cos M$ to obtain
$$
|t+w_0|^2=-2\Re t+|w_0|^2+2\Re(t(z-z^2))
          =|w_0|^2-1-2\Re(t(1+z^2))=1.
$$
Thus $w_0$ lies on the circles about 0 and $1-v$ of radii $|z-1|$ and 1. Its argument $\pi/2-3M/2$ is strictly between 0 and $\pi/8$, hence smaller than $A$. The other intersection, if distinct, is its reflection across the line through the centers, with principal argument $A-\pi-\arg w_0\in(-\pi,0)$. The upper intersection is unique.

There is a unique $b\in(0,\pi/3)$ with $F(b,A)=S_M$: indeed $F(0,A)=1>S_M>S_{\pi/3-A}=F(\pi/3,A)$. The corresponding point $1-v+ve^{ib}$ is the upper intersection since $\sin(A+b)>\sin A$, and hence equals $w_0$. The inequality $F(a_2,A)\le S_M$ implies $a_2\ge b>0$.

Start the seven unit steps at direction 1; the direction of the step at index $j$ is $(-1)^j\exp(-i s_j)$ where $s_j$ is the sum of the first $j$ deficits in the displayed word. Their sum vanishes. Replacing complements using total deficit $\pi$ gives
$$
e^{-ia_1}(1-e^{-ia_4})=1-z+z^2(1-v+ve^{ia_2})=z^2(w-w_0).
$$
Take absolute values to get $2\sin(a_4/2)=2\sin((a_2-b)/2)$. By strict sine monotonicity here, $a_4=a_2-b<a_2$, a contradiction.

The unresolved six-deficit residue is at most 130 ranked words and 1,188 necessary assignments. This does not assert realizability of any surviving assignment or a full six-deficit exclusion.

**Replay.** Run `python verify.py | diff -u replay.txt -`. The checker uses only the Python standard library.
