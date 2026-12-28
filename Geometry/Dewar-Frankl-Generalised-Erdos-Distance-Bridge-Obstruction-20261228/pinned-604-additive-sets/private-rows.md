# Sampling labels in linear systems with two blocks per row

**28 December 2026 · Proposed proof for independent review**

[Plane guide](README.md) · [Coordinate recovery](coordinate-seeds.md) · [Random pins](random-pins.md) · [Tangents](tangent-rank.md) · [Checks](check_private_rows.py) · [Output](private-rows-results.txt)

## 1. Statement

Partition the columns of a finite real matrix into $N\ge1$ blocks of size at most $k$, where $k\ge1$ is fixed. Give the rows labels from a set of size $n$. Suppose

* each row is supported on at most two blocks,
* for each label and block, at most $b$ rows of that label are nonzero on that block.

Allow repetitions, zero rows, different coefficients at the two blocks, and missing labels. A row is **private** if it lies outside the linear span of all rows with labels **other than its own**. Write $L_N=\log(2N)$.

**Claim.** The total number of private rows is at most
$$
                              C_k b N L_N^k.                              \tag{1}
$$
The estimate applies to every subfamily, with privacy computed anew there. For a uniform subset of $t$ labels, $1\le t\le n$, let $U_t$ be the number of rows outside the span of all rows of the chosen labels. We have
$$
           \mathbb E U_t\le \frac{C_k b n N L_N^k}{t+1},\qquad
   \Pr\left(U_t>C_{k,A}\frac{b n N}{t}(L_N^k+\log(2n))\right)\le n^{-A}     \tag{2}
$$
for any fixed $A>0$.

