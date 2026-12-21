# Exact refinement of a noisy path and its obstruction

**Candidate theorem for Stone VI.** A stochastic substitution on wires transfers any simulation at one noise level to weaker noise, without accumulating error with the number of wires. For $r_*(p,d)$, the least number of sequential batches sufficient to reproduce every finite path with independent depolarizing noise $p$ exactly, this gives
$$
 \begin{aligned}
  \limsup_{p\downarrow0}p r_*(p,d)&\le 2\liminf_{p\downarrow0}p r_*(p,d),\\
  \limsup_{p\downarrow0}p r_*(p,2)&\le \tfrac{16}{3}\lambda_*<13.113253 .
 \end{aligned}
$$
Here $\lambda_*=2.45873482259\ldots$ solves
$$
            3 e^{-4\lambda_*/3}=\tfrac{1}{27}+\tfrac89 e^{-\lambda_*}.
$$
We prove an exact optimality result for the substitution from a qubit path of identity probability $1/3$. We also show why the simplest independent substitutions cannot improve the factor two in the weak-noise comparison by compressing a single stage. This leaves [Stone VI](../v5/CONJECTURES.md) open. The [previous upper construction](../v5/weaknoise.md) had qubit constant about 41.9, and the [earlier proposed lower bound](../v7/quantum.md) is 2.0054616.

## 1. An exact transfer criterion

Use the binary game of [the finite reduction](../v6/game.md). Label a nonidentity by one, called a fault. Write $a=d^{-2}$, $b=1-a$. The target gives independent faults of probability $q=bp$, while an edge from a sender called no earlier than its receiver, a cut, gets a fresh Bernoulli($b$) label. Other wires get arbitrary labels chosen by the time the receiver is called. This argument uses the earlier reduction only for the interpretation as open quantum laboratories.

Replace every wire by $k$ consecutive wires, retaining all original vertices. For $0<q<b$ set $H=1-q$. We seek a channel from one bit to $k$ bits with output laws $K_0,K_1$, so that
$$
  H K_0+qK_1=T,\qquad aK_0+bK_1=Q,                             \tag{1}
$$
where $T$ is the independent product with fault probability $h\in(0,b)$. The law $Q$ must admit a draw in which one marked edge gets a fresh cut and all other labels are committed before its draw. The mark and other labels may be jointly randomized. This is a local, nonadaptive implementation of the random input law of the channel. Free inputs may sample directly from their corresponding $K_c$.

Write $T_j=\binom{k}{j}h^j(1-h)^{k-j}$. A necessary and sufficient condition for such a channel is the existence of $u_j\ge0$ for $0\le j<k$, summing to one, with $u_{-1}=u_k=0$, such that
$$
         \frac aH T_j\le Q_j=a u_j+b u_{j-1}
                       \le\frac bq T_j\qquad(0\le j\le k).     \tag{2}
$$
Indeed $u_j$ is the probability of $j$ faults off the marked edge. Solving (1) for the two laws gives precisely the nonnegativity constraints in (2), after projecting onto the count. Conversely choose the count off the mark using $u$, choose a uniform mark and place those faults uniformly among the remaining positions. This makes $Q$ exchangeable. Solve (1) on counts, using uniform placements given each count. Both input laws are normalized since $Q,T$ are. Allowing a nonempty set of fresh, simultaneous cuts gives the same criterion because all but one can be sampled in advance as part of the random pattern defining $Q$.

**Transfer.** If a path on $n$ vertices with fault probability $q$ admits $r$ batches at total variation error $\epsilon$, the refined path on $1+k(n-1)$ vertices at fault probability $h$ admits $(2k-1)r$ batches at error at most $\epsilon$.

Use $2k-1$ successive fine batches per coarse batch. Call each coarse vertex in the middle batch of its stage. Each stage has $k-1$ earlier slots and $k-1$ later slots. At the start of a stage, the coarse policy decides which vertices to call and the newly free labels. Thus for every wire ending at a newly called vertex, we know whether it is free or a cut.

