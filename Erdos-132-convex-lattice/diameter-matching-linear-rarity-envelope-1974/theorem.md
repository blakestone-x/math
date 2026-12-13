# A uniform linear rarity envelope from the diameter matching

Let a finite set of $n$ distinct planar sites have largest and second-largest distinct distances $D>1$ and one, respectively. Let $N$ count its unit pairs, $\nu$ be the largest number of **vertex-disjoint** diameter edges, and $R$ the number of distinct positive lengths occurring on at most $n$ unordered pairs each.

**Theorem.** If $N>n$, then
\[
                R>\min\left\{\frac{n-85\nu}{32},
                               \frac{n-68\nu}{224}\right\}.        \tag{1}
\]
For example, under the same richness assumption:
\[
\begin{array}{c|c}
 \text{matching bound}&\text{consequence}\\ \hline
 \nu\le n/88  & R>n/1024\\
 \nu\le n/128 & R>n/512\\
 \nu\le n/544 & R>n/256
\end{array}
\]
This sharpens the [earlier matching transfer (1968)](../linear-matching-linear-rarity-1968/theorem.md), including its small cyclic case. The envelope becomes vacuous at $\nu\ge n/85$; it does not resolve the unrestricted problem. Nor is a linear count claimed here when $N\le n$.

## 1. Rank and chain thresholds

Use $A$ for the diameter endpoints, $B$ for the sites outside $A$ with at least one unit neighbor, and $I$ for the remaining sites. Write $a,b,i$ for their sizes, and $w=a+i=n-b$. A **cut** is a unit edge in $B$. By the [matching support budget (1964)](../diameter-matching-support-budget-1964/theorem.md),
\[
                              w\le5\nu-1.                         \tag{2}
\]
Let $d_0$ count the diameter edges and $L$ the distinct positive lengths. The diameter is rare by the planar diameter bound $d_0\le a$ (also the cyclic count of 1964, with $a=2$ immediate).

Assume (1) fails. Then
\[
             1\le R,\qquad 32R\le n-85\nu,\qquad
             224R\le n-68\nu,\qquad n\ge224.                     \tag{3}
\]
Accounting for at least one occurrence of each rare length, with $d_0$ for the diameter, gives
\[
 (L-R)(n+1)+R-1+d_0\le\binom n2,\qquad
 L\le n/2+R-1+\frac{2-R-d_0}{n+1}.
\]
In particular $L\le n/2+R-1$, and unless $R=d_0=1$ integrality gives
\[
                            L\le n/2+R-3/2.                      \tag{4}
\]

By a chain we mean a list of distinct sites with no three collinear such that for every triple $X,Y,Z$ in order,
$|XZ|>\max(|XY|,|YZ|)$. A chain of size $u$ satisfying
\[
                             17u-16L\ge31                        \tag{5}
\]
is impossible under (3). Indeed, (5) is exactly $u\ge16(L-u+1)+15$, so [1957, Theorem A](../sharp-chain-angular-rigidity-1957/theorem.md) puts all sites on a circle with at most one extra site at its center. From a circle site we get at least $(n-2)/2$ different lengths to the other circle sites. Each has degree at most two on the circle, and only the radius can gain edges incident to the center. Thus $R\ge(n-2)/2-1>n/224$, contradicting (3).

## 2. Two sources of a half-sized chain

**A cut.** The open-side construction of [1953, §3](../general-open-cut-concyclicity-1953/theorem.md) gives a chain of size $\lceil b/2\rceil$ or more. It uses a cut endpoint of cut degree one and the larger open side, without any population hypothesis.

**No cut and a forest.** Assign each site of $B$ to one active unit neighbor. The [block lemma of 1968, §§2–3](../linear-matching-linear-rarity-1968/theorem.md) applies: all sites assigned to one contiguous block of $A$ with no diameter edge inside that block form a chain. A diameter forest allows the active cyclic order to be split into two such blocks, by a simultaneous jump in the lifted diameter list (two singletons for $a=2$). Use the larger assignment class to get a chain of size at least $\lceil b/2\rceil$.

In either situation $2u\ge n-5\nu+1$ by (2). Under (4),
\[
 17u-16L\ge \frac{n-85\nu-32R}{2}+\frac{65}{2}>31.
\]
In the exceptional case $R=d_0=1$, we have $\nu=1$; even the weaker estimate $L\le n/2$ gives $17u-16L\ge n/2-34>31$. These contradictions leave only the no-cut case with a cycle.

## 3. The cycle: lose just one support group

By [1964, §§1–3](../diameter-matching-support-budget-1964/theorem.md), deleting every strictly intermediate diameter mate in a pivot's fan leaves a connected cycle on $h\ge3$ vertices in this case. Indeed a simultaneous jump would give a forest, and with no simultaneous jumps the connected pruned graph has degree two everywhere. Every deleted vertex was a leaf. Each surviving vertex keeps its two **extreme** mates. Also the first inequality in §2 of 1964, with $h$ equal to its pruned size, gives $N-b\le2h$. Hence
\[
            h\le 2\nu+1,\qquad h\le a\le w\le2h-1,\qquad
                               i\le h-1.                          \tag{6}
\]
The first bound uses the matching of size $\lfloor h/2\rfloor$ on the cycle.

