# Sampling two-block rows with distinct incident directions

**28 December 2026 · Proposed proof for independent review**

[Plane guide](README.md) · [Private rows](private-rows.md) · [Tangents](tangent-rank.md) · [Coordinate recovery](coordinate-seeds.md) · [Checks](check_incident_directions.py) · [Output](incident-directions-results.txt)

## 1. Statement

As in [Private rows](private-rows.md) (PR), consider a finite real matrix with $N\ge1$ column blocks, at most $k$ columns per block and at most two incident blocks per row. Incidence means a nonzero restriction of that row to that block. Give rows labels from a set of size $n$, with at most $b$ incidents per block per label. A row is private if it is outside the span of the rows with labels other than its own.

Suppose $k=2$ or $3$. Assume **at each block, entries of different labels have different projective directions**. That is, for two rows of different labels incident to this block, their two local vectors are not proportional. There is no requirement on proportionality within a label. Nor do we require any agreement between the local vectors of a row at its two blocks. One-block rows are allowed.

**Claim.** With $L_N=\log(2N)$, the number of private rows is
$$
                              O(b N L_N^{k-1}).                            \tag{1}
$$
The claim applies to every subfamily with privacy recomputed there. In particular, for $1\le t\le n$ labels sampled uniformly without replacement, let $U_t$ count all rows outside the span of the sampled rows. For fixed $A>0$,
$$
 \mathbb E U_t\ll\frac{b n N L_N^{k-1}}{t+1},\qquad
 \Pr\left(U_t>C_A\frac{b n N}{t}(L_N^{k-1}+\log(2n))\right)\le n^{-A}.     \tag{2}
$$
Indeed the forward and reverse exposure proof of PR §5 uses just the private count in each subfamily and the trivial bound $bN$ per label. Apply that proof with $L_N^{k-1}$ in place of $L_N^k$.

For planar comparison rows with blocks of size three the local vectors at the two targets are
$$
                   \pm(-2x_1,-2x_2,1)
$$
for pin $x$ as label. Distinct pins give distinct projective points, also when comparisons at different labels have different target partners. Thus (1) applies even after deleting arbitrary comparisons, or retaining just the rows internal to a set of targets. In particular it gives the $O(N\log^2(2N))$ bound used for $b=4$ in the sampling argument of [Coordinate recovery](coordinate-seeds.md).

The improvement over PR comes from differentiating with multiplicity, as in [Tangents §2](tangent-rank.md). The needed directions are binary for two columns. For three columns they form a set in the projective plane, where they could concentrate on a low-degree curve. We group points on such curves and use Bézout's theorem.

## 2. Grouping directions with limited deletions

Use a positive multiple $D$ of 16 and set
$$
                         m=D/16,\qquad R=4D .
$$
At a block, after separating repeated labels below, the local vectors are nonzero with distinct projective directions. Our goal at every incident block is a partition into $2R$ groups with the following property.

**Evaluation property.** For any $m$ distinct group indices, every homogeneous polynomial of degree at most $D$ vanishing at all entries of those groups vanishes at every current entry of the block. Here the polynomial has one fixed degree, possibly zero.

When a set of $a$ entries is divided evenly into $2R$ groups, each $m$ indices include at least
$$
                  m\lfloor a/(2R)\rfloor\ \ge\ a/128-D/16                \tag{3}
$$
entries. All partitions are local to a block.

Discard nonprivate rows and separate the private ones into at most $2b$ lists with no repeated incidence of a given label at a given block, as in PR §3. Within a label, greedy assignment of list numbers avoids at most $2(b-1)$ conflicts, taking $b$ a positive integer without loss of generality. A zero row is never private. In each list all rows remain private and the distinct-direction assumption now holds on all entries at each block. Pad local vectors by zeros through dimension $k$ if needed. Work in one such list. Deleting an entry means deleting its entire row, including at the other incident block if present.

For $k=2$ delete all current entries of any block with fewer than $512D$ remaining. This costs at most $512D$ per block over the whole process. At termination each incident block has the evaluation property by dividing evenly, since by (3) every $m$ groups then contain more than $D$ distinct projective directions.

### Three columns

For $k=3$ view the projective points in $\mathbb P^2(\mathbb C)$. We use the following consequence of plane Bézout. A nonzero homogeneous polynomial of degree at most $D$ vanishing on more than $De$ distinct points of an irreducible complex plane curve of degree $e$ must contain that curve as a factor. Indeed otherwise the total intersection multiplicity is at most $De$. This applies also to singular curves, and a nonzero constant has no zeros.

