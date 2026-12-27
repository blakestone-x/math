# From repeated triangles to popular differences

27 December 2026 · Research draft for independent review

Let $P$ be a set of $n$ distinct planar points, $L=\log(2n)$ and $D_x(P)$ the number of positive distances from $x$ to $P$. For injective **ordered** triples use the labeled record
$$
                 (|x-y|,|y-z|,|z-x|).
$$
Count collinear triples too. Write $T(P)$ for the number of records and $E_3(P)$ for the number of ordered pairs of triples with equal records. If one counts unordered congruence types, passing to labeled records changes the count by at most a factor six.

**Prior work.** [Mansfield and Passant, Theorem 1.6](https://arxiv.org/pdf/2206.09740) give an additive-energy or circle conclusion from linearly many linearly rich direct motions. Together with additive Balog–Szemerédi–Gowers this already gives the corresponding fixed-density structure. We include a polynomial argument to keep track of the actual motions acting on a prescribed family of edges in §3. No priority claim is made for the fixed-density inverse.

**Geometric conclusion.** The arguments through §3 use published theorems only. In particular $E_3(P)\gg n^4$ forces a positive fraction of $P$ to lie on one circle or have bounded additive doubling. The same follows from $T(P)=O(n^2)$ by Cauchy–Schwarz. There is also a polynomial estimate for a prescribed exceptional set of directed edges. This is needed when the multiplicative loss in the hypothesis grows.

**Consequences with additional inputs.**

* Assuming the repository's [bounded-doubling pin argument](../pinned-604-additive-sets/bounded-doubling.md), $E_3(P)\gg n^4$ gives $\sum_x D_x(P)\gg n^2/\sqrt L$, hence the strong pin bound on this class. It also gives the sharp graph lower bound below for trees. For general graphs this last application uses the additional rooted bridgeless result.
* For some **absolute** $c>0$, suppose
  $$
                              T(P)\ll n^2 L^c.                       \tag{1}
  $$
  Conditional on the [short-list and all-tree arguments](../hinge-transfer/star/all-trees.md) and their inputs, for every fixed connected simple graph $G$ on $v$ vertices with $k$ bridges the number of labeled edge-length lists from injective drawings satisfies
  $$
                       |\mathcal D_G(P)|\gg_G n^{v-1}/L^{k/2}.       \tag{2}
  $$
  The constant can depend on the constant in (1). When $k\ge1$ a matching upper bound forces a positive fraction of bounded doubling under the same dependencies. For pins (1) gives $\gg_\epsilon n^2/L^{1/2+\epsilon}$ in the aggregate, for every fixed $\epsilon>0$.

The latter conclusions use substantial arguments from [Price v1](https://hexagonmath.org/2612.03581v1), [Zou v1](https://www.proofforum.org/abs/PF:2026.000053) and other repository drafts. These are conditional deductions. The exact $1/2$ pin exponent under (1) with $c>0$ is **not** proved here. The triangle hypotheses need not hold for arbitrary planar sets.

## 1. A group lemma

Identify the plane with $\mathbb C$. An isometry is direct if its linear part is $z\mapsto uz$, $|u|=1$, and reversing if its linear part is $z\mapsto u\bar z$. Write $k_g=|\{x\in P:gx\in P\}|$. We use
$$
                   \#\{g:k_g\ge t\}\ll n^3/t^2,\qquad 2\le t\le n.    \tag{3}
$$
For direct motions this is [Guth–Katz, Proposition 2.5](https://arxiv.org/pdf/1011.4105). For reversing motions compose with a fixed reflection on the target and use the union of $P$ and its reflection.

Let $K\ge2$. In the estimates below $K^{O(1)}$ denotes an absolute polynomial bound, enlarged finitely many times. Suppose there are at least $n/K$ isometries with $k_g\ge n/K$. For $n\ge K^{C_0}$, with an absolute sufficiently large $C_0$, there is a subfamily of at least $n/K^{O(1)}$ of **these** motions which either have a common linear part or are of the form
$$
                             g=h g_0
$$
for a fixed isometry $g_0$ and rotations $h$ about one common center. Here and below $C_0$ may be increased to absorb the absolute exponents in subsequent statements.

Take a subfamily $M$ of one orientation and size comparable to $n/K$. Over all pairs $g,h\in M$ the sum of the sizes of their common match domains is at least $|M|^2 n/K^2$, by Cauchy–Schwarz on the source point. Thus at least $|M|^2/(2K^2)$ ordered pairs have common domain of size at least $n/(2K^2)$. For each such pair $gh^{-1}$ matches at least that many points of $P$. By (3) there are $O(nK^4)$ possible products.

To work entirely in the group of direct motions, put $A=M j$ for a common $j$ chosen to make $A$ direct. The products just obtained are unchanged. Apply [Tao, Theorem 5.4(ii)–(iv)](https://arxiv.org/pdf/math/0601431) to $A,A^{-1}$ with counting measure and the discrete topology. The fraction of pairs and the product bound just checked meet its hypotheses with parameter $K^{O(1)}$. Using the conclusion for $A$ gives a translate $bH_0=(bH_0 b^{-1})b$. Thus there is a right coset $H b$ containing $\gg |M|/K^{O(1)}$ elements of $A$. Here $H$ is a symmetric approximate group containing the identity, of size at most $nK^{O(1)}$, and
$$
                          |H^i|\le K^{O_i(1)}|H|
$$
for each fixed $i$. Undo $j$ on the right to recover a corresponding subfamily of $M$.

We include the classification needed for this approximate group. Let $R$ be the set of linear multipliers in $H$. If $H$ is commuting, either all its elements are translations or some nontrivial rotation belongs to $H$, in which case every element fixes its unique center. The claim follows in this case.

Otherwise the commutator of two noncommuting elements gives a nonzero translation in $H^4$, since the linear multipliers commute. Write $V$ for the translation vectors in $H^4$. For each $r\in R$ select one lift $h_r\in H$. Every fiber in $H$ has size at most $|V|$ by taking quotients, hence $|H|\le |R||V|$. The translations in $H^{10}$, multiplied on the right by $h_r$ over all $r$, give disjoint subsets of $H^{11}$. Therefore the set $W$ of their vectors satisfies
$$
                         |W|\le |H^{11}|/|R|\le K^{O(1)}|V|.
$$
We have $rV+V\subseteq W$ for every $r\in R$, by conjugation and multiplication. This also implies $|R|\le |W|$ by the nonzero vector in $V$.

Apply the [complex Szemerédi–Trotter theorem of Tóth](https://arxiv.org/abs/math/0305283) to the points $V\times W$ in $\mathbb C^2$ and the distinct lines $y=rx+v$ for $r\in R,v\in V$. With $a=|R|,b=|V|$ we have
$$
              ab^2\ll K^{O(1)}(a^{2/3}b^2+b^2)+ab .
$$
For $b$ larger than an absolute constant absorb the last term and get $a\le K^{O(1)}$. For bounded $b$ this follows from $a\le |W|$. A single multiplier therefore occurs on a $K^{-O(1)}$ fraction of the selected motions, as claimed.

## 2. Large triangle energy

Two ordered triples with the same record are related by an isometry, even when collinear. More precisely each pair of triples has one isometry if noncollinear and two if collinear. Thus
$$
                  E_3(P)\le\sum_{g:k_g\ge3}(k_g)_3\le 2E_3(P),
                  \qquad (k)_3=k(k-1)(k-2).
$$
By (3) the part with $k_g\le t$ is $O(n^3t)$, summing dyadic ranges geometrically. Hence $E_3(P)\ge n^4/K$ gives $\gg n/K$ motions each with $k_g\gg n/K$, since one motion costs at most $n^3$. Apply §1 with a constant multiple of $K$.

In either case there is a point $x\in P$ sent into $P$ by at least $n/K^{O(1)}$ selected motions, by summing matches. In the rotation case one may first omit the single possible source sent by $g_0$ to the center. The images of the chosen point are then distinct and on a circle. In the common linear part case the images are also distinct. Their set $B$ satisfies $|B-B|\le nK^{O(1)}$, because the quotients of the selected motions are translations in $H^2$ with the image differences as vectors. By the Plünnecke–Ruzsa inequality applied with summand $-B$, $|B+B|\le K^{O(1)}|B|$.

For fixed $K$ this proves the positive-fraction claim. On a circle a pin on the circle sees at least $(|B|-1)/2$ radii by circle intersection. A spanning tree drawn successively on the circle then gives $\gg_G |B|^{v-1}$ records even with injectivity. In the additive case the pin and graph claims with their stated dependencies now follow from [bounded doubling](../pinned-604-additive-sets/bounded-doubling.md) and [graph assembly §4](../pinned-604-additive-sets/extensions.md). Cauchy–Schwarz gives $T(P)E_3(P)\ge (n)_3^2$.

## 3. A test on any family of directed edges

Assume $T(P)\le K n^2$, and let $U$ be any family of at least $n^2/K$ directed nonzero edges. There is an absolute exponent $C$ such that for $n\ge K^C$ at least one of the following holds.

1. A circle contains at least $n/K^C$ points of $P$.
2. There is a vector $d\ne0$ occurring as $y-x$ on at least $n/K^C$ edges $xy\in U$.

Indeed consider just the ordered triples with first edge in $U$. There are $|U|(n-2)$ such triples. Their energy is at least $|U|^2(n-2)^2/T(P)\gg n^4/K^3$. Write $u_g$ for the number of edges in $U$ sent by $g$ to edges in $U$. The total contribution at $g$ is precisely $u_g(k_g-2)$ when $k_g\ge3$. The only overcount in the sum over motions is the factor two on collinear triples explained above.

As in §2, the part with $k_g< c_0 n/K^3$ costs less than half the energy for small absolute $c_0>0$. There are $O(nK^6)$ remaining motions by (3). Discarding those with $u_g< c_1 n^2/K^9$ costs at most $O(c_1n^4/K^3)$, negligible for sufficiently small absolute $c_1$. Thus $\gg n/K^3$ motions remain, each with these two lower bounds. Apply §1 with a constant multiple of $K^3$.

The common-center case gives a circle just as in §2. Otherwise there are at least $n/K^{O(1)}$ motions with identical linear part. Sum $u_g$ over these and pigeonhole a **single** source edge $xy\in U$ carried into $U$ by at least $n/K^{O(1)}$ of them. Its images are distinct and have the same vector, namely the common linear part applied to $y-x$. This proves the test.

Consequently, unless a circle as above occurs, all but at most $n^2/K$ ordered pairs of distinct points have vector multiplicity at least $n/K^C$ in $P$. Apply the test to the family on which that multiplicity is smaller.

## 4. Passing from triangles to a short list or many pins

Take $c>0$ so small that $2cC<1/16$ and $2c<1/16$. Under (1) every subset $Q$ of fixed positive relative size, say $m=|Q|$, has $T(Q)\le K m^2$ with $K=(\log(2m))^{2c}$ for all sufficiently large $m$. Fix $M=\log(2m)$. Suppose all points of $Q$ see at most $m/M^{1/4}$ radii into $Q$. The circle alternative in §3 is impossible by the elementary bound on its pins. For each vector of multiplicity at least $m/K^C$, its length occurs at at least $m/K^C$ distinct pins. Since the number of pin-radius incidences is at most $m^2/M^{1/4}$, the popular vectors collectively have at most
$$
                              m K^C/M^{1/4}
$$
different lengths. This counts lengths only once, however many vectors have that length. These lengths cover all but at most $m^2/K$ directed pairs. We have the short-list hypothesis with a fixed logarithmic power, for example $c$.

For the aggregate pin conclusion apply this dichotomy as follows. If at least half of $P$ see $n/(3 L^{1/4})$ or more radii, their total already suffices. Otherwise take the low half for $Q$. Its internal cap meets the preceding test. Apply [two scales](../hinge-transfer/star/two-scales.md) and [coarse pins](../hinge-transfer/star/coarse-pins.md) on the resulting positive fraction, taking the scale exponent there sufficiently small for the desired $\epsilon$. This gives the stated near-sharp aggregate bound on $P$.

The preceding short-list argument also works with a cap $m/M^{1/5}$ since $2cC<1/16$. For the graph claim with $k\ge1$ argue along a sequence with $|\mathcal D_G(P)|\ll n^{v-1}/L^{k/2}$. If a fixed positive fraction has the $1/5$ cap along a subsequence, [all trees](../hinge-transfer/star/all-trees.md) proves the lower and inverse claims there. If no such subsequence exists, on every fixed positive fraction all but a vanishing fraction see more than $m/M^{1/4}$ internal radii. In fact, a positive fraction of exceptions would give the cap on that smaller subset with exponent $1/5$, since the exponent difference absorbs any fixed density loss.

In this second case place the components after deleting bridges using the dense rooted property in [all trees §1](../hinge-transfer/star/all-trees.md). Start with the common pool of good roots of size at least $0.9n$, requiring all other attachments of a component to be in any prescribed pool of size at least $n/4$. At each of $k$ successive stages discard pins with too few radii into the current pool. Only $o(n)$ are discarded per stage. Start the root component on the innermost pool and extend out one pool per bridge, using $\gg n/L^{1/4}$ lengths for each new bridge, with a bounded loss for previously used positions. The component of order $w$ at a prescribed root contributes $\gg_G n^{w-1}$ local records with its other attachments in the required pool. As in that proof, choose one placement per local record. Different choices at the first differing step give distinct labeled records. The product is $\gg_G n^{v-1}/L^{k/4}$, contradicting the upper bound. This proves (2) and the matching-upper-bound inverse by the usual subsequence argument. The $k=0$ statement is the separate bridgeless result, without an inverse claim.

The test concerns the entire triangle **support** in (1). Large triangle energy alone need not persist on arbitrary edge families. Also the argument for growing $K$ does not use a uniform version of a bounded-doubling pin constant.

[Finite checks](check_triangle_inverse.py) · [Output](triangle-inverse-results.txt)
