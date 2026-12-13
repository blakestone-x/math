# A pentagonal resonance in a radial band

Fix an origin $O$ and $n\ge19$ distinct planar sites. Normalize the shortest distance to $1$. Suppose the next distinct distance is $d=\varphi=(1+\sqrt5)/2$. Let $r,R$ be the least and greatest **positive** radii about $O$ and assume
$$
                R-r\le c=\frac{\sqrt3}{2}.
$$
The center may itself be a site, but in that event assume $r\ne d$.

**Theorem.** At least two distinct positive distances have multiplicity at most $n$ on unordered pairs.

There is no hypothesis on the number of occupied circles. This handles the golden-ratio case of [the nonresonant reduction](../annular-nonresonant-2050/theorem.md), apart from a center tie. We do not assert that the two shortest lengths alone always furnish a rare length in this case. The last step instead counts distinct distances.

## 1. Three-gap arcs and the forced pentagon

Suppose at most one distinct positive distance is rare (multiplicity at most $n$). As in [2050 §1](../annular-nonresonant-2050/theorem.md), the diameter is rare and greater than two. Indeed, open radius-$1/2$ disks are disjoint and fit inside a square of side one more than the diameter. Thus the two shortest lengths each occur on at least $n+1$ pairs. We can take $r\le13/4$ by [2042](../wider-annular-band-two-rare-2042/theorem.md).

Use [2045](../annular-two-rank-local-configurations-2045/theorem.md), which gives $r>1.06$. If the origin is a site, then $r\ge d$ by absence of intermediate lengths, hence $r>d$ by hypothesis. In the cyclic order of the $N$ noncentral sites the rays are distinct. Direct all edges of length $1$ or $d$ along their counterclockwise minor arcs around $O$; none joins opposite rays since $2r>d$. These edges will be called forward contacts. There are at most three from each site by 2045.

Write $S=r+.867$ and, for the angles in radians, put
$$
 a=2\arcsin\frac1{4\sqrt{rS}},\quad
 B_d=2\arcsin\sqrt{\min\left\{\frac{d^2}{4S^2},\frac{d^2-3/4}{4rS}\right\}},
 \quad A_d=2\arcsin\frac d{2r}.
$$
Every cyclic gap is at least $a$, every pair at distance at least $d$ has minor angle at least $B_d$, and every pair at distance $d$ has minor angle at most $A_d$ (2050 §2). The two-gap sum argument of 2050 (1) gives $r>1.28$ since $d>1.5$. That argument uses only the cyclic gap bounds, absence of center contacts, and [2039](../radial-band-shortest-triangles-2039/theorem.md), not $d\ne\varphi$. We use the following strict bound, verified in §5:
$$
                           A_d<2a+B_d .                     \tag{1}
$$

By 2039 any unit chord uses at most two gaps on its minor arc. A $d$-chord cannot use four or more: both two-gap subarcs starting at its first and second sites would be shorter than $B_d$ by (1), giving overlapping skipped unit chords, forbidden by 2039. On a three-gap $d$-arc $X,Y,Z,W$, all of $XY,YZ,ZW$ have length one by the same bound.

Neither $XZ$ nor $YW$ can be unit. Otherwise, reading from the appropriate end, one pin sees two unit contacts and a $d$ contact on the same side of its radial line. This is row 1 of 2045, which requires $d>\sqrt3$ by the opening comparisons in 2050 §2; those comparisons are valid also at $\varphi$. Thus $XZ,YW\ge d$. If the signed turns of the three unit steps are $u,v$ chosen in $[-180^\circ,180^\circ]$, this says $|u|,|v|\le72^\circ$. Hence
$$
 d^2=3+2(\cos u+\cos v+\cos(u+v))
     \ \ge\ 3+4\cos72^\circ+2\cos144^\circ=\varphi^2.
$$
Equality requires the turns to be both $72^\circ$ or both $-72^\circ$. Thus $XZ=YW=d$. A forward three-gap contact therefore furnishes all three contacts from its start. Conversely, every start with three forward contacts must have a three-gap contact, hence this pattern.

