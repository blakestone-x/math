# Six-deficit C7: virtual-angle contraction, 214 profiles, and no repeated rank five

Retain the seven-point diameter-trunk hypotheses and notation of the [ranked ledger](../c7-six-deficit-ranked-ledger/README.md): exactly six distinct turn deficits $x_1<\cdots<x_6$, one repeated, all in $(0,\pi/3)$, sum $\pi$ with multiplicity, and at most eight distances. This supplement proves that the fifth and sixth ranks cannot repeat. It leaves 214 necessary profiles on 79 ranked cyclic words for ranks 1 through 4; their realization or exclusion is not asserted.

The prior strict offset maxima in convex cyclic order give a three-step diameter-cycle value exceeding every two-step diameter-cycle value. Equivalently, in convex order the two-step maximum is strictly larger than the side maximum. Thus the unique available novel label is used and lies above all six old side labels $S_{x_j}$. The repeated maximum was already excluded by the preceding ledger. Start with the other ranks and only the top-gap assignments (at least one three-step value assigned to the seventh nonunit level).

## New global linear inequalities

For any distance of squared length $D\in(0,1]$, define its virtual angular length $f=2\arcsin(\sqrt D/2)\in(0,\pi/3]$. The six old labels thus have their original deficits as virtual lengths. The highest nonunit label has a variable virtual length $h\in(x_6,\pi/3)$; the unit distance has virtual length $\pi/3$.

**Coordinatewise contraction.** For fixed $m\in(0,\pi/3)$ set $f_m(x)=2\arcsin(\sqrt{F(x,m)}/2)$, $s=\sin(m/2)$, and $y=\sin(x+m/2)$. Since $F=1+4s^2-4sy$, differentiation gives
$$
f_m'(x)=-\frac{2s\cos(x+m/2)}{\sin f_m(x)}.
$$
The denominator is positive. The squared denominator minus the squared numerator equals
$$
\sin^2 f_m(x)-4s^2(1-y^2)
=(1-4s^2)\bigl((3+4s^2)/4-2sy\bigr)>0;
$$
the final factor is at least $(s-1/2)(s-3/2)>0$. Thus $-1<f_m'(x)<0$. For two different sorted pair types $(a,b),(c,d)$, report each ordered strict inequality
$$
f(a,b)-f(c,d)<(c-a)_+ +(d-b)_+,
$$
where $f(a,b)=2\arcsin(\sqrt{F(a,b)}/2)$. This is the sum of the two coordinate bounds from the respective one-variable monotonicity and contraction; at least one is strict. In particular, the common-pivot swap $F(a,m)\ge S_b$, $F(b,m)\le S_a$ is impossible for $a<b$.

**Triangle inequality with a rational angular factor.** If three virtual lengths satisfy $t_3\ge t_2\ge t_1>0$ on a triangle, then
$$
\sin(t_3/2)\le\sin(t_1/2)+\sin(t_2/2)\le2\sin((t_1+t_2)/4),
$$
so $t_1+t_2\ge4\arcsin(\tfrac12\sin(t_3/2))$. The function $g(z)=\arcsin(\tfrac12\sin z)$ is strictly concave for $0<z<\pi/6$ and $g(0)=0$, as seen by differentiating twice. Therefore its ratio to $z$ is at least $6\arcsin(1/4)/\pi$ there. Since $4\arcsin(1/4)>4(1/4+(1/4)^3/6)=97/96>9\pi/28$ (use $\pi<22/7$), every triangle obeys
$$
28(t_1+t_2)>27t_3.
$$
All 35 triples are used. For each pair of cycle indices take their forward gap in $\{1,2,3\}$, reversing the indices when needed: the labels are unit, $S_{a_i}$ and $F(a_i,a_{i+1})$, respectively. This is not an unscaled triangle inequality for virtual angles.

The old endpoint-sum cuts also apply directly to the variable $h$ indexing the novel pair types. The portable standard-library Python checker verifies 185 new fixed rational infeasibility witnesses, with the old certificate verified when it applies. There are 20, 72, 82, 40, 3 retained profiles for repeated ranks 1 through 5, respectively, on 8, 24, 29, 18, 2 words. All decisions use explicit rational sums as in the earlier ledger: the multiplicity weight of $h$ is zero. No floating LP step is needed to reproduce them.

## Exact rank-five exclusion

In the last three rows write the six angles as $a_1,a_2,a_3,a_4,A,M$ in increasing order, with $A$ repeated. Every row gives $F(A,A)=S_A$, i.e. $A=\pi/5$. Also $F(a_1,M)=S_M$, $F(a_2,A)=S_M$, and $F(a_3,a_4)=S_M$. The three rows differ as follows:

| Mode | Cyclic order | Additional condition |
| --- | --- | --- |
| 0 | $a_1,a_4,a_3,a_2,A,A,M$ | $F(A,M)=S_{a_4}$ |
| 1 | $a_1,A,A,a_2,a_3,a_4,M$ | $F(a_4,M)=S_{a_4}$ |
| 2 | $a_1,A,A,a_2,a_3,a_4,M$ | $F(a_4,M)=S_A$ |

Given a box for $M/\pi$ in $[1/5,1/3]$, the first two equalities and the additional condition bound $a_1,a_2,a_4$ by monotone bisection on $[0,A]$. The remaining angle is $a_3=\pi-2A-M-a_1-a_2-a_4$. Bounds are deliberately closed: a box is rejected only if strict ordering is impossible, an equality cannot hold, or a real or imaginary part of the seven-unit-vector sum excludes zero. In that last test the $j$-th vector is $(-1)^j e^{-is_j}$ where $s_j$ is the sum of the first $j$ deficits in the stated order. The first 0 through 6 prefixes lie in $[0,\pi]$, used to evaluate monotone cosine and the two branches of sine.

The independent interval verifier uses rational normalized angles, alternating arctangent bounds and Machin's identity for the bracket on $\pi$, and Taylor polynomials with absolute remainder bounded by $4^{41}/41!$ before adding the error from the chosen endpoint of the $\pi$ bracket. For a decreasing function, a datapoint with all values positive is strictly below every root; one with all values negative is strictly above every root. Thus the two bisections used to enclose each inverse never move a certified endpoint past a physical root. All rational boxes split at exact midpoints, with roots on dividing boundaries retained on both sides until rejection. The three complete covers use 7, 4, 4 cells at maximum depths 4, 3, 3. This excludes repeated rank five.

Together with the repeated-maximum argument of the earlier ledger, the six-deficit regime requires the repeated angle to be one of the four smallest. Its remaining profiles need at most 79 words and 214 placements.

**Replay.** Run `python verify.py | diff -u replay.txt -` and `python rank-five.py | diff -u rank-five-replay.txt -`. Both scripts use only the Python standard library.
