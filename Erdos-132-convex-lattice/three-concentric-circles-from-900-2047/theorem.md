# Three concentric circles: equal-target rigidity and two rare distances

**Theorem.** Let $S$ consist of $n\ge900$ distinct points of the Euclidean plane. Suppose that for some $O$ the sites other than $O$ lie at **at most three distinct positive radii** from $O$. Then two different positive distances determined by $S$ each occur on at most $n$ unordered pairs.

The center is optional; there is no restriction on the radii, populations or angular spacing. This is a sufficient condition for [Erdős–Pach #132](https://www.erdosproblems.com/132). It does not address every smaller order on three circles or the unrestricted planar problem. For at most two positive radii use [the all-orders two-circle theorem](https://github.com/blakestone-x/math/blob/88e8ace7e3494f6730f4fbb7290f12f400843f0e/Erdos-132-convex-lattice/two-concentric-circles-all-orders-2041/theorem.md).

We use the following mechanism. If a distance has too many pairs, some point sees two targets at that distance on the same side of its radial line. For moderate distances in a narrow band of large radii, those two targets are close to one another. Their two radii and their mutual distance then put a finite bound on the original possible distances. We count the short data globally and apply the resulting bound in one crowded angular sector.

## 1. Normalization

Assume exactly three occupied radii $0<r_1<r_2<r_3=R$. Scale the minimum distance to $1$, let $\epsilon$ indicate the presence of $O$, and call a realized length **rare** if its multiplicity is at most $n$.

The diameter $D$ is rare. In the direction of any ordered diameter pair the minimizing and maximizing sites are unique (a tie would increase the distance to the opposite site). Hence each ordered pair occurs on an open interval of directions. The minimizing and maximizing hull vertices each change at most $n$ times per turn, giving at most $2n$ ordered pairs. For collinear sites the conclusion is immediate. Also $D>2$: otherwise disjoint open radius-$1/2$ disks about the sites fit inside a square of side $3$, requiring $n\le36/\pi$.

Suppose for contradiction that every length other than $D$ is nonrare. On one circle any fixed chord length has multiplicity at most the population, since the degree is at most two. Thus either there is a mixed minimum (the endpoints lie on distinct positive radii), or the center is present and $r_1=1$.

A circle of radius $u$ with at least two sites has population at most $2\pi u$, by arc length. In particular
$$
                  R\ge\frac{n-1}{6\pi}>47 .
$$

## 2. Two crowded-band cases

We rule out both of the following arrangements under the supposition of sole rarity:

* **Three active circles:** the three positive radii lie in $[r,r+3]$ with $r\ge44$, and both adjacent radial gaps are at most $2$.
* **Two active circles:** the top two radii lie in $[r,r+3]$ with $r\ge44$, and $r_1<2$.

In either case let $k$ denote the number of active circles. The center, if present, is not active. There are at most $14$ inactive sites, since a circle of radius below $2$ has at most $13$ sites (in fact at most $12$). The number of active sites is denoted by $N$. A distance between two active sites is called moderate when
$$
              6\le d\le
                \begin{cases}\sqrt 2\,r& (k=3),\\
                              3r/4& (k=2).
                \end{cases}                                    \tag{1}
$$
For $k=2$ no inactive site participates in any such length: inactive pairs have distance below $4$ and mixed active-inactive pairs have distance greater than $r-2$. For $k=3$ at most three lengths acquire center pairs.

### 2.1. The shape of two targets

Fix an active pin $P$ with $|OP|=p$ and two distinct active targets $X,Y$ at distance $d$ from $P$ in (1), on the same side of the line $OP$. They have distinct radii $u,v$: each radius gives at most one target on each side. In fact none of the targets can be collinear with $O,P$ since the radial difference is at most $3$ and the sum at least $2r$.

Write $\Delta=|u-v|$ and $z=|X-Y|$. Then
$$
                         \Delta\le z<1.55\,\Delta .              \tag{2}
$$
The lower bound is the reverse triangle inequality. For the upper, trace the unique same-side point $X_y$ with $|PX_y|=d$ and $|OX_y|=y$ as $y$ varies between $u$ and $v$. This is a smooth arc because $|y-p|<d<y+p$ throughout. If $\beta$ is the angle at $X_y$ in the triangle with $O,P$, then
$$
 \left|\cos\beta\right|
  =\left|\frac{y^2+d^2-p^2}{2yd}\right|
  \le \frac{d}{2r}+\frac{3(1+3/(2r))}{d}<.76.
$$
Indeed $|y-p|\le3$, and the bound is convex in $d$. Both endpoints $6,\sqrt2r$ give values below $.76$ already at $r=44$ and decrease thereafter. The derivative of radial distance with respect to arc length on this $d$-circle has absolute value $\sin\beta$, by projection of the unit tangent. Hence speed per unit change of $y$ is less than $1/\sqrt{1-.76^2}<1.55$, proving (2).

Call the unordered pair of positive target radii, together with $z$, a **signature**. Count only signatures actually produced by a moderate distance with two same-side targets. For a fixed signature and given pin radius $p$, at most two different lengths $d$ can have produced it. Indeed $O,X,Y$ are determined up to orthogonal transformations about $O$ by the radii and $z$, including the collinear case. The pin belongs to the perpendicular bisector of $XY$ and to the circle of radius $p$ about $O$. This gives at most two choices. Reflection produces the same distance options, not an extra factor. This argument bounds lengths, not the number of rotated occurrences.

### 2.2. Counting signatures

Let $S_*$ count the signatures. We show
$$
                       S_*\le22\ (k=3),\qquad S_*\le8\ (k=2).
                                                               \tag{3}
$$
We may assume there is a signature; then $D\ge6$ and every realized length up to $4.65$ is nonrare.

For an active pin of radius $p$ and targets on an active radius $y$, distance at most $b\le6$ requires minor angular separation at most
$$
      2\arcsin\frac{b}{2\sqrt{py}}.
$$
This follows by subtracting the squared radial difference in the cosine rule. Thus on either side of the pin ray the target arc has length at most
$$
          F(b)=\frac{b\sqrt{47/44}}{\sqrt{1-(b/88)^2}},
                                                               \tag{4}
$$
using $y/p\le47/44$, $p,y\ge44$ and $\arcsin t\le t/\sqrt{1-t^2}$. Direct squaring gives
$$
                  F(4.65)<5,\quad F(3.1)<3.5,\quad F(6)<7.
$$
Arc separations on each target circle are at least one. At $b=4.65$ the pin's own circle thus supplies at most eight other sites, and each other circle at most ten on the entire two-sided arc of length less than ten. At $b=3.1$ the corresponding bounds are six and seven, since the entire arc has length less than seven. In particular a target on the very same ray does not require an extra slot.

For $k=3$ this gives at most $28$ directed incidences per pin up to $4.65$ and $20$ up to $3.1$, or at most $14n$ and $10n$ unordered pairs respectively. The center supplies none. Since every realized length in question has more than $n$ pairs, there are at most $13$ and $9$ such lengths respectively. Now (2) gives $z<4.65$. It permits at most two radial pairs for the same $z$: the largest of the three radial differences is at least twice the smallest, so their intervals in (2) are disjoint. If two pairs work then at least one is adjacent in radius order. Both adjacent radial gaps are at most $2$ in this case, so any repeated $z$ is below $3.1$, giving $S_*\le13+9$.

For $k=2$ only one radial pair is possible. Up to $4.65$ each active pin has at most $18$ neighbors. The $h=n-N\le14$ inactive sites contribute at most $\binom h2\le9h$ unordered pairs, and there are no short active-inactive pairs. Thus the total is at most $9n$, allowing at most eight labels. This proves (3).

### 2.3. A sector cannot fit

There are at most $2kS_*+k+1$ distinct moderate lengths. Discard the diameter and at most $k$ distances from the center to an active circle. Every remaining length has more than $n$ pairs, all active. It thus has an active pin of degree at least three, hence two same-side targets. The signature count and the two choices per pin radius give the bound.

Now fix a single active pin and look in **one** angular direction through a sector of width less than $\pi$ from its ray. For a moderate length $d$ occurring at $t_d$ targets there, the excess $t_d-1$ is at most $\binom{t_d}{2}$. Each such pair of targets gives a signature. At this fixed pin radius every signature allows at most two possible $d$; for fixed $d$ and signature there is at most one target pair on the chosen side, by uniqueness at each radius. This holds even if $d$ was previously among the exceptional lengths. Thus all excesses together are at most $2S_*$. In this sector the number of moderate targets is at most
$$
                           (2k+2)S_*+k+1 .                     \tag{5}
$$

Choose the sector width to be $5\pi/11$ for $k=3$ and $\pi/5$ for $k=2$. Every pair of active sites in such a sector lies below the upper bound in (1). Indeed the squared distance for angular width $\theta$ is at most
$$
                          9+2(r+3)^2(1-\cos\theta).
$$
For $5\pi/11$ the cosine is $\sin(\pi/22)>.14$ (use $\pi>3.14$ and $\sin t\ge t-t^3/6$ at $t=3.14/22$). For $\pi/5$ it is $(1+\sqrt5)/4>.8$. Substitution gives the claimed bounds at $r=44$ and hence for all larger $r$ after division by $r^2$.

By averaging over rotations there is a sector containing at least its fraction of the $N$ active sites. Start at the first occupied ray in it and fix any active pin there, allowing ties on that ray. All these sites lie in its one-sided sector. The sites at distance less than $6$, including the pin, number at most $7k$ by the one-sided bound (4). Combining with (3) and (5) gives
$$
\begin{array}{c|c|c}
 k&\text{sector population lower bound}&\text{sector population upper bound}\\\hline
 3& 5(n-1)/22&21+8\cdot22+4=201\\
 2& (n-14)/10&14+6\cdot8+3=65 .
\end{array}
$$
Both are contradictions for $n\ge900$. This finishes the two crowded-band cases.

## 3. Exhausting the radial gaps

Write $g=r_2-r_1$ and $h=R-r_2$.

**Both gaps below $2$.** Here $r_1>R-4>43$. No center pair is shortest. By §1 a mixed minimum exists, so at least one adjacent gap is at most $1$. Thus $R-r_1<3$ and $r_1>44$. Apply the three-active-circle case of §2.

**Both gaps at least $2$.** No mixed pair is shortest, so the center is present and $r_1=1$. The innermost circle has at most six sites, since it has angular spacings at least $\pi/3$. Let $e_i$ denote the within-circle shortest counts and $n_i$ the populations. The total shortest count is $\sum_i e_i+n_1>n$, giving
$$
                 \sum_i(n_i-e_i)\le n_1-2\le4.
$$
Each summand is nonnegative. On a circle of largest population $q\ge(n-1)/3$ there are at least $q-4>q/2$ unit chords. Hence some site has two unit neighbors there. Its radius $u$ is at least $q/(2\pi)>1$. These two neighbors have mutual distance $2\sqrt{1-1/(4u^2)}\in(1,2)$. No mixed pair realizes that length, nor any center pair, since $r_1=1$ and $r_2\ge3$. It is rare by the degree-two bound on each circle, and is below $D$.

**Just one gap at least $2$, and $r_1\ge2$.** Call the two circles on the closer side of the split the pair, and let $s$ be their total population. A mixed minimum must occur between these two circles. On this pair alone the minimum is therefore one, and divided by the smaller of their radii it is at most $1/2<2\sin(15^\circ)$.

We use the local conclusion of [2037, §§1–4](https://github.com/blakestone-x/math/blob/25279c4d97a49d11cb6332fb74d58626631d5930/Erdos-132-convex-lattice/two-shells-thirty-degree-shortest-2037/theorem.md): on two nonempty concentric circles with this strict ratio condition and no center there is a realized length in $[1,2)$ with at most $s$ pairs, after normalizing the minimum to one. This local assertion holds also if $s<12$: the order bound in that theorem is used only to distinguish the diameter via $D>2m$, not to obtain the short length. Explicitly, if the minimum is rare take it; otherwise the two-angle, three-angle and single-length tests of §1 are counts relative to $s$ itself, and the reductions and the two equalities in §§2–4 use only the ratio, those counts and the minimum separation. Singleton and two-site circles use the gap conventions there. Here the global $D>2$ is already known.

The third circle contributes at most its own population of within-circle pairs at the resulting length. Neither it nor the center can introduce any other pair there by the radial separations. Thus this short length remains rare globally.

**Just one gap at least $2$, and $r_1<2$.** If $g\ge2$ then $h<2$ and $r_2>R-2>45$. Apply the two-active-circle case of §2.

Otherwise $g<2$ and $r_2<4$. There are at most $13+26+1=40$ sites off the outer circle, by the circumference bound. Every outer chord must be at most $8$, belong to $[R-4,R+4]$, or be the diameter: any other such length would come only from the outer circle, making it rare. At an outer pin, chords at most $8$ use an arc length less than $9$ on each side, since $R>47$ and $2R\arcsin(4/R)\le8/\sqrt{1-(4/R)^2}<9$. They give at most $16$ other sites. On either side the arc coordinate $2R\arcsin(d/(2R))$ has derivative below $2$ for $R-4\le d\le R+4$, giving length less than $16$ and at most $16$ sites per side. The diameter contributes at most two more. The outer population is therefore at most $1+16+32+2=51$, again impossible.

These cases exhaust the possibilities and prove the theorem.

## Reproduction and scope

Run `python3 -IB verify.py` and compare standard output with `replay.txt`. The checker tests exact numerical inequalities and exercises the equal-target counts and reflections on rational coordinate data. It is not a search over configurations. The theorem uses the two-circle inputs indicated above, including the certified six-degree inequality used in 2037. The value $900$ is sufficient, not claimed sharp.
