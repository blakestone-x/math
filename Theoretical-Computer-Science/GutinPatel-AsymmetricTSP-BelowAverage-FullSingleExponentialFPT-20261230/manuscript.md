---
title: "Asymmetric traveling salesman below average in single-exponential parameterized time"
author: Blake Stone
date: December 30, 2026
geometry: margin=0.85in
fontsize: 11pt
---

## Abstract

The asymmetric traveling salesman problem parameterized below its average tour weight was posed by Gutin and Patel in 2016, Problem 7.1, and reiterated in the Gutin–Mnich survey. We give a deterministic $2^{O(k)}\operatorname{poly}(L)$ algorithm, where $L$ is the bit length of the instance and $k$ is the requested improvement below the average. We allow arbitrary integer weights on the complete directed graph, and the algorithm returns an actual tour whenever one exists. The main ingredients are a directed vertex-swap inequality, integral row and column normalization, a negative-arc matching argument, and a color-coded path-forest optimization whose solutions admit a dense zero-weight Hamiltonian completion.

## 1. Statement and context

A directed tour is a spanning directed cycle. On a complete loopless directed graph with $n\ge2$ vertices and integer arc weights $w_{ij}$, write

$$h(w)=\frac{1}{n-1}\sum_{i\ne j}w_{ij}.$$

This is the average weight of a uniformly random tour, because each arc occurs with probability $1/(n-1)$.

**Theorem 1.** Given $w$ in binary and an integer $k\ge0$, one can decide whether there is a directed tour of weight at most $h(w)-k$ in deterministic time $2^{O(k)}\operatorname{poly}(L)$, and construct a witness in every affirmative case.

Gutin and Patel [1] established the corresponding undirected theorem and asked for the asymmetric case in their Problem 7.1. Gutin and Mnich [2] list it as Open Problem 8. The undirected normalization, use of a negative matching, and dense zero-graph completion in [1] motivate our approach. Here the directed normalization and optimization, in particular the asymmetric role assignment and color-coded forest, are proved separately. For $k=0$, conditional expectations immediately give a tour at most average. For $n\le 30000k+8$ and $k\ge1$, the usual Held–Karp subset DP solves the problem in $O(n^2 2^n)$ arithmetic operations: keep the initial vertex fixed, store the minimum path weight for each visited subset and end vertex, extend by an unused vertex and finally close the cycle. Witness recovery uses backpointers. We therefore assume $k\ge1$ and $n>30000k+8$ below.

## 2. Directed swap normalization

For distinct $a,b$, define $D_R(a,b)$ as the mean of
$$|w_{ar}-w_{br}-w_{as}+w_{bs}|$$
over ordered distinct $r,s$ outside $\{a,b\}$. Define $D_C(a,b)$ similarly as the mean of
$$|w_{ra}-w_{rb}-w_{sa}+w_{sb}|.$$
These means have common denominator $(n-2)(n-3)$.

Let $H$ be a uniform tour and $H^{ab}$ the tour obtained by transposing labels $a,b$. Let $\Delta_{ab}=w(H)-w(H^{ab})$. The transposition is a bijection and involution, so $\mathbb E\Delta_{ab}^+=\mathbb E|\Delta_{ab}|/2$. For $n\ge9$, the event that the two labels are separated by at least three steps in each direction has probability $(n-5)/(n-1)\ge1/2$. On that event their respective predecessors $p,q$ and successors $r,s$ are four distinct vertices outside the pair and their ordered tuple is uniform, by symmetry of the remaining labels. The swap difference equals
$$X+Y=(w_{pa}-w_{pb}-w_{qa}+w_{qb})+(w_{ar}-w_{br}-w_{as}+w_{bs}).$$
Interchanging $p,q$ flips the sign of $X$ and leaves $Y$ fixed, preserving the conditional distribution; similarly for $r,s$. The inequality $(|X+Y|+|X-Y|)/2\ge\max(|X|,|Y|)$ therefore proves
$$\mathbb E|\Delta_{ab}|\ge (D_R(a,b)+D_C(a,b))/4.\tag{1}$$

