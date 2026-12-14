# Almost full rational affine rank from small distance defect

Let $P$ consist of $n\ge2$ distinct sites in the Euclidean plane.
Write $\lambda_1,\ldots,\lambda_d$ for its distinct positive
**squared** distances. Define
$$
 \begin{aligned}
 s&=\dim_{\mathbb Q}\operatorname{span}_{\mathbb Q}
                   \{\lambda_1,\ldots,\lambda_d\},& r&=d-s,\\
 v&=\dim_{\mathbb Q}\operatorname{span}_{\mathbb Q}(P-P),&
 q&=n-1-v .
 \end{aligned}
$$
Thus $r$ counts independent rational relations on the distance
labels, with **no** constraint on the sum of the coefficients;
$q$ counts rational affine relations on the sites. A distance is
rare if at most $n$ unordered pairs realize it.

**2960. Theorem.** Fix $\varepsilon>0$. Uniformly over all planar
sets as above,
$$
                r\le n^{1-\varepsilon}
            \quad\Longrightarrow\quad q=o(n).                       \tag{1}
$$
In particular $d\ge n/2-o(n)$ under this hypothesis. There is no
few-distance, general-position, algebraicity or separation
assumption in (1).

Fix also $0<\eta<2/3$. For all sufficiently large $n$ depending
on $\varepsilon,\eta$, if
$$
          r\le n^{1-\varepsilon},
          \qquad d\le(2/3-\eta)n,                                   \tag{2}
$$
then up to similarity $P$ is a subset of a regular polygon of odd
order $k$, optionally with its center added. All chord lengths
of the polygon occur, and with $c=1$ for a center and $0$ otherwise,
$$
        k=2d+1-2c,\qquad s=\varphi(k)/2,\qquad
        r=(k-1-\varphi(k))/2+c .
$$
Every distance is rare. In particular, choosing $\eta=1/6$,
for sufficiently large $n\ge2d$ with $r\le n^{1-\varepsilon}$
the only possibilities are
the full polygon, that polygon with one vertex deleted, or that
polygon with its center added. Conversely each of these three
constructions for odd $k\ge5$ has the displayed counts and
$d=\lfloor n/2\rfloor$; the defect bound on $k$ is a separate
condition.

