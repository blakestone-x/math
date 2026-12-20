# A small local obstruction can force almost maximal global error

**Candidate theorem.** In a network with independent repetitions of a Weyl noise law, one finite failure of exact simulation at a given batch limit forces the error toward one exponentially fast. A four-lab example demonstrates why testing short windows can miss a global obstruction, even when the links are independent and identical.

## 1. An exact four-lab separation

Take four labs on a line with three independent qubit depolarizing links of noise strength $p=2/3$. Write 0 for the identity Weyl label and 1 for a nonidentity. The ideal bits are independent fair coins. In a random assignment in the binary game of duality.md the chance of identity is instead $a=1/4$.

Each consecutive three-lab window has an exact two-batch realization, by oneround.md with $H^2=(1/2)^2=a$. On the four-lab path the **exact two-batch minimax trace error is $1/16$**. Use the following terminal score on the three labels. Give $1/4$ if the middle bit is 1. If the middle bit is 0 give 1 if either of the other bits is 0, and zero otherwise. Its ideal expectation is $1/2$.

If the middle edge is a cut, it is 0 with probability $1/4$ and the score is at most $1/4+3/16=7/16$ in expectation. Condition here only on the first batch, which fixes all cuts for a two-batch policy. If the middle edge is free, lab 2 is called first and lab 3 second. Both flanking edges are cuts. Their outcomes are independent uniforms on the original label alphabet, and the last edge is a fresh draw in the second batch. If the first edge has already revealed identity, the best score is 1. Otherwise a middle 0 can score 1 only with probability $1/4$ from the last edge, while a middle 1 gives $1/4$ directly. Even granting knowledge of the first cut, the upper bound is again $7/16$. This is a gap of $1/16$.

For attainment mix the following first batches with integer weights divided by 216. The second batch contains all remaining labs. In each case assign 0 to all free edges, except in the two cases with a copying instruction.

- $\{2,4\}$ has weight 72, and $\{1,4\}$ has weight 42.
- $\{2,3\}$ has weight 18. Copy the bit of edge 2 to edge 3.
- $\{1,3\}$ has weight 16, and $\{3\}$ has weight 38.
- $\{1,2\}$ has weight 30. Copy the bit of edge 1 to edge 2.

The resulting probabilities in lexicographic order from 000 to 111 are
$$
 \left(\frac{11}{144},\frac18,\frac18,\frac18,
       \frac19,\frac3{16},\frac18,\frac18\right).
$$
Only the sixth exceeds $1/8$, by $1/16$. Lift each freely assigned nonidentity bit to a uniform nonidentity label. This proves the matching upper bound. The rational certificate is in oneround_check.py. The independent numerical flow computation appears in duality_check.py.

## 2. Amplifying any obstruction

Fix a batch budget $r$. Suppose a finite subnetwork with law $P$ has optimal error $\delta>0$. In a larger acyclic network take $b$ vertex-disjoint copies, with selected internal wire labels jointly distributed as $P^{\otimes b}$ in the target. Additional edges are allowed. Then
$$
                  E_r^{\rm large}\ge 1-2e^{-b\delta^2/2}.         \tag{1}
$$
A single copy by itself also gives the lower bound $\delta$ by restriction. The simulator may coordinate across all copies and adapt to outcomes anywhere in the network.

**Proof.** By the finite dual formula of duality.md choose a score $0\le f\le1$ with ideal mean $\mu$ and maximum game mean $v=\mu-\delta$. For $s>0$ replace its terminal reward by $e^{sf}$. The single-copy optimal mean is at most $\exp(sv+s^2/8)$ by Hoeffding's lemma applied to each policy. The product of the $b$ single-copy backward values, allowing empty local steps, is a supermartingale in the larger game. In fact, given the entire past and the next action, the newly random internal labels are conditionally independent across the copies. The action restricts to an admissible choice for each copy. Thus each factor has conditional expectation at most its previous value and the conditional product expectation factors. Extra labels do not affect that argument. This proves
$$
        \mathbb E_{\rm sim}\exp(s\textstyle\sum_j f_j)
                         \le \exp(b(sv+s^2/8)).
$$
At the threshold $b(v+\delta/2)$ take $s=2\delta$. The simulated upper tail is at most $e^{-b\delta^2/2}$. Under the ideal product law the lower tail is at most the same by the ordinary bounded-variable estimate. Subtracting gives (1). This proof uses the classical game only after the quantum lower-bound reduction.

**Consequence.** For a fixed independent identical Weyl channel on a path and any fixed $r$, either every path length is exactly realizable in $r$ batches, or the minimax error tends to 1 exponentially. Place disjoint copies of any failing segment along a long path. In the four-lab example, two batches give error at least $1-2\exp(-\lfloor n/4\rfloor/512)$. This particular bound is weak at small sizes.

