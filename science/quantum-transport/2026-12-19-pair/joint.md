# Joint costs of probes, modes and links with two fixed temperatures

Use the [prescribed pair model](../2026-12-19-pair/pair.md), including either matched heat convention. Budget $N$ probes, $M\ge N$ total probe modes and $E$ internal links. The external leads have one mode each. All three counts are upper bounds. We give the asymptotic order of infimum power loss $\Delta_{N,M,E}$ with any two fixed, distinct, positive probe temperatures.

Write $b,c$ for the inverse temperatures and use the quadratic moment $\mathcal J(b,c)$ of the pair paper. Put
$$
 B=\min(N,E),\qquad K=\min(N,\sqrt E).
$$
All comparisons below are uniform as $B\to\infty$, with constants allowed to depend on the fixed pair.

**Proposed joint law.** For $\mathcal J(b,c)=0$,
$$
 \boxed{\Delta_{N,M,E}\asymp\max\{B^{-2}, (MK)^{-1/2},(ME)^{-2/5}\}.} \tag{1}
$$
For $\mathcal J(b,c)\ne0$,
$$
 \boxed{\Delta_{N,M,E}\asymp
 \begin{cases}
 \max\{(BM)^{-1/6},(E M^2)^{-1/11}\},&M\le B^5,\\
 \max\{B^{-2},[B(1+\log(M/B^5))]^{-1}\},&M\ge B^5 .
 \end{cases}}                                                     \tag{2}
$$

Thus even for a pair at a zero of the moment, using only order $N$ links increases the modes needed for order $N^{-2}$ loss from order $N^3$ to order $N^4$. For every other fixed pair, exponentially many modes are necessary and sufficient with order $N$ links, just as with unrestricted links.

## 1. Two lower bounds from contacts

Use the [temperature and link proof](../2026-12-19-thermal/thermal.md), Sections 1–3. Along a sequence with loss $\Delta\to0$, its signed external test has nonnegative limiting contributions, uniformly positive on a fixed compact hot interval in the following sense. The integrated negative part tends to zero on all contacts together. On each smaller closed interval in that hot interval, good hot contacts have product bounded below per unit transmission, and their total transmission tends locally in mean to one. This follows by the same compactness and tail argument as for equation (4) there. A probe without internal links has zero integrated test by its two balances. Consequently the contribution on such isolated probes from the selected hot interval tends to zero.

Shrink the hot interval to a closed interval of positive length where the ideal hot return derivative stays away from both $b,c$. This is possible by real analyticity and nonaffinity of the hot return. At each actual bias the unshifted optimizing profile for the fixed prices has this property as well for large indices. An individual probe can be within logit error $\eta$ of that profile only on a set of length $O(\eta)$. The total transmission outside this error is $O(\Delta/\eta^2)$ by the strict score loss, for $\eta$ small. There are at most $\min(N,2E)\le 2B$ probes with internal links. Taking $\eta=C_0\sqrt\Delta$ with sufficiently large fixed $C_0$, a fixed positive amount of hot contact weight must fit into these short sets. Therefore
$$
 \Delta\gtrsim B^{-2}.                                               \tag{3}
$$

Next, let $C_{ij}=\min(M_i,M_j)$ be the pair capacity. Its sum over internal links is at most $NM$ and also at most $\sqrt E M$ by Cauchy–Schwarz and $C_{ij}^2\le M_i M_j$. Hence the fixed-temperature estimate (6) of that proof gives $\Delta\gtrsim(MK)^{-1/2}$.

## 2. Why a sparse graph can cost more at a zero

We show $\Delta\gtrsim(EM)^{-2/5}$ for either type of pair. Suppose $EM\Delta^{5/2}\to0$. Write $z_i=A_i+B_i x$ with $B_i=b$ or $c$, $R=O(\Delta)$ for internal entropy, $p_i(z_i)$ for the affine tests of the temperature proof. Let $D=C_1 E\sqrt\Delta$ for a sufficiently large fixed $C_1$. At each slope mark the intercepts of all probes whose internal degree exceeds $D$. There are at most $2E/D$ marked probes in all. Multiply $p_i$ by
$$
 \min\{1,\operatorname{dist}(A_i,\text{marks at slope }B_i)/\sqrt\Delta\},
$$
interpreted as one when the list is empty. Call the resulting price $\tilde p_i$.