**Consequences.** For any nonlisted set with $n\ge2d$ at
sufficiently large order one must have $r>n^{1-\varepsilon}$, for
each fixed $\varepsilon>0$. For [Erdős–Pach #132][ep] the finite
test (10) below is more relevant: failure at $n\ge36$ requires
$$
          q\ge n-1-\frac32d-\frac92r
             \ \ge\ \frac n4-1-\frac92r ,
$$
since failure forces $n\ge2d$ by [2488, §5][2488]. This may be
combined with the finite inequality (6). This is **not** an
unrestricted solution or a new numerical cutoff: the asymptotic
result has no explicit onset, and [2850][2850] already treats all orders
from 500,000 upward for the two-rare-distance conclusion.

More generally, the
classification in (2) implies $k-\varphi(k)\le 2r+1$, so every
prime factor $p$ of $k$ satisfies $p\ge k/(2r+1)$ by counting its
multiples. The admissible composite orders in (1) need not be prime squares.

**Classical-incidence variant.** The near-linear range in (1) uses
the uniform fiber theorem of [OpenAI, §1][pin], a preprint.
Without this input, the same conclusions hold with the defect
condition replaced throughout by
$$
             r\le n^{1-a-\varepsilon},\qquad
             a=\frac{\mathrm e-1}{5\mathrm e-1},
             \qquad \mathrm e=\exp(1),                              \tag{3}
$$
using [Pach–Tardos, Theorem 1][pt] for the fiber estimate. This
variant gives $q=O_\varepsilon(n^{1-\min(\varepsilon,1/4)/16})$.
Both arguments use [Guth–Katz, Proposition 2.2][gk]. The structural
inputs in the repository are specified below. The proof of (1)
itself does not need the polygon arguments.

**Idea and context.** [2496, §1][2496] gives $q\le r(r+1)+1$ by
radial moments. [2947][2947] gives an explicit finite classification
at a square-root scale under $n\ge2d$. To go beyond the quadratic
moment estimate, we use a Gram matrix of **trimmed** incident-pair
operators. Its diagonal sees the size of the affine kernel; the
number of times two distinct sites can be confused by a pin is
controlled by a bisector line. Trimming need not preserve any
linear relation. Instead the original rank bound gives an
approximation to the trimmed operators, with a separately estimated
error. The asymptotic statements are not replacements for finite
cutoffs. For different arithmetic hypotheses compare
[Nozaki][nozaki]. Literature check: December 14, 2026. No
historical priority is asserted.

## 1. Removing rich lines without a general-position hypothesis

Put
$$
 W=\left\{u\in\mathbb Q^n:\ \sum_y u_y=0,\
                              \sum_y u_y y=0\right\},
$$
indexing coordinates by sites $y\in P$. Thus $\dim W=q$. Let $A_i$
be the zero-diagonal adjacency matrix for squared distance
$\lambda_i$, $J$ the orthogonal projection off constants in
$\mathbb R^n$, and $U$ the orthogonal projection onto the real span
of $W$. The span of the $d$ matrices $J A_i U$ has dimension at
most $r$: on rational bases of the zero-sum subspace and $W$,
respectively, each pairing with the $A_i$ gives a rational relation
on $\lambda$ by expanding the square. Row rank bounds column rank,
and passing to real orthogonal projections leaves that bound intact.
This step uses the original, untrimmed matrices.

If a nonzero real polynomial of degree $b\ge1$ vanishes on all but
$m$ sites, then
$$
                                q\le m+br.                           \tag{4}
$$
Indeed restrict $W$ to weights zero on the exceptional sites, at a
cost of at most $m$ dimensions. On the real span of this subspace
filter by vanishing polynomial moments of degrees below $l$, with
$l$ starting at two. Each nonzero jump at $l$ requires a new
independent operator among
$J\sum_i\lambda_i^j A_i$ on this subspace: for a real weight
annihilating all lower moments but not degree $l$, pairing with
itself vanishes for $j<l$ and is nonzero at $j=l$ by the
sum-of-squares identity [2496, (3)][2496] with $k=l$.
Thus there are at most $r$ jumps. A jump is at most $l+1$;
for $l\ge b$ the products of the given polynomial by the
$l-b+1$ homogeneous monomials of degree $l-b$ have independent
leading parts, imposing that many constraints, so every jump is
at most $b$. Interpolation terminates the filtration, proving (4).

Take a threshold $L\ge1$ and remove from the pin list all sites on
any line containing more than $L$ sites of $P$. Denote the remaining
pin set by $X$, its size by $m$, and the number of removed lines by
$b$. Then
$$
         m\ge q-br,\qquad
         b\le 2n/L\quad\text{if }L^2\ge2n .                         \tag{5}
$$
Use (4) with the product of the line equations; if $b=0$ the
first assertion is automatic. For the second, with $I$ incidences
on the $b$ lines, Cauchy–Schwarz and unique intersection give
$I^2/n\le I+b(b-1)\le I+I^2/L^2$ since $I\ge bL$.
Hence $I\le2n$. Any perpendicular bisector of two distinct sites
now contains at most $L$ pins from $X$, even though the two sites
themselves need not be in $X$. These statements include collinear
sets and $X=\varnothing$.

## 2. A finite Gram inequality

For each pin $x\in P$ put $d_i(x)=\sum_y A_i(x,y)$ and
$e_i=\sum_x d_i(x)$, counting **ordered** pairs. Fix $K,M\ge1$.
Discard the incidence $(x,y)$ of label $i$ if either
$$
                        d_i(x)>K\quad\text{or}\quad e_i>M .
$$
Let $B$ count discarded ordered pairs on all of $P$, once each,
and let $D_i$ be the resulting $0,1$ matrices, possibly
nonsymmetric. Only after this trimming do we restrict the pin rows
to $X$ via the coordinate restriction $S_X$. We prove
$$
 (m-1)q\ \le\
   5B+2Kn+n\sqrt{qKL}+(1+\sqrt K)\sqrt{r n M q}.                      \tag{6}
$$
All norms in the proof are Frobenius norms unless indicated.

Define $\mathcal A,\mathcal D$ with $d$ columns, their $i$th
columns being the flattened matrices
$$
                  S_X J A_i U,\qquad S_X D_i U,
$$
respectively, in the same order. Then
$$
        \operatorname{rank}\mathcal A\le r,\qquad
        \|\mathcal A-\mathcal D\|^2\le 4B+2Kn.                       \tag{7}
$$
For the error, projections and row restriction are contractions;
$\sum_i\|A_i-D_i\|^2=B$. Also
$$
 \sum_i\|(I-J)A_i\|^2
   =\frac1n\sum_{y,i}d_i(y)^2\le Kn+B .
$$
Indeed the $A_i$ are symmetric, and for the last inequality each
ordered incidence is weighted by its pin degree, at most $K$
except on discarded incidences and at most $n$ there. The inequality
$\|a+b\|^2\le2\|a\|^2+2\|b\|^2$ proves (7).

Write $G=\mathcal D^{\mathsf T}\mathcal D$ and let $Q$ be orthogonal
projection onto the row space of $\mathcal A$ in $\mathbb R^d$.
Without asserting any rank bound on $\mathcal D$, we have
$$
 \begin{split}
 \operatorname{tr}G
   &=\|\mathcal D(I-Q)\|^2+\operatorname{tr}(QG)\\
   &\le \|\mathcal D-\mathcal A\|^2+\sqrt r\,\|G\|,
 \end{split}                                                         \tag{8}
$$
using $\mathcal A(I-Q)=0$ and matrix Cauchy–Schwarz.

Since $U$ is an orthogonal projection, $0\le U_{yy}\le1$,
$\operatorname{tr}U=q$, $\sum_{y,z}U_{yz}^2=q$, and
$$
 G_{ij}=\sum_{x\in X}\sum_{y,z\in P}D_i(x,y)D_j(x,z)U_{yz}.
$$
For the trace, the contribution from $y=z$ before trimming is
$\sum_{x\in X}(q-U_{xx})\ge(m-1)q$ and trimming costs at most $B$.
For $y\ne z$ the coefficient $t_{yz}$ of $U_{yz}$ in the trace
is the number of retained pins $x\in X$ at a common label from
$y,z$, both incidences kept. Hence
$$
            t_{yz}\le L,\qquad \sum_{y\ne z}t_{yz}\le Kn^2 .
$$
For the sum bound, at each such pin every retained incidence has at
most $K$ partners with the same label. By Cauchy–Schwarz,
$$
            \operatorname{tr}G\ge(m-1)q-B-n\sqrt{qKL}.               \tag{9}
$$

For the Frobenius norm, the part from $y=z$ is diagonal with
nonnegative entries bounded by $M$ and sum at most $nq$.
The part from $y\ne z$ has squared norm at most $KMnq$.
Indeed for each ordered $i,j$ there are at most $KM$ summands:
choose at most $M$ first incidences and at most $K$ second
incidences at the same pin. Cauchy–Schwarz costs a factor $KM$
times the sum of their squares. In summing these squares over all
$i,j$, a fixed ordered $y,z$ occurs at most $n$ times, since $x$
determines both labels. Thus
$$
                            \|G\|\le(1+\sqrt K)\sqrt{Mnq}.
$$
Combining with (7)–(9) proves (6).

## 3. From ordered-pair estimates to almost full rank

The only global incidence estimate we need is
$$
                    \sum_i e_i^2=O(n^3\log n) ,
$$
the ordered equal-distance quadruple estimate of
[Guth–Katz, Proposition 2.2][gk]. The other input concerns heavy
**local** fibers. We give both versions. In this section $a$ is
either zero, for (1), or the positive number in (3).

* For $a=0$, [OpenAI, Theorem 1.1][pin] says that for every
  **fixed** $\gamma>0$, among ordered distinct pairs $(x,y)$ in
  any planar $n$-set, the fraction for which at least $n^\gamma$
  sites have the same distance from $x$ as $y$ tends uniformly to
  zero. We use this assertion about pairs, not merely its corollary
  counting pins. The input is the September 23, 2026 manuscript
  at the pinned revision below; see also the [Lean source][lean].
  No numerical decay rate or separate formal verification here
  is assumed.
* For $a>0$ use [Pach–Tardos, Theorem 1][pt], which for every
  $\gamma>0$ bounds the isosceles triangle count by
  $O_\gamma(n^{(11\mathrm e-3)/(5\mathrm e-1)+\gamma})
  =O_\gamma(n^{2+a+\gamma})$. Thus
  $\sum_{x,i}d_i(x)^2=O_\gamma(n^{2+a+\gamma})$ by picking ordered
  endpoints, allowing at most six orientations per nondegenerate
  triangle, $O(n^2)$ collinear midpoint triples and $n(n-1)$
  repeated endpoints.

Set
$$
 \delta=\min(\varepsilon,1/4)/8,\qquad
 K=n^{a+2\delta},\qquad M=n^{1+2\delta},
 \qquad L=n^{1-a-4\delta}.
$$
Here $0\le a<1/7$, so $L^2\ge2n$ for large $n$. Assume
$r\le n^{1-a-\varepsilon}$. By (5),
$b r\le 2n^{1+4\delta-\varepsilon}\le2n^{1-4\delta}$.
The number of ordered pairs lost to the global test is at most
$\sum_i e_i^2/M=O_\delta(n^{2-\delta})$.
For $a=0$ the local test loses $o(n^2)$ pairs by the first input
with $\gamma=2\delta$. For $a>0$ the second input with
$\gamma=\delta$ bounds this loss by
$\sum_{x,i}d_i(x)^2/K=O_\delta(n^{2-\delta})$.

Since $q\le n$, the last two terms in (6) obey
$$
 n\sqrt{qKL}\le n^{2-\delta},\qquad
 (1+\sqrt K)\sqrt{r n M q}
           \le 2 n^{2+2\delta-\varepsilon/2}\le 2n^{2-2\delta}.
$$
Also $Kn\le n^{2-\delta}$ and
$q^2\le(m-1)q+(br+1)n$ by (5). Consequently
$$
                  q^2\le5B+O_\delta(n^{2-\delta}).
$$
This proves (1) and the quantitative variant (3). Polarization
places the dot products of rational combinations of site
differences in the rational span of $\lambda$. Pairing with a real
basis of the linear span of those differences gives $v\le2s$,
also in the collinear case. Hence $d\ge s\ge(n-1-q)/2$.

## 4. A finite circularity criterion

We detail the range needed from [2947], since its stated theorem
alone assumes both $n\ge2d$ and a different defect bound. The
following are sufficient:
$$
        n\ge36,\qquad d\le 2n/3,\qquad 2v>3s+12r.                   \tag{10}
$$
Then at least $n-1$ sites lie on one circle.

First $d\ge5$, since two fixed sites give $n-2\le2d^2$ by circle
intersection. Also $s>12r$ and $v>3s/2$ by $v\le2s$ and (10).
A single line would give $d\ge n-1$. Two lines are impossible:
the line argument of [2947, §1][2947] gives
$v\le2d-n+5\le d/2+5\le3d/2$, whereas (10) gives $v>3d/2$.
To recall that argument, in a collinear part of size $t\ge2$,
measure the $t-1$ positive coordinates from one extreme. Subtract
the smallest positive coordinate from each larger one: the result
is a smaller coordinate or one of at most $d-t+1$ further lengths.
Thus the rational dimension of the coordinates is at most $d-t+2$,
also a valid bound for a singleton. Use two disjoint parts and
one joining vector.

We can therefore use field reconstruction [2496, §2][2496] in
dimension two. After a similarity the squared labels span a real
number field of degree $s$. In the notation of [2947, §§1–2][2947],
let $e=2s-v$, let $h\le r$ be the dimension spanned by the
conjugate fourth-power rows modulo linear label rows, and let
$D$ be the dimension spanned by the supports of their compressions
to $W$. In particular $0\le D\le3h$ by [2947, (5)][2947].
The key marked-block budget [2947, (8)][2947] holds **directly**:
$$
       s>2(e+6r)\ge2(e+6h-D)\ge2(e+3h).                             \tag{11}
$$
No estimate of $q$ by $r^2$ or inequality $s\le n/2-r$ is used
to get this budget.

Here is the precise transfer of the rest of that proof:

1. The maps of conjugate planes, pairwise independence by
   $2e<s$, and fourth-power rank bounds [2947, (4)–(7)][2947]
   need only this field representation, the two-line exclusion
   and these dimension bounds. In physical orthonormal coordinates
   $x,y$, put $\rho=x^2+y^2$ and let $\mathcal P_2$ denote
   evaluations of polynomials of degree at most two. Write
   $b_2=\dim\mathcal P_2-3$ and $g$ for the dimension added by
   $x\rho,y\rho$.
2. [2947, §§3–4][2947] use (11) to obtain the sparse lift with
   at most two off-diagonal corrections per row and column.
   Under $b_2+2g\ge5$, the dimension bound [2947, (14)][2947]
   leaves only the rank-one residual with two corrections, and
   the triple-system argument partitions the embeddings into
   triples. This includes the case $h=0$ in the sense that the
   final rank-one possibility itself requires $h\ge1$.
3. The triple exclusion of [2947, §5][2947] uses $n>18$ for the
   irreducible cubic, and $n-d-1\ge10$ for the reducible one.
   The two final dimension contradictions there use
   $v-2s/3>9$ and $v>s+1$. Indeed $n-d-1\ge11$ here, and
   in the triple case $s>12r\ge12$ and $v>3s/2$ suffice for both.
   Thus $b_2+2g\le4$.

By the first paragraph of [2947, §6][2947] this gives the claimed
circle. Explicitly, for $b_2=2$ an irreducible real quadratic
relation must divide a cubic with leading form $\rho$ times a
linear form, forcing the quadratic to define a circle. For
$b_2=3$, both radial cubics reduce to degree two, and the resulting
cubic relations have a common real factor with leading part
proportional to $\rho$; the remaining independent lines have at
most one common site.

## 5. Completing the polygon in the wider density range

Take all $m'\ge n-1$ sites on the circle, of unit radius after
scaling. Let $A$ be their angles in turns modulo one, and put
$k=|A-A|$. As in [2947, §6][2947],
$$
               m'\le k\le 2d+1<3m'/2
$$
by (10), since each length gives at most two directions of angular
difference. The set $A-A$ is a subgroup: for $z=a-b$ the two
sets $A-a,A-b$ overlap in more than $m'/2$ elements of $A-A$,
so more than half of $x\in A$ have $x-z\in A$. Two differences
admit a common such $x$ and thus their difference is in $A-A$.
Hence the sites lie on a regular $k$-gon and all
$\lfloor k/2\rfloor$ chord lengths occur.

We must check that an off-circle site has to be the center,
even when $n<2d$. If noncentral it sees at least $\lceil m'/2\rceil$
lengths to the circle sites, by circle intersection. At most
$d-\lfloor k/2\rfloor$ are nonchords, leaving at least $m'-d>2$
different matches to chords. Moreover $m'>d$, so it is on a
symmetry axis of the $k$-gon.

First rule out **even** $k$ without presupposing a center. For a
primitive $k$th root $\zeta$ the chord squares span the real
cyclotomic subfield, of degree $\varphi(k)/2$: their sum counting
indices $1,\ldots,k-1$ is $2k$, and the traces
$\zeta^j+\zeta^{-j}$ span that field by averaging powers with their
conjugates, using cyclotomic irreducibility. Thus, allowing **every** nonchord to add a dimension,
$$
                 s\le \varphi(k)/2+d-k/2\le d-k/4 .
$$
This implies $r\ge k/4\ge(n-1)/4$, contrary to $s>12r$ and
$d\le2n/3$. The calculation does not assume that all polygon
vertices are present.

For odd $k$, rotate the axis through a vertex at $1$. An off-circle
noncentral site now has real coordinate $t\ne 0,\pm1$.
Set $z_i=\zeta^i+\zeta^{-i}$. Each match to a chord gives
$z_j=t z_i+1-t^2$. Two distinct matches put $t$ in
$\mathbb Q(\zeta)$ by subtraction. As in [2654, §5][2654] and
[2947, §6][2947], applying $\sigma:\zeta\mapsto\zeta^2$ shows
that every matched $z_i$ is a root of
$$
               (t X+1-t^2)^2-2-\sigma(t)(X^2-2)-1+\sigma(t)^2 .
$$
This polynomial has degree at most two and nonzero linear coefficient
$2t(1-t^2)$. Thus it cannot have the required more than two roots.
Only a possible center remains. Its radius is a new distance
because $6\nmid k$, while its square is in the chord span. This
gives the stated formulas for $k,s,r$. Each chord length has
degree at most two on the circular sites; the center, if present,
gives just $n-1$ pairs at its new length. All lengths are rare.

Under (2), or the corresponding condition with (3),
$v=n-o(n)$ and $3s+12r=3d+9r\le (2-3\eta)n+o(n)$, so (10)
holds for all sufficiently large $n$. In the special range
$n\ge2d$, without a center one has $n\le k=2d+1\le n+1$,
and with a center $n-1\le k=2d-1\le n-1$. The converse counts
follow since a chord length of a full odd polygon occurs $k$
times and deleting one vertex removes just two occurrences.
For example, a full polygon of order $p^3$ for odd primes $p$
has $r=(p^2-1)/2$, allowed in (1) for fixed
$0<\varepsilon\le1/3$ and $p$ large. $\square$

## Reproduction and references

This is an analytic proof. With assertions enabled, run
**python3 -IB verify.py** (Python 3.10+) and compare with [replay.txt](replay.txt).
The optional checks exercise the finite Gram bounds and threshold
arithmetic, not the asymptotic incidence theorems. Repository
inputs are pinned in [antecedents.sha256](antecedents.sha256).

[ep]: https://www.erdosproblems.com/132
[2488]: https://github.com/blakestone-x/math/blob/853d3430947474cc3d8e99266de98f65e1845573/Erdos-132-convex-lattice/rational-affine-squared-distance-rigidity-2488/theorem.md
[2496]: https://github.com/blakestone-x/math/blob/853d3430947474cc3d8e99266de98f65e1845573/Erdos-132-convex-lattice/rational-defect-convex-layers-2496/theorem.md
[2654]: https://github.com/blakestone-x/math/blob/853d3430947474cc3d8e99266de98f65e1845573/Planar-Distance-Sets/wei-cycle-two-spare-distances-2654/theorem.md
[2947]: https://github.com/blakestone-x/math/blob/1f608ebbec994b417d09547ee565b4c1bae8242f/Planar-Distance-Sets/square-root-rational-defect-2947/theorem.md
[pin]: https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-weak-pinned-planar-distance-theorem-September-23-2026/build/sections/introduction.tex
[lean]: https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/Geometry/PinnedDistances/Main.lean
[pt]: https://www.renyi.hu/~pach/publications/iso0209.pdf#page=2
[gk]: https://arxiv.org/pdf/1011.4105v3#page=5
[nozaki]: https://arxiv.org/abs/2203.04492
[2850]: https://github.com/blakestone-x/math/blob/4e1eba4885db71f7138f66c5f0ab90a5d056a14e/Erdos-132-convex-lattice/half-million-cutoff-2850/theorem.md
