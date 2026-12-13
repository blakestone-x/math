# Exact rotation steps in a small-surplus planar distance table

Let $X_0,\ldots,X_{p-1}$ and $Y_0,\ldots,Y_{q-1}$ be two lists of planar
points. Within **each** list the points are distinct and no three are
collinear. No joint convexity or disjointness is required. Suppose
\[
                 F_{ij}=|X_i-Y_j|^2
\]
is strictly increasing along every row and every column. Let $p+q-1+S$
be the number of distinct entries, including zero if it occurs. Every
monotone corner-to-corner path gives $p+q-1$ distinct entries, so
$S$ is a nonnegative integer.

**Theorem.** If $\min(p,q)\ge8S+7$, there is a rotation $T$ about a point
$O$ and there are increasing integer lists
\[
  0=a_0<\cdots<a_{p-1}\le p-1+S,\qquad
  0=b_0<\cdots<b_{q-1}\le q-1+S
\]
such that
\[
              X_i=T^{-a_i} X_0,\qquad Y_j=T^{b_j} Y_0.           \tag{1}
\]
The rotation and the two lists are unique with these bounds. In particular
each list lies on a circle about $O$, with at most $S$ missing steps;
the two radii need not coincide. Orient the plane so that the rotation
angle $\theta$ is positive and less than $\pi$. Then
\[
 \theta<\frac{\pi}{\max(p,q)-S},\qquad
 a_{p-1}\theta<\pi,\qquad b_{q-1}\theta<\pi.
\]
The order of the entries, **including all ties**, is precisely that of
$a_i+b_j$.

Only the [exact $4$ by $7$ theorem, §§1–2 of 1933](../four-by-seven-antidiagonal-rigidity-1933/theorem.md)
is needed as a geometric input. Compared with the radial conclusion
in §5 of that proof, the size hypothesis drops from $22S+7$ to
$8S+7$ and all steps, even those at breaks, are recovered as powers.
The factor $8$ is not asserted optimal. The final integer
sumset step is classical; see [context and sources](sources.md).

## 1. Finding the rotation, and counting wrong individual steps

Call a square $(i,j)$ a failure if $F_{i+1,j}\ne F_{i,j+1}$. Any chain
of failures with both indices strictly increasing has length at most
$S$. Indeed a monotone path can pass from the top-left to the bottom-right
corner of each chosen square. The unused off-diagonal value of each
square is absent from the whole path; their open corner-value intervals
are disjoint.

In an $a$ by $b$ grid with $a,b\ge S$, at most $S(a+b-S)$ positions
can be marked if no such chain of marks has length $S+1$. Sum the
minimum of $S$ and the length over the slope-one diagonals: the number
of diagonals of length at least $t$ is $a+b-2t+1$ for $1\le t\le S$.
The bound applies to compressed ordered sublists as well.

Take the $P=p-3$ four-point windows of $X$ and the $Q=q-6$
seven-point windows of $Y$. A window pair is good if it contains no
failure. Separate their starts into residues modulo $3$ and $6$
respectively. Within a residue pair, a strictly increasing chain of
bad window pairs gives a strictly increasing chain of failures: the
square-index ranges in each direction are disjoint along the chain.
Each residue size is at least $S$; empty classes when $S=0$
contribute nothing. The grid bound
summed over residue pairs gives at most $S(6P+3Q-18S)$ bad pairs.
Thus the number of good pairs is at least
\[
                    (P-3S)(Q-6S)>S Q,                          \tag{2}
\]
since $P\ge8S+4$ and $Q\ge8S+1$.

Fix one $Y$ window paired well with more than $S$ different $X$ windows.
The exact $4$ by $7$ theorem supplies the same rotation $T$ on all
these pairs: the forward rule on that $Y$ window determines it
uniquely from two distinct points and their images. The angle is
neither zero nor a half-turn. Call an $X$ step ordinary if
$X_{i+1}=T^{-1}X_i$, and a $Y$ step ordinary if $Y_{j+1}=T Y_j$.
The chosen $X$ windows cover at least $S+3$ ordinary steps (distinct
starts and two further step indices after the last start).

Against a nonordinary $Y$ step at $j$, at most two ordinary $X$ steps
avoid failure: equality puts $X_i$ on the perpendicular bisector of
$T Y_j$ and $Y_{j+1}$. The same argument holds with the roles swapped
and $T$ inverted. If $b$ is the number of nonordinary $Y$ steps,
restrict to those and exactly $S+3$ ordinary $X$ steps. When $b\ge S$,
\[
                   (S+1)b\le S(S+3+b-S)
\]
by the grid bound (the empty case is immediate). Thus $b\le3S$ in
all cases. There are at least $q-1-3S\ge3(S+1)$ ordinary $Y$ steps.
If there were $S+1$ nonordinary $X$ steps, give each a successive
disjoint group of three ordinary $Y$ steps in order. Each group
contains a failure in its assigned row, a contradiction. Thus at most
$S$ $X$ steps are nonordinary. Reversing roles now gives the same
bound on $Y$.

