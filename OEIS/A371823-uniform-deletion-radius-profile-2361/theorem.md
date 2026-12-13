# A uniform deletion-radius profile for actual greedy permutation rows

## 1. Statement

Start from any fixed nonempty permutation. Insert successive new maxima to maximize the total number of distinct standardized subsequence patterns of all lengths. Either allow arbitrary cyclic shifts at every step or disallow them throughout. Ties between maximizing children are arbitrary. Write $p_m$ for the **actual chosen linear word**, $D(p)$ for the score including the empty pattern, $d_m=2^{-m}D(p_m)$ and $\ell x=\log_2 x$. The breadth of a word is the minimum over pairs of different entries of their absolute position difference plus their absolute value difference, with minimum of the empty set taken as infinity.

**Theorem.** For each such path put
$$
 \epsilon_m=2(d_{m+1}-d_m)_+,\qquad
 E=\{m:\epsilon_m>m^{-7/8}\}.
$$
Then $\sum_{m\in E}m^{-7/8}<\infty$. For every interval $I$ of $N$ consecutive row indices and every integer $M\ge2$,
$$
 \#\{m\in I\setminus E:\operatorname{breadth}(p_m)\le M\}
 \ \ll\ \frac{N\, [M\ell(2M)]^6}{\ell(2N)}.                      \tag{1}
$$
For the prefix through row $N$ the same estimate holds **without** removing $E$. Constants can depend on the seed, not on $M,N$, the starting index, the shift convention or the maximizing ties.

In particular, with
$$
 M_m=\left\lfloor\frac{(\ell m)^{1/6}}{(\ell\ell m)^{7/6}}\right\rfloor
$$
at sufficiently large indices, through row $N$ outside $O(N/\ell\ell N)$ exceptions, **simultaneously for every integer $1\le k\le M_m-1$** all $\binom mk$ deletions of $k$ entries give distinct patterns. To retain the stronger $O(N/\sqrt{\ell N})$ exception bound one can instead take
$$
                  M_m=\left\lfloor\frac{(\ell m)^{1/12}}{\ell\ell m}\right\rfloor .
