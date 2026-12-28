# Independent audit of the uniform Schatten estimate for the rotating tree

28 December 2026. I find the proposed extension valid, including at both endpoints, with arbitrary leaf multiplicities and every rank cap $N\ge2$. The estimate for the polar factors in fact holds with $4\epsilon$ in place of $8\epsilon$ after squaring. I also give a direct single-function witness for the two Schatten ranges and for all perturbation scales. This is a paper audit of the argument, conditional on the general Schatten upper bounds already used in the project.

## Polar factors

Let $1\le p\le2$, $C_0=E_b C$, $\|C\|_p\le1$, $R=|C|$, $S=|C_0|$ and $\epsilon=\operatorname{Tr}(R^p-S^p)$. Pad both columns with zero columns to square matrices on the $d$-fold direct sum. Place the original domain in its first summand. The enlarged pinching keeps each of the $d$ copies of a prefix block together, so the padded $C_0$ is the pinching of the padded $C$. Extend $C=UR$ and $C_0=VS$ with unitary factors, $V$ block diagonal in the enlarged initial algebra. This can be done by extending the prescribed first-column isometry in each block. At $p=1$ take $S^0=I$ including on the kernel. Thus
\[
 \operatorname{Tr} S^{p-1} V^* C
 =\operatorname{Tr} S^{p-1}V^* C_0=\operatorname{Tr} S^p.
\]
The trace pairing here is legitimate because $S^{p-1} V^*$ belongs to the initial block algebra.

Take orthonormal eigenbases $Re_j=z_j e_j$, $Sg_l=b_l g_l$. Write $A_{lj}=\langle g_l,e_j\rangle$, $B_{lj}=\langle Vg_l,Ue_j\rangle$ with the second argument linear. Both overlap matrices are unitary. Suppress indices and put $c=z^p/p+b^p/p'$, $t=z b^{p-1}$, with $c=t=z$ at $p=1$. Young's inequality gives $c\ge t\ge0$. The identity
\[
 c(|A|^2+|B|^2)/2-t\,\Re(\bar A B)
 =\frac{c+t}4 |A-B|^2+\frac{c-t}4 |A+B|^2
 \ge \frac{z^p}{4p}|A-B|^2
\]
also covers zero singular values. Summing the left side gives exactly $\epsilon/p$, while $\sum_{l,j} z_j^p |A_{lj}-B_{lj}|^2=\|(V-U)R^{p/2}\|_2^2$. Hence for $q=2p/(2-p)$,
\[
 \|V R-C\|_p\le
 \|(V-U)R^{p/2}\|_2\|R^{1-p/2}\|_q
 \le 2\sqrt{\epsilon}.
\]
At $p=2$ the last factor is the norm of the identity. For $p<2$ it is $\|C\|_p^{1-p/2}\le1$. Removing the padded zero columns preserves the norm and recovers the original column isometry for $V$. This proof requires no invertibility of either modulus. Without padding one would have to account for missing left singular vectors.

## Summing the variations

Use the notation from the tree argument. For $T=P Q$ with $P=U_T |T|^{p/2}$ and $Q=|T|^{1-p/2}$, one has $\|P\|_2\|Q\|_q=\|T\|_p$. In a window $(a,b]$ containing at most $m$ levels, $\sum_i (W_i^j)^*W_i^j\le s_j I$ implies
\[
 \sum_i \|W_i^j T\|_p
 \le \sqrt{m}\big(\sum_i\|W_i^j P\|_2^2\big)^{1/2}\|Q\|_q
 \le\sqrt{m s_j}\|T\|_p .
\]
Since $W_i$ belongs to the length-$b$ prefix algebra, it commutes through left multiplication inside both pinches forming $D_i$. Thus the aggregate $p$-norm error at step $j$ remains $O_d(\sqrt{m s_j\epsilon})$, by applying this estimate to the components of $F$ and their adjoints, not to unrelated errors varying by level. The recovery argument uses only the triangle inequality, contractivity, selfadjointness of $H_i$ and $B_i$, and invariance of singular values under right multiplication by a coisometry. These hold unchanged for $S_p$.

