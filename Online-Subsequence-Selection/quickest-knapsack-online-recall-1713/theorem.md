# A law of large numbers and its failure for quickest knapsack selection

## 1. Two ways to select a prescribed number

Inspect independent identically distributed nonnegative, finite costs $X_1,X_2,\ldots$. An online policy must select $n$ of them with total cost at most one, making irrevocable decisions at observation, using the past and independent randomness but not the future. Write $V_n$ for the infimum of the expected number of observations until completion, over policies feasible almost surely. Failure to complete has infinite cost. The corresponding prophet time is
$$
 \tau_n=\min\{k:\text{some }n\text{ of the first }k\text{ costs sum to at most }1\}.
$$
This is a stopping time; its advantage is *recall*. Write $M_n=\mathbb E\tau_n$. Always $M_n\le V_n$.

[Coffman, Flatto and Weber, §6, especially Theorem 9 (1987)](https://www.statslab.cam.ac.uk/~rrw1/publications/Coffman%20-%20Flatto-%20Weber%201987%20Optimal%20selection%20of%20stochastic%20intervals%20under%20a%20sum%20constraint.pdf#page=13) give $V_n\sim M_n$ with explicit first-order asymptotics under power behavior at zero. We give a distribution-free sufficient condition that allows even some very rapid lower-tail decay. Then we show that a smooth positive density away from zero does *not* suffice.

Here is the comparison quantity. Suppose $\Pr(X<1/n)>0$ and $\mathbb EX>1/n$, with infinite mean allowed. Take the lower quantile function $Q$ of $X$, and let $s=s_n\in(0,1)$ solve
$$
 \frac{1}{s}\int_0^s Q(u)\,du=\frac1n.                          \tag{1}
$$
The left side is continuous for $0<s<1$, and strictly increasing once above the essential infimum: at such a point some lower values are strictly smaller than the endpoint value, and adding further quantiles strictly raises the average. Its two endpoint limits give existence and uniqueness. If $U$ is uniform on $(0,1)$, then, **conditionally on $U\le s$**, define
$$
 Z=nQ(U),\quad D=(1-Z)_+,\quad P=(Z-1)_+,\quad
 m=m_n=\mathbb E D=\mathbb E P>0.                               \tag{2}
$$
We call $D$ the saving measured in units of one average slot. Quantile thinning is available even at atoms: given $X$, randomize uniformly between $F(X-)$ and $F(X)$, using their common value if equal. This realizes a uniform $U$ with $Q(U)=X$ almost surely. All expectations involving $D,P,Z$ use the conditional law (2).

**Theorem 1 (finite bound and weak law).** For $0<L\le1$ put
$$
 \alpha=\frac{\mathbb E(D-L)_+}{m}+\sqrt{\frac{L}{nm}}.
$$
Then
$$
 \frac{n}{s}\le M_n\le V_n,\qquad
 V_n\le\frac{n}{s}(1+36\alpha)\quad\text{if }\alpha\le1/16.        \tag{3}
$$
Consequently, along any sequence of targets tending to infinity, if $D_1,\ldots,D_n$ are independent with law (2) for that target and
$$
 \frac{\sum_{i=1}^n D_i}{nm}\longrightarrow 1
             \quad\text{in probability},                        \tag{4}
$$
then $V_n\sim M_n\sim n/s$. This holds even for distributions varying with the target, provided (1) is defined. Sufficient conditions include $nm\to\infty$ or $\mathbb E D^2/(n m^2)\to0$. No independence between $D$ and $P$ is assumed.

**Theorem 2 (isolated exceptions for one smooth law).** There exists a single distribution on $[0,\infty)$ with a $C^\infty$ density on the real line, strictly positive on $(0,\infty)$, flat at zero and having all positive moments finite, with the following properties. Let $N_1=12$, $N_{i+1}=(i+2)N_i$ for $i\ge1$. Then
$$
 \begin{aligned}
 V_n/M_n&\longrightarrow 1\qquad (n\to\infty,\ n\notin\{N_i\}),\\
 V_{N_i}/M_{N_i}&\longrightarrow
 R=\frac{\lambda+\min\{e^{-\lambda},(1-p)(1-e^{-\lambda/p})\}}
          {\lambda+e^{-\lambda}-e^{-\lambda/p}}
 \quad\text{with}\quad p=\frac8{25},\quad\lambda=\frac{57}{100}.
 \end{aligned}                                                   \tag{5}
$$
Here $1.17409<R<1.17410$. At these exceptional targets $N_i m_{N_i}\to\lambda$ and the normalized sum in (4) converges in law to $\operatorname{Poisson}(\lambda)/\lambda$, not to one. Thus the ratio has exactly two cluster points, even though no smoothness is lost on the positive half-line. We make no assertion that $R$ is a worst possible ratio, nor that (4) is necessary for $V_n\sim M_n$.

## 2. Proof of the finite bound

Let $u=Q(s)>1/n$. At the first feasible prefix the sum of all gains $(u-X_i)_+$ is at least $nu-1$. Each observation has expected gain $s(u-1/n)$ by (1), including any split atom, whose gain is zero. Wald's identity gives $M_n\ge n/s$. There is no integrability issue: waiting for $n$ costs below $1/n$ already has finite mean. Here and below the form of Wald's identity needed is immediate by summing over trials: reaching a trial is decided before its independent observation.

For the upper bound fix $L$ as in (3) and put
$$
 \varepsilon=\mathbb E(D-L)_+/m,\quad B=\mathbb E\min(D,L)^2,\quad
 \rho=4\alpha\le1/4.
$$
Then $B\ge(1-\varepsilon)^2m^2\ge(15m/16)^2$. We can choose a reserve saving $\delta\in[m/2,L]$ such that
$$
 q=\Pr(D\ge\delta),\qquad \delta q\ge B/(4L).                    \tag{6}
$$
In fact $L\ge(1-\varepsilon)m$ and
$B=\int_0^L 2t\Pr(D\ge t)\,dt$; the part below $m/2$ costs at most $m^2/4<B/3$.

First retain only observations of quantile at most $s$. From these, independently mark a candidate with probability
$$
 w(P)=\frac{1}{1+\rho P/m}.
$$
This second thinning suppresses unusually costly offers. Put $\pi=\mathbb E w$ and $A=\mathbb E[P(1-w)]$. We have
$$
 \pi\ge1-\rho,\qquad A\ge\frac{\rho m}{1+\rho},\qquad
 \mathbb E[P^2 w]=mA/\rho.                                      \tag{7}
$$
The first inequality follows from $1-w\le \rho P/m$, the second by convexity of $\rho x^2/(m+\rho x)$ on $x\ge0$, and the last by substitution.

Treat each candidate conservatively as costing $1+Y$ in the scaled budget $n$, with $Y=P-\min(D,L)$, an upper bound on $Z-1$. The successive candidates are iid with the $w/\pi$-weighted law. Under this law $Y$ has mean $-g$ and variance $\sigma^2$, with
$$
 g=\frac{A-\varepsilon m}{\pi},\qquad
 \rho m/2\le g\le4m/3,\qquad
 \frac{\sigma^2}{g}\le\frac{B+mA/\rho}{A-\varepsilon m}
                    \le\frac{5B}{\rho m}.                      \tag{8}
$$
Indeed $D>0$ forces $w=1$, $A\ge4\rho m/5$, and $\varepsilon\le\rho/4$, so $A-\varepsilon m\ge\rho m/2$ and $A/(A-\varepsilon m)\le2$. Also $m^2\le(16/15)^2 B$.

Accept candidates successively unless accepting candidate $i$ would leave less than $(n-i)(1-\delta)$ of the scaled budget under this conservative accounting (in particular, less than zero at the last step). On the first such failure reject the triggering candidate, abandon both the second thinning and the candidate rule, and fill the remaining $k=n-i+1$ slots with offers of quantile at most $s$ having $D\ge\delta$. Each costs at most $1-\delta$ in scaled units. The initial reserve and each previous check ensure that this is feasible on every such path. Both phases finish almost surely, since the required offer probabilities are positive. If there is no switch put $k=0$.

To estimate $\mathbb E k$, form the centered candidate sums $S_i=\sum_{h=1}^i(Y_h+g)$ and let $J$ be the switch index, or $n$ if there is no switch. Then $\mathbb E S_J^2=\sigma^2\mathbb E J\le n\sigma^2$ by bounded stopping. At a switch,
$$
 S_J> Jg+(k-1)\delta\ge n\min(g,\delta)\ge
 \max\{ng/3,L\}.
$$
Indeed $g\le3\delta$ and $n\min(g,\delta)\ge n\rho m/2\ge2\sqrt{nmL}\ge L$. Hence $k\le 1+S_J/\delta\le2S_J/\delta$ on this event, and
$$
 \mathbb E k\le\frac{6\mathbb E S_J^2}{ng\delta}
             \le\frac{30B}{\rho m\delta}.                       \tag{9}
$$
The first phase costs at most $n/(s\pi)$ in expectation, the second $\mathbb E k/(sq)$. By (6)–(9), the mean divided by $n/s$ is at most
$$
 \frac{1}{1-\rho}+\frac{120 L}{\rho n m}
 \le 1+\left(\tfrac{16}{3}+30\right)\alpha
 \le 1+36\alpha.
$$
This proves (3).

## 3. Why the weak law is the relevant test for this bound

We show that (4) holds exactly when one can choose $L=L_n\in(0,1]$ with $\alpha\to0$. If such cutoffs exist, clipping all $D_i$ at $L$ costs $\varepsilon$ in mean after normalization; the clipped normalized sum has variance at most $L/(nm)$ and mean $1-\varepsilon$. This proves (4).

Conversely, set $H=D/(nm)$ and $z=\mathbb E(1-e^{-H})\le1/n$. Under (4), bounded convergence in probability gives $(1-z)^n\to e^{-1}$, so $nz\to1$. Thus
$$
 n\mathbb E(H-1+e^{-H})\to0.
$$
For every $a>0$ the function $(h-1+e^{-h})/h$ is bounded below by a positive constant on $[a,\infty)$. It follows that
$\mathbb E[D\,\mathbf 1_{\{D\ge a n m\}}]/m\to0$. By choosing $a=a_n\downarrow0$ sufficiently slowly and setting $L=\min(1,a_n n m)$ we get $\alpha\to0$. This proves the weak-law assertion. Taking $L=1$ suffices if $nm\to\infty$. Alternatively the variance criterion in Theorem 1 follows from Chebyshev's inequality.

For example, $F(x)=\exp(-1/x)$ for $x>0$ has density flat at zero and $nm$ does **not** diverge, yet $V_n\sim M_n\sim n e^{n-1}$. Write $X=1/E$ with $E$ exponential of mean one. By memorylessness, at quantile $s=e^{-a}$ the conditional cost has law $1/(a+E)$. Equation (1) gives $n-1\le a\le n$ by Jensen and the upper bound $1/a$. Expanding $1/(a+E)=1/a-E/a^2+E^2/[a^2(a+E)]$ gives $a=n-1+O(1/n)$. Now $nD=n(1-n/(a+E))_+\to(E-1)_+$ in the same coupling, dominated by $2E$ for $n\ge2$. Thus $nm\to e^{-1}$ and $n^2\mathbb E D^2\to 2e^{-1}$. The variance criterion applies.

## 4. A finite comparison game with three types

We now prove Theorem 2. Consider first an ideal iid stream with types low, high and bargain, of probabilities $p,q,r>0$, respectively, summing to one. Here $q$ is new notation. A selection of $N$ is valid if either all are lows or it contains at least one bargain. Write $U_N$ for the optimal online mean time and $B_N$ for the mean with recall, in this ideal stream.

If a bargain is mandatory with $j\ge1$ slots still open, the optimal time is the maximum of $j$ and the first future bargain time: accept everything except that the last slot is reserved if needed. Its mean is
$$
 W_j=j+\frac{(1-r)^j}{r}.
$$
If no high or bargain has yet been accepted, let $U_j$ denote the remaining optimum with $j$ slots. A policy that does not commit to any high until it has a bargain (accepting all lows and bargains, then everything after the first bargain) has mean
$$
 A_0=0,\qquad (p+r)A_j=1+r(j-1)+p A_{j-1},\qquad
 A_j=j+\frac{q}{r}\left[1-\left(\frac p{p+r}\right)^j\right].
$$
In particular $U_j\le\min(A_j,W_j)$ for $j\ge1$. The following finite lower bound is uniform:
$$
 \min(A_j,W_j)-1\le U_j\le\min(A_j,W_j).                        \tag{10}
$$

Indeed $U_0=0$, $U_1=1/(p+r)$. For $j\ge2$ the post-acceptance continuation costs are $j-1$ on a bargain, $U_{j-1}$ on a low and $W_{j-1}$ on a high, in increasing order. The Bellman root $v$ satisfies
$$
 1=r(v-j+1)_++p(v-U_{j-1})_++q(v-W_{j-1})_+.
$$
This root is valid for arbitrary adapted policies. Before the first acceptance the expected positive drop from $v$ per trial is one, and the cumulative positive drops through that acceptance dominate the actual drop. Summation and induction give the lower bound; waiting for a strict improvement attains it. At $v=U_{j-1}$ the right side is at most $(1-r)^{j-1}<1$. Thus lows and bargains are accepted. Rejecting highs at this state gives value $[1+r(j-1)+p U_{j-1}]/(p+r)$; accepting them gives
$$
 C_j=1+r(j-1)+pU_{j-1}+qW_{j-1}=W_j-p(W_{j-1}-U_{j-1}).
$$
The latter action is optimal exactly when $C_j\ge W_{j-1}$, i.e.
$$
 p(W_{j-1}-U_{j-1})\le 1-(1-r)^{j-1}.
$$
Use acceptance at equality. Once this occurs, the gap $W_j-U_j$ equals $p(W_{j-1}-U_{j-1})\le1$ and the criterion remains true at all higher indices. At earlier indices $U_j=A_j$. This proves (10).

Fix $0<p<1$ and $\lambda>0$, and take $r=\lambda/N,\ q=1-p-r$, for $N$ sufficiently large. Equation (10) gives
$$
 \frac{U_N}{N}\ \longrightarrow\
 1+\frac{\min\{e^{-\lambda},(1-p)(1-e^{-\lambda/p})\}}{\lambda}.
                                                                    \tag{11}
$$
With recall, after $k\ge N$ observations the target is still impossible exactly if no bargain occurred and there are fewer than $N$ lows. This has probability
$$
 (1-r)^k\Pr\bigl(\operatorname{Bin}(k,p/(1-r))<N\bigr).
$$
For $k=\lfloor tN\rfloor$ and $t\ge1$ this tends to $e^{-\lambda t}\mathbf 1_{\{t<1/p\}}$ except possibly at $1/p$, and is bounded by $e^{\lambda}e^{-\lambda t}$. Integrating the step tails gives
$$
 \frac{B_N}{N}\ \longrightarrow\
 1+\frac{e^{-\lambda}-e^{-\lambda/p}}{\lambda}.                  \tag{12}
$$

## 5. Embedding all targets into one smooth density

Fix the parameters of (5). For an integer $N\ge12$ define two open intervals
$$
 \begin{aligned}
 I_N&=(N^{-1}-1/(4N^3),\,N^{-1}-1/(8N^3)),\\
 J_N&=(N^{-1}+1/(3N^2),\,N^{-1}+1/(2N^2)).
 \end{aligned}
$$
Write $l_N=\inf I_N$, $u_N=\sup J_N$. A bump on an interval means a translated, rescaled copy of one fixed smooth probability density supported on $[0,1]$ and positive inside, for instance the normalization of $\exp(-1/(x(1-x)))$ there and zero elsewhere.

Choose $w_1=1/2$ and $w_{i+1}=w_i\lambda/N_i$. At scale $N=N_i$ place bumps on $I_N,J_N$ of respective masses $p w_i$ and $(1-p-\lambda/N)w_i$. These sum to $w_i-w_{i+1}$. Add a filler of mass $1/2$ with density proportional to $\exp(-1/x-x)$ on $x>0$, zero elsewhere. This defines a probability density strictly positive for all $x>0$. Every fixed positive moment is finite. The bump supports are disjoint across scales and disjoint within a scale. For each derivative order $h\ge0$ the uniform norm of the pair of derivatives at scale $i$ is $O_h(w_i N_i^{3(h+1)})$. Since $\log N_i=O(i\log(i+1))$ whereas $-\log w_i$ is of order $i^2\log(i+1)$ by the product formulas, the derivative series converge uniformly at every order. All these derivatives vanish at zero. The filler has the same flatness by direct differentiation.

It is convenient to generate the random mixture label along with each observation. It confers no advantage: after seeing the cost, one can draw the label from the conditional weights of its mixture densities using fresh independent randomness. Conversely, a policy observing only the cost can be used unchanged if labels are visible. All constructions below therefore apply to the original model.

Fix scale $i$, set $N=N_i$, $K=N_{i+1}$, and call a draw **effective** if it belongs to a bump of index at least $i$, so its probability is $w_i$. The effective subsequence consists of iid labels low ($I_N$), high ($J_N$), bargain (all later bumps), with probabilities $p,1-p-\lambda/N,\lambda/N$. From $K\ge3N$ and $K=o(N^2)$ we have, for all sufficiently large $i$,
$$
 \begin{gathered}
 N\sup I_N<1,\qquad (N-1)l_N+\inf J_N>1,\qquad
 (N-1)u_N+u_K<1,\\
 (N+1)l_N>1,\qquad N l_N+l_K>1.                               \tag{13}
 \end{gathered}
$$
For example the second inequality gains at least $(1/3-1/4)/N^2$ over one, the third has slack at least $1/(2N)-u_K>0$, and the last uses $l_K>1/(4N^2)$. Thus **on effective items alone**, at target $N$ feasibility is exactly the ideal three-type rule.

Let $b_i=1/(2N_{i-1})$ for $i\ge2$. All earlier bumps cost at least $b_i$, which exceeds $u_N$ for large $i$. The unconditional probability $e_i$ of a filler draw below $b_i$ satisfies
$$
 e_i\le C b_i e^{-1/b_i}=o(w_i/N^A)\qquad\text{for every fixed }A>0. \tag{14}
$$
Indeed $N_{i-1}$ grows faster than $i^2\log(i+1)$. Apart from these exceptional filler draws at most $b_i^{-1}=o(N)$ ineffective items can belong to a feasible selection.

## 6. Transfer at an exceptional target

For $n=N$ use the ideal game from §4. For $n=N+j$ with **fixed** integer $j\ge1$, use the following different ideal game: select $n$ effective items, including at least $j+1$ bargains. This is sufficient in the real model for large $i$, since $(N-1)u_N+(j+1)u_K<1$ as $K/N\to\infty$. In this game the online and recall optima coincide pathwise: wait for both $n$ effective arrivals and $j+1$ bargains, accepting all bargains up to completion and at most $N-1$ other items. Their common mean is $O_j(N)$, bounded by $n+(j+1)N/\lambda$. The comparison for $j=0$ is of course different.

We give a common transfer estimate for either ideal game. Let $A$ denote the optimal mean in effective observations, online or with recall, and $T$ the completion time of any corresponding real strategy with finite mean (take $T=\tau_n$ for recall). Write a draw as bad if it is an exceptional filler from (14), or, **only when $j\ge1$**, it belongs to a bump of index at least $i+2$. The bad probability is
$$
 d_i=e_i+\mathbf 1_{\{j\ge1\}}w_{i+2}=o(w_i/N).                  \tag{15}
$$
The second term uses $w_{i+2}/w_i=\lambda^2/(NK)$.

Suppose no bad draw occurred by $T$. Among the selected real items there are at most $b_i^{-1}$ ineffective ones. For $j=0$, either all are effective lows, or there must be a bargain, since an ineffective item costs at least as much as a high and (13) rules out one high among $N$ nonbargains. For $j\ge1$ there must be at least $j+1$ bargains: otherwise at least $N$ items cost at least $l_N$, and all others cost at least $l_K$, contradicting (13). In each case the selected effective items can be retained, and their number brought up to $n$ by adding arbitrary future effective draws. In the all-lows case no addition is needed.

Here is the online justification of that comparison, including arbitrary history-dependent real strategies. On an iid ideal stream simulate the real stream, using independent randomness to generate the geometric gaps, their ineffective marks, and the conditional details of each effective observation given its label. A label is accessed only when that effective observation is reached. Follow the real decisions on effective items subject to the following safeguards:

* For $j=0$, reject a final selection that would violate the ideal rule.
* For $j\ge1$, never take more than $N-1$ nonbargains.

Continue the simulation through $T$, even if an ideal decision diverges; one can ignore any observations after ideal completion. If there is no bad draw through $T$, the safeguards never interfere, by the preceding paragraph. At $T$ at most $b_i^{-1}$ more effective observations are then needed. If there is a bad draw, the ideal prefix is still completable, with conditional expected additional cost at most $C_j N$ effective observations: for $j=0$ reserve a last slot for a bargain if needed, and for $j\ge1$ wait for the missing bargains while respecting the cap. The bound $n+(j+1)N/\lambda$ suffices. Future simulated draws are fresh because $T$ is a stopping time, with no information about future effective labels. In particular, if $T$ falls in a gap one need not inspect the next effective label before starting the repair.

With recall use the same argument even more directly: at $T$ keep the effective part of a feasible set in the good case; in the bad case simply start anew on future effective observations. The resulting expected bound applies to the first ideal feasible prefix, which can be no later.

The expected number of effective observations through $T$ is $w_i\mathbb ET$ and the probability of at least one bad draw by $T$ is at most $d_i\mathbb ET$, both by summing over reached trials. We have proved
$$
 A\le (w_i+C_j N d_i)\mathbb ET+b_i^{-1}.
$$
Conversely, implementing the ideal policy while ignoring all ineffective arrivals, or using only the corresponding prefixes for recall, costs at most $A/w_i$ in real expectation. Since $A\ge N$, (14)–(15) and $b_i^{-1}=o(N)$ show
$$
 \text{real optimum}=(1+o(1))\, A/w_i                          \tag{16}
$$
for each fixed $j\ge0$ and each information model. Equations (11)–(12) give the second line of (5); for every fixed $j\ge1$, (16) gives ratio tending to one.

## 7. Intervening targets and the failed weak law

Suppose $n=N+j<K$ with $j\to\infty$. At least $j$ selected items must cost **less** than $l_N$, since $(N+1)l_N>1$. Such draws have probability at most $w_{i+1}+e_i$. It follows that
$$
 M_n\ge j/(w_{i+1}+e_i).
$$
For the online upper bound take
$$
 h=\left\lceil\frac{n u_N-1}{u_N-u_K}\right\rceil.
$$
This is at most $n$ since $(K-1)u_K<1$. It is at least $j$ and is $j(1+o(1))$, since the numerator is $j u_N+1/(2N)$ and $u_K/u_N\to0$. Take the first $h$ bargains and the first $n-h$ draws from the two scale-$i$ bumps. Their total cost is at most $h u_K+(n-h)u_N\le1$. Thus
$$
 V_n\le\frac{h}{w_{i+1}}+\frac{N}{w_i-w_{i+1}}
      =(1+o(1))\frac j{w_{i+1}},
$$
using $Nw_{i+1}/(w_i-w_{i+1})=O(1)$. This covers every diverging $j$ between adjacent scales. Together with the fixed positive $j$ cases, the first line of (5) follows by subsequences.

At target $N$ the conditional law (2) includes the entire effective population for large $i$. In fact the unnormalized expected saving minus excess, integrated over costs $\le u_N$, is at least
$$
 w_i\left[\frac{\lambda}{N}(1-Nu_K)-\frac{1}{2N}\right]-e_i>0
$$
since $\lambda>1/2$ and $Nu_K\to0$. Hence the quantile cutoff in (1) lies above $u_N$. The total expected positive saving in the original distribution is $(\lambda+o(1))w_i/N$: low contributions are at most $w_i/(4N^2)$, bargains save between $1-Nu_K$ and one, and any other saving comes from exceptional fillers. Under (1) the excess balances this saving, so the mass included with cost at least $b_i$ is at most $O(w_i/N)/(N b_i-1)=o(w_i/N)$. This leaves only $e_i$ as possible extra mass. Therefore
$$
 s_N=w_i+o(w_i/N),\qquad N m_N\to\lambda.
$$
In $N$ independent draws from the conditional law, the number of bargains is binomial with probability $w_{i+1}/s_N\sim\lambda/N$ and converges to $\operatorname{Poisson}(\lambda)$. The expected absolute difference between their count and the total saving tends to zero: each bargain differs by at most $N u_K=o(1)$, the low contributions sum to at most $1/(4N)$, and the expected number of exceptional fillers is at most $N e_i/s_N=o(1)$. This proves the claimed failure of (4). Finally the numerical bounds on $R$ in (5) follow, for example, by using the adjacent Taylor polynomials through degrees 18 and 19 for both exponentials. This completes Theorem 2.

**Corollary (prescribed cluster sets).** Every closed $S\subset[1,R]$ containing 1 is the exact cluster set of $V_n/M_n$ for a single law of the same smoothness and positivity.

Indeed vary the parameter $p$ of the low bump with $i$, taking $0<p_i\le8/25$ and leaving $\lambda$ fixed. All smoothness bounds, feasibility checks, and transfer estimates still hold. In (11)–(12), along a subsequence with $p_i\to p_*\in[0,8/25]$, use $p_*$ in the limit formula, interpreting $e^{-\lambda/0}=0$. At zero the binomial tail comparison follows from Markov's inequality for every fixed $t$, and $(1+\lambda/(N p_i))^{-N}\le(1+\lambda/p_i)^{-1}\to0$. The formula in (5) is continuous on this parameter interval, with endpoint values $1,R$. Choose a sequence of points in $S$ with cluster set $S$ (for example concatenate finite $1/k$-nets), and for its $i$th point choose $p_i>0$ making the formula differ by at most $1/i$, by the intermediate value theorem and continuity at zero. Compactness and the subsequential limit just proved give precisely the specified cluster set at exceptional targets, while all other targets add only 1.

## 8. Scope and related work

[Chen, Nair, Odlyzko, Shepp and Vardi (1984)](https://faculty.wharton.upenn.edu/wp-content/uploads/2012/04/Optimal-sequential-selection-of-n-random-variables.pdf) study optimal fixed-count sequential selection. The [1987 Coffman–Flatto–Weber paper](https://doi.org/10.2307/1427427) explicitly compares the dual quickest-selection objective with the first feasible prefix under recall in §6. The examples here do not contradict their power-tail asymptotics. [Rhee and Talagrand (1991)](https://doi.org/10.2307/3214697) treat the other direction: maximizing expected selected count under a prescribed observation horizon, with very general distribution and budget choices. A first-order count asymptotic does not in itself control the time to hit a given integer target. In particular, the failure in (5) is for the **time** objective.

A 13 December 2026 search checked the fixed-count, quickest-selection, threshold, prophet, and online/offline sum-constraint literature. We did not locate the weak-law test above or the smooth prescribed-cluster construction, but make no priority claim. Neither theorem here is a disproof of a stated conjecture from the cited papers. The proofs are analytic; the companion exact diagnostics check finite instances and constants, not the asymptotic assertions.

