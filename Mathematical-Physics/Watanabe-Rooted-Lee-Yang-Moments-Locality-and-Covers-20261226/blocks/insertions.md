# Spin insertions on a face and the pinned comparison on cacti

Use the references and notation of the [main paper](../manuscript.md).
In particular [W] is [Watanabe](https://arxiv.org/abs/2612.02542v1).
We prove a result on partition functions with spin insertions and
apply it to remove the bound of two contacts in the
[gluing theorem](gluing.md) under a planarity condition.

## 1. A signed modification of the spin sum

Let $X$ be a finite connected plane loopless multigraph with positive
couplings. Fix an even subset $B$ of vertices, possibly empty and
allowed to include interior vertices. With $w$ the usual zero-field
spin weight put
$$
 Z^B(h)=\sum_\sigma w(\sigma)\sigma_B e^{\sum_j h_j\sigma_j},
 \qquad \sigma_B=\prod_{j\in B}\sigma_j.
$$
The value at zero is strictly positive, by the high-temperature
expansion using paths pairing $B$. Write $\langle\cdot\rangle_B$
for normalized expectation using these possibly signed weights
at zero. The cumulants $\kappa_B$ are defined by log derivatives
near zero.

**Insertion theorem.** Given any list of $2s\ge2$ spins on a
common face, repetitions allowed,
$$
 (-1)^{s-1}\kappa_B(\sigma_{j_1},\ldots,\sigma_{j_{2s}})
 \ \ge\
 (-1)^{s-1}\kappa_{\varnothing}(\sigma_{j_1},\ldots,\sigma_{j_{2s}})
 \ \ge 0.
$$
Consequently for any nonnegative nonzero direction supported on that
face, the first positive zero of $Z^B(it\lambda)$ is at most the
ordinary first positive zero.

**Proof.** Order the marks cyclically along the face. For an even
sublist $I$ the boundary Pfaffian identity is
$$
 \left\langle\prod_{a\in I}\sigma_{j_a}\right\rangle_B
 =\sum_{\mathcal P}(-1)^{\operatorname{cr}(\mathcal P)}
          \prod_{\{a,b\}\in\mathcal P}
                  \langle\sigma_{j_a}\sigma_{j_b}\rangle_B ,
$$
where the sum is over pairings drawn as chords and the exponent
counts crossing pairs of chords. For $B=\varnothing$ this is the
classical planar Ising identity, see Aizenman, Duminil-Copin, Tassion
and Warzel [Theorem 1.1](https://arxiv.org/abs/1801.04960v2).
For repeats put identical marks consecutively. Two adjacent identical
marks can be paired and removed, since their correlation is one
and every pairing separating them cancels against the pairing
exchanging their partners. This also covers any sublist.

To obtain the formula for general $B$, remove the constant
$\exp(\sum_e J_e)$ from the weight and use the edge variables
$p_e=e^{-2J_e}$. Clearing denominators makes the ordinary identity
polynomial in those variables. It holds on the positive open cube
and hence identically. Choose an edge set with odd-degree vertices
exactly $B$ by taking symmetric differences of pairing paths.
Replace $p_e$ by $-p_e$ on this set. The extra product of the
endpoint spins on these edges is $\sigma_B$. This proves the identity
for the signed weights with nonzero normalizer as above.

For a pairing $\mathcal P$ let $K(\mathcal P)$ be the graph on its
$s$ chords with an edge for each crossing. In the cumulant the
coefficient of its product, retaining the pairing labels, is
$$
 D(K)=\sum_{\substack{L\subseteq E(K)\\(V(K),L)\text{ connected}}}
                    (-2)^{|L|}.
$$
Indeed the sign in the moment is
$\prod_{e\in E(K)}(1-2)$. Expanding and partitioning the selected
edges into connected components gives exactly the moment-cumulant
partition formula, with each component carrying the paired labels
of its chords. Odd moments vanish by spin reversal.

For every loopless graph $K$ on $s\ge1$ vertices,
$(-1)^{s-1}D(K)\ge0$. Parallel pairs of edges can be erased since
the total weight of their nonempty choices is $-2-2+4=0$ and
each nonempty choice has the same effect on connectivity. For a
remaining simple edge, deleting or contracting it gives
$D(K)=D(K-e)-2D(K/e)$. The contraction produces no loops, and
after the sign adjustment this is addition with a factor two.
Induction ends with the edgeless graph, of value one on one vertex
and zero otherwise. This proves that the signed cumulant is a
polynomial with nonnegative coefficients in the paired moments.

By the second Griffiths inequality in the original positive system,
$$
 \langle\sigma_i\sigma_j\rangle_B
 =\frac{\langle\sigma_i\sigma_j\sigma_B\rangle_{\varnothing}}
        {\langle\sigma_B\rangle_{\varnothing}}
 \ge \langle\sigma_i\sigma_j\rangle_{\varnothing}\ge0 .
$$
Equivalently the numerator minus the unnormalized product in this
inequality is nonnegative by writing the covariance as the expectation
of half the product of the two replica differences. In the common
and difference spin variables of (2), both differences expand with
nonnegative coefficients and each monomial in the positive interaction
expansion sums to a nonnegative value by parity. Thus the same
ordering holds for the signed cumulants.

Finally the coefficients of $-\log(Z^B(it\lambda)/Z^B(0))$ dominate
the ordinary ones term by term, so its convergence radius is at most
the ordinary one. All zeros are real in $t$, since inserting $B$
amounts to shifting the site angles there by $\pi/2$ up to a
constant, and any nonreal $t$ gives real parts of one sign with
some nonzero, as in [W, Lemma 2.2]. Spin reversal gives evenness.
The radius of the logarithm at zero is the distance to the closest
zero, which proves the assertion. $\square$

This proof also shows that the same cumulant and first-zero
conclusions hold whenever the marks subject to nonzero fields lie
on a common face of a planar drawing. In particular on an outerplanar
graph all vertices can be marked.

## 2. A many-contact gluing theorem

Retain the hypotheses of the [gluing theorem](gluing.md) except
for the bound on the number of attachment vertices. In its place
suppose that the graph $\widehat X$ formed by adjoining a vertex
$o$ to the untwisted host $X$, with edges of strengths $r_j$ to
each $j$ in the support of the incoming field, is outerplanar.
Assume $\beta(T)<\pi/2$. Then the same branch comparison holds
with any number of distinct attachment vertices.

Only the corner step requires proof. At the final time write
$y=T\mathbf1+\sum_j\alpha_j(T)e_j$ for the host angles and
$\beta=\arg Z_X(r+iy)$ for the base phase. Here the notation for
the host partition sum uses its full complex field. To show that
the corner for $A\subseteq J$ has phase at least $2\beta$, it
suffices to show
$$
 \beta_A=\arg Z_X^A(r+iy)\ge\beta.
$$
Use the definition of the inserted sum also for odd $A$.
It is nonzero by Lee–Yang with the angular shifts above and
positive at zero angle by the positive-field expansion. Its
continuous argument is well-defined on the whole real angle
space, starting from zero. It is increasing along the ray $sy$,
$0\le s\le1$, by the one-site phase derivative in the gluing proof.
These observations also apply to $A=\varnothing$.

Place angle $a=\pi/2-\beta>0$ at $o$, and $y$ on $X$.
In $\widehat X$ the first zero on this ray is at $s=1$,
since the ordinary sum is
$$
 2\operatorname{Re}\big(e^{isa}Z_X(r+isy)\big)
$$
and the argument in parentheses increases from zero to $\pi/2$.
For the corner $A$ take $B=A$ if $|A|$ is even and
$B=A\cup\{o\}$ otherwise. Pinning $o$ and using spin reversal
gives the inserted sum
$$
 2\operatorname{Re}\big(e^{isa}Z_X^A(r+isy)\big).
$$
The insertion theorem on $\widehat X$ puts its first positive zero
at $s\le1$. The argument in parentheses must therefore have reached
$\pi/2$ by $s=1$, as needed. This works even for a corner where
the imaginary part of the inserted expectation is negative. The
strict singleton corners from the earlier gluing proof still give
strictness for a connected lift of $C$.

## 3. Gluing around every vertex

Let $H\to G$ be a connected double cover of a finite connected
loopless multigraph with all couplings positive. In the usual block
decomposition include bridges as individual blocks, and allow
two-edge cycles of parallel edges. The following conditions suffice.

- Every block is outerplanar.
- Every block carrying a negative cycle is a simple cycle, with
  a pair of parallel edges allowed as a cycle.

Then [W, Conjecture 12.1] holds at every lift $x$ of every vertex
$i$, with equality precisely when the cover is trivial over $G-i$.
In particular this covers **all connected double covers of cactus
bases**. A cactus here is a connected graph in which each edge
lies on at most one simple cycle.

To see this, fix $i$ and $T=t_G$. Pin $i$ in the base and its
whole fiber in the cover as in the [branch criterion](../components.md).
Each component $C$ of $G-i$ meets one incident block of $i$.
Take as its host $X$ that block with $i$ removed. This is connected,
including the one-vertex case for a bridge. The cover is trivial
over it, since the entire block was untwisted or a cycle was cut
open. The incoming fields come just from $i$ and restoring it gives
an outerplanar graph, with parallel edges to the same endpoint
merged if needed. Each component outside the host attaches at one
vertex of $X$ by the block decomposition.

Reach smaller branches by repeating this construction down the
block tree. Each detached component has first zero strictly after
$T$ by strict vertex deletion. For any branch its base phase is
less than $\pi/2$ at $T$. At the top this follows from
$T+\sum_C\beta_C(T)=\pi/2$. At lower levels the component with
its parent vertex restored is a subgraph of $G$ with first zero
at least $T$, so pinning that vertex bounds the branch phase by
$\pi/2-T$. Positivity of all those phases follows from
[W, Lemma 2.27]. Thus the many-contact result applies inductively
from the leaves upward. At the top the pinned phase of the pair
is at least $\pi$, strictly larger if any component lifts
nontrivially. The single-lift phase has its first crossing of $\pi$
at the same time as the pair by [W, Proposition 12.3(i)] and
strict monotonicity. This proves the assertion. $\square$
