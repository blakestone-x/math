# Audit of the trace-norm tree counterexample

**Independent internal review, 28 December 2026.** I checked the argument in `trace-tree.md`, including the higher-dimensional extension. The review treats the tree estimate on its own and uses no perturbation theorem. I found no substantive mathematical error. The planar example has a matching lower bound on the full sets, and the proposed exponents in higher dimension follow from the indicated variation estimate. The construction does not determine the minimum growth over all configurations.

## Conditioning and the common polar factor

The prefix pinchings satisfy $E_cE_a=E_{\max(a,c)}$ and, for $a<i\le b$, $D_iE_a=D_i$. Pinching the column on the range and domain by the same signs is a contraction in the rectangular trace norm. Thus $C_0=E_b C=E_b C_{\rm all}$ and the trace-norm losses telescope over successive windows, even when the polar decompositions change from one window to the next. Take consecutive windows of length $m$ except possibly the last.

At a fixed window choose **one** isometric extension $V$ of the polar factor of $C_0$, on each depth-$b$ block separately. A domain block of dimension $n$ maps to a range block of dimension $2n$. After a polar partial isometry of rank $s$ has been specified, $2n-s\ge n-s$ leaves room to extend it. Every component of $V$ is block diagonal for each coarser depth. In particular $\operatorname{Tr}V^*C=\operatorname{Tr}V^*C_0$ by dropping the off-block entries. Writing $C=UR$ gives
$$
\|(V-U)R^{1/2}\|_2^2
=2\operatorname{Tr}R-2\Re\operatorname{Tr}V^*C=2\epsilon.
$$
The second factor in the trace Cauchy–Schwarz estimate is $\|R^{1/2}\|_2=\sqrt{\|C\|_1}\le1$. No normalization of a possibly small $C_0$ occurs.

For every $i$ in the window and either $c=i-1$ or $c=i$, the block algebra at depth $b$ lies inside the one at depth $c$. This gives $D_i(VR)=V D_iR$, and $W_i^jD_iT=D_i(W_i^jT)$ for arbitrary $T$. The latter identity remains true for $T=F_a^*$ with $F_a$ a scalar component of the common rectangular error $F$. Thus $L_i,L_i^*,M_i^*$ can each be estimated using $D_i$ on the same fixed list of components and adjoints with bounded scalar coefficients. Each component has trace norm at most $\|F\|_1$. The direction and the left multiplying matrix may vary with $i$.

## Powers and the direction estimate

The isometry of the word column uses only $\sum_a V_a^*V_a=I$. In the sum of the squared norms of $V_{a_1}\cdots V_{a_j}x$, summing first over $a_1$ removes that factor. Iteration proves the claim without commuting any two matrix factors. Projection onto the tensor $u_i^{\otimes j}$ gives exactly the ordered expansion of $W_i^j$. The positive sum of tensor projections has the same nonzero eigenvalues as the Gram matrix. In a window of length at most $m$ the directions modulo $\pi$ are distinct. At most two other indices occur at distance $r\pi/m$ for each $1\le r\le m/2$. The absolute Gram row sum is therefore bounded by $1+C m/\sqrt j$ for $j\ge1$, including odd powers and directions near antipodes. For $j=0$ the sum of operators is the window length times $I$.

For $T=PQ$ with polar Hilbert–Schmidt factorization, Cauchy–Schwarz yields
$$
\sum_i\|W_i^jT\|_1\le\sqrt m\,\|Q\|_2
\left(\operatorname{Tr}P^*\left[\sum_i(W_i^j)^*W_i^j\right]P\right)^{1/2}.
$$
This proves (3), and commuting $D_i$ past the left power as above costs a factor at most two in (4). The adjoints belong to the common errors. The argument never needs a bound for $\sum_i W_i^j(W_i^j)^*$, which the word isometry alone would not furnish.

## Recovery and positivity

The row $Q=[W^*,Z^*]$ obeys $QQ^*=I$, hence $TQ(TQ)^*=TT^*$ and $\|TQ\|_1=\|T\|_1$. Selfadjointness gives $HW^*=WH-L+L^*$ and $HZ^*=M^*$. These are precisely the three errors in (4) after multiplication by $W^j$ on the left. The second telescoping step uses powers $2k-1-r$ for $0\le r<k$, covering $k$ through $2k-1$ once each. The trailing $(W^*)^r$ is contractive. The extra cost of replacing $H_i$ by $B_i$ is bounded by the $j=0$ term.

