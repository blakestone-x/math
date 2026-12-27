# Extensions and the remaining planar problem

These are corollaries and variants of the [bounded-doubling proof candidate](bounded-doubling.md). The graph statements below identify where an additional geometric theorem enters.

## 1. Two dense subsets, with an arbitrary relative translation

Let $A$ have $n$ points and $|A+A|\le Ln$. For $X,Y\subset A$ of size at least $\delta n$ and any $w\in\mathbb C$ we obtain

$$
 \sum_{x\in X}D_x(Y+w)\gg_{L,\delta} n^2/\sqrt{\log(2n)} .
 \tag{7}
$$

In particular all but an arbitrarily small fixed fraction of pins in $A$ see this order into the prescribed target set. The constant depends on the exception fraction. Here are the details of the modification, including the issue of very short coordinates.

Take a putative failing sequence. In the proper progression given by Green–Ruzsa, fix the bounded coordinates separately for the two sets. On each growing side partition both into intervals of a common small length, for example by using 100 pieces differing in size by at most one. Keep a dense product slice for each set. Translating each product to the same centered coefficient box changes the relative displacement by one fixed complex vector $z_0$. With the old growing coordinates injective on $8B$, represent the two slices by a new coordinate equal to 0 and 1 respectively with generator $z_0$. If the relative translation is zero simply omit this coordinate. Both sets have size comparable to $N$ in the enlarged coefficient box. Include all its displacements in the comparison tests for specialization.

The extra side of radius 1 may destroy injectivity across slices. On $8B$ with that extra interval adjoined the map now has multiplicity at most 17 by fixing the last coordinate. This bound suffices in §1 for $|S_u-S_u|=O_r(|S_u|)$, because the number of ordered coefficient solutions is at most $17|S_u|$. In the fiber pigeonhole for the order action use one image per source. The extra coordinate is short in every band, is included in the short tuple of the allocation lemma and is omitted from the growing marks. The projections avoid zero on all **nonzero images**, which include every nonzero generator. Count only nonzero images, with at most a fixed multiplicity in the last step.

For the separation step use the maximum over the growing directions at each embedding. If the relative shift exceeds $4r$ times this maximum in magnitude, every cross difference there is comparable to the shift. Otherwise partition the first slice as in §3 and exclude a neighborhood of its center in the shifted second slice. The same one-coordinate count bounds the cost. This ensures nonzero cross images and bounded conjugates of all ratios.

For $p\le H_0$ the short terms can now give negative normalized valuations even in the first band. Impose the same fixed cap on positive valuations as in §5. Apply the unsifted allocation lemma **once more** in $K$ to just these primes, with bounded short height and bounded positive budget. Its bounded number of extra classes gives bounded valuation differences, which is exactly the denominator bound required at the end. None of the estimates depend on the shift. This proves (7).

## 2. A sparse class with no bound on additive doubling

Identify $\mathbb Z^2$ with the Gaussian integers. Fix $C,\alpha>0$. Suppose a fixed positive fraction of an $n$-point set lies on distinct horizontal integer rows. On row $j$ take $m_j\ge n^\alpha$ points with integer first coordinates lying in an interval of length at most $C m_j$. Suppose all these first coordinates together have span at most $n^C$. **Vertical spacings are unrestricted integers.** Then the sum of pinned counts is $\gg n^2/\sqrt{\log n}$. Similarities of this model are allowed.

Work on the selected points. For every rational prime $p\equiv1\bmod4$ up to $n^\theta$ select one Gaussian prime above it and forbid divisibility of the difference by its $a_p$-th power, where $a_p$ is the least positive integer with $p^{a_p}\ge H$ for a large fixed $H$. Fix any ordered pair of rows. On their horizontal difference the exclusion is a **single** residue modulo $p^{a_p}$, since the map from the rational integers to the split prime-power quotient is onto. Indeed its kernel is $p^{a_p}\mathbb Z$ and the quotient has that same size.

The one-band Bonferroni minorant in [the sieve note](sieve.md) has mean at least $0.9\Omega$ and nonconstant coefficients $O(\Omega/H)$ uniformly in the row pair, with $\Omega=\prod(1-p^{-a_p})\gg1/\sqrt{\log n}$ by the degree-one prime estimate for $\mathbb Q(i)$. Choose $\theta$ so denominators are at most $n^{\alpha/10}$. The one-dimensional Gram bound applies to each row separately, irrespective of its initial coordinate. The sum of squared exponential sums over these frequencies on row $j$ is $O_C(m_j^2)$. Thus Cauchy–Schwarz gives at least $(0.9-O_C(1/H))\Omega m_jm_k$ surviving pairs between rows $j,k$. Sum and remove diagonals.

