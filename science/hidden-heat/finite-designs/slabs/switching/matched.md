# Two materials can hide repeated reversals from a finite steady experiment

**27 December 2026 · Proposed analytic theorem.** Here one rearranges the same pieces. Both end meters, any preassigned finite set of point thermometers, and polynomial heater and weighted-average tests up to any fixed degree can all miss repeated reversals. The [ordered construction](ordered.md) addresses a different question with a strictly lower mean.

## 1. Precise statement

Fix any integer $p\ge0$, any finite set of points in $[0,1]$, any finite collection of observation intervals and any desired number $N$ of sign alternations. There are two unit bars made by **reordering one finite inventory of homogeneous pieces** with conductivities 1 and 2. They keep the first and last pieces fixed. All adjacent pieces differ in material and every join has the same nonnegative resistance $R$. The orders are chosen once and work simultaneously for every $R\ge0$.

For every prescribed pair of end temperatures applied to both bars (the ends need not be tied) and any common polynomial source of degree at most $p$ the following are identical:

* the two end currents, measured separately,
* the temperatures at all specified points, including both traces at a join,
* integrals of temperature against every polynomial of degree at most $p$ over the specified intervals and the whole bar.

Nevertheless, at **unit generation and zero end temperatures**, the difference of the two peak temperatures has at least $N$ sign alternations as $R$ varies. Each alternation is witnessed by nonzero readings of opposite sign at successively larger resistance values. All these readings can be confined to an arbitrarily small neighborhood of $3/16$. No minimum size of the differences or feature width is imposed.

The statement concerns steady data. It does not give the transient equality of the [six-piece example](../README.md). The sensor locations are specified before constructing the pair. A sensor placed inside the differing region after seeing the designs may detect it.

## 2. What a steady experiment measures

Write $dm=dx/k+R\sum_{q\in Q}\delta_q$, where $Q$ lists all internal joins. For source $f$ put $F(x)=\int_0^x f(s)\,ds$. If the left and right temperatures are $l,r$, the signed flux $ku'=C-F$ and

$$
 C=\frac{r-l+\int F\,dm}{\int dm},\qquad
 u(x)=l+\int_{[0,x]}(C-F(s))\,dm(s).
$$

This gives the right trace, with the left trace obtained by excluding $x$. The formulas follow by integrating the heat equation and each jump law in order. A weight $v$ gives the whole-bar integral

$$
 \int_0^1 vu=l\int_0^1v+\int_0^1 (C-F(s))\left(\int_s^1v(x)\,dx\right)dm(s).
$$

Matching moments through $2p+2$ suffices. For an interval $I$ replace the inner integral by $\int_{[s,1]\cap I}v$. Its only additional breakpoints are the interval endpoints. If the difference of the two measures is supported in one open interval avoiding all observation points and interval endpoints, that factor is a single polynomial on the support. Outside the differing region the **entire temperature profiles coincide** for the tested sources.

At unit generation and zero ends the temperature increases up to $C$ and decreases after it, including the signs of the jumps. Hence $M=\int(C-x)_+\,dm(x)$. A truncated linear function need not be among the matched polynomials.

## 3. Constructing the rearrangement

Choose an odd integer $j>2p+2$ large enough that $m=2^j\ge 2N$. For $i=0,\ldots,m-1$ put $\sigma_i=(-1)^{s_2(i)}$, where $s_2$ counts the ones in the binary expansion. Use
$$
 0<d\le \frac1{32m^2},\qquad
 c_i=\frac12+(i+1/2)d,\qquad a=d/4,\quad b=d/8.
$$
Decrease $d$ further so $(1/2,1/2+md]$ contains none of the prescribed measurement points or interval endpoints. Points precisely at $1/2$ cause no problem.

In both bars start with conductivity one. Give the following intervals conductivity two.

1. At each $c_i$ take a centered interval. For $\sigma_i=+1$ use radius $b$ in A and $a$ in B. For $\sigma_i=-1$ interchange the radii.
2. Add the same short interval of length $d/4$ **ending** at $c_0-d$ on the left and another of length $d/4$ **starting** at $c_{m-1}+d$ on the right.
3. In both bars use $[3/4,1]$ as a common final piece.

