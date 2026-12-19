# Four nearby crossings with arbitrary terminal mode counts

Let the two external mode counts in decreasing order be $h\ge m\ge1$, and let the two probe counts in increasing order be $a\le b$, both positive. Neither ordering prescribes which physical side has the larger count. Put
$$
 C_* = \max\{m+\min(h,a)+\min(h,b),\ \min(h+a,m+b)\}.
$$
This note proves the scaled local inequality with constant $C_*$. It covers $|s_1|+|s_2|\le1/4$ and all finite scaled displacements $u_1,u_2$.

## Prices and weights

Use normalized logits $0,D_1,t-D_2,t$ in terminal order $H,A,B,C$, where $D_i=u_i+s_i t$. Use affine prices $0,-E_1,1-t+E_2,1-t$. The per-mode rewards are products of price and normalized logit differences. They are $-D_i E_i$ on contacts $HA,BC$, and, on $HC,AC,HB,AB$, respectively,
$$
 G=t(1-t),\qquad R_i=(t-D_i)(1-t+E_i),\qquad
 W=(t-D_1-D_2)(1-t+E_1+E_2).
$$
For $B(F)=6\int_{\mathbb R} F_+(t)\,dt$ write $A_i=B(-D_i E_i)$, $B_i=B(R_i)$, $T_i=A_i+B_i$, $B_{12}=B(W)$. Put $d_i=1-s_i$ and $d=1-s_1-s_2$. These lie in $[3/4,5/4]$. We repeatedly use
$$
 B((dt-p)(z-ht))=|dz-hp|^3/(d^2 h^2)\quad(d,h>0),\tag{1}
$$
by integration between the two roots in either order. An identically zero factor costs zero. For $E_i=x_i+y_i t$ and $s_i y_i>0$, $A_i=|s_i x_i-u_i y_i|^3/(s_i y_i)^2$. If $E_i$ is a nonnegative multiple of $D_i$, $A_i=0$.

Apart from the case of two G lines below, we prove
$$
 0\le T_i\le1,\qquad T_1+T_2+2B_{12}\le2.\tag{2}
$$
Indeed let $p_i$ be the number of modes of the corresponding probe truncated at $h$. Even allowing independent edge capacities, six times the integral of the maximum gain is at most $m+p_1T_1+p_2T_2+aB_{12}$. If $a\le2h$, both $p_i\ge a/2$, so (2) bounds this by $m+p_1+p_2$. If $a>2h$ then $p_i=h$, and $B_{12}\le1$ bounds it by $m+2h+(a-2h)=m+a\le\min(h+a,m+b)$. In either case the result is at most $C_*$.

If $\max |u_i|\ge3/4$, proceed to the final case. Otherwise use the following first applicable classification.

| Type | Condition |
|---|---|
| G | $u_i\ge0$, $u_i+s_i\ge0$ |
| N | $s_i<0$, $\lvert u_i\rvert\le-s_i$ |
| P | $s_i>0$, $-2s_i\le u_i<0$ |
| D | All others. Then $u_i=-x<0$, $-x\le s_i\le x/2$ |

The two indices can be interchanged, carrying their weights along.

## Two G lines

Set $E_i=0$. Each $(R_i)_+$ is zero outside $[0,1]$ and bounded by $G$ inside. Also $R_1+R_2=G+W$. If $u_1+u_2\le d$, $W_+$ vanishes outside $[0,1]$ and is bounded by $G$ inside. At each point the total crossing capacity is bounded by the smaller side of the cut $HA\mid CB$, at most $\min(h+a,m+b)$ by pairing the larger lead with the smaller probe. Since $B(G)=1$, this suffices.

If $u_1+u_2>d$, $W$ is nonpositive on $[0,1]$, and $(R_1)_++(R_2)_+\le G$ there. Name the lines so that $R_2$ uses the larger external lead. At any fixed transmission $z$ on $HC$, the contribution of the three external edges is at most
$$
 zG+(m-z)(R_1)_++(m-z+\min(h-m,b))(R_2)_+
 \le m G+\min(h-m,b)(R_2)_+ .
$$
The separate exterior integral of $W_+$ is weighted by $a$. Now $B_2=(d_2-u_2)^3/d_2^2\le(1-4u_2/5)^2$, since $d_2-u_2\le1$. Also $B_{12}\le u_2^3/(3/4)^2$, since $u_1\le3/4\le d$. The sum of the two bounding functions is convex on $[0,3/4]$ and at most one at the endpoints. Thus the total is at most $m+\max(\min(h-m,b),a)\le C_*$.

