# Exact tail criterion for the classical branching-selection speed correction

## Abstract and theorem

In a discrete-time branching-selection walk each parent independently produces a copy of a finite nonempty displacement family \((X_i)_{i=1}^J\), and the \(N\) rightmost children survive. Within-family dependence is arbitrary. Assume \(1<\mathbb EJ<\infty\), and let \(\psi(t)=\log\mathbb E\sum_i e^{tX_i}\) be finite near a positive tilt \(\theta\) with \(\psi(\theta)=\theta\psi'(\theta)\). Define
\[
v=\psi'(\theta),\quad Y_i=\theta(v-X_i),\quad B=\sum_i e^{-Y_i},\qquad
Q(F)=\mathbb E\sum_i e^{-Y_i}F(\text{family},i).
\]
Then \(\mathbb EB=1,\ QY=0\), and \(Q\) has a two-sided exponential moment in the marked \(Y\). Suppose \(\sigma^2=QY^2>0\) and \(\mathbb E[((\max_i X_i)^-)^2]<\infty\). Let \(v_N\) be the rightmost speed and \(K=\pi^2\sigma^2/2\). The exact leading law is
\[
\theta(v-v_N)\sim K/(\log N)^2
\quad\Longleftrightarrow\quad
Q(\log B>t)=o(t^{-2}).
\]
The sufficiency direction is [Mallein, Theorem 1.1](https://arxiv.org/abs/1503.03762); the new converse only requires the first negative moment of the best displacement. No sibling or count independence, lattice convention, or factorial moment is used.

## Exact truncation and the mass penalty

Keep only the \(N\) largest displacements within each family (all if fewer), breaking ties by index. The selected locations are unchanged because each rejected child has \(N\) siblings at least as far right; ties do not affect the location multiset, and future families are independent. Write \(B_N\) for the retained mass, \(q_N=\mathbb E(B-B_N)\) and \(m_N=1-q_N\). For any \(M>0\),
\[
(1-e^{-M})Q(\log B\ge\log N+2M)-Q(Y<-M)
\ \le q_N\le\
Q(\log B\ge\log N-M)+Q(Y>M).
\tag{1}
\]
Below the upper mass threshold fewer than \(N\) children have \(Y\le M\), so they are retained. Above the lower-bound mass threshold the retained weights with \(Y\ge-M\) total at most \(Ne^M\le Be^{-M}\); charge the rest of the retained mass to \(Q(Y<-M)\). This inequality is pointwise in each family before averaging. Also
\[
\theta(v-v_N)\ge -\log m_N.
\tag{2}
\]
Indeed, in the frame of speed \(\theta v\), the expected total exponential mass of the unselected walk with truncated families is \(Nm_N^j\) at generation \(j\); exponential Markov and Borel–Cantelli give (2) for the selected maximum. The deterministic speed and its convergence in mean follow by rank-indexed subadditivity as in [4238](../4238-unbounded-light-tail-upper/theorem.md). The one-generation upper step is integrable by the exponential moment (fixed \(N\)), and one frontmost parent's best child bounds the expected growth below by a linear function, using only the assumed first negative moment in this part.

## A uniform strip estimate in the changing truncated law

Write \(W=\log N+3\log\log N\). Along any sequence for which \(q_N=O(W^{-2})\), we prove
\[
\theta(v-v_N)\ge K/W^2-\log m_N-O(W^{-3}).
\tag{3}
\]
Let \(w=W\), and let \(Q_N\) be the marked law conditioned on a retained mark, with cumulant \(\chi_N(s)=\log Q_N e^{sY}\), mean \(\mu_N\), variance \(\sigma_N^2\). Because \(q_N\to0\) by monotone convergence, \(Q_N\) converges to \(Q\) also against tests dominated by a sufficiently small exponential in \(|Y|\) (use Hölder on deleted marks). Splitting removed moments of orders \(j=1,2\) at a large constant times \(\log(1/q_N)\) gives removed moments \(O(q_N\log^j(1/q_N))\) by exponential tails. Hence \(\mu_N=O(q_N\log(1/q_N))\), \(\sigma_N^2-\sigma^2=O(q_N\log^2(1/q_N))\), with zero error for \(q_N=0\). The cumulant derivatives on a small fixed neighborhood are uniformly bounded and its variance is uniformly positive.

For a fixed pad \(d>0\), choose
\[
r=\pi/(w+2d),\qquad a=\sigma_N^2r^2/2-\log m_N-C_1w^{-4}\log^2 w .
\]
The local solution \(\chi_N'(s)=a\) has \(s=O(w^{-2}\log w)\). Tilt \(Q_N\) by \(e^{sY-\chi_N(s)}\) to obtain \(\widetilde Q_N\); its \(Z=Y-a\) has mean zero and variance \(\sigma_N^2+O(|s|)\). Expected retained offspring measure of \(Z\) is \(e^{\gamma+(1-s)Z}\,d\widetilde Q_N\), with \(\gamma=\log m_N+a+\chi_N(s)-sa=\log m_N+a+O(s^2)\). There exists \(\zeta=O(r^2)\) such that \(\widetilde Q_N[e^{\zeta Z}\sin(rZ)]=0\). The expression at \(\zeta=0\) is \(O(r^3)\) by centering, and its derivative for \(|\zeta|\le C r^2\) is \(r[\operatorname{Var}(Z)+O(r^2)]\), uniformly by exponential moments. The real eigenvalue
\[
\ell=\widetilde Q_N[e^{\zeta Z}\cos(rZ)]=1-\sigma_N^2r^2/2+O(r^4+|s|r^2)
\]
follows by Taylor expansion, centering removing the term \(\zeta\widetilde Q_N Z\). Thus \(e^\gamma\ell\le1\) when \(C_1\) is large. Set \(\kappa=1-s-\zeta=1+O(w^{-2}\log w)\).

To check the strip estimate uniformly, define
\[
u(x)=\sin(r(x+d))/r-e^{-\eta(x+d)}-e^{-\eta(w+d-x)} .
\]
Set \(f=1\) on \(x<0\), \(f=e^{-\kappa x}u(x)/u(0)\) on \([0,w]\), and \(f=0\) on \(x>w\). Write \(G(x)=u(0)e^{\kappa x}f(x)\). For the normalized linear operator \(L g(x)=\widetilde Q_N[e^{\zeta Z}g(x+Z)]\), the sine part is an exact eigenfunction with eigenvalue \(\ell\). Fix \(\eta>0\) sufficiently small in the common exponential neighborhood. By strict Jensen for the limiting centered nondegenerate marked displacement and convergence of these exponential means, the two negative exponentials give slack at least
\[
c_\eta e^{-\eta d}(e^{-\eta x}+e^{-\eta(w-x)})
\]
in \(Lu\le\ell u\) uniformly on \([0,w]\). On the pad \([-d/2,w+d/2]\), \(u\ge d/\pi-2e^{-\eta d/2}\) and \(|u'|\le1+2\eta e^{-\eta d/2}\). For fixed large \(d\), \((\log u)'<\kappa\), so \(0\le f\le1\) and \(G\le u\) throughout that pad. Off the pad, on a landing event from \(x\in[0,w]\), positive clipping error is bounded by \(C(1+d+|Z|+e^{\eta|Z|})\); the landing on the left requires \(|Z|>x+d/2\) and on the right \(|Z|>w-x+d/2\). The error after applying \(L\) is bounded by \(C(1+d)e^{-a_0d/2}(e^{-a_0x}+e^{-a_0(w-x)})\) for a fixed \(a_0>2\eta\) by choosing \(\eta\) small enough within the exponential neighborhood. Increasing the fixed pad absorbs this in the Jensen slack. Thus \(LG\le\ell u\) on \([0,w]\).

Let \(\mathcal T f(x)=\mathbb E[1-\prod_{\mathrm{ret}}(1-f(x+Z_i))]\). Bounding the union by the sum gives \(\mathcal T f(x)\le e^{\gamma-\kappa x}LG(x)/u(0)\le f(x)\) on the strip; to its left the inequality is automatic. On the right, \(G(y)\le C_d(1+w-y)\) when \(y\le w\) (use the reflected sine bound on the strip and the bounded continuation on the far left). \(G(y)=0\) for \(y>w\). For \(x>w\), a contributing displacement has \(w-(x+Z)\le|Z|\), yielding \(\mathcal T f(x)\le C_d e^{-\kappa x}\) by the uniform exponential moments. Because \(w|\kappa-1|=o(1)\), the integrated positive leakage is \(O(e^{-w})\), uniformly.

For a configuration \(z\) in the frame of speed \(\theta v-a\), the functional
\[
\mathcal A(z)=\int_{\mathbb R}\!\left[1-\prod_i(1-f(t-z_i))-\mathbf1_{\{t<0\}}\right]dt
\]
lies between \(\max_i z_i\) and \(\max_i z_i+w\). Conditional parental independence reduces the first term after reproduction to a product with \(\mathcal T f(t-z_i)\); telescoping and \(0\le f,\mathcal T f\le1\) bound the integral's expected increment by \(CN e^{-w}\). Selection can only decrease it, by deleting factors. Integrability follows from the step bounds for speed existence. Iterate, divide by the number of generations, and use mean speed convergence to obtain \(\theta(v-v_N)\ge a-CN e^{-w}\). Now \(Ne^{-W}=O(W^{-3})\); the variance, pad, and centering errors give \(a=K/W^2-\log m_N-O(W^{-3})\), proving (3).

## Equivalence and quantitative consequences

If the tail is not \(o(t^{-2})\), choose \(t_j\to\infty\) with \(t_j^2 Q(\log B>t_j)\) bounded below away from zero. In (1) let \(M_j=C\log t_j\), \(N_j=\lfloor e^{t_j-2M_j}\rfloor\), and take \(C\) large. Then \(q_{N_j}(\log N_j)^2\) is bounded away from zero. If it is unbounded use (2) on a subsequence; otherwise use (3), noting \(W/\log N\to1\). Either way the classical coefficient is impossible.

For sufficiency use [Mallein, Theorem 1.1 and Eq. (1.9), arXiv:1503.03762v2](https://arxiv.org/pdf/1503.03762) with centered boundary displacements \(\ell_i=-Y_i\), Gaussian domain of attraction and its Brownian strip constant \(K\) in the \(\theta\)-scaled coordinates. His condition (1.9) in these coordinates is \(t^2Q(\log B+Y>t)\to0\), equivalent to the stated tail by comparing on \(|Y|\le t/4\) and charging the exponentially rare complement. The absolute square of the best boundary child is integrable by the assumed negative square moment and the positive exponential tail of the best \(X_i\); the other hypotheses follow from the finite nonempty families, critical tilt and positive finite marked variance.

If \(Q(\log B>t)\sim c t^{-p}\) with \(c,p>0\), then (1) with \(M=C\log\log N\) gives \(q_N\sim c(\log N)^{-p}\); either strict or weak thresholds give the same equivalent by monotonicity and squeezing at \(1\pm\epsilon\) times \(t\). Therefore:
- for \(p<2\), the scaled deficit is at least \((c+o(1))(\log N)^{-p}\);
- for \(p=2\), its leading coefficient is at least \(K+c\);
- for \(2<p<3\), with \(U_N=\sqrt{K/[\theta(v-v_N)]}\), (3) gives \(\liminf (W-U_N)/W^{3-p}\ge c/(2K)\) by expanding \((1+cW^{2-p}/K+o(W^{2-p}))^{-1/2}\).

These are one-sided rates, not matching asymptotics. This concerns the leading speed law, not the separate criterion for bounded error at the \(\log\log N\) scale in [4255](../4255-additive-family-moment-classification/theorem.md).

**Verification and priority.** Independent internal reconstruction checked exact truncation, weighted convergence and the uniform pad, the conditional speed functional, and the primary-source assumptions. A supplementary exhaustive integer replay of (1) passed 2,636,720 comparisons. The primary-source check on December 21, 2026 identified Mallein's sufficiency and the earlier branching-selection speed literature; no priority assertion. Not externally peer reviewed.