Call such a start a **surplus**. The directions at $X$ are row 2 of 2045, so the unit direction $XY$ is first in positive angle from the outward radial ray. The direction of $XW$ is last: its target is at distance $d$ from $Y$ whereas $Z$ is at distance one. Thus the turn from $XY$ to $XW$ is positive $72^\circ$ (both are on the same open side). In coordinates obtained by **translation and rotation only**, with $XW$ horizontal to the right, set $C=\cos72^\circ$, $S_1=\sin72^\circ$. We have
$$
 X=(0,0),\quad Y=(C,-S_1),\quad Z=(1+C,-S_1),\quad W=(1+2C,0).
                                                               \tag{2}
$$
Since $W$ is forward of $X$ about $O$, the center $O$ is above this axis. Both $Y$ and $Z$ have radius greater than $r+.6$: apply the last opening bound of 2050 (2) at $X$ and at $W$ on the reverse side, using $\cos72^\circ<.31$ (the strict inequality in the bound excludes even exact $72^\circ$).

## 2. Population and packing

Let $p$ count surplus starts. Let $f$ be the sum over all starts of their deficits below two forward contacts (zero if at least two). The two nonrare counts give
$$
                 2N+p-f\ge 2n+2,\qquad p-f\ge2.             \tag{3}
$$
In particular there are at least two distinct surplus starts.

For a unit chord spanning two gaps we have an equilateral triangle by 2050 §3, since the comparison there only requires $d>1.30$. We recall its coordinates with respect to $O$, oriented along the outward height of the triangle:
$$
                    (x,v\pm1/2),\quad(x+c,v),
 \qquad 0\le v<1/2,\quad \sqrt{r^2-1/4}\le x\le r .
$$
The lower endpoint and apex imply
$$
 \frac{v^2}{2(r+c)}\le r-x
            \le \frac{(1/2-v)^2}{r+\sqrt{r^2-1/4}}.
$$
For $r\ge1.28$ the ratio $2(r+c)/(r+\sqrt{r^2-1/4})$ is below $1.8$ (divide by $r$ and check at $1.28$). Thus $v<.29$. The minor angle between the endpoints, using cross and dot products, is at least
$$
                    E(r)=\arctan\frac{r}{r^2-.16},
$$
since their dot product $x^2+v^2-1/4$ is positive and at most $x^2-.16$, their absolute cross product is $x$, and $x/(x^2-.16)$ decreases.

The directed widths of the $N$ intervals of two consecutive gaps sum to $4\pi$. If such a pair is unit then the two-gap interval itself is minor (its complement has more than two gaps), so its width is at least $E(r)$. Two such starts cannot be consecutive. Every other interval has width at least $B_d$. The following lower bounds are certified in §5:
$$
\begin{array}{c|cc}
 & E(r) & B_d\\\hline
 r\le 1.51 & .618 & .694\\
 r\le 2.67 & .365 & .448
\end{array}
$$
If $r\le1.51$, there is no center, hence $N\ge19$. At $N=19$, nine skipped-unit starts would leave exactly one adjacent pair of nonunit starts around the cycle: there are ten nonunit starts and every unit start is isolated. But each surplus in (3) provides such a pair ($XZ,YW$) with a different initial index. Hence there are at most eight skipped-unit starts. This gives $4\pi\ge8(.618)+11(.694)>88/7$. For $N\ge20$, ten disjoint pairs of successive starts already give $4\pi\ge10(.618+.694)>88/7$. Therefore
$$
                             r>1.51 .
$$
Likewise, if $r\le2.67$ we get $N\le30$: for $N\ge31$ there are at most $\lfloor N/2\rfloor$ skipped-unit starts and the lower sum is at least $15(.365)+16(.448)>88/7$. In particular $r\le2.67$ will imply $n\le31$.

## 3. Two copies of an extended frame

Call a site **high** if its radius is at least $r+.4$. For high pins the angular opening on one side, measured at the pin from its outward ray, is strictly below $72^\circ$ for lengths $(1,d)$ in that order, and below $36^\circ$ for $(d,d)$, by §5. Two $d$ contacts on one side thus cannot occur, since their targets would be less than one apart. In particular a high site cannot be a surplus. Nor can a high site start a unit skip: in the triangle coordinates its base radii are at most $\sqrt{r^2+1}<r+.4$.

It follows that a high site with at least two forward contacts starts two successive unit steps with a $d$ diagonal. Indeed, a three-gap contact would give a surplus, so the contacts are at the first two successors. The second is not a unit skip, hence is at $d$, and the first must therefore be at one. Their mutual angle at the pin is below $72^\circ$ by the high opening test in order $(1,d)$, or by the $60^\circ$ bound for $(d,1)$ in 2045. So their distance is below $d$ by the cosine rule, and must be one.

