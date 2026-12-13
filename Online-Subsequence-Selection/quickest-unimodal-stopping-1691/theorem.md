# Quickest online selection of a unimodal subsequence, and of subsequences with finitely many turns

## 1. The problem and the results

An observer sees independent random variables with a common known continuous distribution, one at a time. Each is accepted or permanently rejected when seen. The aim is to complete a prescribed number $n$ of selections as quickly as possible **in expectation**. In the unimodal problem the selected values must first increase and then decrease. Either part may consist of just the peak.

[Arlotto, Mossel and Steele (2016), §7, pp. 250–251](https://people.duke.edu/~aa249/ArlottoMosselSteele-TimeFocusedMonotone-RSA-2016.pdf#page=17) identified this time-focused problem as open, after studying the analogous increasing problem. The endpoint convention above is the one in [Arlotto and Steele (2011), p. 2 of the preprint](https://arxiv.org/pdf/1108.2633#page=2) for the dual, fixed-horizon problem. We give the value recursion, two terms for the optimal mean, the leading variance and a central limit theorem. A single argument allows any fixed number of turns. We also treat a strict interior-peak requirement for the mean and distribution.

More precisely prepend a positive sign to the list of comparison signs between consecutive accepted values. Allow at most $R$ changes of sign in this augmented list, where $R$ is a fixed nonnegative integer. Thus $R=0$ means increasing, and $R=1$ means unimodal with the convention above. Let $T$ be the time of the $n$th acceptance and let $b_{n,R}$ denote the least possible $\mathbb E T$. Policies can use the complete observed history and independent randomization, but no information about future observations. Logarithms are natural.

**Theorem.** Put $L_0=R+1$. There is an optimal policy and
$$
 b_{n,R}=\frac{n^2}{2L_0}+\frac{n\log n}{6L_0}+O_R(n).
 \tag{1}
$$
Every sequence of admissible policies with $\mathbb E T=b_{n,R}+o(n^{3/2})$ satisfies
$$
 \frac{T-n^2/(2L_0)}{n^{3/2}}
 \ \Longrightarrow\ \mathcal N\!\left(0,\frac{1}{3L_0^2}\right).
 \tag{2}
$$
For a mean-optimal policy,
$$
 \operatorname{Var}(T)\sim\frac{n^3}{3L_0^2}.
 \tag{3}
$$
The extra-time condition in (2) is sharp for such a uniform conclusion: discarding the first $\lfloor c n^{3/2}\rfloor$ observations before using an optimal policy shifts the indicated normal limit by $c$. We do not infer variance convergence for all near-optimal policies from their means.

In particular the unimodal minimum is $n^2/4+(n\log n)/12+O(n)$, and the variance at optimality is asymptotic to $n^3/12$. If instead each of the $R+1$ runs of comparisons is required to be nonempty, starting positive, the same mean expansion and near-optimal CLT hold for the stricter problem as $n\to\infty$. The variance claim (3) is made for the original at-most-$R$ problem.

For $R=0$ the mean and variance are prior results: [Arlotto, Mossel and Steele, Theorems 1–2](https://people.duke.edu/~aa249/ArlottoMosselSteele-TimeFocusedMonotone-RSA-2016.pdf#page=3) include the variance with a sharper error, and [Seksenbayev, Theorem 3 and Corollary 3](https://link.springer.com/article/10.1007/s10440-021-00424-3) give the two-term mean and threshold asymptotics. The former paper also raises a [distributional question about the increasing completion time in §7, p. 250](https://people.duke.edu/~aa249/ArlottoMosselSteele-TimeFocusedMonotone-RSA-2016.pdf#page=16). We include the short derivation of the monotone estimates used below to keep the comparison and fluctuation arguments self-contained.

## 2. State and Bellman equation

The probability integral transform permits uniform observations on $[0,1]$: their ranks agree almost surely with the original ones, and the quantile map recovers the original observations almost surely. Ties and endpoints of individual observations are null. Orient the current direction as increasing, reflecting the unit interval when necessary. Let $x$ be the last oriented value (initially zero), $r$ the number of turns remaining, and $j$ the number of acceptances still needed. At a new oriented observation $y$:
* if $y>x$, acceptance gives $(j-1,r,y)$;
* if $y<x$ and $r>0$, acceptance uses one turn and gives $(j-1,r-1,1-y)$;
* otherwise acceptance is unavailable.

Rejection preserves the state. Write $V_j^r(x)$ for the optimal remaining mean. Set $V_0^r=0$ and $V_j^0(1)=+\infty$ for $j>0$; the latter state is never reached from actual observations. Everywhere else $V=V_j^r(x)$ for $j>0$ is the unique root of
$$
 \int_x^1 (V-V_{j-1}^r(y))_+\,dy
 +{\bf1}_{r>0}\int_0^x (V-V_{j-1}^{r-1}(1-y))_+\,dy=1 ,
 \tag{4}
$$
omitting the second term when $r=0$. Accept when the continuation cost is strictly less than $V$.

To verify this over **all** policies, proceed by induction on $j$. Write $C(y)$ for the displayed continuation cost, infinite if acceptance is unavailable. It is finite on a set of positive measure, so $\int(V-C(y))_+dy$ is continuous, increasing strictly once positive, and unbounded. The root is measurable in the state by testing rational values. For any first acceptance time $\tau$ of finite expectation, the expected sum of $(V-C(y_i))_+$ over observations up to and including $\tau$ is $\mathbb E\tau$, since reaching observation $i$ is decided before seeing it. Thus $\mathbb E[\tau+C(y_\tau)]\ge V$. Conditional on the history at acceptance, the induction bound applies because future observations are fresh. The threshold rule reaches equality, with positive success probability at each attempt and bounded continuation cost at acceptance; the induction policies attain the rest. This proves (4). In particular $b_{n,R}=V_n^R(0)$.

For $r=0$, scaling the upper interval gives $V_j^0(x)=c_j/(1-x)$ for $x<1$, where $c_0=0$ and
$$
 \int_0^1 \left(c_j-\frac{c_{j-1}}{1-u}\right)_+du=1,\qquad
 t_j=1-c_{j-1}/c_j .
 \tag{5}
$$
In particular $c_1=t_1=1$. We use
$$
 c_j=\tfrac12 j^2+\tfrac16 j\log j+O(j),\qquad
 t_j=2/j+O(\log j/j^2),\qquad c_j-c_{j-1}=j+O(\log j)
 \tag{6}
$$
as $j\to\infty$. Indeed $c_j\ge j$, and (5) gives
$1=c_j[t_j+(1-t_j)\log(1-t_j)]$, with $0\log 0=0$, so $t_j\to0$. With $a_j=\sqrt{2c_j}$, Taylor expansion yields
$$
 a_j t_j=2(1-t_j/6+O(t_j^2)),\qquad
 a_j-a_{j-1}=a_j(1-\sqrt{1-t_j})
 =1+1/(6a_j)+O(a_j^{-2}).
$$
First $a_j\sim j$ by summing the increments, then $a_j=j+O(\log j)$, and substituting back gives $a_j=j+(\log j)/6+O(1)$. This proves (6).

## 3. Unfolding the direction changes

The key length is
$$
 L=r+1-x,\qquad A_j(L)=c_j/L .
$$
For $j=0$ set $A_0=0$ even at zero length. Under acceptance put $z=y$ for a continuation of direction and $z=2-y$ for a turn. Then $z$ ranges with density one over a subset of $[x,r+1]$: the intervals are $(x,1)$ and, if a turn is available, $(2-x,2)$. These are disjoint. In either case the next length is $r+1-z=L(1-u)$ where $u=(z-x)/L$. Thus the available $u$ values have density $L$ on a subset of $(0,1)$. This description is an integration device, not a claim that one observation is uniform over the whole unfolded interval.

We claim, uniformly for $0\le r\le R$, $L>0$,
$$
 A_j(L)\le V_j^r(x)\le A_j(L)+C_r j .
 \tag{7}
$$
For the lower bound substitute $A_j(L)$ into (4). By induction the positive gain is at most
$$
 g_j(u,L)_+,\qquad
 g_j(u,L)=\frac{1}{L}\left(c_j-\frac{c_{j-1}}{1-u}\right).
 \tag{8}
$$
Integration over the **full** unfolded interval yields exactly one by (5), so the true root cannot be smaller. The Bellman verification already includes history-dependent strategies.

For the upper bound use induction on $r$, and within that on $j$. The base $r=0$ is exact. For $r\ge1$ any fixed small $j$ costs at most $2c_j$: choose the longer of the two monotone sides, using a turn on the first acceptance if necessary. If
$$
 L t_j\le 1-x ,
 \tag{9}
$$
accept the first point in $(x,x+L t_j)$. On this band the entire positive part of (8) is available. The expected wait plus expected next potential equals $A_j(L)$ by (5), and continuation costs at most $C_r(j-1)$ above that next potential. If (9) fails then $1-x=O_R(1/j)$ by (6). For all sufficiently large $j$, $x\ge1/2$. We may pre-spend a turn, continuing as if in the reflected state $(j,r-1,1-x)$. This is feasible: if the next acceptance immediately reverses the new direction, two planned reversals cancel in the actual comparisons and the policy uses fewer real turns. The new length is $r-1+x\ge1/2$. By induction the extra mean relative to $A_j(L)$ is at most
$$
 C_{r-1}j+
 \frac{2(1-x)c_j}{(r-1+x)(r+1-x)}
 \le C_{r-1}j+O_R(j).
$$
Choose $C_r$ to dominate this bound and all the finitely many small-$j$ bounds. This proves (7), hence (1).

**Strict turns.** The upper construction can also force exactly $R$ true turns with a nonempty initial rising comparison segment. Choose a fixed cutoff $J_0>R+2$ so large that for $j>J_0$ all the bands $L t_j$ above have length below $1/4$. When the rule pre-spends a turn the reflected state then has oriented coordinate below $1/4$ and an available increasing band, so its next acceptance makes the actual reversal. Starting from zero, the first two acceptances are rising for sufficiently large $n$. At $j=J_0$, finish monotonically if $r=0$. Otherwise, if $x<1/2$, first continue in the current direction to $(3/4,1)$. Now force each of the $r$ turns by taking the next oriented value in $(1/8,1/4)$, reflecting after each; the new coordinate is always in $(3/4,7/8)$. Finish monotonically in the remaining interval of length at least $1/8$. This terminal repair costs a bounded mean when $r>0$, so the same induction with enlarged constants gives (1) for the strict infimum. Its lower bound follows by inclusion. Its near-optimal policies automatically qualify for (2) by (1).

## 4. A nonnegative loss identity

For a policy with finite expected completion time use the actual oriented state, charging turns only at actual sign changes. At observation $i$ let $\mathcal F_{i-1}$ be the prior information, and denote conditional expectation by $\mathbb E_{i-1}$. While active, use $j,L$ for the state **before** the observation and write

* $D_i$ for the drop in $A_j(L)$, signed, equal to (8) upon acceptance and zero on rejection;
* $H_i$ for the positive part in (8) at the offered value if admissible, and zero if inadmissible, regardless of the policy decision;
* $m_i=\mathbb E_{i-1}H_i\le1$ and $e_i=1-\mathbb E_{i-1}D_i\ge0$.

After completion put all these variables and all further increments equal to zero. We have $H_i\ge D_i$, and $\mathbb E\sum H_i\le\mathbb E T$. Since the signed drops telescope to $A_n(L_0)$ and their positive parts are bounded by $H_i$, the sum of their absolute values is integrable as well. Put
$$
 B_i=1-m_i+H_i-D_i\quad(i\le T),\qquad B_i=0\quad(i>T).
$$
These losses are nonnegative, with $\mathbb E_{i-1}B_i=e_i$. Thus, writing $M_s=\sum_{i\le s}(H_i-m_i)$,
$$
 T-A_n(L_0)=-M_T+\mathcal B,\qquad
 \mathcal B=\sum_i B_i,\qquad
 \mathbb E\mathcal B=\mathbb E\sum_i e_i=\mathbb E T-A_n(L_0).
 \tag{10}
$$
All sums here are absolutely integrable for fixed $n$. The analogous pathwise formula holds on a stopped segment with its initial minus final potential replacing $A_n(L_0)$. In particular, for a stopping time $\sigma\le T$ and an event $E\in\mathcal F_\sigma$, with $A_\sigma^{\rm rem}$ the potential **after** $\sigma$,
$$
 \mathbb E[{\bf1}_E(T-\sigma)]\le
 \mathbb E[{\bf1}_E A_\sigma^{\rm rem}]+\mathbb E\mathcal B .
 \tag{11}
$$
This follows by summing the later centered increments, whose expectations against $\mathbf{1}_E\mathbf{1}_{\sigma<i}$ vanish.

From now through §6 suppose $\mathbb E T=b_{n,R}+o(n^{3/2})$. By (7),
$$
 d_n:=\mathbb E\mathcal B/n=o(\sqrt n),\qquad
 \mathbb E T=O(n^2).
 \tag{12}
$$

## 5. Stability of the length per remaining choice

We prove that the ratio $Q=j/L$ stays close to $Q_0=n/L_0$ up to a vanishing terminal portion. Take deterministic integers $J=J_n$ with
$$
 d_n+\log^2 n=o(J),\qquad J=o(\sqrt n),
$$
possible by (12). Stop after the first observation at which the updated state has $j=J$ or $Q/Q_0\notin[1/2,2]$, whichever comes first. Denote this time by $\sigma$. Then
$$
 \max_{0\le i\le \sigma}\left|\log(Q_i/Q_0)\right|
       \longrightarrow0\quad\text{in probability},
 \tag{13}
$$
where $Q_i$ is the ratio after observation $i$. In particular the last update, including any overshoot, is covered.

Fix a history before a step $i\le\sigma$. In the unfolded coordinate let $p(u)\in[0,1]$ be the acceptance probability given the offer, set to zero on missing intervals. The conditional acceptance measure is $L p(u)\,du$; write $\pi_i=L\int p(u)\,du$. For comparison use $p_*(u)={\bf1}_{0<u<t_j}$. Even if the comparison band is not physically available, the normalization in (5) gives
$$
 e_i=L\int_0^1 |g_j(u,L)|\,|p(u)-p_*(u)|\,du .
 \tag{14}
$$
Since $L |g_j(u,L)|=c_j |t_j-u|/(1-u)\ge c j^2|u-t_j|$ for an absolute $c>0$, splitting at distance $\sqrt{e_i}/j$ from $t_j$ gives
$$
 \int |p-p_*|\,du\le C\sqrt{e_i}/j .
 \tag{15}
$$
At zero loss the assertion follows directly from (14).

Set $W=\mathbb E\sum_{i\le\sigma} L/j^3$, with state-dependent $L,j$ in each summand. It is finite by (12). By $t_j\ge c/j$ and (15),
$$
 W\le C\,\mathbb E\sum_{i\le\sigma}\pi_i/j^2
       + C\,\mathbb E\sum_{i\le\sigma}(L/j^3)\sqrt{e_i}
 \le C/J+C_R\sqrt{W\,d_n/J^2}.
$$
Indeed the first weighted count averages the actual acceptances, at most one for each $j>J$, since reaching each step before stopping is predictable. For the second term use Cauchy–Schwarz and $L/j\le2 L_0/n$ before stopping. It follows that $W=O_R(1/J)$, using $d_n=o(J)$. We also have
$$
 \mathbb E\sum_{i\le\sigma}\frac{L}{j^2}e_i=O_R(d_n/J),\qquad
 \mathbb E\sum_{i\le\sigma}\frac{L}{j^2}\sqrt{e_i}
   \le\sqrt{W\,\mathbb E\sum_{i\le\sigma}(L/j)e_i}
   =O_R(\sqrt{d_n/J}).
 \tag{16}
$$

The increment of $\log Q$ on acceptance is
$$
 l_j(u)=\log(1-1/j)-\log(1-u),
$$
and is zero on rejection. On the ideal band
$$
 \left|\int_0^{t_j} l_j(u)\,du\right|
 \le C\log j/j^3
$$
by (6): the two leading integrals $-t_j/j+t_j^2/2$ cancel to this accuracy. For all $u\in(0,1)$,
$$
 |l_j(u)|\le C/j+C L|g_j(u,L)|/j^2,\qquad
 l_j(u)^2\le C/j^2+C L|g_j(u,L)|/j^2.
 \tag{17}
$$
For $u\le t_j$ the first terms suffice. Above $t_j$, the extra logarithm is $\log((1-t_j)/(1-u))$; for $v\ge1$ both $\log v$ and $(\log v)^2$ are at most $C(v-1)$, and $v-1=L|g_j|/c_j$ here.

The conditional drift magnitude of this log increment is therefore at most
$$
 C L\log j/j^3 + C(L/j^2)(\sqrt{e_i}+e_i)
$$
by subtracting the ideal-band integral and using (14)–(17). Summed through $\sigma$ its expected bound tends to zero by $W=O_R(1/J)$ and (16). The conditional second moment is at most
$$
 C\pi_i/j^2+C(L/j^2)e_i ,
$$
using the second term of (17) only for $u>t_j$, where the acceptance is charged to (14). The expected sum is $O_R((1+d_n)/J)=o(1)$. The centered differences thus form a stopped martingale with expected total squared increments $o(1)$. Its maximum tends to zero in probability by the $L^2$ maximal inequality (or stop it at the first crossing and use orthogonality). Applying this first at finite time caps and then removing the caps proves (13).

## 6. Completion-time fluctuations

For $i\le\sigma$ put $v_i=\mathbb E_{i-1}(H_i-m_i)^2$. There
$$
 0\le H_i\le (c_j-c_{j-1})/L\le C_R n,\qquad v_i\le C_R n ,
$$
using $m_i\le1$, (6) and the pre-step bound on $Q$. Thus $\mathbb E M_\sigma^2=\mathbb E\sum_{i\le\sigma}v_i=O_R(n^3)$ by orthogonality, first with finite caps, then by $L^2$ convergence. With probability tending to one the state at $\sigma$ has $j=J$ and $Q\le 2Q_0$, by (13). On that event, measurable at $\sigma$, we have
$$
 A_\sigma^{\rm rem}=(c_J/J)Q\le C_R n J=o(n^{3/2}).
$$
Consequently $T-\sigma=o_{\mathbb P}(n^{3/2})$ by (11), (12) and Markov's inequality on this event. The loss through $\sigma$ is also $o_{\mathbb P}(n^{3/2})$. The stopped version of (10) now gives
$$
 \frac{\sigma}{n^2}\longrightarrow\frac{1}{2L_0}
       \quad\text{in probability},\qquad
 T-A_n(L_0)=-M_\sigma+o_{\mathbb P}(n^{3/2}).
 \tag{18}
$$

The full comparison band would contribute second moment
$$
 L\int_0^{t_j}g_j(u,L)^2du
 =\frac{c_j^2}{L}\int_0^{t_j}\frac{(t_j-u)^2}{(1-u)^2}\,du
 =\left(\frac23+o(1)\right)\frac{j}{L},
 \tag{19}
$$
uniformly for $j>J$, by (6) and the estimate $t_j^3(1+O(t_j))/3$ for the last integral. The excess over the actual $\mathbb E_{i-1}H_i^2$ is due to missing intervals and at most $C_R n(1-m_i)\le C_R n e_i$, since the full first moment is one and the gain is at most $C_R n$. To obtain $v_i$, subtract also $m_i^2\le1$. The summed errors have expectation at most $C_R n\mathbb E\mathcal B+\mathbb E T=o(n^3)$. Thus (13), (18) and (19) give
$$
 \frac{1}{n^3}\sum_{i\le\sigma}v_i
       \longrightarrow\frac{1}{3L_0^2}
       \quad\text{in probability}.
 \tag{20}
$$

For completeness, cap the sum at $n^2$ observations, an immaterial change with probability tending to one by (18). Put $\xi_i=\mathbf{1}_{i\le\sigma}(H_i-m_i)/n^{3/2}$, $q_i=\mathbb E_{i-1}\xi_i^2$ for $i\le n^2$. We have $|\xi_i|\le C_R/\sqrt n$, $q_i\le C_R/n^2$ and $\sum q_i\le C_R$ deterministically. For fixed real $t$, Taylor's formula gives
$$
 \mathbb E_{i-1}\exp(\mathrm i t\xi_i+t^2 q_i/2)
 =1+O_{R,t}(q_i/\sqrt n+q_i^2).
$$
The preceding partial products have bounded modulus, so telescoping expectations gives $\mathbb E\exp(\mathrm i t\sum\xi_i+t^2\sum q_i/2)=1+o(1)$. By (20) the bounded real multiplier converges in probability to $\exp(t^2/(6L_0^2))$. This proves the centered normal limit for $M_\sigma/n^{3/2}$ by characteristic functions. Equation (18) and (6) give (2).

## 7. Variance at optimality

Assume now $\mathbb E T=V_n^R(0)$. Apply the loss identity (10) with the true potential $V$ in place of $A$. The positive offered gain has conditional mean exactly one at every active step by (4), so the expected loss is zero. Thus almost surely at every reached step the actual drop in $V$ equals the positive offered gain: every strictly improving offer is accepted, every strictly worsening one rejected, and ties are immaterial for this identity. The conditional expected remaining time after any step equals the current $V$, by summation of the later conditional drops as in (11).

Return to the original $A$. If a positive $A$-gain is rejected, then $V'\ge V$ for the proposed next state, so $A-A'\le V'-A'\le C_R(j-1)$ by (7), enlarging the constant to cover all $r$. If a negative $A$-gain is accepted, then $V'\le V$, giving $A'-A\le V-A\le C_R j$. Otherwise $H_i-D_i=0$. Consequently $B_i\le1+C_R n$, and the conditional expected **future** losses after observation $i$ equal the current $V-A\le C_R n$. The latter identity follows by conditional summation of (10). Expanding the nonnegative square and conditioning the cross terms now gives
$$
 \mathbb E\mathcal B^2\le(1+3C_R n)\mathbb E\mathcal B=O_R(n^2)
 \tag{21}
$$
by (7).

We next control the bracket of the full martingale, extending the notation $v_i$ to the later steps. For the stage with $j$ acceptances remaining write $Q^{[j]}=j/L$ at its entrance and $W_j$ for its duration in observations, including the successful observation. The state stays fixed through all rejections. While $r\ge1$, we have $L\ge1$ and the positive true gain is at most
$$
 (c_j-c_{j-1})/L+C_R j\le C'_R j ,
$$
by (7) and $L'\le L$. Its conditional mean is one, so acceptance has conditional probability at least $1/(C'_R j)$, even with arbitrary choices at ties. This gives geometric tail domination for the stage duration. For $r=0$ the rule is exactly the monotone one off a null set; the wait is geometric with parameter $L t_j$. In either case, given the entrance history $\mathcal H_j$,
$$
 \mathbb E[W_j^2\mid\mathcal H_j]\le C_R(Q^{[j]})^2 ,
 \tag{22}
$$
since $j\le L_0 Q^{[j]}$ and $t_j\ge c/j$.

In states with a turn left $Q^{[j]}\le j$. On first entering $r=0$ at a stage $j\ge1$ via a turn, the optimal acceptance just made ensures
$$
 c_j/L\le V_{j+1}^1(x_{\rm old})\le 2c_{j+1},
$$
the second inequality by the longer-side strategy. Hence $L\ge c_j/(2c_{j+1})\ge c>0$; when starting with $R=0$ we instead have $L=1$. For subsequent monotone stages with $j\ge2$, the ratio $Q^{[j-1]}/Q^{[j]}$ equals $(1-1/j)/(1-u)$ with $u$ uniform on $(0,t_j)$ given entrance history. Its conditional fourth moment is
$$
 (1-1/j)^4\frac{1}{t_j}\int_0^{t_j}(1-u)^{-4}\,du
       =1+O(\log j/j^2).
$$
Indeed the first-order terms are $-4/j+2t_j$; the integral is finite separately for every $j\ge2$. Products over any consecutive range are uniformly bounded. Conditioning on the first entrance into $r=0$, if it occurs before completion, therefore yields
$$
 \sup_{1\le j\le n}\mathbb E(Q^{[j]})^4\le C_R n^4.
 \tag{23}
$$

Since $H_i\le C Q^{[j]}$ on stage $j$ and $m_i\le1$, we have $v_i\le C Q^{[j]}$. The triangle inequality, (22) and (23) give
$$
 \left\|\sum_i v_i\right\|_2
 \le C\sum_{j=1}^n \|Q^{[j]}W_j\|_2
 \le C_R\sum_{j=1}^n \big(\mathbb E(Q^{[j]})^4\big)^{1/2}
 =O_R(n^3).
$$
Thus the normalized bracket through $\sigma$ is uniformly integrable. On the high-probability event of reaching $j=J$ at $\sigma$, the later bracket is bounded by that of the last $J$ stages, of expectation $O_R(J n^2)=o(n^3)$ by the same calculation. On the exceptional event the $L^2$ bound and Cauchy–Schwarz suffice. By (20),
$$
 \mathbb E M_T^2=\mathbb E\sum_i v_i\sim n^3/(3L_0^2)
$$
using orthogonality and $L^2$ convergence. Finally (21) makes the centered loss negligible in $L^2$ on this scale, so (10) proves (3).

## 8. Scope, prior work and checks

The number of permitted turns is fixed, not a growing function of the target. We have not inferred a law for the maximum length at a fixed deadline by inverting (2): optimizing a mean for one objective need not optimize the other. Equations (1)–(3) concern the actual elapsed observation count, including rejected observations.

The source questions appear together in [Arlotto, Mossel and Steele, §7, preprint pp. 15–16](https://arxiv.org/pdf/1412.7985#page=15). The increasing-case CLT here concerns their *time-focused* problem. For comparison [Arlotto, Nguyen and Steele (2015)](https://doi.org/10.1016/j.spa.2015.03.009) obtain a CLT for the length selected under a fixed observation budget. [Gnedin and Seksenbayev (2021)](https://arxiv.org/abs/1904.11213) and their [diffusion study](https://arxiv.org/abs/2001.02249) treat optimal and near-optimal selection in a fixed-horizon Poisson model. The distinction is particularly relevant to (2), whose only near-optimality assumption beyond admissibility is a bound on the excess *mean time*.

Literature check, 12–13 December 2026: searches for quickest and time-focused selection, prescribed or fixed length, unimodal and monotone sequential selection, stopping-time fluctuations and CLTs, including arXiv, journal articles and public research listings, did not identify a matching prior fixed-target unimodal analysis or time-focused distributional theorem. This is a statement of search scope, not a claim of exhaustive priority. The monotone estimates credited in §1 are not claimed as new.

The proof is analytic. The companion Python file is a finite diagnostic for the direction changes, Bellman identities and estimates; no empirical fit or numerical limit is used as proof.