## Lines of types G, N and P, excluding two G lines

Use $E_i=0$ for G. Then $T_i=(d_i-u_i)^3/d_i^2\le1$. For N write $l=-s_i$, $x=\max(0,-u_i)$ and take $E_i=-t-2x$. Hence $A_i=|u_i+2xl|^3/l^2\le l$. The numerator base in (1) for $B_i$ is $d_i-2u_i$ if $u_i\ge0$ and $d_i-2xl$ otherwise, both in $[0,d_i]$. Thus $B_i\le d_i/4\le5/16$ and $T_i\le9/16$.

For a single P line, set $E_i=t-1$. Then $B_i=0$ and $T_i=|u_i+s_i|^3/s_i^2\le s_i$. Against G we have $W=0$. Against N the numerator base of $W$ in absolute value is $|u_i+u_j+2xd|\le1/2$, with $x$ from the N line. This follows from $|u_i|\le2s_i$ and $|u_j|\le l$, since for $u_j<0$ the base is $|(2d-1)x-|u_i||$ with $2d-1\le3/2$. The second slope magnitude is one, so $B_{12}\le2/9$. Both cases imply (2).

For two P lines choose $E_i=\lambda_i(t-1)$ with $\lambda_i\ge0$ and $\lambda_1+\lambda_2=1$. Then $W=0$ and
$$
 T_i\le \lambda_i s_i+(1-\lambda_i)\frac{(1+s_i)^3}{(1-s_i)^2}\le1
$$
provided $\lambda_i\ge f(s_i)$, where $f(z)=(5z+2z^2+z^3)/(1+2z+5z^2)$. The function is increasing and concave on $[0,1/4]$. Its first derivative has numerator $(z-1)^2(5z^2+14z+5)$ over the squared denominator, and the second has numerator $16(z-1)(13z^2+10z+1)$ over the cubed denominator. Thus $f(s_1)+f(s_2)\le2 f(1/8)=337/340<1$.

For two N lines let $X,Y$ be the sums of negative magnitudes and positive parts of the two displacements. Here $1\le d\le5/4$. The numerator base of $W$ is $d+(3-2d)X-3Y\in[0,3/2]$, with second slope magnitude 3. Thus $B_{12}\le3/8$ and $2(9/16)+2(3/8)<2$.

For an N line $i$ and G line $j$, we strengthen $T_i\le3/8$ and show $B_{12}\le5/16$. If $u_i\ge0$, then $u_i+u_j\le l+3/4\le d$ since $d\ge3/4+2l$, so $B_{12}\le d/4$. Also
$$
 T_i=\frac{u_i^3}{l^2}+\frac{(1+l-2u_i)^3}{4(1+l)^2}\le127/400 .
$$
The expression is convex in $u_i\in[0,l]$. At zero it is at most $5/16$. At the other endpoint $l+(1-l)^3/(4(1+l)^2)$ is convex in $l$ by the perspective of the positive cubic, giving the stated endpoint bound. If $u_i<0$, then $A_i\le l(1-2l)^3\le27/512$ by differentiation, giving $T_i\le5/16+27/512<3/8$. The numerator base for $W$ is now $z=d+2x(1-d)-2u_j$. For $d\ge1$ one has $-d\le z\le d$. For $d\le1$ one has $-d\le z\le3d/4+1/4$ because $2x\le2l\le d-3/4\le1/4$. The function $(3d/4+1/4)^3/d^2$ increases on $[3/4,1]$, proving $B_{12}\le5/16$. This completes (2) in the N,G case.

## At least one D line or a large displacement

Write $u_1=-x$, $u_2=y$, $s=s_1$, $r=s_2$. If either displacement has magnitude at least $3/4$, choose the larger magnitude first, so $|y|\le|x|$ with either sign of $x$, and go to the second subcase. Otherwise place a D line first, choosing the larger magnitude if both have type D. Then $x>0$ and $-x\le s\le x/2$.

### Small displacements with $y\ge x$ and $y+r\ge0$

Take $z=(y-x)/d\in[0,1]$, $c=(1-z/2)/(x-sz/2)$ and $E_1=cD_1$, $E_2=0$. Then $1-cx=(1-cs)z/2$. Put $h'=1-cs=(x-s)/(x-sz/2)\in[1/2,2]$, with $h'\le1$ for $s\ge0$. Both contacts cost zero and
$$
 B_1=h'(x+d_1 z/2)^3/d_1^2,\qquad
 B_{12}=h'(y-x)^3/(8d^2),\qquad B_2=(d_2-y)^3/d_2^2 .
