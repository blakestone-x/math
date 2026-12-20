# Permuting a vanishing fraction of the input can change the limiting law

**Question.** Keep every arrival probability in a sparse ordered graph, including its multiplicity. Can one change the law of the longest path from vertex one just by changing the order in which a few unusually well-connected vertices appear? We propose an affirmative answer, a formula for the change, and a variational problem whose unique worst placement has no atoms. The graph already has an order. Its clock variable below is cumulative arrival probability.

## 1. Statement

Retain edges independently, with edge $i\to k$ for $i<k$ having probability $p_k$. Define $T=\sum_{k=2}^n p_k\to\infty$. Represent vertex $k$ by a consecutive interval of length $p_k$ on $[0,T]$. Use two values $p_a>p_b$ satisfying
$$
 \frac{\log(1/p_a)}{\sqrt{\mathrm e T}}\to a,\qquad
 \frac{\log(1/p_b)}{\sqrt{\mathrm e T}}\to b,\qquad 0<a<b<\infty.
$$
The background has value $p_b$. The intervals of value $p_a$ form layers of widths $w_r$, starting at $s_r$. Suppose the number of layers is at most polynomial in $T$, and every nonempty layer and intervening or exterior background block has width at least $T^{-C}$ for some fixed $C$. Allow layers touching either endpoint. Assume weak convergence of finite measures
$$
        \mu_T=\sum_r w_r\delta_{s_r/T}\ \Rightarrow\ \mu,\qquad
                    \mu([0,1])=\lambda<\infty.
$$
Thus the total width is bounded. The fraction of vertices in all layers together is $O(p_b/(Tp_a))$. For a standard unit Brownian excursion $\mathcal E$ write $M^*=\sup\mathcal E$, $I_u=\mathbf1_{\{\mathcal E(u)>a\}}$, and
$$
 J(\mu)=\mathbb E\!\left[\mathbf1_{\{M^*\le b\}}
             \exp\left(-\mathrm e\int I_u\,\mu(du)\right)\right].
$$

**Candidate theorem.** With $R_n$ the maximum edge count from vertex one, and $F$ the full tree height of [the homogeneous calculation](critical-window.md),
$$
      d_{\rm TV}(\mathcal L(R_n),
               \mathcal L(F_{T+\log J(\mu)/\mathrm e}))\to0.        \tag{1}
$$
Here $Q(b)e^{-\mathrm e\lambda}\le J(\mu)\le Q(b)$. For a single layer of width tending to $w$ at position $u$,
$$
 J(w\delta_u)=Q(b)-(1-e^{-\mathrm e w})\Pr(M^*\le b,\ \mathcal E(u)>a).
$$
At the start the reduction is zero. At the midpoint it is strictly positive for $w>0$. Hence the two graph laws stay separated in total variation, by strict monotonicity of the limiting minimum survival function at a rounded central threshold. This compares independent-edge ensembles with identical multisets of head probabilities. Labelled graphs sampled under the two orders need not differ only on the layer vertices.

For example take background count $\lfloor t e^{b\sqrt{\mathrm e t}}\rfloor$, layer count $\lfloor w e^{a\sqrt{\mathrm e t}}\rfloor$, and probabilities $e^{-b\sqrt{\mathrm e t}},e^{-a\sqrt{\mathrm e t}}$, respectively. Then $T=t+w+o(1)$. Splitting the layer into $m=\lfloor t\rfloor$ nearly equal groups equally spaced through the background gives $\mu=w\,du$, so the penalty depends on the excursion's occupation time above $a$.

## 2. Removing the randomness of the phase boundaries

Use the same tree notation as in the homogeneous proof. At each arrival switch to the marking and dummy rates of the next $p_k$. Until that arrival the total rate is $1/p_k$ and the next reachable depth has the required graph transition. The gaps are independent exponentials of means $p_k$ because their conditional laws are constant. Write $h=\exp(-a\sqrt{\mathrm e T}/4)$. The maximal deviation of the arrival times from their deterministic partial sums exceeds $h$ with probability at most $\sum p_k^2/h^2\le Tp_a/h^2=o(1)$, by the maximal inequality for independent centered sums. All boundary comparisons below take place on the complementary event. We bound probabilities of exceptional genealogies unconditionally.

