# The rational-cosine part of planar equal-distance energy

Let $P\subset\mathbb C$ consist of $n\ge2$ distinct sites. A segment
is an **ordered** pair of different sites, with displacement the
second minus the first. Let $\Lambda$ be the set of positive squared
distances, and put
$$
             d=|\Lambda|,\qquad
             r=d-\dim_{\mathbb Q}\langle\Lambda\rangle_{\mathbb Q}.
$$
Write $\mathcal E_{\mathbb Q}(P)$ for the number of ordered pairs
of segments with displacements $v,w$ satisfying
$$
                |v|=|w|,\qquad \Re(w/v)\in\mathbb Q .
$$
Thus we count the part of equal-distance energy where the unique
direct motion from the first segment to the second has rational
cosine. This includes translations, identical segments, reversals
and shared endpoints. We make no common-denominator assumption.
All logarithms are natural.

**2983. Theorem.** With absolute implied constants,
$$
 \mathcal E_{\mathbb Q}(P)
 \ll n^2+n^{3/2}r^{3/2}\log^2(2+r)\log^{3/2}(2+n).                  \tag{1}
$$
In particular this energy is $o(n^3)$ whenever
$r=o(n/\log^{7/3}n)$. For $d=O(n)$ this is a vanishing proportion
of all equal-distance pairs, since their number is at least
$n^2(n-1)^2/d$. Section 6 gives an explicit finite inequality,
an improvement near the rare-distance counting boundary, and
examples showing limitations. This is not a bound of the same
order for arbitrary angles.

The input from incidence geometry is [Guth–Katz, Proposition 2.2][gk]:
the ordinary equal-distance energy on $b\ge2$ sites is
$O(b^3\log(2+b))$. The main task is to aggregate over many
different imaginary quadratic fields. We separate their directions
by characters, then charge only the nonlargest part of each
one-coordinate fiber. A line argument is needed even after this
separation, to handle a very large class of parallel or
torsion-related directions.

## 1. One support for all short rational relations

Let $T$ be the union of the supports of **all** rational relations
on $\Lambda$ with at most five nonzero coefficients. There is
no condition on the sum of the coefficients. Put $t=|T|$, and
let $M$ be the number of segments with squared label in $T$.
Taking a basis from that family for its span shows $t\le5r$.
Any realized label which is a rational multiple of a member of
$T$ belongs to $T$, by a two-term relation if they differ.
Cauchy–Schwarz and the incidence input give
$$
                    M\ll n^{3/2}\sqrt{t\log(2+n)}.                 \tag{2}
$$

For vectors $v=x'-x$, $w=y'-y$ of two segments, write $e_j$ for
the coordinate at squared label $j$, with $e_0=0$. If
$\alpha=2\Re(w/v)$ is rational, then
$$
 e_{|x-y'|^2}+e_{|x'-y|^2}-e_{|x-y|^2}-e_{|x'-y'|^2}
                      -\alpha e_{|v|^2}                           \tag{3}
$$
is a relation, since the first four terms evaluate to
$2v\cdot w$. This holds also for **unequal** lengths. In particular
if the cosine of an equal-length pair gives a nonintegral $\alpha$,
its common label is in $T$.

If the same vector $v$ occurs at two distinct starts $x,y$, (3)
is the parallelogram identity. Both $|v|^2$ and $|x-y|^2$ occur
nontrivially: their subtracted coefficients are at least two in
magnitude, and the larger crossed label is at least
$|v|^2+|x-y|^2$. This covers collinear progressions as well.
It follows that a vector outside the supported labels has at most
one realization. The starts of any fixed vector have all positive
internal labels in $T$; comparing their ordered pair count with
the incidence input gives the multiplicity bound
$$
             R_{\max}\ll (t+1)\log(2+t).                           \tag{4}
$$
Indeed $b$ such starts satisfy $b^2(b-1)^2\ll t b^3\log(2+b)$;
first use $\log(2+b)=O(\sqrt b)$ and then substitute.
Also $R_{\max}\le(t+1)^2$: on any such start set, take for
each site $z$ the product over labels $j\in T$ of
$(u-z)(\bar u-\bar z)-j$. They are independent by evaluation
and have bidegrees at most $(t,t)$.

For a pair counted by $\mathcal E_{\mathbb Q}$ with label outside
$T$, $\alpha$ is one of $-2,-1,0,1,2$, giving only eight possible
unit ratios. So these pairs contribute at most $8(n(n-1)-M)$.
We now work with the $M$ individual supported segments, retaining
their multiplicities as distinct objects. If $M=0$ the proof of
(1) is already complete.

