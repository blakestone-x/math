# Two slowdowns fail at every size from four on

Keep the setup of [the four-state example](two.md). At every size $n\ge4$ there is an irreducible nonreversible chain with strictly positive off-diagonal rates for which slowing at most two states never makes every transition probability cross its stationary value infinitely often. In fact, the nonzero eigenvalues of smallest real part after any such change are all real.

## 1. Construction

Split the states into groups of sizes $k,l\ge2$ with $k+l=n$. Fix real unit vectors $u,v$ of sums zero in the two groups. Within the first group use the same jump rate $(2n-l)/k$ to each other state, and within the second use $(2n-k)/l$. Between state $i$ in the first group and $j$ in the second use rates
$$
           1+\epsilon u_i v_j,\qquad 1-\epsilon u_i v_j
$$
in the two directions, respectively. Take $\epsilon>0$ sufficiently small and fixed below one. The negative of the row generator is $K$. It has the same row and column sums zero, giving the uniform stationary distribution. Its asymmetry thus violates detailed balance.

In orthonormal coordinates of constant vectors on the groups, the matrix on those two coordinates is
$$
        \begin{pmatrix} l&-\sqrt{kl}\\-\sqrt{kl}&k\end{pmatrix},
$$
with eigenvalues zero and $n$. The two within-group zero-sum spaces together form the orthogonal complement, with matrix
$$
            2n I+\epsilon
                \begin{pmatrix}0&-uv^T\\vu^T&0\end{pmatrix}.
$$
In particular the original chain already has a complex pair. Write $H$ for the diagonal matrix of holding-time multipliers, at least one in every entry, equal to one on all but at most two states.

## 2. Slowdowns confined to one group

Place the changed group first by relabeling and, as needed, negating a skew vector. At a nonreal eigenvalue $z$ of $H^{-1}K$, eliminate the unaltered second group. As in the four-state example let $p$ be the nonzero remaining eigenvector component, $p_+$ its normalized constant coordinate and $p_\perp$ its zero-sum component. The imaginary part after multiplication by $p^*$ gives
$$
 \|p\|^2\le p^* H_{\rm first}p
       =-\frac{kl |p_+|^2}{|k-z|^2}
                +\frac{\epsilon^2 |u^T p_\perp|^2}{|2n-z|^2}.
$$
Indeed the returning constant coupling is $kl/(k-z)$ and the returning coupling on the complement is $-\epsilon^2 uu^T/(2n-z)$, both subtracted. Hence $|2n-z|\le\epsilon$.

The trace divided by $n-1$ is at most $(n+2n(n-2))/(n-1)=2n-n/(n-1)$ since slowing only decreases diagonal entries of $H^{-1}K$. Thus some nonzero eigenvalue has real part strictly below that of every nonreal one. This argument allows any number of slowdowns in the first group.

## 3. One slowdown in each group

First set $\epsilon=0$ and denote the resulting symmetric matrix by $K_0$. Consider
$$
                    X^{1/2} K_0 X^{1/2},\qquad X=H^{-1},
$$
compactifying the two changed diagonal entries of $X$ to $[0,1]$. We claim a strictly positive gap between the second and third eigenvalues in increasing order everywhere on this square.

For positive entries the simple lowest eigenvalue is zero. At the unaltered corner the gap above $n$ is clear. Otherwise the second eigenvalue $t$ is strictly below $n$. Indeed take a trial vector in the generalized Rayleigh quotient $w^T K_0 w/(w^T H w)$ constant on each group, with weighted sum zero. Writing $S_1,S_2$ for the group sums of holding-time multipliers gives the quotient
$$
                  kl(1/S_1+1/S_2)<n .
$$
Now $K_0-tI$ is invertible. On the changed indices $i,j$ its inverse has strictly negative off-diagonal entry
$$
                   -\frac{1}{nt}-\frac{1}{n(n-t)}
$$
by the constant-coordinate spectral decomposition. An eigenvector obeys $w=t(K_0-tI)^{-1}(H-I)w$ and so is determined by $(w_i,w_j)$. Their two homogeneous equations have at least one nonzero off-diagonal coefficient since some clock changed. The eigenspace has dimension one, proving the gap.

At a single zero entry of $X$ the remaining principal matrix is positive definite with strictly negative off-diagonal entries after the positive diagonal scaling. Its smallest eigenvalue is simple by Perron applied after subtraction from a large scalar identity. With two zero entries the third eigenvalue is strictly positive by the same definiteness and the second is zero. This proves the claim.

By compactness and continuity of the roots, the second and third **ordered real parts** remain strictly separated for all sufficiently small $\epsilon$, uniformly on the square and over all choices of the two indices. For positive entries the perturbed matrix $X^{1/2}K X^{1/2}$ is similar to $H^{-1}K$, with zero a simple eigenvalue and all other real parts positive by irreducibility. The second eigenvalue must therefore be real, since otherwise its conjugate violates the gap. This proves the assertion.

In either case choose the smallest positive real eigenvalue and its generalized spectral projection. The projection has positive trace equal to its rank, so some diagonal entry is nonzero. The deviation of this return probability from stationarity has a nonzero leading real exponential polynomial, with that entry as constant coefficient after factoring out the exponential. All other rates have strictly larger real part. Thus this diagonal deviation has an eventual strict sign.

This is an AI-assisted mathematical derivation for independent review.