For example, for $N=n$, $k=3$, $b=4$ this gives all but $\eta n^2$ rows from $O_A(\eta^{-1}\log^3(2n))$ labels with high probability, taking all if necessary. These parameters suffice for the lifted distance comparisons in [Random pins](random-pins.md). See [Coordinate recovery](coordinate-seeds.md) for the implications for [Erdős 604](https://www.erdosproblems.com/604).

Our approach is motivated by the derivative test in [Tangents §2](tangent-rank.md). The issue for two-block rows is that a line between the two projected endpoints may have just two known zeros. We build many polynomials **affine on the whole line** for every direction we will use. Label directions vary along a single polynomial curve. At each block a packing of bases makes the corresponding directional derivatives suffice to recover the whole gradient. This is an exact span argument.

## 2. A space of polynomials affine in many directions

Let $D=\lceil C'_k\log_2(2N)\rceil$, $R=4D$, and put
$$
            b(t)=(1,t,\ldots,t^{R-1})\in\mathbb R^R,\qquad
            q=\binom{D+k-1}{k-1}.
$$
We take $C'_k$ large enough that $2^D>Nq$, possible since $q=O_k(D^{k-1})$.

There is a space of dimension at least $2^D$ of homogeneous polynomials $F$ of degree $D$ on $\mathbb R^R$ such that
$$
          \lambda\longmapsto F(w+\lambda b(t))
                    \text{ is affine for every }w\text{ and }t .          \tag{3}
$$
To see this, identify symmetric $D$-linear forms $G$ on $\mathbb R^R$ with symmetric polynomials of individual degree at most $R-1$ by the bijection
$$
             G\longmapsto G(b(t_1),\ldots,b(t_D)).
$$
The coefficients give exactly the tensor entries. Specify the right side to be

$$
               \prod_{i<j}(t_i-t_j)^2\ H(t_1,\ldots,t_D)
$$
where $H$ is any symmetric polynomial of individual degree at most $D$. This has individual degree at most $3D-2$. The dimension available is $\binom{2D}D\ge2^D$ by the monomial symmetric basis indexed by multisets of $D$ exponents in $[0,D]$. Multiplication by the squared Vandermonde is injective.

The form $G$ vanishes whenever two arguments equal the same $b(t)$, with all other arguments arbitrary since the $b(t)$ span. Therefore $F(w)=G(w,\ldots,w)$ has (3), by expanding in $\lambda$. This last map preserves dimension by polarization over the reals. Every first partial derivative of a polynomial with (3) also has (3), by differentiating in $w$.

## 3. Many bases at each block

We include the elementary case of matroid base packing that we use. For a list of vectors spanning a space of dimension $a$, suppose that every subspace of codimension $j$ in this span misses at least $Rj$ list entries. Then the list contains $R$ disjoint bases, where disjointness is on indices.

Indeed take $R$ disjoint independent sets $I_i$ covering as many indices as possible. Allow exchanges replacing a member of one set by a free index while preserving independence. Let $E$ be the set of indices that can be free after some sequence of exchanges, including initially free ones. In any reachable state each free vector lies in the span of every current $I_i$ by maximality. All nonzero terms in its unique expansion there use indices in $E$, since exchanging it with any of them frees that index. Thus every exchange preserves the span of the portion of each $I_i$ in $E$. It follows that each $I_i\cap E$ spans all vectors in $E$. If this span has dimension $a'$, the number of indices outside $E$ is $\sum_i(|I_i|-a')$, since all of them are covered. At least $R(a-a')$ indices are outside $E$ by the hypothesis. Hence every $|I_i|=a$.

### Pruning the rows

Discard nonprivate rows. Separate the remaining rows into at most $2b$ lists in each of which each block occurs at most once per label. Indeed greedily assign list numbers within each label, avoiding at most $2(b-1)$ conflicts. We assume $b$ a positive integer since the other cases are immediate or reduce by rounding down. It suffices to bound the size of a single list. Each row in it is still private.

Represent each row $e$ as a difference of two vectors supported in its respective blocks. In the one-block case the other vector is zero. At an incident block $y$ denote the corresponding nonzero local vector, with this sign convention, by $u_{ye}\in\mathbb R^k$ padding with zeros if needed. Use the vector
$$
               \nu_D(u_{ye})=(u_{ye}^{\beta})_{|\beta|=D}\in\mathbb R^q .
$$
At each block use the span of these vectors for current rows. While a subspace of this span of codimension $j\ge1$ misses fewer than $Rj$ current entries, delete the corresponding missed rows everywhere. The rank at this block decreases by at least $j$ and none can increase. Hence the total number deleted is at most $RNq$. When the process stops, at each incident block there are $R$ disjoint bases of the remaining evaluation span. In particular these bases at a block use distinct labels throughout.

For each $0\le d\le D$ the same bases, evaluated with $\nu_d$ instead, each span all evaluations at degree $d$ at that block. Indeed a homogeneous polynomial of degree $d$ vanishing at the basis entries can be multiplied by the $(D-d)$th power of a linear form nonzero on the finite set of local vectors, then tested at degree $D$. Here $\nu_0$ denotes the constant one.

## 4. Projecting the labels

Suppose some rows remain. Choose real parameters $t_x$ for their labels. We first specify the generic property needed. For every incident block $y$ and every $0\le d\le D$, let $G$ be any vector of $R$ homogeneous polynomials of degree $d$ on $\mathbb R^k$. We want, writing $x(e)$ for the label of a row,
$$
   b(t_{x(e)})\cdot G(u_{ye})=0\quad\text{for all incident }e
           \quad\Longrightarrow\quad
   G(u_{ye})=0\quad\text{for all incident }e .                            \tag{4}
$$
This is injectivity on the space of **evaluation tables** of these tuples. At one block, assign a different common parameter to each of its $R$ disjoint bases, which is possible by the distinct labels. The dot product for each of these $R$ parameter values vanishes on the corresponding basis, hence on all entries by §3. The $R$ Vandermonde vectors span, proving (4) there. Thus for each block and degree some full-column minor on the relevant evaluation space is a nonzero polynomial in the label parameters. The product is nonzero, so one assignment works everywhere. This argument allows the vector polynomials in (4) to depend on the parameters.

For each label $x$ choose a linear functional $\ell_x$ on row space, extended to the ambient space of the rows, which kills all remaining rows of other labels and is nonzero on every remaining row of its own label. This follows by privacy, since the finitely many nonvanishing conditions exclude proper subspaces of the annihilator. Put
$$
                   T(w)=\sum_x b(t_x)\ell_x(w),
$$
and let $T_y$ denote restriction to block $y$. Thus the two endpoint images of every remaining row differ by a **nonzero** multiple of $b(t_{x(e)})$. The endpoint images are $T_y u_{ye}$ and $T_z u_{ze}$ for a two-block row, using zero as the second image for a one-block row.

Choose a nonzero homogeneous polynomial $F$ on $\mathbb R^R$ of least degree satisfying (3) and vanishing at all the endpoint images. Such a polynomial exists of degree at most $D$. Indeed at that degree one may even require vanishing identically on every $T_y(\mathbb R^k)$, at the cost of at most $Nq<2^D$ linear conditions in the space of §2. For minimality use only the finite endpoint conditions. The degree is positive since a row remains.

On the line through the two endpoints of each row, $F$ is affine with two distinct zeros. Thus
$$
               b(t_{x(e)})\cdot\nabla F(T_y u_{ye})=0
$$
at every nonzero local vector, whether or not its image is zero. Apply (4) to $G(u)=\nabla F(T_y u)$. All first partial derivatives vanish at all these images. If there is a zero endpoint contributed by an absent block, the derivatives vanish there too for degree at least two. Degree one is impossible since a constant gradient vanishing at a single image would give $F=0$. Now some first partial derivative is nonzero and has (3), contradicting minimality.

Therefore no row remains. The original private count was at most $2bRNq=O_k(b N L_N^k)$, as claimed.

### An equivalent use with subspaces

For subspaces $U_y$ of dimension at most $k$ in a common real vector space, suppose each query $(y,z,x)$ has a nonzero vector in
$$
                           (U_y+U_z)\cap W_x
$$
where the $W_x$ have direct sum. Assume again at most $b$ occurrences per endpoint per label $x$. Then the number of queries is $O_k(bN L_N^k)$. Lift each vector by its given decomposition to the external direct sum of the $U_y$. Its row is private, as can be seen by mapping back and using independence of the $W_x$. This gives an exact intersection version of the question in [Matching subspaces](block-matching.md). It does not give that note's estimate for the sum of squared projections.

## 5. Sampling uniformly

Order the labels by a uniform permutation. Let $X_j$ count rows of label number $j$ outside the span of the first $j-1$ labels, divided by $bN$. Then $0\le X_j\le1$. In backwards exposure, condition on the ordered suffix **after** position $j$, thus fixing the unordered prefix through $j$. Within this prefix, the rows counted at position $j$ are exactly the private rows of that label. By (1),
$$
            \mathbb E_{\rm back} X_j\le C_k L_N^k/j .
$$
In forward exposure, conditional on the prefix through $j-1$, we have
$$
             \mathbb E_{\rm forw} X_j=\frac{U_{j-1}}{bN(n-j+1)} .
$$
Indeed all uncovered rows have unsampled labels. Comparing the expectations at $j=t+1$ gives the first part of (2) when $t<n$. For $t=n$ coverage is complete.

Take positions $\lfloor t/2\rfloor<j\le t$ and let $S$ be the sum of their $X_j$. By $e^x\le1+(e-1)x$ for $0\le x\le1$, backwards conditioning successively gives $\mathbb E e^S\le\exp(O_k(L_N^k))$. Hence except with probability at most $(2n)^{-A-1}$,
$$
                    S\le C'_{k,A}(L_N^k+\log(2n)) .
$$
Fix $0<\eta<1$. In forward exposure replace each of these $X_j$ by one whenever $U_{j-1}\le\eta bNn$. Denote the modified sum by $S'$. The conditional means of the modified increments are at least $\eta$. Using $e^{-x}\le1-(1-e^{-1})x$ on the same interval gives $\mathbb E e^{-S'}\le e^{-(1-e^{-1})\eta t/2}$. Thus $\Pr(S'\le\eta t/8)\le e^{-\eta t/8}$.

On $U_t>\eta bNn$, no modification occurs by monotonicity. Take $\eta=C_{k,A}(L_N^k+\log(2n))/t$ with $C_{k,A}$ sufficiently large so that the displayed upper bound on $S$ is at most $\eta t/8$ and $e^{-\eta t/8}\le(2n)^{-A-1}$. This proves (2) by the two exceptional probability bounds. When the chosen $\eta$ is at least one the claim is immediate.

## 6. Checks and limits

Run [the exact checks](check_private_rows.py) and compare with [the output](private-rows-results.txt). They exercise the polynomial construction, the evaluation test including deficient local ranks, and privacy versus sampled span on finite systems. They do not certify the asymptotic estimates.

At $k=1$ the logarithmic order in (1) is attained. Put one scalar column at each vertex of an $s$-dimensional cube, and use a difference row per edge, labeled by the varying coordinate. The coordinate function for this label witnesses privacy, and there are $Ns/2$ rows with $N=2^s$ and $b=1$. For larger blocks, can one reduce the exponent $k$? The proof spends $O_k(L_N^{k-1})$ on evaluations at each block, even where the actual list might allow a less expensive interpolation. Another open issue is how to turn short coordinate descriptions into the sharp pinned-distance bound without a prior structural assumption on the sites.
