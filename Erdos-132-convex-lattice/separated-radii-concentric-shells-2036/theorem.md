# Two rare lengths on concentric circles of separated radii

**Theorem.** Take nonempty finite sets $A,B$ on concentric circles of radii $1,t$ respectively, with
$$
                          0<t\le\sqrt3-1.
$$
The common center may also be included. Write $a=|A|$, $b=|B|$ and $n=a+b+\epsilon$ with $\epsilon\in\{0,1\}$ according to this choice. If $n\ge5$, there are at least two distinct positive distances, each attained by at most $n$ unordered pairs.

There is no hypothesis on relative populations or angular spacings. This is a separated-radii case of [Erdős–Pach #132](https://www.erdosproblems.com/132). The argument uses the [unique-diameter theorem, 1930](../unique-diameter-two-rare-distances-1930/theorem.md), and [2027](../torsion-concentric-shell-2027/theorem.md) when the more numerous shell lies on a rotated regular grid. For $5\le n\le18$ use the general planar results with their stated classification and finite-certificate inputs as listed in 2027 §6. We prove the remaining range without a geometric search. All angles in the proof are given in degrees.

## 1. A minimum step and a length missing from the inner shell

Assume $n\ge19$. Call a realized length rare at multiplicity at most $n$. The diameter is rare: each oriented diametral pair uniquely attains the extreme projections in its direction, so appears on an open interval of directions. The maximizing and minimizing vertices of the convex hull together change at most $2n$ times per turn; thus there are at most $2n$ oriented diameter pairs. A collinear set is immediate.

Suppose the diameter is the sole rare length. By 1930 there are at least two diametral pairs. Hence the number $L$ of distinct positive lengths satisfies
$$
       (L-1)(n+1)+2\le {n\choose2},\qquad
       L\le\left\lfloor\frac{n-1}{2}\right\rfloor .              \tag{1}
$$
In particular the even case $L=n/2$ is excluded. At a fixed positive length the within-shell pairs number at most $a+b$ by circle intersection. Every nondiameter length therefore has either a mixed pair (one site of each shell) or a center pair.

Let $m$ denote the minimum distance. Since mixed pairs exist and have length at least $1-t$, we have $m\ge1-t$ without the center and $m\ge\min(t,1-t)$ with it. In the latter case $t<1/3$ is impossible. Indeed then $m=t$, forcing inner separations at least $60^\circ$, so $b\le6$ and $a\ge12$. The outer pairs at $t$ form a matching. If a site had two such neighbors their mutual chord would have length $2t\sqrt{1-t^2/4}$ strictly between $t$ and $1-t$. This cannot be the diameter, a mixed length or a center length. Thus the center distance $t$ receives at most $b+b+a/2\le n$ pairs, another rare length.

We consequently have $m\ge 2-\sqrt3>\pi/12$ in all remaining cases. A chord of length $m$ or greater on either shell subtends a minor angle **strictly greater than** $15^\circ$, since even the unit chord at $15^\circ$ is shorter than $\pi/12$. For example $2-\sqrt3>\pi/12$ follows from $\sqrt3<26/15$ and $\pi<22/7$.

There is some mixed length **greater than** $2t$. Otherwise combine the angles of $A$ and the angles of $B$ rotated by $180^\circ$, using two colors. Every cross-color separation $\omega$ would obey
$$
          1+t^2+2t\cos\omega\le4t^2,\qquad
          \cos\omega\le(3t^2-1)/(2t)<1/2.
$$
The last expression before $1/2$ increases with $t$ and is below $1/2$ at $\sqrt3-1$ since $12<7\sqrt3$. Thus the two colors are disjoint and every cross-color gap exceeds $60^\circ$. In the cyclic order at least two gaps change color; all others exceed $15^\circ$. As $a+b\ge18$, their sum would exceed $2\cdot60^\circ+16\cdot15^\circ=360^\circ$.

Let $U,V$ be the angle sets of $A,B$ in $\mathbb T=\mathbb R/(360\mathbb Z)$. Writing $S=|V-V|$, the missing length just proved gives
$$
                       S\le 2(L-1)+1=2L-1,                    \tag{2}
$$
including zero and allowing two signs for every inner chord.

## 2. At most eight outer sites

An outer chord with minor angle greater than $120^\circ$ has length greater than $\sqrt3\ge1+t$, hence must be the diameter. The same conclusion holds at exactly $120^\circ$: only when $t=\sqrt3-1$ could this be mixed, and then only opposite rays contribute. Even in that case there are at most $a$ outer pairs and $\min(a,b)$ mixed pairs, with no inner or center pair at this length. Thus it is rare.

If all outer angles are at most $120^\circ$ in minor separation, put one at zero. All are then in $[-120,120]$. The span is either at most $120$ or exactly $240$; in the latter case both endpoints are present and only zero can lie strictly between them. The $15^\circ$ separation bound gives $a\le8$ in either case.

Otherwise choose a diameter at angles $0,\beta$ with $120<\beta\le180$. There are at most two extra positions that could also give diameter pairs with these endpoints:
$$
                  P=2\beta,\qquad Q=360-\beta\pmod{360}.
$$
Count only those that are occupied and different from the original endpoints. Every remaining site has separation strictly less than $120$ from both endpoints, so belongs to one of the open intervals
$$
             C=(\beta-120,120),\qquad E=(240,\beta+120).
$$
If both are occupied, all cross-interval chords have minor angle greater than $120$ and so are diameters. A pin on the circle has at most two partners at one length, giving at most two sites in each interval. If only $E$ is occupied, its width $\beta-120\le60$ permits at most four sites. Either way $a\le8$.

It remains to consider only $C$, possibly empty. With neither extra present the diameter would be unique: $C$ has width less than $120$ and all non-outer pairs have length at most $\sqrt3$. Thus, after reflection interchanging the endpoints if necessary, $P$ is present and $\beta<180$. For any $u\in C$ the positive difference $2\beta-u$ exceeds $\beta$ and is less than $360$. Its minor separation is either $\beta$ or less than $120$, whence
$$
                 u=3\beta-360 \quad\text{or}\quad u<2\beta-240.
$$
The latter interval inside $C$ has width at most $\beta-120<60$, so contributes at most four sites. With just one extra, $a\le2+1+1+4=8$. If both extras are present their separation $3\beta-360\in(0,180)$ is not $\beta$, so it is below $120$. Now $\beta<160$ and the latter interval has width less than $40$, hence at most three sites. Again $a\le2+2+1+3=8$.

## 3. Ordering the torsion fibers

We have $b\ge10>a$. If all of $V$ lies in one coset of the torsion subgroup $H$ (angles rational in turns), 2027 applies to this more numerous shell. Otherwise let the $k\ge2$ distinct images of $V$ in $\mathbb T/H$ be ordered increasingly, and let the corresponding fibers be $V_1,\ldots,V_k$ of sizes $b_1,\ldots,b_k$, with $R=\max b_i$. This uses only a translation-invariant order on the subgroup generated by the images: divide angles by $360$ to work in $\mathbb R/\mathbb Q$, a rational vector space, and order the finite-dimensional span lexicographically in a basis.

The zero fiber of $V-V$ contains at least $R$ residues. For each $j>1$, $V_j-V_1$ lies in a distinct positive fiber with at least $\max(b_j,b_1)$ residues; the negatives contribute equally. Therefore
$$
   S\ge R+2(b-b_1),\qquad S\ge R+2(k-1)b_1 .
$$
Eliminating $b_1$,
$$
      S\ge R+2(1-1/k)b\ge (2-1/k)b.
$$
But by (1), (2) and $a\le8$,
$$
              S\le2\lfloor(b+8)/2\rfloor-1\le b+7.             \tag{3}
$$
For $k\ge3$ this requires $b\le10.5$, so $b=10$ and then $k=3$ (already $k=4$ gives $17.5>17$). But $R\ge4$ gives $S\ge4+40/3>17$. Thus $k=2$.

Now $S\ge3R\ge3\lceil b/2\rceil$. Odd $b\ge11$ is impossible since (3) then gives $S\le b+6$. Even $b$ must be $10,12$ or $14$, with $R=b/2$ in each case since $3(b/2+1)>b+7$. Put $r=R$, so $5\le r\le7$. Also $a=8$: if $a\le7$, then $n\le b+8$ and (1)–(2) give $S\le b+5$, forcing $b\le10$ and $n\le18$.

The two fibers must both be full cosets of the same order-$r$ subgroup $G$ of the circle. To see this, set
$$
 d=|V_2-V_1|,\qquad e=|(V_1-V_1)\cup(V_2-V_2)|.
$$
Then $e,d\ge r$ and $e+2d=S\le 3r+2$. If $d=r$, every translate $V_2-v$ for $v\in V_1$ is identical. The stabilizer of $V_2$ thus has at least $r$ elements from differences against a fixed $v$ and at most $r$ by acting on any one site of $V_2$. Both fibers are full cosets. If $d>r$, then $e=r$ and both self-difference sets have size $r$. Each fiber is therefore a full coset by the same translate argument with itself. The order-$r$ subgroup is unique, being the $r$th roots of unity in angular coordinates. This establishes the assertion without any assumed periodicity of the two fibers.

## 4. The outer residue obstruction

Write $V=(v_1+G)\cup(v_2+G)$. The difference $v_2-v_1$ has infinite order modulo $G$, since the two torsion fibers are distinct. If $U$ occupies $q$ cosets modulo $G$, then $U-V$ contains at least $q+1$ full cosets: the occupied set translated by $-v_1$ cannot be invariant under the infinite-order shift $v_1-v_2$. But each mixed length has at most two angular residues, so
$$
                  (q+1)r\le |U-V|\le2L\le 2r+8 .
$$
Since $5\le r\le7$ and $a=8$, necessarily $q=2$.

The larger of these two portions of $U$ has at least four sites, more than $r/2$, so its differences fill $G$. The differences from one portion to the other fill a distinct translate of $G$, since the two sizes sum to $8>r$: after any prescribed shift between their cosets the two subsets must intersect. Each of these two full regular $r$-grids of differences has an angle within $180/r$ degrees of $180$, hence a minor angle at least $180-180/r>120$. These minor angles are distinct because $G$ is closed under negation and the translate is disjoint from $G$. Both chords would have to be the diameter, which is impossible. This proves the theorem.

### Reproduction and limits

Run `python3 -IB verify.py` and compare with `replay.txt`. The checker tests the arc and arithmetic bounds, finite quotient models and actual cyclic subset differences. The analytic proof does not extrapolate from those tests or require an angular mesh for $S$. No conclusion for larger ratios is asserted here.