$$
Since $d_1/d\le4/3$, $x+d_1z/2\le y$. Also $h'/d_1^2\le2$ by separating the two signs of $s$. Thus $T_1\le2y^3\le1$, and $T_2\le1$ by the G conditions. The sum in (2) is at most $(26/9)y^3+(5/4-y)^3/(5/4)^2<2$ by convexity and evaluation at $y=0,3/4$.

### All remaining cases

Here $s/x\le1/2$ and $|s/x|\le1$. We have either (i) $|y|\le|x|$, (ii) $x>0$, $y<0$ and $|y|\le2|r|$, or (iii) $x>0$, $0<y<-r$. Indeed a negative larger second displacement among the small displacements must be type N or P. Choose
$$
 E_1=(1+3/(4x))D_1,\qquad E_2=D_2-r_+,\qquad r_+=\max(r,0).
$$
Set $h_1=d_1-3s/(4x)$ and $h'=d-3s/(4x)$, both at least $3/8$. Then $A_1=0$, and $T_2=1/d_2$ for $r\le0$, or $T_2=r^2+(1-r)^2$ for $r>0$. Thus $T_2\le1$. The other integrals are
$$
 B_1=\frac{|1/4-s|^3}{d_1^2h_1^2},\quad
 B_{12}=\frac{|Z|^3}{d^2(h')^2},\qquad
 Z=(1/4-r_+)d-3s/4+3s y/(4x).
$$

For $s\ge0$ we have $B_1\le d_1/(64h_1^2)\le1/9$. In (i), $|Z|\le d/4$ since $3s/2+r_+d\le d/2$, using $s+r_+\le1/4$ and $d\ge3/4$. In (ii), the same bound follows from $3(s+|r|)/4\le d/4$ and $r_+\le1/4$. In (iii), $0\le Z\le d/4+3|r|/8\le13d/40$, since $d\ge3/4+2|r|$. Hence $B_{12}\le(13/40)^3(16/3)<1/5$ by $d/(h')^2\le d/(d-3/8)^2\le16/3$.

For $s<0$ put $l=-s$. Then $h'\ge d_2$ and $h_1\ge1$ as the multiplier of $D_1$ is nonnegative. Hence $B_1\le(1/4+l)^3/(1+l)^2\le2/25$. Also $l/d\le1/5$ since $d\ge3/4+2l$. In (i), $0\le Z\le d/4+3l/2\le11d/20$, and $d/d_2\le5/4$, giving $B_{12}\le(11/20)^3(5/3)$. In (ii),
$$
 Z/h'=(d/h')(1/4-r_++3l/(4d))+(1-d/h')|y|.
$$
Here $d/h'\ge1/2$, the first averaged value is in $[0,2/5]$, and $|y|\le1/2$. Thus $Z/h'\le9/20$, giving $B_{12}\le(9/20)^3(8/3)$. In (iii), $h'\ge d\ge1$, $|Z|\le d/4+3(l+|r|)/4\le7d/16$, so $B_{12}\le(7/16)^3$. All three bounds are below $7/25$. These estimates give both inequalities of (2) and finish the proof.

## Returning to physical currents

For bounded scaled displacements the affine prices have uniformly bounded coefficients, including the cases where $x$ tends to zero, since $|s|\le x$ there. The nonzero crossing gains have uniformly bounded positive support, since their root slopes stay bounded away from zero, except for multiples of $1-t$ where the root is fixed. The P and N contacts have bounded roots as well. The remaining possible positive contact is $-D_2(D_2-r_+)$ in the last subcase. If $r$ approaches zero the support may escape, but its normalized integral is at most $r^2$ and the global Fermi derivative bound $1/4$ makes its contribution negligible. Otherwise its support also stays bounded.

Consequently with $v\to v_0\in(0,\infty)$, $t=(E-U)/L$ and $L=(3/2)U\delta/(1-\delta)$, the common Fermi derivative magnitude on all retained supports is $g(v_0)+o(1)$ uniformly. As in the unweighted calculation, $I/3\le I-D/L$ and the summed physical payoff therefore give $I\le(cL^2/2)(g(v_0)C_*+o(1))$, or the desired coefficient $C_*K_*$.
