# What would break the velocity proof?

**Internal mathematical audit.** This checks the [record upper bound](../v7/binary-upper.md), [strip lemma](../v7/branch-kernel.md), [forest lower bound](../v7/binary-lower.md) and [independent binary extension](../v7/tails.md), including its references to the [Gaussian case](../v7/gaussian.md). I did not find a counterexample or a missing factor under the stated hypotheses. This is a second derivation of sensitive steps by an AI reviewer, without external refereeing or formal verification. It says nothing about priority.

Write $M_n$ for the leader, $L=\log N$, $W=L+3\log L$, $K=\pi^2\theta^2\psi''(\theta)/2$ and $v_*=\psi'(\theta)-K/(\theta W^2)$. The proposed speed is $v_N=v_*+O(L^{-3})$. Constants may depend on the fixed reproduction law. Section 5 gives a finite-horizon lower estimate from arbitrary starting locations.

## 1. Can a discarded route invalidate conditional expectations?

Use the filtration $\mathcal F_t$ of actual particle positions, parent labels, and offspring lists revealed through generation $t$. At ties choose any rule measurable in this filtration. An implementation that sorts by future reproductive success is excluded.

For a fixed start particle at $t$, let $A_{t,h}(j)$ be the sum of weights of all one-record witnesses of duration $h$ ending at retained label $j$ at $t+h$. The start label is implicit. Define shortened witnesses by the generation and identity of a high particle followed by a particular retained suffix. Count each such witness once. Demand the strip conditions only after the high point. In particular, do not test whether that high point really descended from the start particle. The displacement in the weight always uses the original start. Thus $A_{t,h}(j)$ is $\mathcal F_{t+h}$-measurable.

Conditional expectations of sums of path tests through descendants are bounded above by the unrestricted first moment. For a nonnegative test of the full history, integrate the final child list against the mean offspring measure, ignoring deletions. This gives a nonnegative test on a one-step shorter history. Repeat. For a shortened witness perform this iteration starting at its high particle, conditional on the revealed generation there. Summing over at most $N$ particles there is legitimate even when selected particles share ancestors.

The estimates under audit give $\mathbb E[\sum_{h,j}A_{t,h}(j)\mid\mathcal F_t]\le\rho<1$. If $V_k(t,j)$ is the total product weight of lists of $k$ further witnesses from label $j$, then for $V_0=1$ and by induction
$$
 \mathbb E\left[\sum_{h,j} A_{t,h}(j)V_k(t+h,j)\mid\mathcal F_t\right]
 \le \rho^k\mathbb E\left[\sum_{h,j} A_{t,h}(j)\mid\mathcal F_t\right].
$$
This follows term by term by conditioning at the deterministic time $t+h$ and then by monotone convergence. A last high point is generally not a stopping time. Conditioning on it being last would have invalidated the argument. Instead the necessary suffix restrictions appear inside a count. The weight telescopes on the particular list supplied by any actual path. Unique coding of different paths by lists is unnecessary to bound an existence probability.

A second potential loss is a factor $w$ in the long suffix estimate. For $w=W+C_0$, $q=w^{-3}$, $\gamma=K/w^2-A/w^3$ and $\beta=1/2$, write $\lambda=1-s$. Separate three reserves of $\lfloor w^2/4\rfloor$ steps each. The initial survival probability and the reversed terminal survival probability are each $O(w^{-1})$. Condition on all steps except the free reserve, whose endpoint belongs to a specified unit interval with probability $O(w^{-1})$. For a negative endpoint in $[-j-1,-j)$ its excess weight is at most $e^{-j/4}$ since $\lambda-\beta\ge1/4$. This costs a summable series for arbitrary overshoots. Confinement on the remaining steps costs $C\exp[-(K/w^2-D_0/w^3)h]$. Hence the sum over $h>w^2$ after discount is bounded by
$$
 Cw^{-3}\sum_{h\ge1}\exp[-(A+1-D_0)h/w^3]\le C/(A+1-D_0).
$$
The survival constants and $D_0$ can be chosen over $0\le a\le2K/w^2$ before choosing $A$. Short first crossings from zero have a strict saving at step one and incur only $O(w^{-1})$ extra weight by summing the flat survival bound. Shortened witnesses together cost $O(Nw^3e^{-\lambda w})=O(e^{-C_0})$. Choose $A$ and then $C_0$, both fixed as $N$ grows.

