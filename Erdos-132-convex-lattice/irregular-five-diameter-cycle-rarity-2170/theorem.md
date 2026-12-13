# Two rare distances for a nonregular five-cycle of diameters

Let $S$ be a set of $n\ge5$ distinct planar points whose **whole diameter graph** is a simple cycle on five vertices and isolated vertices. Assume the five active sites (the diameter endpoints) do not form a regular pentagon. The number and positions of isolates are otherwise unrestricted.

**Theorem.** Two distinct realized lengths each occur on at most $n$ unordered pairs. More precisely, for $n\ge19$, if the second-largest distance occurs more than $n$ times, the third-largest distance occurs at most 19 times.

We do not assume the result of [2095](../simple-odd-diameter-cycle-structure-2095/theorem.md) for five vertices: that theorem starts at seven. We adapt the local junction comparison and check the wider range of diameter ratios explicitly. No diameter leaves or other attached edges are included here.

## 1. The five active sides

Write $\mu$ for unordered multiplicity. The diameter occurs five times. Every active site is strictly exposed by the disk of diameter radius centered at its mate. Disjoint diameter edges cross, by strict diagonal-sum comparison in their convex quadrilateral. Thus every diameter in the cycle is a diagonal of the convex pentagon, since it has a disjoint diameter. The other five active pairs are the sides.

Scale the second length to one and write $D>1$ for the diameter, $p=D^2-1$ and $\sigma=D-1$. Index the five active sites $T_i$ in diameter traversal with subscripts modulo five. Let
$$
 \theta_i=\angle T_{i-1}T_iT_{i+1},\qquad
 z_i=|T_{i-1}T_{i+1}|=2D\sin(\theta_i/2)\le1 .
$$
These are the five sides and $0<\theta_i<\pi/3$. The pair $T_{i-1},T_{i+2}$ also has length $z_{i-2}$, a feature particular to five. With $T_i,T_{i+1}$ at $(0,0),(D,0)$ their other mates are on the same side, at
$D(\cos\theta_i,\sin\theta_i)$ and $D(1-\cos\theta_{i+1},\sin\theta_{i+1})$ up to reflection. Hence
$$
 D^2-z_{i-2}^2=F(\theta_i,\theta_{i+1}),\qquad
 F(u,v)=8D^2\sin(u/2)\sin(v/2)\cos((u+v)/2)\ge p          \tag{1}
$$
at each consecutive pair. In particular $p<2$ by the two sine bounds and the strict cosine bound, so $D<\sqrt3$. The function $F$ increases strictly in each variable on this range: differentiating the last two factors in $v$ gives $\tfrac12\cos(v+u/2)>0$.

Let $e$ count the unit sides. If there are at least three, choose three such indices. Up to a cyclic shift and reversal, the index set is $\{0,1,2\}$ or $\{0,1,3\}$. Unit sides have the same maximal angle. In the first case
$$
 F(\theta_2,\theta_3)=F(\theta_3,\theta_4)=F(\theta_4,\theta_0)=p .
$$
Symmetry and strict increase give $\theta_2=\theta_4$ and $\theta_3=\theta_0$. In the second case $F(\theta_0,\theta_1)=p$ already uses two maximal angles. Equation (1) forces all angles maximal again. Equal sides and equal diagonals imply equal polygon interior angles by the cosine law, hence regularity, a contradiction. Thus
$$
                               e\le2 .                      \tag{2}
$$
In particular the third length $d<1$ exists.

## 2. Isolates and the exact third-rank estimate

Write $A$ for the five active sites, $F_0=S\setminus A$, $B$ for the isolates with a unit partner and $I=F_0\setminus B$. Put $b=|B|$, $i=|I|$. There are no unit pairs in $F_0$. Otherwise all active sites lie in the unit lens at that pair. With its ends at $(\pm1/2,0)$ the abscissas are strictly between $-1/2,1/2$ for every active site. On the same closed side, taking heights $y\ge v\ge0$, two such sites $(x,y),(u,v)$ have squared distance at most $(x-u)^2+y^2<(|x|+1/2)^2+y^2\le1$. Thus every diameter would have to cross the line strictly, impossible for an odd cycle.

Assume now $n\ge19$ and $\mu(1)>n$. Write
$$
       j=\sum_{X\in B} \bigl(|\{T\in A:TX=1\}|-1\bigr).
$$
We use pair names for lengths. By [1937, §1 and Theorem (1)](../no-unit-cut-third-rank-1937/theorem.md), with five active sites, five diameters, at least two isolates and no unit cut,
$$
 \begin{aligned}
  6+i&\le e+j,\qquad j\le5,\\
  \mu(d)&\le(5-e)+10+\min(5i,5+i)
    +\begin{cases}10-j+i&j<5,\\5&j=5.\end{cases}             \tag{3}
 \end{aligned}
$$
Indeed the first inequality is $\mu(1)=e+b+j>5+b+i$. The four contributions to the second line count pairs in $A$, from $A$ to $B$, from $A$ to $I$, and in $F_0$, respectively. The entire list from (2)–(3) is

| $e$ | $j$ | $i$ | upper bound from (3) |
|---:|---:|---:|---:|
| 1 | 5 | 0 | 19 |
| 2 | 4 | 0 | 19 |
| 2 | 5 | 0 | 18 |
| 2 | 5 | 1 | 23 |

It remains to handle only the last row. We will show that its last contribution is zero.

## 3. The five actual junctions

In this section $e=2$, $j=5$, $i=1$. All isolates are in the intersection $K$ of the closed unit disks at the active sites. Fix $T=T_i$ with mates $U=T_{i-1},V=T_{i+1}$. Put
$$
 U,V=(\mp z/2,0),\qquad T=(0,H),\quad
 H=\sqrt{D^2-z^2/4},\quad a=\sqrt{1-z^2/4},\qquad
 X_T=(0,a),\quad w_T=H-a=\frac p{H+a}