Take $j=\mathrm e T-\tfrac32\log T+O(1)$, $m_j=\tfrac32\log j$, and pass to a subsequence with strictly increasing $j$ and $\mathrm e T-j-m_j\to x$. At a marked birth of type $d\in\{a,b\}$, meaning the current arrival probability is $p_d$, the chance of a full generation-$j$ descendant by $T+h$ when its position exceeds $(d+\epsilon)\sqrt j$ is at most $Cj^{3/2}e^{-(d+\epsilon)\sqrt j}$ for a birth at generation at most $j$. This follows by counting full descendants as in the homogeneous proof. There are at most $T/p_d$ such births through the last arrival. Conditioning at each birth and summing shows that with high probability every successful marked genealogy (following the chosen highest predecessor) satisfies all these type-specific upper barriers. Fix $\epsilon>0$ small compared with $a$ and $b-a$.

Conversely, choose one candidate path from the entire full tree, independently of the marking randomness. Suppose every birth along the path, whenever the boundary comparisons hold, would have $V\le(d-\epsilon)\sqrt j$ for every possible type $d$ there. The probability of losing this path while the comparisons hold is at most
$$
           Cj\sum_{d=a,b}p_d e^{(d-\epsilon)\sqrt j}=o(1).
$$
Indeed, before testing the selected parent at step $i$, the current type is known. For any eligible type its rank is at most the full count at levels at least $i-1$ by $(i+(d-\epsilon)\sqrt j)/\mathrm e$. Multiply each count by $p_d$ and sum as in the homogeneous lower bound. This uses only the past and fresh uniforms. It does not condition a mark on future boundary accuracy.

## 3. A tree with pauses

Use two deterministic lists of intervals. For an upper estimate shrink each layer by $h$ at each end. For a lower estimate enlarge it by $h$ at each end, clipping at zero. For large $T$ intervals in each list are disjoint. Denote their left endpoints by $s$ and lengths by $w$. Their total changes in width are $o(1)$.

Prune a full tree as follows. If a retained individual of generation $k$ is already alive at $s$ and
$$
                         \mathrm e s-k>A\sqrt j,
$$
ignore all its births in $[s,s+w]$ and their entire progeny. All other births are retained unless pruned by another interval. Use $A=a+2\epsilon$ for the upper estimate and $A=a-2\epsilon$ for the lower. Impose the further restriction $\sup V/\sqrt j\le B$ on candidate genealogies, with $B=b+\epsilon$ above and $B=b-\epsilon$ below. Use respective deadlines $T+h$ and $T-h$.

For the upper estimate every marked path reaching generation $j$ by the last arrival survives pruning with high probability. A first deleted child would have $V>A\sqrt j-1$ at a genuine type-$a$ birth, contradicting the upper barrier. For the lower estimate any surviving path has, at each birth in an enlarged interval, $V\le A\sqrt j+\mathrm e w$. Trace back to the last individual on this path alive at the interval start. If it had been above the cut, its first child on the path would have been deleted. All interval widths are bounded, so the lower type-$a$ condition holds. The common barrier covers type $b$. Select the earliest successful surviving path without looking at marks. The first-loss estimate now applies. These two full-tree comparisons sandwich the desired success probability up to $o(1)$.

## 4. Compressing the pauses

Given each retained individual's birth time and generation, its future pause intervals are deterministic. Its offspring times outside those intervals form a rate-one Poisson process on the allowed times. Compress its age clock by removing the pauses, independently for each individual. Recursion by generation gives an ordinary Yule tree. Conversely, given the compressed tree, insert the pauses deterministically, starting from the root. Almost surely no child falls exactly on a specified boundary.

On a given ancestral line the total delay is a sum of widths. Each interval is charged at most once, when the last ancestor born by its start is above the cut and the line continues past that ancestor. In this case the next birth must be after the interval. Thus the delay along any prefix is bounded by $\lambda+o(1)$. Compressed and original normalized positions differ by $O(1/\sqrt j)$.