Partition the cyclic list at all the surplus starts, including the left but not the right start in each block. By (3), at least two blocks have **no deficits**. Take the initial $X$ of any such block. Its successors $Y,Z$ are high by §1, hence belong to this block. The two forward contacts from $Z$ force $WT=1$, $ZT=d$, where $T$ immediately follows $W$. Writing the first four positions as in (2), the unit step from $W$ to $T$ has direction either $0^\circ$ or $144^\circ$, since the previous step had direction $72^\circ$ and the turn has magnitude $72^\circ$. The center test of §5 rules out $144^\circ$, and gives that $T=W+(1,0)$ is high.

Let $U,V$ follow $T$. Whether $W$ lies in the block or starts the next one, it has at least two forward contacts. If $W$ starts the next block then $W,T,U,V$ are a pentagon window and give $TU=UV=1$, $TV=d$. If not, $T$ is high so it belongs to our block as well, giving the same three equalities from its two contacts. In either case $WU$ is $1$ or $d$: a surplus at $W$ includes this contact, and otherwise its two contacts are the first two successors. Consequently, the turns after $WT$ are
$$
          t\in\{\pm72^\circ,\pm120^\circ\},\qquad
          u\in\{\pm72^\circ\}.
$$
The center test of §5 permits only $(t,u)=(72^\circ,-72^\circ)$. In particular $W$ cannot be the next surplus, since its pentagon would have equal signed turns. The surviving seven-site frame
$$
 \mathcal H=(X,Y,Z,W,T,U,V),\quad
        T=W+(1,0),\quad U=T+(C,S_1),\quad V=U+(1,0)
$$
has
$$
                   r<2.67,\qquad |O-O_*|<1/8,\qquad
                   O_*=(.809,2.490)                           \tag{4}
$$
in its own coordinates. We have two such frames with distinct initial sites $X$, because the selected blocks have distinct starts. No other disjointness between the two frames is required.

## 4. Distinct distances from the frames

By (4) and §2, $n\le31$. If $L$ distinct distances occur, then
$$
           (L-1)(n+1)+1\le \binom n2 ,
$$
so $L\le\lfloor n/2\rfloor\le15$. This contradicts the two-frame test below, which forces at least sixteen distinct positive distances in every admissible placement.

Both frames have been read **counterclockwise**. Even if the set has a reflecting symmetry, clockwise readings are not the starts counted in (3). In (2) both $Y$'s are below the corresponding axes, with $O$ above, and both extensions have the same signed turns. Thus the placement in the first coordinate system of the second frame consists of the points
$$
                  O_*+b+Q(H-O_*),\qquad H\in\mathcal H ,
$$
where $Q$ is any rotation and $|b|<1/4$ by (4): the common center has coordinates $O_1,O_2$ in the two charts and $b=(O_1-O_*)-Q(O_2-O_*)$. An arbitrary reflected frame with the same labels would violate (2); reversed readings of a common window are not counted as two distinct starts. Overlaps of the two point sets, in any index pattern, are allowed except for coincidence of their first sites.

## 5. Integer certificate

Run `python3 -IB verify.py` with assertions enabled, and compare stdout with `replay.txt`. No floating-point operations, fitted data or unstated search tolerance are used. Here are the enclosures and coverage details.

**Angular guards.** Use $1.618<d<1.619$. For (1), on each $.001$ interval in $1.28\le r\le3.25$, take $u,v$ the squared half-sines for $a,B_{1.618}$ at the upper radial endpoint. They satisfy $u<1/20,\ v<1/4$, so the corresponding sum of one angle and one half-angle is below $\pi/2$. Its sine
$$
              2\sqrt{u(1-u)(1-v)}+(1-2u)\sqrt v
$$
is checked to exceed $1.619/(2r_{\rm low})$, with radicals rounded down to multiples of $10^{-9}$. This proves (1). For the two rows of §2 take the indicated upper $r$ endpoints and the lower $d$ endpoint; $E(r)$ decreases since $r>.4$. Lower-bound $\arctan x$ by its eight-term alternating polynomial on $0<x<1$, and $\arcsin s$ by $s+s^3/6+3s^5/40$ there, using the lower-rounded sine.

