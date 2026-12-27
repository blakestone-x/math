# Joining two arms through an arbitrary bridgeless component

Research draft for review · 27 December 2026

The entropy argument in [the hinge iteration](../hinge-transfer/iteration.md) uses the same vertex for the two arms. Here they attach at **different** vertices of a connected bridgeless graph $B$. We insert an entire drawing of $B$ between successive edges of a stationary process. We handle a probability mixture of segment families, preserving the energy of their **averaged** length counts. This note takes the [mixed terminal lemma](mixed-terminals.md) as an explicit hypothesis.

## 1. Definitions and estimates

Let $B$ have $w$ vertices and distinct terminals $u,v$. Add a single leaf at each terminal. For a planar set $P$ of size $N$ let $J$ count full labeled length lists of injective drawings of this enlarged graph. Put

$$
 L=\log(2N),\qquad H_B=J/N^{w-1}.
$$

Use a fixed subset $P_0$ supplied by the mixed terminal lemma. We specify the required loss below. For every $S\subseteq P_0$ of size $s\ge N/L^8$, require a retained set of $B$ drawings with terminals in $S$ and remaining vertices in $P$, missing at most $\epsilon s^2N^{w-2}$ assignments. Given its record and either terminal position the number of retained drawings is at most $C(N/s)^{1-a}$, for some fixed $0<a\le1$. Constants may depend on $B,a,\epsilon$. The sets of retained drawings may depend on $S$.

For a directed segment set $U$ in $P_0$ with no loops, give each segment its length and an auxiliary label with at most $b$ possibilities per length. The comparison matrix $A_U$, indexed by ordered point pairs, has a one at $((x,x'),(y,y'))$ exactly when $(x,y),(x',y')$ belong to $U$ and have equal length and label. Write $D_U=A_U{\bf1}$. The transpose corresponds to reversing every segment and carrying its label along. Let $m_r(U)$ count the segments of length $r$ ignoring the auxiliary label.

**Mixture inequality.** Let $\nu$ be a probability law on finitely many such families $U_i$. Suppose $\|A_{U_i}\|_{2\to2}\le F$ and each obeys the label bound $b$. Set $M=\sum_i\nu_i|U_i|$ and $\bar m_r=\sum_i\nu_i m_r(U_i)$. For $M\ge N^2/L^3$ we have

$$
            \sum_r\bar m_r^2\gg \frac{M^4}{H_B N^2 b F}.             \tag{1}
$$

**Two-arm counting inequality.** For a single directed set $U$ with $m=|U|\ge N^2/L^3$ we also have

$$
                H_B\gg\frac{m^4}{N^2 b^2\|D_U\|_2^2}.               \tag{2}
$$

In (2) the same initial-point count works for both arms. No reversal assumption on $U$ is needed.

## 2. Uniformizing the two endpoint distributions

Fix $0<\delta<a/20$. For any family $U$ of size $m\ge N^2/(2L^3)$ choose nonempty $X,Y\subseteq P_0$ maximizing

$$
          \frac{|U\cap(X\times Y)|}{(|X||Y|)^\delta}.
$$

Let $m_0$ denote the numerator, $\lambda=m_0/m$ and $z=|X||Y|/N^2$. Comparison with $P_0\times P_0$ and the trivial product upper bound give

$$
                 \lambda\ge z^\delta,\qquad
                 z\ge (m/N^2)^{1/(1-\delta)} .
$$

Thus both sides have size at least $N/L^8$ for sufficiently large $N$. Any $X'\subseteq X$ carries at most $(|X'|/|X|)^\delta m_0$ edges, and similarly on $Y$. Delete vertices on each side of degree greater than $C_0$ times the mean there. Each such set has relative size at most $1/C_0$. Choose $C_0$ large enough that the two losses sum to less than $m_0/4$. Treat $X,Y$ as two copies even if they intersect.

