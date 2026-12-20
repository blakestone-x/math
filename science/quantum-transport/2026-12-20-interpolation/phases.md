# Removing the four unobservable port phases

The rational lower bound on local adjustment in [Section 8](linear.md) can be strengthened slightly to
$$
                          5D+6\ge6m .
$$
Here $D$ is a uniform bound on determinant degree in the reciprocal four-port model, all equilibria are regular and the leads are fixed. The proof allows vanishing scattering entries and repeated resonances.

Use the real Cayley parameters there for a device of degree $d\le D$, writing
$$
 K=C+X(T-zI)^{-1}X^{\mathsf T},\qquad
 S=2i(iI+K)^{-1}-I,
$$
where $C$ is real symmetric of size four, $X$ is real $4\times d$, and $T$ is any real symmetric matrix of size $d$. This includes the previous representation by taking $T$ block diagonal. Require that $X$ be injective on each eigenspace of $T$. This condition is open, since failure has a unit eigenvector witness and the unit sphere is compact. The parameter count is $10+4d+d(d+1)/2$ before redundancies.

The scattering matrix is smooth in these parameters on the compactified real line. In fact the upper left block of the inverse of
$$
          \begin{pmatrix}iI+C&X\\X^{\mathsf T}&zI-T\end{pmatrix}
$$
is $(iI+K)^{-1}$ off the eigenvalues of $T$. At every real $z$ the displayed block matrix is invertible. A kernel vector must have zero first component by the imaginary part of its quadratic form, then zero second component by injectivity. Near infinity use $(T-zI)^{-1}$ directly. Hence all current integrals are smooth by exponential decay.

At every regular local solution chart of [Section 8](linear.md), the differential of the observables has a kernel containing the following device variations.

* Orthogonal basis changes in dimension $d$ give $d(d-1)/2$ independent directions preserving $K$. A skew generator in the kernel of the parameter variation would commute with $T$ and be killed on the left by $X$, hence vanish by injectivity on each eigenspace.
* For a real diagonal $4\times4$ matrix $P$, take
$$
 \dot C=P+CPC,\qquad
 \dot X=CPX,\qquad \dot T=-X^{\mathsf T}PX .
$$
These variations give $\dot K=P+KPK$ and therefore
$$
                    \dot S=i(PS+SP).
$$
The identities follow by differentiation off the eigenvalues of $T$, and the identity for $\dot S$ extends to every real $z$ by continuity. Each entry changes only by an infinitesimal phase. Thus the fixed-state probability and current derivatives vanish. The implicit derivative of each regular equilibrium is then zero, so the output derivatives vanish as well.

On a dense open set of $C$ the latter four directions are independent modulo the basis changes. Indeed $P\mapsto\operatorname{diag}(P+CPC)$ has determinant polynomial in $C$ and is the identity at $C=0$, whereas basis changes do not move $C$. Thus the observable derivative has rank at most $6+5d$ there. The same bound holds by continuity throughout every regular chart. If $6+5D<6m$, Sard's theorem makes every chart image a null set in $\mathbb R^{6m}$. Countably many charts cover all regular solutions as in Section 8, proving the claim.