The new external sum remains bounded below by a positive constant. Its negative contributions are no larger than before. On the chosen hot interval keep the contacts within logit error $C_0\sqrt\Delta$, losing arbitrarily little total transmission for sufficiently large $C_0$. If a multiplier there is below one, the optimal profile is within $(C_0+1)\sqrt\Delta$ of a marked line. These portions have total length at most $C(C_0+1)/C_1$ by the derivative separation. Taking $C_1$ large enough proves the claim. By (3) we may also ensure $D\ge1$.

Only internal edges touching a probe of degree at most $D$ can contribute to the new test. Their summed capacity is at most $DM$, by charging each to such an endpoint. On edges of different slopes, Section 2 of the temperature proof bounds the absolute integrated test by
$$
 rR+C DM/r^2
$$
for all sufficiently large $r$, with a constant independent of the steep new cutoff. Indeed with $H=|z_i|+|z_j|$ the price difference is at most $C(1+H)$. Excess over $r$ times entropy requires $|z_i-z_j|\le C(1+H)/r$. On a slice $n\le H<n+1$ the length of this set is $O((1+n)/r)$ by $|b-c|>0$. The occupation difference is $O(e^{-\delta n}(1+n)/r)$ by the Fermi derivative there. This yields the displayed bound by summation. Since $DM\Delta^2\to0$, one may take $r\to\infty$ with $r\Delta\to0$ and $DM/r^2\to0$.

For equal slopes write $D_{ij}=z_i-z_j=A_i-A_j$. The Lipschitz coefficient of the new affine tests as functions of intercept is $O(1/\sqrt\Delta)$ by the original Lipschitz bounds. Thus when $H\le 30\log(1/\Delta)$ the price difference is at most
$$
 C\Delta^{-1/2}(1+H)|D_{ij}|.
$$
The total contribution is $O(\sqrt\Delta\log(1/\Delta))$. For larger $H$, if the logits have opposite signs or if their magnitudes differ by a factor greater than two, the difference of prices is $O(|D_{ij}|)$ by bounded coefficients. This costs $O(R)$. Otherwise $|F(z_i)-F(z_j)|\le e^{-H/3} H$. Including the factor $C(1+H)$ for the prices, the tail is bounded in sum by $C M\Delta^5$ using incident mode capacity and integration of $C(1+H)H e^{-H/6}$ in the coordinate $z_i$. This vanishes since $M=o(\Delta^{-5/2})$. Balance now contradicts the positive lower bound for the external test. This proves all lower bounds in (1).

## 3. Sparsifying the local exchanges at a zero

By Section 7 of [the pair proof](../2026-12-19-pair/pair.md), the following construction with full bipartite stations works for $k^{-2}\le\rho\le k^{-1}$. Fix a zero of $\mathcal J$ and use the same contacts, stations, entropy allocation and shared triples, with the modification below. We claim that for any $1\le d\le k$ integer, loss $O(\rho)$ can be attained with
$$
 O(k)\ \text{probes},\qquad O(kd)\ \text{links},\qquad
 O(1/(d\rho^2))\ \text{modes}.                                      \tag{4}
$$
The challenge is to realize the four-coordinate balance equations in each station with only order $d$ partners per probe.

**Grouping.** Use
$$
 k_a=\lceil k e^{-\lambda |a|/2}\rceil,\qquad
 d_a=\lceil d e^{-\lambda |a|/2}\rceil
$$
with $\lambda$ from Section 7 of the pair proof. At station $a$ form $\lceil k_a/d_a\rceil$ groups. Each has exactly $d_a$ private triples of each slope, taking the private probes in the same separated lists as before, rounded up to fit the groups. Distribute all contacts and incident shared probes among the groups with at most $O(d_a)$ of them per group. A shared probe may be in a different group at the other station. The station still uses $O(k_a)$ probes.

Inside each group join the complete bipartite graph between slopes. Add four layers of further exchanges. In each layer arrange all groups in one cyclic order and join the private triples of slope $b$ of each group to all private triples of slope $c$ of the next. Different layers may repeat an edge, even inside a single group. Their operations use separate modes. Including multiplicity, the number of edges is of order $k_a d_a$. All station edges receive equal entropy. Importantly the mean $h_a$ of $-(A_i+A_j)$ over the edges is independent of the orders in the four layers. The sum depends only on degrees counting multiplicities, fixed before ordering.

Thus the same entropy and shared-demand construction applies before ordering. In local coordinates $x-a$, writing $w=e^{-\lambda |a|}$, each demand has size $O(w/k_a)$ and each edge entropy has order
$$
 r=\rho w/(k_a d_a).
$$
All four aggregate conditions in (4) of the pair proof hold locally, irrespective of the orders. In the next steps write $\widehat A_i=A_i+B_i a$ and use the local four-coordinate maps of that proof.