For each $S=X,Y$ call an ordered pair admissible if at least $N^{w-2}/2$ retained drawings with that terminal pair are available. At most $2\epsilon s^2$ pairs are inadmissible, where $s=|S|$. Remove vertices whose row or column has more than $\sqrt\epsilon s$ inadmissible entries. This loses at most $4\sqrt\epsilon s$ vertices per side. Take $\epsilon$ so small that $8 C_0\sqrt\epsilon<1/4$ and $2C_0\sqrt\epsilon<1/8$. Let $U'$ be the surviving edges of size $m'\ge m_0/2$. For a uniform edge its endpoint law $\pi_S$ on either side has atoms at most $2C_0/s$. For every point of positive mass, the inadmissible entries in its row and its column have $\pi_S$-mass at most $1/8$.

There exists a coupling $W_S$ of $\pi_S$ with itself supported on admissible pairs, with

$$
                  W_S(p,q)\le 2\pi_S(p)\pi_S(q).
$$

For a max-flow proof put these upper capacities on admissible edges, adding supplies and demands $\pi_S$. For row and column sets of masses $x,y$ the capacity between them must be at least $x+y-1$. This is automatic for $x+y\le1$. Otherwise take $x\le y$ by transposing if needed. The capacity is at least $2x(y-1/8)$. If $y\ge5/8$, then $2x(y-1/8)\ge x\ge x+y-1$. For $1/2\le y<5/8$, we have $x+y-1\le x-3/8\le 3x/4$, as required. This verifies all cuts.

For the retained $B$ drawings on $S$ define $K_S$ on ordered point pairs to count pairs of drawings with the same record and given ordered pairs of images at $u,v$. Each row sum is at most $sN^{w-2} C(N/s)^{1-a}$ by choosing the first drawing with entry fixed and then its competitor. The same bound holds for columns. Consequently

$$
             \|K_S\|_{2\to2}\le C N^{w-1}(s/N)^a .                 \tag{3}
$$

All constants in this section are fixed before the choice of $U$ or the mixture.

## 3. A process with alternating orientations

Draw the first edge uniformly in $U'$. Traverse it forward or backward with equal initial probability and then alternate the orientation deterministically. If the current edge ends on side $S$ at $p$, sample the start $q$ of the next edge by $W_S(p,q)/\pi_S(p)$. Draw a retained $B$ uniformly with terminals $p,q$ in that order. Independently given $q$, draw the next oriented edge uniformly among choices out of $q$ in its prescribed orientation. Repeat. This chain is stationary on oriented states with their phase, because the coupling preserves the endpoint distribution and each phase sends its uniform edge law to the other phase's uniform law. Denote successive edge lengths by $Y_j$, edge colors including length by $C_j$ and inserted records by $R_j$.

Every transition gives an injective local drawing of the enlarged graph except with probability $O_B(L^8/N)$, uniformly in the family. Indeed consecutive edges are jointly dominated by twice the product of their uniform laws within a phase, because $W_S$ is dominated by twice the product law on endpoints. Each cross equality has probability $O(C_0L^8/N)$. For given terminals, each internal position in $B$ has atoms bounded by $2/N$, so also avoids the two outer endpoints except with probability $O_B(1/N)$. There is no requirement of global injectivity on a long chain.

Write $\mathsf H$ for natural-log entropy. The full random drawing data of a chain with $k$ edges have entropy, conditional on the initial phase, at least

$$
         k\log m'+(k-1)(w-2)\log N-O_B(k).
$$

Indeed the probability of any specific chain is bounded by $(m')^{-1}(4/(m'N^{w-2}))^{k-1}$ by the two conditional bounds just proved. Count pairs of chains with the same initial phase and matching full words of colors and inserted records. Dropping transition restrictions can only increase this count. For a fixed phase it is at most

$$
 N^2 F^k \prod_{j=1}^{k-1}\left(C N^{w-1}(|S_j|/N)^a\right).         \tag{4}
$$

