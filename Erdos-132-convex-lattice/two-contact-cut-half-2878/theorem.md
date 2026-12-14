# Both unit contacts still leave at most six active-plus-seam slots

Let $S$ be 21 distinct points in the plane. A realized length is **rare** when at most 21 unordered pairs have that length. Normalize the top two distances to $D>1$ and one. A site on an edge of the diameter graph is **active**; the remaining sites are its isolates. A **cut** is a unit pair of isolates. A **selected pivot** $Z$ has two distinct diameter mates $L,R$ and an isolate $Y$ unit from both $L,R$.

**Theorem 2878.** Suppose the diameter graph has exactly two components containing edges and there are not two distinct rare distances. For every cut $UV$ and every open half-plane of its line, write $a$ for the number of actives in that half-plane and $s$ for the number of those actives which are selected pivots. Then
$$
                         \boxed{a+s\le6.}                            \tag{1}
$$
This includes the case in which $U$ and $V$ **both** have unit contacts to the actives in that half-plane. In particular, if a cut exists, the total number of actives plus selected pivots is at most 12.

The [seven-slot bound][previous] leaves exactly the two-contact case at weight seven. We close that case by a rank test with relative side information, followed by the analysis of a few possible circular chains. No slot is charged for a double support at an ordinary jump, or for a cut endpoint. The bound gives no restriction without a cut and does not settle unrestricted order 21. See [proof inputs and reproduction](sources.md).

## 1. What needs to be tested

Assume the hypotheses and suppose (1) fails on the chosen side. Use [2863, Theorem and §§1–2][previous], on this same original set. In particular:

* The distances in increasing order are
  $m=\lambda_1<\cdots<\lambda_8=d<\lambda_9=1<\lambda_{10}=D$,
  $16/15<D<7/6$, $m<1/5$, and $\lambda_2^2\le(2+\sqrt3)m^2$. The diameter graph is a forest with a nonstar.
* Take $U=(0,0)$, $V=(1,0)$, measuring the upper half. All actives are strictly on one side or the other, opposite every diameter mate. The weight on the upper side must be exactly seven, and each endpoint has a unit contact to an upper active.
* The upper sites we count form ordered **blocks**. Each block consists of an active, together with its unique inward member $Y$ if the active is a selected pivot $Z$. These inner members are distinct isolates on this same side, with $ZY=m$. Every site other than these two is closer to $Y$ than to $Z$. In distinct blocks, abscissas and distances from $U$ strictly increase and distances from $V$ strictly decrease. Each site has abscissa strictly between zero and one. Hence the first and last actives give the two unit contacts to $V$ and $U$ respectively.
* No active has a minimum edge to either endpoint, or to another block's inward member. If an inward member is at $m$ from one endpoint, it is strictly below $d$ from the other by [2863, (3)][previous]. Any active-active minimum joins two true degree-one leaves with the same diameter mate; in particular neither can be a selected pivot. Also three actives in order cannot have the two successive distances $m$ and the third $\lambda_2$: all three would be on the same radius-$D$ circle about their common mate, making the squared ratio $4-m^2/D^2>2+\sqrt3$ instead.
* An active is strictly exposed by a diameter disk covering the entire set. For an inward member $Y$, one of its two unit support disks covers $U,V$ and all later blocks, and another covers $U,V$ and all earlier blocks. Each of these disks strictly exposes $Y$ relative to the indicated sites. Both disks contain every diameter-isolate. We do not assume that all upper sites are in convex position.

Use slots $1,\ldots,7$ in block order, with slots 0 and 8 for $U,V$. Within each pair, the **left** reading is outer then inner, and the **right** reading is inner then outer. For $i<j$ in different blocks, use $r(i,j)$ for the actual rank of the chord from the left reading at $i$ to the right reading at $j$. Each proper-interval extension by one slot strictly increases rank, except when the new interval is $[0,8]$: this is the nested comparison of [2863, §2][previous], including extension to either base endpoint but **not** charging strict extension to the cut. In fact
$$
           r(0,7)=r(1,8)=r(0,8)=9 .
$$
For all intervals on different blocks except $[0,8]$, we thus have
$$
                   r(i,j)=j-i+e(i,j),\qquad 0\le e(i,j)\le2,           \tag{2}
$$
and the integer slack $e$ cannot decrease under such an extension. Indeed a boundary between the blocks gives a one-step starting interval of rank at least one; every tested interval can extend to one of the two spans seven. The within-pair distance $m$ is recorded separately, not by (2).

## 2. Known sides of lines

Store actual site indices in left reading. For three distinct indices $i<j<k$ write their signs using the determinant, positive for counterclockwise orientation.

