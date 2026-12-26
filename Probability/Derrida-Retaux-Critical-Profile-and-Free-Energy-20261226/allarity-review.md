# Independent argument for the square-root threshold including contact

26 December 2026. I investigated the proposed extension before seeing its proof. I find no counterexample and obtain the following argument. I take the critical orbit alternatives, universal product estimate, finite third moment profile, and the transport bootstrap and continuum limit away from contact as inputs. This is an analytic check.

Let $d=p-p_c>0$, $N=\lfloor d^{-1/2}\rfloor$, $0<p_c<1$, $\rho>1$ the arity pgf radius, and $m=\mathbb E D>1$. Without contact the interior-parameter theorems apply directly. Suppose contact occurs. Then $\rho<\infty$, $\phi'(\rho)<\infty$ by the critical first-moment bound, and $g_i^c\to1$. Choose a fixed restart $l$ after the last contact. In the summable case take it late enough that $M_{1,l}^c$ is strictly below the small-moment threshold.

## A comparison restarting above the critical law

Fix $B\ge1$, arbitrarily large, and through the first $l$ generations only replace every offspring count above $BN$ by zero. Superscript $K$ below denotes this modification. Use the ordinary common-tree coupling of the two parameters and the two arity laws, and put
$$
                 Y=\max(X_l^c,X_l^{K,p}).
$$
For every increasing function $f$,
$$
 0\le f(Y)-f(X_l^c)\le f(X_l^{K,p})-f(X_l^{K,c}),\qquad
 0\le f(Y)-f(X_l^{K,p})\le f(X_l^c)-f(X_l^{K,c}).
$$
These are pointwise inequalities since $X_l^{K,c}$ lies below both arguments of the maximum. In particular $Y$ is above the critical law in stochastic order. Write $F(Y)$ for free energy starting from independent copies of $Y$ with the original offspring law. There exist $c_0>0$ depending only on the arity law and $C_l<\infty$ such that
$$
                 |F_\infty(p)-m^{-l} F(Y)|\le C_l e^{-c_0 BN}.
$$
Indeed the terminal mean error of the cutoff at either parameter is bounded by $C_l\mathbb E[D\mathbf1_{\{D>BN\}}]$ by the sum bound and the mean Lipschitz recursion. The increasing comparison with $f(x)=x$ and the same Lipschitz estimate for free energy give the claim.

At each fixed $i\le l$,
$$
 0\le g_i^{K,p}-g_i^{K,c}\le C_i d,\qquad
 g_i^{K,p}\to g_i^c,\qquad M_{1,i}^{K,p}\to M_{1,i}^c.
$$
For the bound use the update of $g$ with its monotone loss subtracted. In the induction $g_i^{K,c}\le g_i^c\le\rho$, and $\phi_K'(\rho+C_i d)$ is bounded by $e^{C_i d B N/\rho}\phi'(\rho)$. This domination also implies convergence of the derivative at every moving argument converging to $g_i^c$ in that range. At criticality use monotone convergence of the cutoff process. For the final limit use the formula $M_1'=uM_1-m^{-1}\mathbb E[m^S\min(S,1)]$, expanding the last term as a pgf term and a bounded correction supported on $S<1$. The ordinary laws converge by the finite-tree coupling.

In the summable case one can use cutoff $B/d$ instead. The estimates hold since $B$ is fixed. Then $M_1(Y)$ lies below the small-moment threshold for all sufficiently small $d$. Thus $F(Y)=0$ and $F_\infty(p)\le C_l e^{-c_0 B/d}$ for every fixed $B$. This proves $d\log(1/F_\infty)\to\infty$.

## Nonsummable critical orbit with infinite third moment

Write $Q=1+\mathbb E[X_l^c m^{X_l^c}\min((X_l^c)^2,N^2)]$, so $Q\to\infty$ and $Q=o(N^2)$ by the finite tilted first moment. At a contact index $i$ the tilted input sum conditional on degree $k$ has mass $\rho^k$ and is distributed after normalization as a sum of $k$ independent nonnegative variables of finite positive mean. With probability at least $1/2$ for all large $k$ the sum is at least $c k$ by the law of large numbers. The decrement reduces that amount by at most a factor two and costs $1/m$ in the tilt. This also supplies a bound at generation $l$, since each of a fixed number of later steps can retain one distinguished child of value $x$ and give at least $(x-1)_+$ with probability $\mathbb P(D\ge1)>0$. Consequently
$$
 \mathbb E[D^3\rho^D\mathbf1_{\{D\le BN\}}]\le C_B Q.
