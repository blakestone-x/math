# Greedy prefixes of partial sums: a permutation theorem and a decimal correction

**Results.** In any fixed integer base $B\ge2$, start with a finite nonempty list of distinct positive integers. At each subsequent step of pre-sum $S$, take the least unused positive integer $a$ whose digits begin the ordinary expansion of $S+a$ (that is, $a$ is a prefix of $S+a$). If this process continues indefinitely, it is a permutation of the positive integers, with
$$a_{n+1}=O(S_n^{2/3}),\qquad a^{-1}(k)=O(k^{3/2}).$$
Constants may depend on the base and seed. No prefix condition is required within the seed.

This proves both conjectures in [Rémy Sigrist's A316993](https://oeis.org/A316993), and distinguishes two readings of [Eric Angelini and Jean-Marc Falcoz's A316918](https://oeis.org/A316918). In decimal the least seed admitting **any** infinite continuation is **60**, not 61. The least seed for which **locally greedy** continuation is infinite is indeed **61**. Both the listed 61 sequence and the literal lexicographically first infinite sequence are permutations. These are prefix rules, not the substring rule of A316994.

## Legal choices and guaranteed continuation

Write $D_j=B^j-1$. For $S>0$, a legal prefix $a$ must leave some number $d\ge1$ of trailing digits, and the exact test is
$$D_d a\le S\le D_d(a+1).$$
Indeed $S+a=B^d a+v$ with $0\le v\le D_d$. Thus $\lfloor S/D_j\rfloor$ is legal when positive, and at an exact division the preceding integer is legal too if positive. Here “legal” ignores previous use.

With $M$ the largest seed term, once $q=\lfloor S/(B-1)\rfloor>\max(M,B-2)$, continuation is guaranteed. The legal prefix $q$ has not occurred: in the seed it is too large, and a later occurrence would already have given a sum at least $Bq>S$, since $S\le (B-1)q+B-2$. The threshold persists. For A316993 the initial 2 forces 1, giving sum 3 beyond the threshold.

## A short proof that relative increments vanish

Suppose that $a_{n+1}/S_n$ does not tend to zero. By the legal test some fixed trailing length recurs infinitely often. Let $d$ be the least such length, and take pre-sums $S\to\infty$ of these $d$-steps. Put
$$D=D_d,\quad F=D_{d+1},\quad G=D_{d+2}.$$
At these steps $a=S/D+O(1)$. Both $x=\lfloor S/F\rfloor$ and $y=\lfloor S/G\rfloor$ are legal and strictly smaller for large $S$, so both were used earlier. Their earlier steps eventually follow the seed and have trailing lengths at least $d$. A length at least $d+1$ for $x$ would already give sum at least $(F+1)x>S$ for large $S$. Likewise $y$ has length at most $d+1$. Hence $x$ had length $d$, and $y$ had length $d$ or $d+1$.

Write $P$ for the pre-sum at $x$. The interval $(P,P+x)$ contains no partial sum. Dividing its endpoints by $S$ gives limits $D/F,(D+1)/F$. If $y$ had length $d+1$ infinitely often, its pre-sum divided by $S$ would tend along that subsequence to $F/G$. This is strictly inside the gap, because
$$0<F^2-DG=B^d(B-1)^2<G.$$
If $y$ had length $d$ infinitely often, apply the same earlier-use argument at $P$ to $z=\lfloor P/F\rfloor$: this was also a $d$-step. The gap at $z$ has scaled endpoints tending to $(D/F)^2,D(D+1)/F^2$. The pre-sum of $y$ divided by $S$ tends to $D/G$, strictly inside this second gap by multiplying the first inequalities by $D/F$. Both alternatives are impossible. Thus $a_{n+1}=o(S_n)$.

If some $k$ never appeared, it could be legal only finitely often, since each such greedy choice consumes a different smaller integer. Yet at the first crossing of $kB^j$ by $S_n+k$ for large $j$, the jump is $o(B^j)$; hence the new $S_n+k$ lies in $[kB^j,(k+1)B^j)$ and begins with $k$. This contradiction proves the permutation assertion.

## Quantitative version

Here are uniform bounds on the same two-gap argument. Set $L=B+1$, $C=8L^6(M+1)$. For a step after the seed with trailing length $d$, use $D,F,G$ as above, $R=F/D$, $H=S/D$. Note $B<R\le L$, $G/F\le L$, and $G/D<R^2$.

**Descent.** If $H>CD$, there is an earlier post-seed step of trailing length $r<d$, with pre-sum $S'$ satisfying
$$H'=S'/D_r\ge H/R^2-2.$$
To see this, form $x,y$ as before. They are at least $H/R^2-1>\max(G,M)$ and at most $H/B<H-1\le a$. Thus they were used earlier, with respective trailing lengths at most $d,d+1$: for example $(F+1)x>S$ since $x>F$ and $S<F(x+1)$. If either length is below $d$ we are done because $H'$ is at least the selected term. Otherwise $x$ has length $d$. At its pre-sum $P$, form $z=\lfloor P/F\rfloor$. We have
$$z\ge D x/F-1\ge H/R^2-2>\max(G,M),\qquad z\le (x+1)/R<x.$$
Again $z$ was already used, with length at most $d$; if it is below $d$ we are done.

Suppose therefore that both $x,z$ have length $d$. Let $Q$ be the pre-sum at $y$, and $U$ the pre-sum at $z$. Compare the following actual triples with their ideal values:
$$
\begin{array}{c|c|c}
\text{length at }y & \text{actual} & \text{ideal}\\ \hline
 d+1 &(P,Q,P+x) & S(D/F,F/G,(D+1)/F)\\
 d &(U,Q,U+z) & (D/F) S(D/F,F/G,(D+1)/F).
\end{array}
$$
In each row each coordinate error is at most $2LD$. Indeed $|P-D S/F|\le D$, $|x-S/F|<1$, and the error for $Q$ is at most $F$ by the legal test and flooring. Also $|U-DP/F|\le D$, $|z-P/F|<1$, so the errors for $U,U+z$ are at most $2D,2D+2$, respectively. In the first ideal row the two gaps are
$$\frac{S}{FG}(F^2-DG),\qquad \frac{S}{FG}(G-(F^2-DG)).$$
Both parenthesized factors are at least $D$, since they are $(D+1)(B-1)^2$ and $(D+1)(2B-1)-1$. Hence both gaps are at least $H/L^3$, and in the second row at least $H/L^4$. This exceeds $4LD$. Thus the actual middle sum lies strictly inside an actual skipped gap, a contradiction proving descent.

Dividing by $D^2$ gives
$$\frac{H}{D^2}\le\frac{H'}{D_r^2}+\frac{2L^2}{D^2},$$
because $R D_r\le D$ for $r<d$ by $D_{d+1}D_{d-1}<D_d^2$ when $d\ge2$. Iterating down strictly decreasing lengths stops at $H\le CD$. As $D_j\ge j$ and $\sum_{j\ge1}j^{-2}<2$, we obtain $H\le K D^2$ with $K=C+4L^2$. Hence $a^3\le H^3\le K S^2$.

For large $k$, take the smallest power $T$ of $B$ with $T\ge8Kk^2$. At the first crossing of $kT$ by $S_n+k$, the jump cubed is at most $K(kT)^2\le T^3/8$. Thus the overshoot is at most $T/2$. If $k$ is unused, it is now legal; as long as it remains unused, the sum of all smaller greedy choices is at most $k(k-1)/2<T/2$, too small to exit the legal interval. Therefore $k$ is selected with resulting sum below $(k+1)T=O(k^3)$. Distinctness gives $S_n\ge n(n+1)/2$, proving the inverse bound.

## The decimal distinction

A316918 asks for the lexicographically first infinite sequence and conjectures that no start below 61 extends forever. The displayed greedy failure for 60 is correct, but the following choices extend:
```
60  6  7  8  9 10  1 11 12 13 15 16 18 20  2 23 25 28 31  3 35 39 43 48 53 59
60 66 73 81 90 100 101 112 124 137 152 168 186 206 208 231 256 284 315 318 353 392 435 483 536 595
```
The second line gives partial sums. At 435, choose **48 instead of 4**. At 595 the threshold holds, since $\lfloor595/9\rfloor=66>60$. All steps before the fork are locally greedy. The complete remaining choices up to the threshold, from sum 435, are
```
 4,48,54,5   stop at 546
48, 4,54,5   stop at 546
48,53, 5     stop at 541
48,53,59     extend forever from 595
```
At each stop only 60 and 5 are legal, both used. This also corrects a minor arithmetic error in the entry's 60 example: $152+16=168$, not 167, so its final sum is 546, not 545. Its locally greedy list still stalls.

No start $s\le59$ can work. While sums stay below 99, an appended $x$ necessarily has one trailing digit, giving a new sum in $[10x,10x+9]$. If $x\le5$, this leaves the sum at most 59. Thus before the first appended value at least 6 the sum is at most 59 by induction. This first value must be 6, leaving at most 65. Consecutive appended values $x,y$ in this part of the process satisfy $10x\le9(y+1)$, so $y\ge x$, hence $y>x$ by distinctness. The next possible values are therefore only 7 and then 8, leaving sums at most 72 and 80. To append 9 would require at least 81. This rules out an infinite continuation.

For start 61 the displayed locally greedy terms through term 28 (value 60) give sum 607, above the threshold. Consequently 61 is minimal for the locally greedy interpretation. For the lexicographic infinite interpretation the prefix through 595 above is forced: all earlier choices were smallest, and all smaller alternatives at the three final decisions die. After that the ordinary greedy rule always extends. Both sequences are therefore eventually greedy, and the theorem applies.

## Sources and checks

The primary OEIS data read for [A316993](https://github.com/oeis/oeisdata/blob/main/seq/A316/A316993.seq) (revision 11) list both infinitude and permutation as conjectures. [A316918](https://github.com/oeis/oeisdata/blob/main/seq/A316/A316918.seq) (revision 9) contains the seed conjecture and greedy example. This addresses those texts, without a priority claim or an assertion of editorial acceptance.

Run `python3 verify_prefix.py` and compare [verification.txt](verification.txt). The program independently uses direct digit tests and exact prefix inequalities, enumerates small decimal starts, checks the fork, compares the listed sequence terms, and tests the two-gap identities. The proof is classical and does not depend on long computations.
