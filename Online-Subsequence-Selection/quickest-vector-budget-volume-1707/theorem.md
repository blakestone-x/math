# Quickest online selection under several budgets: asymptotic cost, Gaussian fluctuations and the role of the density at zero

## 1. Problem and conclusions

A stream of independent identically distributed nonnegative cost vectors $Y\in[0,\infty)^\ell$ is inspected in sequence. On seeing each point, accept or reject it irrevocably, using any observed history and independent randomization but no future information. We must accept $n$ points with coordinatewise total at most the fixed vector $b\in(0,\infty)^\ell$. Write $T$ for the number of inspections through the $n$th acceptance, and $V_n(b)$ for its least possible mean. In this **time-focused** problem the number of selections, not the number of observations, is prescribed.

We assume that on the entire feasible box $[0,b]$ the measure has density
$$
 f(y)=\lambda\left(\prod_{i=1}^\ell a_i y_i^{a_i-1}\right) r(y),
 \qquad |r(y)-1|\le C\sum_i y_i ,                            \tag{1}
$$
with $\lambda,a_i>0$, $r\ge0$ and $C<\infty$. The bound need only hold almost everywhere. It amounts to the indicated first-order error near the origin and a bounded relative density elsewhere in the box. No independence of the cost coordinates is required. The measure outside that box is arbitrary. Set
$$
 d=\sum_i a_i,\qquad m=d+1,\qquad
 D=\frac{\prod_i\Gamma(1+a_i)a_i^{-a_i}}{\Gamma(1+d)},\qquad
 L(x)=\lambda\prod_i x_i^{a_i},\qquad
 \kappa=\frac{1}{D m^d}.
$$
All parameters and the distribution are fixed as $n\to\infty$. Logarithms are natural.

**Theorem 1.** There exists an optimal policy, and
$$
 V_n(b)=\frac{\kappa}{L(b)}\left(
 n^{d+1}+\frac{(d+1)\ell}{2(d+2)}n^d\log n+O(n^d)\right).
                                                               \tag{2}
$$
For **every** sequence of admissible policies with $\mathbb E T=V_n(b)+o(n^{d+1/2})$,
$$
 \frac{T-\kappa n^{d+1}/L(b)}{n^{d+1/2}}
 \ \Longrightarrow\ \mathcal N(0,\sigma_b^2),\qquad
 \sigma_b^2=\frac{2(d+1)}{d+2}\frac{\kappa^2}{L(b)^2}.           \tag{3}
$$
At optimality all fixed positive absolute moments of the normalized variable converge to the corresponding normal moments. In particular
$$
 \operatorname{Var}(T)\sim \sigma_b^2 n^{2d+1}.
$$
The mean condition in (3) cannot be relaxed to a general big-$O$ bound on that scale: an initial deterministic delay of that order can translate the limit. The moment statement is not asserted for arbitrary policies satisfying just the mean condition.

**Theorem 2.** Suppose further that, for some real $\eta_i$,
$$
 r(y)=1+\sum_i\eta_i y_i+o\left(\sum_i y_i\right)
 \quad(y\to0)                                                   \tag{4}
$$
in the sense of a uniform error in the feasible box near zero, up to a null set. Then the expression inside parentheses in (2) has constant-order correction
$$
 n^{d+1}+\frac{(d+1)\ell}{2(d+2)}n^d\log n
 +\left(C_a-\frac{d+1}{d+2}\sum_i\eta_i b_i\right)n^d+o(n^d),
                                                               \tag{5}
$$
where $C_a$ depends only on the exponent vector, with a convergent definition in §3. Thus the next coefficient detects the slope of the relative density, not its behavior away from zero.

**Two applications.** Consider quickest online selection of $n$ points from independent uniform observations in $[0,1]^d$, requiring strict increase in each coordinate. Use the current lower corner $z$, initially zero. Subtract $z$ from each incoming point modulo one, separately in each coordinate. Given the past this is again a uniform vector; the inverse addition recovers the original observation. Feasibility for the residual budget $x=\mathbf 1-z$ is precisely the condition for continuing the increasing subsequence, up to null endpoints. Acceptance subtracts that cost from $x$. This reversible construction preserves all adapted policies, including decisions based on rejected observations. Here $\ell=d$, $a_i=1$, $\lambda=1$, $r=1$, $b=\mathbf 1$ and $\kappa=d!/(d+1)^d$. For example, in the square,
$$
 V_n=\tfrac29 n^3+\tfrac16 n^2\log n+O(n^2),\qquad
 \operatorname{Var}(T_{\rm opt})\sim \tfrac{2}{27} n^5.
$$
For a scalar knapsack with $\ell=1$, $a_1=d>0$, the leading coefficient is $(d/(d+1))^d/(\lambda b^d)$. At $d=1$ and $f(y)=\lambda(1+\eta y+o(y))$ near zero, with bounded density on the feasible interval, (5) includes the additive correction $-\eta n/(3\lambda)$ relative to the homogeneous answer.

