# Antidiagonal rigidity and small-surplus planar distance tables

Let $X_0,\ldots,X_{p-1}$ and $Y_0,\ldots,Y_{q-1}$ be ordered lists of
points in the Euclidean plane. Within each list the points are distinct
and no three are collinear. In particular, a list in strictly convex
position is allowed. There is no joint convexity or prescribed cyclic
order assumption. Put
\[
                  F_{ij}=|X_i-Y_j|^2.
\]

**Exact theorem.** If $p\ge4,\ q\ge7$, then the equalities
\[
             F_{i+1,j}=F_{i,j+1}\quad
             (0\le i<p-1,\ 0\le j<q-1)                         \tag{1}
\]
hold if and only if there is one rotation $T$ of the plane with
\[
             Y_{j+1}=T(Y_j),\qquad X_{i+1}=T^{-1}(X_i)
\]
for every available step. The angle is neither zero nor a half-turn
modulo $2\pi$. In particular the two lists lie on concentric circles;
the radii need not agree. The transposed size condition also suffices.
This includes the $7$ by $7$ case; no minimal size is asserted.

**Small-surplus theorem.** Suppose $F$ is strictly increasing along each
row and each column. Let $p+q-1+S$ be the number of distinct entries
(equivalently, distinct cross-distances). Then $S\ge0$. If
$\min(p,q)>18S+6$, there is one rotation $T$ as above such that

* at most $3S$ starting indices of consecutive four-point windows
  in the $X$ list fail to follow $T^{-1}$ on all three steps;
* at most $3S$ starting indices of consecutive four-point windows
  in the $Y$ list fail to follow $T$ on all three steps.

In particular, at most $3S$ sites of each list are not covered
by such good windows, and each overlapping run lies on a circle
about the common center. Moreover, if $\min(p,q)>22S+6$, then
**all** the $X$ sites lie on one circle about this center and
**all** the $Y$ sites on another, possibly the same one. The last
conclusion includes even the points in the breaks. It does not
require that all steps, including those in the breaks, are equal.

## 1. Two affine recurrences

Assume (1); the converse follows by applying the common rotation to the
pair defining $F_{i+1,j}$. Write $u_i=X_{i+1}-X_i$.
Expand (1) and take a difference between indices $i+1$ and $i$:
\[
   2 u_i\cdot Y_{j+1}
    =2u_{i+1}\cdot Y_j
      -\big(|X_{i+2}|^2-2|X_{i+1}|^2+|X_i|^2\big).              \tag{2}
\]
The pairs $u_0,u_1$ and $u_1,u_2$ are both bases by noncollinearity.
Consequently the equations with $i=0,1$ give
$Y_{j+1}=A Y_j+b$ with $A$ invertible. Comparing coefficients
in (2) for every $i$ (the initial three $Y_j$ affinely span the plane)
gives $u_{i+1}=A^{\mathsf T}u_i$, so $X_{i+1}=A^{\mathsf T}X_i+c$
with a constant vector $c$.

Substitute these recurrences into (1). The bilinear terms cancel,
leaving
\[
 |A^{\mathsf T}X_i+c|^2-|X_i|^2+2b\cdot X_i
     =|AY_j+b|^2-|Y_j|^2+2c\cdot Y_j
     =K                                                        \tag{3}
\]
for a constant $K$, since all pairs of indices are present.

## 2. The quadratic obstruction

Set $f(y)=Ay+b$ and
\[
    Q(y)=|f(y)|^2-|y|^2+2c\cdot y-K,\qquad H=A^{\mathsf T}A-I.
\]
If $H\ne0$, the quadratic polynomials $Q$ and $Q\circ f$ are
both nonzero and vanish at $Y_0,\ldots,Y_4$, since $Q$ vanishes
through $Y_5$. The five evaluation functionals on the six-dimensional
space of polynomials of degree at most two are independent. Indeed for
any one of these points the product of the equations of two lines
pairing the other four vanishes on those four but not the chosen one.
Thus $Q\circ f=\lambda Q$ for a nonzero real $\lambda$. This argument
does not require an a priori nonsingular conic. Comparing quadratic
parts gives
\[
                     A^{\mathsf T} H A=\lambda H.                \tag{4}
\]

