# A bounded-error correction to fluid reoptimization at a rough knapsack boundary

**Abstract.** In a one-resource stochastic knapsack with a fixed initial capacity and iid offers, a fluid threshold recalculated at each step can lose order $\log n$ to the optimal online policy. For small-size densities merely comparable to a power we give a corrected threshold with bounded expected loss to that optimum. The correction uses one scalar Gaussian control problem with a strongly convex running cost. It also gives an additive bounded-error formula for the original reoptimization gap, without identifying a limiting density profile. The proof bounds the spatial slope independently of a control cap by comparing prefixes of many lengths. We use this estimate in a direct discrete Bellman comparison, not a diffusion convergence assertion.

## 1. Model, scope and result

Use the hypotheses of [the CDF criterion, §1, batch 1786](https://github.com/blakestone-x/math/blob/ad09b65294d557aa9681069308d357af08d70e7e/Online-Subsequence-Selection/fixed-budget-knapsack-cdf-energy-criterion-1786/theorem.md), called the **comparison paper** below. Specifically, start with capacity one and $n$ iid periods of a fixed known law, either empty or offering an observed pair $(R,W)$ with $0<R\le M<\infty$, $W>0$. Acceptance is irrevocable, subtracts $W$ from capacity and earns $R$; remaining capacity must be nonnegative almost surely. Online decisions can use all observations so far and independent randomization. Let $V_n$ be the supremal expected online reward. A fixed positive capacity other than one is covered by rescaling sizes.

Write $T=W/R$, interpreting empty periods as zero contributions to all integrals. Set
$$
 F(t)=\mathbb E[R1_{T\le t}],\qquad m(t)=\mathbb E[W1_{T\le t}]=\int_0^t r\,dF(r).
$$
For some $d,t_0>0$ suppose $F$ is absolutely continuous near zero and, for small $t$,
$$
 c t^{d-1}\le f(t)=F'(t)\le C t^{d-1}\ \text{a.e. on }(0,t_0),\qquad
 \mathbb E[W^2 1_{T\le t}]\ge c\,t m(t).                                      \tag{1}
$$
The second condition is automatic for unit rewards. In general no smoothness assumption on conditional second moments is needed. Positive constants in bounds may depend on the fixed hypotheses but never on $n$.

Let $D_n$ denote the expected value of fluid reoptimization: with remaining capacity $x$ and $k$ periods including the current one, accept when $W\le x$ and $T\le m^{-1}(x/k)$. Take nothing if $x=0$; for loads outside the small-load interval use any fixed feasible continuation. Define
$$
 s=m^{-1}(1/n),\quad q=1/n,\quad a=q/s,\quad
 \sigma^2=\frac{\mathbb E[W^2 1_{T\le s}]}{qs},\quad t_*=\log(1/s),\quad H_n=n F(s).
$$
Here and throughout $n$ is sufficiently large. We have $s\asymp n^{-1/(d+1)}$, $a\asymp s^d$ and $\sigma^2\asymp1$. All profiles below are functions of this fixed initial anchor, and can vary with $n$.

**Theorem.** For the deterministic scalar functions $A,S$ in §2,
$$
 H_n-D_n=A_{t_*}(0)+O(1),\qquad
 H_n-V_n=A_{t_*}(0)-S_{t_*}(0)+O(1).
                                                                            \tag{2}
$$
In particular $V_n-D_n=S_{t_*}(0)+O(1)$. The first formula is from the comparison paper. The new term is an additive approximation, not just a two-sided comparison up to multiplicative constants.

**Policy.** At the start of a period compute
$$
 L=ka,\qquad z=(x/s-L)/\sqrt L,\qquad t=\log L.
$$
While $L\ge2$ and $|z|\le L^{1/3}$, put $p=A_t'(z)-S_t'(z)$, with primes denoting spatial derivatives. Use the cutoff
$$
                 W\le x,\qquad T\le \frac{s}{1-p/\sqrt L}.                          \tag{3}
$$
On the first failure of the stated band or scale condition, or if the denominator is nonpositive, switch permanently to fluid reoptimization. The expected reward $U_n$ of this online rule satisfies $0\le V_n-U_n=O(1)$.

**Tolerance.** In (3) the slope may be replaced by an estimate $\widehat p$ based on the history before the current offer, with $|\widehat p-p|\le e_{\lfloor t\rfloor}$ for a bounded sequence $e_j\ge0$. Use the same fallback with the estimated denominator. Then
$$
           0\le V_n-U_n\le C'\left(1+\sum_{j=0}^{\lfloor t_*\rfloor}e_j^2\right) .   \tag{4}
$$
The constant may depend on an upper bound for the $e_j$. In particular errors square-summable across logarithmic scales preserve bounded loss. These are statements about expected reward relative to the optimal **online** rule; the corresponding prophet regret is not bounded. The correction is a characterization by a Gaussian integral equation, not a claim of a particular numerical complexity or of exact finite-horizon optimality.

## 2. The equation defining the correction

For $|v|\le 1/4$ put
$$
 \phi(v)=1-\frac{s}{m^{-1}(q(1+v))},\qquad g(v)=\int_0^v \phi(w)\,dw .
$$
Extend $\phi$ linearly with slope one beyond the endpoints and use the same integral to extend $g$. By (1), $g(0)=g'(0)=0$ and $0<c_0\le g''\le C_0$ a.e., uniformly. Indeed on that interval the inverse threshold is comparable to $s$ and its derivative with respect to $v$ is comparable to $s$. The same bounds hold for second derivatives of $G_t(z)=e^t g(e^{-t/2}z)$.

Let $P_r b(z)=\mathbb E b(e^{-r/2}z+\sigma\sqrt{1-e^{-r}}\,Z)$ for a standard normal $Z$. These operators form a semigroup. Set, for $t\ge0$,
$$
 A_t=P_t g+\int_0^t P_r G_{t-r}\,dr,\qquad
 r_t(z,w)=A_t'(z)w-G_t(z+w)+G_t(z).
$$
As in the comparison paper, §4, uniformly in $t$,
$$
 |A_t-G_t|\le C(1+t),\quad |A_t'-G_t'|\le C,\quad
 \operatorname{Lip}(A_t')\le C.                                                    \tag{5}
$$
Here and below a bound between functions without an argument is pointwise on the whole line. To see (5), omitting the Gaussian noise in $P_r G_{t-r}$ gives $e^{-r}G_t$, with error $O(1)$ and derivative error $O(e^{-r/2})$ by the uniform slope bounds and centering. The terminal $P_tg$ supplies the missing weight. Second derivative bounds follow by integrating $O(e^{-r})$. Moreover $A_t''$ is uniformly Lipschitz for $t\ge1$, by differentiating the smoothing kernel once on the second derivative, with cost $O(e^{-3r/2}/\sqrt{1-e^{-r}})$. We obtain
$$
 r_t(z,0)=0,\qquad r_t(z,w)\le C-c w^2,\quad
 |r_t(z,w)|\le C(|w|+w^2),\quad
 |r_t(z,w)-r_t(y,w)|\le C |w|\,|z-y|.                                              \tag{6}
$$

Define
$$
 \mathcal B_t(z,p)=\sup_{w\in\mathbb R}\{r_t(z,w)-pw\},\qquad
 S_t=\int_0^t P_r\!\left[\mathcal B_{t-r}(\cdot,S_{t-r}')\right]\,dr .                \tag{7}
$$
We prove that (7) has a unique jointly continuous solution with continuous spatial derivative, both bounded on every finite time strip $[0,T]\times\mathbb R$. In addition
$$
 0\le S_t(z)\le Ct,\qquad
 \|S_t'\|_\infty+\|S_t''\|_\infty+[S_t'']_{1/2}\le C                                \tag{8}
$$
uniformly in time. The last seminorm is the supremum of the difference quotient with denominator $|x-y|^{1/2}$.

## 3. Capped problems and finite Gaussian controls

First restrict the supremum in (7) to $|w|\le J$, $J>0$, writing the resulting Hamiltonian as $\mathcal B_t^J$ and solution as $S^J$. On every finite time strip the right side defines a contraction for a sufficiently large $\lambda$ in the norm
$$
          \sup_{t\le T}e^{-\lambda t}(\|S_t\|_\infty+\|S_t'\|_\infty)
$$
on the indicated continuous functions with continuous spatial derivative. Indeed $\mathcal B^J$ is $J$-Lipschitz in its last argument and bounded for bounded arguments, by (6). The norm bound for $\partial_z P_r$ on bounded functions is $C e^{-r/2}(1-e^{-r})^{-1/2}$. Integration against $e^{-\lambda r}$ makes the contraction factor less than one. Gaussian differentiation and dominated convergence give the required continuity, including at zero time. Hence the capped solution exists, is unique and is consistent under time restriction.

For later use record its smoothing estimates. Write $U=S^J$ and $b_t(z)=\mathcal B_t^J(z,U_t'(z))$. On a finite strip $b$ is bounded. The difference of $\partial_z P_r b_{t-r}$ at points a distance $h\le1$ apart is bounded for $r\le1$ by $C\min(r^{-1/2},h/r)$, and for $r>1$ by $C h e^{-r}$, using one and two Gaussian derivatives. Hence $U_t'$ is $1/2$-Hölder, and so is $b_t$ by (6). To bound $\partial_z^jP_r b$ for $j\ge1$ and $r\le1$, subtract $b$ at the Gaussian center; a spatial $\alpha$-Hölder bound gives $C r^{(\alpha-j)/2}$ by integrating the Gaussian derivative times the displacement to power $\alpha$. With $\alpha=1/2,j=2$ this is integrable, so $U''$ is bounded and continuous. Now $b$ is Lipschitz. Using $\alpha=1$ with $j=2,3$ gives the previous minimum bound for differences of second derivatives of $P_r b$, and thus uniform $1/2$-Hölder continuity of $U''$. All estimates for $r>1$ are integrable by the Gaussian derivative factors. The constants here can be chosen using only $J$, the fixed hypotheses and $\sup_{t\le T}\|U_t'\|_\infty$, not $T$ separately.

The semigroup identity reads
$$
 U_t=P_\delta U_{t-\delta}+\int_0^\delta P_r b_{t-r}\,dr\qquad (0\le\delta\le t).
$$
Differentiating it shows
$$
 |U_t'(z)-U_{t-\delta}'(z)|\le C(\sqrt\delta+(1+|z|)\delta)
                     \qquad(0\le\delta\le1,\ \delta\le t).                         \tag{9}
$$
Indeed the first term uses the Lipschitz bound for $U_{t-\delta}'$, and the integral costs $O(\sqrt\delta)$. The same estimate holds for $A'$ by its corresponding identity with $G$ in place of $b$, using $|G_t'|\lesssim |z|$; for $G'$ it follows by dilation. Thus $b$ has the same time modulus by the bounded control range and the integral of $G_t'$ across an interval of length at most $J$.

Here is a finite-noise approximation to this capped problem. At time remaining $i\delta$ choose $|w|\le J$ before an independent standard normal $Z$ is revealed, collect $\delta r_{i\delta}(z,w)$ and update
$$
       z\ \longmapsto\ e^{-\delta/2} z-\alpha_\delta w
                     +\sigma\sqrt{1-e^{-\delta}} Z,\qquad
       \alpha_\delta=2(1-e^{-\delta/2}).
                                                                            \tag{10}
$$
Let $U_i^\delta$ be the maximum expected total reward with $i$ steps left and zero terminal reward. Controls can use the previous normals and independent randomness. The finite Bellman recursion takes a supremum of continuous functions on the compact interval; one can equivalently take arbitrary near-maximizers from a countable dense set, choosing the first within a prescribed positive tolerance at each step, which gives measurable decisions.

For each fixed $t>0$ and $z$,
$$
                 U_i^{t/i}(z)\longrightarrow S_t^J(z).
$$
Indeed the integral in the semigroup identity equals $\delta b_t(z)+O(\delta^{3/2}(1+|z|))$ for $\delta\le1$ by (9) and the Lipschitz bound. Shifting the Gaussian by $-\alpha_\delta w$ in $P_\delta U_{t-\delta}$ changes its value by $-\delta w U_t'(z)$ with the same error, by (9), bounded second derivative and $|\alpha_\delta-\delta|=O(\delta^2)$. These bounds hold for any remaining time between $\delta$ and $t$, with constants allowed to depend on $J,t$. Maximizing gives the finite Bellman equation with this one-step error. Along any policy the first absolute moments of the states are bounded by $|z|+2J+C$: the controlled displacement is at most $2J$ and the linear Gaussian sum has variance at most $\sigma^2$. Summing the one-step errors, using near-maximizers in the reverse direction, proves convergence.


## 4. The uniform slope bound

The point of using many prefix lengths is to suppress any possible incentive to spend a large amount of control energy early in order to reach a better state later.

Fix $0<\delta\le1$, a cap $J$, and a maximal finite step count $N$. Set
$$
             B=\max_{0\le i\le N}\operatorname{Lip}(U_i^\delta)<\infty .
$$
Finiteness follows by using the same sequence of controls from two initial points: controls can be simulated with the original initial point and the common observed normals, and the difference of the states after $l$ steps is $e^{-l\delta/2}$ times the initial difference. Use (6) and the finite cap. The bounds to follow are independent of $\delta,J,N$.

Take any $i\le N$ and any initial state, and use an optimal policy for this finite problem. For example, in the continuous Bellman recursion one may take the smallest maximizing control, a Borel function: testing if it is at most $b$ amounts to comparing the unrestricted maximum with that on the closed subinterval ending at $b$. Alternatively all inequalities follow by errors tending to zero with near-optimal controls. For $j\le i$ put
$$
 E_j=\delta\sum_{l=0}^{j-1}\mathbb E w_l^2 .
$$
The continuation after $j$ steps cannot do better than $U_{i-j}^\delta$. Compare to using zero for $j$ steps and then the optimal continuation. By (6), (10), and coupling the same normals,
$$
 E_j\le C j\delta+
          C B\delta\sum_{l<j}e^{-(j-1-l)\delta/2}\mathbb E|w_l| .                    \tag{11}
$$
At $j=i$ the continuation vanishes, so $E_i\le C i\delta$. Also by Cauchy–Schwarz and $\delta/(1-e^{-\delta})\le2$ the general inequality yields $E_j\le C(j\delta+B^2)$.

Let $T_0\ge8$ be a constant to be chosen and let $m=2\lfloor T_0/(2\delta)\rfloor$, so $T_0/2\le m\delta\le T_0$. If $i<m$, we have $E_i\le CT_0$. If $i\ge m$, average (11) over $m/2<j\le m$. The left side dominates $E_{m/2}$, and in the second term each fixed $l$ has total exponential weight times $\delta$ at most a constant. Hence
$$
 E_{m/2}\le C T_0+\frac{C B}{m}\sum_{l<m}\mathbb E|w_l|
     \le C T_0+C B\sqrt{E_m/(m\delta)}
     \le C T_0+C B+C B^2/\sqrt{T_0}.                                             \tag{12}
$$

Compare values from two initial states by copying the optimal controls of the first for $h=m/2$ steps if $i\ge m$, and for $h=i$ steps otherwise. Then continue optimally. The absolute change of the expected rewards in the copied segment divided by the initial distance is at most
$$
 C\delta\sum_{l<h} e^{-l\delta/2}\mathbb E|w_l|\le C\sqrt{E_h}.
$$
The continuation costs at most $B e^{-m\delta/4}$ in this quotient if present. Reverse the initial states for the other direction. Thus
$$
      B\le C\sqrt{T_0}+C\sqrt B+C B T_0^{-1/4}+B e^{-T_0/8}.
$$
Choose $T_0$ fixed and large to absorb the last two terms. We obtain $B\le C_1$ independently of the cap, time and mesh.

The finite-step values are between zero and $Ci\delta$ by (6), using the zero control for the lower bound. Taking the limit from §3 gives $0\le S_t^J\le Ct$ and $\|(S_t^J)'\|_\infty\le C_1$ for every cap. In (7) the unrestricted maximizing control at $|p|\le C_1$ is bounded by a constant, by (6) and the zero competitor. Every sufficiently large fixed cap therefore solves (7). Conversely any solution with its derivative bounded on finite time strips solves a sufficiently large capped equation on each such strip, so is the same solution. With one fixed cap, §3 now proves the remaining uniform estimates (8), (9).

## 5. Matching the discrete Bellman equation

We detail the use of the comparison paper so that the extra conclusion about the policy can be checked separately. For the conjugate $G_t^*(p)=\sup_y(py-G_t(y))$ put
$$
 \mathcal C_t(z,p)=G_t(z)+G_t^*(p)-zp.
$$
Translation $y=z+w$ gives $\mathcal B_t(z,v)=\mathcal C_t(z,A_t'(z)-v)$. In particular $b_t(z)=\mathcal C_t(z,A_t'(z)-S_t'(z))$ is bounded, spatially Lipschitz and satisfies (9) as a time modulus. This uses the fixed control cap just proved. For $0<\tau\le1$, $t-\tau\ge1$, $B_z=1+|z|$ and $B_z\sqrt{\tau}\lesssim1$, we have
$$
 S_t(z)-P_\tau S_{t-\tau}(z)
     =\tau\,\mathcal C_t(z,A_{t-\tau}'(z)-S_{t-\tau}'(z))+O(\tau^{3/2}).              \tag{13}
$$
Indeed the short integral equals $\tau b_t(z)$ to this accuracy by the Gaussian displacement bound $O(\sqrt\tau+ B_z\tau)$ and the time modulus. The shift of the slope argument at fixed $t$ is also admissible by (9): $(G_t^*)'$ is $1/c_0$-Lipschitz, $(G_t^*)'(G_t'(z))=z$, and the slopes used here differ from $G_t'(z)$ by $O(1)$ by (5) and (8).

At a budget state let $H(k,x)=k F(m^{-1}(x/k))$ for small loads and let
$$
 \mathcal H(k,x)=x/s+k\,\mathbb E[R(1-T/s)_+].
$$
Both are upper bounds for expected rewards where defined, by prices $1/m^{-1}(x/k)$ and $1/s$. As in the comparison paper, §§2–3, the regret relative to $\mathcal H$ pays the one-step loss
$$
 J_0=R[(1-T/s)_+-(1-T/s)I],\quad Y=(W/s)I,\quad
 L'=L-a,\quad z'=(\sqrt L z+a-Y)/\sqrt{L-a},                                    \tag{14}
$$
where $I$ is the acceptance indicator. Write $\tau=\log(L/L')$. In the doubled band $|z|\le2\varepsilon\sqrt L$ with fixed sufficiently small $\varepsilon$ and $L$ large, the exact relation and rough bounds there give
$$
 \mathcal H-H=G_t(z),\qquad 0\le H-V(k,x)\le H-D(k,x)\le C(1+t).
                                                                            \tag{15}
$$
Here $V(k,x),D(k,x)$ denote the online optimum and fluid reoptimization from that state; $k(x/k)^{d/(d+1)}\asymp L$. Only $0\le x\le1$ and $k\le n$ are considered. In taking a minimum over the current decision, the exact identity from the comparison paper, (10), is
$$
 \inf_I \{k\mathbb E J_0+p\sqrt L(1-\mathbb E Y/a)\}=-G_t^*(p),                       \tag{16}
$$
for $|p|/\sqrt L$ sufficiently small. Its minimizer is (3) with that $p$. Indeed the price-shifted net reward changes sign there. If $w=(G_t^*)'(p)$, this action spends mean $a(1+w/\sqrt L)$ in $Y$ units, giving slope $-w$ in (16). Thus using the minimizer for slope $p'$ at slope $p$ costs at most
$$
                        (p-p')^2/(2c_0)                                            \tag{17}
$$
in (16), by subtracting the tangent to $G_t^*$ at $p'$. The formula assumes both slopes in the indicated range and holds for each conditional decision.

Put $f_t=A_t-S_t$, $p_0=f_{t-\tau}'(z)$ and $\gamma=\min(d,1/4)>0$. For $|z|\le\varepsilon\sqrt L$, compare the scaled residual
$$
              k\,\mathbb E[J_0+f_{t-\tau}(z')-f_t(z)] .
$$
Temporarily minimize only over actions with $|z'|\le 2\varepsilon\sqrt{L'}$. The estimates (5), (8) imply the uniform regularity used in §6 of the comparison paper: slopes bounded by $C B_z$, bounded second derivatives with Hölder exponent $2\gamma$ for $t\ge1$. In particular the minimizing actions agree with $1_{T\le s}$ outside $|T/s-1|\le C B_z/\sqrt L$. To recall the argument, when $T/s>2$ the immediate extra loss on acceptance is $R(T/s-1)$ and the marginal trial slope in $x/s$ units is at most $1/4$ throughout the doubled band. For $T/s\le2$ both actions stay in that band and the change in the successor trial is at most $C R(T/s)B_z/\sqrt L$. The comparison follows. The same localization holds for (3) with bounded slope errors, for (16) with $p_0$, and for the perturbations below.

For such actions the moment calculation (18) of the comparison paper gives
$$
 \begin{split}
 k\mathbb E(z'-z)&=z/2+\sqrt L(1-\mathbb E Y/a)+O((B_z+\sqrt L)/k),\\
 k\mathbb E(z'-z)^2&=\sigma^2+O(B_z/\sqrt L+a),\qquad
 k\mathbb E|z'-z|^{2+2\gamma}\lesssim L^{-\gamma}.
 \end{split}
$$
In particular these bounds use only the reward-weighted mass in the changed strip, $O(a B_z/\sqrt L)$, and bounded rewards. Taylor expansion against the Gaussian transition as in that paper gives
$$
 k[\mathbb E f_{t-\tau}(z')-P_\tau f_{t-\tau}(z)]
  =p_0[z+\sqrt L(1-\mathbb E Y/a)]+O(L^{-\gamma}B_z^{2+2\gamma}).
$$
Indeed the Gaussian scaled mean increment is $-z/2+O(B_z/k)$, its scaled second moment is $\sigma^2+O(B_z^2/k)$, and its scaled absolute $(2+2\gamma)$-moment is $O(k^{-\gamma})$. We used $a\lesssim L^{-d}$ and $k\tau=1+O(1/k)$.

The corresponding time term for $A$ is
$$
 k[A_t(z)-P_\tau A_{t-\tau}(z)]=G_t(z)+O(B_z^2/k)
$$
by Gaussian centering in the short integral. For $S$ use (13). Consequently the scaled residual equals
$$
 k\mathbb E J_0+p_0\sqrt L(1-\mathbb E Y/a)
              +G_t^*(p_0)+O(L^{-\gamma}B_z^{2+2\gamma}).                           \tag{18}
$$
The first three terms have minimum exactly zero. This cancellation, rather than one-sided bounds on a quadratic potential, is the change to the comparison argument.


## 6. Signs, policy errors and boundary comparison

Use the two trials
$$
 f_t(z)+\eta K L^{-\gamma}(P(z)-C_3),\qquad
         P(z)=(1+z^2)^{1+\gamma},\qquad \eta=\pm1 .
$$
Here $K,C_3$ are large fixed constants. We recall the signed-residual argument of the comparison paper, §6, and check its applicability also to the prescribed policy. Choose $\varepsilon$ small and $L$ large after $K,C_3$, so $K(B_z/\sqrt L)^{2\gamma}$ is sufficiently small throughout the doubled band. The slope and curvature bounds needed for localization then hold independently of $K$.

For these trials put $p_1=p_0+\eta K L^{-\gamma}P'(z)$. The scaled residual becomes
$$
 \begin{split}
 & k\mathbb E J_0+p_1\sqrt L(1-\mathbb E Y/a)+G_t^*(p_1)\\
 &+\eta K L^{-\gamma}\left[\gamma(P-C_3)
   +\left(z/2-(G_t^*)'(p_0)\right)P'+\sigma^2 P''/2\right]\\
 &+O(L^{-\gamma}B_z^{2+2\gamma})
   +o(1) K L^{-\gamma}B_z^{2+2\gamma}
   +O(K^2 L^{-2\gamma}B_z^{2+4\gamma}).
 \end{split}                                                                       \tag{19}
$$
Indeed Taylor expansion of the added trial in (14) produces the slope change, the scale derivative $\gamma(P-C_3)$, the drift $zP'/2$, and the variance term. Here $P'=O(B_z^{1+2\gamma})$, $P''=O(B_z^{2\gamma})$, $P'''$ is bounded, and $k\mathbb E|z'-z|^3=O(L^{-1/2})$ since the pointwise jump is $O(L^{-1/2})$ for localized actions. The moment errors after division by $B_z^{2+2\gamma}$ are $O((B_z+\sqrt L)/(k B_z)+(B_z/\sqrt L+a)/B_z^2)$; replacing $P(z')$ by $P(z)$ in the scale term costs $O(B_z^{1+2\gamma}/\sqrt L)$. These give the uniform $o(1)$ for fixed constants. Expanding $G_t^*$ gives the remaining derivative and the last error, by its Lipschitz gradient.

Since $p_0-G_t'(z)=O(1)$, the drift coefficient in brackets is $-z/2+O(1)$. The bracket before subtracting $\gamma C_3$ is $-|z|^{2+2\gamma}+O(B_z^{1+2\gamma})$. Choose $C_3$ so the bracket is at most $-c_3 B_z^{2+2\gamma}$ throughout. For $\eta=-1$ the first line of (19) is nonnegative by (16). For $\eta=+1$ use the stated policy in its central band. The denominator is then positive for all sufficiently large $L$, and (17) at $\widehat p$ bounds the first line by
$$
 C\left(e_{\lfloor t\rfloor}^2+1/k+K^2 L^{-2\gamma}B_z^{2+4\gamma}\right),
$$
since $|p_0-f_t'(z)|\lesssim\sqrt{\tau}+B_z\tau\lesssim1/\sqrt k$ by (9) and its $A'$ version. The constants may depend on the fixed upper error bound.

Choose $K$ large to dominate the first error term of (19) and the $1/k$ error, then $\varepsilon$ small and $L$ large to absorb the remaining errors except $C e_{\lfloor t\rfloor}^2$. This works because the last error relative to $K L^{-\gamma}B_z^{2+2\gamma}$ is $O(K(B_z/\sqrt L)^{2\gamma})$. Thus the lower trial has nonnegative minimum residual on the restricted actions, while the upper trial under the policy has nonpositive residual after adding the nonnegative state-independent (at fixed $k$) allowance
$$
                 C_4\sum_{\substack{i\le k\\ia\ge2}}
                      e_{\lfloor\log(ia)\rfloor}^2/i.
$$
Indeed the scaled one-step difference of this allowance is $-C_4 e_{\lfloor t\rfloor}^2$ at the states in question. It is $O(\sum_{j=0}^{\lfloor t_*\rfloor}e_j^2)$ since the harmonic sum on each logarithmic block is bounded uniformly.

For completeness the comparison is made only while $|z|\le L^{1/3}$. For $L$ sufficiently large this is contained in $|z|\le\varepsilon\sqrt L$. On the exit region
$$
                         L^{1/3}<|z|\le2\varepsilon\sqrt L
$$
the actual regrets relative to $\mathcal H$ of both the optimal continuation and the reoptimization fallback are $G_t(z)+O(1+t)$ by (15), as is $f_t$ by (5), (8). The absolute perturbation is at least a positive constant times $K L^{(2-\gamma)/3}$, so the signed comparisons hold there. In the central band the prescribed acceptance and rejection successors stay in the doubled band. An acceptance outside the doubled band in the optimal lower comparison would require $Y\ge\varepsilon L/2$ for large $L$, incurring immediate loss at least $\varepsilon L/2-M$ plus nonnegative future regret. The lower bound from rejection is at most $O(1+L^{2/3}+t)+O_K(1)$ at such a predecessor, by the formula for its successor, (5) and $S\ge0$. Hence that acceptance cannot lower the trial comparison.

Choose $L_0$ fixed and large for all these statements. On $L_0\le L\le2L_0$ throughout the doubled band all trial comparisons hold on adding a fixed positive constant to the upper trial and subtracting it from the lower one: the regrets are between zero and $\mathcal H(k,x)=O(L)$, while the trials without the nonnegative upper allowance are bounded. Induct in $k$ for $L>2L_0$, treating exits by the preceding bounds and the fallback as permanent. The lower trial bounds from below the optimal regret; the upper trial bounds from above the regret of the prescribed rule from an active state. The latter assertion is uniform over past histories, since the slope error is imposed before each independent offer. The extra constants do not change the residuals. This proves the comparisons without requiring a band or cutoff exclusion on any sample path.

At the initial state $L=1/s$, $z=0$ and $\mathcal H=H_n$. With zero errors these comparisons sandwich the optimal regret and the policy regret within a bounded distance of $A_{t_*}(0)-S_{t_*}(0)$. With errors the upper allowance gives (4). This proves the theorem.

## 7. Context and diagnostics

The small-load hypotheses concern a fixed law and fixed initial capacity. [Arlotto and Xie (2020), §§4 and 9](https://people.duke.edu/~aa249/ArlottoXie-DSKP-LogNheuristic-SSY2020.pdf#page=21) motivate the comparison to reoptimization, not the modified cutoff here. [Arlotto, Kuo and Xie (2026), Definition 1 and §4](https://arxiv.org/pdf/2611.37827#page=9) give fluctuations under quantitative inverse-elasticity regularity. [Chen, Chen, Wang and Zhang (30 November 2026), Theorem 4.1](https://cc8029.github.io/papers/chen_chen_wang_zhang_resource_allocation_26.pdf#page=15) obtain a common logarithmic expansion on compact interior load sets, whereas $1/n$ approaches the boundary here. The [fixed-height staircase in the repository, Example A](https://github.com/blakestone-x/math/blob/8b9ddefb2628ac2ecd43e1bd8cd50c159eb74a2d/Online-Subsequence-Selection/fixed-budget-knapsack-typical-law-counterexamples-1780/theorem.md) satisfies (1) for $d=2$ but has $V_n-D_n$ of order $\log n$ along specified horizons. Thus a bounded loss for (3) need not follow from one for reoptimization. The comparison paper is a mathematical dependency, in particular for the baseline formula, rough bounds and discrete comparison estimates; (7) here is a new nonlinear test in place of its bounding potentials. Primary sources checked 13 December 2026; no priority claim, formal verification or external peer review is intended.

Run **python3 -IB verify.py** and compare with **replay.txt** for finite exact diagnostics. These do not certify the limiting estimates or compute the full Gaussian feedback for a general law.

