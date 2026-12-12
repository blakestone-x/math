# Finite interpolation and uncountable sets of normalized Gray–Fibonacci limits

**12 December 2026 · Companion to the [ratio paper](README.md)**

For either recurrence, start with any two positive integers. Divide each term $x_n$ by the least power of two strictly larger than it, writing

$$
 w_n=2^{-\ell_n}x_n,\qquad s_n=x_{n+1}/x_n.
$$

**Theorem.** For every positive integer $h$ and every residue class modulo $h$, the accumulation set of the $w_n$ on that class has cardinality continuum. More precisely, for each $\varepsilon>0$ there are $\eta>0$ and $N,L$ such that in any block of at least $L$ consecutive indices from that progression, all at least $N$, fewer than an $\varepsilon$ fraction of the $w_n$ lie in any one interval of radius $\eta$. The constants can be chosen uniformly in the seeds, residue class and recurrence.

**Ratio restriction.** The same frequency conclusion holds for $s_n$ in a neighborhood of each fixed positive rational $r$ with $\nu_2(r)\notin\{-1,0\}$. For example it applies at $7/4$ and $9/4$. Both frequency estimates below have explicit constants. This leaves open whether the *ratio* accumulation sets are uncountable. The first theorem concerns normalization by bit length, which is different from division by the preceding term.

## 1. Finite differences

Use the trajectories of Sections 1–2 of the [ratio paper](README.md). A row consists of a binary word $f_i$ starting with $10$. Its Gray word $e_i$ is formed by XOR of each bit with its predecessor, starting with a zero predecessor. The values after the binary point are $V_i,U_i$ respectively. At each time,

$$
 4V_{i+2}=U_i+2U_{i+1}. \tag{1}
$$

We use the bit growth law, impossibility of a periodic trajectory and the [finite prefix obstruction](effective.md). In particular, in any one trajectory an ordered pair of consecutive row words **never repeats**. A repetition would let us repeat the intervening block forever, since (1) is a condition on three consecutive rows.

Consider two finite segments satisfying (1) internally in which corresponding rows agree from some digit onward. Write $\Delta$ for their differences. If a row differs, let $j$ be the last digit at which it differs. The last difference in the Gray word then occurs at $j+1$. Thus both numerical differences are nonzero dyadic rationals, and

$$
 t_i:=\nu_2(\Delta V_i)=-j,\qquad
 \nu_2(\Delta U_i)=t_i-1. \tag{2}
$$

This works for either expansion of a dyadic value because only rows with identical tails are compared. A row with zero numerical difference in either coordinate has identical words.

For two adjacent differing rows, put $a_i=t_{i+1}-t_i$. When $a_i\ne-1$, the two summands on the right of the difference of (1) have unequal valuations. Consequently the next row also differs, with

$$
 a_{i+1}=
 \begin{cases}
 -2,&a_i\le-2,\\
 -3-a_i,&a_i\ge0.
 \end{cases} \tag{3}
$$

If instead row zero agrees and row one differs, (1) gives $t_2=t_1-2$, and all later steps decrease by two. If the first two rows agree then all rows agree, by (1) and the identical tails.

## 2. Only finitely many ways to fill between fixed endpoints

**Lemma.** For fixed binary words at times $0,p$, $p\ge1$, at most $16^{p-1}$ segments of words on $0,\ldots,p$ satisfy (1) and the endpoint requirements.

At depth $m$, write $F_i,E_i$ for the integers formed by the first $m$ digits of each row and its Gray word. Record the last input digit of each internal row and the carries

$$
 C_i=4F_{i+2}-E_i-2E_{i+1},\qquad 0\le i\le p-2.
$$

These carries are integers between $-4$ and $3$ by (1). There are at most $16^{p-1}$ records. If two segments have identical records, take the prefixes of the first and append the corresponding tails of the second. The input digits at the join agree, including at the two fixed endpoints, so the Gray tails match the second segment. The carries at the join are identical, so (1) holds in the spliced segment.

Compare this splice with the second segment. All corresponding tails agree and both endpoint words agree. By Section 1 a difference at row one would propagate to row $p$, which is impossible. Thus their prefixes must have agreed everywhere. Each record therefore identifies at most one prefix array at its depth.

**Prefix version.** It suffices to fix the two endpoint prefixes at depth $m$. The same splice then has exactly the endpoints of the second segment because those prefixes agree. No infinite extension is required to test this assertion on finite arrays whose carries lie in the indicated range. Indeed, subtract corresponding prefix arrays with equal carries and equal boundary digits and append zero tails to both. The differences satisfy (1) exactly. Extending the Gray rule past depth $m$ gives identical extra digits in both arrays in each row, since the last digits agree. Hence the argument with (2) still applies. Any finite set of distinct segments can be distinguished at a single sufficiently large depth. This proves the lemma, including the immediate case $p=1$.

Each prescribed **numerical** value in either coordinate has at most two input words, because binary evaluation is at most two-to-one and Gray coding is a bijection on words. Thus at most $4\cdot16^{p-1}$ segments have a prescribed common numerical value at both endpoints. Along any trajectory each such segment occurs at most once, since a pair of consecutive words cannot repeat.

## 3. A restriction on rational ratios

