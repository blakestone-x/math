# A matching lower bound for bounded branching laws

**Candidate result.** In each generation every particle independently replaces itself by a random list of children, with displacements relative to their parent. Use independent copies of one fixed law over parents and time. Keep the $N$ rightmost children globally, breaking ties consistently. Begin with $N$ particles at the origin. Assume that the number of children is in $[1,B]$, with positive probability of at least two, and that all displacements are in $[-B,B]$. Siblings need not be independent. Let
$$
 \psi(t)=\log\mathbb E\sum_j e^{t X_j},
 \quad \psi(\theta)=\theta\psi'(\theta),\quad
 v=\psi'(\theta),\quad \sigma^2=\theta^2\psi''(\theta)>0
$$
for a finite $\theta>0$. Here $X_j$ lists the displacements of a single family. Set $L=\log N$, $W=L+3\log L$, and $K=\pi^2\sigma^2/2$.

For the limiting speed $v_N$ of the rightmost particle we propose
$$
                 v_N\ \ge\ v-\frac{K}{\theta W^2}-O(L^{-3}).       \tag{1}
$$
The [record argument](binary-upper.md) gives the other direction. We use [the bounded-walk estimates](branch-kernel.md). A fixed-width interval replaces a point target, so lattice displacements are allowed. This argument does not require the graph model.

## 1. Centering at the speed being tested

Write $\Lambda$ for the mean measure of the displacements. Give $X$ the probability law $e^{\theta X-\psi(\theta)}\Lambda(dX)$ and put $Y=\theta(v-X)$. Then $\mathbb E Y=0$ and $\mathbb E Y^2=\sigma^2$. Let $\chi(s)=\log\mathbb E e^{sY}$. For width $w$ choose $s$ near zero and $a=\chi'(s)$ with
$$
             \gamma=a+\chi(s)-sa=K/w^2.
$$
The derivative of the left side in $s$ is $(1-s)\chi''(s)$, positive near zero. Thus $s=O(w^{-2})$, $a=K/w^2+O(w^{-4})$. Set $\lambda=1-s$, $v_w=v-a/\theta$.

In a fresh family tree from position zero use the coordinate $x=\theta(v_w i-P)$ for position $P$ in generation $i$. Its increment is $Z=Y-a$. Under the extra probability tilt $e^{sY-\chi(s)}$ the increment is centered, bounded, and has variance $\sigma^2+O(w^{-2})$. The original mean measure in these coordinates is exactly $e^{\lambda Z+\gamma}$ times that probability law. If $P_h(x,dy)$ denotes the centered walk kernel killed on leaving $[0,w]$, write $K_h=e^{\gamma h}P_h$. The expected measure of the descendants over $h$ steps in the strip is
$$
                             e^{\lambda(y-x)}K_h(x,dy).            \tag{2}
$$
The discrepancy in the variance changes the exponential rate by $O(w^{-4})$, harmless for $h\le5w^3$.

## 2. Counting hits in an unselected tree

Prune every branch the first time it leaves the strip. Use bins $I_j=[j,j+1)\cap[0,w]$ for integer $0\le j\le w$, including the last point when $w$ is an integer. Write $d(x)=1+\min(x,w-x)$ and $d_j=d(j)$. Changing a location by a bounded amount changes its distance factor by at most a constant multiple. We use for $h\le5w^3$
$$
 \begin{aligned}
 K_h(x,I_j)&\le C d(x)d_j f_h,\qquad f_h=(1+\min(h,w^2))^{-3/2},\\
 K_h(x,I_j)&\le C d(x)d_j w^{-3} \quad(x\le w/4,\ j\ge w/2),\\
 K_h(0,[0,A])&\ge c w^{-3}\qquad (w^3/2\le h\le4w^3)
 \end{aligned}                                                    \tag{3}
$$
for some sufficiently large fixed $A$. The second bound also holds with a fixed smaller positive separation as in the kernel proof. The sum of $f_h$ over this horizon is bounded. The zeroth kernel is a point mass.

Count hits of $[0,A]$ at any set $\mathcal J$ of generations in $[w^3/2,4w^3]$. By (2) and (3) the expected count in one tree is between $c|\mathcal J|/w^3$ and $C$. For a prefix ending at $y$, the expected number of completions, including a possible immediate hit, is at most $C e^{-\lambda y}d(y)$ by summation. Its second moment at the seed is bounded as follows. Split a pair of hits at its last common ancestor $x$. If the hits descend from two distinct children, condition on the list of displacements. There are at most $B^2$ ordered choices, child positions differ from $x$ by bounded amounts, and subsequent subtrees are independent. Thus the expected pair contribution per such ancestor is at most $C e^{-2\lambda x}d(x)^2$. The same bound includes an ancestor which is itself a hit since then $x\le A$. Sum by (2) over times and bins. The result is at most $C\sum_{j\ge0}e^{-\lambda j}(1+j)^3=O(1)$. Consequently a single tree succeeds with probability at least $c(|\mathcal J|/w^3)^2$.

## 3. Selecting the best $N$ in a forest

Grow $M\le N$ independent pruned trees from zero. At each generation also delete all but the $N$ smallest coordinates among remaining children, together with the future descendants of deleted children. We bound the expected number of **full pruned** hits thereby lost, counting each at most once. At the first selection loss along its ancestry a candidate child at coordinate $y$ has at least $N$ other full pruned particles of its generation with coordinate $z\le y$. Hence it suffices to sum over candidate and competitor pairs, multiply by the expected number of completions from the candidate and divide by $N$. No independence of competing particles is assumed.

