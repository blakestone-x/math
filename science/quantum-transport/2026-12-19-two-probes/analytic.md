# An analytic bound for the four nearby crossings

**Proposed proof.** The four-line inequality admits a direct argument for every fixed positive integer $N$. This proof uses no numerical subdivision. The two possible assignments of external modes matter only in the first case below.

Use $t=y/L$ and normalized logits in order $H,A,B,C$ given by
$$
0,\quad D_1=u_1+s_1t,\quad t-D_2=t-u_2-s_2t,\quad t.
$$
In the notation of the outer argument, $(s_1,s_2)=(a,1-b)$ and $(u_1,u_2)=(u/L,w/L)$. Suppose
$$
 |s_1|+|s_2|\le1/4,\qquad u_1,u_2\in\mathbb R.
$$
The last case handles arbitrarily large displacements. In applying this inequality to the physical currents we require bounded displacements along each sequence.

Choose affine prices $0,-E_1,1-t+E_2,1-t$ in the same order. A mode on a pair earns the product of its logit difference and price difference. Allow arbitrary nonnegative symmetric edge weights, with incident sums at most one on $H,C$ and at most $N$ on $A,B$. We will bound six times the integral of the maximum gain by $1+\max(2,N)$.

## Calculation rules

Let $F_+=\max(0,F)$ and $B(F)=6\int_{\mathbb R} F_+(t)\,dt$. The two contacts earn $-D_i E_i$ and the four crossing edges $HC,AC,HB,AB$ earn respectively
$$
 G=t(1-t),\qquad R_i=(t-D_i)(1-t+E_i),\qquad
 W=(t-D_1-D_2)(1-t+E_1+E_2).
$$
Write $C_i=B(-D_i E_i)$, $B_i=B(R_i)$, $B_{12}=B(W)$. Since $B(G)=1$, it is enough except in the first case to prove
$$
 C_1+C_2+B_1+B_2+2B_{12}\le 2. \tag{1}
$$
Indeed, bounding each edge independently, a single mode can only lower the two-mode bound. Each additional probe mode costs at most $B_{12}\le1$ since only the $AB$ edge can use it.

All computations follow from integration between two roots in either order.
$$
 B((dt-p)(z-ht))=\frac{|dz-hp|^3}{d^2h^2},\qquad d,h>0.\tag{2}
$$
An identically zero factor costs zero. In particular $E_i=c_i D_i$ for $c_i\ge0$ makes the contact gain nonpositive, as does $E_i=0$. For $E_i=x_i+y_i t$ with $s_i y_i>0$, (2) gives $C_i=|s_i x_i-u_i y_i|^3/(s_i y_i)^2$.

Use $d_i=1-s_i$, $d=1-s_1-s_2$. All three lie in $[3/4,5/4]$. The two indices are interchangeable in every formula. If either displacement has magnitude at least $3/4$, proceed directly to the final case. Otherwise sort each line by the **first** applicable row in the table.

| Type | Conditions | Consequence |
|---|---|---|
| G | $u_i\ge0$ and $u_i+s_i\ge0$ | $D_i\ge0$ on $[0,1]$ |
| N | $s_i<0$ and $\lvert u_i\rvert\le -s_i$ | The displacement is bounded by the decreasing slope magnitude |
| P | $s_i>0$ and $-2s_i\le u_i<0$ | The contact root lies in $[0,2]$ |
| D | All remaining lines | $u_i=-a<0$ and $-a\le s_i\le a/2$ |

The letter N here is just a row label. The integer $N$ still denotes the probe capacity. With $E_i=0$ a G line has $B_i=(d_i-u_i)^3/d_i^2\le1$, since $0\le d_i-u_i\le\min(d_i,1)$.

## Two G lines

Set both $E_i=0$. Each $R_i$ is nonpositive outside $[0,1]$ and bounded by $G$ inside. Also $R_1+R_2=G+W$. Thus
$$
 (R_1)_++(R_2)_+\le G_++W_+.
$$
Indeed the identity works when both are nonnegative, and otherwise the single positive term is bounded by $G_+$. Complete the two-by-two crossing array to full row and column sums $1,N$ using positive-part gains. This is possible by filling the unused row and column capacities, whose totals agree. The two extreme arrays yield $G_++NW_+$ and $(R_1)_++(R_2)_++(N-1)W_+$. The first dominates. Finally
$$
 B_{12}=|d-u_1-u_2|^3/d^2\le1 .