- For a free wire, sample $K_c$ for its chosen label $c$. Call the intermediate vertices in the earlier slots of the receiver's stage in increasing order. These labels are all free.
- For a cut, draw the marked edge and all other labels at the start of the receiver's stage. Call the intermediate vertices strictly to the right of this edge in increasing order in the earlier slots. Call those to its left, including its sender if intermediate, in increasing order in the later slots of the coarse sender's stage. If the marked edge ends at an intermediate vertex, that vertex belongs to the first group. The marked receiver occurs no later than the marked sender, including when both coarse endpoints belong to a common stage. All edges except the mark are free.

The missing input label for a coarse cut can be generated at the end of the coarse sender's stage. Given the realized $k$-bit vector $x$ draw $c$ according to the posterior with masses $aK_0(x)/Q(x)$ and $bK_1(x)/Q(x)$. Zero denominators are irrelevant. The policy ignores latent marks, early fills and fine cut draws until this posterior step. Thus from the standpoint of the coarse policy this step draws a fresh bit of parameter $b$, independently over cuts, followed by the corresponding channel output. Even when earlier slots have already been executed, their randomness was independent of the virtual history and unused by it. This can also be checked by drawing the entire marked pattern and an independent cut coin secretly at the receiver's stage, revealing the coin to the fine game at the marked sender, then revealing the posterior bit to the coarse game at the stage end. The marked sender's timing never depends on that secret coin.

Induction gives the terminal coarse law passed through the independent product of the channels in (1). Total variation contracts, proving the transfer even for approximate policies. A shorter requested path is obtained by marginalization, generating any deleted exterior part as private simulation using the same stage rules. In particular for exact, all-length budgets
$$
          r_*(h/b,d)\le (2k-1)r_*(q/b,d).                       \tag{3}
$$

## 2. The cost of arbitrarily fine subdivision

Suppose $0<q<1/4$ and take $h=q/[k(1-2q)]$. Then
$$
 T_1\ge \frac{q}{1-2q}\left(1-\frac{q}{1-2q}\right)\ge q .
$$
Use $u_0=T_0+T_1$ and $u_j=T_{j+1}$ for $1\le j<k$, with missing binomial terms zero. At zero the lower bound in (2) follows from $T_1\ge q$, and the upper from $T_0\ge1-kh\ge1/2$. At one use $bT_1\le Q_1\le b$, since $a\le b$ and $u_0+u_1\le1$. For $j\ge2$ use $bT_j\le Q_j=bT_j+aT_{j+1}\le T_j$, as $kh\le1/2$ makes these binomial masses decreasing. Here $a/H\le b$.

For fixed coarse noise $p=q/b$ and requested fine noise $s\downarrow0$, choose $k=\lceil p/[s(1-2q)]\rceil$. Then $h/b\le s$ and additional independent noise can be applied for free by a receiver wrapper. Equation (3) gives
$$
   \limsup_{s\downarrow0}s r_*(s,d)\le
                         \frac{2p}{1-2bp}r_*(p,d).
$$
Sending $p$ down to zero along a minimizing sequence proves the first claim. Finiteness follows already from the prior all-length construction.

## 3. The sharp local threshold at the qubit two-batch input

Take $a=1/4$, $b=3/4$, $H=1/3$, $q=2/3$. The [two-batch construction](../v6/two-batches.md) attains this input for every length. We determine the smallest limiting value of $kh$ feasible in (2) as $k\to\infty$.

Write $M=HK_0$ as a measure on counts. Then $0\le M_j\le T_j$, $\sum_j M_j=1/3$, and
$$
                   Q=\tfrac98 T-\tfrac38 M.
$$
At $z=-1/3$ the generating function of $Q$ vanishes, because $a+bz=0$. Consequently
$$
 3(1-4h/3)^k=\sum_{j=0}^k z^j M_j
       \le T_0+(1/3-T_0)/9 .                                   \tag{4}
$$
Here all $z^j$ for $j\ge1$ are at most $1/9$. For $kh\to\lambda<\infty$ the limit of (4) implies $\lambda\ge\lambda_*$. In fact with $t=e^{-\lambda/3}$ the equation is $81t^4-24t^3-1=0$, with just one positive root by the derivative or the single sign change.

