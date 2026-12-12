# Exactly which decimal starts admit an infinite prefix sequence?

[OEIS A316918](https://oeis.org/A316918), by Eric Angelini and Jean-Marc Falcoz, asks about a sequence of distinct positive integers in which every partial sum starts with the digits of its latest term. Its [revision 9](https://github.com/oeis/oeisdata/blob/main/seq/A316/A316918.seq) gives a greedy example and asks whether a start below 61 can extend forever. Here we classify **all** single-term starts, distinguishing existence from local greed. This extends the [seed-60 correction](../A316993/prefix.md#the-decimal-distinction).

**Decimal classification.** Write $s$ for the first term.

* Some infinite continuation exists exactly for $60,61,62,63$ and every $s\ge66$.
* The rule “append the least currently admissible unused positive integer” continues forever except for precisely 86 starts: $1$ through $60$ and
  ```
  64 65 68 70 144 145 150 156 157 158 159 164 168
  368 369 415 425 446 450 468 478 479 637 901 922 1022
  ```

Thus there are exactly 25 starts for which an infinite continuation exists but local greed stalls. In particular, 61 is the least successful locally greedy start, not the least start admitting an infinite extension. This is not a claim that every choice from a viable start succeeds.

## Why only finitely many seeds need checking

In an integer base $B\ge2$, at current sum $S>0$, a positive $x$ satisfies the prefix condition precisely when, for some number $d\ge1$ of trailing digits,
$$
(B^d-1)x\le S\le (B^d-1)(x+1).
$$
Indeed $S+x=B^d x+v$ with $0\le v\le B^d-1$. The upper endpoint is inclusive. The integer $\lfloor S/(B^d-1)\rfloor$ works when positive; at exact division its positive predecessor works too.

Let $q=\lfloor S/(B-1)\rfloor$. If $q\ge B-1$, then $Bq>S$ since $S=(B-1)q+u$ with $0\le u\le B-2$. Thus $q$ could not have been appended previously: that would already have given a partial sum at least $Bq$. Only $q=s$ can obstruct using $q$. In particular once $q>\max(s,B-2)$ **no subsequent legal path can stall**, since $q$ is nondecreasing.

**All-base bounds.** Set $F=B^2-1$.

1. Every $s\ge F$ admits an infinite continuation.
2. From every $s\ge(B+1)F$, no legal path can stall, including the greedy one.

For (1), append $q$ whenever possible. Here $q\ge B+1$ from the start. If $q=s$, use $y=\lfloor S/F\rfloor$ instead. Since $(B-1)s\le S<(B-1)(s+1)$,
$$
B-1\le\left\lfloor\frac{s}{B+1}\right\rfloor\le y,
\qquad
y<\frac{s+1}{B+1}\le\frac{s}{B-1}-1.
$$
The final inequality follows from $2s/F\ge2>1+1/(B+1)$. Consequently $(B-1)(y+1)<s$: this term is smaller than the seed and could never have been appended with one trailing digit, as every pre-sum is at least $s$. Every earlier term after the seed under this strategy had one trailing digit. This available two-digit-suffix choice increases $S$ by at least $B-1$, so the next quotient exceeds $s$ and no further exception is needed.

For (2), the same reasoning at any state with $q=s$ gives $y\ge F$ because $s\ge(B+1)F$. Now $S=Fy+v$, $0\le v<F$, so $B^2 y>S$ even at $y=F$. This rules out any earlier use of $y$ with **two or more** trailing digits. The one-digit and seed exclusions were independent of the strategy. Hence $y$ is available even on an arbitrary legal path. This proves both bounds, which are sufficient, not asserted sharp.

## Finite part of the proof

For $B=10$, the cutoffs are 99 and 1089. Stop a successful search as soon as $S\ge9(\max(s,8)+1)$ by the non-stalling test above. Before that point sums increase strictly, so each search is finite. The [verifier](verify_seeds.py) constructs the complete choice table for $1\le S\le9800$ by comparing decimal strings for every $1\le x\le\lfloor S/9\rfloor$ (larger $x$ cannot work). It independently compares every row with the interval formula, then removes used terms at each step. The table covers the full range since $9(1088+1)-1=9800$.

* **Local greed.** For $1\le s\le1088$ take the least unused choice until safety or failure. Exactly 1,002 starts reach safety; the remaining 86 are listed above.
* **Existence.** For $s=1,\dots,59$ and $s=64,65$ enumerate every legal history from the seed. All 66 leaves in 149 nodes are dead ends, with largest sum 80. In particular, 64 forces 7, then stalls; 65 forces 7 and 8, then stalls. For the other 37 starts below 99 use the least choice, except that for $60,68,70$ use the largest choice. Every one reaches safety. For those three exceptions the sums reached are respectively 582, 655 and 671. These are existence witnesses, not assertions of lexicographic minimality.

Replay with `python3 verify_seeds.py` and compare [the recorded output](seeds_verification.txt). The decimal results use finite exhaustive computation together with the two analytic bounds. The boundary checks for other bases are supplementary, not the proof of the general bounds.