For high openings at $X$, partition $r\in[1.51,3.25]$ and $|OX|-r\in[.4,.867]$ in closed steps of $.005$ truncated at each right endpoint. In each of 32,712 boxes use [2045 §2](../annular-two-rank-local-configurations-2045/theorem.md)'s upper cosine of the first ray and lower cosine of the last, permitting the entire $d$ interval for either length where needed. The upper first bound takes the largest target radius $r+.867$, largest $r$, and smallest height offset of $X$ and edge length; the lower last takes target radius $r$, smallest $r$, and all corners in the offset and last length. The same sign-aware squaring gives lower bounds $.31$ for the cosine of the $(1,d)$ opening and $.81$ for $(d,d)$, strictly above $\cos72^\circ$ and $\cos36^\circ$, respectively.

**Center test.** All plane coordinates are in units $1/M=10^{-6}$. The rounded values for $\cos72^\circ,\sin72^\circ,\sqrt3/2$ differ by less than one unit by the radical checks, using $C=(\sqrt5-1)/4$. Each site is enclosed with error 100 units per coordinate: a product of two approximate unit-direction coordinates differs by at most $2+1/M$ units from the true product, a rotation uses two such products and flooring per coordinate, and the displayed sites are sums of at most six steps with at most one such rotation in each step.

In the translated chart (2), the center is within $3.25+.867$ of $X$ and above the axis. Cover by the square of half-width $8192000$ centered at $(0,8192000)$ in integer units. At every square of half-width $h$ compute each integer distance $q$ from the box center to the approximate site by flooring the Euclidean norm. Its true radius lies between $q-(2h+200)$ and $q+1+(2h+200)$. Therefore $r$ lies in the intersection of $[1510000,3250000]$ with
$$
      [\max(\text{lower radii})-866026,\ \min(\text{upper radii})].
$$
This remains true when the minimum is attained outside the window. Reject only empty intersections. For the alternative fifth point at $144^\circ$ every box rejects; for the horizontal continuation a box is also finished when the lower bound on the radius of $T$ exceeds the upper bound on $r$ by more than $400000$. Similarly all seven-site boxes must reject except for the specified turns, where a box may finish by verifying both inequalities of (4) with upper bounds (including $2h+1$ on top of the floored central norm). Any box not finished is replaced by its four closed half-width subsquares, requiring exact integral halving. The counts in the transcript are boxes visited and boxes finished by the positive bounds, not counts of configurations.

**Two-frame test.** Work in the same units. Cover $b$ by the square with coordinate half-width $2^{18}>250000$. Put $K=2^{20}$. Cover all rotations by the two unit complex numbers
$$
     Q=\pm\frac{K^2-t^2+2iKt}{K^2+t^2},\qquad -K\le t\le K .
$$
The parameter is continuous; the two half-circles include the seams. Its derivative has norm at most $2/K$. All frame sites have distance less than $4M$ from $O_*$ by direct integer bounds. For half-widths $w$ in $t$ and $h$ in both translation coordinates, evaluate the transformed point at the box center, using the approximate sites, flooring each coordinate. For each cross pair use an interval about the resulting floored norm with error
$$
                      405+2h+\lfloor 8Mw/K\rfloor .
$$
Indeed the two site errors contribute at most 400 in Euclidean norm together, the rotation variation at most $8Mw/K$, translation at most $2h$, coordinate floors less than two and norm floor less than one, leaving room for the downward rounding of the variation term. The internal distances in the first copy need only errors $-400,+401$ about floored norms.

A box is eliminated if:

1. A cross interval has upper bound below one (in physical units) and is strictly positive, **or** is for the two distinct initial sites and has upper bound below one.
2. A cross interval lies strictly between one and $1.618033<d$.
3. At least sixteen realized pair distances have pairwise disjoint strictly positive intervals. The checker sorts these intervals by increasing upper endpoint and adds the next one only if its lower endpoint strictly exceeds the previous selected upper endpoint.

Zero-containing intervals for any other cross pair make no contribution to the count and never cause a rejection. All distances counted are actual pairs, not presumed completions of a pentagon. Any surviving box is split in the rotation coordinate if $4w\ge h$, otherwise in both translation coordinates. Every split halves the corresponding power-of-two half-widths with exact integral centers and covers the closed parent box. Both rotation charts close with no unclassified boxes. The four counts per chart record subdivisions and the three elimination tests in order. This completes the certificate and the proof.
