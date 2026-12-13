# Signed chord jumps on a monotone chain

Let $S$ be a set of $n$ distinct planar sites, determining $L$ distinct
positive distances. A chain $Y_0,\ldots,Y_{u-1}$ here consists of
distinct sites with **no three collinear** and
\[
   |Y_a-Y_c|>\max\{|Y_a-Y_b|,\ |Y_b-Y_c|\}\quad(a<b<c).           \tag{1}
\]
We do not assume cyclic order or convexity. A distance is rare if
at least one and at most $n$ unordered pairs realize it.

**Theorem A.** Put $s=L-u+1\ge0$. If
\[
                           u\ge16s+15,                           \tag{2}
\]
every site of $S$ lies on one circle or is its center. In particular
at least two distances are rare.

**Theorem B.** When a second-largest distance exists, normalize it
to one. Let $B$ consist of the sites that are **not** diameter endpoints
and have a unit neighbor, and put $W=n-|B|$. Assume there is at least
one unit edge with both endpoints in $B$ (a cut). If
\[
                     n\ge W+32\lfloor W/2\rfloor-3,              \tag{3}
\]
then at least two distances are rare. Equivalently the sufficient
cutoff is $17W-3$ for even $W$ and $17W-19$ for odd $W$. No regularity,
symmetry or convexity of the ambient configuration is assumed.

The inputs are the [exact step theorem (1949)](../exact-step-small-surplus-rigidity-1949/theorem.md)
and, for Theorem B, the open-side construction of
[1953, §3](../general-open-cut-concyclicity-1953/theorem.md). This strengthens the respective
bounds $56s+94$ and $57W+301$ in 1953. No optimality of the new
thresholds or claim about the remaining general configurations is intended.

## 1. The entire chain, not just its two halves

Let the chain itself determine $u-1+c$ positive lengths. The distances
from $Y_0$ already give $u-1$, so $0\le c\le s$. Suppose
\[
                            u\ge16c+15.                          \tag{4}
\]
Split after $m=\lfloor u/2\rfloor$ points and independently after
$m+1$. Reverse the first block each time. The crossing table strictly
increases in both directions by (1), has surplus at most $c$, and
each dimension is at least $8c+7$. By 1949 each block is on a circle,
the circles in each split are concentric, and in original order
the two blocks of that split progress by positive powers of the
**same** rotation. Each block misses at most $c$ integer steps;
its angular span in that direction is strictly below $\pi$.

The two split rotations coincide. Among the first $m-1$ strides,
at least $m-1-2c\ge2$ are exponent one for both, determining a direct
isometry on two distinct sites. In particular the center $O$ is the
same, and the first $m+1$ points and the last $u-m$ points have the
same radius $r>0$ since they overlap at $Y_m$. Use the powers on these
two blocks, joining at $Y_m$ without double-counting any stride.
Choose orientation with rotation angle $0<\theta<\pi$. In coordinates
about $O$,
\[
 Y_j=r(\cos(\alpha+a_j\theta),\sin(\alpha+a_j\theta)),\qquad
 0=a_0<a_1<\cdots<a_{u-1}=M\le u-1+2c,\quad M\theta<2\pi.       \tag{5}
\]
The exponents are integers. Call a stride ordinary if its exponent increment is one. At most
$2c$ strides are not ordinary.

Let $\mathcal D=\{a_j-a_i:0\le i<j<u\}$. The chain lengths
\[
                       C_m=2r\sin(m\theta/2),\quad m\in\mathcal D
\]
are strictly increasing with $m$. Indeed the endpoint chord is strictly
longest by (1), while every other chord has angular span below $\pi$:
a proper span at least $\pi$ would have a **larger** chord than the
full span, by (5). We shall need the more precise consequence
\[
       0<m\theta<\pi,\qquad 2\pi-m\theta>M\theta
                    \quad(m\in\mathcal D,\ m<M).                 \tag{6}
\]
The second inequality follows from the same strict comparison when
$M\theta>\pi$ and is automatic otherwise. Thus the negative modulo
$2\pi$ of any proper chord angle is forbidden, even if the final
chord has passed the fold at $\pi$.

## 2. A signed-jump bound independent of the ambient counts

Take a site $Z$ neither on this circle nor at $O$, write its radius
as $\rho>0$ and its direction as $\gamma$. Match input index $i$
to output $m_i$ when $|Y_i-Z|=C_{m_i}$ with $m_i\in\mathcal D$.
The output is unique by §1. For each ordinary stride $i$ with both
ends matched, use the signed jump $e=m_{i+1}-m_i$. Write $N$ for
the number of such strides with $e\ne0$, and $V$ for the sum of
their $|e|$.