1. For **three distinct blocks** the sign is negative if the middle site is active. It is also negative for an inward middle site provided at least one outside site is an isolate (including $U,V$). Indeed in the latter case the one-sided disk toward the other site contains both outside sites, as well as $U,V$. Thus in either case the middle site is strictly exposed on these points. Since its abscissa is intermediate it must lie strictly above the joining segment: at or below the segment it would be in the convex hull of the outside sites with $U,V$. For an inward middle between two actives no sign is needed.
2. For the indices $Z,Y$ of one pair, the ordered triple $Z,Y,P$ has positive sign if $P$ is later, and $P,Z,Y$ has negative sign if $P$ is earlier.

To prove the second rule, the perpendicular bisector of the supports $L,R$ of $Y$ passes through $Y,Z$ and through a point $B$ interior to $UV$. Indeed the two lower actives $L,R$ have opposite strict orders in distance from $U,V$. On this line $Y$ is above $B$ and $Z$ is above $Y$: both are above the lower midpoint of $LR$, with $Z$ farther from that midpoint. A later site $P$ must be strictly right of $BY$ at its own height. This holds for $V$; otherwise $x_P>x_Y$. If $P$ is on or left of $BY$ and no higher than $Y$, it is in triangle $UBY$ (to the right of $UY$), contrary to exposure of $P$ with respect to the earlier site and $U,V$. If it is higher, at the height of $Y$ the segment $BP$ is on or left of $Y$ while $VP$ is to its right. Thus $Y$ is in triangle $BVP$, contrary to its one-sided exposure. Earlier sites are handled by reflection. As $ZY$ points down the line, this proves the sign claims, including strictness.

For a baseline $A,B$ and other points $C,E$ with both orientation signs known, the key
$$
         AB,\ AC,\ BC,\ AE,\ BE,\quad
         \operatorname{sgn}([A,B,C][A,B,E])                            \tag{3}
$$
determines $CE$. Here $[A,B,C]$ denotes the oriented determinant. With the baseline fixed, the signed heights of $C,E$ above it are determined up to simultaneous reflection. Thus equal keys, even from different quadruples in the same configuration, require equal sixth distances. Interchanging the two baseline ends or the two other sites does not change this test if we reorder their labels accordingly.

## 3. The finite certificate

The exact [verifier](verify.js) has the following exhaustive reduction.

* Use every composition of seven into parts one and two. Fix the cut and the within-pair ranks. Enumerate (2) in increasing order of span, comparing the slack with those of the two immediate subintervals whenever defined. A mixed chord of span one between an active and an isolate cannot have rank one here, because within-pair chords are separate. Only the two span-seven intervals can attain rank nine among the proper tested intervals, and both must do so.
* For every quadruple and choice of baseline with known signs, check consistency under (3) as soon as the six distances are assigned. The key uses actual ranks, canonicalized over both independent swaps; on backtracking, keys newly inserted at this level are removed. Further discard completed profiles violating the endpoint test for an inner member at $m$, the active minimum exclusion at a selected pivot, or the forbidden triple with lengths $m,m,\lambda_2$ in §1.
* The all-active cases listed in §4 below are checked analytically. For every other survivor, a cubic Gram test gives a contradiction over the rationals.

For this last test, let $M$ denote the symmetric rank matrix on the nine actual sites with diagonal zero, $z_i=\lambda_i^2$, $z_0=0$. In the plane the matrix
$$
                 G_{ij}=z_{M_{0i}}+z_{M_{0j}}-z_{M_{ij}},\quad 1\le i,j\le8
$$
is twice a Gram matrix after translating by $-U$. Every $3\times3$ minor, including one on different row and column triples, vanishes. The verifier expands the minors in the 165 degree-three monomials in $z_1,\ldots,z_9$. Each determinant has six terms, with at most 27 products of signed variables per term. The exponent tuple of $z_2,\ldots,z_9$ is stored in base four; the exponent of $z_1$ is implicit from total degree. Exact integer elimination on these coefficient rows, dividing only by nonzero common divisors, yields a row with a **single nonzero coefficient**. The corresponding product of three positive squared lengths cannot vanish. This is not an inference from modular rank.

The [replay](replay.txt) gives:

| two-site blocks | words | through (3) | after filters | Gram exclusions |
|---:|---:|---:|---:|---:|
| 0 | 1 | 39 | 18 | 3 |
| 1 | 6 | 0 | 0 | 0 |
| 2 | 10 | 45 | 36 | 36 |
| 3 | 4 | 94 | 46 | 46 |

## 4. The remaining unpaired chains

Write $P_0=U,P_1,\ldots,P_7,P_8=V$. Here all seven open sites are active, so the nine points are in that strict convex order (the endpoints are exposed horizontally). The sum of the seven exterior turns at the open sites is less than $\pi$: closing the polygon by $VU$ shows it equals the sum of the interior angles at $U,V$, both acute. The exact enumeration checks the following alternatives directly on the rank matrices, in this order.

