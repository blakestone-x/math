# Rounding and sharp regret for reoptimized knapsacks with rapidly vanishing lower tails

**Abstract.** In a unit-reward stochastic knapsack of fixed capacity, suppose the elasticity of the weight distribution tends to infinity at zero, with bounded logarithmic derivative. The usual reoptimized threshold then matches every expected-optimal online rule in mean absolute count difference on the same stream, up to $o(1)$. Against hindsight we obtain the expected loss with additive $o(1)$ error, even when it diverges. The loss can also vanish or converge to any prescribed positive constant: for lognormal sizes it converges to half the log-variance. The proof keeps the integer constraint. A predictable price martingale controls every competing policy, and a random dual bound retains the lattice phases missed by continuous approximations.

## 1. Setup and statements

There are $n$ independent offers, identically distributed with strictly positive size $W$ and unit reward. Capacity is one, by a fixed rescaling. Decisions are irrevocable; at most one copy of each offer may be taken, and the total accepted size must never exceed capacity. An online rule sees a size before deciding and may use all past observations and independent randomization. A missing arrival may be encoded by a size greater than one.

Let $F$ be the CDF of $W$, positive and twice continuously differentiable with $f=F'>0$ on $(0,t_0]$. Assume there
$$
 \rho(t)=\frac{t f(t)}{F(t)}\longrightarrow\infty
 \quad(t\downarrow0),\qquad |t\rho'(t)|\le C\rho(t).                   \tag{1}
$$
No upper-tail moments are required. Put $m(t)=\mathbb E[W1_{\{W\le t\}}]$. Use the following **counts**, all on the same stream:

* $P$: the maximum feasible number in hindsight, obtained by sorting by size;
* $D$: the reoptimized count. With $k$ offers remaining including the present one and capacity $x>0$, accept exactly when $W\le\min(x,m^{-1}(x/k))$. Only small positive loads require this formula; for $x/k>m(t_0)$ use any feasible continuation, and at $x=0$ stop;
* $V$: the count of any expected-reward maximizing online policy. Such a policy exists by the finite Bellman recursion, which compares two measurable alternatives. In fact the comparison below works for any online rule with expected reward at least $\mathbb E D-o(1)$.

For large $n$ set
$$
 s=m^{-1}(1/n),\quad L=1/s,\quad a=L/n,\quad
 \rho=\rho(s),\quad h=nF(s),\qquad T=W/s.
$$
Define a reference expenditure $Y^0=T1_{\{T\le1\}}$, a surplus $\xi=(1-T)_+$, and
$$
 \kappa=\frac{m(s)}{s^2 f(s)},\qquad
 \nu=\frac{\operatorname{Var}(Y^0)}a,\qquad
 b^2=n\operatorname{Var}(\xi),\qquad
 \lambda=\frac{\kappa\nu}2\log L,\qquad B=L+\sum_{i=1}^n\xi_i .        \tag{2}
$$
All logarithms are natural. Thus $\mathbb E Y^0=a$ and $\mathbb E B=h$. We will have
$$
 h\sim L,\quad \kappa\sim1/\rho,\quad \nu\sim1,\quad b\sim\sqrt{2L}/\rho.
$$
Use the exact expressions in (2), not just their equivalents, for additive errors.

**Theorem.** Under (1), as $n\to\infty$,
$$
 \mathbb E|V-D|=o(1),\qquad
 \mathbb E(P-V)=\lambda+o(1),\qquad
 \mathbb E(P-D)=\lambda+o(1).                                          \tag{3}
$$
There is a standard normal $Z=Z_n$ on an extension of the same space, common to the following comparisons:
$$
 P=\lfloor B\rfloor+o_{L^1}(1)
   =\lfloor h+bZ\rfloor+o_{L^1}(1).                                    \tag{4}
$$
If $b\to\infty$ then $\mathbb E P=h-1/2+o(1)$. If $\rho/\sqrt{\log L}\to\infty$, then
$$
 D=\lfloor h+bZ-\lambda\rfloor+o_{L^1}(1),\qquad
 V=\lfloor h+bZ-\lambda\rfloor+o_{L^1}(1).                              \tag{5}
$$
Without this last hypothesis, a common random displacement in place of $\lambda$ is given in (26) below. The notation $o_{L^1}(1)$ means convergence to zero in mean absolute value.

Consequently if $\lambda\to c\in(0,\infty)$, the realized regret $P-D$ converges in distribution to $\lfloor c\rfloor+\mathrm{Bernoulli}(c-\lfloor c\rfloor)$, and likewise for $P-V$. If $\lambda\to0$ the three counts agree with probability tending to one. If $\lambda\to\infty$, then $(P-D)/\lambda$ and $(P-V)/\lambda$ tend to one in $L^1$.