## 2. Can a lattice or a rare overshoot destroy the strip estimate?

The delicate lower bound starts and ends near a wall. A single prescribed endpoint can fail on a lattice. On the final block of length $m=\lfloor\tau w^2\rfloor$ of the central connection, the target lies within $2\sqrt m$ of the starting point. The normal probability of a fixed interval of length $A_*$ there is at least $c A_*/\sqrt m$ for large $w$. The constant depends only on the variance bounds. First choose $A_*$ so that the two Berry–Esseen errors together cost at most half this. For an exit when both points are in a central region of margin $\varepsilon w$, one of the two half-blocks must have a partial displacement of magnitude at least $\varepsilon w/4$. Apply the maximal inequality on that half and the unrestricted interval estimate on the other. The subtraction costs at most $C\tau(1+A_*)/(\varepsilon^2\sqrt m)$. Taking $\tau$ sufficiently small leaves a strict margin. Earlier connection blocks aim at intervals of radius $\sqrt m$, giving positive probabilities each. The number of blocks is fixed as $w$ increases.

The outer integrations can be multiplied by this estimate. Draw the last piece in reverse with the sign of each step changed, from an interior point near the lower end of a strip narrowed by $A_*$ at both ends. Given both outer pieces, the middle piece lands within $[0,A_*]$ of the reversed piece's central position on its right. Translate the whole reversed trajectory by this offset. Its increments in forward order have exactly the originally sampled forward values. No conditioning on the walk landing at a specified point was used. A fixed narrowing changes the principal exponent by $O(w^{-3})$, hence by a bounded factor in the kernel through $O(w^3)$ steps.

