# Which missing-join patterns occur on odd diameter cycles?

Let $h=2m+1\ge5$. Label a strictly convex polygon counterclockwise
as $H_0,\ldots,H_{h-1}$ and suppose its whole diameter graph is a
cycle through these vertices. In diameter traversal put
$T_j=H_{mj\bmod h}$. A join $j$ is **missing** if
$|T_{j-1}T_{j+2}|$ is strictly smaller than the polygon's second
distinct distance in descending order. For a nonempty set of
indices $M$ modulo $h$, its gaps are the positive successive
differences around the index circle, summing to $h$.

**Theorem.** For any nonempty proper subset $M$, the following
are equivalent.

1. Some polygon as above has precisely $M$ missing.
2. Such polygons exist arbitrarily close to the regular polygon.
3. At least three gaps of $M$ are odd.
4. The convex hull of $\{q^j:j\in M\}$ contains zero in its
   interior, where $q=\exp(2\pi\mathrm i m/h)$.

The number of such nonempty labelled patterns, without quotienting
by symmetries, is
$$
                         2^h-h\,2^m-2 .
$$
The empty pattern is realized by the regular polygon. The full
pattern is impossible because the second distance occurs among
the tested chords. The theorem prescribes which ties break, **not**
their deficit sizes. It does not classify individual realizations
far from regularity, or impose any conditions on extra sites.

## 1. Choosing three indices

The implication 1 to 3 is the global necessity of
[2112 §§1–2](../odd-diameter-cycle-missing-join-parity-2112/theorem.md).
The traversal and the fact that all second-distance pairs are
among the tested chords follow from
[1549](../odd-diameter-cycle-sharp-chord-rigidity-1549/theorem.md),
“The walk and its winding.”

Suppose 3 holds. The number of odd gaps is odd. Pick the starting
indices $a,b,c$ of three consecutive odd gaps in their cyclic
list, ignoring intervening even gaps. The three positive cyclic
differences between these indices are all odd: the first two
include one odd gap each, and the third includes all the remaining
odd gaps, an odd number. For a difference $t$ the angular
increment of the corresponding powers of $q$ is congruent to
$\pi t-\pi t/h$, hence to $\pi-\pi t/h\in(0,\pi)$.
The three positive increments sum to $2\pi$. Thus the three
powers surround zero strictly, proving 4.

Conversely, if there is exactly one odd gap, list the powers
starting immediately after it. For each remaining gap of even
size $t$ use the lifted increment $-\pi t/h$. Their total absolute
value is less than $\pi$, so the powers fit in an open
semicircle. Since there is always an odd number of odd gaps,
this proves 4 implies 3, including singleton sets.

## 2. Realization with all designated deficits positive

We extend the three-index construction of 1549, “Local coordinates
for sharpness,” retaining its diameter-one normalization.
For detail, start with independent real angles $\alpha_j$ near
$\theta=\pi/h$, indices $1,\ldots,h$ cyclic. Use the local
coordinates
$$
 L_j=3-2\cos\alpha_j-2\cos\alpha_{j+1}
                      +2\cos(\alpha_j+\alpha_{j+1}).
$$
At the regular point all are $L_*$. Their differential
$\dot L_j=-K(\dot\alpha_j+\dot\alpha_{j+1})$ has
$K=2(\sin(2\theta)-\sin\theta)>0$ and trivial kernel since
$h$ is odd. Thus the angles are smooth functions of the $L_j$
locally. Define complex steps and closing conditions by
$$
 E_0=1,\quad E_j=-e^{-\mathrm i\alpha_j}E_{j-1},\quad
 W=\sum_{j=1}^h\alpha_j-\pi=0,\quad
 P=\sum_{j=0}^{h-1}E_j=0 .
$$
At the regular point $E_j=q^j$, and
$\dot P=-\mathrm i\sum_{j=1}^h(q^j-1)\dot\alpha_j/(1-q)$.
Since $\sum\dot L_j=-2K\sum\dot\alpha_j$ and
$\sum q^j\dot L_j=-K(1+q^{-1})\sum q^j\dot\alpha_j$,
the three real linearized closing conditions are equivalent to
$$
                   \sum\dot L_j=0,\qquad\sum q^j\dot L_j=0 . \tag{1}
$$

Take $a,b,c$ from §1. With $t$ a real parameter set
$$
 L_j=\begin{cases}
  u-t & j=a,\\
  u-v & j=b,\\
  u-w & j=c,\\
  u-t^2 & j\in M\setminus\{a,b,c\},\\
  u & j\notin M.
 \end{cases}
$$
The derivative of $(W,\Re P,\Im P)$ in $(u,v,w)$ is
invertible at $(t,u,v,w)=(0,L_*,0,0)$: setting $\dot t=0$,
(1) gives $q^b\dot v+q^c\dot w=0$, since
$\sum_{j=1}^h q^j=0$. Distinct $h$-th roots of unity are
linearly independent in pairs over the reals for odd $h$.
Thus $\dot v=\dot w=0$, forcing $\dot u=0$ as well.

By the implicit function theorem there are smooth local functions
$u(t),v(t),w(t)$ solving all three conditions. The additional
$t^2$ terms have zero first derivative at zero, so (1) yields
$$
                    q^a+q^b v'(0)+q^c w'(0)=0 .
$$
Strict containment in the triangle in §1 makes both derivatives
positive by barycentric coordinates. Thus for all sufficiently
small $t>0$ every designated deficit is positive, and every
other deficit is zero.

The conditions imply $E_h=E_0$ and closure of the unit-step walk.
Taking the successive partial sums as $T_j$ makes the squares
of the tested chord lengths exactly the $L_j$ by summing three
steps, including across the cyclic seam. The polygon in $H$
order remains strictly convex by continuity of the finitely
many oriented triples. Every nondiameter remains below one, and
every nondiameter outside the tested list remains shorter than
every tested chord, by the strict regular gaps. Since $M$ is
proper, $u(t)$ is attained and is the squared second length.
This proves 3 implies 2, and 2 implies 1 immediately.

## 3. Counting

Multiplication by $m$ permutes the residues modulo $h$.
There are no antipodal pairs of these $h$-th roots. A nonempty
subset fails condition 4 exactly when it lies in an open semicircle:
a supporting closed semicircle can be made open in the absence
of antipodal pairs. Such a subset has one circular gap longer
than $\pi$ and a unique first point after it, also for a singleton.
Choose that first point in $h$ ways and then any subset of the
next $m$ roots in ordinary angular order. This counts $h\,2^m$
failures, each once. Removing these and the empty and full sets
from $2^h$ proves the formula. $\square$

The [integer diagnostic](verify.py) compares the gap, triangle,
and semicircle criteria and the count for small odd orders.
The existence argument at arbitrary order is analytic.
