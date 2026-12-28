# Identical bulk and contact moments can hide arbitrarily different peaks

**27 December 2026 · Proposed analytic proof and exact examples.** A symmetric rearrangement of just two conductivities can preserve both end readings and the mean temperature under every steady test with arbitrary prescribed end temperatures and an affine volumetric source. The two specimens work for **all common contact resistances**. The ratio of peak rises under uniform heating can grow without bound even at conductivity contrast two. The optimal growth in the number of contacts and the common resistance has a simple order law.

## 1. What is and is not observed

Use a unit bar with conductivity 1 or $K>1$, with the same contact resistance $R\ge0$ at every change of material. There is no heat generation or storage in a contact. Write

$$
 d\psi=dx/k(x),\qquad \mu=\sum_{i=1}^N\delta_{q_i},\qquad \nu=\psi+R\mu .
$$

For source $f$ and end temperatures $u_L,u_R$, put $F(x)=\int_0^x f$. The signed gradient flux is $C-F(x)$ and the temperature increment measure is $(C-F)\nu$. Thus

$$
 C=\frac{u_R-u_L+\int F\,d\nu}{\int d\nu},
 \qquad \overline u=u_L+\int(1-x)(C-F(x))\,d\nu(x).
$$

Both outward end currents follow from $C$ and $F(1)$. Matching the moments through degree three of $\psi$ and $\mu$ separately therefore matches both currents and the mean temperature for every $R$ and every affine $f$. Even a quadratic $f$ gives matching end currents, though that test need not preserve the mean. The statements are steady. They do not assert agreement of transient measurements.

For $f=1$ and both ends held at zero, the peak, taking both traces at every contact, satisfies

$$
 M=\tfrac12\int |x-C|\,d\nu .
$$

This follows by integrating the positive part of $C-x$ up to the point where the flux changes sign and using the zero total increment.

## 2. Rearrange only the gap lengths

Choose $m\ge3$ and $1\le p<m-1$. Start at the middle of a unit-width piece of conductivity one. On each side, moving outward, lay down $m$ pairs of pieces, each consisting of a gap of conductivity $K$ followed by another unit-width piece of conductivity one. The widths of the gaps start at one. Mirror the same construction to both sides. There are $4m+1$ pieces, $N=4m$ contacts and identical end pieces. Fix $a,b>0$.

* In X add $a$ to gap 1 and $b$ to gap $m$.
* In Y add $b$ to gap $m-p$ and $a$ to gap $m$.

Divide all widths by $2L$, where $L=2m+1/2+a+b$. This preserves the multiset of (material, thickness) pairs between bars.

Before rescaling, let $d_i$ denote the distance from the middle of the bar to the center of the $i$th outward unit piece, for $1\le i\le m$. With no enlargements $d_i=2i$. In X add $a$ to every $d_i$ and $b$ to the last. In Y add $b$ to the last $p+1$ distances and $a$ to the last. The final $d_m$ is the same. Equality of $\sum d_i^2$ is equivalent, by summing the arithmetic progressions, to

$$
 (m-1)a(a+2m)=p b(b+4m-2p-2). \tag{1}
$$

This one equation suffices. On each half the bulk differs from a homogeneous $K$ background by unit pieces contributing $d_i^2+1/12$ to the unscaled radial second moment, times $1-1/K$, plus a common central half-piece. Contact radii are $1/2$ and both $d_i\pm1/2$ for each $i$, omitting the final outer endpoint $d_m+1/2$. Each full pair contributes $2d_i^2+1/2$. Both masses coincide by construction. Reflection gives identical odd centered moments, proving all the required equalities through degree three for both measures.

Write $S=\sum d_i$, so $S_X=m(m+1)+ma+b$ and $S_Y=m(m+1)+a+(p+1)b$. The exact maximum in the uniform experiment is

$$
 M=\frac{L^2/2+(K-1)(1/8+S)}{4KL^2}
     +R\,\frac{2S-d_m}{2L} .\tag{2}
$$

The first term integrates distance times bulk resistance over one half. The second sums the contact distances on that half. In particular $S_X>S_Y$ makes X hotter for every $R$, even zero.

## 3. Finite examples

Use $p=1$ and $K=200$. The entries in the first two columns are the additions to gap widths. The tabulated ratios compare X to Y.

| $a$ | $b$ | Pieces | Peak ratio at $R=0$ | At $R=1/10$ | As $R\to\infty$ |
|---:|---:|---:|---:|---:|---:|
| 14 | 20 | 13 | $15571/13979$ | $190531/163019$ | $27/23$ |
| 30 | 70 | 25 | $64461/48541$ | $2188461/1452541$ | $59/39$ |
| 88 | 308 | 49 | $26061/17305$ | $8891863/4425115$ | $131/65$ |

The 25-piece pair has minimum thickness $1/225$ and over 32% separation even with perfect bonds. Its peak ratio remains over 1.35 at $R=1/10$ when $K$ is reduced to two. The 49-piece pair has minimum thickness $1/841$. Its peak ratio for $K=200$ exceeds two exactly when $R>25647/672800$. For $K=2$ the corresponding threshold is $354441/134560$. These dimensionless parameters describe mathematical examples, without a claim of fabrication or calibration.


