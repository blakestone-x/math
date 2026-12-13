# Two rare lengths on a wider annular band

Let $S$ consist of $n\ge5$ distinct planar sites, with minimum positive distance $m$. Fix an origin $O$; it may itself be a site. Let all noncentral radii lie in $[r,R]$, where
$$
               R-r\le \frac{\sqrt3}2\,m.
$$
Call a positive realized length **rare** if at most $n$ unordered pairs have that length.

**Theorem.** If $r\ge13m/4$, then there are two distinct rare lengths. One can take the diameter and one of the two shortest distinct lengths.

**Corollary.** Under the width bound alone, the same conclusion holds for $n\ge47$, with no lower bound on the noncentral radii.

The number of occupied radii is arbitrary. This is a sufficient condition for [Erdős #132](https://www.erdosproblems.com/132). In contrast with a minimum-rarity result, the theorem allows the shortest length itself to occur more than $n$ times.

## 1. Two ranks and cyclic gaps

The diameter is always rare: as a directed axis turns once, there are at most $n$ changes each of maximizing and minimizing hull vertex, and each ordered diameter pair uniquely attains both extrema on an open interval of directions.

Normalize $m=1$ and take $r\ge13/4$. Write $c=\sqrt3/2$ and
$$
            x=1/r\le4/13,\qquad h=\sqrt{1+cx}.
$$
Take the full containing band $[r,r+c]$. Pairs at distance at least $p$, $1\le p\le2$, with both sites noncentral, have minor angle at least
$$
   B_p=2\arcsin\left(\frac{x}{2h}
                  \min\{p/h,\sqrt{p^2-c^2}\}\right).         \tag{1}
$$
Indeed if the radii differ by $\Delta\in[0,c]$, their product is at most $(r+c)(r+c-\Delta)$, so the sine squared of half the angle is at least
$$
                 \frac{p^2-\Delta^2}{4(r+c)(r+c-\Delta)}.
$$
The ratio is at least the smaller endpoint value: subtract that value times the denominator from the numerator to obtain a concave quadratic nonnegative at both ends. The endpoint values give (1). Conversely a pair at exactly $p$ has angle at most $A_p=2\arcsin(px/2)$ by the radii product lower bound $r^2$.

All noncentral directions are distinct, with every cyclic gap at least
$$
                 a=B_1=2\arcsin(x/(4h)).
$$
A pair of length at most two never uses the center. If the minimum itself is rare, the theorem follows since $n\ge5$ precludes all distances being equal. Suppose, then, that more than $n$ pairs realize one. The graph of unit distances contains a path of two edges with nonadjacent ends: otherwise each connected component is a clique (take a shortest path between nonadjacent vertices), hence has at most three vertices and at most as many edges as vertices. It follows that the next distinct length $d$ satisfies $1<d\le2$.

For a shortest chord the minor arc uses at most two gaps. Further, two shortest chords spanning two gaps each cannot share a gap, by [the skipped-apex lemma](../radial-band-shortest-triangles-2039/theorem.md): in each such triple the middle radius strictly exceeds both others, impossible on consecutive overlapping triples. Its width condition holds including equality, and any central site has distance at least $13/4$ from all others.

## 2. The angle comparison

We claim that if $A_d\ge3a$ then
$$
                              A_d-a<B_d.                      \tag{2}
$$
Here are direct rational bounds. Throughout this section $0<x\le4/13$. We have $h<1.126$ by $c<.867$. The assumption gives, by monotonicity of sine on $[0,\pi/2]$,
$$
         d\ge \frac2x\sin(3a/2)
           =\frac{3}{2h}-\frac{x^2}{8h^3}
           >\frac{3}{2(1.126)}-\frac{(4/13)^2}8>1.32 .      \tag{3}
$$
Taking the sine of the half-angle in (2) and dividing by $x/(2h)$ reduces it to
$$
        d\sqrt{1+cx-x^2/16}-\tfrac12\sqrt{1-d^2x^2/4}
                       < \min\{d/h,\sqrt{d^2-3/4}\}.         \tag{4}
$$
The left side is increasing in $x$, as $c-x/8>0$; neither right term increases. At $x=4/13$ one has $\sqrt{1+cx-x^2/16}<1.124$ by $c<.867$. Hence it suffices to compare
$$
              1.124d-\tfrac12\sqrt{1-4d^2/169}
        \quad\text{to}\quad
              d/1.126,\quad \sqrt{d^2-3/4}.
$$
The left side minus either right side is convex on $[1.32,2]$, since both displayed square-root functions are concave there (differentiate twice). At $d=1.32$ the left side is below $.995$ while both right terms exceed $.996$; at $d=2$ it is below $1.773$ while both right terms exceed $1.776$. These strict rational bounds follow by squaring positive quantities. Thus both comparisons hold on the whole interval. This proves (2).

## 3. The obstruction to three gaps

Suppose a pair at $d$ spans at least three gaps on its minor arc. This implies $A_d\ge3a$. Any proper subarc between two sites on this arc omits at least one actual gap. Its angle is at most $A_d-a$, strictly less than $B_d$ by (2). Consequently the two sites are at distance strictly below $d$, and hence exactly one.

Take the first four consecutive sites of the arc. The first and third, and the second and fourth, are thus two shortest pairs whose two-gap minor arcs share the middle gap, a contradiction. This proves that every pair at either of the first two lengths uses one or two cyclic gaps. Their total count is at most twice the number of noncentral sites, hence at most $2n$. At least one length is rare.

It remains to exclude the possibility that $d$ itself is the diameter under the assumption that the shortest length is nonrare.

## 4. The diameter and the population bound

If $d$ is the diameter, a central site is impossible and all directions are pairwise within $A_2=2\arcsin(1/r)<\pi/3$. They therefore lie in a single arc of that width: unwrap about any one direction in $[-A_2,A_2]$; the total span is less than $\pi$ and hence at most $A_2$. The extreme pair spans at least four gaps of the cyclic order along this arc. It has length one or $d$, contrary to §§1–3. This completes the proof of the theorem for every stated order.

Finally suppose $n\ge47$. Even if the given band starts at a lower radius, take $r_0$ equal to the smallest actual noncentral radius. If $r_0<13/4$, the same product argument (1) for $p=1$ gives a contradiction directly, without any inverse sine at small $r_0$: for a noncentral pair of radii difference $\Delta\le c$,
$$
 \sin^2(\theta/2)\ge
 \frac{1-\Delta^2}{4(r_0+c)(r_0+c-\Delta)}
 \ \ge\ \min\left\{\frac{1}{4(r_0+c)^2},\frac{1}{16r_0(r_0+c)}\right\}.
$$
Both endpoint terms decrease with $r_0$. At $r_0=13/4$ the smaller is the second, whose square root is greater than $\pi/46$ since
$$
           16(13/4)(13/4+.867)(22/7)^2<46^2 .
$$
Thus each cyclic gap is strictly greater than $2\pi/46$, impossible for at least $46$ noncentral sites. Therefore $r_0\ge13/4$ and the theorem applies.

**Arithmetic replay.** Run `python3 -IB verify.py` and compare stdout with `replay.txt`. This checks only the rational endpoint guards, not a geometric search.
