# A sharp bound when contrast and contact resistance can both grow

**27 December 2026 · Proposed theorem.** How large a peak ratio can identical steady heat measurements conceal? One contribution to the answer is present with perfectly bonded interfaces and already has its full order with just 17 pieces (25 for a rational construction at suitable contrasts).

## 1. Result

Use unit length, conductivities 1 and $K\ge2$, and at most $N$ joins per bar. Require the same multiset of (material, width) pairs and the same first and last pieces. Every join is a material change with common resistance $r$. Require equality of both separate end currents and the axial mean for **every** choice of end temperatures, every affine volumetric source and every $r\ge0$. Each pair is fixed throughout these tests.

Let $H(K,N,r)$ be the supremum of the larger peak divided by the smaller at a **prescribed** common resistance $r$, over such pairs. Use unit generation and zero end temperatures to define the peaks. For $N\ge16$ and $r\ge0$,

$$
 \boxed{\displaystyle H(K,N,r)\asymp 1+(K^{-1}+r)^{-1/4}+\sqrt{N\min\{Kr,1\}} .}
$$

Write $G(K,N,R)=\sup_{0\le r\le R}H(K,N,r)$ for the corresponding worst case under a **cap** $R$. Then

$$
 \boxed{\displaystyle G(K,N,R)\asymp K^{1/4}+\sqrt{N\min\{KR,1\}} .}
$$

All comparison constants are absolute. The second assertion follows from the first by taking the upper bound term by term and the lower bounds at zero and at the cap. This distinction matters when the bulk contrast is allowed to grow. There is no lower bound on piece widths. The theorem gives the order of growth, leaving the best constants open.

## 2. Upper bound

Write $\psi=dx/k$, $\mu=\sum_q\delta_q$ over the joins, $\nu=\psi+r\mu$ and $C=(\int x\,d\nu)/(\int d\nu)$. From the [integration formulas](matched.md), in the prescribed experiment
$$
 2M=\int |x-C|\,d\psi+r\int |x-C|\,d\mu.
$$

The data force equality of the moments of $\psi$ and $\mu$ separately through degree three. At each $r$, testing with no source and a unit end difference determines $\int d\nu$. The separate currents for sources 1 and $x$ then determine $\int x\,d\nu$ and $\int x^2d\nu$. With source $x$ the mean determines the remaining third moment by expanding $\int(1-x)(C_f-x^2/2)d\nu$, where $C_f$ is the measured left flux. Comparing two distinct resistances separates the bulk and contact moments. Conversely those moments suffice. In particular the two bars have common $C$ and common centered second moments for each measure.

Put $m=\int d\psi$, $Q=\int |x-C|^2d\psi$, and $B=\int |x-C|d\psi$. In the hotter bar Cauchy–Schwarz gives $B_X\le\sqrt{mQ}$. In the cooler one
$$
 B_Y\ge \max\{Q,\ m^2/4,\ 1/(4K)\}.
$$
The first follows from $|x-C|\le1$. The second follows by integrating the lower bound $(m-2s)_+$ for mass farther than $s$ from $C$, since density is at most one. The third follows by integrating $|x-C|/K$ on the unit interval. Hence
$$
 \frac{B_X}{B_Y}\le\sqrt{m/B_Y}
 \le 2\min\{1/\sqrt m,\sqrt{Km}\}\le2K^{1/4}.
$$

For the contact part put $Q_c=\int |x-C|^2 d\mu$. The absolute distances sum to at most $\sqrt{NQ_c}$ in X and at least $\max(\sqrt{Q_c},Q_c)$ in Y. The contribution of the X contact term to the ratio is at most
$$
 \min\{\sqrt{N},\sqrt{KrN}\},
$$
using $1/(4K)+rQ_c\ge\sqrt{rQ_c/K}$ for the second bound. A vanishing term is harmless. This already proves the upper bound for the capped problem.