## 2. Rank costs force every step to be a positive power

Rank the entries from zero and let
\[
       h_{ij}=\operatorname{rank}(F_{ij})-i-j .
\]
These integers are nondecreasing along rows and columns, with
$h_{00}=0$ and $h_{p-1,q-1}=S$. Give the steps the costs
\[
  w_i=\frac1q\sum_j(h_{i+1,j}-h_{ij}),\qquad
  v_j=\frac1p\sum_i(h_{i,j+1}-h_{ij}).
\]
They are nonnegative and $\sum w_i,\sum v_j\le S$ by telescoping.

We claim every $X$ step is $T^{-D}$ for some integer
$1\le D\le1+3w_i$, and every $Y$ step is $T^D$ for some integer
$1\le D\le1+3v_j$. This is immediate for ordinary steps, hence also
when $S=0$. If any claim fails, take a violating step of **least cost
across the two lists**, transposing and inverting $T$ if necessary to
make it an $X$ step at $i$. Write $w=w_i$.

Match identical ranks in rows $i+1$ and $i$. Their two increasing
rank sets each have $q$ elements in $[i,i+q+S]$, so there are
$M\ge q-S-1$ matches. Write a match as $F_{i+1,\ell}=F_{i,j}$.
Starts $\ell$ are distinct and ends $j$ are distinct. We have
$d=j-\ell\ge1$ by strictness, and
\[
        d-1=h_{i+1,\ell}-h_{i,j}\le h_{i+1,\ell}-h_{i,\ell}.
\]
Hence $\sum(d-1)\le qw$. At most $S+2$ matches have $d=1$:
at most $S$ from nonordinary $Y$ steps, and at most two from
ordinary ones by the bisector argument, since the violating step
is nonordinary. Therefore
\[
              S\ge w\ge\frac{q-2S-3}{q}
                     \ge w_0:=\frac{6S+4}{8S+7}>0.              \tag{3}
\]

For a match charge the interval of $Y$ steps $[\ell,j)$ by
\[
     C_{\ell j}=\min\left\{3w,\ d-1+3\sum_{\ell\le m<j}v_m\right\}.
\]
Put $J=\lceil3w\rceil$ and $H=\min(J,S+1)$. Then
\[
                       \sum C_{\ell j}\le qw+3HS .             \tag{4}
\]
Indeed, intervals of length $d>J$ already cost at most $d-1$.
Among the shorter intervals, any given step $m$ is covered at most
$J$ times by distinct starts. There is also an independent bound
$S+1$ on its coverage even by **all** intervals: of the $m+1$
possible end positions $j\le m$, at least $m+1-(q-M)$ are matched,
and those matches consume distinct starts $\ell\le m$. This leaves
at most $q-M\le S+1$ starts for intervals crossing $m$. Now sum the
$d-1$ terms and charge each $v_m$ at most $H$ times.

If $C_{\ell j}<3w$, **every** step in this interval has cost
strictly below $w$. Thus by minimality their powers compose to give
\[
         Y_j=T^D Y_\ell,\qquad 1\le D\le 1+C_{\ell j}<1+3w.
\]
Choose one such integer for each uncapped match. For any fixed $D$,
the two points $X_{i+1},T^{-D}X_i$ are distinct by violation at $i$.
Their perpendicular bisector contains every $Y_\ell$ assigned to
this $D$, so there are at most two such matches. This argument
does not assume that $T$ has infinite order. Writing
$\beta=J-3w\in[0,1)$, the total saving from the cap satisfies
\[
 \sum(3w-C_{\ell j})
 \le2\sum_{t=0}^{J-1}(3w-t)
 =9w^2+3w+\beta(1-\beta)\le9w^2+3w+\tfrac14 .                    \tag{5}
\]
Here $t=D-1\le C_{\ell j}$.

Using $M\ge q-S-1$ in (4)–(5) gives
\[
 q\le \tfrac32 S+3+\tfrac92 w+\frac{3SH+1/4}{2w}.
\]
Substitute $H\le\min(3w+1,S+1)$. The resulting upper bound is
\[
 \min\left\{
  6S+3+\tfrac92w+\frac{3S+1/4}{2w},\
  \tfrac32 S+3+\tfrac92w+\frac{3S(S+1)+1/4}{2w}
 \right\}.                                                     \tag{6}
\]
The first expression governs below $S/3$, the second above it;
each is convex in positive $w$. On the interval (3) it suffices
to check:

* At $w_0$, $8S+7$ minus the **first** expression is
  $(16S^2+388S+271)/(16(3S+2)(8S+7))>0$.
* At $S$, $8S+7$ minus the second is $S/2+5/2-1/(8S)>0$.
* If $S/3$ is in the interval then $S\ge2$; the difference at
  this crossing is $S/2-1/2-3/(8S)>0$.

Thus (6) contradicts $q\ge8S+7$, proving the claim.

