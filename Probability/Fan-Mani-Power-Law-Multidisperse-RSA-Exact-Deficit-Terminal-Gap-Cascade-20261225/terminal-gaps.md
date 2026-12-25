# All terminal-gap observables and particle-count limits for power-law multidisperse RSA

**Private additive companion, candidate pending independent audit.** This is one coherent extension of the saturation-deficit theorem, not an additional claim to resolve a different named conjecture. No priority assertion until the exact prior gate is complete. Source: Roger Fan and Nitya Mani, *Multidisperse Random Sequential Adsorption and Generalizations*, arXiv:2403.14051, current §6 Theorem 6.2 and Remark 6.3, https://arxiv.org/abs/2403.14051; earlier author-hosted manuscript https://math.mit.edu/research/highschool/primes/materials/2023/Fan-Mani.pdf (Theorem 6.3 and Remark 6.5 there). Current arXiv Lemma 6.3.1 gives the exact normalized mean recursion. The source's exponent is credited. Companion depends on the independently frozen proof of sharp mean and cascade limit for total empty length; we reproduce essential arguments for all bounded terminal rewards, including the new small-child singularity and all-moment bound. Indexed search on December 25, 2026 found only the source and related distinct models, not an identical joint terminal-gap profile. Direct WRS exact ID and title/full-text keyword searches returned zero matching records among 12,447 works. This is provisional.

## 1. The theorem
Fix \(\beta>0\). On \([0,x]\) the random sequential adsorption model chooses successive attempted lengths with density proportional to \((\ell-1)^{\beta-1}\) on \(1<\ell<x\); left endpoints are uniform and an attempted segment is accepted only if entirely inside the interval and disjoint from previously accepted segments. At saturation every residual gap has length at most one. Let \(N_x\) be the number of accepted rods, \(G_{x,1},\ldots,G_{x,N_x+1}\) the intervening and boundary gap lengths, and
\[
\mathcal M_x=\sum_{i=1}^{N_x+1}\delta_{G_{x,i}}
\]
the finite terminal-gap counting measure on \([0,1]\). For the continuous model a gap equal to zero or one occurs with probability zero for \(x>1\), but there is no need to exclude such endpoints in the definition.

Let \(0<\theta<1\) solve \(2\Gamma(\theta+1)\Gamma(\beta+2)/\Gamma(\theta+\beta+2)=1\). There is a deterministic finite measure \(\rho_\beta\) on \([0,1]\), equivalent to Lebesgue measure (same null sets), with finite strictly positive mass. There is a nonconstant strictly positive mean-one random variable \(W_\beta\) with every positive integer moment, exactly the cascade associated with the iid binary Dirichlet(1,1,\(\beta\)) splits. Then for every bounded Borel \(\phi:[0,1]\to\mathbb R\), on one common recursive coupling and for every finite \(p\ge1\),
\[
x^{-\theta}\langle\mathcal M_x,\phi\rangle
\longrightarrow W_\beta\int_{[0,1]}\phi\,d\rho_\beta\quad\text{in }L^p. \tag{1}
\]
The assertion holds jointly for every finite list of such tests (by the triangle inequality). Consequently
\[
x^{-\theta}N_x\to W_\beta\rho_\beta([0,1]),\qquad
x^{-\theta} S_x\to W_\beta\int_0^1 y\,d\rho_\beta(y)
\]
jointly in every finite \(L^p\), where \(S_x=\sum G_{x,i}\) is total saturation empty length. All mixed positive integer moments of the normalized pair, and of finite lists of bounded terminal rewards, converge. The normalized random measures \(x^{-\theta}\mathcal M_x\) converge weakly in probability to \(W_\beta\rho_\beta\). The empirical probability measures \(\mathcal M_x/(N_x+1)\) converge weakly in probability to the deterministic probability measure \(\rho_\beta/\rho_\beta([0,1])\). For each fixed bounded Borel test its average over terminal gaps converges to that deterministic limit in every finite \(L^p\). In particular the mean residual length per accepted rod tends in probability to the positive number \(\int y\,d\rho_\beta/\rho_\beta([0,1])\), strictly between zero and one. This is not total variation convergence of empirical measures, and no simultaneous convergence over all Borel tests is claimed.

