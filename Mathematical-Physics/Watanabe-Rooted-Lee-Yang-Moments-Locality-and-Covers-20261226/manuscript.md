# Rooted Lee–Yang moments in graph covers

*Research manuscript, 26 December 2026. Proposed proofs for review.*

## Setting and questions

For a finite loopless multigraph $X$ let

$$
 Z_X(\mathbf h)=\sum_{\sigma\in\{\pm1\}^{V(X)}}
 \exp\left(\sum_{uv\in E(X)}J_{uv}\sigma_u\sigma_v+
                 \sum_i h_i\sigma_i\right),
 \qquad m_{X,i}=\partial_{h_i}\log Z_X.
$$

Parallel edges are counted separately and all couplings are nonnegative.
In a uniform real field $h>0$ put $w=\operatorname{sech}^2h$,

$$
 P_X(w)=\frac{Z_X(h\mathbf1)}{(2\cosh h)^{|V(X)|}e^{\sum_e J_e}},
 \qquad g_{X,i}(w)=\frac{m_{X,i}(h\mathbf1)}{\tanh h}
            =\sum_{k\ge0}q_k(X,i)w^k .
$$

We set $g_{X,i}=0$ for absent vertices. Spin reversal gives a polynomial
$P_X$ and a rational $g_{X,i}$ regular at 0, both with constant term 1
for present vertices. Indeed after extracting the $\cosh$ factors the
partition function and magnetization numerator are respectively even and
odd polynomials in $\tanh h$. The all-plus state gives the constants.
Summing the logarithmic derivatives gives

$$
 -\log P_X(w)=\sum_{k\ge1}\frac{w^k}{2k}\sum_{i\in V(X)}q_k(X,i).
 \tag{1}
$$

These are Watanabe's quantities [W, §12.3, (12.6)–(12.10)].
In particular $q_k$ is the $k$-th moment of $\cos^2 t$ in the rooted
probability measure on the zeros $e^{2it}$ in the activity plane.
We order formal power series coefficientwise and use $\succeq$ for that order.

### Which conjectures are at issue?

Let $G$ be connected with strictly positive couplings and $\pi:H\to G$
a finite graph cover carrying the pulled-back couplings. Write $t_X$
for the first positive zero of $Z_X(it\mathbf1)$. Watanabe [W,
Conjecture 1] asks for $t_H\le t_G$, with equality only for a disjoint
union of copies of $G$. In §12 he proposes the following tentative
strengthenings.

- **12.11.** For every $x$ above $i$ and every integer $k\ge0$,
  $q_k(H,x)\ge q_k(G,i)$.
- **12.5.** For any even set of $2r\ge4$ distinct base vertices,
  fix one vertex $i$ and one lift $x$ above it. Sum the signed
  joint spin cumulant $(-1)^{r-1}\kappa$ at zero field over all
  choices of one lift of each remaining vertex, keeping $x$ fixed.
  This sum is at least the signed cumulant of the base set.
- **12.1.** For $H$ connected with at least two sheets, pin any
  one spin at $x$ to $+1$. At $t_G$ the continuous argument from
  zero of the pinned partition sum in field $it\mathbf1$ is at
  least $\pi$.

We give results on all three questions under a cycle hypothesis,
identify the first two strict orders of 12.11 for arbitrary covers,
and compare every rank and order for the rings in [Theorem 7](rings.md). We begin with a comparison on a fixed graph.

### Changing one coupling

**Theorem 1.** Increasing any coupling strictly from $J_e$ to $J'_e$,
keeping the others fixed, never decreases any $q_k(X,i)$.
The increase is strict exactly when

$$
 k\ \ge\ 1+d(i,e),
$$

where $d(i,e)$ is the shortest distance to either endpoint using positive
edges other than $e$, with $\infty$ for an unreachable edge.
In particular each $q_k$ is nonnegative and depends only on edges
within this distance bound. Equation (1) gives the corresponding
unrooted spectral moment inequalities for every $k$.

### Proof

We adapt the two-copy argument of Camia, Jiang and Newman [CJN,
Lemma 1, (8)–(15) and Claim 3] to expansion at infinite field.
At arbitrary real fields write $C_{ia}=\partial_{h_a}m_{X,i}$.
There are constants $c_{ia}(U)\ge0$, independent of the fields, with

