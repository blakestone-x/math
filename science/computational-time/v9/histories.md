# One population can alternate between every speed regime

## 1. Statement and interpretation

One fixed reproduction law can alternate indefinitely between the standard logarithmic correction, its cancellation, its reversal, a changed leading constant and a changed exponent. This is possible while the mean offspring measure is fixed. We characterize the possible sets of joint subsequential limits of these three speed statistics. We also give an obstruction to deciding whether a limit exists from observations with **increasing** capacity.

Here speed denotes advance per generation. Generations and the rule of selection are inputs. These are results about the inference of a growth law from limited records. They do not recover physical time from first principles.

Use the nonextinguishing bounded-displacement branching walk of [the width paper](../v8/width.md), with independent families, $1<\mathbb E J<\infty$, and a finite positive critical tilt $\theta$ with $\sigma^2=\theta^2\psi''(\theta)>0$. No logarithmic moment is imposed. Define
$$
 \begin{aligned}
 L&=\log N,\qquad K=\pi^2\sigma^2/2,\qquad A_N=\theta(v-v_N),\\
 z_N&=\frac{L+3\log L-\sqrt{K/A_N}}{\log L},\qquad
 q_N=\frac{L^2A_N}{K},\qquad e_N=-\frac{\log A_N}{\log L}.
 \end{aligned}
$$
Take $N$ sufficiently large. Read these as the loss from the predicted width coefficient 3, the ratio to the standard leading deficit and the effective power of $1/L$. Each $v_N$ is a limiting velocity at fixed $N$ before capacities increase.

**Proposed classification, conditional on the specified estimates from release 8.** The possible cluster sets of $(z_N,q_N,e_N)$ are exactly the nonempty closed subintervals, singletons included, of the following ordered arc. Use the usual compactification at infinity in the first two coordinates.

| In order along the arc | Joint limits |
|---|---|
| Width changes | $(z,1,2)$ from $z=0$ to $+\infty$ |
| Leading constant changes | $(+\infty,q,2)$ from $q=1$ to $+\infty$ |
| Exponent changes | $(+\infty,+\infty,e)$ from $e=2$ down to 0 |

Adjacent rows share an endpoint. Every subinterval can be attained using just a common zero-or-one jump per family, with success probability $1/4$, independent of the number $J$ of identical copies. In all these examples $\mathbb E J=2$. In fact for any chosen finite ceiling $M$ the examples for **all** intervals can have identical retained histories at all capacities up to $M$. This extends [the earlier finite coupling](../v8/indistinguishable.md) to oscillation within a single model. It does not use a spectral formula for arbitrary irregular tails.

The last section shows that even a procedure allowed to query the exact clipped reproduction distributions at arbitrarily large finite capacities cannot consistently decide on every such law whether the effective exponent converges. We distinguish learning the law in the limit from deciding this property by a converging sequence of predictions.

## 2. Why holes are impossible

We give the inputs from release 8 explicitly in Section 3. They imply $A_N\to0$ and
$$
              \sqrt{K/A_N}\le L+3\log L+O(1).
$$
Thus all cluster points have $z\ge0$, $q\ge1$, and $0\le e\le2$. A finite $z$ forces $q=1$. A finite $q$ forces $e=2$. This gives exactly the three allowed portions. Use the scalar coordinate
$$
 s_N=\frac{(z_N)_+}{1+(z_N)_+}
             +(1-1/q_N)_+ +(1-e_N/2)_+ .
$$
The limiting coordinate is a continuous strictly increasing bijection of the arc onto $[0,3]$.

The speeds $v_N$ are nondecreasing by matching the smaller population by rank to the top ranks of the larger one and using identical family lists on matched parents. Consequently $A_N$ is nonincreasing. All three summands increase weakly with $A$ at fixed $L$. Hence an upward jump in $s_N$ is at most the change obtained by increasing $L$ to $\log(N+1)$ with $A=A_N$ held fixed. On that short interval the derivative of $z$ is
$$
            \frac{\log L-1+\sqrt{K/A}/L}{(\log L)^2}.