$$
When $u_1+u_2\le d$, the numerator base is at most $\min(d,1)$ by the G conditions. When $u_1+u_2>d$, the base is at most $3/2-d\le3/4\le d$. This proves the desired bound even with the simultaneous mode constraints.

## At least one P line, no D line

For a P line use $E_i=t-1$. Then $B_i=0$ and $C_i=|u_i+s_i|^3/s_i^2\le s_i$.

* Against G, use $E_j=0$. Then $W=0$ and (1) follows immediately.
* Against a second P line, use the price above only on the larger slope, setting the other $E_j=0$. Again $W=0$. Writing $r=s_j\le1/8$, the left side of (1) is at most
$$
 1/4-r+(1+r)^3/(1-r)^2\le 1/8+729/392<2 .
$$
The function increases on $[0,1/8]$ by differentiation.
* Against N, put $E_j=-t$, $l=-s_j$. Then $C_j\le l$, $B_j\le (1+3l)^3/(4(1+l)^2)\le343/400$ by monotonicity. The two prices together give $W=-t(dt-u_1-u_2)$, so $B_{12}\le(1/2)^3/(3/4)^2=2/9$. The total in (1) is at most $1/4+343/400+4/9<2$.

## One or two N lines, no P or D

On each N line write $l=-s_i$, $a=\max(0,-u_i)$ and choose
$$
 E_i=-t-2a .
$$
Thus $C_i=|u_i+2al|^3/l^2\le l$ and $B_i\le d_i/4\le5/16$. To see the latter, the numerator base in (2) is $d_i-2u_i$ for $u_i\ge0$, and $d_i-2al$ for $u_i<0$, both in $[0,d_i]$.

For two N lines let $A$ and $B$ be the sums of the negative magnitudes and positive parts of the two displacements. Here $1\le d\le5/4$. The numerator base of $W$ is $d+(3-2d)A-3B\in[0,3/2]$, and its second slope magnitude is 3. Thus $B_{12}\le3/8$, proving (1) since $1/4+2(5/16)+2(3/8)<2$.

For one N line and one G line, put $E_j=0$ on G and write $b=u_j$. If $u_i\ge0$, then $u_i+b\le l+3/4\le d$ since $d\ge3/4+2l$. Thus $B_{12}\le d/4$. Moreover
$$
 C_i+B_i=\frac{u_i^3}{l^2}+\frac{(1+l-2u_i)^3}{4(1+l)^2}\le127/400.
$$
For fixed $l$ this is convex on $0\le u_i\le l$. At zero the bound is $5/16$. At the other endpoint $l+(1-l)^3/(4(1+l)^2)$ is convex on $[0,1/4]$ by the perspective of the convex cubic on the positive axis, and its maximum is $127/400$.

If $u_i<0$, then $C_i\le l(1-2l)^3\le27/512$ by differentiation. The numerator base for $W$ before taking the absolute value is
$$
 z=d+2a(1-d)-2b .
$$
For $d\ge1$ we have $-d\le z\le d$, using $a\le1/4$ and $b\le3/4$. For $d\le1$ we have $-d\le z\le3d/4+1/4$, since $2a\le2l\le d-3/4\le1/4$. The function $(3d/4+1/4)^3/d^2$ increases on $[3/4,1]$. Hence $B_{12}\le5/16$ in all cases. Consequently (1) follows from
$$
 1+\max(127/400,5/16+27/512)+2(5/16)<2 .
$$

## At least one D line or a large displacement

Write $u_1=-a$, $u_2=b$, $s=s_1$, $r=s_2$. If either displacement has magnitude at least $3/4$, choose the larger magnitude first and go straight to the second subcase. Then $|a|\ge3/4$ and $|b|\le|a|$, with either sign of $a$. Otherwise place a D line first, choosing the larger displacement magnitude if both lines have type D. Then $a>0$ and $-a\le s\le a/2$. In both subcases each $E_i$ is a nonnegative multiple of $D_i$, so both contacts cost zero.

### Small displacements with $b\ge a$

Take $z=(b-a)/d\in[0,1]$, $c=(1-z/2)/(a-sz/2)$ and choose $E_1=cD_1$, $E_2=0$. This sets $1-ca=(1-cs)z/2$, so the price factor vanishes halfway between the $HC$ and $AB$ logit crossings. Write $h=1-cs=(a-s)/(a-sz/2)\in(0,2]$. We have $h\le1$ if $s\ge0$. Then
$$
 B_1=h(a+d_1 z/2)^3/d_1^2,\qquad
 B_{12}=h(b-a)^3/(8d^2),\qquad B_2=(d_2-b)^3/d_2^2 .