$$
 C_{ia}=\sum_{U\supseteq\{i,a\}}c_{ia}(U)
             \left(\frac{Z_{X-U}}{Z_X}\right)^2 . \tag{2}
$$

Here and below the fields restrict to induced subgraphs.
The constant is positive precisely when $X[U]$ is connected by
positive edges, allowing the singleton for $i=a$.
For completeness take two independent copies $\sigma,\tau$,
put $p=(\sigma+\tau)/2$ and $s=(\sigma-\tau)/2$. Then
$C_{ia}=2\mathbb E[s_i s_a]$. Expand the factors
$\exp(2J_{uv}s_us_v)$ in powers. In a nonzero term the component
of positive powers containing $i$ also contains $a$ by parity.
For $i=a$ include the isolated vertex if necessary. Its vertex set
$U$ has $p=0$ and $s=\pm1$ throughout. Summation over its signs
gives $2^{|U|}$ if the odd degrees are exactly
$\{i\}\mathbin{\triangle}\{a\}$ and zero otherwise.
All edges leaving $U$ have $s$-power zero and $p$-interaction zero.
Restoring the exponential series outside gives $Z_{X-U}^2$.
Thus $c_{ia}(U)$ equals $2^{|U|+1}$ times the sum of
$\prod_e(2J_e)^{n_e}/n_e!$ over these connected spanning powers on $U$.
A doubled spanning tree plus one path from $i$ to $a$ proves the strictness.
All expansions converge absolutely.

For $e=ab$, commuting derivatives gives

$$
 \partial_{J_e}m_{X,i}
   = C_{ia}m_{X,b}+C_{ib}m_{X,a}
      +\tfrac12(\partial_{h_b} C_{ia}+\partial_{h_a} C_{ib}).
$$

The half derivatives in (2) cancel the full-graph magnetizations.
Specializing to the uniform field and dividing by $\tanh h$ yields

$$
 \partial_{J_e}g_{X,i}
 =\sum_{U\supseteq\{i,a\}}
  c_{ia}(U)\,4^{-|U|} e^{-2\sum_{f:\ f\cap U\ne\emptyset} J_f}
  w^{|U|}\left(\frac{P_{X-U}}{P_X}\right)^2
  g_{X-U,b}
  + (a\leftrightarrow b).                                      \tag{3}
$$

All derivatives precede the uniform specialization. The positive
power of $w$ permits induction simultaneously over all finite graphs.
The degree zero assertion is immediate. Suppose monotonicity and
nonnegativity hold through degree $k-1$. Deleting the edges touching
$U$ isolates those vertices, each with $g=1$. Hence (1) implies
$\log(P_{X-U}/P_X)\succeq0$ through degree $k-1$. Exponentiating
preserves this property. Equation (3) gives nonnegative degree $k$
in every coupling derivative. Integrating from zero couplings proves
nonnegativity too. The coefficients depend analytically on the
couplings since $P_X(0)=1$.

A nonzero summand of (3) requires $b\notin U$ and a positive path
in $U$ from $i$ to $a$, or the swapped condition. Its order is at
least $1+d(i,e)$. For finite distance a shortest path attains this
bound and its vertices give a positive constant in (2). At any
interior value of the increased coupling, the coefficient of $w$
in $\log(P_{X-U}/P_X)$ is strictly positive by (1) and
$q_1(X,v)=(1-e^{-2\sum_{f\ni v}J_f})/2$ [W, (12.8)], since
$e$ touches $U$. Exponentiation gives a strictly positive coefficient
at every higher degree in the squared quotient. As $g_{X-U,b}(0)=1$,
integration proves the strictness statement. $\square$

## Application to double covers

A finite graph cover is locally bijective on incident edges.
All lifted edges carry the coupling of their image. In the rest of
this note $G$ is connected with all $J_e>0$. For a connected cover
$H\to G$ of degree two, mark each edge by $\epsilon_e=\pm1$ according
as its lifts preserve or exchange a chosen labeling of the fibers.
The product around a cycle is independent of this labeling. Call a
cycle negative if that product is $-1$. This includes cycles of length
two with parallel edges. A connected double cover has a negative
cycle [W, Lemma 4.1].

**Theorem 2.** For every double cover, including disconnected ones,

$$
  P_G(w)^2/P_H(w)-1\succeq0. \tag{4}
$$

