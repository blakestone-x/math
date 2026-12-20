# An unbalanced odd ring forces oscillations at the individual probes

Keep the common temperature one and zero-voltage baseline of [the signal test](signs.md), with its irreducible probe matrix $P$. A chordless cycle on $k\ge3$ probes means that among those vertices the only possible off-diagonal entries connect consecutive vertices in cyclic order, in either direction. Other vertices and their connections are unrestricted.

**Proposed theorem.** Suppose there is such a cycle of **odd** length with different products of the transmission probabilities in the two directions around it. One product can be zero. Fix any lead with a nonzero column in $D$. One can choose the positive storage densities and a smooth voltage pulse shape of compact support on that lead alone so that for every sufficiently small nonzero amplitude the unique confined whole-line response has this property. At **every individual probe** the temperature crosses the equilibrium level infinitely often before the pulse.

This is a sufficient condition. The signal is exponentially small in the distant past. It concerns a mathematical solution selected by confinement.

## 1. An odd-cycle eigenvalue calculation

Write $K=I-P$, $R=K^{-1}$, $A=R\Lambda$ with $\Lambda$ the freely chosen positive diagonal storage matrix. We seek a nonreal eigenvalue of $A$ with real part strictly below every real eigenvalue.

First restrict $K$ to the principal matrix $M$ on the cycle, and use only the corresponding storage entries. Write $d_i>0$ for its diagonal, $-a_{ij}$ for its off-diagonal and $s_i=\sqrt{a_{i,i+1}a_{i+1,i}}$ in cyclic coordinates. Let $H$ be the symmetric matrix with the same diagonal and off-diagonal entries $-s_i$ on the cycle. This matrix is positive definite. Indeed all its proper principal minors equal those of $M$ by the absence of shorter cycles of length at least three on any proper subset. Those minors are positive as the corresponding substochastic principal restrictions have spectral radii less than one. Its determinant exceeds that of $M$ by
$$
       \Delta=\left(\sqrt{\prod_i a_{i,i+1}}
                       -\sqrt{\prod_i a_{i+1,i}}\right)^2>0.
$$
Only the two permutations going all the way around change, as follows directly from determinant expansion. Since $k$ is odd, the two characteristic polynomials satisfy
$$
 p(t)=\det(tI-\Lambda^{-1}M)
       =\det(tI-\Lambda^{-1}H)+\Delta/\det\Lambda
       =p_0(t)+\Delta/\det\Lambda.                               \tag{1}
$$

**All $s_i>0$.** Choose $u_i>0$ so that $u_i u_{i+1}=s_i$ around the cycle. Taking logarithms gives an invertible linear system by odd length. Set
$$
      \Lambda_i=d_i+2\cos(\pi/k)u_i^2 .
$$
Then $\Lambda-H$ is the diagonal congruence by $\operatorname{diag}(u_i)$ of $2\cos(\pi/k)I$ plus the ordinary cycle adjacency matrix, with the congruence applied to their sum. This sum is positive semidefinite of nullity two by the Fourier eigenvalues $2\cos(2\pi j/k)$ of the adjacency matrix. Hence the roots of $p_0$ are positive and at most one, with the largest equal to one at least twice.

**At least two zero $s_i$.** The comparator $H$ splits into at least two blocks. On each use a common storage entry equal to the largest eigenvalue of that block. Again the roots of $p_0$ are positive and at most one, with one repeated.

