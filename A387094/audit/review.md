# Independent review of the A387094 permutation argument

**12 December 2026 · AI-assisted mathematical review**

**Finding.** I found no unresolved mathematical gap. The argument supports a complete proof proposal for all positive integers in [OEIS A387094](https://oeis.org/A387094). It also works with the stated arbitrary finite initial used set, including sets that could never arise from the original start. This is an internal review. It does not establish priority or formal verification.

## Rule and sources

I checked the [OEIS record](https://github.com/oeis/oeisdata/blob/main/seq/A387/A387094.seq), revision 10, and the linked [PARI program](https://oeis.org/A387094/a387094.gp.txt). The entry describes alternating inequalities and a lower witness. Those conditions alone leave choices. The program supplies the minimizations. It emits 1, 4, 2, tries unused peaks above the current valley in increasing order, then scans unused witnesses below the trial peak in increasing order. Both gcd tests require a common prime factor. The scan starts at the least unseen value so skips no valid lower witness. Emitting a pair restarts the search from its valley. The proof concerns the infinite continuation of this program's finite loop.

For the program I read the retrieved source text and checked it against the [OEIS Git LFS pointer](https://github.com/oeis/oeisdata/blob/main/files/A387/a387094.gp.txt). Restoring a leading newline in place of the extra trailing newline yielded exactly 513 bytes and SHA-256 `a4ceaa775b1b4a12d89f5511aebcf2056d7a71da11197d107df8ab8da02e622e`. The [table pointer](https://github.com/oeis/oeisdata/blob/main/files/A387/b387094.txt) supplies a separate check of both terms and index convention.

[Theorem 1 of Lagarias, Rains and Sloane](https://arxiv.org/pdf/math/0204011) treats the ordinary EKG rule. Their discussion of arbitrary initial segments also concerns a different continuation rule. Neither supplies the alternating theorem used here.

## Attempts to break the proof

1. **Existence and coverage.** At any step choose a prime $t$ larger than all used values. The trial peak $vt$ and witness $t$ are both new, and $v>1$ makes the inequalities strict. Distinct positive values eventually escape every bounded interval, even though the order oscillates. If a multiple $m$ of $q$ never occurs, every peak divisible by $q$ and larger than $m$ forces its immediately following valley into $[2,m]$. Infinitely many such peaks are therefore impossible. The initial set already accounts for 1.

2. **Even values.** If the even peaks were finite, a power $e$ of 2 above the finite initial set and all even peaks would be absent permanently. A valley equal to $e$ needs an even preceding peak larger than $e$. Choose a threshold above $e$ and every value through the last even peak and its associated valley, or just above $e$ and the initial set if there is no even peak. For an even valley $y$ above this threshold the next peak is odd. It cannot equal $y+1$ by coprimality or $y+2$ by parity. The smaller trial $y+2$ shares 2 with $y$ and has witness $e$. Thus $y+2$ occurred earlier. Its size forces it to be an earlier valley above the same threshold. Taking the earliest such valley gives an immediate contradiction.

3. **Returning to an even peak.** With all used even values bounded by $E$, choose a generated valley $w>\max(3E,e)$, its preceding peak $x$, and a prime $q\mid\gcd(x,w)$. The least even multiple $z$ of $q$ above $E$ is absent. If $z<x$ the greedy choice gives $w\le z$. If $z\ge x$ this follows from $w<x$. The bound $z\le E+2q$ forces $q>E$ and $z=2q$. The odd multiple $w\le2q$ is $q$. Hence $2q$ is the least possible peak after $w$ and legal with witness $e$, contradicting the bound $E$. This proves recurrence of even peaks and hence coverage of all even numbers.

4. **Odd primes and quantifiers.** Fix an odd prime $p$ hypothetically dividing finitely many peaks. Choose the absent power $e$ as above. For fixed $p$, the [prime number theorem](https://dlmf.nist.gov/27.2.E3) gives
   $$
   \pi((1+1/p)r)-\pi(r)\sim r/(p\log r).
   $$
   Excluding the upper endpoint costs at most one prime. Thus one fixed integer $B>p$ suffices for every $r>B$, and it may be enlarged past the exceptional values. If $pr$ occurs for a prime $r>B$, choose the earliest occurrence among all such products. It is a valley followed by a peak divisible by $r$ but not $p$, hence at least $(p+1)r$. A prime $s$ in the open interval gives a smaller eligible trial $ps$ with witness $e$. Therefore $ps$ occurred earlier, contradicting the choice. No uniform prime gap bound in $p$ is needed.

5. **Density.** Pair each peak with its *immediately following* valley. Arbitrary later valleys would invalidate this step. For fixed $0<\delta<1$ at most $\delta X$ peaks of size at most $X$ have a paired valley at most $\delta X$. Exponent vectors give $O_B((1+\log X)^{\pi(B)})$ possible smooth peaks. In the remaining case a prime $r>B$ divides the peak and the absent $pr$ bounds its paired valley from above, even when $pr$ exceeds the peak. Thus $r>\delta X/p$ and the cofactor is less than $p/\delta$. The count is at most $(p/\delta)\pi(X)$. First take the upper limit of $H(X)/X$ for fixed $B,\delta$ and only then send $\delta$ to zero.

6. **Order and the contradiction.** Every sufficiently large $y_j=2p(1+B!j)$ is a generated valley preceded by a peak not divisible by $p$. Any shared odd prime would exceed $B$ and give a smaller absent witness $pr\le y_j/2$. Therefore the preceding peak is even. More generally, for two generated pairs $(x,w)$ then $(x',w')$, if $\gcd(x,w')>1$, then $w<w'$. Otherwise $w'<w<x$ was available when $w$ was chosen. Sharing a factor between the two peaks alone would not suffice, as $12,8,10,5$ shows. The progression satisfies the required condition because both the earlier peak and the later valley are even. Its tail is therefore visited in increasing order. At $y_j$, the still unused $y_{j+2}$ is a legal trial peak with witness $y_{j+1}$. The peaks *after* these valleys are distinct, and every $j$ in this tail with $y_{j+2}\le X$ contributes one peak to $H(X)$. Since $D=2pB!$ is fixed this gives $H(X)\ge X/D-O(1)$, contradicting zero density.

The argument applies to each fixed prime. Every initially missing integer greater than 1 has a prime divisor, so the coverage argument proves surjectivity. Greedy exclusion of used values gives uniqueness. The proof uses no ordering or adjacency assumptions about the initial used values beyond the specified current valley.

## Independent diagnostics

Run `python3 -B independent.py | diff -u independent.txt -` with Python 3.10 or newer. This script uses bit sets of integers having a common prime factor. A finite search universe is exact whenever a pair is found, because all smaller peaks and every one of their lower witnesses are in the same universe. An exhaustion raises an error.

The first 10,001 terms reproduce the indexed OEIS table digest and byte count. For every used subset of $[1,12]$ containing 1 and every choice of another used value as current valley, the script generates 16 pairs. All 11,264 starts satisfy the order implication and the bound from two larger unused multiples. I also replayed the manuscript's separate checker and reproduced its output. These finite tests are diagnostics only.