* **Sibling chain (one profile).** All six distances $P_iP_{i+1}$ for $1\le i\le6$ are $m$. This would put all seven actives in one diameter component by the sibling property. Every other component containing an edge also has an active on this side, impossible.
* **Uniform (seven profiles).** All eight successive sides agree and all seven two-step chords agree.
* **One gap (six profiles) or two end gaps (one profile).** Write “short” for a side of rank two and “long” for rank three. Either there is one long internal side and all others are short, or the two end sides are long and all six others are short. Two consecutive short sides span a chord of rank three; a mixed pair spans rank four; any three consecutive short sides span rank four.

For the uniform chain the turns are identical by the cosine rule and strict convex order. Thus the chain is on a circle with a fixed positive angular step $\delta$ in one direction. This follows for example by composing the direct isometry taking one side to the next; it is a rotation, not a translation, and takes each further side to its successor. Put $t=\delta/2$. We have $14t<\pi$, and $UP_7=UV=1$ gives $\sin(7t)=\sin(8t)$, whence $t=\pi/15$.

In the gap alternatives, a run of at least four consecutive short sides exists. They lie on a circle by the same argument, advancing by $\delta$ with $3\delta<\pi$. On this circle a long side is a two-step chord and a rank-four chord a three-step chord. Hence at a mixed pair the turn is $3\delta/2$: on the model circle a one-step and two-step chord in succession have that turn and that three-step resultant, and the cosine rule and orientation give uniqueness. All short-short turns likewise equal $\delta$. It follows by stepping along the chain in both directions that **all** sides are on that circle, the long ones advancing by two angular steps. This geometric interpolation does not require any intermediate point to belong to $S$.

Put $t=\delta/2$ again. If $q_j$ is the step count of side $j$ for $1\le j\le8$, the seven turns are $(q_j+q_{j+1})t$. Their sum is $16t$ in either gap alternative, so $t<\pi/16$. In both cases $P_0P_7$ is an eight-step chord. The full number of steps is $M=9$ or $10$ respectively. Therefore $\sin(8t)=\sin(Mt)$ gives $t=\pi/17$ or $\pi/18$ respectively: $(M-8)t$ is positive below $\pi$ and $(M+8)t<3\pi$, so the sum angle is exactly $\pi$.

## 5. A diameter fan on the other side

We finish all three circular alternatives together. Write $R$ for the circle's radius. Any nonstar tree contains a path of three edges. Its internal vertices are on opposite sides of the cut. Hence some original active $W$ in the opposite half has at least two diameter mates among $P_1,\ldots,P_7$. It is not the center of the circle, since $WU\le1<D$.

Its radius-$D$ circle intersects the chain circle at exactly two mates. These must be consecutive in the chain. Indeed the chain advances monotonically by less than a full revolution. If not consecutive, $U$ and an intervening point occupy opposite arcs between the intersections, one of which is strictly outside the diameter disk. Moreover on at least one side of this consecutive pair there is another chain point one **ordinary** step beyond it, possibly $U$ or $V$. For the one-gap pattern both neighboring sides cannot be long, and for the two-end-gap pattern the mates are internal and at least one neighboring side is short.

Let the angle subtended by the mate pair at the circle center be $2qt$ with $q=1$ or 2. Take their minor-arc midpoint as the positive direction from the center. The point $W$ lies at coordinate $-s$, $s>0$, on this bisector: a positive coordinate would make the ordinary neighbor, at angle $(q+2)t$ in absolute value, farther from $W$ than its mates. This neighbor is strictly below $D$, so at most one from $W$. Thus
$$
 \begin{aligned}
 D^2-1&\le 2Rs\big(\cos(qt)-\cos((q+2)t)\big),\\
 D^2&=(s+R\cos(qt))^2+R^2\sin^2(qt).
 \end{aligned}
$$
Since $s\le D-R\cos(qt)$, completing the square gives
$$
 \frac{31}{256}<1-\frac1{D^2}
 \le \frac{\cos(qt)-\cos((q+2)t)}{2\cos(qt)} .
$$
The left inequality uses $D>16/15$. For $q=1$ the right side is $2\sin^2 t<2(22/105)^2<31/256$ because $t\le\pi/15$. For $q=2$ the long side between two internal points is possible only in the one-gap case, with $t=\pi/17$. Now $\cos(2t)-\cos(4t)=2\sin(3t)\sin t<6t^2$ and $\cos(2t)>1-2t^2$, giving an upper bound
$$
                \frac{3(22/119)^2}{1-2(22/119)^2}<\frac{31}{256}.
$$
Both are contradictions. All cases at weight seven are excluded, proving (1). Summing the two halves gives the final assertion. $\square$

[previous]: https://github.com/blakestone-x/math/blob/07a09927aad7a5bcc902eaeb1e730b0014990811/Erdos-132-convex-lattice/weighted-true-cut-half-2863/theorem.md