## 4. Sharp order with a variable contact budget

For fixed $K>1$ let $H_K(N,R)$ be the supremum of the larger peak divided by the smaller in the uniform zero-end experiment over pairs with at most $N$ contacts per bar. Require fixed end pieces, identical inventories, and separately matching bulk and contact moments through degree three. Allow arbitrary positive widths with no minimum feature size. Then uniformly in $N\ge1$ and $R\ge0$,

$$
 H_K(N,R)\asymp_K 1+\sqrt{N\min(R,1)}. \tag{3}
$$

Here the two constants can depend on $K$ only. In particular a fixed total resistance budget $NR=O(1)$ keeps the ratio bounded at fixed contrast. Any fixed positive per-contact resistance permits order $\sqrt N$ growth. This compares specimens of the same length and heat production. Their absolute temperature rises are not required to remain bounded.

**Upper bound.** The two bars have the same $C\in[0,1]$ and $Q=\int(x-C)^2\,d\mu$. The bulk part of either peak lies between $1/(8K)$ and $1/2$. For the contact part, the sum of the absolute distances is at most $\sqrt{NQ}$ and at least both $\sqrt Q$ and $Q$, since all distances are at most one. Thus

$$
 \frac{M_X}{M_Y}\le 4K+\min\{\sqrt N,\sqrt{KRN}\}.
$$

Indeed $1/(8K)+RQ/2\ge\sqrt{RQ/(4K)}$ supplies the second bound, and a zero numerator contact term needs no division. Only moments through degree two are used for this direction.

**Lower bound.** Let $m=\lfloor N/4\rfloor$ and $n=m-1$. Suppose $n\min(R,1)\ge8$, and put $p=\lceil1/R\rceil$. Then $1\le p\le n/4$ and $Rp\ge1$. For rational $t$ approaching $s=\sqrt{n/p}$ from above put

$$
 a=\frac{2mn-p(4m-2p-2)t}{pt^2-n},\qquad b=ta .
$$

This solves (1). The numerator is strictly positive at $s$ because $2ms>4m-2p-2$ when $s\ge2$. Consequently $a\to+\infty$ and $b/a\to s$. Each finite pair uses rational widths. Formula (2) gives limiting bulk peaks $1/(8K)$ for both bars. The coefficients of $R$ tend to

$$
 V_X=\frac{2m-1+s}{2(1+s)}\ge\frac{\sqrt{np}}2,\qquad
 V_Y=\frac{1+(2p+1)s}{2(1+s)}\le\frac{3p}2.
$$

Thus the limiting ratio is at least $(4/13)\sqrt{n/p}$ since $1/(8K)\le Rp/8$. Here $n\ge N/8$ and $p\le2/\min(R,1)$. This proves the lower order for large $n\min(R,1)$. In the complementary range $N\min(R,1)$ is bounded and the ratio one suffices. This establishes (3). In the order notation the exact best constants are open.

## 5. The first polynomial heating profile that separates the means

For the specific pairs above, quadratic heating suffices. Keep both ends at zero and set $f(x)=(x-1/2)^2$. By symmetry $C=1/24$, and the gradient flux is $-(x-1/2)^3/3$. Both bars still have the same two end currents. The mean temperature now equals $\int(x-1/2)^4\,d\nu/3$.

To see that these means differ, use the unscaled positive distances $d_i$ of §2 and let $\Delta_4=\sum_i(d_{i,Y}^4-d_{i,X}^4)$. For $i\le m-1-p$, the differences of squares $d_{i,Y}^2-d_{i,X}^2$ are negative, then positive for the following $p$ indices, and zero at the last index. Indeed $b>a$ follows from (1), since $n=m-1>p$ and $p(4m-2p-2)<2mn$. Their sum vanishes, so multiplying by the strictly increasing weights $d_{i,Y}^2+d_{i,X}^2$ gives $\Delta_4>0$. Expanding fourth powers and cancelling the lower moments yields

$$
 \overline u_Y-\overline u_X =
 \frac{\Delta_4}{3}\left(\frac{2(1-1/K)}{(2L)^5}+\frac{4R}{(2L)^4}\right)>0 .
$$

In particular for the 25-piece pair with $K=200$, the quadratic-heating mean of Y exceeds that of X by over 17.5% for **every** $R\ge0$. The ratio at zero is $1722846569023/1466088809023$ and its limit is $189209383/137599783$. Both means are positive affine functions of $R$, so the ratio stays between these values. This distinguishes the samples by changing just the spatial dependence of heating while retaining a single mean sensor. The claim of minimal degree refers to polynomial heating and the two currents plus mean as outputs.


## 6. Verification

Run **python3 -B exact.py**. The [script](exact.py) enumerates physical pieces, checks the two sets of moments by direct rational integration, computes peak heights by summing the positive flux increments, and checks the finite thresholds and additional rational designs. See [the log](exact.txt). The proof of (3) is analytic. The tests alone do not cover unbounded layer counts. The method is the elementary one-dimensional resistance measure for the steady conduction equation. The construction addresses distinct measurements from the separate transient transfer-matrix problem.