A surviving displacement $(a,b)$ has $|a|\le n^C$. If $|b|>n^{2C}+1$, comparison with any other displacement at the same length forces the absolute vertical and horizontal components to agree, by consecutive square gaps. Otherwise the squared length is $O(n^{4C})$. At split primes below the cutoff the tested exponent is zero except for a fixed finite list with bounded exponents. At larger primes the sum of exponents is bounded in terms of $C,\theta$. Gaussian factorization leaves only boundedly many possibilities per length, including units. This proves the assertion. The argument works on every fixed positive-density subset of the selected points by discarding rows where the retained fraction is too small and reducing $\alpha$ if necessary.

For example take $m$ points at positions $1,\dots,m$ on each of the rows $2^j$ for $1\le j\le m$. The vertical sumset has order $m^2$ and the horizontal sumset has order $m$, so the doubling constant grows proportionally to $m$. This example illustrates the extra scope, without claiming the lower bound is tight on it.

## 3. Additive energy

Set $E^+(P)=\#\{(a,b,c,d)\in P^4:a+b=c+d\}$. If $E^+(P)\ge c n^3$ for fixed $c>0$, the [Balog–Szemerédi–Gowers theorem, e.g. Reiher and Schoen](https://arxiv.org/abs/2308.10245), gives a subset of size $\gg_c n$ with bounded difference ratio. By the [Plünnecke–Ruzsa inequality](https://ocw.mit.edu/courses/18-225-graph-theory-and-additive-combinatorics-fall-2023/mit18_225_f23_lec_full.pdf) its doubling is bounded too. Apply (1) within this subset. This gives the sharp order for the total count on $P$ and for at least a positive proportion of pins, with no claim about the other pins.

Consequently the unrestricted strong problem reduces to ruling out a sequence with both

$$
 E^+(P)=o(n^3),\qquad
 \max_{x\in P}D_x(P)=o(n/\sqrt{\log n}).
$$

These conditions pass to every sequence of subsets of fixed positive relative size. Any such sequence must also have $\omega(n^2\sqrt{\log n})$ ordered triples of distinct points with two equal distances at the pin, by Cauchy–Schwarz on the radii at each pin. On any such subset the count using bases whose perpendicular bisectors contain **more than** $K\sqrt{\log n}$ pins still has this order for each fixed $K$. The other bases contribute at most $K n^2\sqrt{\log n}$.

## 4. The graph law on the classes above

Assume the [bridgeless planar theorem](../arbitrary-plane/paper.tex) in the repository. That is an additional proof candidate, independent of the arithmetic argument here. For every fixed connected simple graph $G$ with $v$ vertices and $b$ bridges, the above classes give at least

$$
 c_G n^{v-1}(\log(2n))^{-b/2}
$$

different ordered lists of edge lengths, even with injective assignments. The constant also depends on the class parameters. For trees there is no need for the bridgeless theorem. The square grid supplies the matching worst-case upper bound whenever the class contains square grids (e.g. doubling bound at least 4). This is not a two-sided estimate on each individual set.

Here is the transfer in detail. In each case we can restrict to a subset $Q$ of comparable size where **every** subset of fixed positive relative size has a pin with $\gg n/\sqrt{\log n}$ radii, with constants depending on the relative size. For bounded doubling take all of $P$. For large energy take the subset from §3. For the sparse class take the selected rows. In particular all but any prescribed fixed fraction of $Q$ see that order into $Q$, by applying the same fact to bad pins.

Delete the bridges and root the tree of resulting components. For each subtree and each fixed $\epsilon>0$, inductively keep all but $\epsilon|Q|$ incoming root locations, allowing deletion of any fixed bounded number of other points. At a parent ask each child for error $\epsilon/(8(b+1))$. Intersect their good locations to get $Y$ missing at most $\epsilon|Q|/8$ points. All but $\epsilon|Q|/8$ members of $Y$ have $\gg n/\sqrt{\log n}$ radii into $Y$, by the hereditary pin property applied to any bad subset of that size. Put the parent component in this remaining set. By the pinned bridgeless theorem with error $\epsilon/2$ we have $\gg n^{v_i-1}$ component lists for all required pins except at most $\epsilon |Q|$ in total, where $v_i$ is the size of the component. A singleton has one empty list. Choose one placement per list. Each child bridge now has the required choices of radii into good child pins. Choose one endpoint per radius and use the child lists successively, forbidding all previously used points. Bounded exclusions lose only boundedly many bridge radii and are allowed by the component theorem. Different choices remain distinguished in the labeled coordinates. Multiplication gives the claimed bound since $\sum_i(v_i-1)=v-1-b$. For trees this used only singleton components.

The argument provides almost every pin on $Q$ with constants depending on the allowed exception fraction. For the high-energy class $Q$ may be a proper subset. For unrestricted point sets the hereditary sharp pinned input remains missing.
