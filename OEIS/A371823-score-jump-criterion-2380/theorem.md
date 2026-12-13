# Every bounded deletion defect in a greedy permutation is near a large score increase

## 1. Result

Start from any fixed finite nonempty permutation. At each step insert a new maximum to maximize the total number $D$ of **distinct standardized subsequence patterns** of all lengths, including empty. Either allow arbitrary cyclic shifts throughout or forbid them throughout. Take any maximizing ties. Write $p_m$ for the actual chosen linear row,
$$
 d_m=2^{-m}D(p_m),\qquad \epsilon_m=2(d_{m+1}-d_m)_+,\qquad
 v_m=m^{3/4}(1+\log_2 m)^{3/2}.
$$
Breadth is the minimum of the sum of the absolute position and value differences over all distinct pairs, taken as infinity for a single entry. Write $b_m$ for the linear breadth of $p_m$.

**Theorem.** For each such trajectory and each fixed integer $M\ge2$, there are $J<\infty$ and $\delta>0$ such that every sufficiently late $m$ satisfies
$$
                b_m\le M\quad\Longrightarrow\quad
        \max_{m-J\le i\le m} v_i\epsilon_i\ \ge\ \delta.             \tag{1}
$$
The step out of the row itself is included. In particular
$$
                \sum_{m:\ b_m\le M}\frac1{v_m}<\infty,
        \qquad \#\{m\le n:b_m\le M\}=o(v_n).                       \tag{2}
$$
If $\epsilon_m=o(1/v_m)$ then $b_m\to\infty$.