For [the exponential-moment extension](../v7/tails.md), the conditions on the original binary jump law coincide with (A1)–(A3) of [Bérard and Gouéré, Section 1.2](https://arxiv.org/pdf/0811.2782#page=2). Convexity fills the interval between the moment endpoints. Their theorem supplies the leading term only. Uniform exponential moments after the two tilts follow by staying in a compact subinterval of this domain. The proposed signed corrections matter. For example, mass proportional to $\exp(-2^k)$ at $2^k$ has an exponential moment but its conditional overshoot above $2^{k-1}+1$ is unbounded as $k$ increases. Centering makes no difference to that issue.

Here is a check on the order of the comparison constants. Take the uniform moment exponent $\alpha>0$, $k<\alpha/10$ positive and sufficiently small, then a large fixed $H$, $d=e^{2kH}$ and finally large $w$. With $F(x)=e^{-kx}+e^{-k(w-x)}$, the full-line expectation of $F$ exceeds $(1+c_k)F$ for sufficiently small $c_k>0$ uniformly, using centering and the variance lower bound. Subtracting $F/w$ from the outward sine and adding $F/w$ to the inward sine gives margins of opposite signs and magnitude at least $c_k F/w$. At distance $t\le H$ outside a wall the respective sine signs are positive and negative and their magnitudes are of order $d/w$, dominating $O(e^{kH}/w)$. For a crossing from distance $z$ with overshoot $t>H$, the expected absolute error for either test is bounded by
$$
 \frac{C(1+d)}w e^{-(\alpha-2k)H} e^{-\alpha z}.
$$
Indeed $|Z|=z+t$ on this event and the test is bounded by $C(1+d+t)e^{kt}/w$ there. The ratio to the margin from this wall is at most $C(1+e^{2kH})e^{-(\alpha-2k)H}/c_k$, tending to zero with $H$. This validates killing before taking the positive part of the lower function. Constants can be very large. There is no comparable argument here for a critical tilt on the boundary of the moment domain.

## 3. Can the competitor count silently assume independence?

Run a full strip-pruned forest of $m$ seeds and expose it generation by generation. Let $B$ be the total number of full-forest hits missing after selection. At a generation $t$, let $u$ range over full-forest particles, $Y_u$ denote the strip coordinate, and $b_t(u)$ count the other full-forest particles at the same generation with coordinate at most $Y_u$. Let $F_t(u)$ be the number of future hits in the full subtree of $u$, including any hit at $u$ itself. Each missing hit has a first discarded ancestor. At that ancestor $b_t(u)\ge N$, even in a tie. Hence pathwise
$$
                B\le N^{-1}\sum_{t,u} b_t(u) F_t(u).
$$
The competitor count is measurable when generation $t$ has been revealed. Only $F_t(u)$ needs averaging over subsequent families. From the bin bounds and $\sum_{0\le h\le5w^3}f_h=O(1)$, this conditional mean is at most $Ce^{-\lambda j}D_j$ on bin $j$, where $D_j=1+\min(j,w-j)$, $f_h=(1+\min(h,w^2))^{-3/2}$.

For a pair whose last common ancestor lies in bin $i$, the sum of ancestor means over all possible times costs $Ce^{\lambda i}D_i$. Two distinct subtrees after the split, with candidate in $j$ and competitor in $l\le j$ at distance $h\ge1$, contribute at most
$$
             C e^{\lambda(j+l-2i)} D_i^2 D_j D_l\,g_h^2.
$$
For bounded lists condition on their first jumps and use $g_h=f_{h-1}$. For independent binary jumps the ordered split mean is half the product of the two complete child-summed means, so use $g_h=f_h$. This is the point where replacing independent jumps by unbounded correlated jumps without further argument would be unsafe. Distinct seeds use $i=0$ with $g_h=f_h$. For $i\le w/4-1$ and $j\ge w/2$ replace one $g_h$ by $w^{-3}$ by the separated-bin estimate, using separation at least $w/8$ after a bounded first jump for large $w$. In that bounded case $h=1$ is impossible for such bins. The one-unit slack at $w/4$ avoids a convention about the last fraction of a bin.

Multiplying all three factors leaves $e^{\lambda(l-i)}D_i^3D_j^2D_l$ before the time factor. For separated bins the sum of time factors is $O(w^{-3})$. To see that no logarithm is hidden in the spatial sum, put $u=w-l$. Then
$$
   \sum_{j\ge l}D_j^2D_l\le(1+u)^4,\qquad
   \sum_i e^{-\lambda i}D_i^3\le C,\qquad
   \sum_l e^{\lambda l}(1+w-l)^4\le C e^{\lambda w}.
$$
For all other bins $l-i\le3w/4+1$ and the time sum is bounded by a constant. A polynomial times $e^{\lambda(3w/4+1)}$ is $o(e^w/w^3)$. Thus $\mathbb EB\le C m^2 e^w/(N w^3)$ with the full separated gain.

## 4. Does adaptively choosing the generation introduce bias?

Each window test can be defined on the same unmodified selected process through the end of the block, even if the actual stopping rule halts earlier. Let $E_r$ mean failure throughout test $r$ on that process. Couplings with auxiliary forests can be different for each test. They bound $\Pr(E_r\mid\mathcal F_{\rm start})\le C e^{-cr}$, uniformly in the starting configuration. Reaching window $r+1$ implies $E_r$. No bound conditional on all previous failures is required.

This yields more than a first moment. For any fixed $b\ge1$ choose the number of windows $\lceil D_1\log L\rceil$ with $D_1$ sufficiently large depending on $b$. For block duration $\tau$, gain $G$ and loss $X=(v_*\tau-G)_+$,
$$
                    \mathbb E[X^b\mid\mathcal F_{\rm start}]\le C_b.
$$
Successful windows cost at most $C(1+r^6)$ each on their success events and their $b$th powers are summable against the reach probabilities. On total failure use Cauchy–Schwarz. The largest absolute jump $U$ of one generation has $\|U\|_{2b}\le C_b(1+L)$ by a union bound on exponential tails, or a constant under bounded jumps. Since the block lasts at most $\lceil 2L^3\rceil$ steps, total failure contributes at most $C_b(1+L)^{4b}e^{-c D_1\log L/2}$. Take $D_1>8b/c$.

There is a further conditioning trap at a deterministic observation time. Summing only losses of blocks which have already ended could select atypically short durations. Summing instead on the event that the block has started before the observation time is valid, since this indicator is measurable at the block start. The next section uses the same rule while retaining a prescribed final generation.

## 5. A finite-horizon test starting from an arbitrary population

**Candidate consequence.** Under either set of hypotheses above, for every fixed $b\ge1$, uniformly in the starting population of size $N$ and all integers $n\ge L^2$,
$$
 \left\|\big(v_* n-(M_n-M_0)\big)_+\right\|_b
                \le C_b(1+\log L+n/L^3).                       \tag{1}
$$
Here $\|\cdot\|_b$ denotes the $b$th absolute moment to the power $1/b$. The final deadline is deterministic. The proof starts from just one leader and pays the logarithmic penalty once. A flat initial population can give an additional gain that (1) does not try to recover.

First suppose the remaining duration $h$ lies between $L^2$ and $4L^3$. Fix $P>8b+2$. Prepare $m=\lceil L^8\rceil$ seeds within displacement $-B_1 S$ or better from the current leader at time $S=\lceil C_1\log L\rceil$, with failure probability $O(L^{-P})$.

For bounded families begin with the leader and couple a comparison population capped at $m$ by rank as in the lower proof. With $k<m$ particles, before capping the increase dominates a binomial count with parameters $k,\rho$, where $\rho>0$ is the probability of at least two children. By the second moment inequality the conditional probability of an increase at least $\rho k/2$ is at least $\eta=\rho/(4(1+\rho))$. At each such step the population grows by factor $1+\rho/2$ or reaches the cap. Declare every subsequent step successful after saturation. The number of successes dominates a binomial count with parameters $S,\eta$, by conditioning at each step and using independent uniforms. For $C_1$ large, $\lceil\log m/\log(1+\rho/2)\rceil\le \eta S/2$. A binomial lower-tail bound gives the required error, increasing $C_1$ in terms of $P$. The displacement bound is automatic. For independent binary jumps use the predetermined capped tree of the Gaussian proof. It has $m$ particles after $S$ steps for large $C_1$. Each prescribed lineage has probability at most $e^{-S}$ to fall below $-B_1 S$, by taking $t>0$ with finite negative moment and choosing $e^{-tB_1}\mathbb E e^{-tX}\le e^{-1}$. The union bound suffices.

Now use a single-generation target at distance $h-S$ from those seeds in width $w=W-D\log L$ with fixed $D>P+17$. The distance is between $w^2/2$ and $5w^3$ for all large $L$. The strip lower bound is available on this whole range, and gives mean hit count at least $cw^{-3}$ in each full tree. Its second moment is bounded by a constant exactly as for a window. Indeed the expected completions from coordinate $x$ summed over all possible remaining lengths through $5w^3$ are at most $Ce^{-\lambda x}D_w(x)$ by summability of $f_i$. The split-pair argument therefore costs at most $C\sum_{i\ge0}e^{-\lambda i}(1+i)^3$ including ancestral hits and the diagonal. Thus one tree hits with probability at least $cw^{-6}$. The competitor calculation in Section 3 used no lower bound on the cardinality of the target set. After selection and rank comparison the probability of failure, including preparation, is bounded by
$$
        O(L^{-P})+\exp(-c m/w^6)+C m^2e^w/(Nw^3)=O(L^{-P}).
$$
On success the leader gain is at least $-B_1 S+v_w(h-S)-A/\theta$, for a fixed terminal tolerance $A$ and $v_w=\psi'(\theta)-K/(\theta w^2)+O(w^{-4})$ from the lower proof. This differs below $v_*h$ by at most $C_b\log L$, since $|w-W|=O_b(\log L)$. On failure use the moment bound of Section 4 with the actual probability $O(L^{-P})$. The contribution to the $b$th moment is $O_b((1+L)^{4b}L^{-P/2})$. This proves (1) in the short range.

For larger $n$ use the flexible blocks of Section 4 while the remaining time exceeds $3L^3$. Their durations are between $L^3$ and $\lceil 2L^3\rceil$. The final remaining time is between $L^2$ and $3L^3$ for all large $L$, and is known at the final block start. Conditional on its duration and state the single-generation argument applies. There are at most $1+n/L^3$ earlier blocks. Extend their loss sequence by zeroes. The decision to start each one was measurable at its start, so each extended term has norm at most $C_b$. Add positive losses by the triangle inequality in $L^b$. This proves (1) without treating the duration of the last flexible block as independent of its gain.

The choice of $D$ and seed growth constants depending on $b$ is legitimate for a bound on the actual selected process, whose law does not depend on this auxiliary construction. It gives no exponential tail uniform in $b$. Taking expectations, dividing by $n$ and sending $n$ to infinity at fixed $N$ recovers the proposed lower speed estimate.