We give the limiting argument precisely since the number of intervals can grow. Let $f_j$ be a compressed ancestral trajectory $V(v_{\lfloor jr\rfloor})/\sqrt j$ converging in Skorokhod topology to a continuous $f$ with $f(0)=f(1)=0$. Then the convergence is uniform. Birth times along the line are $i/\mathrm e+O(\sqrt j)$ uniformly, including after reinserting pauses. The maximum gap between successive births is $o(\sqrt j)$ since the largest jump of $f_j$ tends to zero. For a cut at $s$ before the terminal birth, its last ancestor $k$ therefore has $k/j=s/T+o(1)$ and
$$
                   (\mathrm e s-k)/\sqrt j=f(s/T)+o(1)
$$
uniformly in those cuts. Cuts after the terminal birth have $s/T\to1$ uniformly and contribute zero, consistent with $A>0$. If $\mu\{u:f(u)=A\}=0$, the resulting terminal delay converges to
$$
                    D(f)=\int\mathbf1_{\{f(u)>A\}}\,\mu(du).
$$
Indeed the charged widths lie between the sums for $f>A+\delta$ and $f>A-\delta$ for every fixed small $\delta$ eventually. Apply weak convergence at continuity levels and let $\delta$ decrease to zero. The common barrier in original time also agrees eventually with $\sup f\le B$ whenever $\sup f\ne B$.

Both exceptions have zero excursion probability. The first follows by Fubini and the density at each interior time. The second follows from continuity of $Q$. Thus after compression the trajectory weight for the deadline test converges along these paths to
$$
            H(f)=\mathbf1_{\{\sup f\le B\}}\exp(-\mathrm e D(f)).
$$
Indeed the terminal criterion in compressed time is $W+\mathrm e\,(\text{delay})\le x+o(1)$ with the barrier imposed.

## 5. Passing the moving test through the trajectory transform

Here are details to justify the last distributional step. Write $H_j$ for the exact bounded weight from the compressed construction, zero on failing the common barrier, and $H$ for the limiting function above. For fixed $\beta>1$ apply the trajectory Laplace transform to $H_j^\beta$. Its limiting coefficient is $C_\beta\mathbb E H(\mathcal E)$. To justify the moving tests, use the following envelopes on trajectory space with metric $d$ inducing Skorokhod convergence, dominated by uniform distance. On the set of valid generation-$j$ trajectories the weight is determined by the trajectory alone. For each fixed integer $m$ take
$$
  U_m(f)=\sup_{j\ge m,\,g}\big[H_j(g)^\beta-m d(f,g)\big]_+,\qquad
  L_m(f)=\inf_{j\ge m,\,g}\min(1,H_j(g)^\beta+m d(f,g)),
$$
where $g$ ranges over valid trajectories of that generation. These are bounded Lipschitz bounds for every $j\ge m$. They converge to $H(f)^\beta$ at good excursion paths. For the upper limsup and lower liminf this follows from the sequential argument of Section 4, since only $g$ approaching $f$ can matter. For the reverse bounds, piecewise linear approximations with fixed bounded slopes and initial value zero give valid positive birth gaps on the generation grid for all sufficiently large $j$. A diagonal choice then approaches $f$. Apply [the prefix supplement](prefix.md) at fixed $m$ and then use bounded convergence.

As in [the joint minimum comparison](race.md), the power-two sum is bounded by the unrestricted one. The resulting minimum of $W-\log H_j$ has limiting survival $G(x+\log\mathbb E H(\mathcal E))$. The probability of no successful particle in each of the sandwich trees has this limit with the corresponding $A,B$. Send $\epsilon$ to zero by dominated convergence. Both limits become $G(x+\log J(\mu))$. This is the survival probability at the corresponding threshold of the comparison tree in (1). Tightness and differencing across the central lattice window as in the homogeneous case complete the proof.

The proof uses only arrival probabilities indexed by the receiving vertex, independent edges, and the declared sparsity and layer scales. Its time-change construction need not describe dependence across heads, a persistent positive fraction of exceptional arrivals, or other path objectives. See [the placement problem](placement.md) and [numerical checks](evidence.md).
