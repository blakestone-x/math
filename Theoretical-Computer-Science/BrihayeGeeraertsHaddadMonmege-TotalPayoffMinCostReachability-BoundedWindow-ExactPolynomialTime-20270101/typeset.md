# Exact total-payoff, min-cost reachability, and bounded-window games in polynomial bit time, conditional on the maximum-norm contraction theorem

Blake Stone — January 1, 2027

## Abstract

We give deterministic polynomial-bit algorithms for three established classes of two-player perfect-information quantitative games with binary-encoded signed integer weights, conditional on the maximum-norm contraction oracle theorem reported in OpenAI's November 24, 2026 manuscript. We compute all extended-integer values of min-cost reachability games and of total-payoff games, and globally optimal positional strategies for the latter. For the one-dimensional direct and eventual bounded-window mean-payoff objectives we obtain the complete winning region, also yielding polynomial time for fixed windows at or above the classical large-window threshold. Earlier pseudo-polynomial iterations of Brihaye–Geeraerts–Haddad–Monmege use nested greatest and least fixed points and cannot simply be replaced by ordinary discounted mean-payoff iteration. Our mechanism is a quantitatively controlled anchored contraction on each of the two levels. An exponentially large iteration bound has polynomial binary length, and therefore suffices to select a tiny dyadic contraction perturbation whose fixed point determines the exact integer answer. The nested oracle remains polynomial-bit, including all requested precisions and all intermediate rational denominators. The results concern deterministic, finite, one-dimensional games, not arbitrary stochastic total-payoff games or arbitrary binary-sized fixed windows below the large-window threshold.

## 1. Models, source results, and conditional input

Let $G=(V_{\max},V_{\min},E,w)$ be a finite directed graph with $n$ vertices, every vertex having at least one outgoing edge, and signed integer weights $w(e)$ written in binary. Set $W=\max(1,\max_e|w(e)|)$ and $C=(n-1)W$. The owner of a vertex selects the next edge. Both players may use arbitrary history-dependent strategies. For a play with edge sequence $e_1,e_2,\ldots$, put $S_k=\sum_{j=1}^k w(e_j)$.

The mean-payoff and inferior total-payoff objectives are respectively $\liminf_{k\to\infty}S_k/k$ and $\liminf_{k\to\infty}S_k$; Max prefers larger payoff. For superior total payoff replace the latter liminf by limsup. A min-cost reachability (MCR) game additionally has a designated target set $T$; the payoff is the sum through the first visit to $T$, and is $+\infty$ if $T$ is never visited. We count starting in $T$ as payoff zero; equivalently these vertices can be replaced by absorbing zero loops. All results extend to binary rational weights by multiplying every edge by the product of input denominators, which has polynomial bit length, and hence rescaling every finite value and threshold by the same positive factor. The proof below works with the integer-scaled game.

We use the source paper of Brihaye, Geeraerts, Haddad, and Monmege [BGHM], arXiv:1407.5030, CONCUR 2015. The actual definitions are on PDF pp. 3–4, Theorem 1 and Algorithm 1 concern min-cost reachability, and Theorem 3 and Algorithm 2 on PDF pp. 10–11 give the first pseudo-polynomial total-payoff algorithm. The latter uses an outer nondecreasing value iteration and an inner min-cost reachability iteration. The convergence bound is at most $|V|(2(|V|-1)W+1)$ outer iterations. Ordinary positional determinacy for mean-payoff and total-payoff games, including simultaneous optimal positional strategies from every vertex, is classical and cited by [BGHM], §2. We do not claim this determinacy anew.

Our conditional computational input is Theorem 8 in OpenAI, *Strongly polynomial linear programming*, November 24, 2026 [OAI]. We use its general dyadic evaluation-oracle maximum-norm contraction algorithm: a map of the unit cube to itself, with maximum-norm contraction factor at most $1-2^{-b}$ and a polynomial-bit evaluation oracle, has a fixed point approximable to maximum-norm error $2^{-k}$ in deterministic time polynomial in dimension, $b$, $k$, and oracle computation cost at the polynomial-bit queries. This is the relevant algorithm of the manuscript's Section 8, not merely a black-box bound on compositions of the usual Bellman operator. We also use its finite explicit-action mean-payoff algorithm (Section 9, specialized to deterministic transition rows) to compute the value signs and winning regions of ordinary mean-payoff games in polynomial bit time. Equivalently positional mean-payoff determinacy and the usual discounted contraction plus rational separation yield this special case from the same input.

