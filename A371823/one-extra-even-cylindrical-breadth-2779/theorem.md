# One extra site at even cylindrical breadth

Let \(t\ge3\), \(N=2t^2\) and \(m=N+1\). A circular permutation has positions \(p_i\in\mathbb Z_m\) for \(0\le i<m\). Its cylindrical breadth is the least \(j-i+\|p_j-p_i\|_m\) over \(i<j\), with \(\|\,\cdot\,\|_m\) the shorter circular distance. Only the position coordinate wraps.

**Theorem.** If the cylindrical breadth is at least \(2t\), deleting the maximum \(N\) and compressing its position leaves cylindrical breadth at least \(2t\). Up to rotation there are exactly \(4(t-1)!\) such words. Each arises from one of the \(2(t-1)!\) minimum words by inserting the maximum in one of the two gaps adjacent to old label \(0\). Reflection is not quotiented. The same statement for \(t=2\) is checked by the accompanying complete nine-site enumeration. We make no statement for an odd breadth threshold, beyond one extra site, or about any greedy pattern-maximizing process.

The new step is the removable maximum, not the known toroidal minimum pattern. We use the minimum cylinder classification [2769][minimum] only to count and prove the converse insertion construction after removability. The proof for \(t\ge3\) is analytic and needs no finite computation.

## 1. Tight windows with one long gap

Put \(r=2t\). In a window of \(r\) consecutive labels, the directed gap between successive position-ordered values \(a,b\) is at least \(r-|a-b|\). The cyclic total variation is at most \(2t^2\): the cut after the \(j\) smallest values is crossed at most \(2\min(j,r-j)\) times, and their sum is \(2t^2\). Each cut crossing count is even. Since the directed gaps sum to \(2t^2+1\), every cut bound is attained, and precisely one gap is one unit larger than its required lower bound; all others attain it. In particular the low and high halves alternate. For a window of \(r-1\) consecutive labels the same count gives total variation at most \(2t^2-2t\), so the directed gap lower bounds must sum to at least \(2t^2\) and by parity the same assertion holds: exactly one slack gap of one unit.

In an \(r\)-window with local low label 0, its two neighbors \(a,b\) are at least \(t\). The directed path via 0 has length at most \(2r-a-b+1\) and must be at least \(r-|a-b|\). Thus \(2\min(a,b)\le r+1\), and one neighbor is \(t\). The gap from 0 to \(t\) is \(t\) or \(t+1\). The reversed window gives the same relation between its largest label and the label \(t\) below it. Starting and ending windows cover all \(i\) with \(0\le i\le N-t\), hence
\[
                    p_{i+t}-p_i\in\{\pm t,\ \pm(t+1)\}\pmod m.        \tag{1}
\]
The first argument covers \(i\le m-r\) and the last covers \(t-1\le i\le m-1-t\).

No positions of \(i\) and \(i+r\) can be adjacent. If they were, they would be in the same gap of their common \((r-1)\)-window. Subtract \(i\) from the labels, so its gap endpoints \(a,b\) are in \(1,\ldots,r-1\). To fit 0 and \(r\), the gap length must be at least \(2r-a-b\) and at least \(a+b\). Yet it is at most \(r-|a-b|+1\). This forces \(|a-b|=1\) and \(a+b=r\), of incompatible parity. Therefore the sign in (1) cannot reverse on one residue chain: reversal would repeat a position or make \(i,i+r\) adjacent. Nor can different chains of residues \(i<j<t\) have opposite signs unless \(j-i=t-1\). Indeed the first \(t\) synchronized differences \(p_{j+at}-p_{i+at}\) have, in one direction, \(t-1\) steps between \(2t\) and \(2t+2\). The sum of those steps is at most \(2t^2-2<m\), and the complementary gap is at most \(2t+1\). One of these differences has cyclic norm at most \(t+1\), whereas breadth requires at least \(2t-(j-i)\). For \(t\ge3\) an intermediate residue rules out the lone exceptional pair of residues having difference \(t-1\). Reflect positions to assume a single positive sign, and rotate so \(p_0=0\).

## 2. The single slack gap moves through the offset order

Write \(p_{i+t}=p_i+t+\epsilon_i\) modulo \(m\), with \(\epsilon_i\in\{0,1\}\), and put \(Q_i=p_i-i\) modulo \(m\). For \(i<j\) in any \(t\)-window in which both have a stride, set \(\delta=j-i\) and \(G=p_j-p_i\bmod m\) in \([0,m)\). Breadth and injectivity give \(G>t+\epsilon_i\) and \(G+t+\epsilon_j<m\). Comparing \(j\) with \(i+t\), and \(i\) with \(j+t\), now gives
\[
        2t+\epsilon_i\ \le\ G-\delta\ \le\ m-2t-\epsilon_j.           \tag{2}
\]
For the left inequality, breadth says \(\|G-t-\epsilon_i\|_m\ge t+\delta\); for the right, \(\|G+t+\epsilon_j\|_m\ge t-\delta\). Consequently the \(t\) cyclically ordered offsets in the window have gaps \(2t\) apart except for a single gap \(2t+1\), and an offset with \(\epsilon_i=1\) must immediately precede that gap. In particular at most one long stride index occurs among any \(t\) consecutive eligible stride indices.