**Improvement for a prescribed resistance.** In fact the upper bound needs neither identical terminals nor the same inventory. Subtract the common background $dx/K$ from the bulk, leaving
$\sigma=(1-1/K)\mathbf{1}_{\{k=1\}}dx$. Its mass $m_*$ and second moment about $C$, denoted $Q_*$, agree. Put $P=2M_Y$ and let $D$ be the greatest distance from $C$ to the closure of the material with conductivity one in Y. If there is none, the residual term vanishes in both bars. Otherwise, as before, $m_*\le2\sqrt P$ and $Q_*\le DP$. Thus
$$
 \frac{\int |x-C|\,d\sigma_X}{P}
 \le\frac{\sqrt{m_* Q_*}}P
 \le\sqrt{2D}\,P^{-1/4}.
$$

If any Y join lies at distance at least $D/2$ from $C$, then $P\ge rD/2$. Otherwise, starting at the farthest point of the slow material and going towards $C$ for length $D/2$, the entire segment has conductivity one up to endpoints. It gives $P\ge3D^2/8$. Combining either case with $P\ge1/(4K)$ gives
$$
 P\ge D^2(K^{-1}+\min(r,1))/8.
$$
The residual ratio is therefore at most $\sqrt{2}\,8^{1/4}(K^{-1}+\min(r,1))^{-1/4}$. The common background contributes at most one. Adding the contact bound proves the fixed-resistance upper estimate. Thus the stated order also holds if the supremum is enlarged to all binary pairs passing the measurements, without any inventory conditions.

## 3. Contact lower bound

Use [the gap rearrangement](binary.md) with $m=\lfloor N/4\rfloor$, $n=m-1\ge N/8$ and put $u=\min(Kr,1)$. If $nu<8$ the contact term is bounded by 8 and identical bars suffice. Otherwise put $p=\lceil1/(Kr)\rceil$. Now $1\le p\le2/u\le n/4$ and $rp\ge1/K$. Use the sequence of positive gap lengths from §4 of that proof, converging in ratio to $s=\sqrt{n/p}$. Both bulk peaks approach $1/(8K)$. The contact coefficients approach
$$
 V_X=\frac{2m-1+s}{2(1+s)}\ge\frac{\sqrt{np}}2,\qquad
 V_Y=\frac{1+(2p+1)s}{2(1+s)}\le\frac{3p}2.
$$
Thus the limiting ratio is at least $(4/13)\sqrt{n/p}\ge\sqrt{Nu}/13$. All finite pairs in this limit have $4m$ joins. No zero-width piece is used.

## 4. The contrast lower bound with only 24 joins

Put $t=(K^{-1}+r)^{1/4}$. If $t>1/8$, the ratio one already suffices up to an absolute factor. Otherwise build the following mirror-symmetric bars, describing the right half in unscaled coordinates measured outwards from the middle.

Start with the right half of a central piece of conductivity one, of half-width $t^2$. Append three groups. In each group use a gap of conductivity $K$, a marked piece of conductivity one of width $w_i$, a second gap of conductivity $K$, and a separator of conductivity one of width $t^4$. The two gaps have combined length $s_i$. Take

$$
 (w_1,w_2,w_3)=(t^2,2t^4,t^4),\qquad (s_1,s_2,s_3)=(t+t^2,2,2).
$$

Let $h_i$ be the distance to the start of group $i$ plus $(s_i+w_i)/2$. Define
$$
 D_1=(t+4t^2)(t-t^2),\qquad
 D_2=-(t^{-2}-1)D_1,\qquad D_3=(t^{-2}-2)D_1 .
$$
In X take the two gaps in group $i$ to be
$$
 s_i/2+D_i/(4h_i),\qquad s_i/2-D_i/(4h_i),
$$
and swap them in Y. The first pair is $t,t^2$. For the remaining pairs $|D_i|\le3/2$ and $h_i\ge1$, so both gaps are positive. The half-length is $L=4+t+3t^2+6t^4<5$. Reflect and divide all lengths by $2L$. This gives the same inventory of 25 pieces and the same terminal pieces.