Every assertion of polynomial bit time below is conditional on this explicitly named computational theorem. No proof or validation of that enabling theorem is attempted here.

## 2. Anchoring lemma: a finite iteration count is enough

Let $B>0$ be an integer and $Q\ge1$ an integer. Work on the box $I=[-B,B]^d$, ordered coordinatewise. Suppose $F:I\to I$ is monotone and nonexpansive in the maximum norm and maps grid points with denominator $Q$ to grid points with denominator $Q$. Write $a=(-B,\ldots,-B)$ and $b=(B,\ldots,B)$.

Starting at $b$, the sequence $F^j(b)$ is nonincreasing; from $a$ it is nondecreasing. Each strict step decreases (respectively increases) the sum of the integer-scaled coordinates by at least one, so both sequences stabilize by
$$
 K=2dBQ+1.
\tag{1}
$$
Their last points are the greatest and least fixed points of $F$ on the entire real box: every real fixed point is bounded by every upper iterate and bounds every lower iterate. In fact the argument requires the grid property only along the two anchored trajectories.

For $0<\alpha<1$ define
$$
 G^+(x)=(1-\alpha)F(x)+\alpha b,
 \qquad
 G^-(x)=(1-\alpha)F(x)+\alpha a.
\tag{2}
$$
Both are monotone $(1-\alpha)$-contractions in maximum norm. Their unique fixed points $z^\pm$ satisfy
$$
 v^+\le z^+\le b,\qquad a\le z^-\le v^-,
$$
where $v^+$ and $v^-$ are the greatest and least fixed points of $F$. Indeed $G^+(v^+)\ge v^+$ and successive iterates converge to its fixed point; the reverse inequality applies to $G^-$. Moreover,
$$
 \|z^\pm-v^\pm\|_\infty\le 2BK\alpha.
\tag{3}
$$
To see the upper statement, $z^+\le (G^+)^K(b)$ by monotonicity, whereas nonexpansiveness and $\|G^+-F\|_\infty\le2B\alpha$ give
$$
 \|(G^+)^K(b)-F^K(b)\|_\infty\le2BK\alpha.
$$
The lower statement is symmetric. This argument uses $K$ only in a bit-length calculation; no algorithm actually takes $K$ steps.

Choose dyadic $\alpha=2^{-s}$ with $2BK\alpha<1/(8Q)$, and ask the conditional contraction algorithm for error less than $1/(8Q)$ after affine rescaling of the box to the unit cube. Then rounding each unscaled answer to the nearest multiple of $1/Q$ gives the respective exact extremal fixed point. The integers $s$ and the necessary normalized precision exponent are $O(\log(d+1)+\log(B+1)+\log(Q+1))$. The oracle for (2) is obtained from the oracle for $F$ by affine arithmetic. Consequently:

**Anchoring principle.** A monotone maximum-norm nonexpansive rational-grid map on a binary-sized box, with polynomial-bit evaluation oracle, has both extremal fixed points computable in polynomial bit time conditional on [OAI], whenever the grid denominator has polynomial binary length.

The same conclusion applies if one anchored trajectory has a separately known finite iteration bound $K$ with polynomial binary length and its endpoint is on the stated grid. One does not need to establish grid preservation on the rest of the real box or to enumerate any piecewise-linear regions. This observation will be crucial for a nested oracle whose inner denominator depends on a particular outer query.

## 3. Min-cost reachability: exact extended-integer values