$$
where $z=UV$. Thus $\sigma<w_T<1$, since $H+a<D+1$, $H<D<\sqrt3$ and $a\ge\sqrt3/2$. Every point of $K$ has height at most $a$, and so is strictly closer to $X_T$ than to $T$.

For $P=T_{i-2}=(x,y)$ one has $PU=D$ and $PV\le1$, whence
$$
 x=\frac{D^2-PV^2}{2z}\ge\frac p{2z}>\frac{w_T}{2},\qquad
 y^2=H^2-zx-x^2<H^2-\frac p2-\frac{w_T^2}4
                         =\frac{(H+a)^2}4 .
$$
Here $H+a>z$. Thus $PX_T<PT\le1$. Reflection of the argument handles the other polygon neighbor $Q=T_{i+2}$. We have proved that $X_T\in K$ has exactly two tight centers, $U,V$. The five such points are distinct since their tight pairs are different.

By [1937, §1, disk count (2)](../no-unit-cut-third-rank-1937/theorem.md) the sum of positive excesses of tight-center counts over one is at most five on **any** finite list of distinct points of $K$. The five geometric junctions just constructed exhaust that allowance; no other point of $K$ can have two or more tight centers. Therefore $j=5$ forces all five junctions to be actual sites. By §2 of the same reference every endpoint of a diameter of $K$ is a multiple contact, so it suffices to compare pairs of these five junctions. Equivalently, a maximum from a fixed point of $K$ on an open arc with just one tight center would require an antipodal point on that circle, impossible since $K$ lies in the open half-plane from the center toward a diameter mate.

### A lower bound on the third length

Take an actual unit side $TW$ of the pentagon. Then $WX_T<WT=1$ by the polygon-neighbor comparison, so $WX_T\le d$ because $X_T$ is selected. At $T$ the side ray $TW$ lies strictly outside the two diagonal rays $TU,TV$, and $TX_T$ is their internal bisector. Thus $\angle WTX_T>\theta_i/2$ with $\cos(\theta_i/2)=H/D$. By the cosine law, writing $w=w_T$,
$$
 1-d^2\le1-WX_T^2<2wH/D-w^2
          =\frac{p-\sigma w^2}D
          <\frac{p-\sigma^3}D=1-(2-D)^2 .
$$
Hence $d>2-D>0$.

### Pairs of junctions

For polygon neighbors $T,R$, we have
$$
               X_TX_R<TX_R<TR\le1 .
$$
The middle distance is realized and strictly subunit, so $X_TX_R<d$ even when the side is unit.

For diameter mates $T,U$, put $\alpha=\theta_T/2$, $\beta=\theta_U/2$ using vertex names as angle subscripts, and $u=\sin\alpha$, $v=\sin\beta$. In coordinates $T=(0,0)$, $U=(D,0)$ the junctions are
$$
 X_T=w_T(\cos\alpha,\sin\alpha),\qquad
 X_U=(D-w_U\cos\beta,w_U\sin\beta)
$$
up to reflection. Expanding with $2Dw_T\cos\alpha=p+w_T^2$ and its analogue gives
$$
                   X_TX_U^2=1-p+2w_Tw_U\cos(\alpha+\beta).
$$
From (1), $uv\ge p/(8D^2)$, while $u,v\le1/(2D)$. Consequently
$$
 \frac{\sigma(u^2+v^2)}{uv}
   \le\sigma(2/p+1)=\frac2{D+1}+\sigma<\sqrt3,
$$
since the larger of $u/v,v/u$ is at most $2/p$ and $D<\sqrt3$. On the other hand
$$
 0<\cos\alpha-\frac{\sigma}{w_T}
    =\frac{\sigma u^2}{\cos\alpha+\sqrt{1-D^2u^2}}
    \le\frac{\sigma u^2}{\sqrt3}
$$
and likewise for $\beta$. Taking the difference of products shows
$\cos\alpha\cos\beta-\sigma^2/(w_Tw_U)\le\sigma(u^2+v^2)/\sqrt3<uv$.
It follows that
$$
                  X_TX_U^2<1-p+2\sigma^2=(2-D)^2<d^2 .
$$
These two cases exhaust the junction pairs. Thus $\operatorname{diam} K<d$, so no pair in $F_0$ contributes. The last row of (3) now gives $\mu(d)\le3+10+5=18$. This completes the bound for $n\ge19$.

## 4. Smaller orders

For $5\le n\le16$ use the through-16 portion of [1937, finite](https://github.com/blakestone-x/math/blob/ad817bc55a1d67725f98838fe5f8a73e52387911/Erdos-132-convex-lattice/no-unit-cut-third-rank-1937/finite.md), not its four-endpoint claim. Those sections need only at least two diameter pairs: if no other distance were rare then the number of nondiameter lengths would be at most
$\lfloor(\binom n2-2)/(n+1)\rfloor=\lfloor(n-3)/2\rfloor$.
There are five diameter pairs here. The cited sections cover these length counts by the Erdős–Fishburn and Amit–Claude classifications; the latter is a preprint and the classifications are not reverified here.

For the next orders use the unrestricted [17-point theorem, 992](https://github.com/blakestone-x/math/blob/ad817bc55a1d67725f98838fe5f8a73e52387911/notes/Fathom-proof-batch-2026-12-11-992utc.md) and [18-point theorem, 1013](https://github.com/blakestone-x/math/blob/ad817bc55a1d67725f98838fe5f8a73e52387911/Erdos-132-convex-lattice/n18-complete-1013/theorem.md) directly. No deletion argument requiring just four diameter endpoints is applied to the pentagon. This proves the stated two-distance conclusion. $\square$