In an orthonormal eigenbasis of $A^{\mathsf T}A$ write
$A=O\,\operatorname{diag}(\sqrt{u},\sqrt{v})$ where $O$ is orthogonal,
$u,v>0$, and $H=\operatorname{diag}(u-1,v-1)$.

* If $u=v\ne1$, the real zero set of $Q$ is a circle of positive
  radius by completing the square and using the distinct points on it.
  The invertible similarity $f$ maps that circle onto itself, impossible
  with scale factor $\sqrt{u}\ne1$.
* If $u\ne v$, (4) makes $O^{\mathsf T}HO$ diagonal, so $O$ is a
  signed permutation matrix. In the diagonal case, each of $u,v$
  which differs from one must equal $\lambda$ by (4). Thus exactly
  one differs from one, say $u=\lambda\ne1$ and $v=1$. The coefficient
  of $y_2$ in $Q$ is nonzero: otherwise the zero set is contained
  in at most two parallel lines, impossible for our five points.
  Comparing this coefficient in $Q\circ f=\lambda Q$ yields
  $\lambda=\pm1$, impossible since $\lambda=u>0$ and $u\ne1$.
* In the off-diagonal case
  $u(v-1)=\lambda(u-1)$ and $v(u-1)=\lambda(v-1)$.
  Subtraction gives $\lambda=-1$, then $uv=1$. Hence $A^2=I$ or
  $A^2=-I$. In the first case $f^2$ is a translation, making
  $Y_0,Y_2,Y_4$ collinear or repeated. In the second $f^2(y)=-y+w$
  for some $w$, so $Y_4=Y_0$. Both are impossible.

Consequently $H=0$. Then $Q$ is affine and vanishes identically
by noncollinearity; its linear coefficients give
$c=-A^{\mathsf T}b$. Thus $f$ and $x\mapsto A^{\mathsf T}x+c$
are inverse Euclidean isometries. If $\det A=-1$ then $A^2=I$ and
the translation argument above again applies, as it also does when
$A=\pm I$. In all other cases $A$ is a proper rotation matrix
and $f$ has the unique center $(I-A)^{-1}b$. This proves the exact
theorem.

## 3. Counting failures along ordered paths

A path of unit right and down steps from the first to the last
corner visits $p+q-1$ strictly increasing values. Call an elementary
square with top-left index $(i,j)$ a failure if (1) fails there.
Any list of failures strictly increasing in **both** indices has
length at most $S$. Indeed a path can be chosen to go from the
top-left to the bottom-right corner of each such square. The unused
off-diagonal value of the square gives an additional value in that
open interval, different from the path's chosen off-diagonal value.
The intervals for different squares have disjoint interiors.