For clarity, conditional on a split ancestor at $x$ the expected pair count in bins $I_j,I_l$ after $h\ge1$ further steps through different children is at most
$$
 C e^{\lambda(j+l-2x)} d(x)^2 d_j d_l
             f_{h-1}^2 .
$$
Indeed condition on the two child displacements and use (2) and (3) independently after this single step. For $x\le w/4$, $j\ge w/2$, replace one factor $f_{h-1}$ by $w^{-3}$ using the separated-bin bound from the candidate child, whose initial position is within a fixed distance of $x$. For $h=1$ that separated pair is impossible. For different seed trees use the same bounds at $x=0$ with $h$ instead of $h-1$.

The ancestor means, summed over earlier generations, cost at most $C e^{\lambda i}d_i$ for $x\in I_i$. The candidate continuation costs at most $C e^{-\lambda j}d_j$. Summing over $h$ and then the bins, in the separated case the total divided by $N$ per ordered seed pair is therefore bounded by
$$
 \frac{C}{Nw^3}\sum_{i\ge0}e^{-\lambda i}(1+i)^3
             \sum_{0\le l\le j\le w}e^{\lambda l} d_j^2 d_l
                   \ \le\ \frac{C e^w}{Nw^3}.                    \tag{4}
$$
Here $l\le j$ follows from $z\le y$ even when ties occur. For fixed $l$ there are at most $1+w-l$ choices of $j$ and $d_j\le1+w-l$. Also $\lambda=1+O(w^{-2})$. In the complementary region $l-i\le3w/4+1$, so polynomial factors are absorbed by the exponential saving even without the separated bound. This proves (4) for all pairs.

The selected forest is dominated in position by the true $N$-particle system started with at least $M$ particles at or above zero. To couple them, at each step match every retained forest particle in decreasing order of position to its corresponding actual rank. Give matched parents identical lists of increments. Removing out-of-strip children can only decrease ordered positions, and retaining the best $N$ preserves the comparison. Continue inductively, using fresh lists for unmatched actual particles. Therefore the probability that the actual leader never reaches $v_w h-A/\theta$ at a generation $h\in\mathcal J$ is at most
$$
              \exp[-cM(|\mathcal J|/w^3)^2]+
                         C M^2 e^w/(Nw^3).                       \tag{5}
$$
The comparison concerns leader position at specified generations, regardless of which lineage becomes the leader.

## 4. A stopping rule with bounded expected loss

Start a block at the current leader, translating that position to zero. Let $\rho>0$ be the probability that one family has at least two children. For each integer $r$ from 1 through $R=\lceil D\log L\rceil$ put $M=r^6$, $H_r=\lceil 2M/\rho\rceil$ and $w_r=W-r$. These quantities satisfy $M\le N$, $H_r=o(L^3)$ uniformly for large $N$. By time $H_r$ at least $M$ particles have position at least $-BH_r$ except with probability $e^{-cM}$ up to a constant. Indeed track a subpopulation starting at the leader and retain at most $M$ members. At every step before saturation one designated parent gives a population increase with probability $\rho$, independently of the past. No parent has zero children. This lower process is coupled by ordered positions just as above. A binomial tail proves the estimate.

Use disjoint consecutive windows of generations
$$
    \left[\left\lceil (2-1/r)L^3\right\rceil,\
                   \left\lceil (2-1/(r+1))L^3\right\rceil\right).
$$
At time $t$ in window $r$ test whether the actual leader is at least
$$
                 -BH_r+v_{w_r}(t-H_r)-A/\theta .
$$
In (5) use the generations of this window minus $H_r$. There are at least $c w_r^3/r^2$ such generations and they all lie between $w_r^3/2$ and $4w_r^3$. Also $e^{w_r}/(Nw_r^3)\le C e^{-r}$. Hence failure throughout window $r$ has probability at most $C e^{-c r}$ conditional only on the initial configuration. Each comparison concerns the unmodified actual process up to its test window.

Stop at the first successful test, or at $\lceil2L^3\rceil$ if none succeeds. For the duration $\tau$ and leader displacement $G$ of the block let $v_*=v-K/(\theta W^2)$. At success in window $r$,
$$
                v_*\tau-G\le C(1+r^6)
$$
because $v_*-v_{w_r}=O((1+r)/L^3)$. Reaching this window implies failure of the preceding one for $r>1$. The loss on total failure is at most $C L^3$ by bounded displacements. Choose $D$ sufficiently large and sum over $r$. The conditional expected positive loss is bounded uniformly by a constant.

Repeat from each new leader with fresh offspring lists. By a deterministic horizon $n$ at most $1+n/L^3$ blocks can have started. Up to the last incomplete block, expected positive losses therefore sum to at most $C(1+n/L^3)$ by conditioning at each block start. More explicitly one may include the entire block that straddles $n$ and then subtract at most $O(L^3)$ for its unused part, since a leader moves by at most $B$ per step in absolute value. Divide by $n$ and let $n\to\infty$ at fixed $N$. The speed law and boundedness imply (1).

The non-extinction assumption, bounded jumps and bounded family size are used explicitly. The estimate does not cover arbitrary tails, an infinite critical tilt, or systems with extinction.
