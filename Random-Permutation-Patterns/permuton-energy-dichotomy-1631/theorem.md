# Distinct patterns of permuton samples: an energy dichotomy

## 1. Model and statement

A **permuton** $\mu$ is a probability measure on the unit square with
both marginals uniform. Take $n$ independent points with law $\mu$.
Read the ranks of their second coordinates in increasing order of the
first. This gives a random host permutation $\pi_n$; there are almost
surely no ties. A pattern is the relative order of an arbitrary
subsequence, not necessarily consecutive. Set
$$
 I=I(\mu)=
 \begin{cases}
 \displaystyle\int_{[0,1]^2} f^2,&d\mu=f\,dx\,dy,\quad f\in L^2,\\
 +\infty,&\text{otherwise}.
 \end{cases}
$$
In particular, a nonzero singular component gives $I=\infty$.
Let $P_{n,k}$ be the number of distinct length-$k$ patterns
in $\pi_n$, with $P_{n,0}=1$. Define
$$
 L_{n,k}=\frac{P_{n,k}}{\binom nk},\qquad
 W_n(p)=\sum_{k=0}^n p^k(1-p)^{n-k}P_{n,k}.
$$
A **mask** selects either a uniform $k$-subset of positions with
$k/n\to p$, or each position independently with probability $p$,
independently of the host. Let $M$ count the masks realizing its
pattern, including itself. Throughout $0<p<1$ is fixed.

**Theorem.** For every fixed permuton:

* If $I<\infty$, let $Z_d$, $d\ge2$, be independent Poisson variables
  of means $2(d-1)I$. Both $L_{n,k}$ and $W_n(p)$ converge in
  distribution to
  $$
    W_I(p)=\prod_{d\ge2}\big(1-p(1-p)^{d-1}\big)^{Z_d}.
    \tag{1}
  $$
  Convergence is joint for any finite list of such counts, with
  the **same** $Z_d$ at all parameters. The product is positive
  almost surely. The multiplicity in either mask model satisfies
  $$
    M\ \Longrightarrow\ 2^J,\qquad
    J\sim\operatorname{Poisson}\!\left(4I\frac{1-p}{p}\right).
    \tag{2}
  $$
* If $I=\infty$, both normalized counts tend to zero in probability
  and $M$ tends to infinity in probability.
* All nonnegative integer joint moments of the normalized counts
  converge. In particular, interpreting $\exp(-\infty)=0$,
  $$
   \lim\mathbb E L_{n,k}=\lim\mathbb E W_n(p)
       =\exp\!\left(-2I\frac{1-p}{p}\right).
    \tag{3}
  $$

Since $\int(f-1)^2=I-1$ in the finite case, the uniform permuton
is the **unique maximizer** of (3). In fact (1) gives stochastic
ordering in $I$ by adding independent Poisson counts. For the
ordinary unweighted number of distinct patterns (including empty),
dividing by $2^n$ corresponds to $p=1/2$, so the maximum limiting
mean is $e^{-2}$. This is a statement about i.i.d. sampling from
fixed permutons, **not** about deterministic extremizers or even
arbitrary sequences with a given permuton limit.

Sections 2–4 treat finite energy. Section 5 proves the converse by
a grid argument that does not assume absolute continuity. No
boundedness, continuity or positive lower bound for $f$ is assumed
in the finite case.

## 2. Ruling out nonlocal matches under an $L^2$ density

Use labeled points and the two coordinate orders. In the fixed-size
model one can designate a particular set $X$ of $k$ labels instead
of sampling positions: conditional on the host its position set
is uniform by exchangeability. Realizations of the same pattern
correspond bijectively to injections $\phi:X\to[n]$ increasing in
both orders. The positional matching is forced. A **single
replacement** moves just one label to an omitted label; this is
possible precisely when no other selected point lies strictly
between them in either coordinate.

**Nonlocal lemma.** If $I<\infty$ and $k\ge\alpha n$ for fixed
$\alpha>0$, with probability tending to one **every** successful
nonidentity map consists of disjoint single replacements, in
distinct gaps of its fixed labels in each order. Exterior gaps
count as well. The conclusion holds uniformly on this range of $k$.