Fix constants $C=512$ and $C'=512 C$. At a current block extract disjoint sets of points successively as follows. While possible choose an irreducible curve of degree $e\le D$ containing at least $CDe$ of the points still available and extract **all** remaining points on that curve into one set. A curve already used cannot recur. These extractions merely partition entries at this block and do not yet delete rows.

Divide each extracted set evenly among the same $2R$ group indices. By (3) every $m$ groups contain more than $De$ of its points. Thus a nonzero polynomial vanishing on such a selection must contain every extracted curve. There are three possibilities.

* If the extracted degrees sum to more than $D$, we have the evaluation property whatever we do with the residual points.
* If the residual set has at least $C'D^2$ points, divide it evenly among the group indices as well. A nonzero polynomial of degree at most $D$ can vanish on at most $CD^2$ residual points. Indeed factor it over $\mathbb C$ and use the stopping condition for each distinct irreducible factor, whose degrees sum to at most $D$. By (3) every $m$ groups contain more than $CD^2$ residual points. This again gives the property.
* Otherwise the extracted degrees sum to at most $D$ and the residual set has fewer than $C'D^2$ entries. Delete that residual set and **fix the extracted sets** at this block permanently. Subsequently, whenever an extracted set of degree $e$ falls below $CDe$ entries through deletions elsewhere, delete what remains of that set. Divide the surviving sets evenly afresh at termination. Every vanishing polynomial on $m$ groups contains each surviving curve, hence vanishes at all surviving entries.

For precision, at an unfixed block the first two outcomes do not charge any deletions. Its partition may be recomputed from scratch after deletions elsewhere. In the third outcome the total future charge to this block is at most $CD\sum e\le CD^2$ in addition to its one residual deletion. This process can be carried out by fixing an unfixed block in the third case whenever available and removing any deficient sets at fixed blocks until none remain. Each actual change either fixes a block or deletes rows. When no changes remain, every incident block admits the stated partition. Total deletions in the list are $O(ND^2)$.


## 3. Projecting the label directions

Suppose some rows remain. Write each remaining row $f$ as a difference of vectors from its two blocks, calling the corresponding local vectors $u_{yf}$ at incident blocks $y$, so the second is taken with a minus sign in that difference. For a one-block row use zero for the absent second vector. Signs do not affect §2. Put
$$
                  B(t)=(1,t,\ldots,t^{R-1})\in\mathbb R^R .
$$

Choose one real parameter $t_x$ per label. We claim we can arrange the following implication at **all** incident blocks $y$ and all degrees $0\le j\le D$. Let $G(u)$ be a symmetric $m$-linear form on $\mathbb R^R$ with coefficients homogeneous of degree $j$ in $u\in\mathbb R^k$. Write $x(f)$ for the label of $f$. Then
$$
 \begin{aligned}
    G(u_{yf})\big(B(t_{x(f)}),\,\cdot\,,\ldots,\,\cdot\,\big)&=0
                           &&\text{for each incident }f\\
    \Longrightarrow\qquad G(u_{yf})&=0
                           &&\text{for each incident }f .                 \tag{4}
 \end{aligned}
$$

At a single block, assign a distinct parameter value to each of its $2R$ groups and use it on all the group's labels. This is possible because the labels here are distinct. Contract $G(u)$ against any $m$ different vectors among these $2R$ Vandermonde vectors. By symmetry, the hypothesis in (4) implies that this scalar polynomial vanishes at the entries of the corresponding $m$ groups. Hence it vanishes at all entries by §2. Contractions using distinct indices span all contractions. Indeed expand each argument in turn using only indices not already used in the given term. At least $2R-(m-1)\ge R$ remain and any $R$ of the vectors span. This proves (4) at this block.

The conclusion concerns only evaluation tables on the given entries. At each block and degree, the hypothesis in (4) is a linear map from the space of such tables to tuples of $(m-1)$-linear forms. It is injective for the indicated local assignment. Its matrix in fixed bases therefore has a full-column minor which is a nonzero polynomial in the label parameters. The finite product of these minors is nonzero, giving a common assignment for (4), even when the same labels occur at many blocks. The polynomial tuple to be tested may depend on the assignment.