### Examples

* For $\log W\sim N(\mu,\tau^2)$, $\tau>0$, the limiting prophet regret is $c=\tau^2/2$ in mean and has the preceding two-neighbor law. Indeed at $t=s$ the elasticity is $\varphi(z)/(\tau\Phi(-z))$, $z=(\log L+\mu)/\tau$, for standard normal density and CDF $\varphi,\Phi$. Integration by parts gives $\varphi(z)/\Phi(-z)=z+O(1/z)$, also verifying the logarithmic derivative bound by differentiation of the exact ratio.
* For $F(t)=\exp[-(\log(1/t))^\beta]$ near zero, $\beta>1$, the expected regret is asymptotic to $(\log L)^{2-\beta}/(2\beta)$ when $1<\beta\le2$, and tends to zero when $\beta>2$.
* For $F(t)=\exp(-t^{-\alpha})$ near zero, $\alpha>0$, all three counts match in mean absolute difference to $o(1)$, and $b\sim(\sqrt2/\alpha)L^{1/2-\alpha}$. Below $\alpha=1/2$ the centered counts divided by $b$ are asymptotically standard normal. At equality the centered-by-$\lfloor h\rfloor$ limit along $\{h\}\to u$ is $\lfloor u+2\sqrt2 Z\rfloor$. Above it, away from the integers in the sense $\operatorname{dist}(h,\mathbb Z)/b\to\infty$, the common count is $\lfloor h\rfloor$ with high probability. Along $(h-j_n)/b\to v$ for integers $j_n$, it is $j_n$ with limiting probability $\Phi(v)$ and $j_n-1$ with limiting probability $1-\Phi(v)$. These phases really occur. Extend $n$ to a real variable: $h'=F(s)-m(s)/s>0$, smaller than any fixed inverse power of $h$ eventually in this example. Thus $h$ grows through every large level with mesh $o(b)$; for the last assertion use target levels $j+v(\sqrt2/\alpha)j^{1/2-\alpha}$.

## 2. Estimates at the initial threshold

All constants below are independent of $n$ and all competing rules. Comparability on $[s/2,2s]$ of $\rho(t)$ with $\rho$ follows by integrating (1). We have $\rho\le C L^C$ by the same argument, and $F(s)\le e^{-c\rho}$ by integrating the elasticity up to $2s$. Also $F(s)=o(s^r)$ for every fixed $r>0$, by eventual lower bounds on the elasticity.

Conditionally on $T\le1$, the variable $\rho(1-T)$ converges to a mean-one exponential with convergence of each fixed moment. Indeed its survival at $z$ is $F(s(1-z/\rho))/F(s)$, tending to $e^{-z}$ by integration of the elasticity; this ratio is bounded by $e^{-cz}$ up to $\rho/2$ and by $e^{-c\rho}$ thereafter up to $\rho$, with zero tail beyond. In particular $a/F(s)=1-O(1/\rho)$, the equivalents following (2) hold, and $\mathbb E\xi^j=O(a/\rho^j)$ for fixed integers $j\ge1$.

Write
$$
 u(v)=m^{-1}(v m(s))/s,\qquad p(v)=1-1/u(v).
$$
In $1/2\le v\le2$ these functions satisfy
$$
 p(1)=0,\quad p'(1)=\kappa,\quad
 |p(v)-\kappa(v-1)|\le C\kappa(v-1)^2,\quad
 |u(v)-1|\le C|v-1|/\rho.                                              \tag{6}
$$
In fact $s^2 u f(su)/m(s)$ is the derivative of $m(su)/m(s)$. For $|u-1|\le C_1/\rho$, the density of $T$ is comparable to $a\rho$, and its logarithmic derivative in $u$ is $O(\rho)$ by $t f'(t)/f(t)=\rho(t)-1+t\rho'(t)/\rho(t)$. Taking $C_1$ sufficiently large covers the indicated $v$-interval by the elasticity bounds (also $m(t)\sim tF(t)$). Inverse differentiation gives (6). The same bounds on $\rho(t)$ and $m(t)\sim tF(t)$ show that for $H\to\infty$, $H=o(\rho)$, and any fixed $M$,
$$
                u(v)\le1+C_M H/\rho,\qquad 0<v\le 3e^{MH}.            \tag{7}
$$
Indeed integrating to $s(1+C_M H/\rho)$ increases $F$ by a factor at least $\exp(c C_M H)$ for large $n$.

For an acceptance indicator $I$ write
$$
 Y=TI,\qquad J=(1-T)_+-(1-T)I\ge0.