For $A_i=(W_i^k)^*W_i^k$ one has $E_{i-1}A_i=E_i A_i=A_i$. Both $E_{i-1}R$ and $E_iR$ are positive, hence the compressed difference has trace norm at most
$$
\operatorname{Tr}A_i(E_{i-1}R+E_iR)=2\operatorname{Tr}A_iR.
$$
The matrix $R$ is common across the window. Summing gives $2s_k\operatorname{Tr}R\le2s_k$ without any commutation of $A_i$ with $R$.

## Exponents

With $k=m^2$ in the plane, the error sum is bounded by $C(k\sqrt m+mk^{3/4})=O(m^{5/2})$ and $s_k=O(1)$. Cauchy–Schwarz gives $\sum\sqrt{\epsilon}\le\sqrt q$ over the $q=\lceil h/m\rceil$ windows. The competing terms are $h/m$ and $\sqrt h\,m^2$. Equating them gives $m\asymp h^{1/6}$ and the power $5/6$.

In dimension $d$ put $r=d-1$. For directions in a sufficiently small patch all pairwise dot products are positive. The parameter grid and inverse coordinate chart bound angular separation below by $c_d|z|/m^{1/r}$ for each grid offset $z$. Gaussian summation gives $s_j\lesssim_d 1+m/(j+1)^{r/2}$. Each perpendicular component supplies one additional term of the same type as $M_i^*$. With $k=\lceil m^{2/r}\rceil$, the error sum is bounded by a constant times
$$
k\sqrt m+m\sum_{j<2k}(j+1)^{-r/4}.
$$
This gives the following choices, with integer ceilings and $m\ge1$ understood.

| Dimension | Error factor per window before $\sqrt\epsilon$ | Choice of $m$ | Total order |
|---|---|---|---|
| 2 | $m^{5/2}$ | $h^{1/6}$ | $h^{5/6}$ |
| 3 | $m^{3/2}$ | $h^{1/4}$ | $h^{3/4}$ |
| 4 | $m^{7/6}$ | $h^{3/10}$ | $h^{7/10}$ |
| 5 | $m\log(2m)$ | $h^{1/3}/(\log(2h))^{2/3}$ | $h^{2/3}(\log(2h))^{2/3}$ |
| At least 6 | $m$ | $h^{1/3}$ | $h^{2/3}$ |

## Realization and lower test

On the support of $D_i K$ the bit difference equals the left sign $2J_i-I$. This proves the trace-norm identity, while skew-adjointness gives selfadjoint $B_i$. The leaf diagonal $E_hK$ commutes with all scalar leaf functions even with repeated points. Coordinate tails cost at most $2d\rho/(1-\rho)$ times $\sum_i\|B_i\|_1$. Since $D_iC_{\rm all}=u_i\otimes B_i$, this is at most $4dh\rho/(1-\rho)$ times the column norm, less than half with either stated choice of $\rho$. Subtracting a separate scalar on each prefix at level $i-1$ is legitimate for the commutator with $D_iK$. This also handles complex functions on occupied leaves without an extension principle. The skew-adjoint dilation for arbitrary matrices doubles the trace norm of each input and contains the original output as its upper-right corner.

Write $L=\lfloor h/m\rfloor$ for the number of active bits. At the first differing active bit the slope error is at most $\rho/(1-2\rho)$ because each of the two relative tails is bounded by $\rho/(1-\rho)$. For the ideal output, each point of a node $v$ has $|v|/2$ opposite-child partners, and $|v|/2^{s+1}$ partners first differing $s$ levels later. The leading Haar contribution has magnitude $|v|/(4N)$ and the alternating remainder has its sign or vanishes. The entrywise error costs at most $|v|/(50N)$ in the Haar quadratic form. Summing the absolute values over the orthonormal family gives at least $L/5$. The input matrix has trace norm $2(1-1/N)$. In higher dimensions the same matrix is multiplied by each component of a fixed unit direction, so the maximum remains at most two. Taking alternating signs in the function gives the same slopes. Since $L\asymp h/m$, the powers in the table are attained on the respective full examples.

For multiplicity one and $1\le p\le1+1/h$, the factor $2^{h(1-1/p)}$ is at most two. Taking $p=1+1/h$ for integers $h\ge2$ gives $p'=h+1$ and $\log n=h\log 2$, which contradicts a uniform logarithmic lower bound as $h$ tends to infinity.

## Minor scope clarifications

Specify that $h$ is a positive integer and the variation argument allows arbitrary finite leaf multiplicities. If infinite multiplicities are intended, compress to finite-dimensional subspaces of each leaf and use the supremum characterization of the trace norm, since all the compressions commute with the coordinate and scalar matrices. The near-endpoint Schatten comparison as written is for multiplicity one. The matching lower test uses full sets. For arbitrary cardinalities select subsets of a tree with $h=\lceil\log_2 n\rceil$ for the upper bound.
