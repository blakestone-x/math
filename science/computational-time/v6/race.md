# Which genealogies survive?

The distributional shift in [the critical-window argument](critical-window.md) also predicts whether two thinnings of a shared tree select the **same individual**. This is a property of the specified coupling. The graph alone has no observable full tree.

## 1. A comparison for several sets of trajectories

Keep the notation $V,W,M_j,G$ and put $P_v(r)=V(v_{\lfloor jr\rfloor})/\sqrt j$ for the ancestral path of $v$ in generation $j$. Let $B_i$ be finitely many disjoint trajectory sets with excursion probabilities $q_i>0$ and excursion-null boundaries. Let $Y_{ij}$ be the minimum of $W$ on set $i$, taking value $+\infty$ for the empty set. For fixed real $x_i$,
$$
 \lim_{j\to\infty}\Pr(\forall i,\ Y_{ij}>x_i)
                  =G\left(\log\sum_i q_i e^{x_i}\right).           \tag{1}
$$

**Proof.** Apply the trajectory transform to $\sum_i e^{\beta x_i}\mathbf1_{B_i}$, using [the weighted approximation](prefix.md). Its $1/\beta$ moment under the excursion law is $\sum_i q_i e^{x_i}$. Thus the limiting soft minimum of the costs $W-x_i$ on the union has the unrestricted limiting soft-minimum law shifted by $-\log\sum_i q_i e^{x_i}$. The power-two sum for these costs is at most $e^{2\max_i x_i}Z_{j,2}(\infty)$. The two inequalities of the barrier lemma therefore squeeze the hard minimum to $M-\log\sum_i q_i e^{x_i}$, taking the generation limit before the inverse-temperature limit. Evaluating the survival probability at zero proves (1). Null cells contain no particle with bounded-above cost with probability tending to one. Indeed a single such particle contributes a fixed positive amount to a Gibbs sum whose Laplace transform goes to one. Moving boundaries can be handled by discarding arbitrarily thin fixed bands and then shrinking them.

The limit can be represented by independent exponential clocks conditional on a common random rate $C_*Z_\infty$. Clock $i$ has rate $q_i C_*Z_\infty$ and its logarithm represents the limiting minimum. Integrating out the common rate gives (1). This represents the joint law and needs no conditional limit theorem.

## 2. The whole set of early births

Let $p=p_j$, $L=\log(1/p)$, and $L/\sqrt j\to a\in(0,\infty]$. Apply the ranked marking rule forever. For every fixed real $x$, with probability tending to one, the marked individuals at generation $j$ with $W\le x$ are **exactly** the full-tree individuals there satisfying $\sup P_v\le L/\sqrt j$.

To see this, use the deterministic deadline $s=(j+m_j+x)/\mathrm e$. The upper barrier proof excludes all marked candidates exceeding $(1+\eta)L$. Below $(1-\eta)L$ preserve every candidate. Their number is tight because it is at most $e^{2x}Z_{j,2}(\infty)$. Choose a large integer $K$ and take the first $K$ candidates in birth order before looking at any marks. The first-loss bound for their paths is $O(Kj e^{-\eta L})$. Now let $K$ grow. The intermediate band contains a candidate with limiting probability
$$
  1-G\!\left(x+\log[Q((1+\eta)a)-Q((1-\eta)a)]\right)
$$
for finite $a$, by (1). This vanishes as $\eta\downarrow0$. If $a=\infty$, bound the band by the upper tail beyond any fixed barrier and then send that barrier to infinity. This proves the set identity.

An implication for the original finite graphs is that two independent sets of marking and dummy-arrival randomness on the same background tree, at identical $n,p$ in the critical window, give identical rooted heights with probability tending to one. Use finitely many central generation thresholds, for each of which the set identity applies. The random deadlines differ from $T$ by $o_{\mathsf P}(1)$ and the restricted minimum has a continuous subsequential limit, so they change none of these answers with high probability. Tightness then removes the finite window. This is neither a claim of independence of the graphs nor invariance under resampling their edges.

## 3. The probability of keeping the fastest path

Use two markings of this tree with respective limits $0<a<b\le\infty$. Let $Y_a,Y_b$ denote their finite-$j$ centered first marked birth positions at generation $j$. The notation $b=\infty$ also allows the unmarked full tree. Their first particles agree with limiting probability $Q(a)/Q(b)$. More precisely, for every $t\ge0$,
$$
 \lim_{j\to\infty}\Pr(Y_a-Y_b>t)
        =\frac{Q(b)-Q(a)}{Q(b)-Q(a)+e^t Q(a)}.                     \tag{2}
$$

By tightness one may impose the cutoff of Section 2 then let it grow. Split the larger barrier into the smaller one and the additional band. In the exponential representation these have rates proportional to $Q(a)$ and $Q(b)-Q(a)$. Ties between the two clocks have probability zero. The smaller class wins both searches exactly when it wins this race. If the band wins, the gap is the logarithm of the ratio of clock values. Integrating the two exponentials gives (2). At zero, where a difference of minima has an atom, use the set identity and the strict race between disjoint classes. In particular the earliest full-tree individual survives with probability tending to $Q(a)$, independently in the limit of its centered birth time. The winning index in an exponential race is independent of its first ringing time, and its probabilities here do not depend on the common rate.

## 4. Conditioning even on an exact first birth time

Write $I_j$ for the mark of the earliest full-tree generation-$j$ particle. For a finite $a>0$, the continuous density versions satisfy, uniformly on compact real intervals,
$$
                 \Pr(I_j=1\mid M_j=x)\ \longrightarrow\ Q(a).
$$
This statement concerns the birth time alone. Conditioning on the full tree gives a different question.

Indeed remove the waiting time $E$ for the very first birth. This child is always marked. By Poisson memorylessness and time-translation invariance, $(M_j,I_j)=(\mathrm e E+B_j,I_j)$ where $E$ is rate-one exponential independent of $(B_j,I_j)$. In the unmarked background, the future families of the root and first child are independent, so for $j\ge2$
$$
 B_j\ \stackrel d=\ \min(M'_j,M''_{j-1}-1+m_{j-1}-m_j)
          \ \Rightarrow\ B=\min(M',M''-1)
$$
with independent copies in both minima. This limit is continuous. Since the characteristic function of $\mathrm e E$ is nowhere zero, dividing it out in the joint convergence with $I_j$ gives joint convergence of the residual and the same independent Bernoulli variable. Thus the residual subdistribution functions for $I_j=1$ converge uniformly to $Q(a)$ times the distribution function of $B$.

For any such subdistribution $H$ convolution with the first wait gives density
$$
    \int_{-\infty}^x \mathrm e^{-1}\exp[-(x-y)/\mathrm e]\,dH(y).
$$
Integration by parts bounds the sup density difference by $2/\mathrm e$ times the sup distance of the input functions. Divide the limiting subdensity by the full density of $M$, strictly positive on compacts by its mixed exponential formula. The residual laws at finite $j\ge2$ are atomless, so the displayed density versions are continuous wherever the denominator is positive.