$$
If a rule takes $N$ offers and leaves final capacity $r_0$ in units of $s$, the pathwise identity is
$$
                      B-N=r_0+\sum J_i .                              \tag{8}
$$
In particular $P\le\lfloor B\rfloor$. For $I=1_{\{T\le u(v)\}}$, $d=v-1$, $|d|\le1/2$, one has
$$
 \mathbb E Y=av,\quad
 \operatorname{Var}(Y)=a(\nu+O(|d|)),\quad
 \mathbb E J=a\int_1^v p(w)\,dw=a\kappa(d^2/2+O(|d|^3)),\quad
 \mathbb E J^2\le C a\kappa^2 |d|^3 .                                  \tag{9}
$$
The integral uses $dm(t)=t\,dF(t)$ and $m(s)=sa$. For the other bounds, the strip between $1$ and $u(v)$ has probability $O(a|d|)$ by (6), and $|1-T|\le C\kappa |d|$ there.

## 3. Rounding the sample dual

We give the elementary normal coupling needed here. For independent centered summands $X_i$ with total variance one, $S=\sum X_i$ can be coupled by quantile to a standard normal $Z$ with
$$
                   \mathbb E|S-Z|\le C\sum_i\mathbb E|X_i|^3 .
$$
Indeed for a 1-Lipschitz $g$ put $q(x)=g(x)-\mathbb E g(Z)$. Solve $f_0'-xf_0=q$ using
$f_0(x)=-\int_0^\infty q(x+t)e^{-xt-t^2/2}\,dt$ for $x\ge0$, and the reflected formula for $x<0$; centering makes the solutions match. The solution and $x f_0'$ are bounded: for $x\ge1$ separate $q(x)$ in the integral, use $|q(x)|\le 1+|x|$ and
$1-x\int_0^\infty e^{-xt-t^2/2}dt=\int_0^\infty te^{-xt-t^2/2}dt\le x^{-2}$; the negative half is symmetric. Thus $f_0''=f_0+x f_0'+q'$ a.e. is bounded and $f_0'$ is Lipschitz. Expanding $f_0(S)$ at $S-X_i$ gives
$\mathbb E[X_i f_0(S)]=\mathbb E X_i^2\,\mathbb E f_0'(S-X_i)+O(\mathbb E|X_i|^3)$.
Replacing $S-X_i$ by $S$ costs the same order by Hölder. Sum and use the equation. To pass from test functions to the displayed coupling, the common-uniform quantile construction has mean distance equal to the integral of the absolute CDF difference, by integrating threshold disagreements. This integral equals $\mathbb E g(S)-\mathbb E g(Z)$ when $g'$ is the sign of the normal CDF minus the CDF of $S$. One can keep the original $S$ by uniform randomization within its CDF jumps.

Apply this to $\sum(\xi_i-\mathbb E\xi)/b$. By §2,
$$
               \mathbb E|B-h-bZ|\le C/\rho.                            \tag{10}
$$
Write $d_b=\min(1,b)$. For any translate of a normal of standard deviation $b$, the probability of being within $\delta\le1/2$ of an integer is $O(\delta/d_b)$: the periodized density is bounded by $C(1+1/b)$ by comparison of the two decreasing tails with integrals. Since $1/\rho=o(d_b)$, (10) implies
$$
 \mathbb E|\lfloor B-y\rfloor-\lfloor h+bZ-y\rfloor|=o(1)
                   \quad\text{uniformly in real deterministic }y.     \tag{11}
$$
Indeed the absolute difference is at most $|B-h-bZ|$ plus an indicator of distinct floors. Bound that indicator by the normal proximity event and $1_{\{|B-h-bZ|>\delta\}}$, choosing $\delta=\sqrt{d_b/\rho}$. The same argument shows that $B$ lies within $o(d_b)$ of an integer with probability $o(1)$. When $b\to\infty$, the fractional part $\{B-y\}$ tends to uniform, even for varying deterministic $y$, since summing shifted normal densities over the integers differs from integrating by at most their total variation $O(1/b)$. The same statements hold for a deterministic substream of $k$ offers with $ka\to\infty$, using its own center and standard deviation $b\sqrt{k/n}$; the bound $C/\rho$ is unchanged.

For the offline rule let $S(w)=\sum_i T_i1_{\{T_i\le 1+w/\rho\}}$ and $S_0=S(0)$. For $0\le w\le1$,
$$
 \Pr\{S(-w)>L\text{ or }S(w)\le L\}\le 2\exp(-cLw^2).                 \tag{12}