$$
Cauchy–Schwarz and $\phi'(\rho)<\infty$ bound the corresponding second tilted moment by $C_B\sqrt Q$.

In the two cutoff processes the difference of first tilted moments is bounded by $C_B d\sqrt Q$ through the fixed prefix. Indeed the difference in the outputs of $x m^x$ is at most $1/m$ times its difference at the two input sums. Apply the product rule to $\phi_K'(g)M_1$, using the bound on $\phi_K''(\rho+O(d))$ just proved. The comparison defining $Y$ gives the same bound at the restart. Dividing the ordered tail difference by $\delta_N=d\sqrt Q$ in the transport bootstrap therefore gives bounded initial first weight by integration of tails.

Let $\widehat P_i=P_{l+i}^c/P_l^c$ and fix $T>0$. The universal product estimate at the restart and monotonicity of $\widehat P$ give
$$
 \widehat P_i\le C_T\min((i+1)^2,N^2/Q),\quad i\le TN.
$$
For the second bound take the terminal index at least $N$ and use monotonicity of the truncated moment. Splitting the sum at $N/\sqrt Q$ gives
$$
 \max_{i\le TN}\delta_N\widehat P_i+
 \sum_{i\le TN}\frac{\delta_N\widehat P_i}{i+1}
       \le C_T (1+\log Q)/\sqrt Q\to0.
$$
The first-weight bootstrap in the necessary condition theorem thus keeps the ordinary mean bounded through $TN$ at the restart. Taking $c_0 B>T\log m$ and then arbitrarily large $T$ proves divergence of $\sqrt d\log(1/F_\infty)$.

## Nonsummable critical orbit with finite third moment

The preceding degree estimate gives $\mathbb E[D^3\rho^D]<\infty$. The distinguished child comparison also gives finite tilted third moment at every earlier time including the input. Conversely these two finite moments suffice by conditioning on the arity and expanding the cube, since every critical pgf argument is at most $\rho$.

At each fixed depth through $l$ the cut transport between $p$ and $p_c$ converges with its first two weights to the full critical derivative transport, with the original factor $1/m$ per step. For this assertion apply the ordered tail formula to the two cutoff processes. The tilted offspring terms for the jump kernel carry a factor $k$, and the corresponding conditional second moment is $O(k^2)$ by the bounded second moments of the child laws. The bound $(g_i^{K,p})^k\le C_B\rho^k$ for $k\le BN$ permits dominated convergence. The required second moments of the child laws themselves converge by induction with the same domination. The initial tilted tail is absolutely continuous, so the finitely many killing equalities have measure zero. Approaching from below without any cutoff gives exactly the same limit and identifies the left derivative.

To replace the difference of the two cut laws by the difference between $Y$ and $X_l^c$, the second weight remains bounded by the ordered comparison. The initial first-weight error is $o(1)$ after division by $d$. Indeed the unnormalized discrepancy lies between zero and the critical tail lost by cutting. The critical expectation of $(1+X_l^c)m^{X_l^c}$ on the event of any degree above $BN$ in the depth-$l$ tree is $o(N^{-2})$. At the top node the cost is bounded by $C\sum_{k>BN} (1+k)\rho^k\mathbb P(D=k)=o(N^{-2})$. For a lower violation use the union bound over the affected child and bound the parent by the full input sum. Its tilted first weight then costs at most a constant times the affected child's corresponding expectation by finiteness of $\phi'(\rho)$ and $\phi''(\rho)$. This proves the estimate by induction and controls the first-weight error by integration of tails.

Restart the ordered transport between $Y$ and $X_l^c$, with the factor $P_l^c$ retained in the normalization. The limiting first weight at every fixed depth agrees with the left derivative by the preceding comparison, and the initial second weight is bounded. The kernel arguments are now uniformly inside the radius on the critical trajectory. Consequently all estimates through the early window used in the real transversality proof hold with the same asymptotic coefficient $\kappa L$. In particular the fixed-prefix comparison gives the needed iterated first-weight limit by first letting $N\to\infty$ at fixed depth, then sending the fixed depth to infinity. The same strict positivity argument applies to the full critical kernels. The ensuing cumulative limit and escape proof gives
$$
  -N^{-1}\log F(Y)\longrightarrow\pi\log m/\sqrt{\kappa L}.