$$
Since $d_1/d\le4/3$, we have $a+d_1 z/2\le b$. Also $h/d_1^2\le2$ by separating $s\ge0$ and $s<0$. Thus
$$
 B_1+B_2+2B_{12}\le (26/9)b^3+(5/4-b)^3/(5/4)^2<2.
$$
The right side is convex in $b$ on $[0,3/4]$ and both endpoint values are below two.

### All large displacements and the remaining small ones

We have either $|b|\le|a|$ or $a>0$, $b<0$ and $|b|\le2|r|$. In fact the second possibility is needed only with small displacements when a negative second displacement of larger magnitude must be type N or P by the ordering rule. In either situation $|s/a|\le1$ and $s/a\le1/2$. Choose
$$
 E_1=(1+3/(4a))D_1,\qquad E_2=D_2 .
$$
Set $h_1=d_1-3s/(4a)$ and $h=d-3s/(4a)$, both at least $3/8$. Formula (2) gives
$$
 B_1=\frac{|1/4-s|^3}{d_1^2 h_1^2},\qquad B_2=1/d_2,\qquad
 B_{12}=\frac{|Z|^3}{d^2 h^2},\qquad
 Z=d/4-3s/4+3s b/(4a).
$$

For $s\ge0$ we have $|Z|\le d/4$. Indeed if $|b|\le|a|$ then $d/4-3s/2\le Z\le d/4$, and $3s\le d$. Otherwise $d/4-3(s+|r|)/4\le Z\le d/4$, with nonnegative lower bound. Similarly $0\le1/4-s\le d_1/4$. Hence $B_1\le1/9$ and $B_{12}\le5/36$, which with $B_2\le4/3$ proves (1).

For $s<0$, put $l=-s$. Then $h\ge d_2$ and $h_1\ge1$ since the chosen multiplier of $D_1$ is nonnegative. Hence $B_1\le(1/4+l)^3/(1+l)^2\le2/25$ by monotonicity. Also $l/d\le1/5$ since $d\ge3/4+2l$. If $|b|\le|a|$, then $|Z|\le d/4+3l/2\le11d/20$. As $d/d_2\le5/4$, this gives $B_{12}\le (11/20)^3(5/3)$. Otherwise $a>0$ and
$$
 Z/h=(d/h)(1/4+3l/(4d))+(1-d/h)|b|.
$$
Here $d/h\ge1/2$, the first averaged value is at most $2/5$, and $|b|\le2|r|\le1/2$. Thus $Z/h\le9/20$, giving $B_{12}\le(9/20)^3(8/3)=243/1000$. Both bounds are below $7/25$, so (1) follows from $2/25+4/3+2(7/25)<2$.

This exhausts all pairs of lines.

## Passage to physical currents

For any bounded set of displacements the affine prices have uniformly bounded coefficients. Even when $a$ tends to zero in the D cases, we have $|s|\le a$ and the product of $a$ with the chosen multiplier stays bounded. Each crossing's positive gain has uniformly bounded support in $t$ because both root slopes stay bounded away from zero unless the gain vanishes identically. The only positive contact gains are in the P and N cases, where $|u_i/s_i|\le2$ and the other root is bounded as well.

In the notation of the outer argument with $v\to v_0\in(0,\infty)$, the Fermi derivative magnitude on these supports is therefore $g(v_0)+o(1)$ uniformly. If $p_i$ are the prices, then
$$
 \sum_{ij}\int(p_j-p_i)j_{ij}=I-D/L\ge I/3
$$
by the affine probe balances. Negative products can be dropped. In the two-G case one must first retain the common factor $g(v_0)+o(1)$ as an upper bound for every positive edge, then use the simultaneous mode constraint. With $c=1/T_C-1/T_H$ this proves
$$
 I\le (cL^2/2)\big[g(v_0)(1+\max(2,N))+o(1)\big].
$$
Since $L=(3/2)T_H v\delta/(1-\delta)$, multiplication by $V$ yields the desired leading upper coefficient $(1+\max(2,N))K_*$ in this regime.

The optional script `audit_cases.py` checks the formulas at random and grid points. No inference in the proof uses that test.