Sum the positive integer steps on each list from zero to get (1)
provisionally with at most $3S$ missing steps per list. Choose
exponent one on ordinary steps. The two radii are nonzero since
the points within each list are distinct.

## 3. No wrapping, and why endpoint folds do not cause extra ties

Identify the plane centered at $O$ with the complex plane, orienting
it so $T$ multiplies by $\exp(\mathrm i\theta)$ with $0<\theta<\pi$.
Choose internal indices $i_*,j_*$, each flanked by two ordinary
steps in its own list. They exist since at most $2S$ internal
indices in each list can be spoiled. For any $i$ let
$A_i=\arg Y_{j_*}-\arg X_i$ modulo $2\pi$. Strict increase along
the three columns centered at $j_*$ yields
\[
           \cos(A_i-\theta)>\cos A_i>\cos(A_i+\theta).
\]
The two sine signs give a unique representative
$A_i\in I=(\theta/2,\pi-\theta/2)$. Similarly choose
$B_j=\arg Y_j-\arg X_{i_*}$ in $I$. Both real lists are strictly
increasing by monotonicity and injectivity of cosine on $I$.

Each ordinary step increments its lift by exactly $\theta$, since
the lifts are increasing in an interval of length $\pi-\theta$.
Counting ordinary steps therefore gives
\[
      (\max(p,q)-1-S)\theta<\pi-\theta .
\]
Every provisional step exponent is at most $1+3S<\max(p,q)-S$.
Its product with $\theta$ is strictly below $\pi$, so the increasing
lift realizes this exact angular increment, not a residue after
wrapping. This proves $A_i=A_0+a_i\theta,\ B_j=B_0+b_j\theta$ and
the claimed single-list span bounds.

To compare **all** entries, lift the full phases as
\[
 t_{ij}=A_i+B_j-A_{i_*}=t_{00}+(a_i+b_j)\theta
                         \quad\text{in }(-\pi,2\pi),
\]
where $A_{i_*}=B_{j_*}$. The central row and column are in $I$.
Only $t_{00}$ can be nonpositive: otherwise one of $t_{10},t_{01}$
would still be nonpositive, giving a smaller distance than at
$t_{00}$ by strict decrease of $1-\cos t$ on $(-\pi,0]$.
Similarly only $t_{p-1,q-1}$ can be at least $\pi$, since
$1-\cos t$ strictly decreases on $[\pi,2\pi)$. Every nonextremal
entry is thus ordered by its phase in $(0,\pi)$, and the two
corner entries are already strict global extrema by hypothesis.
This proves the order and tie assertion, even at a fold.

## 4. The exact number of permitted holes

Let $A=\{a_i\}, B=\{b_j\}$, with respective maxima $m,n$.
Thus $|A+B|=p+q-1+S$, and the exponent sets each miss at most
$3S$ integers between their endpoints:
\[
             m+1-p\le3S,\qquad n+1-q\le3S .
\]
Here is a direct dense-interval proof of the requisite integer
sumset bound. Relabel so $m\ge n$. Modulo $m$, the set $A$ misses
at most $3S$ residues while $B$ occupies at least $q-1>3S$
residues, even at $m=n$. Hence the sum occupies every residue by
pigeonholing against a translate of $-B$. Modulo $n$, the set $B$
misses at most $3S$ residues, and $A$ covers at least
$n-3S>3S$ of the residues by its part in $[0,n-1]$.
Thus both moduli give full coverage.

For each residue modulo $m$ occupied by $B$, its contribution
to $A+B$ is at least the number of its members in $B$ plus one:
use $0+B$ and translate the largest such member by $m\in A$.
Other residues each contribute at least one. Thus
$|A+B|\ge q+m$. The same argument modulo $n$ yields
$|A+B|\ge p+n$. This gives the stated bounds of $S$ holes each.

For uniqueness compare any two representations obeying the theorem's
integer bounds. On the $X$ list at least $p-1-2S\ge2$ step starts
are exponent-one steps in both representations. Hence the inverse
rotations agree at two distinct points and are identical as direct
isometries. All adjacent step exponents are at most $1+S$, so their
angles lie in $(0,\pi)$ by the bound just proved. Each increment
is thus unique, as are the two lists starting at zero. Reversing
the plane orientation merely changes how the same rotation is
written, not the isometry.

The hole bound is best possible on both sides simultaneously.
Take the two exponent sets
\[
 \{0\}\cup [S+1,p+S-1]_{\mathbb Z},\qquad
 \{0\}\cup [S+1,q+S-1]_{\mathbb Z}.
\]
Their sum is $\{0\}\cup [S+1,p+q+2S-2]_{\mathbb Z}$,
of size $p+q-1+S$. Start on concentric circles of radii one
and two with initial angular difference $\pi/3$, and choose a
positive $\theta$ so small that the last combined phase is below
$\pi$. Formula (1) makes every row and column strictly increasing,
with exactly those sum ties. Each list has exactly $S$ holes,
and uniqueness rules out any improvement.