Write $P=p-3,\ Q'=q-6$. A window pair consists of four consecutive
$X$ points and seven consecutive $Y$ points. Call it good if all its
elementary squares satisfy (1). In a fixed pair of residue classes
of the starting indices modulo $3$ and $6$, a list of bad window
pairs strictly increasing in both indices has length at most $S$:
choose one failure per pair. The chosen square indices are strictly
increasing because the square-index ranges have lengths $3$ and $6$.
If the residue classes have sizes $a$ and $b$, the grid in those
classes partitions into at most $a+b$ diagonals of slope one in
compressed indices. Thus the number of bad pairs is at most
$S(a+b)$. Summing over classes gives at most
\[
                        S(6P+3Q')
\]
bad pairs. This is strictly below $PQ'/2$ under the size hypothesis.

## 4. A common rotation

Label a four-window of $X$ by $T$ if its steps follow $T^{-1}$,
and a seven-window of $Y$ by $T$ if its steps follow $T$; unlabeled
windows are allowed. These labels are unique when present: two
distinct points and their images determine a direct isometry. A
pair is good exactly if both labels exist and agree, by the exact
theorem. Since more than half the pairs are good, some label has
frequency above half in each list. These two majorities must agree:
if a label occurs on fraction $u>1/2$ of the first list and on
fraction $v\le1/2$ of the second, the good fraction is at most
$uv+(1-u)(1-v)\le1/2$.

Fix this majority label $T$. At most $3S$ four-windows of $X$
fail to have that label. Otherwise one can select $S+1$ such
starting indices at spacing at least three (take every third in
sorted order), and $S+1$ correctly labeled seven-windows of $Y$ at
spacing at least six, since $Q'/2>6S$. Pairing in order contradicts
the failure-chain bound. Every seven-window of $X$ with its four
constituent four-windows correctly labeled follows $T^{-1}$, so
at least $p-6-12S>6S$ seven-windows of $X$ follow $T^{-1}$. Now
apply the same spacing argument with these seven-windows and the
wrong four-windows of $Y$, using the transposed exact theorem.
There are at most $3S$ of the latter. In each list the union of
the correctly labeled four-windows misses at most $3S$ sites,
since $h>0$ distinct starts of length-four windows cover at least
$h+3$ sites.

The center and step angle are thus shared even across breaks;
successive overlapping windows also share the radius. The number of
three-window starts not following the common rule is likewise at most
$3S$ in each list: $h$ correct four-window starts give at least $h+1$
correct three-window starts (each four-window covers two such starts).

## 5. Matching radii across breaks

Assume now $\min(p,q)>22S+6$. Rank all distinct entries starting at
zero. An entry $F_{ij}$ has rank between $i+j$ and $i+j+S$, inclusive,
by taking a monotone path through it. Fix two adjacent rows $i,i+1$.
Both their rank sets lie in the integer interval $[i,i+q+S]$;
the first row misses the upper endpoint, the second misses the lower.
Both therefore miss at most $S$ ranks each in
$[i+1,i+q+S-1]$. Consequently at least
\[
                      q+S-3-6S=q-5S-3
\]
triples of consecutive ranks in this inner interval occur in both
rows: each missing rank costs at most three starts. Each such triple
occupies three consecutive column positions in each row. The two
starting column positions $j,\ell$ need not be equal, but as we vary
the rank triple each of $j,\ell$ separately is injective. We may thus
discard at most $6S$ triples to ensure both column triples follow $T$.
More than $q/2$ shared triples remain.

Use complex coordinates about the rotation center, writing the
translated points as $x_i,y_j$ and the common rotation as multiplication
by $\omega$. A remaining triple gives
\[
       |x_i-\omega^h y_j|^2=|x_{i+1}-\omega^h y_\ell|^2
                      \qquad(h=0,1,2).
\]
The three points $1,\omega,\omega^2$ on the unit circle are distinct,
hence noncollinear. Subtracting the two sides as an affine function
of $\omega^h$ gives
\[
 |x_i|^2+|y_j|^2=|x_{i+1}|^2+|y_\ell|^2,\qquad
 \overline{x_i}y_j=\overline{x_{i+1}}y_\ell .
\]
Thus the unordered pairs of squared radii coincide (same sum and
product). If $|x_i|\ne |x_{i+1}|$, then necessarily
$|y_j|=|x_{i+1}|$ and $|y_\ell|=|x_i|$ for **every** remaining
triple. This requires two disjoint sets of more than $q/2$ column
indices, impossible. So adjacent row radii agree, and applying the same
argument to columns, with inverse rotation, completes the proof.
Distinctness makes both final radii positive.

The noncollinearity hypothesis cannot simply be discarded:
$X_i=(i,0),\,Y_j=(-j,1)$ have $F_{ij}=(i+j)^2+1$ and zero surplus,
but are not rotation orbits. These are conclusions about two ordered
lists with specified equalities or monotonicity; no assertion is made
that an arbitrary planar distance table has either property.