Choose a maximum-weight vertex matching $J$ in the undirected complete graph with weights $D_R+D_C$, and put $W=\sum_{ab\in J}(D_R+D_C)$. For each tour, form a conflict graph on the pairs of $J$, connecting two if any original tour arc joins their vertices. Its degree is at most four. Greedily taking a largest positive gain $\Delta^+_{ab}$ and deleting that pair and its neighbors gives an independent set of total gain at least $\sum_{ab\in J}\Delta^+_{ab}/5$: each removed group contains at most five pairs of weight no greater than that of the chosen pair. The corresponding simultaneous label transpositions achieve precisely their summed gain because each original arc is affected by at most one chosen pair. By (1),
$$\mathbb E\left[w(H)-\tfrac15\sum_{ab\in J}\Delta^+_{ab}\right]\le h(w)-W/40.\tag{2}$$
Thus $W\ge40k$ implies a desired tour.

The preceding branch is deterministic. A prescribed arc set $F$ whose indegrees and outdegrees are at most one and which has no cycle is a forest of directed paths, including singleton vertices. Contracting it into $B=n-|F|$ blocks gives exactly $(B-1)!$ tour completions; a complete tour has one completion and any invalid arc set zero. In particular, if $B=1$ the spanning path has the unique closing arc. For each fixed pair, enumerate the $O(n^4)$ possible ordered tuples of predecessors and successors of its two vertices. Retain exactly those with no loops and consistent incident arcs. Every actual tour has a unique such descriptor (at most four distinct arcs); its gain is the difference between the weights of those arcs and their transposed images, counting each distinct arc once. Conditional on $F$, the probability of a descriptor is the completion count of its union with $F$ divided by that of $F$. Individual arc probabilities give the corresponding conditional expected tour weight. Therefore the conditional expectation of the expression in (2) is exactly computable using polynomially many arithmetic operations on polynomial-bit rational numbers. Choose a missing outgoing arc by trying each legal successor and choosing one with no larger conditional expectation; these alternatives partition the completing tours. Repeat until the tour is fixed and perform the greedy nonconflicting swaps. This yields the desired witness when $W\ge40k$.