**Graph and counting.** Nontrivial directed cycles are impossible:
once a move in a cycle goes up or down in one order, every successive
move must go the same way. Apart from $F=k-a$ fixed points, the map
therefore consists of $s$ nontrivial directed paths with a total of
$a$ arrows. The paths use $m=a+s$ vertices, $s$ of them terminal
labels outside $X$. Thus $1\le s\le a\le k$. For given $a,s$ the number
of maps before testing either order is
$$
 (k)_{\underline a}\binom{n-k}s\binom{a-1}{s-1}
 \ \le\ \frac{2^m n^m}{s!},
 \tag{4}
$$
where $(x)_{\underline t}=x(x-1)\cdots(x-t+1)$. Indeed, choose
and canonically list the terminal labels, then cut an ordered list
of $a$ distinct domain labels into the corresponding nonempty paths.
No successful arrow crosses a fixed point, by comparison with it, so
each full path belongs to a single gap in each order.

**An anchored volume bound.** Fix one map. Prescribe arbitrary
coordinates for a subset $A$ of $r$ path vertices, hitting every
path. It suffices to consider configurations with distinct coordinates
in each order. Give the remaining $b=m-r$ path vertices independent
uniform *area* law. Give the $F$ fixed labels their actual i.i.d. law
$\mu$, independently. If $F+2b\ge k$ then the probability of success
in this auxiliary experiment is at most
$$
 C_\alpha^m n^{-2b}.
 \tag{5}
$$
Constants denoted by $C$ may increase from line to line. To prove
(5), condition on the fixed points. Let $V_j$ be the probability
of order preservation in coordinate $j$ over the $b$ uniform
coordinates there. The conditional success probability is $V_1 V_2$.
Even though the two sets of fixed coordinates can be dependent,
Cauchy–Schwarz gives the bound
$(\mathbb E V_1^2\,\mathbb E V_2^2)^{1/2}$ after averaging.

For one coordinate, $\mathbb E V_j^2$ is obtained by taking **two**
independent copies of the $b$ uniform labels against the same $F$
fixed labels and the same prescribed $A$. In that coordinate the
$F+2b$ random coordinates are independent uniforms, since the
marginal is uniform. Condition on their sorted values; all
$(F+2b)!$ label orders are equally likely.

1. In the order for one copy, with fixed labels removed, record
   each of the $m$ path slots as domain only, image only or both.
   This word determines all arrows on the slots, since the
   $i$-th domain slot must map to the $i$-th image slot. Mark
   which slots belong to $A$; their labels are forced by the
   prescribed coordinate order. Every path has a marked vertex,
   so directed edges force the remaining labels on that path.
   Thus at most $6^m$ relative orders are possible for one copy.
2. In the combined order consider the $r+1$ intervals separated by
   the prescribed coordinates. In each interval all random slots
   not used by fixed labels form a prefix and a suffix, either
   possibly empty. Indeed a copied vertex must have a prescribed
   vertex in its own fixed-point gap, so cannot have a fixed label
   on both sides within that interval. If there is no fixed label
   there, any division into prefix and suffix suffices. The two
   exterior intervals only reduce the choices. The possible
   length data are bounded by the weak compositions of $2b$ into
   $2(r+1)$ parts, at most $2^{2m+1}$ choices.
3. Mark each of the $2b$ slots by its copy in at most $2^{2b}$
   ways. The two relative orders in step 1 then suffice to fill
   the slots. Assign the $F$ fixed labels in at most $F!$ ways.

It follows that $\mathbb E V_j^2\le C^m F!/(F+2b)!$. Since
$(F+2b)_{\underline{2b}}\ge ((F+2b)/e)^{2b}$ by the geometric
mean bound on the largest factors of a factorial, this proves (5).
We have not squared a marginal success probability under $\mu$.

**Splitting the path vertices.** Give each path vertex $i$ a
nonnegative density factor $g_i\in L^2$ (not necessarily of total
mass one). In the integral over these vertices and the true fixed
labels, the mass of success satisfies
$$
 \int {\bf1}_{\rm success}\prod_{i=1}^m g_i(z_i)
       \prod_i dz_i\,d\mu^{\otimes F}
 \ \le\ C_\alpha^m n^{-m}\prod_i\|g_i\|_2.
 \tag{6}