**Theorem 1.** Conditional on [OAI], all values of a finite MCR game with signed binary integer edge weights can be computed in deterministic polynomial bit time. A globally optimal positional Max strategy is computable on the finite-value region, and an appropriate Max avoidance strategy is computable on the $+\infty$ region. In particular the threshold decision problem with arbitrary binary rational threshold is in P. We make no claim here that a positional optimal Min strategy always exists; the MCR source has explicit contrary examples.

### 3.1. Infinite values and the finite subgame

First compute the usual Min reachability attractor of $T$. Its complement is exactly the $+\infty$ region, since there Max can prevent the first target visit, whereas inside the attractor Min can force the target in at most $n$ moves and hence ensures total cost at most $nW$. Inside the attractor discard Min choices leaving it; a Max vertex inside has no edge leaving it. This restriction preserves finite and negative-infinite values: a Min exit to its complement only gives Max an opportunity to avoid $T$ forever.

In the restricted game, replace target vertices by absorbing zero loops and compute the mean-payoff winning region for strict negative value. It is exactly the $-\infty$ region of MCR, as stated also in [BGHM], Appendix D, Proposition 4. Here is the direct proof. If the mean-payoff value at a vertex is negative, a positional optimal Min strategy permits no reachable directed cycle of nonnegative total weight (otherwise Max could follow a path to it and repeat it). It also permits no reachable target, with its zero loop. Since weights are integral, the cumulative sum can be forced below any prescribed negative bound in a finite uniformly bounded number of steps: successively remove simple cycles from a walk, each having length at most $n$ and weight at most $-1$, leaving a path of length below $n$. Then switch to the attractor strategy; its additional cost is at most $nW$. Conversely, if the mean-payoff value is nonnegative, a positional Max strategy permits no reachable negative cycle. Deleting simple cycles from every finite play prefix then bounds its sum below by $-(n-1)W$, including any target-reaching prefix. Therefore the MCR value cannot be $-\infty$.

Mean-payoff values are computed by the conditional algorithm with binary weights; for signs alone it suffices to query suitable strict/non-strict rational thresholds separated by $1/n$, as positional optimal plays are eventually periodic cycles of length at most $n$.

The remaining region, together with its target vertices, consists of finite-value vertices. At a finite Min vertex there is no successor of value $-\infty$, and at a finite Max vertex there is no successor of value $+\infty$. Each finite non-target vertex has at least one finite-valued successor, since otherwise every choice leads into the unfavorable infinite-value region of its owner. These assertions also follow from the one-step identity for extended-real game values, using finite branching and finite edge weights. Discard the other infinite-valued successors to obtain the finite subgame. This preserves all its values: if a player deviates from the restricted game into an unfavorable infinite region, the other player can enforce any required finite bound after accounting for the observed prefix. A target-reaching play stops, and if no deviation occurs the play remains in the restricted game. This argument can be applied to any finite threshold, proving equality of the extended-real values without an assumption that an infimum is attained. In particular the finite-region MCR game is still nondeadlocking away from the target, and every finite-region value lies in $[-nW,nW]$ by the bounds just proved before restriction. Such values are integers, either by the established [BGHM] Theorem 1 or because every possible finite payoff is integral and the value is finite and determined.

### 3.2. Greatest fixed point on a clipped cube