Indeed $\sum_i\epsilon_i<\infty$ and $d_m\to d_\infty>0$ by the [summable-loss](https://github.com/blakestone-x/math/blob/af665a01c97e6e1b093da8dd421caeca35f26ec4/OEIS/A371823-summable-greedy-pattern-growth-1346/theorem.md) and [positive-density](https://github.com/blakestone-x/math/blob/af665a01c97e6e1b093da8dd421caeca35f26ec4/OEIS/A371823-positive-greedy-density-1350/theorem.md) theorems. For the first conclusion of (2), charge each late failure to a step in (1), at cost $1/v_m\le\epsilon_i/\delta$ and multiplicity at most $J+1$. For the second, divide the count after a fixed initial segment by $v_n$ and bound by the tail of the convergent sum.

By [Bevan, Homberger and Tenner, Theorem 2.25](https://arxiv.org/html/1608.06931v3#S2.Thmtheorem25), failure of distinctness for the $\binom mk$ patterns obtained by deleting $k$ entries, $1\le k<m$, is equivalent to $b_m\le k+1$. Thus (2) holds for **all failures together** at any fixed deletion order, including $k=2$ for the greedy rule of [A371822](https://github.com/oeis/oeisdata/blob/main/seq/A371/A371822.seq) and [A371823](https://github.com/oeis/oeisdata/blob/main/seq/A371/A371823.seq). This replaces the earlier decomposition into a weighted-summable part and a zero-upper-Banach-density part for this purpose. It does not exclude isolated large increases, prove eventual distinctness without the extra rate hypothesis, or prove distinctness at every row after six. We make no claim about a new canonical row, priority or external review.

### Approach

A short pair forces many distinct pattern types to split when one membership bit is revealed. On a transition where the rescaled increase tends to zero, splitting under any fixed number of membership bits in the child can be paid for by splitting under a larger but still fixed number in the parent. A key point is to estimate the maximum possible splitting at large breadth **independently** of that fixed number. We do this by localizing a match in both orders and then [coding maximal partial isomorphisms](guarded-decoding.md). A single short defect at the end of a long interval of small increases would then force a bounded breadth across that whole interval. The birth history forbids this.

## 2. Inputs at fixed scales

Call a sequence of indices tending to infinity *quiet* if $v_m\epsilon_m\to0$ along it. This is a condition on a sequence, not an assumed rate on the entire path. Use $U=2^m$. For each mask $X$ let $a(X)$ be its standardized pattern. Write $B_g(X)$ for the number of selected positions among the first $g$, and
$$
 R_g(a)=\{B_g(X):a(X)=a\},\qquad
 G_t(g)=U^{-1}\#\{a:|R_g(a)|\ge t\},\qquad A_g=G_2(g).
$$
Gaps $0,m$ are allowed. Logarithms in the proof are to base two.

Here are the precise transfers from [the uniform deletion-radius profile, §§2–3](https://github.com/blakestone-x/math/blob/1dbe354204762d55a39883857bab2a3a644e5240/OEIS/A371823-uniform-deletion-radius-profile-2361/theorem.md) (2361). We use the row-local estimates there, not that paper's exceptional set or the final uniform profile. Along a quiet sequence:

1. For all sufficiently large $t\le m$, uniformly in the gap,
$$
           G_t(g)\ll \frac{(1+\log t)^{3/2}}{\sqrt t}\epsilon_m
                                      + t^{-80}.                    \tag{3}
$$
For each sufficiently large fixed integer $B$ there is a deterministic set of gaps $T_B$ of size $O(B^3)$ with
$$
                A_g\ll \epsilon_m+2^{-B}\quad (g\notin T_B).        \tag{4}
$$
Here and below “deterministic” means fixed by the host and the parameters independently of the masks. In 2361 (3) take a sufficiently large absolute base parameter; in 2361 (4) use the given fixed $B$ and $t=2^{80}B^3$. The removed gaps are within $O(B^2)$ of the gaps before the highest $O(B)$ labels. The required $4096t\le m$ for (4) holds eventually. The estimates (3)–(4) themselves use no smallness condition on $\epsilon_m$.
2. For each fixed $D\ge2$, prescribing any $D$ or fewer membership bits gives at least $c_D U$ distinct patterns eventually, with $c_D>0$. In particular, for each pair of total distance at most $D$, the masks selecting the earlier endpoint and omitting the other as well as every entry strictly between them in either order give at least $c_D U$ patterns. Interchanging the two endpoint choices preserves the pattern. It changes the prefix count at the gap just after the earlier endpoint.
3. For each fixed $D\ge2$, at a sufficiently late index every such pair has its larger label within a fixed circular position distance $R_D$ of one of the highest $s_D$ labels. The number of **all endpoints** of pairs of total linear distance at most $D$ is at most $A D^5$ for a constant $A$ independent of $D$. The threshold for $m$ can depend on $D$.

For details of the rate in items 2–3, set $B=\lceil1024D\log(2D)\rceil$ with $D$ first enlarged to a fixed sufficiently large minimum if needed. The one-bit discarded fraction in 2361 §3, **before** substituting its goodness threshold, is
$$
     O\!\left(2^{-B}+B^{3/2}m^{3/4}(B+\log m)^{3/2}\epsilon_m\right).
$$
For fixed $B$ the second term is $o(1)$ on the present sequence. Its dyadic proof uses only (3)–(4) at the indicated scales, the local concentration tests and the bound on rank counts after truncation. No ambient interval is needed: at fixed $B$ all the comparisons with powers of $m$ there hold eventually. With $P_0$ the first power of two at least $B^{16}$, the iteration gives
$$
 c_0 (2P_0^2)^{-D}-O(2^{-B})-o(1)\ \ge\ 2^{-B/4}
$$
eventually, as in 2361 (10), using a positive eventual lower bound $c_0$ for $d_m$. The switched pair then contradicts (4) unless the gap just described belongs to $T_B$. This gives $s_D=O(B)$, $R_D=O(B^2)$, and $O(B^3)$ possible larger labels. Each has at most $D$ smaller partners by value distance, giving $O(D B^3)=O(D^5)$ endpoints. Enlarge $A$ for bounded $D$. We may use the bound simultaneously over any **fixed finite** collection of scales by taking the latest of their thresholds. We do not use a polynomial bound up to $m$.

## 3. Finite membership marks propagate backwards

For a set $F$ of positions let $D_F(p)$ count distinct records $(a(X),X\cap F)$. Define
$$
                \Gamma_f(m)=2^{-m}\max_{|F|\le f} D_F(p_m).
$$
Thus $\Gamma_0(m)=d_m$. By §2, on a quiet sequence with $b_m\le M$,
$$
                     \Gamma_1(m)\ge d_m+c_M                        \tag{5}
$$
eventually: mark the earlier endpoint of one short pair. This use of a mark is distinct from selecting a particular occurrence as a canonical representative.

**Transition estimate.** For every fixed nonnegative integer $f$ and $\eta>0$ there is a fixed integer $f'$ such that on every quiet sequence
$$
            \limsup\big(\Gamma_f(m+1)-\Gamma_{f'}(m)\big)\le\eta.    \tag{6}
$$
Only the parent indices need to be quiet.

Pull back the old positions marked in any maximizing choice for $\Gamma_f(m+1)$ to a set $F$ of at most $f$ positions in $p_m$. The actual child arises by rotating at a gap $g$ and inserting the next maximum at a gap $h$ of the old circle. In the fixed parent word the two prefix counts at $g,h$, together with $a(X)$, determine the rotated pattern of $X$ and the insertion slot in it. The address specifies the end if the cut and slot coincide. This includes no rotation. Thus the child record count is at most twice the number of records
$$
                   (a(X),X\cap F,B_g(X),B_h(X)),                   \tag{7}
$$
the factor two being the bit of the new maximum.

We give the truncation argument because replacing two rank counts by a fixed number of bits is not an automatic consequence of a small fraction of ambiguous types. Choose one mask per record (7). Discard records with either prefix count further than $C\sqrt m$ from half its prefix length, at cost at most $4e^{-2C^2}U$ by fair-bit counting. Let $u_a$ be the larger number of different values of the two counts in the retained masks of type $a$. For $P\le u_a<2P$, the type contributes at most $2^f4P^2$ records. By (3), the fraction of records relative to $U$ in dyadic groups $P\ge P_0$ is at most
$$
 \ll 2^f \sum_{\substack{P_0\le P\le 2C\sqrt m+1\\ P\ \mathrm{dyadic}}}
     \left(P^{3/2}(1+\log P)^{3/2}\epsilon_m+P^{-78}\right)
 \ll_C 2^f\big(v_m\epsilon_m+P_0^{-78}\big).
$$
Here $P_0$ is a sufficiently large fixed power of two; no bound on the full untruncated rank ranges was assumed. Choose $C$ and then $P_0$ so the limiting cost thus far is less than $\eta/2$.

For each of $g,h$, choose the nearest gap at or to its left outside $T_B$, also allowing gap zero whether or not in $T_B$. The distance is at most $|T_B|$. Add to $F$ the membership bits between the chosen gap and the original gap, getting a set $F'$ of size at most $f+O(B^3)$. Two masks agreeing in type and these bits give agreeing prefix counts at the original marks unless their type is ambiguous at one of the chosen gaps. By (4) the latter types cost at most $O(2^f P_0^2(\epsilon_m+2^{-B}))U$ retained records, since gap zero is never ambiguous. Take $B$ sufficiently large for limiting cost less than $\eta/2$. The rest are bounded by $D_{F'}(p_m)$; the factor two above cancels in the child normalization. This proves (6).

## 4. A bound independent of the number of marks

**Claim.** There is a function $\tau(D)\to0$ such that for every fixed finite $f$, along every quiet sequence with $b_m>D$,
$$
                  \limsup(\Gamma_f(m)-d_m)\le \tau(D).              \tag{8}
$$
The order of the quantifiers is important. The threshold in $m$ can depend on $f$, but the limiting bound does not.

Take an optimizing set $F$, and choose one realization for each marked record. Within each ordinary type having at least two marked records, cyclically permute its chosen masks without fixed points, giving ordered pairs $(X_i,Y_i)$. Both marginal lists have no repeats. They have common length at least $U(\Gamma_f(m)-d_m)$, since a type with $r\ge2$ records contributes $r$ pairs for excess $r-1$. In each pair the two masks have the same pattern and differ on a marked bit.

Fix $B$ as in (4), and let $S$ consist of all positions incident to a gap in $T_B$. Thus $|S|=O(B^3)$. For each $x\in S$, in each direction in **value** order list the first $B$ host sites outside $S$ from $x$, stopping at the boundary if fewer exist. Let $W$ be the union of the lists. We use the following guard gaps in **position** order:

* both neighboring gaps at each mark in $F$, if outside $T_B$;
* the two boundary gaps of each maximal consecutive run of $S$;
* both neighboring gaps of each site of $W$.

All gaps in the last two groups are outside $T_B$ or are endpoints. Indeed every site outside $S$ has both gaps outside $T_B$. Discard pairs whose ordinary type is ambiguous at any guard. By (4) and at most $2^f$ records per type, this discards at most
$$
           O\!\left(2^f(f+B^4)(\epsilon_m+2^{-B})\right)U
$$
pairs. Also discard pairs for which $X_i$ misses an entire one of the length-$B$ lists, at cost $O(B^3 2^{-B})U$.

### Localizing an order isomorphism

Write $X,Y$ for a remaining pair. The marked disagreement occurs inside $S$, since equality of both neighboring prefix counts fixes membership. Match the entries of $X,Y$ by selected positional rank. The matching preserves both orders. Equalities at the boundary gaps of the runs imply that within each such run the selected entries are matched within the same run. Every selected $X$ site in $W$ is fixed, by equality of both neighboring counts.

For a matched pair $x\mapsto y$ inside $S$, no selected $X$ site outside $S$ can lie strictly between their values. Indeed, if such exterior sites are present between the values, consider them starting at $x$ towards $y$. Any selected one among the first $B$ exterior sites would be fixed and would contradict preservation of value order. If at least $B$ exterior sites lie between, a selected one among those first $B$ is guaranteed by the list test. Thus in fact fewer than $B$ exterior sites lie between and all such sites are in $W$.

Keep the match on $X\cap S$ and use the identity on $X\setminus S$. This matches $X$ to $Z=(X\setminus S)\cup(Y\cap S)$ in both orders: positional comparisons hold by the run boundaries, and value comparisons by the preceding paragraph. It is nonidentity by the marked disagreement. Moreover every site outside $S\cup W$ can be added by the identity even when not in $X$: no moved pair crosses it in either order. Extend this partial match maximally, which is possible by finiteness. Its number $k$ of omissions on each side satisfies
$$
                D/2<k\le |S|+|W|\le(2B+1)|S|.                      \tag{9}
$$
The first inequality follows because a matched pair has both coordinate displacements at most $k$ and at least one pair is nonidentity.

For this fixed $B$ the upper bound is bounded by a fixed $K=O(B^4)$, which we may increase to at least one. The polynomial bound in §2 therefore supplies (D1) of the [decoding lemma](guarded-decoding.md) at **all** required scales, eventually. The lemma applies to the remaining list and the common set $S$. Its bound for the normalized pair count is
$$
                   \tau(D)=C\sum_{k>D/2}\exp(-c k^{1/10}),
$$
with constants depending only on the fixed polynomial bound. This tends to zero. Take the limsup in $m$ at fixed $B,f$ and then let $B$ grow. Both guard errors disappear, proving (8). No factor $2^f$ multiplies $\tau(D)$.

## 5. A uniformly bounded quiet run

For each fixed $D$ there is a fixed positive integer $J_D$ for which the following cannot happen: along intervals of $J_D$ consecutive late rows tending to infinity, **all** breadths are at most $D$ and the maximum of $v_i\epsilon_i$ over the interval tends to zero.

Use the [short-birth estimate, §2](https://github.com/blakestone-x/math/blob/af665a01c97e6e1b093da8dd421caeca35f26ec4/OEIS/A371823-stable-prescriptions-and-common-recut-1602/density-one.md) (1606). For every fixed threshold $a$, the number of directed circular arcs born with edge length plus absolute label difference at most $a$ in an interval of $J$ rows is $o(J)$, uniformly as $J\to\infty$. Birth is at insertion of the newer endpoint. This is a statement about **all** births at the threshold, irrespective of their visibility. Its hypotheses here are the positive lower bound on density and circular subdivision by insertions. Also the number of such arcs in any one late row is bounded by a constant $Q_a$; for instance use 2361 (12). For clarity, the latter bound only needs a constant at each fixed $a$, not the stronger polynomial estimate in §2.

Use $s=s_D$ and $R=R_D$ from §2. Fix an integer $L>s(1+Q_D)$ and a threshold $a$ at least both $D$ and $2L+2R$. Choose $J_D$ so large that every sufficiently late interval of $J_D$ rows contains a full consecutive block of $L$ rows with **no** such birth at threshold $a$: divide into disjoint full blocks and use the $o(J)$ estimate with this fixed $a$.

Suppose an interval sequence as above exists. Since the length is fixed, §2 applies eventually at every row of these intervals. Work in the indicated birth-free block. Each linearly short pair of threshold $D$ in the block must already have existed before the block and been circularly short then. Indeed the directed edge lengths for old endpoints never decrease and a new short pair would have been short at birth. Thus there are at most $Q_D$ possible larger endpoints $x$ to track. After the first $s$ rows, each row of breadth at most $D$ puts one of these old $x$ within circular distance $R$ of a top-$s$ label born **in** the block.

For each such $x$ at most one distinct label born in the block can serve this purpose. Two labels would have been within $R$ of $x$ at their respective births; at the later birth the earlier one's distance has increased by at most $L$. The circular distance between the two is then at most $2R+L$, and their label difference at most $L$, giving a forbidden birth at threshold $a$. One label can be among the top $s$ for only $s$ rows. The block therefore contains at most $s+sQ_D<L$ rows of breadth at most $D$, a contradiction.

## 6. Proof of the jump criterion

Take $M$ fixed and $c_M$ as in (5). First choose $D\ge M$ so large that $\tau(D)<c_M/4$. Then choose $J=J_D$ from §5. If (1) failed for this $J$ for every positive $\delta$, there would be a sequence $m\to\infty$ with $b_m\le M$ and
$$
                      \max_{m-J\le i\le m}v_i\epsilon_i\to0.
$$
Each of the $J+1$ offset sequences is quiet. By (5) the marked excess at the final row is at least $c_M$. Use (6) backwards $J$ times, each time with $\eta=c_M/(4J)$, starting at $f_0=1$ and choosing the next fixed $f_{j+1}$ for the preceding row. Since $d_m$ converges, for each $0\le j\le J$ we have
$$
                  \liminf(\Gamma_{f_j}(m-j)-d_{m-j})\ge3c_M/4 .
$$
If the breadth exceeded $D$ infinitely often at any offset, (8) on that subsequence would contradict this. The uniformity of $\tau(D)$ in the fixed number of marks is why $D$ could be chosen **before** $J$ and the $f_j$. All the rows eventually have breadth at most $D$, contradicting §5. This proves (1). $\square$

## 7. Reproduction and scope

The [finite diagnostic](verify.py) checks the guard construction, partial matches, candidate conflicts, two-cut coding and the independent-set inequality. Run with Python 3.9+ and assertions enabled:

~~~bash
set -eo pipefail
python3 -IB verify.py | cmp - replay.txt
~~~

The [expected output](replay.txt) is an exact small-instance diagnostic, not a formal proof of the limits. Directly used row and history sources above have SHA-256 for the individual Markdown files:

* 2361, theorem.md: `c7ba3937da7aa41e569f894dac4476a0fdba5c4ee6f03098c5223a603fa27be1`.
* 1606, density-one.md in the 1602 directory: `7c02a5286e6056ab516ede348b6caa7ae557369a66d137e235f796bdad7d0450`.

The remaining issue is whether arbitrarily late short defects can accompany the exceptional increases allowed by (1). Summability alone is not a proof that they cannot.