## 2. Recursion and uniform moment bounds despite small gaps
For independent split vectors \((U,V,Z)\sim\operatorname{Dirichlet}(1,1,\beta)\) at every binary node, child sizes from parent size \(x>1\) are \((x-1)U,(x-1)V\). This follows by conditioning the first successful trial on its length and position; after that the independent Poisson trial restrictions to the surviving disjoint intervals give independent descendants. The total number of internal nodes is \(\le\lfloor x\rfloor\), so the tree terminates. Every terminal node contributes its own size as an atom. A full finite binary tree has one more leaf than internal nodes, giving the stated number of gaps exactly. For \(0\le x\le1\) use the single terminal atom \(\delta_x\), including at zero (this deterministic convention is irrelevant for \(x>1\), whose children are positive almost surely).

Write \(A_\phi(x)=\langle\mathcal M_x,\phi\rangle\), \(m_\phi(x)=\mathbb E A_\phi(x)\). Then for \(x>1\)
\[
A_\phi(x)=A_{\phi,0}((x-1)U)+A_{\phi,1}((x-1)V), \tag{2}
\]
with independent subtree randomness conditional on the split, and \(A_\phi(x)=\phi(x)\) for \(x\le1\). It is not correct to assume \(\phi(x)/x^\theta\) bounded as \(x\downarrow0\). We therefore normalize separately.

The marginal \(U\) has density \((\beta+1)(1-u)^\beta\). Since \(\theta>0\), \(\mathbb E U^{\theta-1}<\infty\). Choose \(a>0\) so \(2a\mathbb E U^{\theta-1}\le1\), and set \(\widetilde D_\phi(x)=A_\phi(x)/(x+a)^\theta\) for all \(x\ge0\). For \(x>1\), concavity of \(z^\theta\) on the positive half-line gives pointwise, with tangent at \(xU>0\),
\[
((x-1)U+a)^\theta
\le (xU)^\theta+\theta (xU)^{\theta-1}(a-U).
\]
Taking twice the expectation, using \(2\mathbb EU^\theta=1\),
\[
2\mathbb E[((x-1)U+a)^\theta]
\le x^\theta+\theta x^{\theta-1}(2a\mathbb EU^{\theta-1}-1)
\le x^\theta\le(x+a)^\theta. \tag{3}
\]
For \(\phi\equiv1\), the bounded initial reward \((x+a)^{-\theta}\le a^{-\theta}\) and induction on intervals of unit length in (2),(3) give \(\sup_x \mathbb E\widetilde D_1(x)\le a^{-\theta}\). Absolute values of any bounded signed test are dominated by \(\|\phi\|_\infty A_1\).

For integer \(r\ge2\), the coefficient of the highest moment in the binomial expansion of \(\widetilde D_1(x)^r\) is
\[
a_r(x)=2\mathbb E\left[\frac{(x-1)U+a}{x+a}\right]^{r\theta}
\to a_r=2\mathbb EU^{r\theta}<1,
\]
by bounded convergence. Each child weight is at most one. For \(x\ge x_r\) this is at most \(b_r=(1+a_r)/2<1\). The other terms are uniformly bounded by induction over all lower moments and conditional independence in (2), yielding \(K_r<\infty\). For \(x\le x_r\) the deterministic number of leaves is at most \(\lfloor x_r\rfloor+1\), so the normalized moment is bounded there. Induction over successive unit intervals above \(x_r\) now bounds the \(r\)-th moment by the larger of this initial bound and \(K_r/(1-b_r)\). We obtain, for every integer \(r\ge1\),
\[
\sup_{x\ge0}\mathbb E|\widetilde D_\phi(x)|^r
\le C_r\|\phi\|_\infty^r. \tag{4}
\]
In particular the original normalization \(A_\phi(x)/x^\theta\) for \(x>1\) obeys the same type of uniform estimate, since \((x+a)/x\le1+a\).