Let $B=nW+1$ (using the original graph's $n,W$), and let $J=[-B,B]^d$ where $d$ is the number of retained non-target vertices. Extend a vector $x$ to all target coordinates by $x_t=0$. Define
$$
 \mathcal F_v(x)=\operatorname{clip}_{[-B,B]}
 \begin{cases}
 \max_{(v,u)\in E}(w(v,u)+x_u),&v\in V_{\max},\\
 \min_{(v,u)\in E}(w(v,u)+x_u),&v\in V_{\min}.
 \end{cases}
\tag{4}
$$
The map is monotone, maximum-norm nonexpansive, integer-grid preserving, and exactly evaluable on rational input with polynomial bit complexity. The finite MCR value vector $v^*$ is a fixed point by the first-step recurrence for determined reachability games and its coordinates lie strictly inside the box. Let $x$ be the greatest fixed point; then $x\ge v^*$ so no coordinate equals $-B$. Thus at every vertex the un-clipped expression in (4) is at least $x_v$: the only clipping that could invalidate that direction would be a lower clip.

Max now chooses an edge attaining its local maximum at each Max vertex. Since at Min vertices the minimum also bounds $x_v$ below in the same direction, every edge along any resulting play satisfies $x_v\le w(v,u)+x_u$. If $T$ is reached, these inequalities telescope to $x_{\rm start}\le S_\tau$; otherwise the MCR payoff is $+\infty$. Hence Max guarantees $x$ from every simultaneous initial state, implying $x\le v^*$. Equality follows. The anchoring principle with $Q=1$ computes this greatest fixed point exactly in conditional polynomial bit time.

A maximizing edge in (4) after inserting $v^*$ gives the advertised positional Max strategy in the finite subgame. When Min exits to the discarded $+\infty$ region, extend the strategy by the avoidance policy there. If Max is initially in the negative-infinite region, every payoff trivially meets the value lower bound there. Targets are already terminal. This completes the theorem.

## 4. Total payoff: reduction to zero mean and nested contraction

**Theorem 2.** Conditional on [OAI], all inferior and superior total-payoff values of a finite game with binary integer weights can be computed exactly in deterministic polynomial bit time, with $+\infty$ and $-\infty$ represented explicitly. Globally optimal positional strategies for both players can be computed in the same bit complexity.

### 4.1. Zero-mean restriction

By positional mean-payoff determinacy, a strictly positive mean-payoff value gives inferior and superior total-payoff value $+\infty$: Max can fix a strategy for which every reachable cycle has positive total weight and hence all cumulative sums diverge to $+\infty$. Similarly strictly negative mean-payoff value gives total-payoff value $-\infty$. Conversely at mean value zero, the optimal Max mean strategy ensures no reachable negative cycle, and the optimal Min mean strategy ensures no reachable positive cycle. Removing simple cycles from any finite prefix gives respectively $S_k\ge-C$ and $S_k\le C$ for all $k$. Thus both total-payoff values are finite in $[-C,C]$ at those vertices.

Compute the zero-mean region $Z$ by the conditional mean-payoff algorithm. Mean-payoff is prefix independent, so its value at a Max vertex is the maximal mean value of its successors, and at a Min vertex the minimal one. At every zero vertex there is a zero successor. Any outward edge from a Max zero vertex goes to a strictly negative region, and any outward edge from a Min zero vertex goes to a strictly positive region. Keep only zero-to-zero edges. The restricted game has zero mean values everywhere: restrict each globally optimal positional mean strategy to $Z$, where it chooses zero successors and guarantees the respective bound zero against all restricted opponents. Total-payoff values on $Z$ coincide with those in the original game, since against either restricted strategy the opponent can leave only toward the infinite region adverse to that opponent, after which the winning player switches to its appropriate mean strategy. A finite prefix has no effect on the subsequent divergence. Thus we may solve a zero-mean game, then assign the infinite values outside. Retain $n,W$ as the original graph's bounds. If $Z$ is empty the computation is already complete.

### 4.2. The established nested iteration

We now reproduce the numerical operator in [BGHM], Algorithm 2, with its orientation exactly matching the inferior total-payoff convention above. For a vector $Y$ indexed by $Z$, write $Y_u^+=\max(0,Y_u)$ and define an inner Bellman map
$$
 F_{Y,i}(X)=
 \begin{cases}
 \displaystyle\max_{(i,j)\in E_Z}[w(i,j)+\min(X_j,Y_j^+)],&i\in V_{\max},\\
 \displaystyle\min_{(i,j)\in E_Z}[w(i,j)+\min(X_j,Y_j^+)],&i\in V_{\min}.
 \end{cases}
\tag{5}
$$
This is the compressed MCR game in which, after each edge, Min may leave and pay the exit cost $Y_j^+$ or continue. Denote its value vector by $H(Y)$. The source takes the decreasing inner iteration starting from $+\infty$ to compute $H(Y)$, and the increasing outer iteration starting from $Y^{(0)}=-\infty$ with $Y^{(r+1)}=H(Y^{(r)})$, using extra sentinel handling for infinite values. Its Theorem 3 proves convergence to inferior total payoff after at most $|Z|(2(|Z|-1)W+1)$ external iterations. More precisely its Algorithm 2 replaces sufficiently small inner values by $-\infty$ and sufficiently large outer values by $+\infty$ in the general game. In this zero-mean restricted game none of these replacements will occur, as shown below. We rely on the correctness of that source theorem, not on a new direct fixed-point characterization of total payoff.

Let $D=C+1$ and let $Y\in[-D,D]^d$, $d=|Z|$. The MCR game defining $H(Y)$ has finite values: Min can exit immediately after the first transition, bounding the cost above by $W+D$; a mean-optimal Max strategy in the restricted zero-mean game yields cumulative sums at least $-C$, and exit costs are nonnegative, so the cost is bounded below by $-C$. In fact, cycle deletion in the restricted graph gives the sharper lower bound $-(d-1)W$ when $d=|Z|$; the same restriction also gives $|V_i^*|\le(d-1)W$. The same lower bound holds on every inner finite-horizon approximation with forced exit, and nontermination has payoff $+\infty$. In particular the original source's infinite-value tests are never triggered at the inner level. The genuine MCR value map $H$ is monotone in $Y$ and maximum-norm nonexpansive. For any fixed pair of strategies, replacing $Y$ by $Y'$ changes the payoff of a terminating play by at most $\|Y-Y'\|_\infty$, and does not change a nonterminating $+\infty$ payoff. Taking extrema of the same policy sets proves the bound because all resulting values are finite. This also proves continuity without analyzing any breakpoints.

At the outer level $Y^{(0)}=(-D,\ldots,-D)$ is indistinguishable from $-\infty$ to (5), since all exit costs are zero in both cases. Therefore the first vector $Y^{(1)}$ equals the source's first iterate. By source monotonicity and correctness, all subsequent source iterates are at most the true inferior total-payoff vector $V^*$, hence at most $C$. They are at least $-C$ by the inner bound for integer exit costs. No outer sentinel is activated. On this trajectory define the everywhere bounded map
$$
 \widehat H(Y)=\operatorname{clip}_{[-D,D]}H(Y).
\tag{6}
$$
It agrees with the source iteration on the entire anchored lower trajectory, is monotone and nonexpansive on the real box, and maps the integer grid into itself because the MCR exit game with integer input $Y$ has integer finite values. Thus its least fixed point is exactly the source's limit $V^*$; by the anchoring principle it can be computed from evaluation access to (6), once that oracle is shown polynomial-bit.

### 4.3. Exact inner oracle for every dyadic outer query

Fix a rational vector $Y\in[-D,D]^d$ with common denominator $Q$. In particular for a dyadic query the denominator can be taken as the largest coordinate denominator, and its binary length is at most the total query length. Put $B=D+W+1$ and define
$$
 \widehat F_Y(X)=\operatorname{clip}_{[-B,B]}F_Y(X),
 \qquad X\in[-B,B]^d.
\tag{7}
$$
This map is monotone and maximum-norm nonexpansive (all its min and max operations are on finite real coordinates), maps the $1/Q$ grid into itself, and can be evaluated by exact rational operations on the graph in polynomial bit time.

At the constant upper endpoint $X=(B,\ldots,B)$, every minimum in (5) is $Y^+_j$ because $B>D$. Therefore the first upper iterate agrees with the source's initial $+\infty$ iterate. Every subsequent source inner iterate lies between $-C$ and $D+W$: the upper bound follows from decreasing iteration, and the lower bound follows from the finite-horizon Max strategy with no negative cycle, as established in §4.2. In (5) each finite horizon ending by a forced exit after an edge yields exactly the same nonnegative terminal cost $Y_j^+$. Thus clipping (7) never changes this trajectory. Its greatest fixed point is precisely $H(Y)$, by the source's MCR fixed-point characterization. Alternatively scale weights and exits by $Q$ and apply the argument of §3.2 to the explicit augmented MCR game; every value is on the $1/Q$ grid. The simple grid sum bound gives stationarity by
$$
 K_{\rm in}=2dBQ+1.
\tag{8}
$$
For this particular $Y$, choose the upper anchor perturbation dyadic $\alpha_{\rm in}$ with $2BK_{\rm in}\alpha_{\rm in}<1/(8Q)$. The conditional oracle algorithm, with enough precision to give unscaled error below $1/(8Q)$, yields the exact $H(Y)$ by rounding to multiples of $1/Q$; clip for (6).

Crucially the inner iteration count (8) need not be polynomial in the numerical denominator or in $W$. Only its logarithm enters the modulus and precision of the contraction subproblem. This logarithm is bounded by a polynomial in the graph encoding and this outer query's bit length. Rescaling (7) to the unit cube is exact rational affine arithmetic, preserving the contraction modulus. Thus the entire inner fixed-point algorithm is a polynomial-bit evaluation oracle for (6): for a dyadic query and requested precision, first compute the rational $H(Y)$ exactly as just described, then return (6) to the requested precision. We never evaluate another outer fixed point inside this inner call. No circular precision dependence arises.

### 4.4. Outer exact recovery and strategies

The lower trajectory of (6) starts from $(-D,\ldots,-D)$, has integer-grid values, and stabilizes by $K_{\rm out}=2dD+1$; alternatively use the stronger source bound. Select a dyadic outer parameter with $2DK_{\rm out}\alpha_{\rm out}<1/8$. The map
$$
 G_{\rm out}(Y)=(1-\alpha_{\rm out})\widehat H(Y)-\alpha_{\rm out}D\mathbf 1
\tag{9}
$$
is a $(1-\alpha_{\rm out})$-contraction with exactly the polynomial-bit oracle of §4.3 followed by rational affine arithmetic. The conditional algorithm with suitable normalized output precision yields the unscaled fixed point to error below $1/8$. The anchoring inequality (3) then identifies $V^*$ by rounding each coordinate to the nearest integer. The outer theorem's queries have polynomial bit length in the graph input and outer modulus and precision, all of which have polynomial encoding length. Therefore the complete nested algorithm has polynomial bit complexity. Combining with §4.1 supplies all exact inferior total-payoff values of the original game.

For superior total payoff negate all weights, interchange Max and Min, and negate the resulting inferior total-payoff values. This identity includes $\pm\infty$. It is exactly the sign convention needed for the window games below.

Finally the established positional determinacy of total-payoff games gives a simple polynomial self-reduction for globally optimal positional strategies. Fix one player. Try deleting each of its outgoing edges, provided another edge at the vertex remains, and keep the deletion whenever all extended-integer game values remain unchanged. Every restricted nondeadlocking graph has the same polynomial-bit value algorithm. A globally optimal positional strategy exists in the final graph. If more than one edge survives at any vertex of the player, choose its edge in that positional strategy and delete a different survivor. That optimal strategy would have been feasible at the earlier failed deletion trial, guaranteeing the original full value vector against the unchanged opponent; monotonicity under restricting only that player would then have forced equality at the trial, a contradiction. Thus precisely one choice survives at every owned vertex. Restrict this player alone during the process, and restart from the original graph for the other player. Each recovered strategy guarantees the original value vector against arbitrary opponents. This includes infinite-value states and supplies both globally optimal positional maps.

## 5. Bounded-window mean-payoff games

The older source Chatterjee, Doyen, Randour, and Raskin [CDRR], arXiv:1302.4248, *Looking at mean-payoff and total-payoff through windows*, Information and Computation 242 (2015), 25–52, studies finite two-player games with quantitative edge weights. For a fixed threshold $q$, a window starting at position $i$ closes within $L$ if there exists $1\le\ell\le L$ for which the average of the next $\ell$ edge weights is at least $q$. The direct bounded-window objective asks for some finite $L$ with every window closing within $L$; the eventual bounded-window objective allows a finite initial prefix to be discarded. For threshold $q$ rational, subtract it from all edge weights and scale by the denominator, reducing exactly to integer weights and threshold zero.

The actual source [CDRR] Theorem 3 on PDF p.17 places the one-dimensional bounded-window problem in NP intersect coNP and proves it at least as hard as ordinary mean-payoff. Importantly its Remark 1 directly explains why simply shifting weights does not reduce arbitrary bounded-window games in the reverse direction. The algorithm in Lemma 10 (PDF pp.15–16, Algorithms 4–5) computes the eventual bounded-window winning region in time
$$
 O\bigl(|V|^2(|E|+C_{\rm TP})\bigr),
\tag{10}
$$
where $C_{\rm TP}$ is the complexity of computing the winning set in a one-dimensional superior total-payoff game. Its direct bounded-window variant is explicitly given in the appendix on PDF p.28 by the complement of the UnbOpenWindow routine, using the same superior-total-payoff subroutine and polynomially many attractor operations. The large fixed-window corollary (Corollary 1, PDF p.16, and its direct extension p.28) states equality of winning sets for bounded windows and fixed windows of size at least
$$
 L_*=(|V|-1)(|V|W+1).
\tag{11}
$$
Use this bound with the integer-scaled, threshold-zero weights; in the one-vertex trivial case, treat a nonempty window directly or use $\max(1,L_*)$.

**Theorem 3.** Conditional on [OAI], the complete winning set for the one-dimensional eventual and direct bounded-window mean-payoff games is computable in deterministic polynomial bit time, with arbitrary binary integer weights and binary rational threshold. The same holds for one-dimensional direct and eventual fixed-window games when the binary-encoded window size is at least (11) for the integer-scaled, zero-threshold game.

Indeed apply Theorem 2 to the superior total-payoff subgames in (10), comparing their exact extended-integer values to zero under the appropriate strict/non-strict test. Every subgame in the source algorithm is of polynomial size and all weights retain polynomial bit length. There are polynomially many such calls, so the entire computation is polynomial-bit. The direct and large-window claims are precisely the two established source reductions. This does not address arbitrary binary fixed-window sizes below (11), multidimensional bounded-window games, or the memory lower bounds for winning strategies. The latter are not removed by a winning-region algorithm.

## References and attribution

[OAI] OpenAI, *Strongly polynomial linear programming*, November 24, 2026, Section 8, Theorem 8 (maximum-norm contraction oracle theorem), and Section 9 (explicit-action mean-payoff algorithm). Repository: https://github.com/openai/math/tree/d8a83e95f2784780115951f4e26343f0de305676/preprints/Strongly-polynomial-linear-programming-November-24-2026 . All polynomial-time conclusions here are conditional on the reported theorem.

[BGHM] T. Brihaye, G. Geeraerts, A. Haddad, B. Monmege, *To Reach or not to Reach? Efficient Algorithms for Total-Payoff Games*, CONCUR 2015, LIPIcs 42, 297–310. https://doi.org/10.4230/LIPIcs.CONCUR.2015.297 ; full proofs https://arxiv.org/abs/1407.5030 . Theorem 1 and Algorithm 1 (MCR); Theorem 3 and Algorithm 2 (nested total-payoff iteration); Appendix D, Proposition 4 (negative-infinity MCR classification). These are the direct antecedents; our algorithm accelerates their exact greatest/least fixed points without performing their pseudo-polynomial number of iterations.

[CDRR] K. Chatterjee, L. Doyen, M. Randour, J.-F. Raskin, *Looking at mean-payoff and total-payoff through windows*, Information and Computation 242 (2015), 25–52. https://doi.org/10.1016/j.ic.2015.03.010 ; full source https://arxiv.org/abs/1302.4248 . Lemma 10 and Algorithms 4–5, Theorem 3, Corollary 1 and the direct bounded-window appendix are the established reductions used in §5. No novelty claim is made for the reductions themselves.

The new argument of this note is the bit-complexity acceleration of the nested nonexpansive operators via finite-grid anchoring conditional on [OAI], and its exact quantitative-game consequences. The prior literature's positional determinacy, dynamic programming, iterations, and reductions are retained explicitly.