$$
Indeed the expectations differ from $L$ in the indicated directions of the thresholds by at least $cLw$ by the density bound; the sums have bounded summands and variance $O(L)$. The exponential estimate follows by applying Markov's inequality to centered exponential moments, using $\mathbb E e^{tX}\le\exp(Ct^2\mathbb E X^2)$ for bounded centered $X$ and small $|t|$.

On the event bracketing holds at $w=1$, let $w_*$ be the infimum of successful $w\in[0,1]$; set it to zero on failure. Then $\mathbb E w_*^2\lesssim 1/L$. Greedy selection differs from the baseline only at sizes within $w_*/\rho$ of one, and leaves normalized capacity at most $1+w_*/\rho$, by taking limits from successful brackets. No ties arise near one. The changes are all insertions or all deletions and their number is $O(1+|S_0-L|)$ since their normalized sizes exceed $1/2$. Thus by (8), Cauchy–Schwarz and $\operatorname{Var}(S_0)=O(L)$,
$$
 \mathbb E(B-P-1)_+\lesssim 1/\rho + L e^{-cL}=o(d_b).
$$
Here the failure term uses $\mathbb E B^2=O(L^2)$, reducing $c$ if needed. For any nonnegative $C_*$ with $\mathbb E(C_*-1)_+=o(d_b)$ and $\{C_*\}=\{B\}$, we have $\mathbb E\lfloor C_*\rfloor=o(1)$: for fixed small $\epsilon>0$, the event $C_*\ge1$ implies $\{B\}\le\epsilon d_b$ or $(C_*-1)_+>\epsilon d_b$, giving limiting upper probability $O(\epsilon)$ by (10). Also $\lfloor C_*\rfloor\le 1_{\{C_*\ge1\}}+(C_*-1)_+$. Apply this with $C_*=B-P$ to obtain (4). Uniformity of fractional parts gives the stated mean when $b\to\infty$.

## 4. The reoptimized central path

Index offers in reverse order $n,n-1,\dots,1$, writing $r_k$ for the available capacity in units of $s$ just before offer $k$ under reoptimization, $\ell_k=ka$, $v_k=r_k/\ell_k$, $d_k=v_k-1$. The past at $k$ includes all prior offers (indices $>k$) and any independent policy randomness. Set
$$
 H=\min(\rho^{1/4},(\log L)^4),\quad k_0=\lceil H/a\rceil,
 \qquad \epsilon=H^{-1/4}.
$$
Stop the central path at the first pre-offer index $\tau$ with $k=k_0$ or $|d_k|>\epsilon$. The processed prefix is $k>\tau$; inclusion of step $k$ in it is known before seeing offer $k$. Let
$$
                       A=\sum_{k>\tau}J^D_k .
$$
The superscript specifies the policy. We claim
$$
 \mathbb E A=\lambda+o(1),\qquad
 \mathbb E|A-\lambda|\lesssim\kappa(1+\sqrt{\log L}+\log H).           \tag{13}
$$

On the prefix $r_k\gg1$ and the threshold $u(v_k)$ in normalized units is feasible. By (9) the stopped process $d_k$ is a martingale starting at zero with update
$$
 d_{k-1}=d_k+\frac{M_k}{\ell_{k-1}},\quad M_k=av_k-Y^D_k,\quad
 |M_k|\le C,\quad
 \mathbb E_k M_k^2=a(\nu+O(|d_k|)),                                    \tag{14}
$$
where $\mathbb E_k$ is conditional expectation given the past. In particular $|d_\tau|\le\epsilon+C/H$. For any $j\ge k_0$ the stopped martingale down to index $j$ has maximal absolute value exceeding $u\in(0,1]$ with probability at most $2e^{-c u^2\ell_j}$. Indeed its jumps are bounded by $C/\ell_j$, and the sum of conditional variance bounds is $C\sum_{k>j}a/\ell_{k-1}^2\lesssim1/\ell_j$. Use the exponential bound from (12) conditionally with parameter $\pm c' u\ell_j$ and stop at first crossing; successive conditional expectation gives the estimate. Consequently,
$$
 \mathbb E[|d_k|^r1_{\{k>\tau\}}]\lesssim_r\ell_k^{-r/2}\quad(r>0),\qquad
 \mathbb E[\ell_\tau^r1_{\{\tau>k_0\}}]\lesssim_r H^r e^{-c\sqrt H}.    \tag{15}
$$
The first follows by integrating the tail, the second by summing over dyadic ranges of $\ell_\tau\ge H$. At the endpoint $\mathbb E[\ell_\tau d_\tau^2]=O(1)$, using the same maximal estimate at $k_0$ and the exit bound.

For $Z_k^*=\ell_k d_k^2$ we have the exact identity on every processed step
$$
 Z_{k-1}^*-Z_k^*=-a d_k^2+2d_k M_k+ M_k^2/\ell_{k-1}.