## 3. Renewal for every bounded measurable terminal reward
Define the truncated normalized mean
\[
F_\phi(x)=\begin{cases}0,&0<x\le1,\\ m_\phi(x)/x^\theta,&x>1.\end{cases}
\]
This is bounded by (4); truncation is solely for the renewal analysis. Let \(B\) have density \(q(u)=2u^\theta(\beta+1)(1-u)^\beta\) on \((0,1)\), a probability density. Let \(Y=-\log B\), mean \(\mu\in(0,\infty)\); this distribution is nonarithmetic. Write \(H_\phi(x)=\mathbb EF_\phi(xB)\), \(f_\phi(t)=F_\phi(e^t)\). For \(x>1\), splitting (2) into true small terminal children and large descendants yields
\[
F_\phi(x)=(1-1/x)^\theta H_\phi(x-1)+h_\phi(x),\qquad
h_\phi(x)=\frac{2}{x^\theta}\mathbb E[\phi((x-1)U)1_{\{(x-1)U\le1\}}]. \tag{5}
\]
Note \(h_\phi\) is bounded for all \(x>1\) and \(O_\beta(\|\phi\|_\infty x^{-\theta-1})\) for \(x>2\): the marginal density of \(U\) is bounded by \(\beta+1\), and the indicator restricts it to \([0,1/(x-1)]\). The case \(x\downarrow1\) may have no limiting value for arbitrary bounded Borel \(\phi\); no regularity there is assumed.