Suppose then that $W<40k$. A uniformly random perfect pairing (near-perfect pairing if $n$ is odd) contains each pair with probability $1/(n-1)$ (respectively $1/n$). Every such matching has score at most $W$, so $$\sum_{a<b}(D_R(a,b)+D_C(a,b))<40kn.$$
There is a vertex $a$ with
$$R_0+C_0:=\sum_{i\ne a}D_R(i,a)+\sum_{i\ne a}D_C(i,a)<80k.$$
Choose such a vertex by minimizing this sum. Set $c_j=w_{aj}$ for $j\ne a$, $r_a=0$, and for each $i\ne a$ choose an integer median $r_i$ of $w_{ij}-c_j$ for $j\notin\{a,i\}$. Since a median minimizes the sum of absolute deviations, averaging over pivot choices from the list gives
$$S:=\sum_{i\ne a}\sum_{j\notin\{a,i\}}|w_{ij}-r_i-c_j|\le(n-2)R_0.$$
Indeed, the sum of all ordered pairwise deviations in each list, divided by its length $n-2$, equals $(n-3)D_R(i,a)$. For the missing column let $v_i=w_{ia}-r_i$ for $i\ne a$ and $R_{ij}=w_{ij}-r_i-c_j$ for $j\ne a,i$. For distinct $i,i'\ne a$ and $j\notin\{a,i,i'\}$,
$$|v_i-v_{i'}|\le |w_{ia}-w_{ij}-w_{i'a}+w_{i'j}|+|R_{ij}|+|R_{i'j}|.$$
Sum over ordered pairs and eligible $j$, divide by $n-3$, and use the definition of $C_0$ to obtain
$$\sum_{i\ne i',\ i,i'\ne a}|v_i-v_{i'}|\le(n-2)C_0+2S.$$
Each residual is counted $n-3$ times in each residual term before division. With $c_a$ an integer median of the $v_i$, the remaining absolute residual sum is at most $( (n-2)C_0+2S)/(n-1)\le C_0+2R_0<160k$. Consequently the integral normalized weights $w'_{ij}=w_{ij}-r_i-c_j$ satisfy
$$L_1:=\sum_{i\ne j}|w'_{ij}|\le S+160k\le200kn.\tag{3}$$
Subtracting row and column potentials shifts every tour and its average by the same constant. The target relative to the average is unchanged.

## 3. Negative matching and the special set

Let $h'=h(w')\ge-400k$ by (3). Make an undirected graph of pairs with at least one negative directed arc and choose a maximal matching $Q$ of size $q$. For each pair choose one negative orientation. Their weights are at most $-1$, by integrality, and they form disjoint directed paths. Condition a uniform tour to contain these arcs. Contracting the paths gives $n-q$ blocks; for any prescribed ordered pair of distinct blocks, the connecting arc has probability $1/(n-q-1)$. Hence
$$\mathbb E[w'(H)\mid Q]\le -q+\frac{L_1}{n-q-1}\le -q+600k,$$
since $q\le\lfloor n/2\rfloor$ and $n\ge9$. If $q\ge1001k$ this is at most $h'-k$. The same ordinary conditional expectation procedure on tour weight, starting with the selected arcs, yields a witness.

Otherwise form $S$ from the endpoints of $Q$ and all vertices incident to more than $n/8$ nonzero incoming or more than $n/8$ nonzero outgoing arcs. At most $2L_1$ incidences are nonzero by integrality. Thus $t=|S|<5202k$. In $X=V\setminus S$ every arc is nonnegative because the endpoints of a maximal negative matching cover all negative pairs. Each vertex of $X$ has at most $n/8$ missing zero-weight neighbors in each direction. In particular $|X|>2t$.

If $S$ is empty, the dense completion lemma below gives a tour of zeros, optimal. Otherwise, remove all $X$-to-$X$ arcs from any tour. At least one is removed, since $|X|>t$. What remains, ignoring isolated $X$ vertices, is an acyclic path forest with every $S$ vertex of indegree and outdegree one; every used $X$ vertex has indegree and outdegree at most one, at least one incident arc, and every arc touches $S$. Each path begins and ends in $X$ and contains at least one $S$ vertex. There are at most $2t$ arcs and at most $2t$ used $X$ vertices. Removing nonnegative arcs does not increase cost.

## 4. Dense completion

**Lemma 2.** Let a loopless digraph have $B\ge2$ vertices. Suppose each vertex has at most $r$ missing incoming and $r$ missing outgoing arcs to other vertices, where $r$ is a nonnegative integer, $B>3r$, and $B-r\ge2$. Then a Hamiltonian cycle can be constructed in polynomial time.

**Proof.** Greedily extend a simple directed path until its last vertex has no unvisited outneighbor. It has at least $B-1-r$ outneighbors, all on the preceding path. The suffix starting at its earliest outneighbor closes to a directed cycle of length at least $B-r$. For an outsider $x$, at most $r$ cycle vertices lack an arc to $x$, and at most $r$ lack an arc from $x$. At most $2r$ cycle gaps are therefore unsuitable for inserting $x$. Since the current cycle has more than $2r$ gaps, insert $x$ into a suitable one. Repeat. All searches are polynomial. $\square$

Apply this to any path forest of the type in Section 3: add unused $X$ vertices as singleton paths, contract each path to a block, and put a directed arc between distinct blocks when the original arc from the first block's tail to the second's head has zero cost. All heads and tails are distinct within their respective sets and belong to $X$. Consequently the missing in/out counts are at most $r=\lfloor n/8\rfloor$, and the number of blocks is $B\ge n-2t>3r$ with $B-r\ge2$. The lifted cycle completes the forest by zero arcs. It follows that the minimum weight of such a forest equals the optimal tour weight: deleting $X$-arcs from an optimal tour proves one inequality, and completing a minimum forest proves the other.

## 5. Single-exponential forest optimization

Use a deterministic perfect-hash family on $X$ with $s=2t$ colors, injective on every specified subset of at most $s$ vertices for at least one member of the family. Such a family has size $2^{O(s)}\log |X|$ and can be listed in $2^{O(s)}\operatorname{poly}(|X|)$ time by the splitter construction of Naor, Schulman and Srinivasan [3, Theorem 3(iii)], taking the target range $s$. The bound $e^s s^{O(\log s)}\log |X|$ is single exponential; the smaller-subset guarantee follows by extension to size $s$ because $|X|>s$. See also the original color-coding method [4].

Fix one coloring. Optimize forests whose used $X$ vertices have distinct colors. Order the path components arbitrarily and list their $S$ vertices in their within-path order. Between adjacent listed $S$ vertices $i,j$, there are exactly three possible transitions: a direct arc $i\to j$, a shared internal $X$ vertex between $i$ and $j$, or a split between two components, with an outgoing $X$ terminal vertex after $i$ and an incoming $X$ initial vertex before $j$. The list must start with an incoming $X$ vertex and finish with an outgoing $X$ vertex. All role vertices are distinct. Conversely such a representation is a valid path forest, since within-component arcs follow the ordering and splits impose no connecting arc.

For a color $a$ define
$$\begin{aligned}
I(a,j)&=\min_{x:\,c(x)=a}w'_{xj},\\
O(i,a)&=\min_{x:\,c(x)=a}w'_{ix},\\
V(i,j,a)&=\min_{x:\,c(x)=a}(w'_{ix}+w'_{xj}).
\end{aligned}$$
An empty color class has minimum $+\infty$. Store attaining vertices. Distinct colors imply distinct vertices, so each role cost can be minimized independently; the two arcs in a shared role use the same actual vertex.

Let $D(A,i,B)$ be the minimum cost of an ordered representation on nonempty $A\subseteq S$, ending at $i\in A$, with used color set $B\subseteq[s]$. It includes the initial incoming role and all previous transition roles, but not the final outgoing role of $i$. Every other listed $S$ vertex has both incident arcs. Impossible states have value $+\infty$. Initialize
$$D(\{i\},i,\{a\})=I(a,i).$$
For $j\notin A$, take minima over the following three transitions:
$$\begin{array}{ll}
D(A\cup\{j\},j,B) &\gets D(A,i,B)+w'_{ij},\\
D(A\cup\{j\},j,B\cup\{a\}) &\gets D(A,i,B)+V(i,j,a)\quad(a\notin B),\\
D(A\cup\{j\},j,B\cup\{a,b\}) &\gets D(A,i,B)+O(i,a)+I(b,j)\\
&\qquad(a,b\notin B,\ a\ne b).
\end{array}$$
Finally minimize $D(S,i,B)+O(i,a)$ over $i,B$ and fresh $a\notin B$. Backpointers and stored attaining vertices reconstruct a valid forest.

Indeed each transition either extends the final path by a new named vertex (possibly with a fresh shared role), or ends it at one fresh role and begins a new path at another. No cycle or vertex collision can arise. Conversely any ordered forest representation with its last outgoing role removed has one of the three specified last transitions, giving the recurrence by induction. The initialization and final step also cover $t=1$. There are at most $2t$ roles in any representation. Therefore an optimum forest is colorful for some coloring in the family, and the minimum over all colorings is exactly the global minimum. Every finite state sums at most $2t$ input weights. The number of states is at most $t2^{3t}$, with polynomially many transitions per state; the role weights are computable by scanning color classes. Including the deterministic hash family the cost is $2^{O(t)}\operatorname{poly}(L)$. Since $t=O(k)$, the theorem follows on completing the forest by Lemma 2 and comparing its weight with $h'-k$.

## 6. Runtime and reproducibility

All means, medians, pairings, completion counts and comparisons have polynomial bit complexity. In particular the factorials used in conditional expectation have $O(n\log n)$ bits. The negative matching, marking of the special set, and dense completion are polynomial. The fixed-parameter branches use only the subset DP or the color-coded forest DP with $t<5202k$. No nonnegativity, metric, or symmetry restriction is imposed on initial weights.

The accompanying exact arithmetic diagnostic checks 120,960 directed tours for the swap, potential normalization and gain identities, 510 conditional descriptor counts, and 45 instances comparing the color-coded forest DP with exhaustive tour optimization (615,690 tour evaluations). It is a finite diagnostic; the general proof above does not depend on those cases. Run `python3 verify.py` to reproduce it.

## References

1. G. Gutin and V. Patel, *Parameterized Traveling Salesman Problem: Beating the Average*, SIAM Journal on Discrete Mathematics **30** (2016), Problem 7.1. arXiv:1408.0531. [Author manuscript](https://pure.royalholloway.ac.uk/files/25786892/ParaTSPJourRev1a.pdf).
2. G. Gutin and M. Mnich, *A Survey on Graph Problems Parameterized Above and Below Guaranteed Values*, arXiv:2207.12278v2 (2024; first posted 2022), Open Problem 8.
3. M. Naor, L. J. Schulman and A. Srinivasan, *Splitters and near-optimal derandomization*, FOCS (1995), 182–191, Theorem 3(iii). [Author paper](https://users.cms.caltech.edu/~schulman/Papers/splitters.pdf).
4. N. Alon, R. Yuster and U. Zwick, *Color-coding*, Journal of the ACM **42** (1995), 844–856.
5. M. Held and R. M. Karp, *A dynamic programming approach to sequencing problems*, Journal of the Society for Industrial and Applied Mathematics **10** (1962), 196–210.