The marked centers have squared distances from the middle differing by $D_i$ before rescaling. The only moving contacts bracket those marked pieces, so they contribute $2D_i$ to the change in the sum of squared radii on this half. Against a uniform background of conductivity $K$, the change in the second bulk moment is $(1-1/K)w_i D_i$. The identities
$$
 \sum_i D_i=0,\qquad \sum_i w_iD_i=0
$$
give equality for both measures. Their masses match. Reflection gives the two remaining odd centered moments. Rescaling preserves all equalities, hence the full affine test data agree at every resistance, even when the pair was designed for one specific $r$.

By symmetry the peak is at the middle. Multiply the peak by $(2L)^2$ to use unscaled lengths. The bulk term is $\int_0^L x\,dx/k$. In X the first marked piece alone gives at least $t^3$. In Y the background, central half-piece, first mark, and remaining marks and separators give in total at most
$$
 L^2/(2K)+t^4/2+(5/2)t^4+6Lt^4 <46t^4 .
$$
Here the first Y mark starts at $2t^2$ and has width $t^2$. The twelve contact radii in that half contribute at most $2Lr\cdot12L\le600t^4$ in these units. Thus the supremum is at least $1/(646t)$, improved to $1/(46t)$ at perfect contact. Taking the maximum of this, one and the contact lower bound proves the assertion, since the largest of three numbers dominates one third of their sum.

## 5. Reducing the threshold to 16 joins

There is a shorter variant if widths need not be rational. Keep $t\le1/8$, the same central piece, the three marked widths and the same $D_i$ as in §4. On each half use four gaps of conductivity $K$, each followed by a piece of conductivity one. The four slow widths in order are $w_1,w_2,w_3,t^4$. In the two bars take the gap orders

$$
 X=(t,t^2,c,b),\qquad Y=(t^2,b,t,c).
$$

Set $z_2=2t^2+t^4$ and $z_3=2t^2+(5/2)t^4$. Choose
$$
 b=\sqrt{(t+t^2+z_2)^2-D_2}-t^2-z_2,\qquad
 c=\sqrt{(t+t^2+b+z_3)^2+D_3}-t-t^2-z_3.
$$

Indeed the first marked centers are $t+3t^2/2$ and $5t^2/2$. The second pair is $t+t^2+z_2$ and $t^2+b+z_2$. The third is $t+t^2+c+z_3$ and $t+t^2+b+z_3$. Their squared differences are exactly $D_1,D_2,D_3$. The terminal piece is common. Thus the moment proof is unchanged. Positivity follows from $D_2<0<D_3$ giving $c>b>t$. Since $z_2,z_3<0.032$ and $|D_2|,|D_3|\le3/2$, the displayed formulas give $b<1.25$, $c<1.9$ and half-length below 4. The peak lower bound for X and upper bound for Y in §4 still hold, with fewer separators and contacts. There are now just 17 pieces including the common central piece. This gives the contrast term for every $N\ge16$. The contact argument used only $n\ge N/8$ and hence applies in this range too. No minimality of 17 is asserted.


## 6. What the rates mean

With perfect bonds, increasing the number of layers at fixed contrast cannot hide arbitrarily large factors. Increasing contrast at a fixed 25 pieces can. At a prescribed positive resistance, however, the growth with contrast eventually stops for fixed $N$. With fixed contrast and positive resistance, the growth as a function of $N$ is of square-root order. No single design is claimed to attain the lower bounds in all parameter regimes.

These are ratios. Very thin pieces and small absolute temperatures occur in the examples. Neither a manufacturing tolerance nor a resolution threshold is assumed. See [contrast.py](contrast.py) and [its exact checks](contrast.txt) for samples of the 25-piece construction. The growth statements use the proof above.