When the \(t\)-window slides from its least label \(i\), its offset \(Q_i\) is replaced by \(Q_i+\epsilon_i\). If it moves, it consumes the sole slack unit from the gap following it and makes the gap preceding it slack instead. It never changes cyclic rank. This rule holds also in the last windows where not every representative has a stride: the moving label \(i\) is the least, and only the left inequality in (2), which needs the stride of \(i\) and not of \(j\), is then needed for each other \(j\). Thus the rule maintains the gap invariant through the final window.

Count the positive moves, or events. Their stride indices run from 0 through \(N-t\), with successive events separated by at least \(t\); there are at most \(2t\). Their source ranks follow the cyclic offset order in reverse. Each residue therefore moves at most twice. Let \(\ell_i\) be the permanent cyclic rank of the offset for the residue of \(i\), with \(\ell_0=0\). Initially
\[
             Q_i=2t\ell_i+b_i,\qquad
 b_i=0\ \text{for }\ell_i<\phi,\quad b_i=1\ \text{for }\ell_i\ge\phi,
\]
for some \(1\le\phi\le t\). The first event, if any, is at rank \(\phi-1\). At later windows write \(Q_i=2t\ell_i+b_i\) with \(b_i\) increased by one for each preceding event on that residue. Its values lie in \(\{0,1,2,3\}\), and these representatives never wrap. Within a window \(b_i\) is nondecreasing in cyclic rank because consecutive gaps are at least \(2t\). For any residue, its \(b_i\) is nondecreasing in the successive labels on that residue. If the stride index of a particular event on a residue is \(e\), seeing the old \(b\) before it means \(i\le e\), and seeing its increment means \(i\ge e+t\), because the labels are congruent modulo \(t\).

Residue 0 cannot move just once: then \(p_N\equiv N+1=0\pmod m\) would repeat \(p_0\). It moves either zero or twice, so \(p_N=N\) or \(1\), respectively. We show that in either case the old positions, after compression, are the baseline
\[
               x_i=(i+2t\ell_i)\bmod N\quad(0\le i<N).                \tag{3}
\]
These numbers form a permutation: each chain modulo \(t\) runs through its whole position residue class with step \(t\) under the modulus \(N\), and rotations by \(2t\ell_i\) preserve these distinct residue classes. Call \(i\) **early** if \(i+2t\ell_i<N\) and **late** otherwise.

## 3. The residue-zero immobile case

Since residue 0 never moves, no other residue can move twice: a full turn through the event order would use 0. More precisely, any initially unit offset would have to wait until after rank 0 moves to make its first event, so all the old \(b_i\) are in \(\{0,1\}\). With \(p_N=N\), compressing leaves old positions unchanged. They are \(x_i+b_i\) for early \(i\), and \(x_i+b_i-1\) for late \(i\). To see these as ordinary integer equalities, a possible early value \(N\) is already occupied by \(p_N\), and a late baseline cannot equal 0 since its residue is nonzero. The old positions form a permutation displacing each baseline by at most one, hence only disjoint adjacent swaps can occur (apply the smallest displaced position argument successively).

A swap would move an early \(i\) with \(b_i=1\) right from \(x\) to \(x+1\), and a late \(j\) with \(b_j=0\) left from \(x+1\) to \(x\). Their baselines imply \(\ell_j>\ell_i\) and \(j-i=1+N-2t(\ell_j-\ell_i)>0\). In a \(t\)-window containing \(i\) take the first representative of residue \(j\) at or after \(i\); it is no later than \(j\). (If \(i\) is within the last \(t-1\) indices, use the final window.) Its \(b\) is at least \(b_i=1\) by the order in cyclic rank, and hence so is \(b_j\). This is impossible. Thus (3) holds after compression.

## 4. The residue-zero twice-moving case

Here \(p_N=1\). For \(i\ne0,N\) the target position before compression is \(x_i+1\); label 0 already occupies its target. Actual positions are \(x_i+b_i\) for early and \(x_i+b_i-1\) for late. Indeed, an additional early wrap would give 0 or 1, both occupied, while a late \(x_i\) lies between 1 and \(N-2t-1\), giving an ordinary integer in the physical range.

