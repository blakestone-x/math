# Sharp support-boundary rates for cyclic multi-marginal Sinkhorn scaling

Blake Stone — January 1, 2027

## Abstract

For every fixed feasible finite multi-marginal scaling instance with positive prescribed marginals, cyclic Sinkhorn iterates converge exponentially if the limiting coupling retains the original support. Otherwise their full tensor error, total marginal error and reverse relative entropy are all of exact order $1/k$, where $k$ counts sweeps. The mass assigned outside the limiting support is of order $1/k$ and asymptotically equals the reverse relative entropy. This answers the finite feasible multi-marginal analogue of the rate question raised by Wang, arXiv:2606.28973v1, §4. The proof uses the block Gauss–Seidel linearization at the retained support and an oblique projection onto its nullspace. The resulting non-symmetric preconditioned exponential dynamics still have a strictly positive quadratic dissipation. No control of divergent potentials by a two-marginal component graph is required.

## 1. Statement and scope

Let $E$ be a finite nonempty subset of $\prod_{a=1}^d [n_a]$ and $A_s>0$ for $s\in E$, with $A_s=0$ elsewhere. Let $r^{(a)}$ be strictly positive probability vectors. Assume there exists a probability tensor supported on $E$ with these marginals. Let $\pi^*$ be the unique minimizer of
\[
J(\pi)=\sum_{s\in E}\pi_s\log(\pi_s/A_s)
\]
over that feasible set, with $0\log 0=0$. Let $S=\operatorname{supp}\pi^*$.

Starting from $A$, or any positive multiplicative scaling of $A$ on $E$, normalize one marginal at a time, cyclically in order $1,\ldots,d$. A sweep is one complete pass. Write $\pi_k$ for the tensor before sweep $k$ and $p_k^{(a)}$ for its marginal vector. Discard the first sweep so all arrays considered have total mass one. The same definitions are used at any fixed intermediate position in a sweep. Define
\[
\mu_k=\sum_{s\in E\setminus S}\pi_k(s),\qquad
M_k=\sum_{a=1}^d\|p_k^{(a)}-r^{(a)}\|_1,\qquad
L_k=D(\pi^*\|\pi_k).
\]

**Theorem.** If $S=E$, then $\|\pi_k-\pi^*\|_1$, $M_k$, and $L_k$ are bounded by $C\theta^k$ for some $\theta<1$. If $S\ne E$, then
\[
\|\pi_k-\pi^*\|_1\asymp M_k\asymp L_k\asymp\mu_k\asymp k^{-1},
\qquad L_k=\mu_k+O(k^{-2}).
\tag{1}
\]
All statements hold at every intermediate normalization, with constants depending only on the fixed instance and initialization. In particular, the total marginal error is bounded below, even though the most recently normalized marginal is always exact. The theorem is not a complexity bound uniform over input data, not an assertion about infeasible marginals, and not a result for unbalanced regularized penalties.

Wang [W, Conclusion §4] explicitly raises multi-marginal and unbalanced analogues of the ordinary Sinkhorn rate problem after proving the two-marginal feasible $O(1/k)$ rate. Carlier [C] already proves linear convergence for multi-marginal entropic transport with bounded costs using bounded iterates and Gauss–Seidel descent. The support-boundary case here allows forbidden entries and a feasible limiting coupling whose support is strictly smaller than the original support. Classical iterative proportional fitting convergence is not claimed as new. We reconstruct it below to isolate exactly the quantitative inputs to the boundary argument.

## 2. Convergence, active potentials, and separation

Let $q=\sum_a n_a$. For each tensor index $s$, define $b_s\in\mathbb R^q$ to have entry 1 in the position $s_a$ of block $a$, and 0 elsewhere. Concatenate the target marginal vectors to form $r$. Write the scaling as
\[
\pi_s(x)=A_s e^{b_s^Tx},\qquad g(x)=\sum_s\pi_s(x)b_s-r.
\tag{2}
\]
All actual tensors have positive entries on $E$. An axis-$a$ update adds to block $a$ of $x$ the vector $-\log(p^{(a)}/r^{(a)})$, entrywise. Positive target marginals and feasibility ensure every needed denominator is positive.

The support $S$ is the union of supports of all feasible tensors. Indeed, if a feasible tensor had positive mass at a zero coordinate of $\pi^*$, its mixture with $\pi^*$ would decrease $J$ for sufficiently small positive mixing fraction, by the derivative $-\infty$ of $t\log t$ at zero.