The signs have sum zero, so the inventory of pieces with conductivity two agrees. A gap between successive centered pieces has length $d-r_i-r_{i+1}$. It is unchanged for opposite signs. The counts of consecutive $++$ and $--$ agree since their difference is $\sum_{i=0}^{m-2}(\sigma_i+\sigma_{i+1})/2=0$ by balance and opposite endpoint signs. Thus the remaining interior gap lengths merely permute. The two gaps to the short flanking intervals exchange because the endpoint signs are opposite. Everything else is fixed. This proves the inventory claim, including the two terminal pieces.

## 4. Why all the data agree

The classical Prouhet cancellation follows here from
$$
 \sum_{i=0}^{m-1}\sigma_i z^i=\prod_{h=0}^{j-1}(1-z^{2^h}).
$$
Apply $(z\,d/dz)^q$ and then set $z=1$. It follows that $\sum_i\sigma_i c_i^q=0$ for $q<j$. For a monomial $x^q$ the change in its integral against $dx/k$ about $c_i$ is $\sigma_i$ times a polynomial in $c_i$ of degree at most $q$, by translation of two intervals of fixed radii. The change in the sum over joins is similarly
$$
 \sigma_i\left((c_i-a)^q+(c_i+a)^q-(c_i-b)^q-(c_i+b)^q\right).
$$
Both sums vanish separately for $q<j$. This proves the desired identities simultaneously for all resistances, including zero. For background on the combinatorial identity see [The Prouhet–Tarry–Escott problem and generalized Thue–Morse sequences](https://intlpress.com/site/pub/files/_fulltext/journals/joc/2016/0007/0001/JOC-2016-0007-0001-a005.pdf).

## 5. Why the hotter sample keeps switching

For unit heating let $H(y)=\int(y-x)\,dx/k$ and $B(y)=\sum_{q\in Q}(q-y)$. Both agree between samples. For $y\in[1/2,1/2+md]$ the tail contributes $3/64$ to $H(1/2)$ relative to a uniform bar. The short flanking intervals are mirror images about the cluster midpoint and their combined contribution there is positive. All centered intervals lie to the right of $1/2$. Thus $H(y)\ge3/64$. Besides the join at $3/4$, there are $2m+4$ joins within $(m+1)d$ of $y$, so
$$
 |B(y)-1/4|\le md+(2m+4)(m+1)d < 0.1
$$
for $m\ge8$. For the last inequality, substituting $d=1/(32m^2)$ gives $(2+7/m+4/m^2)/32$.

The resistance $R_i=H(c_i)/B(c_i)>1/10$ therefore places the common flux zero exactly at $c_i$. These values strictly increase because $H$ is increasing and $B$ decreasing. As $d$ shrinks with $m$ fixed, they converge to $3/16$.

At that flux zero all other contact pairs contribute zero to the difference of peak readings, by equality of their counts and sums and the linearity of the hinge on either side. The local pair contributes exactly $\sigma_i R_i(a-b)$. The bulk part of the difference has absolute value at most $(md)^2/8$, since the total variation of the difference of the bulk measures is $md/8$ and the hinge is at most $md$ on the differing set. Hence
$$
 \sigma_i (M_B-M_A)(R_i)>\frac{d}{80}-\frac{d}{256}>\frac{d}{120}.
$$
Finally $\sigma_{2r+1}=-\sigma_{2r}$. This gives at least $m/2$ disjoint intervals with opposite endpoint signs. The peak is continuous by its explicit integral. In fact within each of these intervals the gap cannot vanish on an open subinterval. On the gap between the two centered intervals the bulk difference of hinge integrals is affine with nonzero slope, because the preceding complete pairs have zero sign sum and the first member of this pair has nonzero sign. Within a contact trapezoid the expression in the flux coordinate $y$ is $H(y)T(y)/B(y)$ plus the bulk hinge difference, where $T$ is the signed trapezoid of the [ordered proof](ordered.md). On the flat portion of $T$, the bulk hinge difference is affine and $H/B$ is strictly convex (positive affine numerator of positive slope, positive affine denominator of negative slope). On a shoulder, $|(H/B)T'|>1/10$. Since $H(y)\le3/64+md+(md+d)/2<0.055$ and $B(y)>0.15$, the derivative of $H/B$ is less than $8m$ by the quotient rule. Thus the other product term has magnitude below $md$, and the bulk hinge difference has derivative bounded by $md/8$. Cancellation throughout a shoulder is impossible.

The sign-alternation conclusion already follows from the strict sampled inequalities and does not require exclusion of ties between them. This construction limits the information content of the specified tests, without claiming instability at any prescribed measurement accuracy. See the [exact examples](check.py).
