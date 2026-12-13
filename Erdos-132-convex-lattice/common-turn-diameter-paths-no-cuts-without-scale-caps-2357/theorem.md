# Common-turn diameter paths without scale or angle caps

Let $N$ distinct planar points have largest and second-largest
distinct distances $D>1$ and one. Suppose the entire diameter
graph apart from isolates is a path $P_0,\ldots,P_{L-1}$ in
graph order, $L\ge6$. Assume:

* the two-step chords all have the same length $z<1$;
* at least one three-step chord has length one;
* no pair of diameter isolates has length one (no cuts).

**Theorem.** Two distinct distances each occur on at most
$N$ unordered pairs. There are no further scale, turning-angle, seam
occupancy, minimum-distance or relative population assumptions.

This removes both numerical caps in [2351](https://github.com/blakestone-x/math/blob/9503734215a76fb1104f06649d35537356d6fe1a/Erdos-132-convex-lattice/common-turn-diameter-path-arbitrary-seams-no-cuts-2351/theorem.md). It does
not cover arbitrary paths, the absence of a three-step mark
or unit cuts. The main issues are the long even chord near
the angular wrap, active single contacts at the smaller
exceptional gap, and possible coincidences of lower labels.

## 1. What the active path forces

Use the coordinates of [2333](https://github.com/blakestone-x/math/blob/30f22a5fd706a619ae85b01a107706c01e355b64/Erdos-132-convex-lattice/common-turn-diameter-chain-distance-amplification-2333/theorem.md) §1, obtained before its
scale estimate. Diameter endpoints are strictly exposed, and
disjoint diameters cross by strict diagonal sums. Thus in each
four-site run the two triples have the same orientation.
The common two-step chord fixes the signed turn up to reflection.
Put
$$
 \theta=2\arcsin(z/(2D)),\quad \phi=\theta/2,\quad Q=\pi/\theta,
 \quad \rho=D/(2\cos\phi),\quad R=\rho^2 .
$$
The path sites have radius $\rho$ and phases $j(\pi-\theta)$
about the circumcenter, taken as the origin. In particular
the chords $s_j$ at step $j$ satisfy
$$
 \begin{aligned}
 s_j&=2\rho|\sin(j\phi)|\quad(j\text{ even}),\qquad
 s_j=2\rho|\cos(j\phi)|\quad(j\text{ odd}),\\
 1&=s_3=D(2\cos\theta-1),\quad z^2=D(D-1),\\
 \cos\theta&=(1+1/D)/2,\qquad R=D^3/(3D+1).
 \end{aligned}                                               \tag{1}
$$
Here $\theta<\pi/3$ by $z<1<D$, so the sign at step three
is positive. Now $z<1$ gives $D<(1+\sqrt5)/2$ and hence
$\cos\theta>\cos(\pi/5)$, so $Q>5$.

Let $e_*=2\lfloor(L-1)/2\rfloor$. For even $j=4,6,\ldots,e_*$
we have inductively $Q>j$, starting with $Q>5$. Because the
path is the entire active graph, $s_j\le1$, or equivalently
$\sin(j\phi)\le\cos(3\phi)$. This gives $Q\ge j+3$ and the
next induction step. Consequently
$$
 Q\ge\begin{cases} L+1 & L\ \text{even},\\
                   L+2 & L\ \text{odd}.
       \end{cases}                                          \tag{2}
$$
In both cases $Q\ge7$, so $\cos\theta\ge\cos(\pi/7)>9/10$
and $D<5/4$. For the strict cosine bound, the polynomial
$8x^3-4x^2-4x+1$ vanishes at $\cos(\pi/7)$ by the angle
formulas, is increasing on $[\sqrt3/2,1]$, and is negative
at $9/10$.

If $Q\ge L+4$ then $Q\ge10$ and
$\cos\theta\ge\cos(\pi/10)>53/56$ (square both sides).
Thus $D<28/25$ and $Q>L+7/2$, exactly sufficient for 2351.
If $L$ is even and $Q=L+1$, the increment $\pi-\theta$ is
the longest-chord step of a regular odd $Q$-gon. It generates
all $Q$ vertices as $(Q-1)/2$ is coprime to $Q$. The path
omits one vertex, so [2224](https://github.com/blakestone-x/math/blob/ca0d070b79a42cb3df27c51160fd61aa42c863af/Erdos-132-convex-lattice/regular-path-fourth-distance-rarity-2224/theorem.md) applies directly, including
arbitrary diameter isolates.

Write $g=Q-L$. The remaining cases are therefore precisely
$$
 1<g<4\quad(L\ \text{even}),\qquad
 2\le g<4\quad(L\ \text{odd}).                                \tag{3}
$$
The only odd integral $Q$ in these ranges correspond to $g=3$
and $g=2$, respectively.

## 2. Chords, unit arcs and actual counts

Write $\sigma=D-1$ and
$$
 t=\sqrt{D^2-z^2/4}-\sqrt{1-z^2/4},\qquad
 \gamma=1-t/\rho,\qquad X_j=\gamma P_j\quad(1\le j\le L-2).
$$
These $X_j$ are only potential junctions. The full model
consists of the path and all these points, **not** the other
original sites. Its mixed and junction-junction lengths at
index difference $j$ are
$$
 M_j^2=t^2+\gamma s_j^2,\qquad C_j=\gamma s_j,\qquad
 M_0=t,\quad M_1=1,\quad B=M_3,\quad E=C_1 .
$$
Indeed the chord $P_{j-1}P_{j+1}$ has midpoint
$-\cos\theta\,P_j$, so $X_j$ is the unit-circle intersection
toward $P_j$. Then $\gamma D^2=1-t^2$ and
$$
 E<B<1,\qquad B^2=D^{-2}+t^2(1-D^{-2}),\qquad
 B^2-E^2=(1+\gamma)t^2.
$$

Here are the comparisons needed at the wider scale. For
$2\le j\le L-1$ put
$$
 x_j=j\phi\ (j\ \text{even}),\qquad x_j=(Q-j)\phi\ (j\ \text{odd}).
$$
By (2), $2\phi\le x_j\le\pi/2-3\phi$ and $s_j=2\rho\sin x_j$.
Except for $j=3,e_*$ one has $s_j\le s_5$ since the even
indices then satisfy $Q-j\ge5$. Rationalization gives
$t<2\sigma/\sqrt3$ and
$\gamma>1-4\sigma/(\sqrt3 D)>1-4/(5\sqrt3)>0$.
Hence $\gamma^2>4/15>4\sigma/(3D)$, so
$t<\gamma z$. Since $(1-\gamma)z^2=2t\sigma\cos\phi>t^2$,
$$
 t<C_j<M_j<s_j\quad (2\le j\le L-1),\qquad
 s_5=1-2\sigma+\sigma^2/D<\gamma<E.                           \tag{4}
$$
The last comparison follows from
$D^2(\gamma-s_5)=2\sigma^2+\sigma^3-t^2>0$.
Formal slots in (4) need not all occur at the largest indices.

Let $e$ count extra active unit edges beyond the $L-3$
three-step pairs. Equality $s_{e_*}=1$ occurs only at
$Q=e_*+3$, so in (3) $e=1$ for odd $L$, $g=2$, and $e=0$
otherwise. In the former case $e_*=L-1$ is inaccessible as
a mixed index. Thus **every** mixed length below one is at
most $B$, with equality only at step three. All $C_j\le E$.

For $v>\rho$ write $K_v$ for the intersection of the radius-$v$
closed disks centered at the active sites. As in 2351 §1, the
farthest active centers of a nonzero point are those nearest its
antipodal direction. There is one positive circular arc per
center, each shorter than a semicircle by any other disk,
one junction per gap, and no triple contact. Listing the even
and odd phases gives $L-2$ seam gaps of width $2\theta$ with
unit junctions $X_j$. The remaining two gaps have half-widths
$$
 (b_1,b_2)=
 \begin{cases}
 ((g+1)\theta/2,(g+3)\theta/2)& L\ \text{even},\\
 ((g+2)\theta/2,(g+2)\theta/2)& L\ \text{odd}.
 \end{cases}
$$
Their four endpoints are the terminal supports
$P_0,P_1,P_{L-2},P_{L-1}$. In particular
$\theta<b_i\le\pi/2-3\theta/2$. For a gap of half-width $b$
the unit junction radius is
$r(b)=\sqrt{1-R\sin^2 b}-\rho\cos b$, strictly increasing
on $(0,\pi/2)$. For even $L$ and $g\ge3$ at most one
exceptional junction can be occupied: their directions are
opposite, $b_2\ge3\theta$, $r(3\theta)=\rho$ by $s_3=1$,
and $r(b_1)>1-\rho$.

Use $T$ for the occupied seam indices, $a=|T|$, $r=L-2-a$
for the number missing (distinct from the radius function),
$h\le2$ for the occupied exceptional unit junctions, $s$ for
the isolates with a single active unit support, and $i$ for
those with no unit support, called pins. All lie in $K_1$.
The diameter count is $L-1$, so take $\mu(1)>N$. No cuts
and the exact active units give
$$
 N=L+a+h+s+i,\quad
 \mu(1)=L-3+e+2(a+h)+s,\qquad i\le a+h+e-4.                   \tag{5}
$$
In particular $a\ge1$. Each occupied index reaches a path
endpoint at least three steps away, so the original third
length $d$ satisfies
$$
 d\ge B>1/D>\rho,\qquad 1-R<d^2 .
$$
Indeed $1/4<R<1/2$ by (1) and $1<D<5/4$, while
$1-R<1-D^2/4\le1/D^2$ by squaring $D^2-2$.
Let $u$ count active-active pairs at $d$. By (4) these can
only be at $e_*$, so
$$
 u+e\le2\ (L\ \text{even}),\qquad
 u+e\le1\ (L\ \text{odd}),\qquad
 u=0\ (L\ \text{even},\ g\ge3).                              \tag{6}
$$
For the last claim $Q-e_*\ge5$, hence $s_{e_*}\le s_5$.

## 3. Repricing the third distance at the wrap

We detail the transfer of 2351 §§2–3, since two exceptional
junctions can now occur and some terminal singles can have
two active partners at $d$. All counts use the original $d$.

The first three active directions have gaps
$\pi-\theta,\pi-\theta,2\theta$. Averaging unit-disk
inequalities with convex weights placing their centers at
zero gives $|Z|^2\le1-R$ for every isolate $Z$. Hence
$$
 |cP_j-Z|^2\le 1-(1-c^2)R\quad(0<c<1)
$$
by squared interpolation. The seam junction of $K_d$ is
$Y_j=\eta P_j$, with $d^2=f(\eta)=\eta D^2+(1-\eta)^2R$,
$0<\eta<1$. Put $x_0=(1-2R)/(D^2-2R)\in(0,1)$. Then
$f$ is increasing on $[0,1]$ and
$$
 D^{-2}-f(x_0)=(D-1)^2(1+D-D^2)/D^2>0.
$$
Thus $\eta>x_0$, and
$d^2-1+(1-\eta^2)R=2R-1+\eta(D^2-2R)>0$. Every $Y_j$,
even if virtual, is strictly within $d$ of every isolate.

Two bracketing points on a short unit or radius-$d$ arc,
both within $d$ of an isolate, put all intermediate points
strictly within $d$ of it: the radius-$d$ disk cuts the
circle in a short arc since its center differs from the
active center and the arc radius is at least $d$. All
actual isolate pairs are within $d$ by no cuts. Moreover
every $X_j$ with $2\le j\le L-3$ is strictly within $d$
of every isolate $Z$. If $P_jZ<1$ interpolate to $X_j$
between $P_j$ and zero using $P_jZ\le d$ and
$|Z|^2\le1-R<d^2$. Otherwise the arc at $P_j$ is bounded
by $X_{j-1},X_{j+1}$, both at $E<B$ from $X_j$, and
short-arc clipping applies regardless of occupancy.

Put $G^2=1-4\rho(1-\rho)\sin^2\theta$. At a terminal
support, write $\beta$ for the antipodal angular offset
toward the exceptional gap of half-width $b$, so
$-\theta<\beta<b$ for a single of radius $r(\beta)$.
The squared distances to the two neighboring centers,
respectively across the seam and exceptional gap, are
$$
 1-4\rho r(\beta)\sin\theta\sin(\theta+\beta),\qquad
 1-4\rho r(\beta)\sin b\sin(b-\beta).                         \tag{7}
$$
The first decreases strictly, equaling $G^2$ at zero and
$B^2$ at $\theta$; the latter uses $r(\theta)=\gamma\rho$
and angular offset $3\theta$. Thus $G>B$. On negative
offsets use
$r'/r=\rho\sin\beta/\sqrt{1-R\sin^2\beta}>-\tan|\beta|$
and $\cot(\theta+\beta)>\tan|\beta|$; on nonnegative
offsets use $\theta+b<\pi/2$. The second expression
increases strictly on $[0,b)$ by $r'/r<\cot(b-\beta)$,
using $r'/r<\tan\beta$ for $\beta>0$.

The only active sites at $d$ from a single can be the
two neighbors of its support: these give the closest
remaining antipodal directions and all non-support
distances are at most $d$. The two angular offsets
$2\theta+\beta,2b-\beta$ are less than $\pi$. A tie
therefore requires $\beta=b-\theta$, giving a possible
length below $G$, and at least $B$ only for $b\le2\theta$.
At $b=2\theta$ it is exactly $B$. At an exceptional unit
double the nearest non-supports are the next seam neighbors;
(7) at $\beta=b>\theta$ makes both distances below $B$.
At a nonterminal support both gaps have width $2\theta$:
the nearest non-support distance is at least $G$, with
equality only at offset zero. This follows also from
the increasing second expression of (7) with $b=\theta$
and $\beta$ the absolute offset. A tie requires offset zero.

Consequently:

* For $d\ge G$, at most $s+L-4$ active-single pairs occur
  at $d$; only nonterminal supports can contribute a bonus.
* For $B<d<G$ there are no nonterminal singles. Terminal
  singles require positive offset, so (7) gives at most
  eight active-single pairs in all. There are also at most
  $s+2$ such pairs for even $L$ and $s$ for odd $L$: only
  the two ends of a gap with $b<2\theta$ can give a bonus,
  once per end.
* For $d=B$ there are again no nonterminal singles and at
  most eight active-single pairs. At $b<2\theta$ none of
  the corresponding singles is possible: even the minimum
  of the larger of the two distances in (7), at the tie,
  exceeds $B$. This reduces eight to four for even $L$ and
  $g<3$. When $b=2\theta$ only the tie is possible, so
  at most one single per such terminal support exists.

Let $F$ count active-pin plus isolate-isolate pairs at $d$.
We claim
$$
 \begin{aligned}
 F&\le 2i+6-h &&(d\ge G),\\
 F&\le 2i+8-h,\quad F\le i+k+10-h &&(d<G),
 \end{aligned}                                               \tag{8}
$$
where $k$ counts actual pins at seam junctions of $K_d$.

For $d\ge G$, all $X_j$ including the outer two are strictly
within $d$ of every isolate by interpolation at $c=\gamma$:
$G^2>1-(1-\gamma^2)R$. Indeed
$4\sin^2\theta=(D-1)(3D+1)/D^2$ and
$1-\gamma=(D^2-1+t^2)/D^2$. It suffices that
$(D+1)(1+\gamma)>(1/\rho-1)(3D+1)$.
Using $\rho\ge D/2$ and
$\gamma>1-7(D-1)/(3D)$, the resulting lower estimate for
the difference times $D$ is $(D-1)(8D-1)/3>0$.
Hence the only nonpin isolates that can meet another
isolate at $d$ are the $h$ exceptional doubles and at
most $4-2h$ singles: only the extreme actual single toward
an unoccupied exceptional arc end can lack a bracket there.

For $d<G$, put $r_0=2-|T\cap\{1,L-2\}|$. Besides the
exceptional ends, a missing outer seam can expose a
single at only **one** of its incident centers: $X_1$
borders $P_0,P_2$, and $X_{L-2}$ borders $P_{L-3},P_{L-1}$,
with no singles on the nonterminal arcs. Thus at most
$4-2h+r_0$ singles, $h$ exceptional doubles and $2-r_0$
outer seam doubles are candidates, a total of $6-h$.
These counts allow both extreme singles if both ends of
one arc are unoccupied.

There are at most $i+k+2$ active-pin pairs: pins lie in
$K_d$ and only two exceptional junctions remain. The $k$
seam pins cannot meet any isolate at $d$. Isolate pairs
at $d$ are diameters on their participating sites, at most
the number of participating sites by the planar diameter bound
(2333 §6; collinear sets have at most one). Adding $i-k$
possible pins to the nonpin counts proves both bounds
with coefficient $2i$ in (8). For the other bound write
$y$ for the number of exceptional double pins and $i_0$
for pins with no active $d$ contact. There are exactly
$i-i_0+k+y$ active-pin pairs. On $K_d$ the strict seam
bound and clipping leave at most $4-2y$ pins with one
active contact that can meet another isolate at $d$,
again the extremes at unoccupied exceptional ends.
Adding these, $y$, $i_0$ and $6-h$ gives the last bound.

## 4. Population bounds or immediate rarity

Suppose $d>B$. The active-junction count at $d$ vanishes.
For $d\ge G$, (5), (6) and (8) give
$$
 \mu(d)-N\le u+2i+6-h+s+L-4-N\le u+e-2-h\le0.
$$
For $B<d<G$ the corresponding upper bound is
$u+e+4-h-L$ plus at most two for even $L$ only. This is
nonpositive except possibly at $L=6$. There, $e=0$ and
$i\le h-r$. Richness of $d$ and at most eight active-single
pairs imply
$$
                N\le 2+8+2i+8-h-1\le19-2r,\qquad r\le2.       \tag{9}
$$

Now suppose $d=B$ and $\mu(d)>N$. Write
$p=|T\cap\{1,2,L-3,L-2\}|$ and let $q$ equal one for even
$L$ and $g<3$, zero otherwise. At separation three the
actual mixed count is $2a-p$ (each of the four indicated
indices loses one direction). Therefore
$$
 \begin{aligned}
 N+1&\le u+2a-p+8-4q+2i+8-h,\\
 N&\le4L-5-3r+h+2e+u-4q,\\
 s&\le k+11-2h+u-4q.
 \end{aligned}                                               \tag{10}
$$
The second follows using (5) and $p\ge4-r$; for the third
replace $2i+8-h$ in the first by $i+k+10-h$.
These are original-site inequalities. In particular,
for non-odd-integral $Q$ we have
$N\le4L-2-3r$: for odd $L$, $e=0,u\le1$; for even $L$,
either $q=1$ or $g\ge3,u=0$. For $g=3$ and even $L$,
$h\le1$ further gives $N\le4L-4-3r$.

## 5. Counting the surviving low lengths

Let $b_0$ count distinct lengths below one on the full model.
The original sites supply at least
$$
                     b_0-r-\lfloor r/2\rfloor                \tag{11}
$$
such lengths by the slot argument of 2351 §5, which needs
only $a\ge1$. Indeed all active slots and $M_0$ survive.
From $\min T$ or $\max T$ toward the farther path end the
mixed steps reach at least $L-2-\lfloor r/2\rfloor$, since
$(\min T-1)+(L-2-\max T)\le r$. Pairing $X_{\min T}$
with all other occupied junctions gives $a-1$ distinct
positive index differences among $1,\ldots,L-3$, losing
at most $r$ slots including any loss of $C_1$. Each
vanished numerical value requires a different lost slot.
By 2333 §6, $b$ distinct lows are sufficient for rarity
when $N\le2b+4$, since $(b+1)(N+1)+(L-1)>\binom N2$
throughout that range.

For two bands $[C_j,s_j]$, $2\le j\le L-1$, the angle
separation test still holds. For $x<y$ among the $x_j$
with $y-x\ge2\phi$,
$$
 \frac{\sin x}{\sin y}\le\frac{\sin(y-2\phi)}{\sin y}
       \le\frac{\cos(5\phi)}{\cos(3\phi)}=s_5<\gamma.
$$
Here the middle ratio increases with $y$, and (4) applies.
Thus overlap requires opposite parities with $|j+k-Q|<2$.
The value $t$ is below every band, and $E=C_1$ can collide
only with a slot at $e_*$ by (4) and $C_3<E<M_3$.

### Non-odd-integral $Q$

The full slots are $s_j$ for $2\le j\le L-1$, $j\ne3$;
$M_j$ for $2\le j\le L-2$; $C_j$ for $1\le j\le L-3$;
and $t$. There are $3L-8$ before identifications. In each
list distinct indices give distinct values, as equal angles
across parities would require an odd integral $Q$.

For $L\ge14$, the derivative argument of 2333 §5 loses at
most six slots between bands, and at most one more for
$E$. To see the range explicitly, there are at most two
odd sums in $(Q-2,Q+2)$. For a fixed such sum the larger
angle has fixed parity and the angle difference $w$ is
fixed, $0<w<2\phi$. Divide the squared slots by $4R$ to
obtain, in decreasing order at angle $x$,
$$
 F_0(x)=\sin^2 x,\quad F_1(x)=t^2/(4R)+\gamma\sin^2 x,\quad
 F_2(x)=\gamma^2\sin^2 x .
$$
A collision requires $F_i(x+w)=F_j(x)$ with $i>j$, and
$\gamma\sin(x+w)\le\sin x$. The latter holds on an
interval by monotonicity of the sine ratio; there
$$
 \frac{F_i'(x+w)}{F_j'(x)}
 \le\frac{\cos(x+w)}{\cos x}<1.
$$
Thus each of three equations has at most one solution per
sum, and $x$ fixes the indices. This proves
$b_0\ge3L-15\ge2L-3$.

For $6\le L\le13$ the following finite polynomial certificate
gives **at most one** colliding pair overall. Put $x=1/D$,
$J=x^3+3x^2-1$. Squared slots divided by $D^2$ are
$$
 \begin{aligned}
 S_0&=0,\quad S_1=1,\quad S_{j+1}=2-(1+x)S_j-S_{j-1},\\
 s_j^2/D^2&=S_j,\qquad
 M_j^2/D^2=x^2+\gamma(S_j-1),\qquad
 C_j^2/D^2=(J-(1+x)\gamma)S_j .
 \end{aligned}
$$
Indeed the chord recurrence follows by applying cosine
addition to $j(\pi-\theta)$ using (1), and
$\gamma^2+(1+x)\gamma-J=0$ follows from
$1=\gamma D^2+(1-\gamma)^2R$.
For each candidate slot difference $A+B'\gamma$ form
the integral polynomial
$$
                   A^2-(1+x)AB'-J(B')^2 .
$$
At equality it must vanish, by multiplication by the
conjugate factor. Use every unordered pair from different
lists with opposite index parity and
$L-1<j+k<L+6$ by (3) and the overlap test. For $C_1$ use
all other-list slots at $e_*$ instead, with **no** sum test.
There is no test needed for $t$.

[The certificate](verify.py) uses integer polynomial arithmetic,
removing exact factors $x$ and $x^2+x-1$ repeatedly; neither
vanishes on $4/5<x<1$ since both are positive there. Each
norm is checked nonzero before stripping, and the gcd of its
remaining integer coefficients is divided out. Each resulting
polynomial is verified primitive and nonzero. Modulo $1,000,000,007$ all leading coefficients remain
nonzero and every pair has constant gcd. The modulus is
checked prime by trial division. By Gauss's lemma a nonconstant
common factor in characteristic zero could be taken primitive
integral and would remain nonconstant modulo this prime since
degrees do not drop. Thus two different pairs cannot collide
at the same parameter. The numbers of norms and pairwise
gcd tests in increasing $L$ are
$$
 (8,16,20,33,37,51,55,69),\qquad
 (28,120,190,528,666,1275,1485,2346).
$$
Run `python3 -IB verify.py | cmp - replay.txt` with assertions
to reproduce [the transcript](replay.txt). No root sampling
or numerical tolerance is used.

Thus $b_0\ge3L-9\ge2L-3$ for the small sizes too.
Together with (11) this covers $N\le4L-2-3r$ in (10),
and also (9) since $19-2r\le22-3r$ for $r\le2$.

## 6. Odd integral $Q$: the two remaining resonances

Write $J_*=(Q-1)/2$. The band test now gives either
disjoint bands or equal angles at indices summing to $Q$.
In the latter case all slots agree only within the same
list. Also $E$ is distinct from every band entry: the
only doubtful index $e_*$ has $s_{e_*}=1$ at $g=2$
and $s_{e_*}=s_5$ at $g=3$. Thus the count in 2333 §5
applies:
$$
 b_0=\sum_{j=1}^3\min(L-j,J_*)-2.
$$
Indeed every index above $J_*$ has partner $Q-j$ between
2 and $J_*$ in the same full list; count the active list
before removing the single **value** one, even when
$s_{e_*}=s_3$. The extra values $t,C_1$ are then added.
For even $L=6$, $Q=9$, this gives $b_0=9$, covering
both (9) and (10) by (11).

**Odd $L$, $g=2$.** Here $L\ge7$, $J_*=(L+1)/2\le L-3$
and $2b_0+4=3L+3$. Both exceptional half-widths are
$2\theta$, so $s\le4$ at $d=B$. With $e=1$ we get from (5)
$$
 N\le L+2a+2h+1\le3L+1-2r.
$$
In the mixed list only the indices through $J_*$ are needed.
Any occupied index reaches $\lfloor L/2\rfloor=J_*-1$
steps in at least one direction. Hence at most **one**
mixed value can be lost, and at most $r$ junction values
as in (11). The resulting threshold
$2b_0+4-2-2r=3L+1-2r$ suffices.

**Even $L\ge8$, $g=3$.** Here $J_*=L/2+1\le L-3$ and
$2b_0+4=3L+6$. Since $h\le1,e=0$, (5) forces $a\ge3$.
Only the two central indices fail to reach $J_*$ steps
toward one end; thus all mixed values survive. If
$N\le3L+6-2r$, the junction loss bound already suffices.

Otherwise (5) gives $s\ge15-2h$, while (10), with
$u=q=0$, gives $s\le k+11-2h$. Thus $k\ge4$:
choose an **actual** pin $Y_\ell=\eta P_\ell$ at a seam of
$K_d$. We detail the added labels as in 2351 §6 to check the
changed angle range. Set $v=(1-\eta)\rho$. Then
$$
 v=\sqrt{D^2-z^2/4}-\sqrt{d^2-z^2/4},\qquad
 t<v<2(D-d)/\sqrt3<4(D-1)/\sqrt3 ,
$$
by rationalization, using $z<d$ from (1), $D<5/4$ and
$d>1/D$. For every $4\le j\le L/2$ the farther end from
$\ell$ supplies an active site $j$ steps away. Its squared
distance from the pin is $V_j^2=v^2+\eta s_j^2$ and
$$
                            C_j<V_j<M_j .
$$
Indeed $V_j^2-C_j^2$ is affine in $s_j^2$ and positive at
$0,D^2$ by $v>0,d=B>E$. Also
$V_j^2-M_j^2=(v-t)(v+t-s_j^2/\rho)<0$: for these indices
$x_j\ge4\phi$, and
$s_4^2/\rho=8(D-1)\cos^2\theta\cos\phi>2\sqrt3(D-1)>v+t$
by $\cos\theta>9/10,\cos\phi>\sqrt3/2$.
The bands indexed here are disjoint, since $2j<Q$ throughout.
A partner index gives exactly the same formal entries,
none in the open interval $(C_j,M_j)$; neither $t$ nor
$E$ lies there. Thus these $L/2-3$ new low values are
additional even against the full model. The sufficient
threshold rises to $3L+6-2r+L-6=4L-2r$, covering
$N\le4L-4-3r$ from (10). This proves the theorem. $\square$
