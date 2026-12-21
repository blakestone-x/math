# How much can one additional survivor change the speed?

**Candidate theorem.** Start $N$ particles at zero. Every particle has two children with independent jumps equal to one with probability $p$ and zero otherwise. Families and generations are independent. Keep the $N$ rightmost children at each generation. Write $m_t(N)$ for the expected leader position at generation $t$ and $v_N$ for the limiting speed. For integers $K\ge2$ and $\lceil K/2\rceil\le N\le K$,
$$
 0\le m_t(K)-m_t(N)\le\frac{K-N}{\lfloor K/2\rfloor}m_t(K),
 \qquad
 0\le v_K-v_N\le\frac{K-N}{\lfloor K/2\rfloor}v_K.              \tag{1}
$$
This holds for every $0\le p\le1$ without the proposed third-order speed law. Section 5 gives a polynomial lower bound on each consecutive speed gain for $0<p<1/2$. For the [Stone XI](../v7/CONJECTURES.md) question at $p=1/4$ it implies a uniform reduction to polynomially many capacities and polynomial generation counts per unit interval of log capacity. This leaves the actual limit open.

The mechanism is diminishing returns from adding **initial** particles with the future capacity held fixed. We prove this by coupling four entire configurations. A tempting direct proof of concavity in the capacity itself fails at the selection step.

## 1. Four binomial counts

Call a quadruple $a=(a_0,a_1,a_2,a_3)$ admissible when
$$
 a_0\le\min(a_1,a_2)\le\max(a_1,a_2)\le a_3,\qquad
 a_0+a_3\le a_1+a_2.
$$
If both $l$ and $u$ are admissible nonnegative integer vectors and $l\le u$ coordinatewise, then there is an admissible coupling of
$$
             Z_i\sim l_i+\mathrm{Binomial}(u_i-l_i,p).          \tag{2}
$$

First take equality in both sum inequalities. Set $k=u_0-l_0$, $h=u_1-l_1-k$, $j=u_2-l_2-k$. The four numbers of trials are $k,k+h,k+j,k+h+j$. Use a common pool of $k+\min(0,h)+\min(0,j)$ independent coins, a nonnegative number because it is the smallest trial count. Add a fresh independent pool of $|h|$ coins to coordinates $1,3$ for positive $h$, or to $0,2$ for negative $h$. Similarly add a pool of $|j|$ coins to $2,3$ for positive $j$, or to $0,1$ for negative $j$. Every pool contributes its number of successes to each indicated coordinate. The sums of opposite corners are equal. Along every side the difference is bounded below by the smaller of the corresponding differences of $l$ and $u$, hence is nonnegative.

For the general case write $x=l_1+l_2-l_3$, $y=u_1+u_2-u_3$. If $x\le y$, replace $(l_0,u_0)$ by $(x,y)$, enlarging both endpoints. These new vectors are admissible with equality, since $x\le\min(l_1,l_2)$ and similarly for $y$. Apply the preceding construction. Then decrease the zeroth variable to its correct marginal using stochastic order. Such order follows by putting ones in the first $l_0$ slots, independent coins up to slot $u_0$ and zeroes beyond, with the analogous arrangement for $(x,y)$ using the same coins. Conditional on the larger count, sample the smaller using this joint law. Decreasing the zeroth entry preserves admissibility.

If $r=x-y>0$, replace $(l_0,u_0)$ by $(x,x)$ and decrease $u_3$ by $r$. Indeed $u_3-r=u_1+u_2-x\ge\max(u_1,u_2,l_3)$, since $x\le\min(l_1,l_2)$. Both sums are now equal. Apply the common-pool construction, then add $r$ fresh independent trials to coordinate 3 and redraw coordinate 0 with its original marginal. The latter is at most $u_0\le y=x-r$. This loss of at least $r$ covers the extra successes at coordinate 3. This proves (2).

## 2. Diminishing returns for a fixed future capacity

For a nonempty integer-position configuration $X$ write $C_X(a)$ for the number at or above $a$. Suppose four configurations have admissible counts at every integer threshold. Before selection, the new count at $a$ in each system has the law (2) with $l_i=2C_{X_i}(a)$ and $u_i=2C_{X_i}(a-1)$. The random summand uses only the children from level $a-1$. Thus we may couple separately and independently at each threshold. This reproduces the exact joint count law within each system. Only finitely many levels require coins.

Truncating every coordinate at a **common** capacity preserves admissibility. In fact if both middle entries are truncated, the sum inequality is immediate. If only one is truncated it covers the truncated largest entry and the other covers the smallest. Otherwise the right side is unchanged. Hence the coupling iterates for any common sequence of future capacities. Truncation at one shows the same sum inequality for the indicators that the respective leaders reach any given threshold. Summing over thresholds gives the sum inequality for expected leader positions, translating by a common lower bound if necessary.