If the target positions are not all attained, take the smallest baseline \(x\) where they differ. Since all smaller positions are fixed, its label \(i\) moves right and some later label \(j\) with larger baseline \(y>x\) moves left to \(x+1\). Thus \(p_i>p_j\). We rule out every such right–left inversion.

* **Early \(i\), late \(j\).** Here \(b_i\ge2\), \(b_j\le1\). By their baseline equations \(\ell_i<\ell_j\) and \(j-i=N+y-x-2t(\ell_j-\ell_i)>0\). As in §3, the window order and nondecreasing evolution force \(b_j\ge b_i\).
* **Late \(i\), early \(j\).** Here \(b_i=3\), \(b_j=0\), so \(\ell_i\ge\phi>\ell_j\). The second event of rank \(\ell_i\) and first of rank \(\ell_j\) have numbers \(\phi+2t-\ell_i\) and \(\phi-\ell_j\), respectively, starting at one in reverse cyclic order. The former occurs before label \(i\) is reached, the latter no earlier than label \(j\). From the stride index spacing and post-event step \(t\) we get \(i-j\ge t(2t-\ell_i+\ell_j+1)\). But the baselines give \(i-j=N+x-y-2t(\ell_i-\ell_j)<N-2t(\ell_i-\ell_j)\).
* **Early \(i\), early \(j\).** Here \(b_i\ge2\), \(b_j=0\), so \(\ell_j<\phi\). If \(\ell_i=\ell_j\), then \(i<j\) and \(b\) cannot drop. If \(\ell_i>\ell_j\), again \(i-j=x-y-2t(\ell_i-\ell_j)<0\). The event first raising \(b_i\) to 2 occurs after every first event of the initially zero ranks, including the event for \(\ell_j\). Thus \(i>j\), a contradiction. Finally if \(\ell_i<\ell_j\), both initially have \(b=0\); the relevant event numbers are \(\phi+t-\ell_i\) for the second event of \(i\)'s rank and \(\phi-\ell_j\) for the first event of \(j\)'s rank. For \(d=\ell_j-\ell_i\le t-1\) we get \(i-j\ge t(t+d+1)>2td\), contradicting \(i-j=x-y+2td<2td\).
* **Late \(i\), late \(j\).** Reverse both coordinates: \(i'=N-i,\ p'_{i'}=1-p_i\bmod m\). The resulting word has the same breadth, positive strides and endpoint positions 0 and 1. Since \(Q'_{i'}=2-Q_i\bmod m\), a nonzero rank \(\ell\) becomes \(t-\ell\) and its \(b\) becomes \(3-b\); this order is the reflected cyclic offset order. A late label has nonzero rank and becomes early, with baseline \(N-x\) and physical position \(N+2-p_i\) (neither original position is 0 or 1). The two labels therefore become an excluded early–early right–left inversion.

No deviation is possible. Thus compression again gives the baseline (3).

## 5. Completion and interpretation

In either case (3) is the positive strip formula with the offset ranks \(\ell_i\) permuting \(0,\ldots,t-1\) and depending only on \(i\bmod t\). Its toroidal breadth is at least \(2t\): for a forward cyclic label difference \(0<\delta<2t\), the case \(\delta=t\) gives position distance \(t\); otherwise the difference of offsets has cyclic norm at least \(2t\) and adding \(\delta\) can reduce that norm by at most \(\delta\). Larger cyclic differences already suffice. Reflection does not affect any breadth.

By the [minimum-cylinder classification][minimum] these baseline words and their reflected counterparts give exactly \(2(t-1)!\) rotation-normalized minimum words, and no smaller size. Either gap adjacent to 0 in a minimum word is legal for the new maximum: old positional distances do not shrink, and the new maximum at either gap has positional distance to each old \(i\ne0\) at least the old distance from 0 to \(i\). Use the toroidal inequality for the pair \(0,i\), since the new linear difference \(N-i\) is at least the old cyclic difference. For \(i=0\) the value difference alone suffices. Conversely we proved the maximum must be adjacent to 0; thus there are exactly two children per minimum word. Removing the maximum uniquely recovers the parent, and rotation-normalization \(p_0=0\) is unique.

The known cyclic Manhattan breadth criterion also interprets this as a classification of the circular parents for which every cut is individually \((2t-2)\)-prolific in the ordinary permutation sense. Distinctness is asserted within a cut, not among different cuts. See [Bevan–Homberger–Tenner, Thm. 2.25][bht]. No statement about the optimizing path of OEIS A371822 or A371823 follows.

[minimum]: https://github.com/blakestone-x/math/blob/aee1735e7527683880680b994fc853d54c4f5fc8/A371823/minimum-cylindrical-breadth-and-insertions-2769/theorem.md
[bht]: https://arxiv.org/pdf/1608.06931v3#page=11