$$
The fixed restart and the error $C_l e^{-c_0 BN}$ do not change this limit when $B$ is chosen large enough.

## Line-by-line audit of allarity.tex

After developing the independent comparison I checked the manuscript's alternative truncation of the perturbation itself. I found no gap. The following line references are to the 190-line version of 26 December 2026.

- **Lines 4–39.** The critical first tilted moment bound makes every product factor finite. Since $g_i^c\to1$ and $\rho>1$, the last contact is finite whenever there is contact. The no-contact interior case is already covered. The criterion with $M_{3,J}^c$ applies at the first generation after the last contact.
- **Lines 40–55.** Replacing a high-degree output by its critical counterpart preserves both stochastic inequalities under the common-tree coupling. The coupled child pairs at every node remain independent across children. The mean difference at one step is at most the previous discrepancy times $m$ plus the expected discarded sum. The estimate with $\rho^{-l}$ follows from $\mathbb E[D\rho^D]<\infty$.
- **Lines 57–76.** The two increasing functions after clipping have derivative bounded on either side of one by $1/m$ times the derivative before clipping. The constants on the finite prefix are controlled inductively. In the first-moment difference expand $\phi_l'(g^Y)M_1^Y-\phi_l'(g^c)M_1^c$ using $\phi_l'(g^Y)\Delta M_1$ and $(\phi_l'(g^Y)-\phi_l'(g^c))M_1^c$. This gives the stated $B_l$ bound even when the full second tilted offspring moment is infinite.
- **Lines 78–87.** The quotient $B_l/l$ vanishes by domination by $D\rho^D$. Beyond the prefix only a fixed number of steps is needed to reach a strictly small tilted moment. Applying the small-moment estimate to this new law yields zero energy. It requires no strict radius condition on earlier arguments.
- **Lines 89–109.** A sum of $k$ tilted inputs has expected value $k\mu$, so the amount of its first moment on sums below $k\mu/2$ is at most $k\mu/2$. Above the threshold the post-decrement truncated square is at least a constant times $\min(k^2,N^2)$ for all large $k$. The added one in $Q_N$ handles small $k$. The moment equivalence also holds on the summable branch because this calculation does not use nonsummability.
- **Lines 111–142.** The second tilted offspring moment through $\lceil BN\rceil$ is bounded by the geometric mean of the first and truncated third moments. The split at $N/\sqrt{Q_N}$ is valid since $Q_N=o(N^2)$ by dominated convergence. In the restarted transport $\Delta M_1/\delta_N$ controls the full initial first weight since $(x m^x)'=(1+x\log m)m^x$. No derivative at contact is needed here. The estimates apply for each fixed $T,B$, so choosing $B$ after $T$ is valid.
- **Lines 144–163.** On the complement of the cutoff the tail differences vanish exactly. On the retained event the kernel is the usual telescoping one, including the denominator $m$ and using its actual mass for normalization. The bound by a constant times $k^3\rho^k\mathbb P(D=k)$ holds for the kernel with second weights. Fixed-arity convergence follows by the finite-tree coupling and the preceding induction on tilted moments, including when $g_i^c=\rho$. For the left derivative the uncut arguments are bounded directly by $\rho$.
- **Lines 165–171.** The critical transport starts with an initial density, so fixed-depth killing on an equality set contributes zero. Strict positivity uses a single finite favorable arity and only positive probabilities on finitely many steps, unaffected by the arity tail. The critical product limit uses the late finite third moment and retains the finite prefix.
- **Lines 173–190.** The prefix produces a product ratio $1+o(1)$ rather than a rate uniform through the earliest times. The induction needs a bounded ratio, and the entrance identity sends $N$ to infinity at fixed positive scaled time first, so this error disappears. The second weighted transport bound starts from bounded $W_J$. The later cumulative limit and escape depend only on the unmodified recursion. The cutoff error is exponentially smaller than the recovered energy once $B\log\rho$ exceeds the coefficient, proving the conclusion.