Consequently the analogous quotient $P_G^m/P_H-1$ is coefficientwise
nonnegative for towers of double covers of total degree $m$.
This proves the corresponding cases of (LT$'$) in [W, §12.3].

**Proof.** Use [W, Theorem 4.2, (4.1)–(4.2)] in the form

$$
 Z_G(\mathbf h)^2=
 \sum_{\mathcal A}\left(\prod_{U\in\mathcal A}D(U)\right)
 Z_{H-\pi^{-1}(\cup\mathcal A)}(\pi^*\mathbf h).                   \tag{5}
$$

The sum is over families of disjoint nonempty vertex sets,
including the empty family. The constants are nonnegative and are
positive exactly for connected induced sets containing a negative
cycle [W, Lemma 4.3]. Divide by $Z_H$ in a common field. Each term
other than 1 is a nonnegative constant times $w^{|\cup\mathcal A|}$
times the quotient of the deleted and full $P$ polynomials of $H$.
This last quotient has nonnegative coefficients by Theorem 1 and
(1). The tower statement follows by multiplication, raising earlier
quotients to the appropriate powers. $\square$

## Three stronger conclusions when negative cycles intersect

Suppose $H$ is a connected double cover and no two negative cycles
in $G$ are vertex-disjoint. The same class occurs in Newton's
zero-count result [N]. It includes every double cover trivial off one
vertex. It also includes the sign assignment with every edge negative
on $K_5$, where deleting any one vertex leaves a negative triangle.
A complete graph of arbitrary size with all negative cycles through a
fixed vertex gives unbounded cycle rank.

**Theorem 3.** Under this hypothesis the following statements hold.

**1.** For each $x$ over $i$, $q_k(H,x)\ge q_k(G,i)$ [W, Conjecture 12.11].
   The inequality is strict exactly for
   $k\ge \min_C (|V(C)|+d(i,C))$, the minimum over negative cycles.

**2.** Let $S_j=\sum_{y\in\pi^{-1}(j)}\sigma_y$. For every $r\ge1$,
   every list $i,j_2,\ldots,j_{2r}$ in $G$, allowing repetitions,
   and every $x$ over $i$, the zero-field joint cumulants satisfy

$$
 (-1)^{r-1}\kappa_H(\sigma_x,S_{j_2},\ldots,S_{j_{2r}})
 >
 (-1)^{r-1}\kappa_G(\sigma_i,\sigma_{j_2},\ldots,\sigma_{j_{2r}}).
$$

   This includes [W, Conjecture 12.5 and Remark 12.7].

**3.** Write $t_G$ for the first positive zero of $Z_G(it\mathbf1)$.
   The continuous argument $\psi_{H,x}(t)$ of the sum restricted to
   $\sigma_x=+1$ in this same field on $H$, starting at zero, satisfies
   $\psi_{H,x}(t_G)\ge\pi$ [W, Conjecture 12.1]. Equality holds
   precisely when the cover is trivial over $G-i$. Here triviality
   means two separate copies over each connected component.

**Proof.** Each nonempty contributing family of (5) is a singleton.
Moreover, if $D(U)>0$, deleting $U$ leaves no negative cycle.
The remaining cover is trivial. Thus

$$
 Z_H(\pi^*\mathbf h)=Z_G(\mathbf h)^2-\sum_{U}D(U) Z_{G-U}(\mathbf h)^2.
 \tag{6}
$$

For the first claim, write $R_U=D(U)(Z_{G-U}/Z_G)^2$ in a common
real field. Differentiate (6) in $h_i$ before specialization and use
the involution exchanging the sheets to obtain

$$
 g_{H,x}-g_{G,i}
    =\frac{\sum_U R_U(g_{G,i}-g_{G-U,i})}{1-\sum_U R_U}.          \tag{7}
$$

By (1) and Theorem 1, each nonzero $R_U$ is a positive constant
times $w^{|U|}$ times a series with positive coefficients in every
degree. Strictness follows from the degree-one logarithmic
coefficient as in (3). The denominator has reciprocal with
nonnegative coefficients and constant 1. The first nonzero degree
of the parenthesized difference is zero for $i\in U$. For $i\notin U$
it is $d(i,U)$ by Theorem 1, removing all incident edges and
removing a last edge of a shortest path into $U$ first. Consequently
strictness starts at $\min_{D(U)>0}(|U|+d(i,U))$. Each such $U$
contains a negative cycle $C$, and $d(i,C)\le d(i,U)+|U|-|V(C)|$
by connectedness. The choice $U=V(C)$ proves equality of the minima.

For the second claim put $F_X(\mathbf y)=Z_X(i\mathbf y)$ and
$L_X=-\log(F_X(\mathbf y)/F_X(0))$ near the origin. All series
in this paragraph are multivariate. By [CJN, Theorem 1 and Remark 1],
$L_G-L_{G-U}\succeq0$, by turning off incident edges and then
removing the isolated vertices, whose contributions are
$-\log\cos y_j\succeq0$. Thus

$$
 B=\sum_U D(U)\frac{F_{G-U}(0)^2}{F_G(0)^2}
          \exp(2L_G-2L_{G-U})\succeq0,\qquad 0\le B(0)<1.
$$

The strict upper bound follows from (6) at zero field.
Since $D(V)>0$, $B$ has positive coefficient on every monomial
of positive even total degree. Indeed $L_G$ has strictly positive
quadratic coefficients by positivity of zero-field correlations
on a connected positive graph, also immediate from (2).
Every even monomial factors into quadratic monomials.
Now $L_H(\pi^*\mathbf y)-2L_G(\mathbf y)$ equals
$-\log(1-(B-B(0))/(1-B(0)))$, so the same strict positivity holds.
Derivatives at zero are the indicated signed cumulants with the full
fiber sum also at $i$. The involution gives twice the rooted version.

For the third claim, differentiate (6) in $y_i$ at
$\mathbf y=t_G\mathbf1$. The squared full-base derivative vanishes.
Every $F_{G-U}$ there is strictly positive by strict vertex deletion
[W, Lemma 2.23], applied once and followed by ordinary monotonicity.
Its derivative is zero for $i\in U$ and strictly negative for
$i\notin U$ by [W, Lemma 2.12] on the component of $i$.
Hence the pulled-back derivative of $F_H$ is nonnegative, and
strictly positive if any negative cycle avoids $i$. This derivative
equals $-4$ times the imaginary part of the sum pinned at $x$ by
spin flip and the sheet involution. The pinned sum never vanishes
and its continuous argument is strictly increasing [W, Lemma 2.27].
Thus strict positivity gives $\psi_{H,x}(t_G)>\pi$.
If no negative cycle avoids $i$, the cover is trivial over $G-i$,
and equality follows from [W, Proposition 12.3(ii)]. $\square$

### Scope

Watanabe already proved strict comparison of the first zero for all
connected double covers and their towers. The additional information
here concerns the rooted moment sequence, the cumulants, the pinned
phase, and the quotient in (4). The first two parts of Theorem 3
also compose along towers of connected double covers with positive
couplings satisfying the cycle hypothesis at every stage,
by applying the inequalities successively and expanding each
fiber sum by multilinearity. The sharp threshold in part 1 is stated
only for one double cover.

If two disjoint negative cycles occur, (6) can fail. Iterating (5)
to express the answer in base partition functions produces alternating
signs. The nonnegativity in (4) does not imply the same for the
logarithm. In fact [W, Example 13.4] gives a double cover with a
negative coefficient in $1-P_H/P_G^2$. A proof of the full rooted
comparison would have to handle cancellation or avoid this step.

The companion notes treat [the first discrepancy](onset.md) for every cover,
[two further pinned criteria](pinned.md), [comparisons on separate branches](components.md),
[the next coefficient](next.md), and [every rank and order for rings](rings.md).

### References

- [W] Yusuke Watanabe, [A Covering Conjecture for the First Lee–Yang
  Zero of the Ferromagnetic Ising Model](https://arxiv.org/abs/2612.02542v1),
  1 December 2026. Numbering above is for version 1.
- [CJN] Federico Camia, Jianping Jiang and Charles M. Newman,
  [Erratum to *Monotonicity of Ursell functions in the Ising
  model*](https://arxiv.org/abs/2611.09151v1), 6 November 2026.
  We use the replacement proof, particularly the duplicated-spin
  covariance and third derivative identities. The original
  [article](https://doi.org/10.1007/s00220-023-04693-x) appeared in 2023.
- [N] Tony Newton, [Exact Lee–Yang Zero Counts in Double
  Covers](https://doi.org/10.5281/zenodo.25167430), 2026.
  Its DataCite abstract reports the count $2j-1$ at the $j$-th base
  zero under the same cycle hypothesis. This note uses no count theorem.