Let $F_s(X)$ denote the expected leader after $s$ steps from $X$ with fixed future capacity $K$. If $X\subseteq Y$ as multisets and $z$ is any point, the quadruple $X,X+\delta_z,Y,Y+\delta_z$ has admissible counts. Consequently
$$
 F_s(Y+\delta_z)-F_s(Y)\le F_s(X+\delta_z)-F_s(X).                \tag{3}
$$
Also, if $Y$ has $i$ particles all at or above $z$, use the quadruple $i\delta_z,(i+1)\delta_z,Y,Y+\delta_z$. It too has admissible counts. Thus the left side of (3) is at most $f_s(i+1)-f_s(i)$ where $f_s(i)=F_s(i\delta_0)$, by translation. This last bound controls the loss of a bottom particle even when other particles are far ahead of it. The increments of $f_s$ are nonnegative and nonincreasing by monotonicity and (3).

## 3. A budget for deletions at successive generations

Write $b=\lceil K/2\rceil$ and $g_s=m_s(K)$. For $s\ge1$, $f_s(b)\ge g_{s-1}$ because one step fills all $K$ slots at positions at least zero. For $b\le n\le K$, concavity gives
$$
     f_s(K)-f_s(n)
       \le \frac{K-n}{K-b}(g_s-f_s(b))
       \le \frac{K-n}{K-b}(g_s-g_{s-1}).                        \tag{4}
$$
For an arbitrary $K$-point configuration, remove its bottom particles one by one down to $n$ points. By the comparison after (3), the total loss in $F_s$ is bounded by (4).

In a horizon of $t$ steps impose the capacity $n_i\in[b,K]$ at generation $i$, $0\le i<t$, starting from $K$ points. Choose $n_i$ before discarding excess points, possibly using observations through generation $i$. Keep the top $n_i$ and impose no further constraint at the final generation, which cannot change its maximum. Every pre-deletion generation has at least $K$ points because $2b\ge K$. First trim it to $K$. For each $i$ compare the policy through deletion $i$ followed by capacity $K$ thereafter with the policy implementing only the earlier deletions followed by capacity $K$. Both have identical histories through the choice of $n_i$. Apply (4) at that history with $s=t-i$. By telescoping, the expected total loss is at most
$$
    \sum_{i=0}^{t-1}\frac{\mathbb E[K-n_i]}{K-b}
                                      (g_{t-i}-g_{t-i-1}).       \tag{5}
$$
Taking all $n_i=N$ proves the first inequality in (1). Divide by $t$ and let it grow to obtain the second, using the [fixed-capacity speed law](../v7/binary-upper.md).

**Why direct concavity in capacity is still open here.** Take capacities $(4,5,5,6)$ and four full configurations with $(1,4,1,4)$ particles at 2 and the rest at zero. Every initial threshold quadruple is admissible. At threshold 2 the next counts are deterministically $(2,5,2,6)$, violating the sum inequality. This refutes the general preservation argument with unequal caps. These configurations need not arise from a common start under a more specialized coupling. The example does not refute concavity of $v_N$.

## 4. A finite-horizon reduction of Stone XI

