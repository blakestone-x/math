# Exact saturation-deficit limit law in power-law multidisperse random sequential adsorption

**Status:** private candidate, pending independent mathematical and source audit. Priority provisional; exact direct WRS search completed, no matching record found. No experimental or engineering claim.

## 1. Source and result
Roger Fan and Nitya Mani, *Multidisperse Random Sequential Adsorption and Generalizations*, arXiv:2403.14051 (2024), https://arxiv.org/abs/2403.14051. Current arXiv PDF §6 Theorem 6.2; earlier author-hosted manuscript https://math.mit.edu/research/highschool/primes/materials/2023/Fan-Mani.pdf, §6 Theorem 6.3, pp. 24–25: for the length density \(\nu(\ell)=(\ell-1)^{\beta-1}\), \(\ell>1,\beta>0\), their estimate for expected saturation empty length \(S_L\) is \(L^{\theta-\epsilon}\ll \mathbb E S_L\le L^\theta\), every \(\epsilon>0\), where the unique \(0<\theta<1\) satisfies
\[
2\Gamma(\theta+1)\Gamma(\beta+2)/\Gamma(\theta+\beta+2)=1.
\]
Their current Remark 6.3 (earlier Remark 6.5) relates the \(\beta=1\) exponent to Coffman–Mallows–Poonen's different circle model with lengths down to zero. We retain the actual model with minimum length one, and strengthen the existing estimate rather than claim discovery of its exponent. Indexed exact-title and power-law asymptotic searches on December 25, 2026 returned the original manuscript but no matching strengthening. Direct WRS search of 12,447 works for exact source ID 2403.14051, title keywords 'power law multidisperse random sequential adsorption', and full text 'Fan Mani random sequential adsorption cascade' returned zero matches. This is not proof of priority. Classical renewal theory and multiplicative-cascade martingales are credited as methods, not claimed novel.

**Theorem.** Fix \(\beta>0\), and let \(\theta\) be as above. There is a finite strictly positive constant \(C_\beta\) such that
\[
\mathbb E S_L\sim C_\beta L^\theta,\qquad L^{-\theta}S_L\Rightarrow C_\beta W_\beta
\quad(L\to\infty).
\]
The limit has every positive integer moment, all of which converge under this scaling. On one common recursive construction, convergence holds in \(L^p\) for every finite \(p\ge1\). The variable \(W_\beta\) is the mean-one nondegenerate strictly positive multiplicative-cascade martingale limit from the binary split
\((U,V,Z)\sim \operatorname{Dirichlet}(1,1,\beta)\), with edge weights \(U^\theta,V^\theta\). In particular
\[
\mathbb E W_\beta^2=\frac{2\,\mathbb E(UV)^\theta}{1-2\mathbb E U^{2\theta}}
=\frac{2\Gamma(\beta+2)\Gamma(\theta+1)^2/\Gamma(\beta+2+2\theta)}
 {1-2\Gamma(\beta+2)\Gamma(2\theta+1)/\Gamma(\beta+2+2\theta)}.
\]
Thus the saturation deficit has sharp order, a positive leading mean constant, and a nonconstant limiting distribution. This is a mathematical result for the source's idealized one-dimensional adsorption model, not evidence for a specific material or laboratory system.

## 2. Exact first-success recursion and coupling
In an interval of length \(x>1\), the first successful length and left endpoint have joint density proportional to \((\ell-1)^{\beta-1}d\ell\, da\) on \(1<\ell<x,0<a<x-\ell\). Indeed unsuccessful independent trials can be discarded; the first success is a trial conditioned on success. The density normalization is finite and positive for all \(\beta>0\). Set \(a=(x-1)U\), \(x-\ell-a=(x-1)V\), and \(\ell-1=(x-1)Z\); the simplex law is exactly Dirichlet(1,1,\(\beta\)). After the first success, use an independent marked Poisson stream of trials (whose arrival order has the original trial law). The two surviving intervals use disjoint restrictions of that stream: accept only attempts wholly inside each of the two intervals. Attempts spanning an occupied rod cannot succeed, and their rejection has no effect. The restrictions are independent conditional on the first success and have within-interval arrival rates proportional to the original source density. Changing the total attempt rate or its normalization does not change the sequential accepted law. This yields independent recursive descendants.