$$
Thus
$$
 U=\sum_{k>\tau} a d_k^2,\qquad
 \mathbb E U=\nu\log(L/H)+O(1),\qquad
 \mathbb E|U-\nu\log(L/H)|=O(1+\sqrt{\log L}).                          \tag{16}
$$
In detail, replacing $M_k^2$ by its conditional mean and discarding $2d_k M_k$ has mean zero and summed variance $O(\sum_{k>k_0} (a/\ell_k + a/\ell_{k-1}^2))=O(1+\log L)$ by orthogonality and (15). The mean variance contribution differs in $L^1$ from $\nu\sum_{k>k_0}a/\ell_{k-1}$ by at most
$C\sum_{k>k_0}a/\ell_k^{3/2}+C\mathbb E\log(\tau/k_0)+O(1)=O(1)$, using (15). The full harmonic sum is $\log(L/H)+O(1)$. The endpoint term has bounded mean.

Finally $\sum_{k>\tau}\mathbb E_k J^D_k$ differs from $\kappa U/2$ in $L^1$ by at most $C\kappa\sum_{k>k_0} a/\ell_k^{3/2}\lesssim\kappa H^{-1/2}$ by (9), (15). The centered sum has variance $O(\kappa^2 H^{-1/2})$ by the second moment in (9). This proves (13), since $\kappa(1+\log H)=o(1)$.

## 5. The last offers and the fractional phase

For any rule $I$ with count $N_I$ put
$$
 C_I=r^I_0+\sum_{k\le\tau} J^I_k
     =r^I_\tau+\sum_{k\le\tau}\xi_k-\sum_{k\le\tau}I_k ,
$$
by the tail version of (8). In particular $B-D=A+C_D$. We show
$$
                      \mathbb E(C_D-1)_+=o(d_b).                        \tag{17}
$$
On early exit the expected contribution is $O(H e^{-c\sqrt H})$, because $r_\tau\lesssim\ell_\tau$ and the remaining offers are fresh given the stopped prefix. Upon reaching $k_0$ we have $r_{k_0}\le2\ell_{k_0}$. Take $k_1=\lceil k_0e^{-MH}\rceil$ with fixed large $M$. By $a\le e^{-c\rho}$, $k_1\to\infty$. For $k_1<k\le k_0$ the ratio of remaining load to the initial load is at most $2e^{MH}$, so (7) bounds every normalized cutoff by $R=1+C_M H/\rho$. All these loads are small.

Until the residual first reaches $R$ or below, acceptance is not clipped and $\mathbb E_k Y^D_k=r_k/k$, $0\le Y^D_k\le R\le2$. Hence
$$
 \mathbb E_k e^{r_{k-1}}\le e^{r_k-c/k}\qquad(r_k>R)
$$
by the chord bound for $e^{-y}$ on $[0,2]$, with absolute $c>0$. Restrict to paths still above $R$ in each iteration. Since $r_{k_0}\le 3H$, the conditional probability of $r_{k_1}>R$ is at most $\exp(3H-c\sum_{k=k_1+1}^{k_0}1/k)\le e^{-H}$ on taking $M$ large enough. Thus $\mathbb E[(r_{k_1}-R)_+\mid\text{prefix}]\le3He^{-H}$ on reaching $k_0$.

Discard all rewards after $k_1$ to upper bound $C_D$. The resulting bound is $r_{k_1}+\sum_{k_1<k\le k_0}J^D_k+\sum_{k\le k_1}\xi_k$. Rejected surpluses and the last sum together have conditional expectation $O(H/\rho)$ by §2. There are at most $3H$ accepted offers larger than one in normalized units, each with excess at most $R-1$. This proves
$$
 \mathbb E(C_D-1)_+\lesssim H^2/\rho+H e^{-c\sqrt H}.
$$
The right side tends to zero; it is also $o(b)$ when $b$ stays bounded, because then $H=(\log L)^4$, $b\asymp\sqrt L/\rho$ and $\rho\le CL^C$. This proves (17).

Now write $Y_*=B-A$, so $Y_*-D=C_D\ge0$. Along any subsequence on which $b$ stays bounded, $\mathbb E A=O(\kappa\log L)=o(d_b)$ by (9), (15). Apply the rounding argument of §3 to $B-D=A+C_D$ to conclude $\mathbb E|\lfloor B\rfloor-D|=o(1)$. The same holds with $\lfloor Y_*\rfloor$ by ordering. The prophet comparison and $\lambda=o(1)$ give (3) on these subsequences: $V\le P$ and $\mathbb E V\ge\mathbb E D-o(1)$.

