# Peak bounds with finite resistance at material interfaces

**27 December 2026 · Supplement to the plate calculation.** Use the same $32\times16$ rectangle, either material layout, uniform generation one, and insulation on the other three edges. The bottom has either zero temperature or exchange coefficient 10 with exterior temperature zero. This argument treats the planar problem and therefore also its uniform extrusion with insulated broad faces.

Allow positive contact resistance at internal material interfaces, bounded by $R\le0.001$, and total resistive interface length at most $L=80$. On perfectly bonded segments impose continuity. Assume conductivity $k\ge1$. Write $[w]$ for the difference of the two traces in a fixed orientation and let $R_e$ be the actual resistance on each resistive segment. Use the broken energy

$$
 E(w)=\int_\Omega k|\nabla w|^2
 +\sum_e\int_e [w]^2/R_e
 +10\int_{y=0}w^2 .
$$

The last term is omitted for the zero-temperature bottom, where the trace vanishes. Gradients are taken separately on each material block. Let $u$ solve the weak conduction equation for this energy and suppose a trial $U$ satisfies $E(u-U)\le\delta^2$, for instance by the complementary energy calculation. Both fields satisfy the same essential conditions.

**Claim.** For any patch $P$ of area greater than $1/512$, with extrema interpreted essentially,

$$
 \inf_P U-c\delta\le\sup_\Omega u
 \le\sup_\Omega U+c\delta+1/512,
 \qquad
 c=\begin{cases}
 3.1&\text{zero bottom temperature},\\
 4.3&\text{bottom exchange 10}.
 \end{cases}
$$

## 1. Two perimeter estimates

At area $A\le128$ the relative perimeter of a set in the entire rectangle is at least $\sqrt{2A}$. With a zero bottom trace, one may count the bottom edge by extending positive-level sets by zero below it, and the same bound applies up to area 512. For completeness, directional variations dominate the widths of the essential projections whenever the corresponding slices are nonempty and not full. If neither rows nor columns are full on a set of positive transverse measure, the product of the projection widths is at least $A$. The Euclidean norm of the directional variations is no larger than the perimeter. If there are full rows alone or full columns alone, the other direction gives at least 32 or 16, respectively. If both occur, the strip argument below applies up to half area. With the bottom counted, every nonempty column contributes at least one, so full rows give 32 and otherwise the projection proof suffices for all areas. These facts follow from slicing and apply to almost every level used below.

For $A\le1/2$ a stronger statement is available. **Omit all interface perimeter.** Partition the plate into rectangles using its physical material boundaries, with extra cuts if desired at the same integer coordinates. Every side has length at least one. In any such block of width $w$ and height $h$ write $B$ for the occupied area. With no full rows or columns use the two projections as before. With full rows alone or full columns alone the perpendicular variation is at least one. If both occur, let $p$ be the total height of full rows and $q$ the total width of full columns. Inclusion of both families of strips gives $(w-q)(h-p)\ge wh-B\ge B$. Squared relative perimeter is at least $(w-q)^2+(h-p)^2\ge2B$. Summing the separate lower bounds $\sqrt{2B}$ gives at least $\sqrt{2A}$.

## 2. Halving levels with a jump term

Set $f=|u-U|$. Suppose at level $s\ge0$ the superlevel area is at most $a$, and at $t>s$ it is at least $a/2$. Define the band truncation $v=\min((f-s)_+,t-s)$. Use coarea separately inside the blocks, adding the variation $\sum_e\int_e|[v]|$ for levels crossing a resistive interface. Indeed, at each interface point the measure of levels in the band separating the two traces equals the absolute clipped jump. This is also the piecewise Sobolev form of the coarea identity. For the zero-temperature case the zero extension across the bottom adds no variation.

If $a>1/2$, within the global area range in §1, coarea and Cauchy–Schwarz give

$$
 (t-s)\sqrt a\le \int_{s<f<t}|\nabla f|+\sum_e\int_e|[v]|
 \le\sqrt{a/2+RL}\,\sqrt{B_{s,t}},
$$

where $B_{s,t}=\int_{s<f<t}k|\nabla f|^2+\sum_e\int_e[v]^2/R_e$. The band area is at most $a/2$. When $a\le1/2$ use the local perimeter estimate and the same inequality with $RL$ replaced by zero.

Take the first new level with superlevel area at most $a/2$. The inequality applies by approaching that level from below, with no cost for a zero increment. Repeating produces disjoint value bands. Their $B_{s,t}$ sum to at most $\delta^2$. For the jump part, all differences of the clipped traces at a fixed interface point have the same sign across the bands. The sum of their absolute values is bounded by $|[f]|\le|[u-U]|$, so the sum of their squares is at most $[u-U]^2$.

With a zero-temperature bottom start at level zero and area 512. After 18 halvings the exceptional area is at most $1/512$. Summing the level increments by Cauchy–Schwarz costs at most $\delta\sqrt{9+2RL}<3.1\delta$ for $\delta>0$, since $\sum_{a>1/2}1/a<2$ over the dyadic sequence.

With bottom exchange, almost every vertical line crosses at most three resistive interfaces in either layout. Integrating a piecewise Sobolev function $w$ up the vertical line and applying weighted Cauchy–Schwarz to its derivative and jumps gives

$$
 |w(x,y)|^2\le 2|w(x,0)|^2+
 2(y+3R)\left(\int_0^{16}k|\partial_y w|^2\,dy'+
 \sum_{\text{crossings}}[w]^2/R_e\right).
$$

Integrate over the rectangle. The crossings here are horizontal interfaces, so integration over $x$ uses their actual length measure. Thus $\|w\|_2^2\le(256+96R) E(w)$. Start at height $\sqrt{2+3R/4}\,\delta$ and area 128 by Chebyshev. The next 16 halvings reach $1/512$ at total height at most

$$
 \left(\sqrt{2+3R/4}+\sqrt{8+2RL}\right)\delta\le 4.3\delta .
$$

## 3. From small area to the true peak

Outside an exceptional set of area at most $1/512$, the error is at most $c\delta$. This already proves the lower bound and gives an upper level $\sup U+c\delta$ with at most that exceptional area. For the upper bound continue with $u$ itself, starting at that level (or zero if larger). The physical solution is nonnegative by the negative-part test. In the case of a negative starting upper level, nonnegativity would contradict the exceptional-area bound.

Use $v=\min((u-s)_+,t-s)$ as a weak test at the new levels. The contact terms are nonnegative because $[u][v]\ge0$ and $R_e>0$. The bottom exchange is nonnegative as well. Hence $\int_{s<u<t} k|\nabla u|^2\le(t-s)a$. The small-area perimeter bound discards every jump, so $(t-s)^2a\le(a/2)(t-s)a$. Each halving adds at most $a/2$ and the geometric series adds at most $1/512$. This proves the claim.