Take $p=1/4$. Write $v,D$ for the constants in [the original statement](../v7/particles.md), and $A_N=\sqrt{D/(v-v_N)}-\log N-3\log\log N$. We need only the published leading equivalence $v-v_N\sim D/\log^2 N$ of [Bérard and Gouéré, Theorem 1](https://arxiv.org/pdf/0811.2782#page=3).

On the block $e^k\le N\le e^{k+1}$, (1) gives
$$
 |A_N-A_M|\le C k^3 |\log(N/M)|
$$
for all sufficiently large $k$ and all $N,M$ in the block. Indeed $|v_N-v_M|\le C |\log(N/M)|$ by (1) for ratios below two, and trivially otherwise. The derivative of $u\mapsto\sqrt{D/(v-u)}$ is $O(k^3)$ in the relevant range. Enlarging the block by one integer on either side makes no difference.

For each integer $k\ge2$, take the capacities
$$
 N_{k,j}=\lfloor\exp(k+j/k^4)\rfloor,\qquad 0\le j\le k^4,
 \qquad t_k=k^9 .
$$
At each grid capacity run one exact sample of the leader $M_{t_k}$ from the flat start. Set $\widehat v=M_{t_k}/t_k$, and form $\widehat A_{k,j}$ by replacing $v_N$ with $\widehat v$ in $A_N$, assigning any fixed fallback value if $\widehat v\ge v$. No independence across grid points is needed.

At height $t$, the spread is at most $d_N=\lceil\log_2 N\rceil$ because a leader $d_N$ steps back produces enough descendants or better replacements to fill the system. For $t<d_N$ use the flat start. By monotonicity and translation, concatenating $t$-step blocks therefore gives
$$
             (m_t(N)-d_N)/t\le v_N\le m_t(N)/t.
$$
Realize independent arrays of jumps indexed by decreasing parent rank and generation. Changing an entire generation can shift any sorted position by at most one. Subsequent rank updates are nonexpansive in the maximum norm. The bounded differences inequality therefore yields
$$
 \Pr\left(\left|M_{t_k}-m_{t_k}(N)\right|>t_k/k^4\right)
                         \le 2e^{-2k}.
$$
On the complementary event $|\widehat v-v_N|\le k^{-4}+d_N/k^9$. The leading equivalence keeps this whole perturbation below half the deficit for large $k$. Thus the width estimate has error $O(1/k)$. By the union bound the probability of any failed concentration test over all $k\ge k_0$ is at most $2\sum_{k\ge k_0}(k^4+1)e^{-2k}$. For every integer capacity in a block choose a nearest grid point in log scale, at distance at most $k^{-4}+O(e^{-k})$. Almost surely, for every sufficiently large $k$, the resulting piecewise constant estimates approximate every $A_N$ in that block within $C/k$.

In particular XI is equivalent to the grid estimates converging uniformly across each block to one common finite limit almost surely. The same equivalence holds deterministically with expected leaders in place of sampled ones. The sample version requires only polynomially many generations and capacities per log block. Counts by level allow $O(k)$ binomial draws per generation. This counts random variates, without asserting a bit cost for exact sampling. Finite observations cannot establish convergence, and the constants from the leading law are asymptotic.

The finer mesh controls the actual oscillation on every grid cell, regardless of whether convergence holds. If only an equivalence of convergence is desired, a simpler mesh $j/k$ for $0\le j\le k$ suffices by monotonicity alone. Indeed $\sqrt{D/(v-v_N)}$ is nondecreasing, so between two successive grid points the residual lies between the endpoint residuals up to the $O(1/k)$ change of the subtracted centering. This coarser argument does not control variation within a cell independently of the endpoint difference.

[The checks](residual_check.py) enumerate small admissible endpoint pairs and compute leader expectations in fractions through six particles and eight generations. They also reproduce the unequal-cap obstruction.

## 5. A single extra particle can force a permanent lead

For $0<p<1/2$ we also have a polynomial lower bound on **every** consecutive speed gain. Let $K=N+1$, $d=\lceil\log_2 K\rceil$, $q=1-(1-p)^2$, $\psi(t)=\log(2(1-p+p e^t))$. Take any $\theta>0$ with $v=\psi(\theta)/\theta<1$ and put
$$
 a=\left\lceil\frac{2d+1+\log(2N)/\theta}{1-v}\right\rceil .
$$
Such a tilt exists since $2p<1$. We claim
$$
 v_{N+1}-v_N\ge\frac{q^a}{2(a+d)}
   \ge c_p\frac{(N+1)^{-\alpha}}{\log(N+1)},\qquad
 \alpha=\frac{(2/\log 2+1/\theta)\log(1/q)}{1-v}.                \tag{6}
$$
The constant can depend on the chosen tilt. For $p=1/4$ and $\theta=3$, the exponent is below 15. The estimate leaves a large gap below the order $1/N$ upper bound in (1). It uses no asymptotic formula for the speed.

At block start suppose the $N$ highest particles of the larger system dominate the smaller system in decreasing rank after adding an integer $h$ to each smaller position. Initially $h=0$. Write $M$ for the smaller leader's current location. As in Section 4, the larger spread is at most $d$. Thus the larger configuration dominates the multiset consisting of the smaller configuration shifted by $h$, together with a single additional point at $M+h-d$.

For the first $a$ generations maintain that comparison with a moving extra point. Match the larger parents in order to the sorted comparison multiset, using a fixed rule for ties. Give the parents matched to the smaller system its independent family draws. Use a fresh independent pair of jumps at the remaining parent, and advance the extra point by the larger of those two jumps. Before selection the larger children therefore dominate all the shifted smaller children and this advanced extra point. Its best $K$ positions dominate the best $N$ shifted smaller children together with the advanced point, even if the actual selected children exclude its designated child. This allows a new matching each step. All draws have the correct conditional joint laws. The extra point's increments are independent Bernoulli variables of parameter $q$, independent of the entire smaller system's draws.

With probability at least $1/2$ the smaller leader after $a$ generations is no larger than
$$
                   M+va+\log(2N)/\theta .
$$
Indeed the unselected family trees have expected sum of exponentials of $\theta$ times their positions at most $N\exp(\theta M+a\psi(\theta))$. Apply Markov's inequality. Independently, the extra point advances in every one of these generations with probability $q^a$. On their intersection the larger leader exceeds the smaller leader by at least $h+d+1$, by the choice of $a$.

Continue for $d$ more generations preserving rank dominance with shift $h$ by matching the top $N$ parents. The larger system ends with all particles at or above its leader's position at the start of these $d$ generations. Indeed, the count above or at that fixed level at least doubles until saturation. The smaller leader advances by at most $d$. Therefore the shift can be increased to $h+1$ on the successful event. On failure retain $h$. Each block gives conditional expected shift gain at least $q^a/2$, without any assumption of independent block outcomes. Sum over blocks, compare leaders, divide by elapsed generations and pass to their speeds. This proves the first bound in (6). The second follows by substituting $d\le1+\log(K)/\log 2$ and allowing constants for rounding.