$$
Partition the path vertices into sets $A,B$ of sizes differing by
at most one, both hitting every path. This is possible by putting
one vertex of each path in each set and then balancing. Apply
Cauchy–Schwarz to the two products of factors, keeping the success
indicator in both integrals. In the first integral the factors on
$A$ are squared and the vertices of $B$ are uniform. Condition on
the coordinates of $A$ and apply (5) with $b=|B|$, observing
$F+2b\ge F+m-1=k+s-1\ge k$. Integrating over $A$ gives the bound
$C_\alpha^m n^{-2|B|}\prod_{i\in A}\|g_i\|_2^2$. Reverse the
roles for the other factor and take the geometric mean to get (6).

**Tightness of the map sizes.** We show that the expected number
of successful maps with $m$ exceeding a cutoff tends to zero as
the cutoff goes to infinity, uniformly for sufficiently large $n$.
Taking all $g_i=f$ in (6) and using (4) bounds the expected count
at each $a,s$ by $C_{\alpha,f}^m/s!$. This is summable over all
$m$ and $s\ge m/8$, since there are at most $m$ choices at a
given $m$ and $s!\ge\lfloor m/8\rfloor!$.

For $s<m/8$ split $f$ at a large fixed height $H\ge1$, calling
a vertex heavy if $f(z_i)>H$ and light otherwise.

* With at least $m/4$ heavy vertices, apply (6) to the
  corresponding restricted densities. Write
  $\delta=\|f{\bf1}_{f>H}\|_2/\|f\|_2$. Including all choices
  of heavy vertices, the bound becomes
  $(2 C_{\alpha,f}\delta^{1/4})^m/s!$. Choose $H$ so this is
  at most $2^{-m}/s!$.
* Otherwise prescribe all heavy vertices and one vertex on
  every path not yet hit. There are fewer than $3m/8$
  prescribed vertices. The $b>5m/8$ remaining ones are light,
  so bound their densities by $H$ and apply (5). Integrate
  the prescribed vertices against their actual restricted laws,
  of mass at most one. Including (4) and at most $2^m$ choices
  of the heavy subset, the bound is
  $(C_{\alpha,H}n^{-1/4})^m/s!$ since $m-2b<-m/4$.
  This is summable for sufficiently large $n$.

**Fixed sizes.** For fixed $a,s$, the part with at least one
heavy vertex can be made uniformly arbitrarily small by (4), (6)
and $H\to\infty$. Hold $H$ fixed for the light part. If $a>s$,
prescribe one vertex per path and use (5) with $b=a$ to get
$O_{\alpha,H,m}(n^{s-a})$ after counting maps. This tends to zero.

If $a=s$, all paths are pairs. For $s\ge2$ we must exclude two
pairs in the same fixed-point gap in either order. Bound all
path densities by $H$ and condition on the fixed labels. For
uniform path vertices in one coordinate, write $G_i$ for the
$F+1$ gap lengths there. The probability each pair is within one
gap is $X_G=(\sum_i G_i^2)^s$; if two specified pairs must share
a gap, the probability is
$Y_G=(\sum_i G_i^4)(\sum_i G_i^2)^{s-2}$. In either coordinate
the gaps are uniform-simplex spacings, so
$$
 \mathbb E X_G^2=O_s(n^{-2s}),\qquad
 \mathbb E Y_G^2=O_s(n^{-2s-2}).
$$
Indeed, the monomials have degree $4s$ and expectations
$F!\prod_i j_i!/(F+4s)!=O_s(n^{-4s})$ for exponents $j_i$,
by the elementary simplex integral. There are respectively
$O_s(n^{2s})$ and $O_s(n^{2s-2})$ terms. Cauchy–Schwarz across
the two coordinates now costs $O_s(n^{-2s-1})$ per map before
the constant $H^{2s}$ and a finite union over pairs and
coordinates. The map count is $O_s(n^{2s})$. This proves the
fixed-size exclusion. Together with tightness it proves the
nonlocal lemma: different gaps imply each arrow is individually
a valid single replacement. $\square$

