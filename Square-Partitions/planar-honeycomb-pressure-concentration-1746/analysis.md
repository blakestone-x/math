# Analytic lemma for the scalar stress projection

All Fourier multipliers here act on the full plane. Use the Euclidean norm on vectors and the Frobenius norm on matrices. The following is the standard Calderón–Zygmund argument, included to specify the endpoint estimate and the support property used in the [pressure proof](theorem.md).

For a matrix field $M$ in $L^2$ put
$$
\widehat{\mathscr R M}(\xi)=
  \sum_{j,k}\frac{\xi_j\xi_k}{|\xi|^2}\widehat M_{jk}(\xi)
\qquad(\xi\ne0).
$$
Plancherel gives $\|\mathscr R M\|_2\le\|M\|_2$ because the projecting matrix has norm one. Also, for $M\in L^1\cap L^2$,
$$
\sup_{t>0}t|\{|\mathscr R M|>t\}|\le C\|M\|_1. \tag{A}
$$

To describe the kernel let $\Phi(x)=(2\pi)^{-1}\log|x|$ and $K_{jk}=\partial_j\partial_k\Phi$ as a distribution. Then $\Delta\Phi=\delta_0$ by the unit flux about zero. For smooth compactly supported $M$ we have $\mathscr R M=\sum K_{jk}*M_{jk}$: the convolutions on the right are smooth locally and decay at least as $|x|^{-2}$ at infinity, hence are in $L^2$, and taking the Laplacian proves the Fourier identity away from zero. Off the origin
$$
 K_{jk}(x)=\frac{\delta_{jk}|x|^2-2x_jx_k}{2\pi |x|^4},
\quad |K(x)|\le C|x|^{-2},\quad |DK(x)|\le C|x|^{-3}.
$$
We only use this ordinary formula off the origin; the distributional second derivative retains its contribution at zero.

Here is a proof of (A). At height $t$ take all maximal dyadic squares $Q$ on which the average of $|M|$ exceeds $t$. Ancestors eventually have average at most $t$ by integrability. The squares have disjoint interiors, total area at most $\|M\|_1/t$ and averages at most $4t$ by maximality. Off their union $|M|\le t$ almost everywhere by differentiation. Replace $M$ by its matrix average on each square, obtaining $G$ with $\|G\|_2^2\le4t\|M\|_1$. The remaining parts $B_Q$ are supported on their squares, have zero integral, and satisfy $\sum_Q\|B_Q\|_1\le2\|M\|_1$. Their sum converges in $L^2$ by disjointness.

Write $c_Q$ and $l_Q$ for the center and side. Outside the fivefold concentric dilate $5Q$, subtracting the kernel at $x-c_Q$ gives
$$
 |\mathscr R B_Q(x)|\le
 C l_Q |x-c_Q|^{-3}\|B_Q\|_1.
$$
The convolution formula there follows also for $L^2$ data on the square by smooth approximation and separation of the supports. The bound integrates to $C\|B_Q\|_1$ outside $5Q$. By $L^2$ convergence of the transformed sum and Fatou along a subsequence, the entire bad part has $L^1$ norm at most $C\|M\|_1$ outside $\bigcup 5Q$. This union has area at most $25\|M\|_1/t$. Chebyshev applied at $t/2$ in $L^2$ for $G$ after transformation and in $L^1$ for the remaining transform off that union proves (A).

Finally take the radial kernels $\zeta_s$ of the theorem. For $|x|>s$ the harmonic mean-value property gives $K_{jk}*\zeta_s(x)=K_{jk}(x)$. For $|x|\le s$ we have $|K_{jk}*\zeta_s(x)|\le Cs^{-2}$: dilate $\Phi*\zeta_s$ to unit scale, the additive constant in the logarithm disappears on taking two derivatives, and the unit-scale convolution is smooth. Thus for $0<\epsilon<b_0$,
$$
L_\epsilon=K*(\zeta_\epsilon-\zeta_{b_0}),\qquad
\operatorname{supp} L_\epsilon\subset\overline B(0,b_0),
\qquad |L_\epsilon(x)|\le C|x|^{-2}\quad(x\ne0)
$$
uniformly in $\epsilon$. For any finite compactly supported matrix measure $\mu$, the function $\mathscr R(\mu*(\zeta_\epsilon-\zeta_{b_0}))$ is the contraction convolution of $\mu$ against this smooth kernel, by associativity with compactly supported distributions. This is the support and size estimate used in (9).
