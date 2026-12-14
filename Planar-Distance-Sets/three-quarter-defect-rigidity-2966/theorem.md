# A three-quarter threshold for planar distance sets of small rational defect

Let $P$ be $n$ distinct planar sites. Let $d$ be the number of
distinct positive distances and let $K$ count those realized by at
most $n$ unordered pairs. Such a distance is called rare. Write
$\lambda_1,\ldots,\lambda_d$ for the **squares** of the distances and
$$
 s=\dim_{\mathbb Q}\operatorname{span}_{\mathbb Q}\{\lambda_i\},
 \qquad r=d-s,\qquad
 v=\dim_{\mathbb Q}\operatorname{span}_{\mathbb Q}(P-P),\qquad
 q=n-1-v.
$$
No coefficient-sum condition is imposed on the relations counted
by $r$. These dimensions are invariant under similarities.

**2966. Theorem (dimension criterion).** For all sufficiently large $n$, the condition
$$
                     3v>4s+21r                                     \tag{1}
$$
forces the following structure. Up to similarity, the sites are
a subset of the vertices of a regular polygon of odd order $H$,
optionally with the center added. Every positive chord length of
the full polygon occurs. With $c=1$ if the center is included and
$c=0$ otherwise,
$$
                H=2d+1-2c,\qquad s=\frac{\varphi(H)}2,\qquad K=d.    \tag{2}
$$
There is no convex-position hypothesis.

**Corollary (sharp leading density).** For every fixed $\varepsilon,\eta>0$
and sufficiently large $n$ depending on them, the same conclusion
holds if
$$
         r\le n^{1-\varepsilon},\qquad d\le (3/4-\eta)n.             \tag{3}
$$
In fact (1) is equivalent to $4d+17r+3q<3n-3$, and [2960, (1)][2960]
gives $q=o(n)$ uniformly in the stated defect range. This raises
the sufficient density in [2960] from $2/3-\eta$ to $3/4-\eta$.
It uses the same incidence input there; the classical-incidence
variant there applies here as well with the correspondingly
smaller defect exponent.