Both time-focused variations appear in [Arlotto, Mossel and Steele (2016), §7, p. 251](https://people.duke.edu/~aa249/ArlottoMosselSteele-TimeFocusedMonotone-RSA-2016.pdf#page=17). The earlier sum-constraint literature is crucial context; see §10. We do not claim the first formulation of either selection problem, a result for all continuous knapsack laws, or a fixed-horizon length law.

## 2. Reduction to a one-variable volume comparison

Use $x$ for the residual resources, $0<x_i\le b_i$, $X=\sum_i x_i$ and $L=L(x)$. The current offer, if feasible, can be written as $y=xq$ (coordinatewise product), $q\in(0,1)^\ell$. Its measure is
$$
 L r(xq)\,d\nu(q),\qquad
 d\nu(q)=\prod_i a_i q_i^{a_i-1}\,dq_i.
$$
On acceptance put $x'=x(1-q)$ and
$$
 s=s(q)=-\sum_i a_i\log(1-q_i),\qquad L(x')=Le^{-s}.
$$
In particular $q_i\le C\min(s,1)$ and
$$
 |r(xq)-1|\le C_1 X\min(s,1).                                  \tag{6}
$$
The constants used below may depend on the fixed model data. Boundaries of a feasible box are null. If a resource is zero, a further acceptance is impossible almost surely; set the future cost to infinity for positive remaining targets and to zero for target zero.

Write $W_j(x)=L(x)V_j(x)$ with $j$ selections left, and $W_0=0$. Then $w=W_j(x)$ is the unique solution of
$$
 \int \big(w-e^s W_{j-1}(x')\big)_+\, r(xq)\,d\nu(q)=1.          \tag{7}
$$
Indeed for finite $w$ the integral is continuous in $w$, strictly increasing once positive, and unbounded as $w$ increases, by induction and positivity near zero. The root is measurable by comparison with rational test values. To verify the recursion, let $C(Y)$ be the continuation cost on acceptance, infinite on infeasible offers. For $v=w/L$, the conditional expectation of $(v-C(Y))_+$ at each trial before the next acceptance is one. The expected sum through that acceptance is its expected waiting time, since reaching a trial is determined before its observation. This sum dominates the actual drop $v-C(Y)$ at acceptance. Induction applies after that time to all conditional continuation policies, proving the lower bound $v$. Accepting the first strictly positive gain attains equality and has a geometric wait with finite mean. Induction supplies the remaining policy. The same argument over a whole finite-mean run shows that an optimal policy accepts every strictly improving offer and rejects every strictly worsening offer almost surely: the sum of the nonnegative differences between positive offered and actual drops has expectation zero. For this summation the actual drops telescope, and their positive parts are bounded by the offered positive drops with integrable sum. Ties need not be resolved by a fixed rule.

The homogeneous comparison coefficients $c_j$ are defined by
$$
 c_0=0,\qquad \int(c_j-e^s c_{j-1})_+\,d\nu=1,\qquad
 h_j=\log(c_j/c_{j-1})\quad(j\ge2),\qquad h_1=+\infty.
                                                               \tag{8}
$$
These coefficients do not depend on the state; $c_1=1$. They give $W_j=c_j$ exactly if $r=1$ throughout the feasible box. Otherwise we need both a coarse pointwise ordering for arbitrary policies and a sharper error bound for optimal policies.

## 3. Small-offer calculation

Let $F(s)$ be the distribution function under $\nu$ of the log-volume loss (using the same letter for the scalar argument). Then, as $s\downarrow0$,
$$
 F(s)=D s^d\left(1-\frac{d+\ell}{2(d+1)}s+O(s^2)\right),
 \qquad F'(s)=dD s^{d-1}(1+O(s)).                              \tag{9}
$$
In fact the transformed coordinate $z_i=-a_i\log(1-q_i)$ has density
$$
 e^{-z_i/a_i}(1-e^{-z_i/a_i})^{a_i-1}
 =a_i^{1-a_i}z_i^{a_i-1}
   \left(1-\frac{a_i+1}{2a_i}z_i+O(z_i^2)\right).
$$
Integrate over $\sum z_i\le s$ by scaling and the beta integral. The resulting leading mass is $D s^d$, and the leading conditional mean of $z_i$ there is $a_i s/(d+1)$, giving (9). The density follows by the same calculation on the slice $\sum z_i=s$, or by differentiating the smooth scaled factors under the integral. In particular, conditional on the band $s(q)\le h$,
$$
 \mathbb E_\nu s(q)=\frac{d h}{d+1}+O(h^2),\qquad
 \mathbb E_\nu q_i=\frac{h}{d+1}+O(h^2).                        \tag{10}
$$
If instead the measure on this band is weighted by $1-e^{s(q)-h}$, the leading mean of $q_i$ is $h/(d+2)+O(h^2)$, since the extra factor is $(h-\sum z_i)(1+O(h))$. These formulas hold with possibly different $O(h^2)$ terms after a relative $1+O(s)$ change of density.

For $j\ge2$ integration by parts gives
$$
 \frac1{c_j}
 =\int_0^{h_j}e^{s-h_j}F(s)\,ds
 =\frac{D h_j^m}{m}\left(1-\theta h_j+O(h_j^2)\right),
 \qquad \theta=\frac{d+\ell+2}{2(d+2)}.                          \tag{11}
$$
Here $c_j\ge j$ by (8) and $h_j\to0$ by the first equality. Put $u_j=(c_j/\kappa)^{1/m}$. Equation (11) yields
$$
 h_j=\frac{m}{u_j}+\frac{m\theta}{u_j^2}+O(u_j^{-3}),\quad
 u_j-u_{j-1}=u_j(1-e^{-h_j/m})
 =1+\frac{\ell}{2(d+2)u_j}+O(u_j^{-2}).
$$
First $u_j\sim j$ by summation, then $u_j=j+O(\log j)$. Substituting this back leaves a summable $O(\log j/j^2)$ error in the increment with denominator $j$ in place of $u_j$. Thus
$$
 C_a=m\lim_{j\to\infty}
    \left(u_j-j-\frac{\ell}{2(d+2)}\log j\right)                 \tag{12}
$$
exists, and
$$
 c_j=\kappa\left(j^{d+1}+\frac{m\ell}{2(d+2)}j^d\log j+
 C_a j^d+o(j^d)\right),\qquad h_j=m/j+O(\log j/j^2).            \tag{13}
$$

We record two further estimates. The measure of the band $s(q)<h_j$ is $(1+o(1))/(\kappa j^d)$, and
$$
 \int (c_j-e^s c_{j-1})_+^2\,d\nu
 =\left(\frac{2m\kappa}{d+2}+o(1)\right)j^d .                   \tag{14}
$$
Indeed the integral of $(1-e^{s-h})_+^2$ is asymptotic to $2D h^{d+2}/((d+1)(d+2))$ by (9). All leading estimates in this section, including $u_j=j+O(\log j)$, $h_j=m/j+O(\log j/j^2)$ and (14) for the corresponding roots, remain valid if the finite positive measure in (8) replaces $\nu$ by $w(s)d\nu$, with $w(s)=1+O(s)$ near zero, uniformly for a family with common bounds there, uniformly bounded total mass and uniformly positive mass on a common interval near zero. To see this, use the leading term with relative $O(s)$ in (9) and (11); the increments are then $1+O(1/u_j)$ and the small-$h$ estimates are uniform. No second coefficient is asserted for such a perturbed measure.

## 4. A uniform comparison up to the boundary

We prove
$$
 |W_j(x)-c_j|\le C X j^d                                      \tag{15}
$$
uniformly over all positive residual boxes, however eccentric. The factor $X$ is useful even though it is bounded: the state will approach the origin.

**Coarse bound.** For any $t$ between $0$ and $\sum b_i$ consider the two comparison measures
$$
 w_t^+(s)d\nu=(1+C_1t\min(s,1))d\nu,\qquad
 w_t^-(s)d\nu=(1-C_1t\min(s,1))_+d\nu .
$$
Denote the roots from (8) for these measures by $c_j(t,\pm)$. For all states with $X\le t$, (6), (7) and induction give
$$
 c_j(t,+)\le W_j(x)\le c_j(t,-);
$$
after acceptance the same envelope still applies. We have the uniform estimate
$$
 |c_j(t,\pm)-c_j|\le C t j^d(1+\log j).                        \tag{16}
$$
Indeed, evaluate the unweighted integral in (8) at the two consecutive perturbed roots. The difference from one is $O(t/j)$ by the support $s\le m/j+O(\log j/j^2)$ and the weight bound on that band, with bounded early $j$ covered separately. For early $j$ the perturbed roots are uniformly bounded since there is a common small band of positive mass. Interpolate the pair of roots linearly between the perturbed and unperturbed pair. The log ratio along that segment is between the endpoint log ratios. For $j\ge2$ the partial derivatives of the unweighted integral in its two entries are $F(h)$ and $-\int_{s<h}e^s d\nu$ respectively at log ratio $h$. Uniformly on the segment $F(h)\asymp j^{-d}$, and the ratio of the latter partial derivative to the former is
$$
 -1-d/j+O(\log j/j^2)
$$
by (10). There are no mass atoms on a cutoff. For fixed early indices the cutoffs stay bounded above and away from zero by the recursion and common mass bounds. Thus $\Delta_j=|c_j(t,\pm)-c_j|$ satisfies $\Delta_1=O(t)$ and
$$
 \Delta_j\le (1+d/j+O(\log j/j^2))\Delta_{j-1}+O(t j^{d-1}).
$$
Divide by $j^d$ and sum, using bounded products of $1+O(\log j/j^2)$, to obtain (16).

**Sharpening.** Test the two functions $c_j\pm K j^d X$ in the normalized recursion (7), using the corresponding sign at the next state. Put
$$
 g=c_j-e^s c_{j-1},\qquad
 U=j^d X-(j-1)^d e^s(X-x\cdot q).
$$
For large $j$, (6) implies $\int g_+ r(xq)d\nu=1+O(X/j)$. Also
$$
 \int_{s<h_j} U r(xq)d\nu=\left(\frac1\kappa+o(1)\right)\frac Xj .
                                                               \tag{17}
$$
To see the cancellation, on that band divide $U$ by $j^d$ and expand:
$$
 U/j^d=(d/j-s)X+x\cdot q+O(X/j^2).
$$
The first term has band average $O(X\log j/j^2)$ and the second $X/j+O(X\log j/j^2)$ by (10), (13). The weight perturbation is $O(X/j)$ there, and the band mass is asymptotic to $1/(\kappa j^d)$.

The error when integrating the linearization of $(g\pm K U)_+$ at $g$ is at most $C K^2 X^2/j^2$ whenever $j$ is large and $K/j$ sufficiently small, with constants independent of $K\ge1$. In detail, the pointwise error is bounded by $K|U|$ on $|g|\le K|U|$ and zero elsewhere. For $s\ge2h_j$,
$$
 |g|\ge c j^{d+1}e^s\min(s,1),\qquad
 |U|\le C j^d Xe^s\min(s,1).
$$
The first follows from $1-e^{h_j-s}$ and the second from $q_i\le C\min(s,1)$ and $1/j=O(\min(s,1))$ on this range. No sign change occurs there. On $s\le2h_j$, $|U|\le C j^{d-1}X$ and $|g|\ge c j^{d+1}|s-h_j|$. Thus the relevant band has width $O(K X/j^2)$, lies between $h_j/2$ and $2h_j$, and by (9) has weighted mass $O(K X j^{-d-1})$. This proves the error bound.

Consequently, by (17), the upper test integral is at least one and the lower at most one, provided $K$ is sufficiently large and $K/j$ sufficiently small. For a simultaneous base choose a sufficiently large integer $N$ and take $K=C'(1+\log N)$, with $C'$ dominating the constant in (16) and the test requirement. Then $K/N$ is as small as needed and (16) supplies (15) for every $j\le N$ with this $K$, taking $t=X$. Induction in (7) proves (15) for every $j$: replacing the trial continuation by a lower one can only increase the tested gain, and conversely. Equation (2) follows.

## 5. Near-optimal policies and the stopped volume ratio

For an arbitrary policy as in (3), use a **lower** reference potential. Put
$$
 w=w_{\sum b_i}^+,\qquad
 \bar c_j=c_j(\textstyle\sum b_i,+),\qquad
 \bar h_j=\log(\bar c_j/\bar c_{j-1})\ (j\ge2),\quad \bar h_1=+\infty,
 \qquad A_j(x)=\bar c_j/L(x).
$$
This time $r(xq)\le w(s)$ at every state. By (16) and §3, $W_j\ge\bar c_j$, $W_j-\bar c_j=O(j^d(1+\log j))$, and the leading band estimates apply to $\bar c_j,\bar h_j,w\,d\nu$. This envelope is used for a nonnegative loss even for rules very different from the optimum.

Index observations by $i$, write $\mathcal F_{i-1}$ for the prior history and $\mathbb E_{i-1}$ for conditional expectation. Use $j,x,L$ for the pre-observation state. Let $D_i$ be the signed drop in $A$, zero on rejection. Let $H_i$ be the positive part of the possible drop
$$
 g_j(q,x)=(\bar c_j-e^s\bar c_{j-1})/L
$$
on a feasible offer and zero on an infeasible one, regardless of the decision. Write $\mu_i=\mathbb E_{i-1}H_i\le1$. While active let
$$
 B_i=1-\mu_i+H_i-D_i\ge0,\qquad e_i=\mathbb E_{i-1}B_i=1-\mathbb E_{i-1}D_i.
$$
Set all increments to zero after completion. As in §2, $\mathbb E\sum H_i\le\mathbb E T$ and the signed drops telescope with positive parts dominated by $H_i$, so all these sums are absolutely integrable for fixed $n$. With $M_t=\sum_{i\le t}(H_i-\mu_i)$,
$$
 T-A_n(b)=-M_T+\mathcal B,\qquad
 \mathcal B=\sum B_i,\qquad
 \mathbb E \mathcal B=\mathbb E\sum e_i=\mathbb E T-A_n(b)=o(n^{d+1/2}).
                                                               \tag{18}
$$
A stopped segment has the same identity with its initial minus final potential. For any stopping time $\tau\le T$ and $E\in\mathcal F_\tau$,
$$
 \mathbb E[\mathbf 1_E(T-\tau)]
 \le\mathbb E[\mathbf 1_E A^{\rm rem}_\tau]+\mathbb E\mathcal B, \tag{19}
$$
where the remaining potential is evaluated after $\tau$. Indeed the later centered increments have expectation zero against $\mathbf 1_E\mathbf 1_{\tau<i}$.

Put $d_n=\mathbb E\mathcal B/n^d=o(\sqrt n)$ and choose integers $J$ with $d_n+\log^2 n=o(J)$, $J=o(\sqrt n)$. Follow the ratio
$$
 Q=j^d/L,\qquad Q_0=n^d/L(b)
$$
and stop at the first observation $\tau$ after which $j=J$ or $Q/Q_0$ leaves $[1/2,2]$. We claim
$$
 \max_{0\le i\le\tau}|\log(Q_i/Q_0)|\longrightarrow0
       \quad\text{in probability},                             \tag{20}
$$
where $Q_i$ denotes the ratio after observation $i$.

Fix a history before $i\le\tau$. If the conditional acceptance probability at a feasible offer is $p(q)$, let $a(q)=p(q)r(xq)$, $\pi_i=L\int a\,d\nu$, and $a_*=w(s)\mathbf 1_{s<\bar h_j}$. By the normalization of the reference roots and $0\le a\le w$,
$$
 e_i=L\int |g_j|\,|a-a_*|\,d\nu,\qquad
 \int |a-a_*|\,d\nu\le C j^{-d}(\sqrt{e_i}+e_i).                \tag{21}
$$
For the bound use $L|g_j|\ge c j^{d+1}|s-\bar h_j|$ on the whole range. In a band of radius $\delta/j$ about $\bar h_j$, for $0<\delta\le\delta_0$ with small fixed $\delta_0$, (9) bounds the weighted mass by $C\delta j^{-d}$; outside it the integral of $|a-a_*|$ is at most $C e_i/(\delta j^d)$. Take $\delta=\min(\delta_0,\sqrt{e_i})$, with the zero case immediate.

Let $U_n=\mathbb E\sum_{i\le\tau}1/(Qj^2)$, finite by (18). By (21) and $L\int a_*d\nu\asymp1/Q$,
$$
 U_n\le C/J+C\sqrt{U_n d_n/J^2}+C d_n/J^2,\qquad U_n=O(1/J)
$$
where the inequality implies the last bound since $d_n=o(J)$. Indeed the sum of $\pi_i/j^2$ in expectation counts at most one actual acceptance per $j>J$ with these weights. Reaching trial $i\le\tau$ is predictable. For the other terms use $Q\asymp n^d$ before stopping, (18) and Cauchy–Schwarz. The same estimates yield
$$
 \mathbb E\sum_{i\le\tau}\frac{\sqrt{e_i}+e_i}{Qj}
 \le C\sqrt{U_n d_n}+C d_n/J=o(1).                            \tag{22}
$$

The log increment on acceptance equals $l=d\log(1-1/j)+s$, and is zero on rejection. In the ideal band its average is $O(\log j/j^2)$ by (10). On $s\le2\bar h_j$ it is $O(1/j)$ in absolute value. For $s>2\bar h_j$, both $|l|$ and $l^2$ are at most $C(e^{s-\bar h_j}-1)=C L|g_j|/\bar c_j$, including large overshoots. By subtracting the ideal contribution, (21) gives conditional drift magnitude at most
$$
 C\frac{\log j}{Qj^2}+C\frac{\sqrt{e_i}+e_i}{Qj},
$$
and conditional second moment at most $C\pi_i/j^2+C e_i/(Qj)$. Both bounds sum to $o(1)$ in expectation by (22) and the estimate on $U_n$. The centered stopped martingale has maximum $o_{\mathbb P}(1)$ by the $L^2$ maximal inequality, first with finite time caps and then removing them. This proves (20), including the crossing update.

## 6. The completion-time central limit theorem

For $i\le\tau$,
$$
 0\le H_i\le (\bar c_j-\bar c_{j-1})/L\le C Q\le C n^d,\qquad
 v_i=\mathbb E_{i-1}(H_i-\mu_i)^2\le C n^d
$$
because $\mu_i\le1$. Thus $\mathbb E M_\tau^2=O(n^{2d+1})$ by orthogonality and $\mathbb E T=O(n^{d+1})$, removing finite caps by $L^2$ convergence. By (20) with probability tending to one the stopped state has $j=J$ and $Q\le2Q_0$, hence $A^{\rm rem}_\tau=O(n^d J)=o(n^{d+1/2})$. Apply (19) on that event. Markov's inequality and (18) now give
$$
 T-\tau=o_{\mathbb P}(n^{d+1/2}),\qquad
 \tau/n^{d+1}\longrightarrow\kappa/L(b)\quad\text{in probability},\qquad
 T-A_n(b)=-M_\tau+o_{\mathbb P}(n^{d+1/2}).                    \tag{23}
$$
Here we also used the stopped version of (18) and (13), (16).

By (14), the full comparison second moment $L\int(g_j)_+^2 w\,d\nu$ is $(2m\kappa/(d+2)+o(1))Q$, uniformly for $j>J$. Its excess over $\mathbb E_{i-1}H_i^2$ is at most $C n^d(1-\mu_i)\le C n^d e_i$, using the first moment difference and the pre-step bound. Subtracting $\mu_i^2$ costs at most one. These errors summed to $\tau$ have expected size at most $C n^d\mathbb E\mathcal B+\mathbb E T=o(n^{2d+1})$, since $d>0$. It follows from (20), (23) that
$$
 n^{-2d-1}\sum_{i\le\tau}v_i\longrightarrow\sigma_b^2
                  \quad\text{in probability}.                   \tag{24}
$$

For clarity, cap at $\lceil C_2 n^{d+1}\rceil$ observations, with $C_2>\kappa/L(b)$, a change of probability $o(1)$. Set $\xi_i=\mathbf 1_{i\le\tau}(H_i-\mu_i)/n^{d+1/2}$ and $q_i'=\mathbb E_{i-1}\xi_i^2$ up to the cap. We have $|\xi_i|\le C/\sqrt n$, $q_i'\le C/n^{d+1}$ and deterministically $\sum q_i'\le C$. Taylor expansion for fixed real $t$ gives
$$
 \mathbb E_{i-1}\exp(\mathrm i t\xi_i+t^2q_i'/2)
 =1+O_t(q_i'/\sqrt n+(q_i')^2).
$$
The preceding partial products have bounded modulus. Telescoping expectations thus yields $\mathbb E\exp(\mathrm i t\sum\xi_i+t^2\sum q_i'/2)=1+o(1)$. By (24) the bounded real multiplier converges in probability to $\exp(t^2\sigma_b^2/2)$, proving the normal limit by characteristic functions. Equations (23), (13) and (16) give (3).

## 7. Moment control at optimum and for the homogeneous-band policy

We also analyze a concrete feasible policy: accept on $s<h_j$ using the **unperturbed** thresholds (8), regardless of the relative density. Call this the band policy. In this section a policy is either mean-optimal or the band policy. Write $Q^{[j]},x^{[j]},X^{[j]}$ for the entrance state at stage $j$ (with $j$ choices remaining), $\mathcal H_j$ for that history and $N_j$ for the number of observations through the next acceptance. While in a stage the resources do not change.

**Accepted offers.** For $j\ge2$ accepted offers have $s\le C/j$ almost surely, and the conditional probability of acceptance at each trial, including after any rejections, lies between $c/Q$ and $C/Q$. For the band policy this follows from (9), (13), (6), with finitely many small stages covered by a fixed band near zero. For the optimal policy use (15):
$$
 \left|W_j(x)-e^s W_{j-1}(x')-(c_j-e^s c_{j-1})\right|
 \le C X j^d e^s.                                               \tag{25}
$$
When $s$ exceeds a sufficiently large constant times $1/j$, the homogeneous gain is negative with magnitude larger than this bound, by (13) and $1-e^{h_j-s}$. This applies for all large $j$ since $X$ is bounded. For fixed $j\ge2$ use the uniform finite upper and positive lower bounds on $W_j,W_{j-1}$ from the envelopes. On the possible acceptance band the true normalized positive gain is at most $C j^d$ by (13), (25), so its integral in (7) forces probability at least $c L/j^d$ of strict improvement. The upper probability bound follows by (9) and (1). For $j=1$ both policies accept all feasible offers and the probability bounds follow directly from (6). Consequently for every fixed $p\ge1$,
$$
 \mathbb E[N_j^p\mid\mathcal H_j]\le C_p(Q^{[j]})^p.             \tag{26}
$$
This uses domination by a geometric tail, not independence of decisions at ties.

At a given trial, conditional on acceptance, the distribution of $q$ differs in total variation from $\nu$ restricted and normalized on $s<h_j$ by at most $C X$. Indeed (25) makes a decision different from the homogeneous sign possible only where $|s-h_j|\le C X/j$, by $|1-e^{h_j-s}|$ on $s\le C/j$. For small $X$ this band has $\nu$-mass $O(Xj^{-d})$ by (9); the change of density on the whole possible acceptance region is $O(X/j)$ in relative magnitude. Divide by the mass lower bound. For larger $X$ the claim is trivial with a larger constant. This estimate and the following ones are uniform in the previous rejections, hence pass by mixing to the offer eventually accepted, conditional on $\mathcal H_j$. For large $j$ we obtain
$$
 \mathbb E[s\mid\mathcal H_j]=d/j+O(\log j/j^2+X/j),\qquad
 \mathbb E[q_i\mid\mathcal H_j]\ge c/j\quad(1\le i\le\ell).      \tag{27}
$$
For the first use (10) and the bound $s\le C/j$. For the second, $\nu$-mass on $s\le C/j$ with $q_i<\epsilon/j$ is at most $C'\epsilon^{a_i} j^{-d}$ by bounding every coordinate separately. The relative density is bounded and the total accepted mass in units of $L$ is at least $c j^{-d}$. Take $\epsilon$ sufficiently small. In particular for some $\delta>0$,
$$
 \mathbb E X^{[j]}\le C(j/n)^\delta,\qquad 1\le j\le n,           \tag{28}
$$
by iteration of $\mathbb E[X^{[j-1]}\mid\mathcal H_j]\le X^{[j]}(1-c/j)$ for large $j$ and monotonicity for the remaining stages.

**Volume bound.** Put $Q_{\max}=\max_j Q^{[j]}$. We show that
$$
 \|Q_{\max}\|_p\le C_p n^d,\qquad \|T\|_p\le C_p n^{d+1}
                       \quad(1\le p<\infty).                    \tag{29}
$$
For any fixed $p>0$ set $Y_j=(Q^{[j]})^p\exp(A X^{[j]})$ for a sufficiently large constant $A=A_p$. On acceptance the log change from $Y_j$ to $Y_{j-1}$ is
$$
 p(d\log(1-1/j)+s)-A x\cdot q .
$$
For large $j$ it is $O_{p,A}(1/j)$ and its conditional mean is at most $O_p(\log j/j^2)+(C_p-A c)X/j$ by (27). Choose $A$ and expand the exponential to get
$$
 \mathbb E[Y_{j-1}\mid\mathcal H_j]\le (1+C_p\log j/j^2)Y_j
                               \quad(j\ge2),
$$
including small $j$ after increasing the constant since $s\le C/j$. Dividing $Y_j$ by the product of the factors for stages $n$ down to $j+1$ gives a nonnegative supermartingale in the forward selection order. These products are bounded. Stopping at a first crossing gives $\Pr(Q_{\max}>z n^d)\le C_p z^{-p}$; using a higher exponent and integrating proves the first bound in (29). The second now follows from (26) and the triangle inequality. In particular both policies finish with finite moments for each $n$.

**Optimal loss and martingale moments.** Now use an optimal policy. The gaps $V_j(x)-A_j(x)$ are between zero and $C(1+\log n)Q$ by (16). As actual decisions follow the sign of the true gain, the loss $B_i$ in (18) and the conditional expected future loss after this observation satisfy
$$
 B_i+\mathbb E\left[\sum_{t>i}B_t\,\middle|\,\mathcal F_i\right]
 \le C(1+\log n)Q
 \qquad(i\le T).                                                \tag{30}
$$
For the first term, $1-\mu_i\le1$ is absorbed since $Q$ is uniformly bounded below. When a negative reference drop is accepted, its magnitude is at most the current gap. When a positive reference drop is rejected, its size is at most the proposed next gap. In this latter case $s\le\bar h_j\le C/j$ for $j\ge2$, so the proposed next ratio is at most $C Q$; for $j=1$ its gap is zero. For the future term, the conditional expected remaining time equals the current true continuation value by summing the true Bellman drops. Thus the conditional expected remaining loss is the actual post-state gap, using (18) on the remaining segment. After acceptance the ratio is at most $C Q$ by the accepted-offer estimate, or the policy finishes.

For $p>1$, writing $S_i=\sum_{t\le i}B_t$, we have
$$
 \mathcal B^p\le p\sum_i B_i S_i^{p-1}
 =p\sum_i(S_i^{p-1}-S_{i-1}^{p-1})\sum_{t\ge i} B_t.
$$
Take expectations using (30), then bound the pre-step ratios by $Q_{\max}$ and apply Hölder to obtain $\|\mathcal B\|_p\le C_p (1+\log n)n^d$. All moments here are finite for fixed $n$ by (29), (30) and $\mathcal B\le C(1+\log n)Q_{\max}T$.

To bound $M_T$, cap at deterministic time $N$, using zero increments after completion. Write $\xi_i=H_i-\mu_i$. For each integer $p\ge1$ and active step,
$$
 \mathbb E_{i-1}\xi_i^2\le C Q,\qquad
 \mathbb E_{i-1}|\xi_i|^{2p}\le C_p Q^{2p-1},
$$
since $H_i\le C Q$ and $\mu_i\le1$. The binomial expansion of the even power after one step has zero conditional linear term. All higher terms together are bounded in absolute value before conditioning by $C_p(|M_{i-1}|^{2p-2}\xi_i^2+|\xi_i|^{2p})$, by splitting according to which of $|M_{i-1}|,|\xi_i|$ is larger. Thus
$$
 \mathbb E M_N^{2p}
 \le C_p \mathbb E\!\left[
    \left(\max_{i\le N}|M_i|\right)^{2p-2} Q_{\max}T+
    Q_{\max}^{2p-1} T\right]
 \le C'_p\left(\|M_N\|_{2p}^{2p-2}n^{2d+1}+n^{2pd+1}\right).
                                                               \tag{31}
$$
The last step uses the martingale $L^{2p}$ maximal inequality, Hölder and (29). For $p=1$ the zeroth power is one. Solving the inequality yields $\|M_N\|_{2p}\le C''_p n^{d+1/2}$ uniformly in $N$; Fatou gives the same bound for $M_T$. With (18) and (16) this proves uniform integrability of every fixed power on the scale of (3), using a higher even moment. This completes the moment and variance assertions of Theorem 1.

## 8. The slope coefficient

Return to the unperturbed potential $c_j/L$ for this calculation. Its positive expected offered drop at the pre-step state is
$$
 1+\epsilon_j(x)=\int(c_j-e^s c_{j-1})_+ r(xq)d\nu.
$$
From (6), (8), (13), $|\epsilon_j(x)|\le C X/j$ at all stages. Under (4), the weighted version of (10) gives uniformly as $j\to\infty$
$$
 \epsilon_j(x)=\frac{m}{d+2}\frac{\eta\cdot x}{j}+o(1)\frac Xj .
                                                               \tag{32}
$$
Indeed all coordinates of $xq$ on the positive band are $O(1/j)$, and the band weight in (8) is already normalized.

Summing the signed drops as in §2 gives for any optimal policy, and with equality for the band policy,
$$
 \mathbb E T\ge c_n/L(b)-\mathbb E\sum_{i\le T}\epsilon_j(x).
                                                               \tag{33}
$$
Both sums are integrable by (29) and the bounded expected positive drops. We show that the correction on the right has the same first term for these two policies. First (26), (28), (29) and bounded $X$ imply
$$
 \sum_{j\le t n}\mathbb E [N_j|\epsilon_j(x^{[j]})|]
 \le C n^d\sum_{j\le t n}(j/n)^{\delta/2}/j
 \le C' n^d t^{\delta/2},\qquad 0<t\le1 .                      \tag{34}
$$
In particular the band policy has mean within $O(n^d)$ of optimal by (15), so the stopped estimates of §§5–6 apply to both.

For each coordinate $k$, up to the same stopping time as in (20), we also have
$$
 \max_{i\le\tau}\left|\log\left(
      \frac{x_{i,k}/j_i}{b_k/n}\right)\right|
             \longrightarrow0\quad\text{in probability},         \tag{35}
$$
where $x_{i,k}$ and $j_i$ refer to the state after observation $i$. In fact the log increment at acceptance is $\log(1-q_k)-\log(1-1/j)$. On $s\le2\bar h_j$ it is $O(1/j)$, on the full range $-\log(1-q_k)\le s/a_k$, and the ideal-band mean of the increment is $O(\log j/j^2)$ by (10) with the comparison weight. Thus the drift and second-moment bounds of §5 apply without change.

Fix $t>0$. On stages $j>tn$ equation (35) gives $x^{[j]}/j=b/n+o_{\mathbb P}(1/n)$ uniformly, since an early exit has probability $o(1)$. By (32), the error in replacing $\epsilon_j(x^{[j]})$ there by $m(\eta\cdot b)/((d+2)n)$ is uniformly $o_{\mathbb P}(1/n)$ and bounded by $C_t/n$. By the $L^2$ bound for $T$ in (29) the expected total error is $o(n^d)$. The discarded stages have total expected duration at most $C t n^{d+1}$ by (26), (29), and their actual correction satisfies (34). Using $\mathbb E T\sim\kappa n^{d+1}/L(b)$ for both policies, then taking $t\downarrow0$, proves
$$
 \mathbb E\sum_{i\le T}\epsilon_j(x)=
 \frac{\kappa n^d}{L(b)}\frac{m}{d+2}\eta\cdot b+o(n^d).
$$
The optimal lower bound and the band-policy upper bound from (33) now agree at this order. Together with (12)–(13) this proves (5). It also shows that the explicit unperturbed band policy is within $o(n^d)$ of optimal under (4).

## 9. Separate consequence: all moments with finitely many turns

The following application of the moment method uses the already established [fixed-turn comparison and CLT](https://github.com/blakestone-x/math/blob/c02201e075dbed01d4ea7c83857bf653030a8e6a/Online-Subsequence-Selection/quickest-unimodal-stopping-1691/theorem.md), especially §§4 and 7 of that proof. It is not needed in Theorems 1 or 2.

In its one-dimensional continuous observation model prepend a positive sign to the comparison signs among accepted values, and permit at most a fixed $R$ changes of sign. Under **any mean-optimal policy**, all fixed positive absolute moments of
$$
 \frac{T-n^2/(2(R+1))}{n^{3/2}}
$$
converge to those of the centered normal of variance $1/(3(R+1)^2)$. This strengthens the variance assertion there, including for unimodal selection ($R=1$). It is not a statement about a prescribed number of nonempty runs.

Here are the details needed to transfer §7. Use that proof's ratio $Q=j/(r+1-x)$, where $r$ turns remain and $x$ is the last oriented value. Before using the last turn $Q\le n$; at first entry to a monotone stage the remaining length is bounded below by a positive constant, by the optimal acceptance comparison in that proof, §7. For monotone stages $j\ge2$ the conditional multiplier of the $p$th power of $Q$ is
$$
 (1-1/j)^p\,t_j^{-1}\int_0^{t_j}(1-u)^{-p}du
 =1+O_p(\log j/j^2),
 \qquad t_j=2/j+O(\log j/j^2).
$$
This holds for each fixed $p>0$, with finite values at the early indices. The product-normalized supermartingale argument conditional on the first monotone entry gives $\|Q_{\max}\|_p=O_p(n)$ for all $p\ge1$. The same proof's geometric stage bounds give $\|T\|_p=O_p(n^2)$. Here the subscripts on $O_p$ denote constant dependence on the exponent, not probabilistic order. The loss plus its conditional future expectation in that proof is bounded by $C_R n$ at each step. Its total loss thus has $L^p$ norm $O_{R,p}(n)$ by the running-power argument following (30). Its positive gain is at most $C Q$ with conditional mean at most one, so (31) applies with $d=1$. This gives bounds on every even moment at scale $n^{3/2}$. Its distributional theorem and uniform integrability prove the assertion.

## 10. Related results and limitations

* [Chen, Nair, Odlyzko, Shepp and Vardi (1984), §§2–3](https://faculty.wharton.upenn.edu/wp-content/uploads/2012/04/Optimal-sequential-selection-of-n-random-variables.pdf#page=3) already study the scalar fixed-count objective. Their [Example 2, p. 541](https://faculty.wharton.upenn.edu/wp-content/uploads/2012/04/Optimal-sequential-selection-of-n-random-variables.pdf#page=6) includes the exact homogeneous power-law recursion. Their general asymptotic analysis also considers budgets proportional to the target. [Mallows, Nair, Shepp and Vardi (1985)](https://doi.org/10.1287/moor.10.4.709) give a multi-budget formulation and an asymptotically optimal rule. We need no assertion about general simplicial acceptance regions.
* [Coffman, Flatto and Weber (1987), §6, Theorem 9](https://www.statslab.cam.ac.uk/~rrw1/publications/Coffman%20-%20Flatto-%20Weber%201987%20Optimal%20selection%20of%20stochastic%20intervals%20under%20a%20sum%20constraint.pdf#page=14) already give first-order scalar fixed-budget asymptotics for power behavior at zero. [Seksenbayev (2021), Theorem 3](https://link.springer.com/article/10.1007/s10440-021-00424-3) gives the logarithmic term for uniform scalar costs; [Arlotto, Mossel and Steele (2016), Theorem 2](https://people.duke.edu/~aa249/ArlottoMosselSteele-TimeFocusedMonotone-RSA-2016.pdf#page=3) give the scalar increasing-case variance with a sharper error estimate.
* [Baryshnikov and Gnedin (2000)](https://experts.illinois.edu/en/publications/sequential-selection-of-an-increasing-sequence-from-a-multidimens/) analyze multidimensional selection in the opposite fixed-horizon formulation. A recent [preprint by Arlotto, Kuo and Xie (2026)](https://arxiv.org/abs/2611.37827) obtains distributional comparisons for the number of items accepted within a fixed horizon. These are not stopping-time theorems at a fixed target. Neither direction of transfer between the two objectives is assumed here.

A 13 December 2026 literature check covered quickest and time-focused online selection, multi-budget secretary and sum constraints, power-law costs, asymptotic thresholds, stopping-time fluctuations, multidimensional increasing subsequences, and recent arXiv work. We did not locate the full combination of the density-dependent correction (5), near-optimal policy statement (3) and moment limits. No exhaustive priority claim is made. The analytic proof does not rely on the finite diagnostic calculations in the companion checker.
