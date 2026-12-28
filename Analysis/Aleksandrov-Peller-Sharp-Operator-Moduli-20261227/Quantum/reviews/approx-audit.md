# Independent review of the general compression search

28 December 2026. Reviewed `approximate.tex` (16,388 bytes) with `check-approximate.tex`, `search.tex`, Liu Theorem 1 and Zhang v2 Theorems 2.1 and 5.1, §3 and Corollary 6.2. I found no blocking mathematical error. This is a proof review with supporting finite tests.

## Clarifications

* In the projection lemma specify $\lambda>0$, with only $\lambda^2$ needed as input. When finding a vacant closed interval, check endpoint nullities as well as the inertia change.
* Choose a rational fallback decoder state such as $I_k/k$ for the exact output. Specify that a zero loss terminates before taking reciprocals. For Zhang's channel comparison include $e\ge2$ and square Kraus matrices.
* The final example extends to every nonnegative integer $r_0$ with $F(r_0)<D_0$, where $F(r)=\max_{0\le d\le k}d(2r-d)$, $D_0=e^2+1$, and $n=D_0k-r_0$. If $D=D_0-m$ and $r_D=r_0-km>0$, then $F(r_D)\le F(r_0)-km<D$, since $F$ increases by at least one per integer step. For $r_D\le0$ the condition is immediate. As $r_0\le F(r_0)<D_0$, Zhang §3 attains $\lceil n/D_0\rceil=k$ throughout this range.

## Proof checks

* For the graph estimate, the unconstrained maximum in $y$ occurs at $t+t/(2m-2)\le t+h$ for $m=5k$. The complement bound uses $\|A_+^{1/2}J_m^*\|^2\le t+h$. Zero eigenvalues below the cut cause no inverse. Rational congruence, powering after denominator clearing and a Gram projection give polynomial bit lengths.
* The two equations have at most $2Dkd+d^2$ real constraints because $PB^*Z$ is Hermitian. The surplus is $D-d(2(Dk-n)-d)$. Orthogonality forces $Y\ne0$ and gives $\|E\|_F^2\le2\|G\|_F^2\|Y\|_F^2/\lambda^2$. The omitted trace costs at most $kf/4$. The weighted second variation is bounded by $(d/2-3k/2) f\|Y\|_F^2\le-d f\|Y\|_F^2$.
* The gradient branch has coefficient $-(256-65)/4096<-1/32$ before dividing by the fourth power of the trial norm. The curvature branch leaves at most $-3f^2/(64\mu)$ before this division. Rounding consumes at most $\delta^3/(2^{21}\mu^2)$. Reciprocal growth gives the stated step count. Solves start anew from rounded data and require no irrational basis.
* $K_X$ and $K$ both vanish on $\ker\Lambda\otimes\mathbb C^k$ by positivity and the congruence. Summing the scalar square-root bound on the orthonormal family $v_a\otimes z$ costs only $\sqrt{\operatorname{rank}\Lambda}$. Substituting $\mu=2$ and $\delta=\epsilon^2/(32s_0k^2)$ gives the stated $2^{32}$ constant. Rational support and inverse-square-root evaluation in `search.tex` work for arbitrary $k$.

## Finite checks

`python -B check_approximate.py` passed the exact graph and both exact descent cases, and 40 numerical channel tests. A separate NumPy check (seed 938521) used 50 examples with dense redundant Kraus mixtures and $X^*X$ eigenvalues from $0.6/k$ to $1.4/k$ for $2\le k\le5$. Both norm bounds held. The largest Frobenius discrepancy between the direct polar output and the cross-term identity was $3.3\times10^{-15}$ or less.