The fixed gap $\eta$ in this corollary cannot simply be
dropped in general: there are infinitely many $n$ with $r=1$, $3v=4s$,
$d=(3n-2)/4$ and no circle through $n-1$ sites. Nor may the
power saving on $r$ be replaced by just $r=o(n)$, even for
$d=o(n)$. These two distinctions are proved in §5. We do not
claim an optimal lower-order correction, an optimal coefficient
of $r$ in (1), or a numerical onset. In particular this is not
a solution of [Erdős–Pach #132][ep] for arbitrary defect.

**Method.** The low-degree alternative inside [2955] is isolated
before imposing its polynomial-in-$r$ order condition.
[Pach–de Zeeuw][pdz] and [1799] then reduce to at most two
positive radii. At the two-radius boundary the key step is
arithmetic: the common angle grid of [1801] forces the rational
distance space to contain *all* products of radii times an entire
real cyclotomic field. We give this calculation for any fixed
number of radii. Its rank test, not an estimate with an unknown
additive error, excludes the second radius under (1).
The polygon threshold for **convex** sites is a distinct result;
see [jeanfelixM's Fishburn manuscript][jf] and
[Davis's comparison][davis]. Neither the common-grid theorem
itself nor the underlying aligned-ring construction is asserted
new here. Literature check: December 14, 2026. No priority claim.

## 1. Extracting a bounded-degree curve

We give the finite part explicitly. For
$$
               n>256,\qquad s\ge184,\qquad 3v>4s+21r,               \tag{4}
$$
some nonzero real polynomial of degree at most twelve vanishes
on all sites. For (1) at growing $n$, the first two bounds in (4)
are automatic eventually: $n-2\le2d^2$ by intersecting circles
about two fixed sites, and
$$
                    v\le2s,\qquad s>21r/2,\qquad
                    v>4s/3,\qquad 4d<3n-3.                         \tag{5}
$$
The first bound follows by polarization and pairing with a real
basis of the linear span of the site differences. The others use
(1) and $v\le n-1$. In particular the sites are not collinear under
(4).

Here is the exact transfer of the polynomial-identity argument of
[2955, §§2–6][2955]. Suppose the contrary, i.e. [2955, (4)][2955]
there; taking real and imaginary parts allows complex coefficients.

* The field-or-three-variable argument there in §2 uses
  $v>4s/3$, not $n\ge2d$. It produces the normalized algebraic
  labels used in §3. Put $e=2s-v$ and let $h\le r$ be the dimension
  of the span of the conjugate fourth-power rows modulo the
  linear label rows. Write $D\ge0$ for the dimension of the sum
  of the supports of their compressions to the rational affine
  kernel. The fourth-power identity there gives $D\le3h$.
  The rank-seven formulas in that section hold by the assumed
  absence of a polynomial of degree at most twelve.
* Instead of using an upper bound on $q$ or $2d\le n$ to get
  [2955, (7)][2955], we have directly
  $$
       e+7h-D\le 2s-v+7r<2s/3 .
  $$
  Hence its (8) holds as well. In the three-variable case the
  number of blocks is $s/2$ and the kernel dimension there is
  $3s/2-v$, giving $3s/2-v+7h-D<s/6$. The marked-block proof
  of (9)–(11) there and the slope checks in §4 use these bounds
  and $s>10r$ from (5). Thus the three-variable case is excluded
  and the only possible field cases have four or five blocks in
  each row support, counting the row's own block.
* The overlap, polynomial inverse and incidence-cycle obstructions
  of §5 there exclude four blocks using the same supported
  dimension bounds and the degree-twelve condition. In §6 there
  the squarefree reduction uses $n>2^8$; in the remaining
  discrepancy argument the contradiction is
  $4s/3<v\le6s/5+\sqrt{2d}+1$. This is still impossible since
  $d<11s/10$ and $s\ge184$, just as there.

Thus the no-polynomial alternative is impossible. The low-degree
branch of §1 and the polygon-order conclusions of §7 in [2955]
are **not** being applied in the wider density range here.

## 2. From the curve to concentric circles

Factor off all real line and positive-radius circle components
of the polynomial from §1. There are at most twelve of them.
Containment of a full line or circle implies divisibility by its
equation, for instance by polynomial division on the line or the
two branches of the circle. The remaining curve, if any, has
degree at most twelve and contains no line or circle.
By [Pach–de Zeeuw, Theorem 1.1][pdz] it contains at most
$O(d^{3/4})$ sites: $m$ sites on such a curve determine
$\gg m^{4/3}$ distances with the constant depending only on
degree. This also covers isolated real sites.

A line contains at most $d+1$ sites and a circle at most $2d+1$
by pinning at an extreme line site or at a circle site. Thus
$n=O(d)$. More importantly a collinear part contributes rational
affine dimension at most $\sqrt{2d}$: for $z+1$ rationally
affinely independent sites on one line all $\binom{z+1}2$
lengths are different, since any equality would give a signed
rational affine relation along the line. Partition the sites
among the components, assigning overlaps just once. Summing the
affine dimensions costs at most one further vector per part
to join their base points. Since $v>4s/3$ and $s>10r$, we have
$v\gg d$. It follows that $\gg d\gg n$ sites lie on a single
positive-radius circle.

Apply [1799] with $C=1,\delta=1/8$ about that center $o$:
the linear-size circle has at least $n^{7/8}$ sites eventually,
and $d<3n/4$. If $b$ is the number of occupied positive radii,
$c=\mathbf1_{\{o\in P\}}$ and $n'=n-c$, the result gives
$$
                K\ge (b+1)n'/4-O(n^{2/3}).
$$
In particular $b\le2$ for all sufficiently large $n$.
We use a more precise argument to rule out two.

## 3. Arithmetic of the nearly extremal shell grids

This section is independent of (1). Fix $b\ge1$, assume exactly
$b$ positive radii $t_1,\ldots,t_b$ about some center, and keep
$n'=n-c$ as above. Define
$$
               N=\binom{b+1}2,\qquad B_b=24\binom N2+b+1.
$$
**Grid rank lemma.** For all sufficiently large $n$ depending only
on $b$, assume
$$
             K\le\frac{b+1}{4}n'+\frac{n'}{1000b},
                  \qquad s>2Nr .                                  \tag{6}
$$
There is a common **odd** order $H$ such that after rotation
each shell is on $t_i\mu_H$ or $-t_i\mu_H$, where $\mu_H$ is the
group of complex $H$th roots of unity. For
$F=\mathbb Q(\zeta_H+\zeta_H^{-1})$ with $\zeta_H$ primitive,
the $N$ products $t_i t_j$ for $i\le j$ are linearly independent
over $F$. Moreover
$$
 \begin{split}
    K=d&=N(H-1)/2+\binom b2+bc,\qquad
       s=N\varphi(H)/2,\\
    v&\le b\varphi(H)=4s/(b+1).
 \end{split}                                                        \tag{7}
$$

**Proof.** The first inequality in (6) is exactly the hypothesis
[1801, (1)][1801] for fixed $b$. By its common-grid conclusion
all shells use an $H$-vertex regular grid, with offset zero or
half a step, and
$$
     0\le bH-n'\le\frac4{b+1}
       \left(K-\frac{b+1}4n'+B_b\right),\qquad
     NH/2-B_b\le K\le d\le NH/2+N+b.
$$
Here $H\ge n'/b$ tends to infinity. In particular
$bH-n'< H/2$ for large $n$, by (6), so each shell contains
more than half its grid. All angular differences in the appropriate
coset occur for each pair of shells: the two translated subsets of
the same grid overlap by size. This includes differences within
each shell.

If $H$ is even, the $H/2$ positive chord squares on one shell
span at most $\varphi(H)/2\le H/4$ rational dimensions, by the
real cyclotomic subfield. Thus $r\ge H/4$. Since $d=s+r>(2N+1)r$,
this contradicts $d\le NH/2+N+b$ for large $H$.
So $H$ is odd. Now half a step is a half-turn modulo the grid.

Set $f=[F:\mathbb Q]=\varphi(H)/2$.
The span of the squared labels is exactly
$$
                     \sum_{i\le j} t_i t_j F .                      \tag{8}
$$
Indeed positive chord squares on shell $i$ span $t_i^2 F$:
after scaling by $t_i^{-2}$ the chord squares are
$2-\zeta_H^j-\zeta_H^{-j}$, whose sum for $1\le j<H$ is $2H$.
The span therefore contains $1$ and all real traces, which
span the real subfield by averaging powers with their conjugates.
All squared cross distances have the form
$t_i^2+t_j^2\pm t_i t_j(\zeta_H^l+\zeta_H^{-l})$ with a fixed
sign for each shell pair and all $l$ represented. Subtract the
diagonal terms to get every $t_i t_j F$. Center distances do
not enlarge this span.

If the $N$ products were dependent over $F$, then
$s\le(N-1)f\le(N-1)H/2$. The lower bound $d\ge NH/2-B_b$
would give $r\ge H/2-B_b$, contradicting $s>2Nr$ for large
$H$. This proves independence and the formula for $s$.

There are no coincidences between positive lengths from different
shell pairs: their squares have different coefficient vectors in
(8). In particular a cross pair uses two distinct diagonal terms,
whereas a within-shell length uses one. The $c b$ possible
center distances are likewise separate: a chord equal to its
own radius would require $6\mid H$. Consequently each shell
contributes $(H-1)/2$ within-shell labels and each distinct
shell pair contributes $(H+1)/2$ cross labels. This gives the
formula for $d$. Within one shell, each fixed positive length has
degree at most two. Between two shells its pair count is at most
twice the smaller population, at most $n$, by circle intersection
at one endpoint. Center labels have at most $n-1$ pairs each.
Hence $K=d$.

Identifying the plane with $\mathbb C$, and translating $o$
to zero, the rational difference space is contained in
$\sum_i t_i\mathbb Q(\zeta_H)$, proving the bound on $v$.
This proves the grid rank lemma. $\square$

**Exact affine rank from the masks.** In the situation of (6),
write each occupied subset as $\epsilon_i t_i\zeta_H^{I_i}$
with $\epsilon_i\in\{1,-1\}$ and $I_i\subseteq\{0,\ldots,H-1\}$.
Let $R_i$ be the rank of the residues $X^j\bmod\Phi_H(X)$
for $j\in I_i$ over $\mathbb Q$, where $\Phi_H$ is the cyclotomic
polynomial. Then
$$
 v=\sum_i R_i-\xi,\quad
 \xi=\begin{cases}
 0& \text{if the center is present or some mask supports a multiple}\\
  & \text{of }\Phi_H\text{ over }\mathbb Q\text{ nonzero at }1,\\
 1&\text{otherwise}.
 \end{cases}                                                        \tag{9}
$$
Here support means that the polynomial has nonzero coefficients
only at exponents in that mask. Indeed the $t_i$ are independent
over $F$ by multiplying a putative relation by $t_1$ and using
product independence. They remain independent over
$\mathbb Q(\zeta_H)$: add and subtract complex conjugates and
divide the latter difference by $\zeta_H-\zeta_H^{-1}$ to get
relations over $F$. Thus the linear spans of the different
shells from the origin form a direct sum of dimensions $R_i$.
On passing to differences we lose one dimension exactly if
every linear relation on the sites has coefficient sum zero.
The center gives a relation of sum one; otherwise each relation
splits into separate shell relations. On one mask these are exactly
multiples of $\Phi_H$, with coefficient sum given by evaluation
at $1$. This proves (9). In particular if all shells are full,
then $v=b\varphi(H)$, with or without the center.

## 4. One shell and the endpoint of the angular difference test

Return to (1), with $b\le2$ as in §2. If $b=2$, then
$K\le d<3(n-1)/4\le3n'/4$ and $s>6r$ by (5). Thus (6) holds with $N=3$.
By (7), $v\le4s/3$, contradicting (1).

We are left with a single positive radius. Normalize it to one
and let $A$ be the set of the $n'$ angles in turns modulo one.
Every positive chord length represents at most two angular
differences, so
$$
 |A-A|\le2d+1\le (3n-2)/2\le(3n'+1)/2.                              \tag{10}
$$
We cannot simply assume the strict $3/2$ difference-set test here.

Let $G$ be the period subgroup of $A-A$, finite since $A-A$ is
finite and nonempty. Put $g=|G|$ and let $l$ count the $G$-cosets
met by $A$. By [Kneser's addition theorem][kneser],
$$
              (2l-1)g\le |A-A|\le (3n'+1)/2
                          \le (3lg+1)/2 .
$$
Hence $(l-2)g\le1$, excluding $l\ge3$ since $n'>3$.
If $l=2$, then $3g\le(3n'+1)/2$ implies $n'=2g$ and both
cosets are full. Their angle grids have the same barycenter
since $g>1$, whence $q\ge1$ by subtracting their sums. But then
(1) gives $4d<3n-6$, hence $|A-A|<3n'/2$, contradicting
$|A-A|\ge3g$. Thus $l=1$ and $A-A=G$, since it is a union of
$G$-cosets containing zero and lies in $G$.

Taking $H=g\ge n'$, the circular sites lie on a regular
$H$-gon and all its chord lengths occur. Even $H$ would again give
$r\ge H/4$ by the chord rank, impossible since $d>11r$ and
$d<3n/4$. For odd $H$ the center adds one label if present,
but does not increase the squared rank. Counting as in §3 yields
(2), completing the proof of the theorem.

## 5. Sharpness and limitations

**Full aligned grids, including two rings.** For any fixed $b\ge1$, take full aligned
regular polygons of the same odd prime order $p$ at the radii
$$
                        t_i=u^{3^{i-1}},\qquad 1\le i\le b ,
$$
where $u>1$ is transcendental. Each unordered pair of radii
has a distinct exponent sum by ternary expansion, so the products
are independent over the real cyclotomic field. The calculation
in §3 now applies directly, without needing (6). For $c=0$ or $1$,
$$
 n=bp+c,\qquad
 d=K=N(p-1)/2+\binom b2+bc,\qquad
 s=N(p-1)/2,\qquad v=b(p-1).
$$
In particular for $b=2,c=0$, one has
$$
            n=2p,\qquad d=(3n-2)/4,\qquad r=1,\qquad 3v=4s .
$$
No circle contains $n-1$ sites when $p\ge5$: a circle other
than the two given circles contains at most four, and each of
the two contains only $p$. These examples disprove replacement
of the fixed density gap by the bare inequality $d<3n/4$ in
general, even at constant defect. They are **not** examples with
a nonrare length.

**Square grids.** For $P=\{0,\ldots,m-1\}^2$ with $m\to\infty$
we have $n=m^2,\ s=1,\ v=2$, and $d=o(n)$ by the classical
sum-of-two-squares obstruction. For completeness, a prime
$p\equiv3\bmod4$ dividing a sum of two integer squares divides
both coordinates, so divides the sum to at least the second
power. For any fixed finite set of these primes the admissible
integers thus have upper density at most
$\prod_p(1-(p-1)/p^2)$ by the Chinese remainder theorem. These
products tend to zero: $\sum_{p\equiv3\bmod4}1/p=\infty$ follows
by dividing the Euler product of $\zeta(x)$ by that of
$L(x,\chi_{-4})$ for $x>1$. Here $\chi_{-4}$ is zero on even
integers and $1,-1$ on $1,3\bmod4$, respectively. The quotient is
$$
             (1-2^{-x})^{-1}
                   \prod_{p\equiv3\bmod4}
                        \frac{1+p^{-x}}{1-p^{-x}} .
$$
It is unbounded as $x\downarrow1$, since the alternating series for
$L(x,\chi_{-4})$ is positive and at most one; convergent prime
reciprocals would give a uniform bound. All grid labels are at
most $2m^2$, proving $d=o(n)$. Hence $r=o(n)$ while $q=n-3$,
and no circle contains $n-1$ sites since it meets each row at
most twice. This explains why (3) needs a genuine restriction on
defect, without claiming the precise logarithmic boundary.

## Reproduction

All proofs above are analytic. With assertions enabled, run
**python3 -IB verify.py** and compare with [replay.txt](replay.txt).
The finite controls check the arithmetic and occupancy issues,
not the external asymptotic estimates. See
[antecedents.sha256](antecedents.sha256) for the repository pins.

[1799]: https://github.com/blakestone-x/math/blob/d089158bdec6e8d0020aa66f3b6f0f1c72100249/Erdos-132-convex-lattice/heavy-circle-shell-structure-1799/theorem.md
[1801]: https://github.com/blakestone-x/math/blob/d089158bdec6e8d0020aa66f3b6f0f1c72100249/Erdos-132-convex-lattice/concentric-shell-extremizer-stability-1801/theorem.md
[2955]: https://github.com/blakestone-x/math/blob/d089158bdec6e8d0020aa66f3b6f0f1c72100249/Planar-Distance-Sets/prime-square-center-defect-2955/theorem.md
[ep]: https://www.erdosproblems.com/132
[pdz]: https://arxiv.org/pdf/1308.0177v4#page=2
[kneser]: https://arxiv.org/pdf/1303.3539v1#page=1
[jf]: https://github.com/jeanfelixM/open-math-agents/blob/21a60438428c648c1628e4da329c0d1feb13df8c/research/erdos-132/new-motion/fishburn-exact.md
[davis]: https://itsdavis.com/solved-conjectures/results/fishburn-polygon-rigidity/
[2960]: https://github.com/blakestone-x/math/blob/dbe8fadedcc83e86b02dfd171bb083de0cb336bc/Planar-Distance-Sets/almost-full-rational-affine-rank-2960/theorem.md