In either case $p$ has no real root at or above one, but $p'(1)=0$. Every real root is strictly positive since $\Lambda^{-1}M$ has eigenvalues in the open right half-plane. This follows for example by diagonal similarity using the positive vector $M^{-1}\mathbf1$ to obtain strict row diagonal dominance. If all roots $\theta$ of $p$ had real part at most one, then
$$
          0=\Re\frac{p'(1)}{p(1)}
               =\sum_{\theta}\frac{1-\Re\theta}{|1-\theta|^2}>0 ,
$$
because at least one root is real by odd degree. Thus there is a nonreal root with real part greater than one.

**Exactly one zero $s_i$.** The comparator graph is a path. Choose an internal vertex, remove it and scale the storage on each remaining path block to its largest eigenvalue as in the preceding case. These two largest eigenvalues are simple by the tridiagonal eigenvector recurrence with nonzero side entries. Take the removed vertex's storage equal to $1/\epsilon$ and send $\epsilon\downarrow0$. Then
$$
   p_0(t)=(t-1)^2 q(t)+\epsilon b(t),\qquad
   p(t)=(t-1)^2 q(t)+\epsilon[b(t)+\Delta']
$$
for polynomials independent of $\epsilon$, where $\Delta'>0$, $q(1)>0$ and all roots of $q$ are strictly below one. Indeed at zero scaling of the removed row there is a single extra zero root and the two scaled path spectra. The determinant depends affinely on that row. Moreover $b(1)=0$ since $\Lambda-H$ at $t=1$ always has a null vector supported on the two path blocks. Combine their two eigenvectors so the single equation in the removed row is satisfied. Consequently $p$ has no real zero in a fixed small neighborhood of one, but exactly two roots approach one. These are nonreal and every real root stays uniformly below one.

In every case a nonreal root $\theta$ has
$$
           \Re(1/\theta)<1/\theta'
$$
for every real root $\theta'$ of $p$, by $\Re(1/\theta)\le1/\Re\theta$ and the established strict separations.

## 2. Returning to the whole network

Keep the cycle entries fixed and take all other entries of $\Lambda$ large. Then $\Lambda^{-1}K$ tends to a block triangular matrix with diagonal blocks $\Lambda_{\rm cycle}^{-1}M$ and zero. Thus the bounded eigenvalues of $A$ continuing the reciprocals of the cycle roots keep the strict separation of some nonreal real part below all real eigenvalues. Indeed the new eigenvalues coming from zero have diverging modulus and any real ones among them are positive. Hence there is an open set of positive diagonal choices with this property.

Apply the generic projection argument of [the matrix test](matrix.md) inside that open set. For clarity, $R$ is strictly positive, so $\det(I-R\operatorname{diag}(x))$ is irreducible over the complex numbers. Any factorization of this multiaffine polynomial with constant term one would partition the variables. But for two variables $x_i,x_j$ in different factors the mixed coefficient would be $R_{ii}R_{jj}$ instead of $R_{ii}R_{jj}-R_{ij}R_{ji}$. Homogenizing shows that $\det(tI-R\Lambda)$ is irreducible as well, since $\det R\ne0$ precludes a factor $t$. For the chosen lead column $d\ne0$ each polynomial
$$
       e_i^T\operatorname{adj}(tI-R\Lambda) R d
$$
has degree $n-1$ in $t$ with nonzero leading coefficient. Thus it is relatively prime to the characteristic polynomial over the field of rational functions of the storage entries. Excluding the finitely many zero sets of the corresponding nonzero resultants and discriminant ensures simple spectrum and nonzero projections of the pulse vector at every probe in every mode.

Finally scale all storage entries by a common small positive factor $b$. For each eigenvalue $\nu$ of the previous $A$, the unstable thermal exponent is
$$
             \lambda=2b\nu+2\sqrt{B+b^2\nu^2}
                    =2\sqrt B+2b\nu+O(b^2).
$$
Every exponent of minimal real part is therefore nonreal. Moreover twice the minimum real part exceeds the maximum. Scaling keeps the eigenprojections unchanged.

## 3. The earliest signs

Use the short pulse and the nonlinear expansion of [the signal test](signs.md). For a sufficiently narrow fixed pulse and all sufficiently small nonzero amplitudes, the coefficient of every unstable exponential is nonzero at each probe by the simultaneous projection property. For the smallest real part $a>0$, each individual temperature deviation therefore takes the form
$$
                e^{a t}\big[P_i(t)+o(1)\big]\qquad(t\to-\infty),
$$
where $P_i$ is a real trigonometric polynomial with distinct nonzero frequencies and at least one nonzero coefficient. Indeed the distinct unstable roots remain distinct by the quadratic equation, and nonlinear errors decay faster by the exponent separation.

Each $P_i$ has zero mean and strictly positive mean square on the negative half-line by direct integration of the exponentials. It takes values bounded away from zero of both signs arbitrarily far in the past. Otherwise the mean of its positive or negative part would tend to zero, forcing both to do so by the zero mean, contradicting the positive mean square by boundedness. The smaller error preserves those signs on the chosen sequences. This proves the theorem.