Assign each site of $B$ to one active unit neighbor. No deleted vertex can receive any assignment. In fact all rays to other sites at its pivot lie in the open semicircle about a diameter mate by the diameter disk inequality. The diameter mates are in fan order on that semicircle, since all active sites are strictly convex. A point of $B$ sees an intermediate mate at strictly smaller distance than at least one extreme mate: compare absolute angular differences at the pivot, the two mate radii being equal. Its distances to all active vertices are at most one.

Choose a cycle vertex $V$ having at most $b/h$ assignments and a cycle neighbor $T$. Each open arc of the **original** active polygon between $V$ and $T$ contains no diameter pair, because every disjoint diameter crosses $VT$. Since $V$ is an extreme in the original diameter fan of $T$, all the other mates of $T$ are on the same one of those open arcs. Append $T$ to the other arc. This creates no diameter inside the enlarged block, and it is contiguous in the original active order, a singleton if that arc was empty. The second block is the unchanged open arc containing the other mates. We have partitioned $A\setminus\{V\}$ into two independent contiguous blocks. The block lemma is applied **afresh** to these two blocks with their own endpoints, not by inserting new sites into an earlier chain.

Only the assignments to $V$ were discarded. We therefore have a chain satisfying
\[
 2u\ge (n-w)(1-1/h),\qquad
 w(1-1/h)\le 4\nu-(1-1/h),                                      \tag{7}
\]
the last inequality from $w\le2h-1$ and $2(h-1)\le4\nu$.

Set $\eta=1-68\nu/n$; by (3), $0<\eta<1$. Suppose first that
\[
                              h\eta\ge119/6 .
\]
Then $h\ge20$ and $17/h\le(6/7)\eta$. As (4) holds in the cycle case, (7) gives
\[
 17u-16L \ \ge\
 \frac{n\eta-32R-17n/h}{2}+24+\frac{17}{2}(1-1/h)>31 .
\]
Indeed $32R\le n\eta/7$ by (3), so the numerator is nonnegative. This contradicts (5)'s impossibility.

## 4. The cycle: count all short-prefix ranks needed

Now $h\eta<119/6$. For the $j$-th largest distinct length $d$ strictly below one, whenever it exists, let $\mu(d)$ count its unordered pairs. We claim
\[
                          \mu(d)\le9hj+16\nu .                   \tag{8}
\]
For pairs not meeting $I$, use [1970, §§1–3](../no-unit-cut-linear-rank-rarity-1970/theorem.md): the pairs in $B$ cost at most $2j(t+2r)$, with $t$ the number of used supports and $r$ the number of diameters between them; those in $A$ or from $A$ to $B$ cost at most $3a$. This applies to the actual assigned groups under the no-cut hypothesis. All used supports belong to the cycle by §3, so $t,r\le h$.

To count the remaining pairs, divide $I$ into $I_+$, the sites with at least one incident length strictly above $d$, and $I_-$, the rest. From a pin in $I$ there are at most $3j+4$ targets at $d$ in $A\cup B\cup I_+$ by the [pinned rank theorem (1912)](../sharp-pinned-rank-degree-1912/theorem.md), since there are $j+1$ globally larger lengths. Charge each $I$ to $A\cup B$ edge to the $I$ pin, each $I_-$ to $I_+$ edge to the $I_-$ pin, and each $I_+$ to $I_+$ edge to one of its ends by a fixed ordering. Thus every charged target is eligible, and every such edge is charged once. Within $I_-$ all lengths are at most $d$, so its $d$-pairs cost at most $|I_-|$ by the planar diameter bound (zero if none). This gives a total debit for pairs meeting $I$ of at most $(3j+5)i$.

Using (6) we obtain
\[
 \begin{aligned}
 \mu(d)&\le6hj+3a+(3j+5)i\\
       &\le 6hj+3(2h-1)+(3j+2)(h-1)\\
       &=9hj+8h-3j-5\le9hj+16\nu ,
 \end{aligned}
\]
because $j\ge1$. This proves (8).

All the first $R$ subunit ranks exist. Indeed (3) and $h\eta<119/6$ give $n/h\ge224R/(h\eta)>11R$. Some assigned group has at least $b/h$ sites. They are in an open semicircle on their unit circle, with all mutual distances below one. Pinning the first yields at least
\[
                    b/h-1\ge n/h-3>11R-3\ge R
\]
different such lengths. Now for $1\le j\le R$,
\[
 \frac{\mu(d)}{n}\le\frac{9h\eta}{224}+\frac{16\nu}{n}
     <\frac{9\cdot119}{6\cdot224}+\frac{16}{85}
     =\frac{5359}{5440}<1 .
\]
These $R$ subunit ranks and the diameter give at least $R+1$ rare lengths, the final contradiction.

**Checks and limitations.** Run **python3 -IB verify.py** and compare **replay.txt**. The finite diagnostics check the cyclic deletion and block extension on small crossing edge systems, the orientation of the pin debit, and the scalar comparisons. They are not a substitute for the geometric proofs. No optimality, external peer review or formal verification claim is made.