## 2. Independent direction coordinates

Write $\mathbb S^1$ for the unit circle group and $\mu_{12}$ for
the twelfth roots of unity. Assign to a nonzero vector $v$ its
phase
$$
         \theta(v)=[v/\bar v]\quad\text{in }\mathbb S^1/\mu_{12}.
$$
A single phase consists of twelve unoriented line directions.
If $v,w$ have equal phase then $(w/v)/|w/v|$ is a root of unity
of order dividing $24$. When $|w/v|=1$ and its real part is
rational, twice that real part is a rational algebraic integer
and so is integral. Thus pairs of equal phase contribute at most
$8R_{\max}M$.

For $D$ a positive squarefree integer set
$K_D=\mathbb Q(\sqrt{-D})$, and let $G_D$ denote the image of
$K_D\cap\mathbb S^1$ in $\mathbb S^1/\mu_{12}$. These groups are
independent: if a finite product of one element per distinct
$D$ is the identity, each factor is the identity. To prove this
take unit representatives $z_D\in K_D$. Then
$\prod_D z_D^{12}=1$. In the finite Galois group $\Gamma$ of the
compositum over $\mathbb Q$, the actions on the quadratic fields
are distinct sign characters $\chi_D$: their kernels have distinct
fixed fields. Since $\bar z_D=z_D^{-1}$, conjugating the product by
$\sigma$ replaces each $z_D$ by $z_D^{\chi_D(\sigma)}$. For one
fixed index $J$, raise the conjugated identities to the exponents
$\chi_J(\sigma)$ and multiply over $\sigma$. The exponents for
$D\ne J$ cancel since a nontrivial sign character has sum zero.
Hence $z_J^{12|\Gamma|}=1$. A unit root of unity in an imaginary
quadratic field has rational integral trace between $-2$ and $2$,
so its order divides $12$. This proves independence. One does not
need the quadratic fields to be linearly disjoint as a family.

If $|w/v|=1$ has rational real part and the phases differ, $w/v$
is nonreal and lies in a unique $K_D$, since its imaginary part
squared is rational. In particular $\theta(w)/\theta(v)$ lies
in $G_D$. Keep the finite list of all indices $D$ so arising for
supported pairs. Partition the attained phases by their cosets of
the product of these $G_D$ in the phase group. Choose one base
per coset. By independence, each phase has a unique word:
its base together with the coordinates in the $G_D$ relative to
that base. Equal words mean equal phases. Every counted pair
with different words differs in exactly one field coordinate.
No converse is needed.

## 3. Charging words without a factor for the number of fields

A fiber $F$ fixes the base and all coordinates except one $D$.
Include the axis $D$ as part of the fiber index. In each nonempty
fiber select a most frequent word, with ties resolved arbitrarily.
Call its objects principal in that fiber and write $Z_F$ for the
number of remaining objects, called minority objects. Then
$$
                        \sum_F Z_F\le M\log M.                       \tag{5}
$$
To see this, choose a supported segment uniformly and let $W$
be its random word. For a fiber of size $f$, the conditional
entropy of its free coordinate is at least
$-\log(1-Z_F/f)\ge Z_F/f$, since its highest probability is
$1-Z_F/f$. Multiplying by $f/M$ and summing first over fibers
of the same axis gives a lower bound for
$H(W_D\mid W_{\ne D})$, where the conditioning includes the
base. The sum of these conditional entropies is at most $H(W)$:
in the chain rule, order the base first and replace conditioning
on every other entry by conditioning on earlier entries only,
which can only increase entropy. This last fact follows from
concavity of $-\sum p\log p$ under mixing; the chain rule follows
by factoring joint probabilities. Finally $H(W)\le\log M$.
This proves (5), including the case of no axes.

## 4. Endpoint control in a multiplicative class

Fix one fiber of axis $D$. Split it further into classes $C$
by actual displacement ratios in $K_D^\times$, **not** merely
by the phase ratio. Every different-word pair we need to count
lies in a common class of its unique axis fiber. For a representative
vector $z$ of a class, the class contains every supported segment
in the whole set with displacement in $zK_D^\times$. Indeed such
a ratio has phase in $G_D$, so it preserves the base and every
other coordinate. Both orientations are included.