As in PR §4, for each label $x$ choose a linear functional $\ell_x$ on the ambient space of the rows annihilating all remaining rows of other labels and nonzero at every remaining row of its own label. This is possible because each row is private and finitely many proper subspaces cannot cover the annihilator of the other rows. Use just the present labels and define
$$
                      T(w)=\sum_x B(t_x)\ell_x(w).
$$
Write $T_y$ for its restriction to block $y$, extending by zero on padded coordinates. For each row of label $x$ the two endpoint images under $T$ thus differ by a nonzero multiple of $B(t_x)$. The images are $T_y u_{yf}$ at incident blocks, with zero also used for an absent endpoint.

## 4. An affine polynomial with multiple zeros

Use the polynomial construction of PR §2. A space of dimension at least $2^D$ of homogeneous polynomials $F$ of degree $D$ on $\mathbb R^R$ satisfies
$$
            F(w+\lambda B(t))\text{ is affine in }\lambda
                         \text{ for all }w,t.                             \tag{5}
$$
In detail, prescribe the symmetric $D$-linear form $Q$ by
$$
        Q(B(t_1),\ldots,B(t_D))
                 =\prod_{i<j}(t_i-t_j)^2\,H(t_1,\ldots,t_D),
$$
with $H$ symmetric of individual degree at most $D$. The product has individual degree at most $3D-2<R$, so the coefficients specify the symmetric tensor entries. There are $\binom{2D}{D}\ge2^D$ independent choices from the monomial symmetric basis, and the product retains independence. Repeated arguments $B(t),B(t)$ force vanishing, also when the remaining arguments are arbitrary by spanning. Thus $F(w)=Q(w,\ldots,w)$ satisfies (5), and polarization preserves the dimension. Partial derivatives of all orders inherit (5) by differentiating in $w$.

Choose $D$ to be a sufficiently large constant times $\log(2N)$ rounded up to a multiple of 16. There exists a nonzero homogeneous $F$ of degree at most $D$ satisfying (5) and vanishing to multiplicity at least $m$ at **all endpoint images**, including zero for an absent endpoint. At degree $D$ we may even require all derivatives of order less than $m$ to vanish on all $T_y(\mathbb R^k)$. The number of conditions by restriction to $k$ variables is at most
$$
 \begin{aligned}
      N\binom{D+k-1}{k-1}\sum_{i=0}^{m-1}\binom{R+i-1}{i}
           &\le N\binom{D+k-1}{k-1}\binom{R+m}{m}\\
           &\le N\binom{D+k-1}{k-1}(65\exp(1))^{D/16}<2^D .
 \end{aligned}
$$
The last inequality holds by the choice of $D$ since $65\exp(1)<2^{16}$.

Choose such an $F$ of least degree $d$ using only the finite endpoint conditions for minimality. We have $m\le d\le D$. Each partial derivative $F_\alpha$ of order $m-1$ vanishes at the two images of each row and is affine along their line by (5). Since these images are distinct, it vanishes on the whole line. In particular
$$
                  B(t_{x(f)})\cdot\nabla F_\alpha(T_y u_{yf})=0
$$
for every incident entry. These equations for all $\alpha$ are exactly the hypothesis of (4) for $G(u)=\mathrm d^m F(T_y u)$, of coefficient degree $j=d-m$. Thus every derivative of order $m$ vanishes at all images of incident entries. The case $d=m$ is impossible because the $m$th differential would be a nonzero constant. For $d>m$ these derivatives vanish at zero too. Consequently each first partial derivative of $F$ has multiplicity at least $m$ at all required images and satisfies (5). Some first partial derivative is nonzero, contradicting minimality.

Hence no row remained. The deletion bounds in §2 over at most $2b$ lists prove (1), and (2) follows as stated.

## 5. Checks and limitations

Run [the finite checks](check_incident_directions.py) and compare with [their output](incident-directions-results.txt). They exercise restrictions to curves, the grouped contraction test, and the effect of removing rows. They do not certify the asymptotic estimates.

The proof uses distinct projective points for the grouping step. Many labels on the same incident direction can violate its counting argument. For arbitrary local vectors the general estimate remains PR (1). Is the exponent two necessary in (1) for three columns and distinct directions? A logarithmic bound in that case would give a logarithmic sample for coordinate recovery at fixed density by the same argument.