**Jump lemma.** There is at most one zero jump. Every fixed nonzero
signed jump occurs at most twice, and each of $+1,-1$ at most once.
For $N\ge1$,
\[
 \frac{N(N+4)}8\le
 \frac{(N+2)(N+6)}8-2\le V\le 2(M-1) .                           \tag{7}
\]
When $N=0$, $V=0$.

For a zero jump, the two input angles have midpoint on the line of
$O,Z$. Two such ordinary strides would have distinct midpoints separated
by $\pi$ in the lift (5). Their initial sites would be antipodes,
contradicting (6) since the later stride still has a terminal site.

For a fixed nonzero $e$, put $t=\alpha+a_i\theta-\gamma$,
$v=m_i\theta$, $E=e\theta$, $b=\rho/r$ and $a=(1-b^2)/2\ne0$.
The equal distances give
\[
        \cos v=a+b\cos t,\qquad
        \cos(v+E)=a+b\cos(t+\theta).                            \tag{8}
\]
Distinct input starts give distinct $t$ modulo $2\pi$. If $\sin E=0$
then $\cos E=-1$ since $0<|E|<2\pi$. Adding the two equations gives a
nonconstant first harmonic equal to a constant, allowing at most two
starts. This case cannot occur at $e=\pm1$.

Otherwise (8) determines the output unit vector:
\[
 \binom{\cos v}{\sin v}
 = d+H\binom{\cos t}{\sin t},\quad
 d=\binom{a}{a(\cos E-1)/\sin E},\qquad
 H=b\begin{pmatrix}1&0\\
 (\cos E-\cos\theta)/\sin E & \sin\theta/\sin E
 \end{pmatrix}.
\]
The norm squared of the right side minus one is a trigonometric
polynomial of degree at most two. Its first harmonic has coefficient
vector $2H^{\mathsf T}d\ne0$. Thus it has at most four roots modulo
$2\pi$, or at most **two** if $|e|=1$, since then $H/b$ is orthogonal
and the quadratic part is constant.

Only half these bounds are available to the matched starts. Every
solution has a reflected companion
\[
               (t',v')=(-t-\theta,-v-E)\pmod{2\pi}.
\]
The output angles become $-(v+E),-v$. At least one original output was
proper since $e\ne0$, so by (6) one reflected output is forbidden.
The vector formula makes $v'$ unique for $t'$ modulo $2\pi$.
Consequently the reflected roots are distinct from **all** usable
roots and from each other. This proves the signed multiplicity bounds.

For the lower bound on $V$, pad the multiset of absolute jumps with two
additional ones. Each positive integer now occurs at most four times.
The smallest sum of $J=4q+t$ such positive integers, $0\le t<4$, is
$2q(q+1)+t(q+1)=J(J+4)/8+t(4-t)/8$. Use $J=N+2$ and remove the two
ones.

For the upper bound, compress $\mathcal D$ only in the following
sense. For each integer $1\le j<M$, choose a test length strictly
between the greatest $C_m$ with $m\le j$ and the least $C_m$ with
$m>j$. Both sides exist since $M\in\mathcal D$ and there is an
ordinary stride. Each signed jump crossing the index cut $j\mid j+1$
forces this length somewhere in the **open** input stride by continuity.
These open arcs are disjoint by (5), and the test circle about $Z$
meets the chain circle in at most two points. Thus at most two jumps
cross any one cut. When there are holes in $\mathcal D$ the same test
length can serve several cuts; we are bounding the crossing count
separately at each cut. Summing gives $V\le2(M-1)$ as asserted.

## 3. Proof of Theorem A

The chain uses $u-1+c$ of the global ranks, so at most $s-c$
different lengths from $Z$ are unmatched. Each occurs at most twice
by intersection of two circles with distinct centers. Deleting at
most $4(s-c)$ incident strides, the at most $2c$ nonordinary strides
and at most one zero jump gives
\[
             N\ge u-2-4(s-c)-2c\ge u-2-4s.
\]
This is positive under (2). The first and last bounds of (7) now imply
\[
         (u-4s)^2-4\le16(M-1)\le16(u-2+2s).
\]
At $u=16s+15$ the left side minus the last right side is
$144s^2+72s+13>0$ and the difference increases with $u$ thereafter.
No such $Z$ exists.

A fixed length on a circle occurs at most twice from each site,
hence at most as many times as there are circle sites. Adding a
possible center changes only the count for the radius. There are
at least $u-1\ge14$ distinct lengths. This proves the rarity claim.

## 4. Proof of Theorem B up to one short boundary case