For any single update, with before and after arrays $\pi,\pi'$, direct substitution gives
\[
D(\pi^*\|\pi)-D(\pi^*\|\pi')=
D(r^{(a)}\|p^{(a)}).
\tag{3}
\]
All arrays now have mass one. Telescoping and Pinsker's inequality show that the squares of the updated marginal errors are summable over all updates. The tensor's $\ell^1$ change in an update equals exactly that marginal's pre-update $\ell^1$ error. Thus every individual step tends to zero. Moreover, compare each axis marginal at a sweep start with its value immediately before its normalization, using the sum of preceding tensor changes in that sweep. Since the number $d$ of steps is fixed, Cauchy–Schwarz yields
\[
\sum_k\|g(x_k)\|^2<\infty .
\tag{4}
\]
Consequently every cluster tensor is feasible.

The boundedness of $D(\pi^*\|\pi_k)$ implies that every coordinate in $S$ stays bounded away from zero: each term with positive $\pi^*_s$ has a finite lower bound since $\pi_k(s)\le1$, and any vanishing coordinate of this kind would make the sum diverge. For every feasible tensor $\pi$, multiplicative scaling and the equal marginal constraints give
\[
D(\pi\|\pi_k)-D(\pi^*\|\pi_k)=J(\pi)-J(\pi^*).
\tag{5}
\]
Here the positive initial multiplicative scaling contributes a constant on the feasible set and the same formula with $A$ holds. Apply (5) with $\pi$ a cluster tensor and take its convergent subsequence. Its two divergences converge, since all coordinates in $S$ remain bounded away from zero and feasible tensors vanish outside $S$. The left side tends to $-D(\pi^*\|\pi)$ whereas the right side is nonnegative. Thus every cluster tensor equals $\pi^*$; all sweeps and intermediate tensors converge to $\pi^*$.

Put $U=\mathrm{span}\{b_s:s\in S\}$, $K=U^\perp$, with orthogonal projections $P_U,P_K$. The map from $U$ to the active log entries $(b_s^T x)_{s\in S}$ is injective. Their convergence therefore implies
\[
P_Ux_k\longrightarrow x^*_U,\quad
e_k=P_Ux_k-x^*_U\longrightarrow0,\quad
\pi^*_s=A_s e^{b_s^T x^*_U}\quad(s\in S).
\tag{6}
\]
Also $r\in U$. For each $s\notin S$ let $v_s=-P_Kb_s$. By (6) and vanishing of its mass, 
\[
v_s^T P_Kx_k\longrightarrow+\infty.
\tag{7}
\]
When $E\setminus S$ is nonempty, there consequently exists a single $\xi\in K$ such that $\xi^Tv_s\ge1$ for every off-support index; take a sufficiently late projected iterate. In particular no $v_s$ vanishes. Since
\[
P_Kg(x_k)=-\sum_{s\notin S}\pi_k(s)v_s,
\]
the separator implies
\[
\mu_k\le \|\xi\|\,\|g(x_k)\|.
\tag{8}
\]
If $S=E$, set $\mu_k=0$ throughout.

Define
\[
H=\sum_{s\in S}\pi^*_s b_s b_s^T,\qquad
g_{\rm off,k}=\sum_{s\notin S}\pi_k(s)b_s.
\]
Then $\ker H=K$ and $H$ is strictly positive definite on $U$. Expanding the active exponential terms at $x^*_U$ gives
\[
g(x_k)=He_k+g_{\rm off,k}+O(\|e_k\|^2),\qquad
\|g_{\rm off,k}\|\le C\mu_k.
\tag{9}
\]
Invertibility on $U$, smallness of $e_k$, and (4), (8) now give
\[
\|e_k\|\le C(\|g(x_k)\|+\mu_k),\qquad
\sum_k(\|e_k\|^2+\mu_k^2)<\infty.
\tag{10}
\]

## 3. The full-sweep Gauss–Seidel expansion

Let $D_a=\operatorname{diag}(r^{(a)})$ and $D=\operatorname{diag}(D_1,\ldots,D_d)$. Because each active index has exactly one selected coordinate per block and $\pi^*$ has the desired marginals, $H_{aa}=D_a$. Let
\[
B=D+H_{\text{strictly lower block part}}.
\]
This is invertible and
\[
B+B^T=H+D.
\tag{11}
\]

Let $\delta_{a,k}$ be the log-potential change on axis $a$ during sweep $k$, and concatenate them as $\delta_k=x_{k+1}-x_k$. Every updated marginal tends to its positive target, so each change tends to zero. Writing the marginal gradient just before axis $a$ as $g_a^{a-1}$, the exact log update gives
\[
D_a\delta_{a,k}=-g_a^{a-1}+O(\|g_a^{a-1}\|^2).
\tag{12}
\]
Throughout one late sweep the gradients are uniformly Lipschitz in the potentials along the short segments traversed, since the Hessian of (2) is a finite sum of bounded mass times fixed rank-one matrices. Starting from the bound $g(x_k)=O(\|e_k\|+\mu_k)$ in (9), and using (12) successively over finitely many blocks, we get
\[
\sum_a\|\delta_{a,k}\|=O(\|e_k\|+\mu_k).
\tag{13}
\]
For clarity, the inductive estimate for $g_a^{a-1}$ is a constant times $\|e_k\|+\mu_k+\sum_{j<a}\|\delta_{j,k}\|$; there are only $d$ steps.

Expansion of the active part of the gradient at (6) through the previous block changes gives
\[
g_a^{a-1}=(He_k+g_{\rm off,k})_a+
\sum_{j<a}H_{aj}\delta_{j,k}
+O((\|e_k\|+\mu_k)^2).
\]
The off-support term changes only by $O(\mu_k\sum_{j<a}\|\delta_{j,k}\|)$, by positivity and the exponential formula. Inserting (12), we obtain the joint sweep formula
\[
B\delta_k=-He_k-g_{\rm off,k}+\varepsilon_k,\qquad
\|\varepsilon_k\|\le C(\|e_k\|+\mu_k)^2.
\tag{14}
\]
By (10), the error vectors in (14) are absolutely summable. The essential point is that the lower block triangular matrix is not assumed symmetric.

## 4. Oblique projection: exact inverse-linear mass decay

Assume now that $S\ne E$. Let $C=P_KB|_K$ be the compression of $B$ to $K$. For $z\in K$,
\[
2z^TCz=z^T(H+D)z=z^TDz.
\]
Hence the symmetric part of $C$ is positive definite and $C$ is invertible. The symmetric part of $C^{-1}$ is also positive definite, since for $v=Cz$ one has $v^TC^{-1}v=z^TCz>0$ if $v\ne0$.

Define the oblique slow potential
\[
u_k=C^{-1}P_KB(x_k-x^*_U)
=P_Kx_k+C^{-1}P_KBe_k .
\tag{15}
\]
It differs from $P_Kx_k$ by a vector tending to zero. Project (14), observing $P_KHe_k=0$ and $P_Kg_{\rm off,k}=-\sum_{s\notin S}\pi_k(s)v_s$. This gives
\[
u_{k+1}=u_k+C^{-1}\sum_{s\notin S}\pi_k(s)v_s+\widetilde\varepsilon_k,
\qquad
\sum_k\|\widetilde\varepsilon_k\|<\infty .
\tag{16}
\]
Here $\widetilde\varepsilon_k=C^{-1}P_K\varepsilon_k$. Equations (2), (6), and (15) show that
\[
\pi_k(s)=a_s(k)e^{-v_s^Tu_k},\qquad a_s(k)\to a_s>0
\]
for every off-support $s$; the coefficient consists of $A_s$ times the exponential of its active potential and the vanishing difference between the orthogonal and oblique projections.

Set $E_k=\sum_{j<k}\widetilde\varepsilon_j$ and $z_k=u_k-E_k$. This subtracts the summable error exactly, changing the coefficients to $\widehat a_s(k)=a_s(k)e^{-v_s^TE_k}$, still convergent to positive $\widehat a_s$. Let
\[
F(z)=\sum_{s\notin S}\widehat a_s e^{-v_s^Tz}.
\]
Along the iterates $F_k=F(z_k)\to0$, and $\mu_k/F_k\to1$ because each actual coefficient divided by its limiting coefficient tends to one on a fixed finite set. Formula (16) is now
\[
z_{k+1}-z_k=C^{-1}(-\nabla F(z_k)+o(F_k)).
\tag{17}
\]
Indeed the difference of limiting and actual coefficient-weighted sums of $v_s$ is $o(F_k)$, uniformly along the iterates. The separator from (7) implies
\[
F_k/\|\xi\|\le\|\nabla F(z_k)\|\le C_0F_k .
\tag{18}
\]
In particular the step in (17) is $O(F_k)$. The Hessian of $F$ along its step segment is $O(F_k)$, because each exponential changes by a factor $\exp(O(F_k))$. Taylor's theorem and positivity of the symmetric part of $C^{-1}$ imply
\[
F_{k+1}-F_k
=-\nabla F(z_k)^TC^{-1}\nabla F(z_k)
+o(F_k^2)+O(F_k^3)
\le-c F_k^2
\tag{19}
\]
eventually for some $c>0$. Also the same Taylor expansion gives
\[
|F_{k+1}-F_k|\le C_1F_k^2.
\tag{20}
\]
For sufficiently large $k$, (20) entails $F_{k+1}\ge F_k/2$. Taking reciprocals in (19), (20) yields
\[
c\le\frac1{F_{k+1}}-\frac1{F_k}\le2C_1 .
\]
Summing establishes
\[
F_k\asymp 1/k,\qquad \mu_k\asymp1/k .
\tag{21}
\]
This step applies despite the non-symmetric preconditioning. No symmetric gradient-flow or multi-marginal max-margin direction is asserted.

## 5. Fast active quotient and conclusion

Consider the linear sweep map $\mathcal A=I-B^{-1}H$. This is exactly block Gauss–Seidel for the quadratic $Q(y)=y^THy/2$: on axis $a$ it changes the block by $-D_a^{-1}(\partial_a Q)$, the exact minimizer with other blocks held fixed. Each such change decreases $Q$ by
\[
\tfrac12(\partial_a Q)^TD_a^{-1}(\partial_a Q).
\]
Equality over a complete sweep means equality at every block step, so no block changes and every component of the initial gradient $Hy$ was zero. On $U$, equipped with norm $\|e\|_H=(e^THe)^{1/2}$, the projected map $P_U\mathcal A|_U$ therefore strictly contracts the norm of every nonzero vector. Projection does not change the quadratic energy since $K=\ker H$. Compactness of the unit sphere in $U$ gives a uniform factor $\theta<1$. (The space $U$ is nonzero since some active probability is positive.)

Project (14) onto $U$ after multiplying by $B^{-1}$. With (9), this gives
\[
e_{k+1}=P_U\mathcal A e_k-P_UB^{-1}g_{\rm off,k}
+O((\|e_k\|+\mu_k)^2).
\]
All fixed-dimensional norms on $U$ are equivalent. Since both $e_k$ and $\mu_k$ tend to zero, absorbing the quadratic terms gives eventually
\[
\|e_{k+1}\|_H\le\theta'\|e_k\|_H+C_2\mu_k,\qquad \theta'<1.
\tag{22}
\]
If $S=E$, the forcing term vanishes and exponential convergence follows. Otherwise (21) and geometric convolution in (22) yield $\|e_k\|=O(1/k)$: split the convolution into indices below $k/2$, whose geometric weights are exponentially small, and those at least $k/2$, whose forcing is $O(1/k)$.

On $S$, the exact active relation is $\pi_k(s)=\pi_s^*\exp(b_s^Te_k)$. Thus the full tensor error is at most $C\|e_k\|+\mu_k$ and at least $\mu_k$. Every marginal error is bounded above by the full tensor error; the sum of marginal errors is bounded below by a constant times $\mu_k$ via (8). All intermediate log changes are $O(\|e_k\|+\mu_k)$ by (13), so the same bounds apply there, and the off-support mass changes at most by a factor $\exp(O(\|e_k\|+\mu_k))$. The lower separation argument applies at every intermediate step without alteration.

Finally, at every probability tensor in the boundary regime, expand the reverse relative entropy around the positive active entries:
\[
D(\pi^*\|\pi_k)
=-\sum_{s\in S}(\pi_k(s)-\pi^*_s)+
O\left(\sum_{s\in S}(\pi_k(s)-\pi_s^*)^2\right)
=\mu_k+O(k^{-2}).
\]
The mass identity uses total probability one. If $S=E$ the same expansion gives exponential convergence. This proves the theorem.

## 6. Exact nonempty boundary example and diagnostic

Take three binary axes with support
\[
E=\{(0,0,0),(1,1,1),(0,0,1)\}
\]
and all target marginals $(1/2,1/2)$. The unique feasible coupling puts mass $1/2$ on each diagonal entry and zero on the third entry. At the end of a sweep (after axis 3), denote the third entry by $t_k$. Then the entries are $(1/2,1/2-t_k,t_k)$. Axis 1 changes them to
\[
\left(\frac{1}{2(1+2t_k)},\frac12,\frac{t_k}{1+2t_k}\right).
\]
Axis 2 is identical on this support and so makes no change. Axis 3 then restores the first entry to $1/2$ and gives
\[
t_{k+1}=\frac{t_k}{1+4t_k},\qquad
t_k^{-1}=t_0^{-1}+4k .
\]
In this exact example the tensor $\ell^1$ error equals $2t_k$, the total marginal $\ell^1$ error equals $4t_k$, and $D(\pi^*\|\pi_k)=\frac12\log(1/(1-2t_k))\sim t_k$. The constants corroborate the sharp general rates.

## References

[W] Guillaume Wang, *Sharp O(1/k) convergence rate for the Sinkhorn algorithm via a local analysis*, arXiv:2606.28973v1, §4 Conclusion. https://arxiv.org/abs/2606.28973

[C] Guillaume Carlier, *On the Linear Convergence of the Multimarginal Sinkhorn Algorithm*, SIAM Journal on Optimization 32 (2022), DOI 10.1137/21M1410634. Author manuscript https://www.ceremade.dauphine.fr/~carlier/linear-sinkhorn.pdf .