Let $U$ be the sites incident to the class, $u=|U|$. We claim
$$
                          u\ll t\log(2+t).                         \tag{6}
$$
Here $t\ge1$. For each $x\in U$ select a class segment $x\to x'$
and let $L_x$ be its perpendicular bisector. For different
$x,y\in U$, the ratio $(y'-y)/(x'-x)$ lies in $K_D^\times$,
hence its real part is rational. If $|x-y|^2\notin T$, its
negative unit in (3) must be canceled by one of the two positive
units, since $|x-x'|^2\in T$. Thus $x\in L_y$ or $y\in L_x$.

On any line with $k$ sites of $U$, at most $k$ unordered pairs
can have labels outside $T$: the bisector assigned to each site
misses that site, so intersects the line at most once. At most
$kt$ further unordered pairs lie on the line, since each label
has degree at most two there. Consequently $k\le 2t+3$.
Globally the pairs of $U$ outside $T$ now number at most
$(2t+3)u$ by the same bisector charge. If $u\ge 8t+14$ at least
$u^2/4$ unordered pairs have labels in $T$. Cauchy–Schwarz with
the incidence input yields $u\ll t\log(2+u)$ in this case,
proving (6) by the inversion in (4).

Partition $U$ into blocks $B_i$ according to additive cosets
of $zK_D$, and put $b_i=|B_i|$. The segments of $C$ are
**exactly** the ordered pairs of distinct sites in each block,
taken over all blocks. The only direction to check is inclusion
of every internal pair. Its nonzero vector is $z\beta$ with
$\beta\in K_D^\times$; the squared label is a positive rational
multiple $\beta\bar\beta$ of $|z|^2\in T$, hence belongs to $T$
by §1. The full-class property just proved gives membership.

## 5. The minority energy estimate

In the fiber under consideration the principal word occupies
twelve unoriented directions. Any object of the fiber with one
of those directions belongs to that word, by equality of phase.
For a block $B_i$ let $z_i$ count its ordered minority pairs
and $m_i(j)$ their counts by squared label. We have
$$
             \sum_j m_i(j)^2\ll b_i\log(2+b_i)\,z_i.                \tag{7}
$$
Write $b=b_i$, $z'=z_i$. The bound follows immediately from the
incidence input if $z'\ge b^2/4$, and from $(z')^2\le512 b z'$
when $b<512$. Otherwise some site has at most $z'/b$ outgoing
minority pairs. Its principal neighbors lie on twelve lines
through that site; one such line contains at least $b/16$
sites of the block including the site itself. If $k$ sites
are off that line, each has at most twelve principal neighbors
on it, hence at least $b/16-12\ge b/32$ minority neighbors there.
So $kb\le32z'$.