## 3. Poisson limits for pairs of nearby ranks

For two host points, write $h$ for the difference in position
ranks and $v$ for the absolute difference in value ranks, with
the left endpoint taken first. Both are positive. Let $N_{h,v}$
count such pairs. Their **support** is the two endpoints together
with all points strictly between them in either coordinate.

**Local lemma.** For every fixed $R$, the variables $N_{h,v}$
with $h,v\le R$ converge jointly to independent Poisson variables
of mean $2I$. With probability tending to one these pairs have
disjoint supports, each of size $h+v$. For all $n\ge4$,
$$
 \mathbb E N_{h,v}\le C I(1+\max(h,v))^2.
 \tag{7}
$$

Extend $f$ by zero to the plane. We use two elementary consequences
of $f\in L^2$. First, translations are continuous in $L^2$ (approximate
by continuous functions of compact support). Hence for fixed $w$
the function $f(z)f(z+w/n)$ converges to $f(z)^2$ in $L^1(dz)$,
and its $L^1$ norm never exceeds $I$. Second, with
$$
 \eta(t)=\sup_z\left(\int_{z+[-t,t]^2}f^2\right)^{1/2},
$$
we have $\eta(t)\to0$ as $t\downarrow0$ by absolute continuity of
the integral. Every square of side $2t$ has mass at most $2t\eta(t)$.
More generally, rectangles of area $O(n^{-2})$ have mass $o(n^{-1})$
uniformly by Cauchy–Schwarz and the same absolute continuity.

**Disjoint endpoints.** Take a fixed mixed factorial moment of
total order $\ell\ge1$ with prescribed successive offsets
$(h_i,v_i)$, all at most $R$. This counts ordered lists of distinct
edges. For disjoint endpoints the contribution is
$$
 \frac{(n)_{\underline{2\ell}}}{n^{2\ell}}
 \int G_n(z,w)
      \prod_{i=1}^{\ell} f(z_i)f(z_i+w_i/n)\, dz\,dw ,
 \tag{8}
$$
where $w_{i1}>0$, $w_{i2}\in\mathbb R$, and $G_n$ is the conditional
probability of all prescribed ranks given these $2\ell$ endpoints.
Indeed the assignments of labels are ordered, the first coordinate
chooses the left endpoint, and we changed variables from the right
endpoint to $w_i=n(z_i^{\rm right}-z_i)$. Use $G_n=0$ for invalid
endpoints.

For fixed $w$ and almost every list of interior centers $z_i$,
all centers have distinct first and distinct second coordinates.
Eventually no other specified endpoint intervenes within any one
pair, and all intervals in the same coordinate are disjoint.
The $2\ell$ strips between endpoints have masses exactly
$|w_{ij}|/n$ by uniform marginals. Strips in different coordinates
have intersection mass $o(1/n)$. Thus the probability that any of
the $n-2\ell$ remaining points lies in more than one strip tends
to zero. After removing intersections the strip counts are
multinomial with probabilities $|w_{ij}|/n+o(1/n)$; the elementary
multinomial formula gives independent Poisson limits. Consequently
$G_n$ tends to
$$
 \prod_{i=1}^{\ell}
   \frac{e^{-w_{i1}}w_{i1}^{h_i-1}}{(h_i-1)!}
   \frac{e^{-|w_{i2}|}|w_{i2}|^{v_i-1}}{(v_i-1)!}.
 \tag{9}
$$
These assertions also hold if disjoint supports and the specified
support sizes are required: away from the intersections every
interior point of the supports belongs to exactly one strip.

For each fixed $w$, the product density in (8) converges in
$L^1(dz)$ to $\prod_i f(z_i)^2$, by the translation observation
and telescoping. Since $0\le G_n\le1$ we may first make this
replacement and then take the limit under the $z$ integral.
For domination in $w$, put $T=\max_{i,j}|w_{ij}|$. For valid
endpoints, at most $R$ of the remaining points may enter the
widest strip. The probability is bounded, for $n\ge4\ell$, by
$$
 \Pr(\operatorname{Bin}(n-2\ell,T/n)\le R)
 \le e^R(1-(1-e^{-1})T/n)^{n-2\ell}
 \le e^{R-cT},\quad c=(1-e^{-1})/2.