Along a subsequence with $b\to\infty$ we need that
$$
                           \{Y_*\}\ \Longrightarrow\ \mathrm{Unif}[0,1]. \tag{18}
$$
This need not be inferred by treating $A$ as independent. Let $k_*=\min(n,\lceil\rho^3/a\rceil)$ and $A_*=\sum_{k>\max(\tau,k_*)}J^D_k$. The difference $A-A_*$ has mean at most $C\kappa(1+\log\rho)$ by (9), (15). Given the offers before this last block, $B-A_*$ is a translate of the fresh surplus sum of $k_*$ offers. Its conditional standard deviation is comparable to $\sqrt{\min(L,\rho^3)}/\rho\to\infty$. Section 3 gives asymptotic uniformity modulo one uniformly in the translate, and $A-A_*=o_{L^1}(1)$ proves (18) by continuity on the circle (or by approximating intervals). Thus (17) and the rounding argument applied with fractional part $\{Y_*\}$ give
$$
            \mathbb E|\lfloor Y_*\rfloor-D|=o(1),\qquad
            \mathbb E D=h-\lambda-1/2+o(1).                            \tag{19}
$$

## 6. An adapted price against every online competitor

It remains to show that no expected-optimal rule gains even a constant over $D$ when $b\to\infty$. A fluid bound alone cannot do this: the leading predictable loss can diverge and a fractional unit is also at stake. The proof uses the *same* central path for all competitors.

On the processed prefix let $\pi_k=\kappa d_k$ and extend to its endpoint $\pi_\tau$. By (14) the stopped prices are a martingale with $\pi_n=0$. Define the relative loss of an indicator $I_k$ by
$$
 Q^I_k=(1-(1-\pi_k)T_k)_+-(1-(1-\pi_k)T_k)I_k\ge0,\qquad
 Q_I=\sum_{k>\tau} Q^I_k .
$$
This compares to an unconstrained one-off decision, not to an allegedly feasible alternative policy. Formula (6) gives
$$
                           \mathbb E Q_D=o(1).                          \tag{20}
$$
Indeed the two cutoffs $u(v_k)$ and $1/(1-\pi_k)$ differ by $O(\kappa d_k^2)$, over a strip of probability $O(a d_k^2)$ with loss $O(\kappa d_k^2)$; sum using (15).

For a competing rule write $\Delta_k=r^I_k-r_k$ and $U_k=Y^I_k-Y^D_k=\Delta_k-\Delta_{k-1}$. The exact identity $J^I_k-J^D_k=Q^I_k-Q^D_k+\pi_k U_k$ and summation by parts give
$$
 \begin{split}
 Y_*-N_I &= C_I+Q_I-Q_D-\pi_\tau\Delta_\tau + M^I-E^I,\\
 M^I &=\sum_{k>\tau}(\pi_{k-1}-\pi_k)\Delta_k,\qquad
 E^I=\sum_{k>\tau}(\pi_{k-1}-\pi_k)U_k .                               \tag{21}
 \end{split}
$$
Here $\mathbb E M^I=0$: $\Delta_k$ is known before the current offer. This would fail for an offline competitor. The choice of slope $\kappa$ in the martingale is exact; replacing it by $1/\rho$ merely because they are asymptotic could accumulate an uncontrolled error.

We next prove, with $K_I=\mathbb E(C_I+Q_I)$,
$$
 \mathbb E|\pi_\tau\Delta_\tau|+\mathbb E|E^I|
       \le o(1)(1+K_I),\qquad
 \mathbb E|M^I|\le o(1)(1+K_I),                                        \tag{22}
$$
where the little-oh is uniform over all feasible online rules. Only the first bound and the zero mean are needed to deduce bounded $K_I$ for near-optimal rules. The second will control rounding at the same random phase.

### 6.1. Tail budget and block discrepancies

First,
$$
                   \mathbb E|\Delta_\tau|\lesssim H+\rho\,\mathbb E C_I .
$$
Indeed $r_\tau\lesssim\ell_\tau$, and $r^I_\tau$ is the final remainder plus the accepted sizes on the residual stream. The expected number in that stream with $T\le1+1/\rho$ is $O(\mathbb E\ell_\tau)=O(H)$ by fresh arrivals and §2. Each larger accepted size satisfies $T\le(1+\rho)(T-1)$ and its excess is paid in $C_I$. Since $|\pi_\tau|\lesssim \epsilon/\rho$, this proves the endpoint estimate in (22).