For sufficiency take $h=\lambda/k$ at fixed $\lambda$ slightly above $\lambda_*$. Put
$$
 M_0=\frac{27(1-4h/3)^k-1/3}{8},\qquad
 M_2=1/3-M_0,\qquad M_j=0\quad(j\ne0,2).
$$
Then $Q(z)=0$. For all sufficiently large $k$ these masses are positive and bounded by $T_0,T_2$. For the first use the strict version of (4) at the limit. For the second, at the root the limiting $T_0+T_2=e^{-\lambda_*}(1+\lambda_*^2/2)$ exceeds $0.344>1/3$, and continuity applies. Hence the two inequalities relative to $T_j$ hold.

To realize $Q$, divide its generating polynomial by $a+bz$ and call the coefficients $u_j$. They sum to one. First $u_0=Q_0/a>0$ and $u_1=(Q_1-3Q_0)/a>0$, since at the limiting root $Q_0=(3/4)e^{-\lambda_*}$ and $Q_1=(9/8)\lambda_* e^{-\lambda_*}$ with $\lambda_*>2$. For $j\ge2$ use the reversed recursion
$$
      u_j=b^{-1}\sum_{i=j+1}^k (-1/3)^{i-j-1} Q_i .
$$
These are alternating sums starting positive with strictly decreasing magnitudes because $Q_i=(9/8)T_i$ for $i\ge3$ and $kh\to\lambda<3$. This proves (2) and the asserted optimal limiting cost in this class. The [rational check](noise_check.py) brackets the root, exponential values and strict margins used here.

For fine noise $s$ choose $k=\lceil \lambda/(bs)\rceil$. Formula (3) now gives $\limsup s r_*(s,2)\le4\lambda/b$. Let $\lambda\downarrow\lambda_*$. The sharpness claim concerns the substitution at this fixed coarse input, not unrestricted simulation or the prefactor for managing stages.

## 4. A timing obstruction to a lossless refinement

Suppose $q\to0$, $k\to\infty$ and $kh/q\to1$. Consider any channel satisfying (1) whose random-input output $Q$ can be realized with at least one nonadaptive cut. Its one-fault probabilities must approach uniform placement in total variation of the subprobabilities,
$$
       \sum_{j=1}^k |Q(\{j\})-b/k|\longrightarrow0,             \tag{5}
$$
where $\{j\}$ means exactly one fault at $j$. Indeed $Q(\varnothing)\le a$, and from (1) the mass of multiple faults is at most $(b/q)\binom{k}{2}h^2=o(1)$. Each one-fault probability is at most $(b/q)h=(1+o(1))b/k$. These facts imply (5) and $Q(\varnothing)\to a$.

Consider two adjacent coarse wires, both cuts, with independent output law $Q\otimes Q$. Try to implement the pair as one stage with a schedule chosen before its cut outcomes, at least one cut per segment, and all other labels committed in advance. In either segment the probability of no fault is at most $a$ and at most $a^2$ conditional on two or more cuts. A preassigned fault makes that probability zero. Thus with probability $1-o(1)$ each segment has exactly one cut and every other label is zero. On this good event the two cut labels are independent, each with fault probability $b$. Equation (5) and independence of the output segments force the joint distribution of the two marked positions to approach the product of uniforms in total variation, by considering their simultaneous single-fault probabilities and dividing by $b^2$.

For every fixed $\delta\in(0,1/2)$ there is therefore positive probability of the first cut in the first $\delta k$ positions of segment one and the second in the last $\delta k$ positions of segment two, on a good event. Between these cuts consecutive vertices must be called in strictly increasing batches. Their number is at least $(2-2\delta)k-O(1)$. Thus any such isolated implementation needs $(2-o(1))k$ batches in the worst case. The stage bound in Section 1 has this leading cost. A proof of Stone VI by subdivision must address this obstacle, for example by overlapping stages or abandoning the requirement of independent substitutions. The obstruction concerns a local class only.