Suppose to the contrary that there are not two rare lengths. By the
elementary planar diameter bound and the open-side construction
of [1953, §3](../general-open-cut-concyclicity-1953/theorem.md),
the diameter is rare and a cut whose first endpoint has cut degree
one produces a chain entirely in $B$, all of whose distances are
strictly below one, of size
\[
                        u\ge\lceil |B|/2\rceil.
\]
For this input both ends of every cut are outside the diameter
layer; no condition on the shape of that layer is needed. The
construction takes the larger open side after omitting the other
endpoint and includes the degree-one pin.

All lengths except the diameter occur at least $n+1$ times, so
$(L-1)(n+1)+1\le\binom n2$ gives $L\le\lfloor n/2\rfloor$ (that
inequality alone need not give strictness). Let $f=\lfloor W/2\rfloor\ge1$. Then
\[
 s=L-u+1\le f+1,\qquad c\le s-2\le f-1,\qquad
 u\ge\left\lceil\frac{n-W}{2}\right\rceil\ge16f-1.               \tag{9}
\]
Indeed the chain misses both unit and diameter ranks, and (3) is
the last inequality. Thus (4) holds even when (2) need not.

If there is an off-circle, noncentral $Z$, the diameter cannot
occur among its distances to the chain, because **every chain site
belongs to $B$**. At most $s-c-1\le f-c$ distinct unmatched lengths
are possible. The same counting as before gives
\[
                 N\ge u-2-4(f-c)-2c\ge u-2-4f.
\]
Consequently
\[
           (u-4f)^2-4\le16(M-1)\le16(u-4+2f).
\]
At $u=16f-1$ the difference between the left side and the last
right side is $144f^2-312f+77$, strictly positive for $f\ge2$,
and the difference increases for larger $u$. Thus for $f\ge2$
there is no such $Z$, contradicting the rarity count at the end
of §3.

## 5. The boundary case $f=1$

Here $u\ge15$, $c=0$, so $M=u-1$ and the entire chain consists of
consecutive angular steps of size $\theta$. From (6) at $m=M-1$,
\[
                       (M-1/2)\theta<\pi.                      \tag{10}
\]
The only global lengths missing from the chain are the unit length
and the diameter.
For the hypothetical $Z$ only the unit length can be unmatched,
so every unmatched value is a maximum in the distance list from
$Z$ to the chain, and there are at most two such entries.

We show that $N\ge u-4$, and if $u=15$ and $N=11$ then
$V<2(M-1)$. Write $z_i=|Y_i-Z|$.

* If there is no equal adjacent pair of $z_i$, at most two strides
  are lost: two separated occurrences of the maximum must be at
  the two endpoints of the chain. Indeed the two points at that
  level divide the circle into an arc above and an arc below that
  level; the open arc between the two listed occurrences contains
  a smaller value, so no remaining site can be on its complementary
  open arc. A single unmatched entry also costs at most two strides.
* If $z_i=z_{i+1}$, the angular midpoint of those two sites lies
  on the line $OZ$. Every chain point is strictly within angular
  distance $\pi$ of the midpoint in this lift by (10). Thus the
  $z_j$ are strictly monotone as a function of
  $|j-i-1/2|$. There is only one equal stride. If the middle pair
  gives the maximum, the only possible unmatched entries are at
  this pair, so at most three strides are lost, including the equal
  stride itself. Otherwise any unmatched entries are endpoints
  and again at most three strides are lost.

This proves $N\ge u-4$. When $u=15$, the two endpoints have different
distances from every half-integer midpoint, since $M=14$ is even.
If an equal pair is the minimum, there is only one maximum endpoint,
so at most two strides are lost. Hence $N=11$ requires a maximum
pair, unmatched and internal. The two remaining matched runs go
monotonically from the two outer endpoints toward that pair.
Their total output variation is strictly below $2(M-1)$: to attain
this upper bound both outer endpoints would have to have index
one, contradicting their different $z$ values.

For $u\ge16$ the improved lower bound in (7) gives
\[
               V\ge (u-2)(u+2)/8-2>2(u-2)=2(M-1)
\]
(the strict difference increases from $3/2$ at $u=16$). At $u=15$
and $N\ge12$ it likewise exceeds $26$. Finally if $u=15$ and $N=11$,
it gives $V\ge13\cdot17/8-2=205/8$, hence $V\ge26$ by integrality,
contradicting the strict upper bound just proved. This eliminates
the last case. The same circle-plus-possible-center count finishes
Theorem B.

## Verification and scope

These proofs use the exact cross-table input of 1949 and the
degree-one open-side input of 1953. They do not assume that the
ambient set has small angular diameter or that a monotone chain
exists in an arbitrary distance problem. The signed-jump calculation
refines the harmonic interpolation in 1953 by pairing roots under
reflection and by accounting for crossings of each output rank cut.

Run **python3 -IB verify.py** and compare **replay.txt** for exact
auxiliary checks. They are diagnostics, not a finite substitute
for the proofs.