Split the deterministic indices above $k_0$ into dyadic blocks $B_j=\{k>k_0:\ell_k\in(2^j\ell_{k_0},2^{j+1}\ell_{k_0}]\}$ for $j\ge0$, truncating at $n$. Put $l_j=2^j\ell_{k_0}$, and restrict all sums below to the processed part $k>\tau$ of each block. Define
$$
             D_j=\sum_{B_j}|U_k|,\qquad q_j=\sum_{B_j}(Q^I_k+Q^D_k).
$$
There are random variables $Z_j\ge1$ with $\mathbb E Z_j^2\le C$ such that pathwise
$$
             D_j\le C\left(Z_j+\sqrt{\rho l_j q_j}+\rho q_j\right).      \tag{23}
$$

To see this, for $0<w\le1$ count the processed offers satisfying
$|1-(1-\pi_k)T_k|\le w/\rho$. They have conditional probability at most $Caw$, since $\pi_k$ is predictable and $O(1/\rho)$ and §2 bounds the scaled density. If $N_j(w)$ is this count, iterating the conditional exponential moment gives $\mathbb E e^{N_j(w)}\le \exp(C l_j w)$, because $a|B_j|\le C l_j$. On the grid $w=\min(m/l_j,1)$ for $1\le m\le\lceil l_j\rceil$, the probability that any count exceeds $C' m+z$ is at most $C e^{-z}$ by summing $\exp(-m-z)$, for large enough $C'$. Rounding up gives simultaneous $N_j(w)\le C l_j w+Z_j$ with the claimed moment bound.

If $I_k$ and the decision of $D$ differ, their combined relative loss equals $|1-(1-\pi_k)T_k|$. Thus in the strip the differing size is bounded by two, and outside it by $C(\rho/w)|1-(1-\pi_k)T_k|$, also for huge sizes. Choose $w=\min(1,\sqrt{\rho q_j/l_j})$, taking the limit down to zero if $q_j=0$. This proves (23). In particular, (14) gives
$$
 \begin{split}
 |E^I|&\le (C/\rho)\sum_j D_j/l_j,\\
 \mathbb E|E^I|&\lesssim (\rho H)^{-1}+
       \sqrt{(K_I+\mathbb E Q_D)/(\rho H)}+(K_I+\mathbb E Q_D)/H .
 \end{split}
$$
Here $\ell_{k-1}\gtrsim l_j$, $\sum 1/l_j\lesssim 1/H$, and Cauchy–Schwarz handles the square roots. This proves the first bound in (22).

### 6.2. The martingale term

Let $\mathcal V$ be the sum of conditional variances of the summands of $M^I$. By (14),
$$
 \mathcal V\lesssim \rho^{-2}\sum_{k>\tau}\frac{a\Delta_k^2}{\ell_k^2}
 \ \lesssim\ \rho^{-2}\left(\frac{|\Delta_\tau|^2}H+
                                    \sum_j\frac{D_j^2}{l_j}\right).    \tag{24}
$$
For the second inequality use the *backward* bound
$|\Delta_k|\le|\Delta_\tau|+\sum_{i\le j}D_i$ on block $j$. The cumulative sum divided by $\sqrt{l_j}$ is convolution of $D_i/\sqrt{l_i}$ with the summable weights $2^{-(j-i)/2}$ for $i\le j$; its squared sum is bounded by a constant times $\sum D_j^2/l_j$ by weighted Cauchy–Schwarz. This argument is pathwise and does not require the terminal budget to be predictable.

For any finite square-integrable martingale starting at zero with variance sum $\mathcal V$, the terminal absolute first moment is at most $\sqrt2\,\mathbb E\sqrt{\mathcal V}$. Indeed put $v_i=\delta+$ the cumulative conditional variance through step $i$ in chronological order. This is known just before step $i$. Taking conditional expectations of $M_i^2/\sqrt{v_i}$ and using monotonicity of $v_i$ gives a telescoping upper bound by the expectation of $\sum_i(v_i-v_{i-1})/\sqrt{v_i}\le 2\sqrt{v_{\rm end}}$. Use Cauchy–Schwarz and send $\delta\downarrow0$. For fixed $n$ all present martingale summands are bounded by feasibility.

Applying this inequality and (23)–(24) yields
$$
 \mathbb E|M^I|\lesssim
 \frac{H+\rho K_I}{\rho\sqrt H}
 +\frac1{\rho\sqrt H}
 +\sqrt{\frac{K_I+\mathbb E Q_D}{\rho}}
 +\frac{K_I+\mathbb E Q_D}{\sqrt H}.                                   \tag{25}
$$
Indeed $\mathbb E\sum Z_j^2/l_j=O(1/H)$, the square-root terms in (23) give $\rho\sum q_j$ inside the square root, and $(\sum q_j^2/l_j)^{1/2}\le\sum q_j/\sqrt H$. No second moment of competing losses is needed. This proves (22).