$$
The middle bound is Markov's inequality applied to the negative
exponential of the count. After the $z$ integral this gives the
integrable bound $I^\ell e^{R-cT}$. In (9), integration over each
positive first displacement gives one and over each signed second
displacement gives two by the gamma integral. Thus (8) tends to
$(2I)^\ell$. For $\ell=1$, integrating
$I\min(1,e^{j-cT})$ for $j=\max(h,v)$ gives (7) by splitting
at $T=j/c$.

**Shared endpoints.** Fix any incidence graph with $u$ vertices,
$c_0$ components and an overlap. Then $u>2c_0$, since edges
are distinct. Conditional on the endpoints the same widest-strip
bound applies using $n-u$ remaining points and
$T=n\max_{\rm edges}\|z_i-z_j\|_\infty$. On $t-1\le T<t$ every
component lies in the square of radius $ut/n$ about a chosen root.
For any one additional vertex the probability, averaged over the
root, of lying within radius $b$ of it is at most $4b^2 I$, by
integrating the $L^2$ translation bound over the displacement.
Each further vertex has conditional probability at most $2b\eta(b)$.
With $b=ut/n$, the total endpoint probability for this restriction
is at most
$$
 (4b^2 I)^{c_0}(2b\eta(b))^{u-2c_0}.
$$
Multiply by at most $n^u$ label assignments and by $e^{R-c(t-1)}$.
For every fixed positive integer $t$ this tends to zero and it is
dominated by a constant times $t^u e^{-ct}$ since $\eta\le\sqrt I$.
Summing over $t$ and the finitely many incidence graphs proves that
all these contributions vanish.

The mixed factorial moments have exactly the independent Poisson
limits. This implies joint convergence: tightness follows from
first moments, higher moments allow passage of each moment along
subsequences, and the Poisson vector is moment-determinate by
its exponential moments. The support assertion follows from the
one- and two-edge estimates, subtracting the versions with good
supports required. This proves the local lemma. $\square$

## 4. From local pairs to the finite-energy law

Each pattern has a unique lexicographically first increasing list
of positions. Given the host, the probability that the sampled
mask is this representative is $L_{n,k}$ in the fixed-size model
or $W_n(p)$ in the independent-bit model. On the event in the
nonlocal lemma, any earlier realization requires an earlier single
replacement: consider its first changed position. The converse
is automatic. Thus replacing the conditional probability by the
probability of avoiding earlier single replacements gives an
$o(1)$ error in $L^1$ over the host. For independent bits
condition on the mask size; it is at least $pn/2$ with probability
tending to one.

For any specified pair, an earlier single replacement is available
exactly when the mask selects its right endpoint and no other
support point. For a support of size $b$, the probability equals
$p(1-p)^{b-1}$ under independent bits and equals
$$
 \frac{k}{n}\frac{(n-k)_{\underline{b-1}}}{(n-1)_{\underline{b-1}}}
$$
under fixed size, with impossible choices assigned zero. Since
$b\ge1+\max(h,v)$, each probability is at most
$(1-p/2)^{\max(h,v)}$ for large $n$. By (7) discarding pairs
with $\max(h,v)>R$ costs at most
$$
 C I\sum_{j>R}(2j-1)(1+j)^2(1-p/2)^j
$$
in expectation, uniformly for large $n$. Allowing either endpoint
at most doubles this bound.

At fixed $R$, the disjoint supports in the local lemma make the
conditional probability of avoiding all retained earlier moves
equal, for independent bits, to
$$
 \prod_{1\le h,v\le R}
 \big(1-x_{h+v}\big)^{N_{h,v}},\qquad x_d=p(1-p)^{d-1},
 \tag{10}
