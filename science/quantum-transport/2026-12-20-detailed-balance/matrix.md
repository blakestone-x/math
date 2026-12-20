# A diagonal scaling test for detailed balance

Let $P$ be an irreducible nonnegative substochastic matrix of size $n$ with spectral radius less than one. Put $K=I-P$ and $R=K^{-1}$. Thus $R$ is strictly positive entrywise. We say that $P$ satisfies detailed balance internally if there exist $\pi_i>0$ such that
$$
                     \pi_i P_{ij}=\pi_j P_{ji}
$$
for all indices. The row deficits may differ. No balance assumption is made on the edges to exterior states.

**Matrix criterion.** The following are equivalent.

1. Internal detailed balance holds.
2. For every positive diagonal $\Lambda$, all eigenvalues of $R\Lambda$ are real.
3. For every positive diagonal $\Lambda$, all eigenvalues of $\Lambda^{-1}K$ are real.

When these properties fail, a complex conjugate pair can be produced using just three distinguished indices and sending the other diagonal entries of $\Lambda$ to zero. The retained entries can be kept fixed. All entries can then be perturbed by arbitrarily small amounts to give simple spectrum and nonzero projections between every pair from any prescribed finite lists of nonzero input and output vectors.

## 1. Reduction to three indices

The two spectral conditions are identical by inversion. Detailed balance means $K$ is symmetric after left multiplication by a positive diagonal matrix, equivalently $R$ has this property, with the same weights. Under balance, $K$ is similar by positive diagonal conjugation to a symmetric positive definite matrix by the spectral radius condition. The spectrum in the criterion is then positive by another diagonal conjugation.

Suppose balance fails. Some triple $I$ of distinct indices has
$$
                     R_{ij} R_{jk} R_{ki}\ne R_{ji} R_{kj} R_{ik}.
$$
Otherwise, fixing index 1, $\pi_i=R_{1i}/R_{i1}$ symmetrizes $R$ by the triple identities. This uses strict positivity of $R$.

On that triple take $M=(R_{II})^{-1}$. In fact, with complementary index set $J$,
$$
       M=K_{II}-P_{IJ}(I_J-P_{JJ})^{-1}P_{JI},
$$
where $I_J$ denotes the identity on $J$, and the correction is zero if $J$ is empty. The eliminated block is invertible by the convergent geometric series. The block inverse identity proves the formula and invertibility. Thus $M$ has nonpositive off-diagonal entries and a positive inverse. Its diagonal entries are positive since $M R_{II}\mathbf 1=\mathbf 1$. It is irreducible by positivity of its inverse and it cannot be symmetrized, again by inversion.

Write $M_{ii}=d_i$ and $M_{ij}=-a_{ij}$ for distinct indices. Relabel the triple as $1,2,3$. We have
$$
           \Delta=\left(\sqrt{a_{12}a_{23}a_{31}}
                   -\sqrt{a_{13}a_{32}a_{21}}\right)^2>0 .
$$
Indeed a one-way edge belongs to a directed triangle by irreducibility. Otherwise all edges occur in pairs, and on a tree the edge ratios always define symmetrizing weights. On a full triangle equality of the products would give such weights too.

## 2. Splitting a double eigenvalue

Form the symmetric matrix $H$ with the same diagonal as $M$ and off-diagonal entries $-s_{ij}=-\sqrt{a_{ij}a_{ji}}$. For any positive diagonal $L$ of size three, expansion gives
$$
 \det(tI-L^{-1}M)=\det(tI-L^{-1}H)+\frac{\Delta}{\det L}.        \tag{1}
$$
The sign is important. Only the two triangle products change.

* If all three $s_{ij}$ are positive, put $u_i=\sqrt{s_{ij}s_{ik}/s_{jk}}$ for the other two indices $j,k$. Choose $L_{ii}=d_i+u_i^2$. Then $L-H=uu^T$, so the symmetric comparison has eigenvalues $1,1,1-\|L^{-1/2}u\|^2$.
* If exactly one edge is paired, take $L_{ii}=d_i$ on its endpoints and choose the remaining diagonal so the isolated eigenvalue equals the larger eigenvalue of the scaled pair. This again gives a double top eigenvalue.
* With no pair let $L_{ii}=d_i$, giving a triple eigenvalue at one.

In each case the symmetric cubic has form $(t-b)^2(t-a)$ with $a\le b$. Adding a positive constant leaves exactly one real root, simple and strictly below $a$, by strict increase below $a$ and nonnegativity from $a$ on.

If exactly two edges are paired, let $h$ be their common vertex. Choose $L_{hh}=d_h/\epsilon$ and the other two entries equal to their respective diagonals. Now (1) reads
$$
              (t-\epsilon)(t-1)^2-\epsilon C(t-1)+\epsilon D,
 \qquad C=\sum_{i\ne h}\frac{s_{ih}^2}{d_i d_h},\quad
 D=\frac{\Delta}{d_1d_2d_3}>0 .
$$
Substitute $t=1+\sqrt\epsilon\,x$ and divide by $\epsilon$. The result tends locally uniformly to $x^2+D$, so a simple nonreal pair occurs for all sufficiently small positive $\epsilon$.

For the full matrix take $\Lambda_{II}=L$ and let $\Lambda_{JJ}$ tend to zero. The limiting $R\Lambda$ is block triangular with nonzero eigenvalues those of $R_{II}L=(L^{-1}M)^{-1}$. The nonreal pair persists. This limit can introduce additional eigenvalues near zero. It gives no guarantee that the complex pair will dominate a single coordinate of a transient.

## 3. Generic visibility

Write $x_i=\Lambda_{ii}$. Over the complex numbers
$$
       p(t,x)=\det(tI-R\operatorname{diag}(x))
$$
is irreducible as a polynomial in $t,x_1,\ldots,x_n$. At $t=1$ any factorization has disjoint sets of variables by degree one in each $x_i$, with each factor normalized to constant term one. A pair of variables from distinct sets would have mixed coefficient $R_{ii}R_{jj}$. The true coefficient is $R_{ii}R_{jj}-R_{ij}R_{ji}$, strictly different. Thus the specialization is irreducible. The original polynomial is its homogenization, with no factor $t$ since $R$ is invertible.

Over the field of rational functions of $x$ the characteristic polynomial remains irreducible by monicity and Gauss's lemma. It is separable. For every fixed nonzero column $b$, some component of
$$
          \operatorname{adj}(tI-R\operatorname{diag}(x))b
$$
has degree $n-1$ in $t$, by the leading term $t^{n-1} b$. Its resultant with $p$ is a nonzero polynomial of $x$. The same applies with a nonzero row on the left instead. Outside finitely many polynomial zero sets, the spectrum is simple and the adjugate at each eigenvalue is a nonzero rank-one multiple of the spectral projector. Thus every indicated input excites that mode and every indicated output detects it. These exceptions have empty interior in the positive orthant. This proves the assertion about perturbations.

The argument for generic visibility uses only invertibility and strict positivity of $R$. It applies on both sides of the criterion. Passing from an eigenvalue to signs in the full nonlinear problem requires the separate [response argument](signs.md).