## 7. Conclusion

Take $N_I=V$, or any count with $\mathbb E N_I\ge\mathbb E D-o(1)$. Taking expectations in (21), $\mathbb E(Y_*-N_I)\le\mathbb E C_D+o(1)\le1+o(1)$, so (20), (22) and $\mathbb E M^I=0$ imply $K_I=O(1)$. Consequently $\mathbb E(N_I-Y_*)_+=o(1)$ by (21)–(22). Along $b\to\infty$ this implies $\mathbb E(N_I-\lfloor Y_*\rfloor)_+=o(1)$: the event of a positive integer excess requires either $\{Y_*\}>1-\epsilon'$ or $N_I-Y_*\ge\epsilon'$ for any fixed $\epsilon'>0$, so use (18) and then send $\epsilon'\downarrow0$. The mean comparison to (19) gives the opposite difference in positive part as well. Combining with the bounded-$b$ case and using subsequences proves the common rounding representation
$$
 D=\lfloor B-A\rfloor+o_{L^1}(1),\qquad
 V=\lfloor B-A\rfloor+o_{L^1}(1).                                      \tag{26}
$$
This establishes (3) using (4) and (19) in the diverging-$b$ case.

If $\rho/\sqrt{\log L}\to\infty$, (13) gives $\mathbb E|A-\lambda|=o(1)$. Along $b\to\infty$, (11) and asymptotic uniformity modulo one allow replacing $A$ by $\lambda$ inside (26): bound the floor error as in §3, using the fractional part of $B-\lambda$. Along bounded $b$ we already have $\mathbb E|\lfloor B\rfloor-D|=o(1)$ and $\lambda=o(d_b)$, so the same conclusion holds by (10). This proves (5). For $\lambda\to c\in(0,\infty)$ we have $b\to\infty$ and the hypothesis of (5); subtract the two common Gaussian floors and use the uniform fractional part. For $\lambda\to\infty$, divide (13) by $\lambda$ and use (4), (26) and the deterministic bound of one on the difference between the floor difference and $A$. The case $\lambda\to0$ follows directly from (3) and integrality. This completes the proof.

## 8. Scope, earlier work and reproduction

* [Bruss and Robertson (1991)](https://doi.org/10.2307/1427625) study counts from extreme order-statistic sums, including the offline problem. [Boshuizen and Kertz (1999)](https://doi.org/10.1239/aap/1029954272) study weak convergence and moment comparisons between smallest-fit offline counts and online policies. The conditioning and cost analysis here concern the *adaptive reoptimized* rule and the unscaled difference on a common input. We do not claim a first offline normal limit or a first threshold comparison.
* [Arlotto and Xie (2020), Definition 1 and §9, (41)](https://people.duke.edu/~aa249/ArlottoXie-DSKP-LogNheuristic-SSY2020.pdf#page=21) ask about bounded mean differences between optimal online reward and reoptimization, and between offline reward and the deterministic threshold bound. For the class (1) both questions have affirmative answers: the first gap tends to zero and the second equals $\mathbb E[\{h+bZ\}]+o(1)$ by (4). With a globally continuous density, (1) implies their near-zero conditions: $F(t/2)/F(t)\to0$ and $t f'(t)/f(t)=\rho(t)-1+O(1)$ implies eventual increase of $t^3 f(t)$. Yet the prophet advantage in this class is $o(\log n)$ by (3), since $L\le n$ and $\kappa\to0$. This is not a statement about what holds for “most” distributions.
* [Arlotto, Kuo and Xie, arXiv:2611.37827, Definition 1, (10) and Theorem 1](https://arxiv.org/pdf/2611.37827#page=9) prove common central limit behavior for the reoptimized and optimal rules in a different regime: their inverse elasticity tends to a strictly positive constant, whereas it tends to zero here. Similarly a local density comparable to a fixed power, as used in [the earlier CDF criterion](https://github.com/blakestone-x/math/blob/ad09b65294d557aa9681069308d357af08d70e7e/Online-Subsequence-Selection/fixed-budget-knapsack-cdf-energy-criterion-1786/theorem.md), does not cover (1).

Literature check: 13 December 2026, including searches for rapidly varying lower tails, lognormal weights, smallest-fit selection and stochastic knapsack reoptimization. Older bibliographic records and abstracts are not an exhaustive theorem-by-theorem search; no priority claim is made. The argument above is self-contained.

Run `python3 -IB verify.py` and compare with `replay.txt`. The script checks finite price decompositions, stopped adaptive alternatives, exact static and dynamic comparisons, and auxiliary inequalities. These are diagnostics, not the proof of the asymptotic assertions.