**Ordering the groups.** At each group take its total demand in the four coordinates. Subtract the required vector $(0,0,r_{ij},-(\widehat A_i+\widehat A_j)r_{ij})$ for every within-group edge of the initial graph. For each added layer edge subtract at its two endpoints the respective vectors
$$
 (0,0,r_{ij}/2,-\widehat A_i r_{ij}),\qquad
 (0,0,r_{ij}/2,-\widehat A_j r_{ij}).
$$
The result at each group is a four-vector with size $O(w d_a/k_a)$ independent of the cyclic orders. Their sum is zero.

For each coordinate separately order the groups so the scalar partial sums have magnitude at most the largest absolute summand. This can be done greedily by choosing the next term with sign opposite to the current sum, with arbitrary choice at zero. In the corresponding layer, at every step of the cycle add the partial sum in this coordinate to the outgoing side of its block and subtract it at the incoming side of that same block. The partial sum on the last step is zero. These are changes to the prescribed four-vectors for the two sides of a complete bipartite block. Their sum on a block is unchanged. At a group the two changes sum to the desired coordinate of its residual. The four layers together therefore use exactly the required residual at every group.

**Realization.** For each layer block, each side's prescribed four-vector including the original endpoint contributions has size $O(w d_a/k_a)$. Split it equally over the $d_a$ private triples there and use their bounded right inverses. This gives demands of order at most $w/k_a$ per probe. The block thus satisfies the four aggregate conditions, including the prescribed edge entropies. Apply the complete bipartite solve of Section 6 of the pair proof with $d_a$ private triples per side and demand scale $w d_a/k_a$. This gives local currents $O(w/(k_a d_a))$ per edge, including the initial entropy currents. Subtract the resulting layer demands at the probes. The remaining demands in each group still have size $O(w/k_a)$ per probe, and now satisfy the four conditions for its original within-group graph. Use the same solve there, including its treatment of the $O(d_a)$ nonprivate probes. The identical edge bounds hold.

The ratio to each crossing-relative moment is $O(1/\rho)$. Spacing of order at least $1/k$ in a bounded number of partner lists still holds within every layer. Two windows of width a small constant times $\rho$ realize the currents by positive coefficients of size at most
$$
 C w/(k_a d_a\rho^2)\le C/(kd\rho^2).
$$
Reserve separate modes for each station and layer at a probe. Since $kd\rho^2\le1$ and $\sum k_a=O(k)$, this proves (4).

**Budgets.** Let $\rho$ be the right side of (1), dropping the comparison symbol. Then $\rho\le1/K$ since $K\le B,M$ and $K^2\le E$, and $\rho^{-1/2}\le B$. If $K\ge\rho^{-1/2}$ take $k=d$ of order $K$. If $K<\rho^{-1/2}$, necessarily $K=\sqrt E$. Take
$$
 k=\lceil\rho^{-1/2}\rceil,\qquad d=\lfloor E\sqrt\rho\rfloor .
$$
Then $1\le d\le k$ since $E\ge B$ and $E<\rho^{-1}$. In the first case use $k=\lceil K\rceil$ capped by $\lfloor 1/\rho\rfloor$ if needed. In either case $k^{-2}\le\rho\le k^{-1}$ for large counts, $k=O(N)$, $kd=O(E)$ and $1/(d\rho^2)=O(M)$ by the respective terms in (1). Fixed budget factors are handled in Section 6.

## 4. An additional lower bound away from a zero

Suppose $\mathcal J(b,c)\ne0$. Apply Sections 1–2 of [the multiple-mode proof](../2026-12-19-pair/modes.md), counting only probes with internal links in all internal sums. There are at most $2B$ such probes. Isolated probes can still be included in the external test because they have zero integrated pairing. The same proof with $N$ replaced by $B$ up to a factor two, using (3), gives all terms of (2) except $(E M^2)^{-1/11}$. More explicitly the moving cuts can exclude neighborhoods of radius $AL/(16B)$ of the absolute centers of these probes. The high-logit tail estimate holds since $\log M=o(L)$ for either choice of $L$ in that proof with $N$ replaced by $B$.

For $M\le B^5$ now set $L=(E M^2)^{1/11}$ and suppose $L\Delta\to0$. With the same cut estimate and notation, take $t\in[L,2L]$. Define
$$
 E_t=\sum_{ij} e^{-\sigma(d_i+d_j)}
