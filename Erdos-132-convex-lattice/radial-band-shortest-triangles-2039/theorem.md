# Shortest chords in a radial band: disjoint gaps and equilateral witnesses

**Theorem.** Let $S$ be a finite planar set of $n\ge5$ distinct sites, let $m$ be its minimum distance, and fix a point $O$. Write $\epsilon=1$ if $O\in S$ and $0$ otherwise, and $N=n-\epsilon$. Assume the noncentral sites have radii in $[r,R]$ about $O$, where
$$
          r\ge m,\qquad R-r\le(\sqrt3/2)m ,
$$
and if $\epsilon=1$ assume $r>m$. Let $M$ be the number of unordered pairs at distance $m$.

All noncentral directions are distinct. In their cyclic order every shortest pair is either consecutive or skips exactly one site on its minor arc. In the latter case, the skipped site is at radius strictly greater than both endpoints, and at least
$$
                  \sqrt{r^2-m^2/4}+(\sqrt3/2)m .
$$
Distinct skipped arcs use disjoint sets of cyclic gaps. In particular
$$
                    M\le N+\lfloor N/2\rfloor ,
$$
and at least $\max(0,M-N)$ actual equilateral triangles of side $m$ occur on consecutive triples, with their middle sites at the indicated high radii and with their two-gap interiors disjoint.

Consequently, if there are at most $\epsilon$ such triangles then the shortest distance is rare (multiplicity $\le n$) and the two-rare-distances assertion of [Erdős #132](https://www.erdosproblems.com/132) holds. The structural conclusion alone does **not** settle cases with many triangles. No bound on the number of different radii is required.

## 1. Short arcs have at most two gaps

A pair of radii $x,y\in[r,R]$ requires at least the minor angle
$$
            F(x,y)=2\arcsin\sqrt{\frac{m^2-(x-y)^2}{4xy}}
$$
by the cosine rule, with equality exactly at distance $m$. In particular $F>0$. Put $u=m/(2r)\in(0,1/2]$, $c=(R-r)/m$, and
$$
            K=\min\{(r/R)^2,\ (1-c^2)r/R\}.
$$
Then $2\arcsin(\sqrt K u)\le F(x,y)\le2\arcsin u$. Indeed for $\Delta=|x-y|$ one has $xy\le R(R-\Delta)$. The concave quadratic
$$
             m^2-\Delta^2-4Ku^2R(R-\Delta)
$$
is nonnegative at $\Delta=0,R-r$ by the two bounds defining $K$, so throughout. The upper bound on $F$ follows from $xy\ge r^2$.

As $R/r\le 1+c$, we have $1\ge K\ge1-\sqrt3/2$: the first branch is at least $(1+\sqrt3/2)^{-2}>1/4$, and the second is at least $1-c$. Thus
$$
     3\arcsin(\sqrt K u)>\arcsin u .
$$
In fact the left angle is at most $\pi/2$, and the ratio of its sine to $u$ is $\sqrt K(3-4Ku^2)\ge\sqrt K(3-K)>1$. For the strict inequality, $K(3-K)^2$ is increasing up to $K=1$ and is already greater than $1$ at $K=1-\sqrt3/2$ (its value there is $7/4-3\sqrt3/8$). This is strict even at the stated band-width equality.

No pair involving the center is shortest under the assumptions. Every shortest pair has a unique minor arc, of length at most $2\arcsin u\le\pi/3$, containing fewer than three gaps by the strict comparison. Thus a nonconsecutive shortest chord skips exactly one site.

## 2. The skipped site is high

Write $x\le y$ for the endpoint radii and $w$ for the skipped radius. Then
$$
                    F(x,w)+F(y,w)\le F(x,y).                 \tag{1}
$$
If $x\le w\le y$, then $F(x,w)\ge F(x,y)$ by the formula for $F$ since $w-x\le y-x$ and $w\le y$, impossible.

For any radius $s$ in the band put $h_s=\sqrt{s^2-m^2/4}$. The following comparison is exact:
$$
 m^2-(s-w)^2-4sw\sin^2(F(s,s)/4)
                    =3m^2/4-(w-h_s)^2 .                    \tag{2}
$$
Positivity in (2) implies $F(s,w)>F(s,s)/2$. Also
$$
                 F(x,y)\le\tfrac12\big(F(x,x)+F(y,y)\big),  \tag{3}
$$
because $\sin(F(x,y)/2)\le m/(2\sqrt{xy})\le(m/(2x)+m/(2y))/2$ and arcsine is increasing and convex on $[0,1]$.

If $w<x$, then for both $s=x,y$ we have $h_s-w<s-w\le\sqrt3 m/2$ and $w-h_s<s-h_s\le(1-\sqrt3/2)m$. Thus (2) is positive at both endpoints, contradicting (1) by (3). The bound on $s-h_s$ uses that $s-h_s=m^2/(4(s+h_s))$ decreases for $s\ge m$.

We are left with $w>y$. If $w<h_x+\sqrt3 m/2$, then for $s=x,y$ we again have $|w-h_s|<\sqrt3 m/2$, impossible by the same argument. Hence $w\ge h_x+\sqrt3 m/2\ge h_r+\sqrt3 m/2$.

## 3. Counting and sharp examples

Two distinct two-gap minor arcs sharing a gap would be successive overlapping triples in the cyclic order. Each middle radius would then be strictly larger than the other, impossible. Thus if $f$ chords skip one site then $2f\le N$. Let $g$ count consecutive gaps whose endpoints are not at distance $m$. Then $M=N-g+f$. Each skipped chord whose two gaps are both shortest gives an actual equilateral triangle; the others each consume at least one of the $g$ gaps, with no repetition. There are therefore at least $f-g=M-N$ triangles of the claimed kind.

If at most $\epsilon$ such triangles occur, then $M\le N+\epsilon=n$. The diameter is also rare: in a turn of the projection axis there are at most $n$ changes each of maximizing and minimizing hull vertex, and every ordered diameter pair uniquely attains both extrema on some open interval of directions. The two distances are distinct for $n\ge5$.

For sharpness of the pair bound at infinitely many orders, take an inner regular $k$-gon, $k\ge6$, with radius $r$ and edge length $m=2r\sin(\pi/k)$. Place one site above each edge at its angular midpoint and radius $R=h_r+\sqrt3m/2$. These form an outer regular $k$-gon. We have $r\ge m$, $r<R<r+\sqrt3m/2$, and the center is absent. Each outer site is the external equilateral apex for the corresponding edge, and its two base vertices are the nearest inner directions. All outer chords exceed $m$ since $R>r$. The $k$ inner edges and $2k$ mixed pairs give $M=3k$ on $N=2k$ sites, with exactly $k$ two-gap ears. This is an extremal example for the shortest count, not a counterexample to two rare lengths.