For $T_i=W_i^k$, the only positive-compression step is
\[
 \sum_i \|T_i D_i(R)T_i^*\|_p
 \le 2\sum_i \|T_i R T_i^*\|_p
 \le 2m^{1/p'}s_k^{1/p}.
\]
The first inequality uses pinching contractivity after pulling $T_i$ inside both pinches. To prove the second, for each eigenvector $x$ of $T_i R T_i^*$ apply scalar Jensen to the spectral distribution of $R$ in $T_i^* x$, adding the missing mass at zero since $T_i$ is contractive. Summing over the eigenvectors gives $\operatorname{Tr}(T_i R T_i^*)^p\le\operatorname{Tr}(T_i R^p T_i^*)$. Now sum over $i$, use the bound on $\sum_i T_i^* T_i$, and apply finite-sequence Hölder. This avoids any noncommutative interchange of powers and conditional expectation.

Let $r=d-1$, $k=\lceil m^{2/r}\rceil$, $s_j\lesssim_d 1+m/(j+1)^{r/2}$. Then $s_k=O_d(1)$, and the window bound is
\[
 O_d\big(m^{1/p'}+\alpha_m\sqrt\epsilon\big),\qquad
 \alpha_m=
 \begin{cases}
 m^{1/2+2/r} & r<4,\\
 m\log(2m)&r=4,\\
 m&r>4 .
 \end{cases}
\]
Indeed $\sum_{j<2k}\sqrt{m s_j}\lesssim_d k\sqrt m+m\sum_{j<2k}(1+j)^{-r/4}$. For $1\le m\le\min(h,\lceil b_d(h)\rceil)$ as in the proposed theorem, $\alpha_m^2\lesssim_d h/m$. At $r=4$ this uses $m^3\log^2(2m)\lesssim h$, also valid after taking the ceiling. Further, if $p'\ge h/m$, then $m^{1/p'}\le\exp(m\log m/h)=O_d(1)$. The losses telescope to at most one. Summing over $\lceil h/m\rceil$ windows gives $O_d(h/m)$ as claimed. The replacement of the ideal column by genuine coordinate commutators uses only ideal inequalities and $\|D_i\|_{p\to p}\le2$, with the same absorption for $\rho=1/(100dh)$. The known general bounds give the rank and exponent terms, and suffice on their own for $p'<h/m$.

For arbitrary multiplicities on an infinite-dimensional space restrict to the span of the finitely many spectral projections of the finite-dimensional range of the skew-adjoint generator. This span reduces the tuple, and the generator vanishes on its orthogonal complement. For $N=\infty$ the stated definition still uses finite-rank generators.

## An explicit common witness, including all scales

There is an alternative to combining witnesses by extension. It works on the tree with periodic directions $u_{i+m}=u_i$ of the current manuscript, in every dimension. Choose signs $s_i$ with $s_{jm}=(-1)^j$ on multiples of $m$ and
\[
 \sup_{\ell\le h}\left|\sum_{i\le\ell}s_i u_i\right|\le 2d+1 .
\]
Indeed, the prescribed terms have prefix sums of norm at most one. For the other indices, process their directions in order and assign coefficients in $[-1,1]$ with weighted vector sum zero. Introduce each new coefficient at zero. Whenever more than $d$ coefficients lie in the open interval, vary just these coefficients along a nontrivial linear dependence until a coefficient reaches an endpoint. Keep all endpoint coefficients fixed forever. After the final step round the remaining coefficients to signs. For any prefix only the at most $d$ interior coefficients present at the time of that prefix could subsequently have changed, each by at most two. This proves the bound. For the earlier planar convention $u_{jm}=(-1)^j e_1$ instead, prescribe $s_{jm}=1$.

Write $r_i=\rho^{i-1}$ and
\[
 x_\omega=\sum_i r_i\omega_i u_i,\qquad
 f(x_\omega)=\tfrac12\sum_i s_i r_i\omega_i .
\]
For strings first differing at $i$, the difference quotient in absolute value is at most $1/[2(1-2\rho)]\le1$, so McShane gives a real extension.

**Lower range.** Take $\ell=\min(\lfloor h/m\rfloor,\lfloor\log_2 N\rfloor,\lfloor p'\rfloor)$, ignoring infinite entries. Vary just the first $\ell$ active bits $jm$, all others zero. On this collinear $n=2^\ell$ point set, the signed secant slopes along $u_m$ differ from $(-1)^j/2$ by at most $\rho/(1-2\rho)$ at the first differing active bit $j$. With $t_\omega=u_m\cdot x_\omega$, use the skew matrix $K_{\omega\tau}=1/[n(t_\omega-t_\tau)]$ off diagonal, zero on diagonal. Every coordinate input has trace norm at most two. The normalized Haar diagonal calculation from the trace-tree proof gives $\|[M_f,K]\|_1\ge\ell/5$. Thus
\[
 \|[M_f,K]\|_p\ge n^{-1/p'}\|[M_f,K]\|_1\ge\ell/10.
\]
This uses $n\le N$ and needs no duality lower bound.

**Upper range.** Take $\ell=\min(h,\lfloor\log_2 N\rfloor,\lfloor p\rfloor)$, ignoring infinite entries. Use all $2^\ell$ leaves with bits after $\ell$ set to zero. On the leaf Hilbert space let $P_i$ average vectors inside prefix blocks of length $i$ and put $T_i=2P_{i-1}-P_i$. This matrix averages over the opposite child at split $i$. It has norm one. Write $J_i$ for multiplication by $\omega_i$. Since $2J_i-I$ anticommutes with $T_i$,
\[
 K_\ell=\sum_{i=1}^\ell s_i r_i^{-1}(2J_i-I)T_i
\]
is real skew. Its $a$-th coordinate commutator is $\sum_{i=1}^\ell s_i u_{i,a} T_i$ with operator error at most $2\ell\rho/(1-\rho)$. On the constant vector the leading operator has eigenvalue the full signed sum. On a Haar vector splitting at bit $j$ its eigenvalue is $-s_j u_{j,a}+\sum_{i>j}s_i u_{i,a}$. All these eigenvalues are $O_d(1)$ by the prefix sum bound. The output has leading term $\tfrac12\sum_i T_i$ with operator error at most $\ell\rho/(1-\rho)$, so its norm is at least $c\ell$ on the constant vector. Since $2^{\ell/p}\le2$ the inputs also have $S_p$ norms $O_d(1)$. Both constructions extend by zero on unused vectors in the spectral subspaces and have rank at most $N$.

**Perturbation scales.** For budget $\tau\le\operatorname{diam}(E)$ use the latter test with $\ell=\lfloor\log_2\min(N,\mathcal P(E,\tau))\rfloor$. A separated set of $2^\ell$ leaves contains two sharing a prefix of length $\ell-1$, so $\tau\le r_\ell/(1-\rho)$. Consequently $\|K_\ell\|\le\sum_{i=1}^\ell r_i^{-1}\le1/[r_\ell(1-\rho)]\le1/[\tau(1-\rho)^2]$. Rotating by $\exp(c_d\tau K_\ell)$ now gives the required lower bound of order $\tau\ell$ by the same two integrations as in the main manuscript. The upper estimates are the manuscript's general ones. Thus this explicit $f$ works for every exponent, cap and perturbation budget on a fixed tree.