$$
over used internal links. Its integral is $O(E)$ just as for the entropy sum $R_t$. By Cauchy–Schwarz
$$
 \sum_{ij} C_{ij}e^{-\sigma(d_i+d_j)}\le \sqrt{E_t}\,M_t
$$
since $C_{ij}^2\le M_iM_j$. Choose one cut with $E_t\lesssim E/L$, $M_t\lesssim M/L$ and $R_t\lesssim R/L$ by averaging. The cube of the residual cut error is
$$
 O(\sqrt{E/L}\,(M/L)(R/L)^2)=o(\sqrt E M/L^{11/2})=o(1).
$$
Here $R=O(\Delta)$ and the high-logit tail estimate again holds since $M\le B^5$ and $L\ge B^{3/11}$. This contradicts the limit of the external test just as in the multiple-mode proof.

## 5. Fitting the stations to the link budget

For $M\le B^5$ put
$$
 P=\left\lceil\min\{(BM)^{1/6},(E M^2)^{1/11}\}\right\rceil,\qquad
 k=\left\lceil\min\{B/P,\sqrt{E/P}\}\right\rceil .
$$
Then $P\le B$, $1\le k\lesssim P^2$ and $P^5/k=O(M)$. Indeed the last assertion follows from $P^6/B=O(M)$ and $P^{11/2}/\sqrt E=O(M)$. For the bound on $k$, if $(BM)^{1/6}$ is smaller, use $B\le M$ to obtain $B\le P^3$. Otherwise $E\le B^{11/6}M^{-1/6}\le M^{5/3}$ implies $E\le P^5$. Use the variable station construction of Sections 3–4 of the multiple-mode proof with spacing one. The count of links is
$$
 O\left(\sum_a k_a^2\right)=O(Pk^2+n^2)=O(E)
$$
where $n=\max(k,\lceil\sqrt P\rceil)$. Indeed the stationary counts there have $k_a\ge k$ and $\sum_a(k_a-k)=O(P+n)$, with the rounding contribution at most one per station. The unrounded excesses sum to $O(n)$ by the geometric weights. The mode count is $O(P^5/k)$ and the probe count is $O(Pk+n)=O(B)$. This achieves the first rate in (2).

For $M\ge B^5$ let $P=B$, spacing $1\le d\le P$, $S=Pd$ and $n=\lceil\sqrt S\rceil$. Use the same external contacts and stations as in the multiple-mode proof, with the following sparse replacement for the complete graphs.

At each station take just one private triple of each slope and one triple of slope $b$ shared with the next station. Join the two private triples completely. Link each contact and each incident shared probe to the opposite private triple. There are $O(P+n)=O(B)$ probes and edges. To allocate station entropy, give weight one to every edge except those meeting a contact, to which give weight $1/n$. Normalize within a station, changing weights by at most fixed factors since it has $O(n)$ contacts. Its weighted mean $h_a$ still satisfies $h_a=(b+c)ad+O(d)$ by the center bounds. Thus the global entropy assignment with $\eta_a\asymp1/(P S)$ and the four shared demands work exactly as before. Including normalization the prescribed entropy on an edge of weight $w$ is of order $w/(PS)$.

With one shared triple, its local demands are $O((1+d)^3)$ as in Section 4 of the multiple-mode proof. The local contact demands are $O((1+d)/n)$. Starting with the entropy currents and correcting the nonprivate demands using their two independent private directions gives local edge currents $O((1+d)^5 w)$. The residual on the private triples is $O((1+d)^5)$ since the edge weights sum to $O(1)$ in each station. The four global conditions per station ensure that these residuals have zero sum and both zero pairings. The bounded private solve therefore retains the same edge estimates. The ratio to crossing-relative moment is at most $C(1+d)^5PS$. Using the same windows as the multiple-mode proof gives coefficients at most $C e^{C'd}P^4 w$. Assign separate parallel modes per edge. Since $w\le1$ this uses $O(e^{C'd}P^5)$ modes in all, including external contacts.

Take $d=\min\{P,1+\delta\log(M/B^5)\}$ with sufficiently small constant $\delta>0$. The mode count is $O(M)$ and the loss $O(1/S)$ has exactly the second order in (2).

## 6. Exact count budgets

To absorb constant factors in the constructions, divide all three input budgets by a sufficiently large common constant and round down. The conditions $M\ge N$, $B\to\infty$ persist and each of (1)–(2) changes by at most a fixed factor. For (2) note that the two formulas agree at $M=B^5$ because $E\ge B$, and a fixed-factor rescaling changes $M/B^5$ by only a bounded factor. The constructions then meet all three budgets. This completes the proof.
