# A dimensionless dual outside a finite box

In the dimensionless problem write $x=y/L$, $A=u/L$, $B=w/L$. The four scaled logits, after subtracting the common hot line, are $0,ax+A,bx-B,x$. Suppose $|a|+|q|\le1/4$ where $q=1-b$. If $\max(|A|,|B|)\ge3/4$, the simultaneous mode constraint is unnecessary. By exchanging the two contacts and reflecting both logits and prices about their endpoint sums at each $x$, assume $|A|\ge|B|$.

Choose the four affine prices in that order as

$$
0,\quad -k(ax+A),\quad 1-x+(qx+B),\quad 1-x,
\qquad k=1-3/(4 A)\in[0,2].
$$

The gain on an oriented edge is the product of the price increase and logit increase. Both contacts $HA,BC$ have nonpositive gain. For $d,f>0$, six times the integral of $[(dx-h)(z-fx)]_+$ is $|dz-fh|^3/(df)^2$. Thus the four remaining bounds on six times the integral per mode are

$$
1,\quad 1/b,\quad
\frac{|1/4-a|^3}{(1-a)^2(1-k a)^2},\quad
\frac{|b/4-a(1+3B/(4A))|^3}{(b-a)^2(b-k a)^2},
$$

respectively for $HC,HB,AC,AB$.

For $a\ge0$, the last two denominators are at least $(3/4)^2(1/2)^2$, the first absolute numerator base is at most $1/4$, and the second at most $5/16$ since $3/16\le b/4\le5/16$ and $0\le a(1+3B/(4A))\le7/16$. Therefore the total excluding $HC$ for two probe modes is at most
$4/3+1/9+2\cdot125/576<2$.

For $a\le0$, put $l=-a$. The $AC$ bound is at most $(1/4+l)^3/(1+l)^2\le2/25$. The $AB$ bound is at most
$$
\frac{1}{b}\frac{(1/4+7l/(4b))^3}{(1+l/b)^2}
\le\frac43\frac{(11/16)^3}{(5/4)^2}.
$$
Here $l/b\le1/4$ and each rational function used in the estimate increases on the nonnegative axis. The total excluding $HC$ at two modes is at most
$4/3+2/25+2(4/3)(11/16)^3/(5/4)^2<2$.
By monotonicity in the probe mode count and reverse monotonicity of the cost per probe mode, the result is at most $1+\max(2,N)$ in both cases.