For \(t\in\mathbb R\), define \(g_\phi(t)=f_\phi(t)-\mathbb Ef_\phi(t-Y)\). For \(t\le0\) this is zero. For \(t>\log2\), by the uniform bound for \(F_\phi\), the scaled density estimate \(\|q_x-q_{x-1}\|_1=O_\beta(1/x)\), where \(q_x(z)=x^{-1}q(z/x)\), gives
\[
|g_\phi(t)|\le C_\beta\|\phi\|_\infty(e^{-t}+e^{-(\theta+1)t})
\le C'_\beta\|\phi\|_\infty e^{-t}.
\]
The scale estimate follows because \(q\) extended by zero is absolutely continuous, zero at both endpoints, and \(\int|q+uq'|<\infty\), so integration of its log-scale derivative gives the bound in \(L^1\). Similarly \(H_\phi\) is continuous for every \(x>0\) despite mere measurability of \(F_\phi\). The term \(h_\phi\) is continuous for every \(x>1\): it integrates the fixed bounded function \(z\mapsto\phi(z)1_{0\le z\le1}\) against the scaled Beta(1,\(\beta+1\)) density, and these densities depend continuously in \(L^1\) on a strictly positive scale. This continuity holds for any integrable density under dilation, e.g. by approximating it in \(L^1\) by a continuous compactly supported function. Therefore \(g_\phi\) is continuous except possibly \(t=0\), bounded on compacts, and has uniform exponential upper tail, so its positive and negative parts are directly Riemann integrable. The compact Riemann criterion allows one discontinuity without assuming a right limit there. The remote interval suprema have uniformly summable exponential bounds for small meshes.

Iterate \(f_\phi=g_\phi+\mathbb Ef_\phi(t-Y)\), using \(f_\phi=0\) on \((-\infty,0]\), to obtain the renewal sum. For each fixed \(t\), the expected number of nonzero terms is finite since \(\sum_j\Pr(Y_1+\cdots+Y_j<t)\le e^{t}\sum_j(\mathbb Ee^{-Y})^j\). The nonarithmetic key renewal theorem gives
\[
F_\phi(x)\to C_\phi:=\frac1\mu\int_{\mathbb R}g_\phi(t)\,dt. \tag{6}
\]
This is an exact linear functional of \(\phi\); it is nonnegative for nonnegative \(\phi\). The uniform bound (4) also proves \(|C_\phi|\le C\|\phi\|_\infty\).

**Strict positivity for nonzero positive-measure rewards.** Suppose \(\phi\ge0\) and \(\int_0^1\phi(y)dy>0\). For every \(x>2\), \(h_\phi(x)>0\), because the continuous scaled marginal density of \(U\) is positive on \((0,1)\). Equation (5) proves \(F_\phi(x)>0\) for all \(x>2\), continuous on \((1,\infty)\). Fix \(K>4\). From (5) we have the inequality \(F_\phi(x)\ge(1-1/x)^\theta\mathbb EF_\phi((x-1)B)\) on \(x>K\). Iterate until the first passage \(\tau\) of the decreasing spine \(X_{j+1}=(X_j-1)B_j\) into \((0,K]\). As sizes decrease by at least one, its stopping time is deterministic bounded for fixed starting \(x\). For any starting \(x>K\), this gives
\[
F_\phi(x)\ge \mathbb E\left[F_\phi(X_\tau)\prod_{j<\tau}(1-1/X_j)^\theta\right].
\]
As in the base proof, with \(p_0=\Pr(B\le1/2)>0\) the expected sum \(\sum_{j<\tau}1/X_j\) is at most \(2/(Kp_0)\) by expected geometric visits in each dyadic shell. At every crossing from \(y>K\), conditional on crossing, the probability that the next state is in \([K/2,K]\) is at least a constant \(\eta>0\). Indeed put \(b=K/(y-1)\); if \(b\ge1\) then \(b/2\le2/3\), giving probability at least \(\Pr(B\ge2/3)\). For \(0<b<1\), the conditional probability is the ratio of \(\int_{1/2}^1 v^\theta(1-bv)^\beta dv\) to \(\int_0^1 v^\theta(1-bv)^\beta dv\), bounded below by \((\theta+1)\int_{1/2}^{3/4}v^\theta(1-v)^\beta dv\). Summing over stopping histories gives the same unconditional lower bound \(\eta\). By Markov, with probability at least \(\eta/2\) both landing in \([K/2,K]\) and \(\sum1/X_j\le4/(Kp_0\eta)\) hold. On this event the product is bounded below by a positive constant via \(\log(1-1/X_j)\ge-2/X_j\), and \(\min_{[K/2,K]}F_\phi>0\). Thus the right side is strictly positively bounded uniformly in starting \(x>K\); (6) gives \(C_\phi>0\).

## 4. Identification of a deterministic Lebesgue-equivalent measure
For every fixed \(x>1\), the expected terminal measure \(\mathbb E\mathcal M_x\) is absolutely continuous w.r.t. Lebesgue measure. For each specified non-root node, conditional on it being generated and its parent's size \(y>1\), its size is a strictly positively scaled continuous Beta variable, independent of the history up to that parent's split. Its event of itself being terminal is just the condition that its size is at most one. Thus the probability that it is a terminal atom in a prescribed Lebesgue-null set is zero; union over the countable binary tree gives the assertion (no zero-sized child occurs). The root itself cannot be terminal for \(x>1\).

Suppose \(\phi_n\to\phi\) Lebesgue-almost everywhere and \(\sup_n\|\phi_n\|_\infty<\infty\) (with the same bound for \(\phi\), up to irrelevant null values). For fixed \(x>1\), the preceding absolute continuity and the deterministic finite bound \(N_x+1\le \lfloor x\rfloor+1\) give \(F_{\phi_n}(x)\to F_\phi(x)\) by bounded convergence. For \(x\le1\) the truncated means are all zero. Consequently \(H_{\phi_n}\to H_\phi\) pointwise by uniform boundedness, and \(g_{\phi_n}\to g_\phi\) pointwise. The compact boundedness and exponential tail of \(g_\phi\) in §3 are uniform in bounded tests. Dominated convergence in (6) yields \(C_{\phi_n}\to C_\phi\).

Define \(\rho_\beta(A)=C_{1_A}\) for Borel sets \(A\). Positivity and linearity prove finite additivity; taking the increasing finite unions of any countable disjoint collection in the preceding convergence proves countable additivity. Thus this is a finite measure. By simple function approximation and bounded convergence, \(C_\phi=\int\phi\,d\rho_\beta\) for every bounded Borel \(\phi\). If \(A\) has Lebesgue measure zero then \(\mathcal M_x(A)=0\) almost surely for every \(x>1\), hence \(\rho_\beta(A)=0\). If \(A\) has positive Lebesgue measure then strict positivity from §3 gives \(\rho_\beta(A)>0\). This proves equivalence and positive finite mass. The end points carry zero mass.

## 5. Joint cascade convergence, including the small child correction
Use the same cascade \(W\) as in the base theorem, the limit of the binary level sums of products of \(U^\theta,V^\theta\). It is mean one, positive almost surely, nonconstant, and has all positive integer moments by the \(r\)-th-moment recursion with \(a_r<1\).

For each \(\phi\) use the bounded-moment truncated random variable
\[
D_\phi(x)=1_{\{x>1\}}A_\phi(x)/x^\theta,
\]
zero at \(x\le1\). For \(x>1\), the exact recursion (2) is
\[
D_\phi(x)= (1-1/x)^\theta[U^\theta D_{\phi,0}((x-1)U)+V^\theta D_{\phi,1}((x-1)V)]+R_\phi(x),
\]
where
\[
R_\phi(x)=x^{-\theta}\big[\phi((x-1)U)1_{(x-1)U\le1}
+\phi((x-1)V)1_{(x-1)V\le1}\big].
\]
Its deterministic magnitude is \(\le2\|\phi\|_\infty x^{-\theta}\), tending to zero even without rare-child probability estimates. This is the required correction for terminal rewards which do not vanish at zero.

Set \(C=C_\phi\), \(e(x)=\mathbb E(D_\phi(x)-CW)^2\), globally bounded by (4) and the cascade moment. The mean difference \(d(x)=\mathbb E D_\phi(x)-C=F_\phi(x)-C\) tends to zero by (6). For the independent subtree copies define
\[
A=U^\theta(D_{\phi,0}((x-1)U)-CW_0')
  +V^\theta(D_{\phi,1}((x-1)V)-CW_1').
\]
Its squared norm satisfies
\[
\mathbb EA^2=2\mathbb E[U^{2\theta}e((x-1)U)]
 +2\mathbb E[U^\theta V^\theta d((x-1)U)d((x-1)V)].
\]
The mixed term tends to zero by bounded convergence since both \(U,V>0\) almost surely. The full difference equals
\((1-1/x)^\theta A+C[(1-1/x)^\theta-1]W+R_\phi(x)\).
The last two terms converge to zero in \(L^2\); the first has bounded \(L^2\) norm. Taking a sequence realizing the global limsup as \(x\to\infty\) and reverse Fatou on the bounded integrands gives \(\limsup e(x)\le a_2\limsup e(x)\), so \(\limsup e(x)=0\). Thus (1) holds in \(L^2\) for every fixed bounded Borel \(\phi\), including signed tests. The uniform higher integer moment estimates (4) and all moments of \(W\) give uniform integrability of every finite power of the difference; convergence in probability then upgrades this to every finite \(L^p\). Joint finite lists follow immediately.

Mixed-moment convergence follows using telescoping differences of finite products and Hölder: choose sufficiently high finite moments for each factor, and use convergence in that higher \(L^p\), while other factors are uniformly bounded there. This explicitly avoids any assumption that the joint law's moments determine it; the common-tree convergence already proves the distributional law.

## 6. Empirical measure and physical scope
For random finite positive measures on the compact interval, weak convergence in probability follows from convergence against a countable dense subset of continuous functions together with convergence of total mass. To make this rigorous use a dense sequence \(\phi_j\) in the unit ball of continuous functions, including the constant one, and metric \(\sum_{j\ge1}2^{-j}\min(1,|\langle\mathcal M-\mathcal N,\phi_j\rangle|)\). This metric induces weak convergence on finite positive measures: convergence in it gives bounded masses via the constant one, then uniform approximation of any continuous test. Finite truncations converge in probability by (1), and the metric tails are uniformly small. Therefore \(x^{-\theta}\mathcal M_x\) converges weakly in probability to \(W\rho_\beta\). Since \(W\rho_\beta([0,1])>0\) almost surely, division by total mass is continuous at the limit; alternatively take the ratio of the converging numerator and denominator for each test. The empirical probability measure then converges weakly in probability to \(\rho_\beta/\rho_\beta([0,1])\). For each fixed bounded Borel test the ratio convergence also holds and is uniformly bounded by its sup norm, giving every finite \(L^p\). Setting \(\phi\equiv1\) and \(\phi(y)=y\) yields the particle count and saturation length conclusions, with \(N_x+1\) differing from \(N_x\) by one only. Since a finite positive measure equivalent to Lebesgue on \([0,1]\) averages \(y\) to a number strictly between zero and one, the deficit per accepted rod has the indicated positive deterministic limit (when \(N_x>0\); for \(x>1\) at saturation it is at least one rod almost surely).

The theorem concerns this idealized one-dimensional interval packing mechanism and its particular continuously distributed power-law length choices, not arbitrary multidisperse laws, kinetics in physical time, two- or three-dimensional packings, or measured material performance. The source's mean-order exponent and prior classical fragmentation work are credited. The distinct content is the exact mean constant for every bounded terminal reward, one common nondegenerate factor, a deterministic terminal profile, and sharp accepted-count/deficit joint law.