Here $S_j$ alternates between $X,Y$. Sum over intermediate paired endpoints to obtain a matrix product between all-ones vectors. Each edge uses $A_{U'}$ or its transpose, bounded in norm by $F$ by entrywise domination, and each inserted component uses (3).

For a finite random object $Z$ with deterministic word $W$, if $c$ pairs of possible objects have equal words, then $2\mathsf H(Z)-\mathsf H(W)\le\log c$. Indeed for word masses $p$ and fiber sizes $r$ the left side is at most the mean of $\log(r^2/p)$, so Jensen applies. Apply this conditionally for each initial phase to (4). Removing the colors loses at most $k\log b$. Removing conditioning on the initial phase cannot decrease the entropy. Thus the liminf of the entropy per edge of $(Y_1,R_1,Y_2,\ldots,R_{k-1},Y_k)$ is at least

$$
        2\log m'+(w-3)\log N-\log(bF)-\tfrac a2\log z-O_B(1).
                                                                    \tag{5}
$$

By the chain rule and stationarity this is also a lower bound on $\mathsf H(R_1,Y_2\mid Y_1)$. No independent comparison across different choices of $U_i$ is needed.

## 4. The mixture

Keep families with $m_i=|U_i|\ge M/2$, preserving total weighted edge mass at least $M/2$. Apply §2 separately. There is a dyadic bin $2^{-j-1}<\lambda_i\le 2^{-j}$, $j\ge0$, with original weighted mass at least $cM/(j+1)^2$, by convergence of the reciprocal square sum. Use only that bin, writing $M'=\sum_{\rm bin}\nu_i m_i'$. We have

$$
 M'\gg M\,2^{-j}/(j+1)^2,\qquad z_i\le 2^{-j/\delta}.
$$

Draw $i$ with law $\nu_i m_i'/M'$ on the bin and use its process. Then
$\mathsf H(Y_1)\ge \log((M')^2/\sum_r\bar m_r^2)$ by the collision entropy bound and domination of the retained counts by the original ones. Condition on $i$ for a lower bound on $\mathsf H(R_1,Y_2\mid Y_1)$. In (5) the weighted average of $\log m_i'$ is at least $\log M'$ by convexity of $x\log x$ with zero outside the bin. On the other hand
$\mathsf H(Y_1,R_1,Y_2)\le\log J+O_B(1)$ by the injectivity estimate, since there are at most $N^{w+2}$ words even counting failures. Thus

$$
 J\gg \frac{(M')^4 N^{w-3}}{b F\sum_r\bar m_r^2}\,
              2^{ja/(2\delta)} .
$$

Since $2^{j(a/(2\delta)-4)}/(j+1)^8$ is bounded below by a positive constant, this gives (1). The saving in (3) has absorbed the entire cost of selecting a bin.

## 5. Two outward arms

For (2) both initial points live on side $X$. Use §2 with the following change. Maximize using denominator $(|X|/N)^\delta$ and $Y=P_0$. Only the initial side is pruned and used for the component, with exactly the same proof. The other endpoint law has atoms at most $N/m'\ll L^8/N$ since $|X|/N\ge(m/N^2)^{1/(1-\delta)}$ and $m'\ge m(|X|/N)^\delta/2$.

Choose independent edges of $U'$ pointing out of $X$. Their initial pair is admissible with probability at least $7/8$. All cross coincidences cost $o(1)$ by the two marginal caps. Hence at least $c(m')^2 N^{w-2}$ injective drawings are available after filling in the component and avoiding the two other endpoints.

Their colored collision count is bounded by $D_U^t K_X D_U\le C N^{w-1}(|X|/N)^a\|D_U\|_2^2$. Now $(|X|/N)^a\le\lambda^{a/\delta}$. Cauchy–Schwarz and at most $b^2$ labels per pair of lengths give

$$
 H_B\gg \frac{m^4\lambda^{4-a/\delta}}{N^2 b^2\|D_U\|_2^2}.
$$

The power of $\lambda$ is negative and $\lambda\le1$. This proves (2).