Fix $r$ as in the ratio restriction, and write $r/2=A/B$ in positive integers. Put $W=V$ or $U$. Consider segments on times $0,\ldots,p+1$ satisfying (1) and

$$
 BW_1=AW_0,\qquad BW_{p+1}=AW_p. \tag{4}
$$

There are at most $2^{p+2}8^p(A+B+1)^2$ such segments. To prove this, record the last input bits of all rows, the $p$ carries from (1), and the two extra prefix carries from (4). The latter are $BP_{i+1}-AP_i$ for $i=0,p$, using $P_i=F_i$ or $E_i$ according to the chosen coordinate. Each lies in $[-B,A]$.

Equality of records again allows splicing, preserving (1) and (4). If a prefix differs, compare the splice with the second segment as before. By (4) both initial rows must differ, since agreement in one gives agreement in both. Then $a_0=\nu_2(A/B)=\nu_2(r)-1$ by (2). By assumption $a_0$ is neither $-1$ nor $-2$. Equation (3) implies all rows differ, with $a_p\ne a_0$ for every $p\ge1$. This contradicts the second equality of (4). Here too the argument works with just equality of the recorded bits and carries. After appending zero tails the differences satisfy both (1) and (4) exactly. The same prefix-count argument proves the claimed bound. Thus each trajectory has only boundedly many pairs at distance $p$ with both ratios $2W_{i+1}/W_i$ exactly $r$.

## 4. From exact coincidences to a uniform frequency estimate

The constants that follow are very large. Fix $h\ge1$, $0<\varepsilon\le1$ and set

$$
 D_p=\begin{cases}
 4\cdot16^{p-1},&\text{normalized terms},\\
 2^{p+2}8^p(A+B+1)^2,&\text{ratios near }r.
 \end{cases}
$$

Choose $k$ with $1/k<\varepsilon/4$. Take $M\ge2$ large enough that

$$
 \lceil M/k\rceil+\sum_{j=1}^{k-1}D_{jh}<\varepsilon M/2.
$$

Put $S=2+16^{Mh}$, $N=S+6$, $L=1+\lceil 2M/\varepsilon\rceil$. Use radius $\eta=2^{-S-2}$ for normalized terms and $\eta=2^{-S-2}/B$ for ratios.

Consider any block of $M$ samples taken $h$ steps apart starting at $n\ge N$. Work with the actual normalized terms of the two coupled recurrences, again calling them $U_i,V_i$. All rows involved have more than $S$ bits, and (1) holds. At depth $S$, no pair of consecutive input prefixes can repeat at two starting indices in this block. Indeed, the [finite prefix obstruction](effective.md) needs only $2+16^q$ bits at lag $q\le Mh$.

For normalized terms in an interval of radius $\eta$, at most two depth-$S$ prefixes occur. This also bounds the number of input prefixes if the observed coordinate is $U$, since Gray coding is bijective on equal-length prefixes. By the prefix version of Section 2, for each lag $p$ there are at most $D_p$ prefix segments joining two such visits, and each occurs at most once in the block.

For ratios, a visit means $|2W_{i+1}/W_i-r|\le\eta$. Hence

$$
 2^S|BW_{i+1}-AW_i|\le 2^S B\eta/2<1.
$$

The extra prefix carry $BP_{i+1}-AP_i$ is therefore strictly between $-B-1$ and $A+1$. Being integral, it is in $[-B,A]$. Section 3 again bounds the number of visit pairs at lag $p$ by $D_p$.

Divide the $M$ samples into consecutive groups of $k$ with a possible final short group. Every visit after the first in a group gives a distinct pair of visits at lag $jh$ for some $1\le j<k$. Thus their total number, including first visits, is at most the displayed bound, less than $\varepsilon M/2$. Partition longer blocks into groups of $M$ with a remainder shorter than $M$. The choice of $L$ proves the frequency assertion.

For any fixed progression the accumulation set of its normalized terms is nonempty and compact in $[1/2,1]$. Suppose that it were countable, and enumerate its elements as $y_j$, starting at $j=1$. Around each $y_j$ choose an open interval using the frequency estimate with $\varepsilon=2^{-j-1}$. Finitely many of these intervals cover the accumulation set. Their union must contain all sufficiently late terms in the progression, by compactness. Take a block late and long enough for all finitely many frequency estimates. At most half of its terms can lie in the union, a contradiction.

Every uncountable compact subset of the real line contains a Cantor set. Indeed, delete the union of all rational open intervals meeting the set in only countably many points. This removes only countably many points. Every neighborhood of a remaining point contains uncountably many remaining points. Choosing recursively two disjoint closed subintervals of shrinking diameters, each containing a remaining point in its interior, gives the required Cantor set. This proves the cardinality assertion.

## Scope and checks

The [finite diagnostics](interpolation.py) check the difference valuations, splice records and propagation for exact dyadic segments. [Expected output](interpolation.txt). The interpolation and frequency proofs do not rely on computation. The procedure for nearby ratios has a specific limitation. At the two excluded rational valuations the difference rule permits the same valuation difference to recur. For irrational centers the two finite integer carries in (4) are unavailable. Neither obstacle occurs for fixed normalized endpoint values.