Put independent split vectors at every vertex of one infinite binary tree. For each initial \(x\), descend according to child sizes \(x_0=(x-1)U,x_1=(x-1)V\) whenever \(x>1\). Stop a branch at size \(0\le x\le1\); it contributes its entire length. Every accepted rod has length \(>1\), so the total number of accepted rods is at most \(\lfloor x\rfloor\); in particular the recursion terminates. Conditional acceptance is certain eventually in any interval \(x>1\); an interval of length precisely one cannot accept any rod under this continuous density. Denote normalized deficit \(D(x)=S_x/x^\theta\) for \(x>0\), \(D(0)=0\). Then
\[
D(x)=\begin{cases}
x^{1-\theta},&0\le x\le1,\\
(1-1/x)^\theta[U^\theta D_0((x-1)U)+V^\theta D_1((x-1)V)],&x>1.
\end{cases} \tag{1}
\]
Descendant functions use independent trees and are independent of \((U,V)\).

The marginal density of \(U\) is \((\beta+1)(1-u)^\beta\) for \(0<u<1\). Write \(a_r=2\mathbb E U^{r\theta}\). Then \(a_1=1\) by the defining equation and \(a_r<1\) for every \(r>1\). Existence/uniqueness of \(\theta\) follows from strict monotonicity in the exponent, endpoint values \(2\) at zero and \(2/(\beta+2)<1\) at one. Taking expectations in (1) and inducting on successive unit intervals shows \(0\le \mathbb E D(x)\le1\). Source Proposition 5.2 likewise yields
\[
m(x)=\frac{2(\beta+1)}{(x-1)^{\beta+1}}\int_0^{x-1}(x-1-y)^\beta m(y)\,dy,\quad x>1,\quad m(y)=\mathbb ES_y.
\]
The earlier author-hosted Lemma 6.5.1 prints an exponent \(\theta+1\) in the size factor for normalized mean. Direct substitution into Proposition 5.2 and (1) instead gives \(\theta\). The current arXiv Lemma 6.3.1 p. 26 already states the correct power θ and exact normalized recursion, duly credited. The order estimate remains valid; this note independently uses the exact recursion, and does not claim a current-source error.

## 3. Positive sharp leading mean via renewal
Let \(F(x)=\mathbb E D(x)\), and \(f(t)=F(e^t)\), \(t\in\mathbb R\). Let \(B\) have the probability density
\[
q(u)=2(\beta+1)u^\theta(1-u)^\beta,\quad 0<u<1,
\]
which integrates to one by \(a_1=1\). Let \(Y=-\log B>0\), \(\mu=\mathbb E Y\in(0,\infty)\). It has a continuous positive density on \((0,\infty)\), hence is nonarithmetic. Set
\[
H(x)=\mathbb E F(xB),\quad
g(t)=f(t)-\mathbb E f(t-Y).
\]
Equation (1) gives
\[
F(x)=(1-1/x)^\theta H(x-1)\quad (x>1). \tag{2}
\]
For \(0<x\le1\), \(F(x)=x^{1-\theta}\). Thus on \(t\le0\),
\(g(t)=[1-\mathbb E B^{1-\theta}]e^{(1-\theta)t}\).