$$
It stays bounded by the width bound. The derivative of the second term on its positive set is at most $2/L$, and that of the third is bounded since $|\log A|=O(\log L)$. Taking positive parts preserves the Lipschitz bounds. Thus upward jumps tend to zero. Between the lower and upper limit the sequence must cross each intermediate level upwards infinitely often. This proves that the cluster set is an interval. No bound on downward jumps is needed.

## 3. Tail envelopes

Write $F(t)=Q(\log J>t)$ for the marked tail of [the width paper](../v8/width.md). The following family of reference tails is indexed in order by $0\le s\le3$. All entries refer only to sufficiently large $t$.

| Index | $h_s(t)$ |
|---|---|
| $s=0$ | $t^{-4}$ |
| $0<s<1$ | $(\sigma^2/2)\,[s/(1-s)]\,t^{-3}$ |
| $s=1$ | $t^{-5/2}$ |
| $1<s<2$ | $c_s t^{-2}$, where $\mathcal E(c_s)=K/(2-s)$ |
| $s=2$ | $(\log t)t^{-2}$ |
| $2<s<3$ | $t^{-2(3-s)}$ |
| $s=3$ | $1/\log t$ |

Here $\mathcal E$ is the inverse-square ground energy of [equation (1) in the leading-speed paper](../v8/leading.md). It is continuous by the variational formula and Hardy's inequality (or concavity in the interior and the sine test at zero). Increasing $c$ by $a>0$ increases the quotient by at least $a$. Thus $c_s$ is well defined and unique. For $s<t'$ the corresponding reference functions are eventually ordered $h_s<h_{t'}$.

We need two one-sided implications:
$$
 \liminf_{t\to\infty} F(t)/h_s(t)\ge1\ \Longrightarrow\ \liminf s_N\ge s,
 \qquad
 \limsup_{t\to\infty} F(t)/h_s(t)\le1\ \Longrightarrow\ \limsup s_N\le s.       \tag{1}
$$
Here and below conclusions use the proof estimates from release 8, which remain research drafts. We detail the one-sided uses because comparison of mean measures by itself does not imply speed order.

**Cubic tails.** Using the zero minorant in Sections 2–3 of [the width calculation](../v8/width.md) gives the universal upper width bound in Section 2 here. If $\liminf t^3 F(t)\ge c>0$, use the minorant $G(t)=c'/(t+d)^3$ for $0<c'<c$ and large fixed $d$. The same argument as Section 7 there uses the actual tail for the nonlinear saving and the minorant for the positive forcing. Applying its borderline phase evaluation to $G$ gives $\liminf z_N\ge 2c'/\sigma^2$. Send $c'\uparrow c$. In the other direction $\limsup t^3 F(t)\le c<\infty$ gives a finite second log moment. The bounded or divergent alternatives of the width proof then give $\limsup z_N\le 2c/\sigma^2$, since the phase integral is at most $(c+o(1))\log L+O(1)$ by bounding the squared sine factor by $t^2$. This includes $c=0$ by arbitrary positive upper bounds. Together these facts give (1) in the first portion.

**Quadratic tails.** If $\liminf t^2 F(t)\ge c$, Section 1 of [the leading-speed argument](../v8/leading.md) uses only this lower bound to give $\liminf q_N\ge\mathcal E(c)/K$ by first using $c'<c$. If $\limsup t^2 F(t)\le c$, use the return construction of Sections 2–3 there with $c'>c$ and the cutoff $\log J\le\eta L+x$. After discarding the marked families, the remaining weighted mass factor before spatial killing at $x$ is
$e^a(1-F(\eta L+x))$. Thin independently to make this factor exactly
$$
                 e^a\left(1-\frac{c'}{(\eta L+x)^2}\right).
$$
The normalized steps before spatial killing are unchanged by the extra thinning. They differ from the original centered steps up to deterministic drift by resampling with probability $O(L^{-2})$. Thus the same diffusive return proof applies with $c'$ and gives $\limsup q_N\le\mathcal E(c')/K$. Send $c'\downarrow c$. These estimates give (1) in the middle portion, including $s=1$ by combining the cubic lower implications for all finite amplitudes and the quadratic upper implication at zero.

**Other powers.** Uniformly for all large $N$ for a fixed law,
$$
        (1-o(1))F(2L)\le A_N\le C(F(L/2)+L^{-2}).                 \tag{2}
$$
For the lower inequality truncate each family to its $N$ best children, which leaves the selected process unchanged. On $J>N^2$ the truncated fraction of tilted mass retained is $O(1/N)$ by bounded jumps. Iterating the exponential first moment bounds the speed as in Section 1 of the leading-speed proof. For the upper inequality take constant cutoff $\log J\le L/2$, strip width $L/4$, and $a=2F(L/2)+2R/L^2$ with $R>16K$. Put $f=F(L/2)$. Under the marked step tilted by $\exp(s'Y)$ and restricted to that cutoff, one can center $Y-a$ with $s'=O(f+L^{-2})$ by the same bounded-step calculation as in Section 3 of the leading-speed proof. Before spatial killing the log weighted mass is $a-f+O((f+L^{-2})^2)\ge R/L^2$. Thin it down to $R/L^2$ in log units. The constant-potential return argument there and its equation (4) give (2), without regular variation. In particular $A_N\to0$. Applying (2) gives (1) on the final portion, including $s=2$ together with the quadratic lower implication for every finite amplitude. It also handles $s=3$.

In particular $F(t)\sim h_s(t)$ implies convergence to the corresponding point of the arc. The two-sided envelope argument is needed to exclude excursions beyond the desired endpoints in a law that alternates between tails.

## 4. An exact splice preserving all visible distributions

Fix two endpoints $0\le a\le b\le3$. Take the common-jump reproduction model in Section 1. Its marked tail is the size-biased tail, with $Q(J=j)=j\Pr(J=j)/2$. For a decreasing nonnegative sequence $H_k\to0$ starting at a large $m$, put
$$
       p_k=\Pr(J=2^k)=2^{1-k}(H_k-H_{k+1}),\quad k\ge m .
$$
The total unmarked mass of this part is $P=\sum_{k\ge m}p_k$, its contribution to the mean is $D=2H_m$, and at large $t$,
$$
              F(t)=H_{\lfloor t/\log 2\rfloor+1}.
$$
We choose the initial sequence $H_k=h_a(k\log2)$. To begin with any chosen fixed observation ceiling $M\ge2$, put $B=2M$ and $q=1/(B-1)$. Take $2^m>B$, assign mass $1-q$ at 1, mass $(D-BP)/(B-M)$ at $M$ and the remaining mass $q-P-(D-BP)/(B-M)$ at $B$. These are nonnegative for sufficiently large $m$, and the mean is 2. Thus all endpoint choices have exactly the same clipped law at $M$, as in [the finite construction](../v8/indistinguishable.md).

Suppose the current sequence agrees eventually with $h_r(k\log2)$ for $r=a$ or $b$. To switch to $s=a$ or $b$ choose an arbitrarily large integer $n$ well inside that final portion. First leave the sequence unchanged through $2n$ and set
$$
     H'_k=\min(H_{2n},h_s(k\log 2))\quad (k>2n).
$$
It eventually equals the new tail. Now change just $H'_{n+1}$ by adding
$$
              -2^{n+1}\sum_{k>2n} 2^{-k}(H'_k-H_k).              \tag{3}
$$
This is $O(2^{-n})$. For each reference function the two adjacent gaps at $n+1$ exceed a fixed inverse power of $n$ for large $n$, by differentiation. Thus (3) preserves monotonicity. The exact identity
$$
 \sum_{k\ge n}2^{-k}(H_k-H_{k+1})
     =2^{-n}H_n-\sum_{k>n}2^{-k}H_k
$$
shows that the total probability above or at $2^n$ did not change. Its contribution to the mean is also unchanged, since $H_n$ is fixed. The entire law of $\min(J,2^n)$ is therefore preserved. This is stronger than approximate equality in total variation.

Use successively larger cuts in unchanged final portions, with $n_{\rm next}>2n+2$. The pointwise limit has exactly the frozen clipped distributions. Indeed away from the isolated corrections the new tail lies between $h_a(k\log2)$ and $h_b(k\log2)$ by monotonicity and ordering. At the corrected sites the relative error is $o(1)$ even compared to the smaller envelope. These bounds imply $H_k\to0$, so the telescoping mean loses no mass at infinity and the probability identity passes to the limit by dominated convergence. In the notation of (1) the limiting law satisfies the lower envelope for $a$ and upper envelope for $b$. Rounding $t$ to the next multiple of $\log2$ has relative effect $o(1)$ on either reference tail.

At each stage the current law eventually has a pure reference tail. Choose a capacity strictly above all preceding cuts where the scalar coordinate is within $1/j$ of its current reference index, with $j$ the stage. Then take the next cut **above** that capacity. The velocity at the chosen capacity is frozen exactly, since each family copies a common jump and only the clipped multiplicity matters. By alternating endpoints we force both as subsequential limits of a single law. Equation (1) excludes all points outside, and Section 2 fills the interval. For a singleton just use the pure reference tail. This proves the classification.

The [finite diagnostic](histories_check.py) performs three successive splices in exact fractions. It checks 560 clipped laws, including preservation of the earlier ceilings after subsequent changes. The law differs at one slot beyond each new ceiling. The cuts must be in strictly decreasing portions as required above. Moving the compensating atom during a constant portion can violate monotonicity.

## 5. No universally consistent decision from growing ceilings

Even suppose an observer gets an oracle for the **exact distribution** of $\min(J,m)$ at any requested finite integer $m$. At stage $j$ the observer can choose queries adaptively, use previous answers and private randomness, and make any number of queries finite almost surely through that stage. The observer must output a yes or no decision. Any finite experiment with retained positions and family histories is covered, as are arbitrarily long simulations at bounded capacities based on these distributions.

There is no such sequence of decisions consistently answering, in probability for every law in this class, whether $e_N$ converges as $N\to\infty$. The same impossibility holds for convergence of $q_N$ or $z_N$ separately, even when convergence to infinity counts as convergence. The decision claim conditional on the stated speed estimates already holds on the constructed examples.

To prove it for the exponent take endpoints strictly inside the last portion, for instance $a=9/4$ and $b=11/4$. If a procedure succeeds on every eventually pure continuation, at stage of construction $i$ choose a sufficiently late decision time $j_i>j_{i-1}$ at which it answers yes on the current pure continuation with probability at least $1-2^{-i}$. As above, choose a witness capacity close to the current endpoint. Take the cut $2^n$ beyond that witness and so large that with probability at least $1-2^{-i}$ all oracle queries through $j_i$ on this continuation are at most $2^n$. This is possible by almost sure finiteness. Under the common random seed the final law gives identical answers and query choices on that event, since all the required clipped distributions are frozen. At decision times $j_i$ it therefore receives yes with probability at least $1-2^{1-i}$. In fact almost surely all but finitely many of these decisions say yes by summability. Yet the final law has two different subsequential exponents. This contradicts consistency in probability. For the ratio use two endpoints strictly inside the middle portion. For the width loss use two strictly inside the first portion. In this last example even $\mathbb E[J(\log J)^p]$ is finite for every $0<p<3$ by the upper envelope.

This obstruction concerns a yes-or-no decision across a class admitting nonconvergent laws. It does not preclude estimating the exponent on a class promised to have a limit. The pair of alternatives is never claimed to have identical clipped laws at *all* capacities, which would determine the full distribution.

## 6. A separate elementary route for exponents

The results about $e_N$ alone, including impossibility of detecting convergence, can be separated from the sharp speed proofs. For bounded displacements as in Section 1 put
$$
        b(t)=\min\{2,-\log F(t)/\log t\}\quad(t>1)
$$
with $b=2$ when $F=0$. We claim the exact description
$$
       \operatorname{Clust}(e_N)
           =[\liminf_{t\to\infty} b(t),\ \limsup_{t\to\infty} b(t)] .     \tag{4}
$$
This section proves it directly using coarse bounds, without a sharp coefficient, approximation by a singular differential operator, or a regular-variation assumption. The proof is a separate candidate for review.

Recall the normalization $Y_i=\theta(v-X_i)$ and $\mathbb E\sum_i e^{-Y_i}=1$. Under $Q$, which weights child $i$ by $e^{-Y_i}$ in expectation, the distinguished $Y$ is centered, bounded and has variance $\sigma^2>0$. The fixed-capacity speed exists by subadditivity of the leader from a flat start using generation arrays indexed by decreasing parent rank. Sorted updates commute with translations and preserve componentwise order. The bounded jumps give integrability, so Kingman's theorem gives convergence in mean and almost surely. For fixed $N$ independent blocks of $\lceil\log_2N\rceil$ generations have a fixed positive probability of every parent having at least two children throughout. After such a block the spread is at most twice its length times the jump bound by doubling the descendants of the original leader or better replacements. Between such blocks it grows by at most twice the bound per step. Geometric waiting times give a common speed in mean and almost surely for every rank.

We prove for constants depending on the law,
$$
         c(F(2L)+L^{-2})\le A_N\le C(F(L/4)+L^{-2}) .                \tag{5}
$$
The family truncation bound in Section 3 already gives the lower $F(2L)$ term by the exponential first moment. For the other lower term take $a=K/(32 L^2)$ and measure positions relative to a frame with step $\theta v-a$ in scaled units. Put $g(x)=\sin(\pi(x+L)/(4L))$ and $f(x)=e^{-x}g(x)/g(0)$ for $0\le x\le2L$. Set $f=1$ to the left and $f=0$ to the right. On the strip enlarged by the fixed step bound the sine is positive, uniformly bounded below, and the unclipped expression decreases. For $0\le x\le2L$,
$$
 \mathbb E\sum_i f(x+Y_i-a)
 \le \frac{e^{-x}}{g(0)}e^a Q[g(x+Y-a)]
 = f(x)\left(1+a-\frac{K}{16L^2}+O(L^{-3})\right)\le f(x)
$$
by Taylor expansion. For scaled parent positions $z_i$, integrate
$1-\prod_i(1-f(t-z_i))-\mathbf1_{\{t<0\}}$ over all real $t$. The functional lies between the maximum and the maximum plus $2L$ and commutes with translation. After one step in the moving frame dropping selection only increases the integral. Conditional on current positions, independence between families replaces each $f(x)$ by $\mathbb E[1-\prod_j(1-f(x+Y_j-a))]$. This is at most $f(x)$ on the strip and to its left. Beyond the strip the excess is at most $Ce^{-2L}$ over a bounded interval and zero elsewhere, by bounded jumps and finite mean family size. The product error is at most the sum of the errors. Iteration and passage to limiting speed give $A_N\ge a-O(Ne^{-2L})$.

For the other direction in (5), set $u=F(L/4)$, $a=2u+2R/L^2$ for a large fixed $R$. Use the moving coordinate $x=x_0+(\theta v-a)i-\theta(P-P_0)$ at generation $i$ for position $P$. Delete entire families with $\log J>L/4$. Write $Z=Y-a$. There exists $\lambda=1+O(u+L^{-2})$ such that the mean step measure weighted by $e^{-\lambda Z}$ and restricted to the remaining families has zero first moment. Indeed that measure is the law under $Q$ of $Y-a$ restricted to the cutoff, multiplied by $e^{(1-\lambda)Y+\lambda a}$. The conditional mean of $Y$ at $\lambda=1$ is $O(u)$, and its derivative in $1-\lambda$ near zero is the tilted variance, bounded below. The log mass is $a-u+O((u+L^{-2})^2)\ge R/L^2$ eventually. Thin further using fresh randomness to make it exactly $R/L^2$ in logarithmic units. The resulting normalized weighted step is centered, bounded and has variance tending to $\sigma^2$.

Kill paths outside $[0,L/4]$. Let $I=[1/8,3/16]$ and $m=\lfloor L^2\rfloor$. From any start in $LI$ the normalized walk stays inside and ends in $LI$ at step $m$ with probability bounded below uniformly for large $L$. This follows by the invariance principle for bounded centered triangular arrays, since the Brownian probability over unit time is continuous and positive on $I$. In detail, finite-dimensional convergence follows by the central limit theorem with bounded steps and tightness by the fourth moment bound $Ck^2$ for $k$ successive steps with linear interpolation. Take a convergent subsequence of starting positions divided by $L$ to see uniformity. The boundary of the tested event has Brownian probability zero. The limiting lower bound is independent of fixed $R$. Choose $R$ large enough that the weighted mean return mass, the probability multiplied by $e^{Rm/L^2}$, is at least one. Thin returning endpoints by the reciprocal of this mass at each block, using the start of that block. Keep only returns. The mean terminal weighted mass is now one for every complete block started in $LI$. On any partial interval the expected weighted mass relative to the position at its start is at most $e^{2R}$, by dropping the return requirement on the at most two incomplete blocks and iterating the unit bound on intervening complete blocks.

Start $M=\lceil e^{L/2}\rceil$ independent trees at $x_0=L/8-2$ and run $n=m\lceil L^2\rceil$ steps. Apply the same reciprocal thinning in the first block. The return estimate holds for this start since its scaled value converges to $1/8$. At any one step the expected total number of retained particles in these pruned trees is at most $C M e^{\lambda L/4}$. Thus with probability at least $1-e^{-cL}$ their number never exceeds $N$ by Markov's inequality and a union bound. No loss from global selection needs to be charged on this event.

In one tree let $Z_*$ be the final sum of weights $e^{-\lambda(y-x_0)}$ for endpoints $y$. Its mean is one. It has second moment at most $e^{(1/4+1/8)L+o(L)}$. To see this, at a split position $x$ the mean number of distinct ordered child pairs is at most $e^{L/4}\mathbb E J$. Condition on the family. Each child contributes at most $Ce^{-\lambda(x-x_0)}$ in conditional expected final weight by bounded displacement and the partial-interval estimate. The child subtrees are independent given the shared history. The ancestor measure is a bounded-mass measure times $e^{\lambda(x-x_0)}$. Their product at a split generation is at most $Ce^{L/4+\lambda x_0}$. Sum over polynomially many split generations and include diagonal terms bounded by $e^{\lambda x_0}$ times the first moment.

By independence and Chebyshev, the total weight exceeds $M/2$ except with probability $e^{-cL}$. Since $x_0$ is two units to the left of the return interval, each terminal weight is at most $e^{-2\lambda}<1/2$. There are therefore at least $M$ returns on this event.

At the beginning of every trial use $P_0$ equal to the current position of rank $M$. The top $M$ actual particles dominate these coincident seeds. At each generation match ranks to identical lists, completing unmatched ranks independently. Until overflow, every pruned entry has a dominating actual entry after sorting. With probability $1-e^{-cL}$ the actual rank $M$ therefore advances at least $(v-a/\theta)n-O(L)$, and even on failure it loses at most the jump bound times $n$. Repeat from that rank, divide by elapsed time and take the common speed limit at fixed $N$. This gives $A_N\le a+O(L/n+e^{-cL})$ and completes (5).

Taking logs now gives
$$
       b(L/4)-o(1)\le e_N\le b(2L)+o(1).
$$
Replacing $\log t$ by $\log L$ in the clipped exponent at either argument changes it by $o(1)$. For either fixed scale $s>0$, the sequence $b(s\log N)$ captures both continuous-argument extrema. For any large $t$, round $\exp(t/s)$ down to bound a low value from above, or up to bound a high value from below, using monotonicity of $-\log F$ and the ratio of the log denominators tending to one. Thus the two extrema agree, and $e_N$ has vanishing downward jumps by monotonicity of $A_N$ and (5). This proves (4).

Consequently the constructions wholly in the exponent portion of the arc, including the adaptive decision obstruction for $e_N$, can use (4) directly in place of all release 8 asymptotic estimates.