For any fixed depolarization $p>0$ let $r_*$ be the least integer budget allowing exact simulation of *every* length, finite by weaknoise.md. For every fixed $0\le\epsilon<1$ the minimum number of batches at tolerance $\epsilon$ equals **exactly** $r_*$ for all sufficiently long paths. Indeed, if $r_*>1$, apply (1) to the budget $r_*-1$. This conclusion concerns a fixed channel. It does not supply a uniform length threshold as $p$ tends to zero.

## 3. Exact exponent for repeated experiments

There is a sharper statement than (1). Write $\mathcal Q$ for the one-copy game polytope, and put
$$
 B_s(P,Q)=\sum_z P(z)^s Q(z)^{1-s},\qquad
 c=\inf_{0<s<1}\max_{Q\in\mathcal Q} B_s(P,Q).
$$
For $b$ vertex-disjoint copies in a larger graph,
$$
                    1-E_r^{\rm large}\le c^b\le(1-\delta^2)^{b/2}.       \tag{2}
$$
For a disjoint union with no other edges the exact exponential rate is
$$
            \lim_{b\to\infty}-b^{-1}\log(1-E_r^{(b)})=-\log c .         \tag{3}
$$
Even joint adaptive control cannot improve this exponent over repeating one carefully chosen policy independently.

Fix $s$ strictly between zero and one, and let $Q_*$ maximize $B_s$. It is positive wherever $P$ is positive, since the independent uniform game law is feasible and mixing it into a zero on the support has infinite positive directional derivative. Write $f=(P/Q_*)^s$ on that support and zero elsewhere. The first variation toward any feasible law shows that the best simulated mean of $f$ is $B_s(P,Q_*)$. For the restriction $R$ of any larger game law to the copies, product backward values as in Section 2 imply $\mathbb E_R\prod f\le B_s(P,Q_*)^b$. By Hölder on the support,
$$
 B_s(P^{\otimes b},R)\le
 (\mathbb E_R\prod f)^{1-s}
 \left(\mathbb E_{P^{\otimes b}}\prod f^{-(1-s)/s}\right)^s
 \le B_s(P,Q_*)^b .
$$
The overlap $1-\mathrm{TV}$ is the sum of pointwise minima, bounded by this coefficient. Minimize over $s$. Cauchy–Schwarz applied to the difference and sum of square roots gives $\mathrm{TV}(P,Q)\le\sqrt{1-B_{1/2}(P,Q)^2}$, proving the second bound in (2).

By convexity in $s$ and concavity in $Q$, minimax on $[\eta,1-\eta]$ and the compact polytope gives a maximizing law for the reversed game. Take a convergent subsequence as $\eta\downarrow0$. For every interior $s$ the limit $Q_0$ has $B_s(P,Q_0)\ge c$, so its infimum equals $c>0$. Repeating $Q_0$ is feasible. For clarity, its overlap exponent follows from grouping strings by empirical frequencies $t$ on the common support. Each type contributes
$$
 \exp\{-b\max(D(t\Vert P),D(t\Vert Q_0))+O(\log b)\}
$$
by the multinomial formula, with $D(t\Vert P)=\sum_z t(z)\log(t(z)/P(z))$. There are polynomially many types and they become dense. The minimum of the displayed maximum of divergences equals the maximum over $s\in[0,1]$ of the minimum of their weighted average with weights $s,1-s$, by convex minimax. At fixed $s$ the normalized weights $P^s Q_0^{1-s}$ on the common support minimize that average, with value $-\log B_s(P,Q_0)$ using interior limits at the endpoints. This proves (3). This last classical calculation is the Chernoff error exponent. The additional argument controls arbitrary coordinated game laws.

## 4. A single long path

On a path of $n$ labs with independent identical labels in an alphabet of size $g$ let $c_j$ be the coefficient above for a path of $j$ labs at the same fixed budget $r$. Then
$$
      \lim_{n\to\infty}-\frac1n\log(1-E_{r,n})
                       =\sup_{j\ge1}\frac{-\log c_j}{j}.       \tag{4}
$$
Indeed (2) on $\lfloor n/j\rfloor$ disjoint pieces gives the lower limit. For the reverse use the product policy of Section 3 on those pieces. On every connecting edge independently assign a uniform label even when free, ignoring it for all decisions. Do the same on the remaining short tail. These choices are valid in the graph game by superposing equal-numbered batches with idle local steps. Each connecting or residual edge costs at most a factor $1/g$ in overlap, since the uniform mass dominates the ideal mass divided by $g$ and minima of products dominate products of minima. The upper limit is at most $(-\log c_j+\log g)/j$ for each $j$. Take $j$ arbitrarily large. In fact each $j$ gives a bracket on the exponent of width $\log(g)/j$, regardless of the quality of the finite-block approximation. The size of the classical optimization still grows rapidly with $j$.