For positive large \(t\), put \(x=e^t>2\). The law of \(xB\) has density \(q_x(z)=x^{-1}q(z/x)\) with \(q\) set to zero outside \((0,1)\). Because \(\beta,\theta>0\), \(q\) is continuous up to both endpoints with zeros there, absolutely continuous on \(\mathbb R\), and \(\int_0^1 |q(u)+u q'(u)|du<\infty\). Differentiating in log scale in \(L^1\) (or integrating the pointwise derivative and using Fubini, the endpoint jumps being zero) gives
\[
\|q_x-q_{x-1}\|_1\le \Big(\int|q+uq'|\Big)\log(x/(x-1))=O(x^{-1}).
\]
As \(0\le F\le1\), \(H\) is continuous on \((0,\infty)\) by the same scale estimate locally, and \(|H(x)-H(x-1)|=O(1/x)\). From (2), \(|g(t)|\le C e^{-t}\) for \(t>\log2\). Both \(f,g\) are continuous except possibly at \(t=0\) where the \(x=1\) convention creates a finite jump. They are bounded on compact intervals. Together with the two explicit exponential tails, this proves direct Riemann integrability of both positive and negative parts of \(g\): on compact intervals the Riemann upper/lower sums converge since there is at most one jump, while the sum of suprema times the mesh over either remote tail is uniformly bounded by an exponential in the truncation distance for meshes at most one.

For iid \(Y_i\) write \(T_0=0,T_j=Y_1+\cdots+Y_j\). Iterating \(f=g+\mathbb E f(t-Y)\) and using \(T_j\to\infty\) almost surely and \(f(-\infty)=0\), bounded convergence gives the renewal representation \(f(t)=\sum_{j\ge0}\mathbb E g(t-T_j)\). The series is absolutely integrable termwise for each fixed \(t\): for all \(T_j>t_+\), the bound on negative tail is \(C e^{(1-\theta)(t-T_j)}\), whose expectations sum geometrically; for \(T_j\le t_+\) the expected number of such renewals is finite by Markov applied to \(e^{-T_j}\). The nonarithmetic key renewal theorem for directly Riemann integrable functions and finite positive mean, applied separately to \(g^+\) and \(g^-\), therefore proves
\[
F(x)\longrightarrow C_\beta:=\frac1\mu\int_{\mathbb R}g(t)\,dt. \tag{3}
\]
This expression is exact, finite, and depends only on \(\beta\) and the explicit mean recursion. For an alternative expression, change variables in the integral for (2) and note that the difference at the upper cutoff of length one vanishes because \(H\) is bounded:
\[
C_\beta=\frac1\mu\left[\frac1{1-\theta}
-\int_0^\infty \frac{H(x)}x
 \left\{1-\left(\frac{x}{x+1}\right)^{\theta+1}\right\}\,dx\right].
\]
The integral converges because \(H(x)=O(x^{1-\theta})\) at zero and \(H(x)\le1\) at infinity. We now prove positivity independently, so no cancellation estimate of this integral is required.

**Positive lower bound.** Fix \(K>4\). Start \(X_0=x>K\) and, until \(\tau=\inf\{j:X_j\le K\}\), set \(X_{j+1}=(X_j-1)B_j\), \(B_j\) iid with density \(q\). These sizes decrease by at least one, so \(\tau\) is finite (bounded by a deterministic integer depending on \(x\)). Iteration of (2), or bounded stopping of the corresponding multiplicative martingale, gives
\[
F(x)=\mathbb E\left[F(X_\tau)\prod_{j<\tau}(1-1/X_j)^\theta\right]. \tag{4}
\]
Let \(p_0=\Pr(B\le1/2)>0\). For every dyadic shell \((2^k K,2^{k+1}K]\), conditional on entrance, each further independent trial with \(B\le1/2\) exits that shell downwards; because sizes decrease, the expected number of visits to the shell is at most \(1/p_0\). Consequently
\[
\sup_{x>K}\mathbb E\sum_{j<\tau}X_j^{-1}\le 2/(Kp_0).
\]
There is \(\eta>0\), independent of \(x>K\), such that \(\Pr(K/2\le X_\tau\le K)\ge\eta\). To see this, condition on the pre-crossing state \(y>K\) and on its next transition crossing \(K\). With \(a=K/(y-1)\), if \(a\ge1\) the condition is automatic and \(X_{\rm next}\ge K/2\) iff \(B\ge a/2\); since \(a\le K/(K-1)\le4/3\), probability at least \(\Pr(B\ge2/3)>0\). For \(0<a<1\),
\[
\Pr(B\ge a/2\mid B\le a)
=\frac{\int_{1/2}^1 v^\theta(1-av)^\beta dv}{\int_0^1 v^\theta(1-av)^\beta dv}
\ge (\theta+1)\int_{1/2}^{3/4}v^\theta(1-v)^\beta dv>0.
\]
The same lower bound, minimized over the two cases, holds for every possible crossing. Summing over the disjoint crossing times by conditioning on their pre-crossing histories proves the assertion. Choose \(M=4/(Kp_0\eta)\), so Markov's inequality shows the event of landing in \([K/2,K]\) and \(\sum X_j^{-1}\le M\) has probability at least \(\eta/2\). For \(X_j>K>4\), \(\log(1-1/X_j)\ge-2/X_j\). Thus the product in (4) is at least \(e^{-2\theta M}\) on that event. Finally \(F(x)>0\) for every \(x>1\), as established directly by the recursion: for each \(x>1\) its tilted descendant has positive probability of landing in \((0,\min(1,x-1))\) where \(F>0\). Since \(F\) is continuous on \((1,\infty)\), its minimum \(b_K\) on \([K/2,K]\) is strictly positive. Equation (4) now gives \(F(x)\ge(\eta/2)b_K e^{-2\theta M}>0\) uniformly for \(x>K\). Hence (3) has \(C_\beta>0\).

## 4. Cascade limit and all moments
For each tree node \(v\) write \(P_v^\theta\) for the product of edge weights from the root (empty product one). The level sums \(W_j=\sum_{|v|=j}P_v^\theta\) form a nonnegative mean-one martingale. Their second moments obey
\[
\mathbb E W_{j+1}^2=a_2\mathbb E W_j^2+2\mathbb E U^\theta V^\theta,
\]
so \(a_2<1\) ensures a bounded second moment. The martingale converges almost surely and in \(L^2\) to \(W\) with \(\mathbb EW=1\), and \(W=U^\theta W_0'+V^\theta W_1'\) on the tree for the independent corresponding subtree limits. As both coefficients are positive almost surely, \(p=\Pr(W=0)\) obeys \(p=p^2\); mean one excludes \(p=1\), so \(W>0\) almost surely. It is nonconstant: if it were constant one, the smoothing identity would force \(U^\theta+V^\theta=1\) almost surely, but the Dirichlet law gives positive mass to both \(U,V\) arbitrarily small. The second moment formula follows by the smoothing identity and the standard Dirichlet integral. For every integer \(r\ge2\) the binomial expansion of \(W_{j+1}^r\) yields
\(\mathbb E W_{j+1}^r=a_r\mathbb E W_j^r+\) terms bounded uniformly in \(j\) by induction on lower positive integer moments; hence \(\sup_j\mathbb EW_j^r<\infty\). Fatou gives finiteness of all those moments for \(W\).

Likewise \(\sup_{x>0}\mathbb ED(x)^r<\infty\) for every positive integer \(r\). The \(r=1\) bound was established above. Given uniform lower moment bounds, expand (1) to bound the \(r\)-th moment by \(a_r\) times the supremum of the \(r\)-th moment over \(0<y\le x-1\), plus a constant \(K_r\) independent of \(x\). The mixed terms contain only moments of order \(1,\ldots,r-1\), independent in different subtrees conditional on the split; weights and prefactor are at most one. For \(x\le1\) the moment is at most one. Induction over unit intervals then bounds all moments by \(\max(1,K_r/(1-a_r))\).

Couple \(D(x)\) and \(W\) on their common binary split tree. Write \(C=C_\beta\), \(e(x)=\mathbb E(D(x)-CW)^2\), bounded globally by the preceding estimates. Put \(d(x)=F(x)-C\to0\). Conditional on the root split, let \(A=U^\theta(D_0((x-1)U)-CW_0')+V^\theta(D_1((x-1)V)-CW_1')\). Then
\[
\mathbb EA^2=2\mathbb E[U^{2\theta}e((x-1)U)]
+2\mathbb E[U^\theta V^\theta d((x-1)U)d((x-1)V)].
\]
The second term tends to zero by bounded convergence, since both \(U,V>0\) almost surely. The exact smoothing recursions give
\(D(x)-CW=(1-1/x)^\theta A + C[(1-1/x)^\theta-1]W\).
The \(L^2\) norm of the second term tends to zero. Both first norms are bounded. Let \(L_*=\limsup_{x\to\infty} e(x)\). Reverse Fatou for bounded integrands along a sequence realizing the limsup, and \((x-1)U\to\infty\) almost surely, give \(L_*\le a_2 L_*\). Since \(a_2<1\), \(L_*=0\). Thus \(D(x)\to CW\) in \(L^2\) on the common tree. For finite \(p\ge1\), the difference converges in probability and its powers \(|D(x)-CW|^p\) are uniformly integrable by the already proved higher integer moment bounds. Therefore convergence is in \(L^p\). In particular all positive integer moments converge, which establishes the theorem.

## 5. Scope, dependencies, and checks
* The source's exponent is unchanged and credited. This closes the multiplicative mean-order gap and identifies the complete normalized random limit for that precise power-law model, not for arbitrary length laws or all dimensions.
* The source reports an analogous exponent in Coffman, Mallows and Poonen, *Parking arcs on the circle with applications to one-dimensional communication networks*, Ann. Appl. Probab. 4 (1994), 1098–1111; their lengths reach zero and quantity is the accepted count after attempts, not saturation empty volume with minimum one. Further exact prior search is still a gate.
* Mathematical dependencies are standard Dirichlet normalization, elementary conditional Poisson splitting, nonarithmetic key renewal theorem (e.g. Feller, *An Introduction to Probability Theory and Its Applications*, Vol. II, chapter XI), nonnegative \(L^2\)-bounded martingale convergence, and elementary moment induction. These do not require physical data or numerical extrapolation.
* The mean constant formula is an explicit convergent integral in terms of a well-posed recursive mean and includes a separate analytic strict positivity proof; no numerical value is claimed.
* Boundary guard: at \(x=1\) no positive acceptance under the continuous law, so \(D(1)=1\); the right limit is zero, explicitly allowed in direct Riemann integrability. \(\beta\downarrow0\) or \(\beta\to\infty\) are not uniform statements; all estimates fix \(\beta>0\).