$$
on an event of probability tending to one. For fixed-size masks
the error in this formula tends to zero in probability. Indeed
the number of sites involved is tight. On any fixed number $u$
of sites, the probability of a specified bit string with $b$ ones
is $(k)_{\underline b}(n-k)_{\underline{u-b}}/(n)_{\underline u}$,
which tends to $p^b(1-p)^{u-b}$.

Now take the Poisson limits in (10), then send $R\to\infty$
using the tail estimate. Grouping by $h+v=d$ gives (1).
The same argument works simultaneously for any finite list.
Since $x_d\le1/4$ and $\sum_{d\ge2}2(d-1)I x_d=2I(1-p)/p$,
the absolute logarithms have finite expected sum. The product is
therefore positive almost surely. Joint moments converge by
boundedness and (3) follows from the Poisson generating function.

A pair is active if the mask selects just one endpoint and
nothing else on its support. The same argument, now thinning the
Poisson counts independently with probabilities $2x_d$, gives a
Poisson limit of mean $4I(1-p)/p$ for the number of active pairs.
In the iterated limit all active pairs have disjoint supports
with probability tending to one. They can be toggled independently
as each toggle leaves every other support unchanged. Distinct
subsets of toggles give distinct masks. By the nonlocal lemma
every realization is obtained that way, outside another event
of vanishing probability. This proves (2).

## 5. The infinite-energy case

Divide the square into $n\times n$ cells of equal side and
write $p_{ij}$ for their masses. Boundaries are null by the
marginals. Put $u_{ij}=np_{ij}$ and
$$
 Q_n=\sum_{i,j}u_{ij}^2 .
$$
The matrix $u$ is doubly stochastic, so $1\le Q_n\le n$.
If $I=\infty$, then $Q_n\to\infty$. Indeed, the cell-average
density equal to $n^2p_{ij}$ on cell $(i,j)$ has squared $L^2$
norm $Q_n$, and its integrals against continuous functions
converge to those against $\mu$ by uniform continuity. A bounded
subsequence of these norms would give a weakly convergent subsequence
in $L^2$ by weak compactness of bounded sets in Hilbert space.
The weak limit would represent $\mu$ on continuous tests, hence
would give it an $L^2$ density, a contradiction.

Call a cell isolated if it contains exactly two sample points
and no other point shares its row or column. Let $C_n$ count
these cells. The two points of each are consecutive in both
orders, giving a support of size two. Different isolated cells
give disjoint supports. We show
$$
 \mathbb E C_n\asymp Q_n,\qquad
 \operatorname{Var}(C_n)=O(Q_n+Q_n^2/n)
 \tag{11}
$$
with absolute constants for $n\ge8$. For cell $a=(i,j)$ let
$q_a=2/n-p_{ij}$ be its row-or-column mass. Its probability of
isolation is
$$
 P_a=\binom n2 p_{ij}^2(1-q_a)^{n-2}\asymp u_{ij}^2.
$$
Two different cells sharing a row or a column cannot both
qualify. For cells $a=(i,j), b=(r,s)$ with distinct rows and
columns the joint probability is
$$
 \frac{(n)_{\underline4}}4 p_{ij}^2p_{rs}^2
 (1-q_a-q_b+p_{is}+p_{rj})^{n-4}.
$$
For positive $P_a P_b$, divide by $P_a P_b$. The factorial ratio
is at most one. Write $D=(1-q_a)(1-q_b)\ge(1-2/n)^2$. The ratio
is at most
$$
 D^{-2}\left(1+\frac{p_{is}+p_{rj}}D\right)^{n-4}
 \le 1+C\big(n^{-1}+u_{is}+u_{rj}\big),
$$
since $D^{-2}=1+O(1/n)$ and $e^x-1\le Cx$ on the bounded
range $0\le x\le 2/D$. Zero probabilities contribute nothing.
To sum the cross terms, let $R_i=\sum_j u_{ij}^2$ and
$S_s=\sum_r u_{rs}^2$, both at most one. Then
$$
 \sum_{i,j,r,s} u_{ij}^2 u_{rs}^2 u_{is}
   =\sum_{i,s} R_i S_s u_{is}
   \le \sum_i R_i=Q_n.
$$
The other cross term is identical after exchanging cells. This
proves (11), including the individual variances.