$$
Indeed these thresholds are eventually nondecreasing. In the prefix version of (1), $[M_N\ell(2M_N)]^6$ is respectively $O((\ell N)/\ell\ell N)$ or $O(\sqrt{\ell N})$. Breadth strictly greater than $M_m$ is at least $k+2$ in the indicated range. Use [Bevan, Homberger and Tenner, Theorem 2.25](https://arxiv.org/html/1608.06931v3#S2.Thmtheorem25).

This includes the maximizing trajectories in [A371822](https://github.com/oeis/oeisdata/blob/main/seq/A371/A371822.seq). It is not an eventual statement, and does not prove the two-deletion conjecture in [A371823](https://github.com/oeis/oeisdata/blob/main/seq/A371/A371823.seq) at every row after six. No unrestricted optimization, novelty or external review is asserted.

### Context and parameters

[1615](https://github.com/blakestone-x/math/blob/af665a01c97e6e1b093da8dd421caeca35f26ec4/OEIS/A371823-logarithmic-exception-bound-1615/theorem.md) gives the logarithmic bound at fixed deletion order with a stronger summability weight for its exceptional set. [2349](https://github.com/blakestone-x/math/blob/078d6a5d43efa8ffb03a8ee7b6b88cebcda8d277/OEIS/A371823-growing-prolific-radius-2349/theorem.md) gives the simultaneous radius with exponent $1/64$ and a square-root-log exceptional denominator on prefixes. We replace the long contiguous safe interval by scattered safe gaps, sum the ranks at **all** top centers, and pair insertions using the identifiers of individual heavy edges. Tracking the newer endpoint across intervening bad rows gives uniformity in the starting index.

We use [1346, §§2–3](https://github.com/blakestone-x/math/blob/af665a01c97e6e1b093da8dd421caeca35f26ec4/OEIS/A371823-summable-greedy-pattern-growth-1346/theorem.md) and [1350](https://github.com/blakestone-x/math/blob/af665a01c97e6e1b093da8dd421caeca35f26ec4/OEIS/A371823-positive-greedy-density-1350/theorem.md) as in 2349 §1: $\sum_m\epsilon_m=O(1)$ and $d_m\ge c_0>0$ at sufficiently late rows, uniformly for a fixed seed. For the latter uniformity, the summable upper bound on negative increments is independent of the path. On every continuation the positive limit provides a finite prefix whose last score exceeds twice that remaining negative-increment budget. These prefixes admit a finite subcover by finite branching: otherwise recursively choose children still allowing arbitrarily long paths with no such prefix. The minimum of half the last scores of the finite subcover works. Use the smaller constant for the two rules.

The summability statement for $E$ follows immediately. Call its complement the good rows. In a prefix through $N$ the omitted indices number $O(N^{7/8})$, which (1) absorbs, so it suffices to prove (1).

Work with $N$ sufficiently large. We may assume
$$
        M\ge M_0,\qquad [M\ell(2M)]^6\le\ell N .
$$
The second condition failing makes (1) trivial. A fixed sufficiently large $M_0$ may be imposed by replacing smaller $M$ by $M_0$ and enlarging the implied constant. Bounded $N$ are trivial as well. Put
$$
       B=\lceil1024 M\ell(2M)\rceil,\quad
       H=\lfloor(\ell N)/12\rfloor,\quad K=2^{80}.
$$
Ignore rows $m<\sqrt N$ at cost $O(\sqrt N)$, and let $G$ be the remaining good rows in $I$. Thus $B=O((\ell N)^{1/6})=O((\ell m)^{1/6})$ on $G$. All estimates requiring large $B$ hold uniformly once $M_0$ is fixed sufficiently large. The rest of the proof counts failures on $G$.

## 2. Simultaneous rank estimates

Fix $m\in G$ and abbreviate $U=2^m$ and $\epsilon=\epsilon_m$. For a mask $X$ of positions, let $B_j(X)$ count its entries in positions $1,\ldots,j$, for $0\le j\le m$. For an old pattern type $a$ write $a+r$ for the extension by a new maximum after $r$ entries, and define
$$
 R_j(a)=\{B_j(X): X\text{ realizes }a\},\quad
 S_a=\{r:a+r\text{ occurs in }p_m\},\quad
 n_a=|S_a|,\quad e_j(a)=|R_j(a)\setminus S_a|.
$$
Erasing the largest entry of a new pattern shows that the unrotated insertion at gap $j$ has score $D(p_m)+\sum_a e_j(a)$. It is eligible under either rule, so for every gap
$$
                  \sum_a(e_j(a)-1)\le\epsilon U.                  \tag{2}
$$
Let $F_t$ count types with $n_a\ge t$, divided by $U$; let $G_t(v)$ count those with $|R_v(a)|\ge t$, divided by $U$. Put $A_v=G_2(v)$.

For each integer $KB^3\le t\le m$ use
$$
 b=\lceil B+128\ell t\rceil,\quad L=4096t,\quad
 J=\lceil20\sqrt{bL}\rceil,\quad D_0=2J+1,\quad w(t)=b^{3/2}/\sqrt t .
$$
A center is the gap immediately before any of the top $b$ labels. We prove
$$
 F_t+\sup_v G_t(v)\ll w(t)\epsilon+2^{-B} t^{-80},                 \tag{3}
$$
and, **when $L\le m$**, for every $v$ at gap distance at least $10J$ from all centers,
$$
                        A_v\ll\epsilon+2^{-B}t^{-80}.               \tag{4}
$$

Here are useful uniform inequalities. For large enough $B$,
$$
 w(t)\le2^{-38},\qquad w(2t)\le(3/4)w(t),\qquad
 D_0\le2689\sqrt{bt},\qquad bD_0/t\le2689w(t).
$$
Indeed $(B+1+128\ell t)^{3/2}/\sqrt t$ decreases on this range by logarithmic differentiation. Its numerator at $KB^3$ is at most $(2B)^{3/2}$ eventually. Also $b(2t)=b(t)+128$ and $b\ge4096$, so the dyadic ratio is at most $(33/32)^{3/2}/\sqrt2<3/4$. The ceiling in $J$ gives $J\le21\sqrt{bL}$. In particular $b<t$, $10J<L$ and $20bJ\le7w(t)L<L/8$.

### Regular masks

For anchor gap $v$, use all gaps within $3L$ of $v$, truncated to the word. Call $a$ regular there if:

* every occurrence of every old $a+r$ uses a top-$b$ label;
* for every occurrence $X$ of $a$ and any two gaps $h,j$ in this window,
  $|B_j(X)-B_h(X)-(j-h)/2|\le J$;
* for each such $X$ on each interval of $L$ consecutive gaps in the window, any set of at most $2t$ rank values is visited at most $3L/16$ times.

At each anchor the normalized number of irregular types is at most
$$
                        \delta_t=C2^{-B}t^{-90}                    \tag{5}
$$
for an absolute $C$. A mask missing the top band costs probability $2^{-b}$ under independent fair bits and yields at most one base type on deleting its maximum. In the other tests each offending mask is charged to its own type. For the second condition the two-sided probability of deviation at least $J$ in $l>0$ bits is at most $2\exp(-2J^2/l)$, by the exponential Markov inequality and $\cosh x\le\exp(x^2/2)$. The union bound gives at most $2(6L+1)^2\exp(-J^2/(3L))$.

For the third condition divide the interval into $64t$ blocks of 64 gaps. Flat blocks have all 63 internal increments zero; these events are independent with probability $2^{-63}$. More than $8t$ flat blocks costs at most $2^{64t}2^{-63\cdot8t}=2^{-440t}$. Otherwise any one rank visits at most two nonflat blocks: among three such visits the middle block would be flat by monotonicity. Hence at most $8t+4t$ blocks meet the specified ranks, as required. Union bound over at most $6L+1$ intervals. These errors satisfy (5) since $b\ge B+128\ell t$ and $t\ge KB^3$.

### Scattered safe gaps

Assume $L\le m$. At each anchor $v$ take any $L$ consecutive gaps containing $v$; this is possible even at either end. Remove those at distance less than $10J$ from a center. At most $20bJ$ are removed, so the remaining set $I_v$ has size at least $7L/8$. It need not be an interval. If $v$ satisfies the distance condition in (4), then $v\in I_v$.

For a regular $a$ with $n_a<2t$, write $\mu_v(a)$ for the mean of $e_j(a)$ over $j\in I_v$. If a conflict $r\in R_h(a)\cap S_a$ occurs anywhere on $I_v$, take an occurrence $X$ witnessing rank $r$ at $h$. Erase the maximum of an old occurrence of $a+r$ to get $Y$ of type $a$ having rank $r$ at some center $i$. The first $10J$ gap steps from $h$ toward $i$ lie inside the $3L$ window: $h$ is within $L$ of $v$ and $10J<L$. These steps encounter at least $5J-J=4J$ selected positions of $Y$. Monotonicity gives
$$
                 |B_h(Y)-B_h(X)|\ge4J .
$$
For every $j$ in the original interval, the two signed displacements from $h$ to $j$ each differ from $(j-h)/2$ by at most $J$. Thus their **difference** changes by at most $2J$, keeping the ranks distinct throughout the interval. Each trajectory loses at most $3L/16$ visits to $S_a$. It follows that
$$
        \mu_v(a)\ge 2-\frac{2(3L/16)}{7L/8}=11/7 .
$$
With no conflict $\mu_v(a)\ge1$ anyway. In particular the baseline never costs anything on regular low-$n_a$ types.

If $k$ distinct ranks are available at $v$, use one trajectory for each. At any gap in $I_v$ each rank occurs in at most $D_0$ of these trajectories by the signed displacement bound and distinct initial ranks. Each trajectory has at least a fraction $1-(3L/16)/(7L/8)=11/14$ of its safe visits outside $S_a$. Counting with multiplicities and then dividing gives
$$
                    \mu_v(a)\ge\frac{11k}{14D_0}.                 \tag{6}
$$

### Summing the center budgets

Average (2) on each $I_v$. For a regular type with $n_a<2t$ the excess $\mu_v(a)-1$ is nonnegative. Its sum over such types, divided by $U$, is at most $\epsilon+F_{2t}+\delta_t$, since any discarded type costs at most one below baseline. This estimate is applied once per center, with its **own** irregular set.

Take $t\le n_a<2t$ and regularity at all $b$ centers. Assign each of the $n_a$ old extension ranks to one center witnessing it by deletion of the old maximum. If $k_i$ ranks are assigned to center $i$, (6) gives
$$
       \sum_i(\mu_i(a)-1)\ \ge\ \frac{11t}{14D_0}-b
                                  \ \ge\ \frac{t}{2D_0}.
$$
Here $bD_0/t\le2689w(t)<1/4$. The sum uses the assigned ranks even when several centers have very few. Aggregating over the centers, and allowing at most $b\delta_t$ for types irregular at some center, gives
$$
 F_t-F_{2t}\le b\delta_t+
       \frac{2bD_0}{t}(\epsilon+F_{2t}+\delta_t).                 \tag{7}
$$
At a single anchor regular types with $n_a<2t$ and $|R_v(a)|\ge t/b$ have excess at least $t/(2bD_0)$ by (6). Hence
$$
 G_t(v)\le F_{2t}+\delta_t+
       \frac{2bD_0}{t}(\epsilon+F_{2t}+\delta_t).                 \tag{8}
$$
If $L>m$, the regularity window contains the whole word, so comparing to gap zero shows $|R_v(a)|\le D_0<t/b$ at any regular anchor. All-center regularity therefore gives $n_a\le bD_0<t$. Thus (7) and (8) hold also in this case without any safe-gap construction.

Sum (7) over $t,2t,4t,\ldots$ through $m$; $F_s=0$ for $s>m$ because $n_a>0$ implies $|a|\le m-1$. The sum of coefficients $2bD_0/t$ at those scales is at most $4\cdot5378w(t)<1/2$. Bound each later $F$ by $F_t$ and absorb. The accumulated error is $O(2^{-B}t^{-89})$ by (5) and $b<t$. This proves the bound on $F_t$ in (3), and (8) gives the rest.

For (4), $v\in I_v$. The normalized count of regular low-$n_a$ types with a conflict there or elsewhere in $I_v$ is at most $(7/4)(\epsilon+F_{2t}+\delta_t)$ by the $11/7$ estimate. Discard these and the irregular and high-$n_a$ types. On the remainder $e_v(a)=|R_v(a)|$, so every ambiguous type gains at least one in (2). Each discarded type costs at most one and can itself be ambiguous. Thus $A_v$ is at most $\epsilon$ plus twice the discarded fraction, proving (4).

## 3. Prescriptions and the newer endpoints

We give the parameter details of the one-bit argument of 2349 §3 to specify where the restricted range of (4) is used.

Consider any family of masks in $p_m$ realizing $\rho U$ different patterns. Take one mask per type and set the bit at any fixed position $z$ to a prescribed value. Let $a$ be the resulting type and $r,s$ the numbers of selected positions before $z$ and of selected values below $p_m(z)$, respectively. For each triple $(a,r,s)$ there are at most two records: the original bit tells whether to do nothing, delete the entry at $r+1$, or insert there a point of rank $s+1$ to recover the original type.

Discard records with either count differing from half its available length by more than $B\sqrt m$, or with fewer than $j/4$ selections among any $j\ge B^{10}$ consecutive values immediately below $p_m(z)$ when available. These tests ignore the changed bit. Fair-bit counting on all original masks bounds the discarded fraction by
$$
      4\exp(-2B^2)+\sum_{j\ge B^{10}}2\exp(-j/8)=O(2^{-B}).
$$
For each output type let $u_a,v_a$ count distinct $r,s$ among surviving records. Both are $O(B\sqrt m)$ and $u_a\le |R_{z-1}(a)|$.

If $v_a\ge j\ge B^{10}$, compare the largest and smallest $s$. In the first output occurrence its $j-1$ highest selected values below $p_m(z)$ must match labels at least $p_m(z)$ in the other occurrence, since their value ranks exceed the smaller $s$. All $j-1$ are in a predetermined band of at most $8j$ values below $p_m(z)$ by the band test, taking the whole available band if shorter. Each such position has an ambiguous incident gap: equality of both neighboring prefix counts would fix membership and positional rank, hence fix the matched point. There are at least $(j-1)/2$ ambiguous gaps among at most $16j$ predetermined ones.

Apply (4) at $t=\lfloor j^{4/5}\rfloor$. We need only $j\le m+1$, so $KB^3\le t$ and $4096t\le m$ uniformly for large enough $B,m$. At most $20bJ=O((B+\ell j)^{3/2}j^{2/5})=o(j)$ gaps are too close to a center, uniformly as $B$ grows since $j\ge B^{10}$. At least $j/4$ of the witnesses remain. Summing (4) at the remaining predetermined gaps gives
$$
              U^{-1}\#\{a:v_a\ge j\}\ll\epsilon+2^{-B}j^{-50}.     \tag{9}
$$

Let $P_0$ be the smallest power of two at least $B^{16}$. For dyadic $P\ge P_0$ group the types with $P\le\max(u_a,v_a)<2P$. Each type supplies at most $2u_a v_a$ records.

* If $u_a<\sqrt P$, then $v_a\ge P$ and (9) gives normalized record count $O(P^{3/2}\epsilon+2^{-B}P^{-48})$.
* Otherwise group further by dyadic $t\le u_a<2t$ with $\sqrt P/2\le t\le2P$. Nonempty groups have $t\ge KB^3$ and $t\le m$, since $u_a=O(B\sqrt m)$ and $B$ is polylogarithmic in $m$. By (3) their total normalized count is at most
$$
 8P\sum_t tG_t(z-1)
 \ll P^{3/2}(B+\ell P)^{3/2}\epsilon+2^{-B}P^{-38},
$$
using $\sum_t\sqrt t\ll\sqrt P$ and $\sum_t t^{-79}\ll P^{-79/2}$ on these dyadic scales.

Summing up to $P=O(B\sqrt m)$, the total cost including discards is at most a fraction
$$
 \eta\ll 2^{-B}+B^{3/2}m^{3/4}(B+\ell m)^{3/2}\epsilon
     \ll 2^{-B}+m^{-1/10}.
$$
Here we use goodness at the **ambient row index $m$**, not a bound on $\epsilon$ in terms of the interval length. The surviving output types each cost less than $2P_0^2$ records. Hence the prescribed family realizes a normalized type count at least $(\rho-\eta)/(2P_0^2)$.

Starting from all masks, repeat within this same word for at most $M$ prescribed bits, choosing representatives anew among masks satisfying earlier prescriptions. The resulting normalized count is at least
$$
       c_0(2P_0^2)^{-M}-\eta\ \ge\ 2^{-B/4}.                       \tag{10}
$$
The geometrically discounted errors sum to at most $\eta$. Also $M\ell(2P_0^2)\le M(3+32\ell B)\le B/8$ for large enough $M_0$. Use $B=O((\ell m)^{1/6})$ and enlarge $M_0$ for the fixed $c_0$.

### From a short arc to a recent neighbor

In the oriented circle of a row, a directed arc between different labels is $M$-short if its number of clockwise edges plus the label difference in absolute value is at most $M$. It is visible if the actual linear cut does not cross it. A visible arc with endpoints at positions $i<j$ gives a prescription: keep $i$, omit $j$, and omit everything strictly between them in either coordinate. This prescribes at most $M$ bits. Interchanging the two endpoint choices preserves the pattern but changes the prefix count at gap $i$, so (10) gives $A_i\ge2^{-B/4}$.

Evaluate (4) at $t_*=KB^3$ with corresponding $b_*,J_*$. This is legal since $4096t_*=O(B^3)=o(m)$. As $\epsilon\le m^{-7/8}$, its upper bound is less than $2^{-B/4}$ for the chosen large parameters. Thus $i$ lies within $10J_*+2$ circular edges of a top-$b_*$ label. The **newer endpoint** of the arc, meaning its larger label, is therefore within
$$
              T=10J_*+2+M=O(B^2)
$$
edges in some direction of a top-$b_*$ label. Here $b_*=O(B)$.

Call a label $x$ active if any $M$-short arc, visible or hidden, has newer endpoint $x$. In a good row in $G$, all active labels not accounted for by the preceding neighborhoods are within $M$ places of an end of the word, because their witnessing arcs cross the cut. Hence there are at most
$$
                   Q=2M+(2T+1)b_*=O(B^3)                          \tag{11}
$$
active labels. We require no such assertion for the whole active set of a bad row.

## 4. Endpoint histories across good-row gaps

Return to the full interval of length $N$ and write $n=\max I$. If $G$ is empty we are done. Use the actual circle at row $n$ as terminal circle, whether good or not. Every insertion subdivides one edge of the current circle. Directed lengths between existing labels never decrease, independent of recuts.

Let $J^{\rm end}_a$ count all $a$-short directed arcs on the terminal circle. We use
$$
 J^{\rm end}_a\ll (1+a)^3 2^a,\qquad
 J^{\rm end}_{M+4H}+J^{\rm end}_{2H}=O(N^{1/2}).                   \tag{12}
$$
For clarity, at most $a^2$ arcs cross the cut. For visible ones choose disjoint endpoint pairs greedily, losing a factor at most $4a$ by value differences. Each retained pair has a support of at most $a$ points: its two endpoints and everything strictly between in either coordinate. Any point belongs to at most $2(a+1)$ of these supports by counting possible distinct lower endpoints in each coordinate. Thus a disjoint family of supports costs a further factor at most $2a(a+1)$. The two choices of just one endpoint and nothing else on the support give the same type in every exterior context. On $s$ disjoint supports one can forbid one of these choices independently, retaining every type, so $c_0\le d_n\le(1-2^{-a})^s$ and $s=O(2^a)$. For the second estimate use $M=o(\ell N)$ and $4H\le(\ell N)/3$. In particular (12) depends on the interval length through the chosen thresholds, not through any comparison of $n$ to a constant times $N$.

### The global heavy counts

Work from row $\min G$ through $n$. For either choice $q=M$ or $q=T$ call an edge heavy if its descendant interval on the terminal circle has at least $S=\lfloor H/q\rfloor$ edges. Otherwise call it light. Both choices have $q=o(H)$, so $S\ge2$ and $S-1\gg H/q$. A light edge has only light descendants. A heavy split has two, one or zero heavy children, called a branch, continuation or death respectively. The disjoint subtrees of death edges use at least $S-1$ insertion steps apiece, including the death split. Since at most $N$ insertions are available, there are $O(qN/H)$ deaths. Each branch increases the heavy count by one, each death decreases it by one, and the final count is zero, so branches are no more numerous. No forest is restarted at a bad row.

### Lifetimes

For each label $x$ active at some row of $G$, take the full interval from its first such row $s_x$ through its last such row $e_x$, **including** intervening bad rows. Call this a lifetime. Activity for an existing $x$ can only be lost: the possible partners are precisely older labels $y<x$, already fixed at its birth, and each of the two directed distances for every such partner can only increase. A new label cannot reactivate $x$ as the newer endpoint.

At any time covered by lifetimes, each of their labels was already active at the most recent row of $G$ at or before that time. Indeed that row belongs to each of those lifetimes, and activity was never lost between their ends. Thus simultaneous multiplicity is at most $Q$, even across bad rows. If $V$ denotes the number of lifetimes, we claim
$$
                           V=O(QN/H).                             \tag{13}
$$

Lifetimes with at least $H$ rows cost at most $QN/H$ by total incidence. For the rest, pay directly when $s_x$ is the first row of $G$ or its predecessor in $G$ is at distance at least $H$; also pay when $e_x$ is the last row of $G$ or its successor is at distance at least $H$. These payments cost at most $2Q(1+N/H)$ by disjointness of consecutive gaps and (11).

For any remaining lifetime let $u$ be that preceding good row and $w$ the following one. The label $x$ must have been born strictly after $u$, since if already present it would have been active then. It is inactive at $w$, and $w-u\le3H$. Fix one short arc witnessing activity at $s_x$. It was short at birth, with directed length $l\le M-1$. Its first internal split since birth occurs at a step $t$ no later than $w$, within $3H$ steps of birth. Steps are indexed by the inserted label. The two child arcs on the two sides of $t$ immediately after that split have lengths at most $l$ and endpoint label differences at most $M+3H$.

If either child arc has terminal length at most $H$, its terminal ordered pair is counted by $J^{\rm end}_{M+4H}$. This pair determines the step $t$ as its larger label and the surviving old endpoint $y$ as the other. The label $x$ is either $y$ or one of the next $M$ larger labels. Since each $x$ accounts for one lifetime, this costs at most $(M+1)J^{\rm end}_{M+4H}$.

Otherwise use the global heavy classification $q=M$. Each child arc contains a heavy edge just after the split: at most $M$ light edges have terminal length at most $M(S-1)\le H$. To count the possible steps, use the potential
$$
                       \sum_{\text{heavy gaps}}\min(d,M+1).
$$
A heavy gap runs from a heavy edge to the next heavy edge, and $d$ is one plus the number of intervening light edges. For a single heavy edge use a full circuit; for none use sum zero. A branch preserves the old gaps and creates a new unit gap; a death can reduce the potential by at most $2(M+1)$. At a continuation or light split with some heavy edge present, exactly one gap grows by one before truncation and the rest are unchanged.

At a step under consideration other than a branch or death, the closest flanking heavy edges after the split are distinct and inside the original arc, now of length $l+1$. The gap containing the inserted point has $d\le l$. Contracting that point shows this is the growing gap, so the potential gains one even after truncation. It ends at zero and starts nonnegative. There are thus at most $2(M+1)$ times the death count such gains. Including branches and deaths costs $O(M^2N/H)$ steps. At each such step at most $2M$ different labels $x$ can be charged, since they must lie within $M$ places on one side or the other of the split edge in the previous row. This is a single pass for all lengths $l$, not a separate pass per length.

We have proved
$$
 V\ll Q(1+N/H)+(M+1)J^{\rm end}_{M+4H}+M^3N/H=O(QN/H).
$$
Indeed $Q\gg M^3$ from $J_*\ge20\sqrt{b_*4096KB^3}$ and $B\ge M$, and (12) absorbs the terminal-pair cost. This proves (13).

## 5. Pairing hits before moving heavy edges

Use the other global classification, $q=T$. For each $x$ and each direction from $x$ use as one history the steps $s_x+1,\ldots,e_x$. There are at most $2V$ histories, simultaneous multiplicity at most $2Q$, and total duration at most $2QN$. In the chosen direction number the first $T$ edges from $x$ as slots $1,\ldots,T$. A hit splits one of these edges, say slot $i$, so the inserted vertex is at distance $i$ from $x$ after the step. All words here have size at least $\sqrt N>T+1$. A split outside the slots leaves them unchanged.

### Identifiers and events

Assign distinct identifiers to the heavy slots at the start of each history. Follow them in that direction, using new identifiers separately for each history:

* A heavy edge that is not split keeps its identifier if still in the slots.
* At a continuation the heavy child inherits. At a branch the nearer child inherits, and the farther child starts a new identifier if in the slots. A death terminates the identifier.
* Whenever an old identifier leaves the first $T$ slots, record an exit and discard it. An edge formerly beyond the slots never enters: its descendants can only be farther from $x$. Discard all remaining identifiers at the end of the history.

Mark any local branch or death, meaning one splitting a slot in this history, and every step with an exit. Count marks with multiplicity if necessary, including exits simultaneous with a branch or death. Each global step is local to at most $2T$ histories: in either direction the preceding slot arrangement determines at most $T$ possible origins $x$, one for each possible slot of the split edge. By the global heavy bound, local branches and deaths thus total $O(T^2 N/H)$, not the global count multiplied by every active label. There are at most $2TV$ initial identifiers, with at most one new one per local branch. Exits and end-of-history terminations together cannot exceed the total number of identifiers. Hence the number of identifiers plus marks is
$$
                  O(TV+T^2N/H).                                  \tag{14}
$$

### Bounded hits

If in the **post-step** order the new vertex is followed by a heavy edge within the slots, assign the hit to the nearest such edge's identifier. Explicitly, for a hit at $i$ use the first heavy slot $j$ with $i<j\le T$. Such hits are called bounded. This includes bounded hits on marked steps.

While that identifier survives, this vertex stays before its edge with only light edges in between. Initially that holds by choice. Subsequent splits of intervening light edges can only produce light edges. A continuation of the identified edge inserts either no edge or just a light edge before the inheriting child. At a branch the nearer child inherits, so no heavy edge is inserted before it. Other splits do not change the assertion. A death or outward exit ends the assertion precisely when it ends the identifier; there is no pairing across that boundary.

Pair each bounded hit after the first on an identifier with its immediately preceding hit on that identifier. At the later time both vertices precede the same heavy slot separated from it only by light edges. The path between them therefore has at most $T$ edges, all light, in the actual order at that time. Its terminal length is at most $T(S-1)\le H$.

If their time difference is at most $H$, the two vertices yield a terminal pair counted by $J^{\rm end}_{2H}$, using the clockwise orientation of that path. Each pair determines both times and costs at most $2Q$ occurrences, since its later time lies in at most that many histories and is assigned once in each. If the difference exceeds $H$, sum the disjoint elapsed times for each identifier. The sum over identifiers is at most $2TQN$, since at most $T$ identifiers in a history persist across any one step. Thus by (14) the number of bounded hits is
$$
          O(TV+T^2N/H+QJ^{\rm end}_{2H}+TQN/H).                     \tag{15}
$$

### Tail hits

Cut each history at the marks and at all bounded hits, paying directly for those steps. There are at most the number of histories plus the number of cuts many remaining pieces. On each remaining piece the heavy slots are fixed. Indeed, any shift of an unsplit heavy edge to a later slot would either exit or place it after the inserted vertex, a bounded hit. The same applies to a continuation with its farther child heavy. Local branches and deaths have already been removed.

Let $r$ be the last heavy slot of a piece, or zero if none. Every hit there splits after $r$ or splits slot $r$ with the nearer child heavy. For consecutive hits at times $t<u$ in the piece, the vertex $t$ stays in its slot position until step $u$ because intervening insertions are outside the first $T$ edges. Just after $u$, both vertices are at distances between $\max(1,r)$ and $T+1$. Every intervening edge through slot $T$ is light. If slot $T+1$ is needed, it is the displaced former light last edge, a light child of that edge, or the light farther child of a split last heavy slot. Thus the at most $T$ intervening edges are all light here as well. This checks the truncation boundary rather than assuming the earlier hit remains in the window.

As before, consecutive hits of time separation at most $H$ cost $O(QJ^{\rm end}_{2H})$ in total. Larger separations cost $O(QN/H)$ by summing elapsed times over the pieces. First hits per piece and cut steps were bounded by the number of histories, (14) and (15). Altogether the hit count is
$$
 O(TV+T^2N/H+QJ^{\rm end}_{2H}+TQN/H)
                  = O(B^5 N/H).                                 \tag{16}
$$
Indeed $T=O(B^2)$, $Q=O(B^3)$, $V=O(B^3 N/H)$ and $J^{\rm end}_{2H}=O(N^{1/2})$.

### Returning to the actual cuts

Pay for the first $b_*$ rows of each lifetime, including inherited endpoints at the left boundary. At a later row $m\in G$ with a visible short arc having newer endpoint $x$, §3 puts a top-$b_*$ label within $T$ edges of $x$ in one direction. It was inserted at some step $t\in[m-b_*+1,m]$, strictly after $s_x$. Its directed distance from $x$ at birth was no larger, so it gives a hit in the history just counted, even if $t$ itself was bad. Each hit accounts for at most $b_*$ such rows. Linearly short pairs are exactly the visible short arcs with their linear ordering.

Thus the number of failures on $G$ is bounded by
$$
          O\big(b_*(V+B^5 N/H)\big)=O(B^6 N/H).
$$
Using $H=\lfloor(\ell N)/12\rfloor$, $B=\lceil1024 M\ell(2M)\rceil$ and absorbing the $O(\sqrt N)$ early rows proves (1). $\square$

## 6. Reproduction and limits

Run the [diagnostic](verify.py) with Python 3.9+ and assertions enabled; the expected output is in [replay.txt](replay.txt).

~~~bash
set -eo pipefail
python3 -IB verify.py | cmp - replay.txt
~~~

The checker tests the scale constants and centered-trajectory inequality, truncated global potential on all binary circles of lengths two through ten at five cutoffs, and the local identifier and tail invariants on every slot vector through length ten under every allowed child pattern. The local tests include simultaneous exits and the use of slot $T+1$. It also takes all oriented seven-label circles with label one fixed first, restricts them to obtain their earlier histories, and tries all nonempty good-row flag sets on rows two through seven for $M=2,3,4$. Those flags test the lifetime logic independently of the analytic definition of goodness. These small exact tests supplement, not replace, the proof.

No new literal sequence row is inferred. In particular, the tie-convention issue noted in 2349 §6 is immaterial here: the inequalities cover every maximizing choice at every step.