There are no minority pairs within the line. Minority pairs
between it and its complement have multiplicity at most $4k$
per label by circle-line intersection and the two orientations,
giving energy at most $4kz'$. Pairs entirely off the line have
energy $O(k^3\log(2+k))=O(b\log(2+b)z')$ by the incidence
input and $k\le b,\ kb\le32z'$. Combining by the squared-sum
inequality proves (7), also when one part is empty.

Let $Z_C=\sum_i z_i$. Both-minority interactions in $C$ cost at most
$$
 \sum_j\left(\sum_i m_i(j)\right)^2
 \le u\sum_i\frac{\sum_j m_i(j)^2}{b_i}
 \ll u\log(2+u)\,Z_C .                                             \tag{8}
$$
This remains valid with coinciding words included as an overcount.
A minority object has at most $24u$ principal partners in $C$:
at each start site there are at most two orientations on each
of the twelve directions for a fixed length. Thus either-order
principal/minority interactions cost at most $48uZ_C$.
Two principal objects cannot have different words.

By (6), the cost in (8) plus the mixed cost is
$O(t\log^2(2+t)Z_C)$. Sum over the classes within each fiber
($\sum_C Z_C=Z_F$), then use (5). Along with §2 and §1 this proves
$$
 \mathcal E_{\mathbb Q}(P)
   \ll n^2 + t\log^2(2+t)\,M\log(2+M).                               \tag{9}
$$
Equation (1) follows from (2), $M\le n^2$ and $t\le5r$.
Only the different-word pairs needed a field axis; charging whole
classes on every axis without the minority restriction would not
give this conclusion.

## 6. Finite bounds and limitations

For a version with no implicit constants set
$$
                  U_*=\max\{8t+16,8t^2\},\qquad L_*=(t+1)^2 .
$$
Then, with $0\log0=0$,
$$
 \mathcal E_{\mathbb Q}(P)\le
 8(n(n-1)-M)+8 L_* M+
 U_*(1+\sqrt{8U_*-7})\,M\log M .                                   \tag{10}
$$
To check the size cap $u\le U_*$ directly, in §4 the graph
of labels in $T$ has average degree at least $u-4t-7$.
Any two vertices have at most $2t^2$ common neighbors by the
two-circle test. Thus the average degree $b$ satisfies
$b(b-1)\le2t^2(u-1)$ by summing ordered neighbor pairs at
each vertex and using convexity. If $u>8t+16$ then
$b>u/2+1$, forcing $u<8t^2$. By the same argument with a
single label, its ordered pair count on $u$ sites is at most
$u(1+\sqrt{8u-7})/2$. Each different-word pair uses at least one
minority object, with a factor of two for its position. Apply
this single-label estimate on each class's sites and use (5),
(4) and the eight-ratio counts to get (10). If desired, the
logarithm of positive $M$ there can be replaced by
$\lceil\log_2 M\rceil$.

**Near the counting boundary.** If at most one positive distance
is realized on at most $n$ unordered pairs, then
$d\le\lfloor n/2\rfloor$ and
$$
                  M\le2+(n+1)(n-2d+2t).
$$
Indeed all but at most one of the $d$ labels, and in particular
at least $d-t-1$ labels outside $T$, require at least $n+1$
unordered pairs each. In this setting, if $n-2d=O(r+1)$,
(9) yields $\mathcal E_{\mathbb Q}(P)=o(n^3)$ already for
$r=o(n/\log^{3/2} n)$. These are necessary restrictions only,
not a resolution or an improved cutoff for [Erdős–Pach #132][ep].

**Examples.** For the square grid with $n$ a perfect square,
every equal-length pair of vectors has rational cosine. The
classical grid estimate recalled in [Guth–Katz, §1][gk] gives
$d=O(n/\sqrt{\log n})$; $r=d-1$ since all labels are integers.
Thus $r=o(n)$ alone cannot force $o(n^3)$ rational-cosine
energy, by the elementary lower bound preceding §1.

Conversely, for a regular polygon of odd prime order $p\ge5$,
$r=0$. Indeed at unit radius a relation among
$2-\zeta^j-\zeta^{-j}$ for $1\le j\le(p-1)/2$, $\zeta$ primitive
of order $p$, would yield a polynomial of degree at most $p-1$
vanishing at both $\zeta$ and $1$, hence zero. For one directed
segment all equal-length partners have vectors obtained by
multiplication by $\pm\zeta^j$; the $2p$ segment placements
so obtained have distinct vectors. Only $j=0$ modulo $p$ gives
rational real part, by the same minimal polynomial. Consequently
$\mathcal E_{\mathbb Q}=2p(p-1)$ while the ordinary energy
is $2p^2(p-1)$.

## Context and reproducibility

We use the ordinary equal-distance energy of [Guth–Katz][gk], not
an incidence estimate with the rational-cosine restriction built
in. [Schwartz–Solymosi–de Zeeuw][ssz] restrict directions by
rationality of the angle in degrees, a different condition.
Our angles are relative, and it is the cosine that must be rational.
No priority claim is made. Literature checked December 14, 2026.

This proof is analytic. Run **python3 -IB verify.py** with
assertions enabled (Python 3.10+) and compare [replay.txt](replay.txt).
The checks use exact arithmetic in $\mathbb Q(i,\sqrt2)$, whose only
imaginary quadratic subfields are $\mathbb Q(i),\mathbb Q(i\sqrt2)$.
Its twelfth roots of unity are the fourth roots (a primitive
third root would require $\sqrt3$ in its real subfield). The tests
compare direct counting with the two-axis charge, including
products of independent phases, tied words, repeated displacements
and disjoint affine blocks. A separate 523-site line-heavy
control exercises the minority split in (7). The entropy product
test uses integer powers. These finite checks do not verify the asymptotic incidence
theorem or replace the proof.

[gk]: https://arxiv.org/pdf/1011.4105v3#page=5
[ssz]: https://www.cambridge.org/core/journals/mathematika/article/abs/rational-distances-with-rational-angles/52BE4EE39B56DB483D87E2F13AB3EF00
[ep]: https://www.erdosproblems.com/132