By Chebyshev's inequality, $C_n\ge c Q_n$ outside a set of
probability $O(1/Q_n+1/n)$ for an absolute $c>0$. Given the host
points, count the isolated cells for which the mask selects only
the right endpoint. The conditional expected count is $C_n p(1-p)$
for independent bits or $C_n k(n-k)/(n(n-1))$ for fixed size.
Its conditional variance is $O_p(C_n+C_n^2/n)$: the covariance
for two cells is zero under independent bits, and in the fixed-size
case the joint probability is
$(k)_{\underline2}(n-k)_{\underline2}/(n)_{\underline4}$,
differing from the square of the one-cell probability by $O(1/n)$.
Here and below the subscript $p$ on a bound means dependence on
the fixed parameter. For large $n$ a second application of
Chebyshev therefore gives at least $c_p Q_n$ such cells except
with probability $O_p(1/Q_n+1/n)$. Each is an earlier single
replacement; every subset of them can be toggled independently.
It follows that
$$
 \Pr\big(M<2^{c_p Q_n}\big)=O_p(1/Q_n+1/n),\qquad
 \mathbb E L_{n,k},\ \mathbb E W_n(p)=O_p(1/Q_n+1/n),
 \tag{12}
$$
using the lexicographic representative interpretation for each
normalized count in its corresponding model. Thus when $I=\infty$
the theorem follows by Markov's inequality and boundedness.

For example, if some set of positive mass meets at most
$O(n^\sigma)$ cells for a fixed $1\le\sigma<2$, Cauchy–Schwarz
gives $Q_n\gg n^{2-\sigma}$. The mean normalized counts are then
$O_p(n^{\sigma-2})$; no optimality of this estimate is asserted.

## 6. Scope, antecedents and reproducibility

* The model and permuton terminology are standard; see
  [Borga, Féray and Winkler, *Permutons*](https://arxiv.org/abs/2611.12104)
  and [Borga and Lin, *High-dimensional permutons*](https://arxiv.org/abs/2412.19730).
  [Kanagawa, Mochizuki and Tanaka](https://www.ism.ac.jp/editsec/aism/44/9.html)
  give $L^2$ point-process context for minimum interpoint distances.
  Euclidean closeness alone is not the rank-offset or multiplicity
  statement needed here.
* [Bevan, Homberger and Tenner](https://arxiv.org/abs/1608.06931)
  study fixed-deletion prolificity through Manhattan distance;
  [Blackburn, Homberger and Winkler](https://arxiv.org/abs/1706.01557)
  study short distances in uniform permutations. For the classical
  distinct-pattern question see [Fokuoh's thesis](https://dc.etsu.edu/etd/3461/)
  and [Borrás-Serrano et al., v1 §4](https://arxiv.org/pdf/2601.13194v1#page=20).
  The latter was [withdrawn](https://arxiv.org/abs/2601.13194);
  its bounds are not assumed.
* The uniform special case is the
  [companion theorem](https://github.com/blakestone-x/math/blob/e8d8dad777eb1eac69571bc30386680cc2876619/Random-Permutation-Patterns/mean-variance-and-limit-law-1619/theorem.md), which has the stronger
  $O(1/n)$ mean error there. The present proof uses its path,
  lexicographic and toggle ideas. Section 2 replaces independence
  of coordinate orders, Section 3 obtains the joint rank-offset
  law under $L^2$ sampling, and Section 5 handles every remaining
  permuton. No rate for general finite-energy convergence and
  no convergence of unbounded multiplicity moments are asserted
  here.
* Literature check, 2026-12-12: searched by the authors of the
  uniform problem and combinations of permutons, copulas,
  distinct subpermutations, classical patterns, sampling entropy,
  short rank pairs and minimum distances. No prior proof of this
  dichotomy was located in that search. This is not a priority
  claim.

For finite diagnostics of the counting identities, run
`python3 -I -B verify.py` with assertions enabled and compare
[the expected output](replay.txt). The checks cover two-copy code
injectivity for small path systems, exact grid moments and an
unequal diagonal two-block model. The theorem is analytic and does
not extrapolate from numerical evidence.
