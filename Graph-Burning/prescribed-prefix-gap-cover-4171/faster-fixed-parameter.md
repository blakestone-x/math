# Faster exact burning gap cover, even with missing radii

Given demands \(g_1,\dots,g_b>0\), a nonnegative binary integer \(m\), and a list of \(h\) distinct deleted indices in \([1,m]\), the remaining capacities are the odd numbers \(2j-1\) for nondeleted \(1\le j\le m\). Each can be given to one demand or left unused. The question is whether every demand can be met or exceeded.

**Theorem.** Put \(p=b+h\). This problem can be decided in \(2^{O(p\log(p+1))}\operatorname{poly}(N)\) time, where \(N\) is the binary input length. In polynomial time it reduces to an equivalent instance of the same numerical problem of \(O(1+p\log(p+1))\) bits. In particular, when no indices are deleted, these bounds improve the [previous \(2^{O(b^2)}\) decision bound and \(O(1+b^2)\) compression](fixed-parameter.md). They give the same improvements for the numerical reduction of [legal prescribed-prefix burning on paths and cycles](theorem.md), with no online reveal-width or explicit graph-vertex compression claim.

## Exact packing despite a bounded number of holes

If at most \(b\ge1\) nonempty bins each have length at least
\[
L_0=10^4((h_0+3b)^2+1)
\]
and their sum is exactly the mass remaining after *any* \(h_0\) deletions, they can be partitioned exactly. The empty and single-bin cases follow by conservation.

Use the packing lemma from [the previous algorithm](fixed-parameter.md), with the following change to its initial peeling argument. If the current maximum index \(j>L_0\), then holes below it remove at most \(h_0(2j-1)\) mass and all earlier peel moves have larger indices. Thus a largest bin has size at least \((j^2-2h_0j)/b\), so it stays at least \(L_0\) after taking \(2j-1\): \(j\ge 4b+2h_0\) gives the lower bound \(2j+1\). Repeat until \(j\le L_0\). In each bin except the last, take the largest tile while its unfilled size \(g>3j\). At the stop \(j\le g\le3j\); the previous largest-tile move, if any, left \(g\) greater than the old maximum index, and a fresh bin starts at \(g\ge L_0\).

At each repair the untouched final bin implies \(j\ge\sqrt{L_0}\). The number of holes is at most \(h_0+3b<0.01j\), as each earlier repair uses at most three. If \(g\) is odd use one available odd length in \([j/8,j/4]\) (at least \(j/16-1\) options before holes). For the remaining even \(R\in[3j/4,3j]\), use a pair of distinct indices in \([\lceil j/16\rceil,j]\) with sum \(R/2+1\). There are at least \(j/8-2\) pairwise disjoint choices, by intersecting that interval with its reflection and removing the possible diagonal. The holes and optional odd tile cannot destroy every pair. Fill the last bin with the rest.

## Decision algorithm

We may use **any upper bound** \(P\ge b+h\) in the analysis below; the algorithm takes \(P=p\). If \(b=0\), accept. Write \(W\) for surviving capacity mass minus total demand and reject if \(W<0\). Let
\[
H=4096P,\qquad L=2^{26}P^2.
\]
If \(m<L\), use clipped-residual DP on all gaps, processing only the surviving capacities. Every demand is at most \(m^2=O(P^4)\) after the mass check. The DP has \(O(P^4)^b\) states per layer and \(O(P^2)\) layers.

Now assume \(m\ge L\). Call demands below \(H\) tiny, those in \([H,L)\) medium, and the rest large. Let \(D\) and \(M\) be the sum and largest value of the tiny demands (zero if none).

- If \(W\ge P^2\), give each tiny demand the smallest unused surviving odd tile meeting it. At step \(i\), the overrun is at most \(2i-1+2h\); there are at most \(h+i-1\) exclusions among smallest candidates and the needed capacities are far below \(2m-1\). The total overrun is at most \(b^2+2bh\le P^2\).
- If \(0\le W<P^2\), test whether the tiny demands can all be covered with total overrun at most \(W\). Only surviving odd capacities at most \(M+W\) can be used for these demands in such an assignment. Use the exact assigned-sum DP from the previous algorithm, ignoring deleted capacities, pruning each coordinate above its demand plus \(W\). The test is necessary for any overall yes answer. Every coordinate and the number of layers are \(O(P^2)\).

In both cases any accepted tiny assignment removes mass at most \(D+P^2\le4097P^2\), hence at most \(65P\) capacities: even with deletions the sum of any \(q\) distinct odd capacities is at least \(q^2\).

Now fill each medium demand \(g\) **exactly**, using at most three available tiles. If it is odd choose an available odd tile in \([g/8,g/4]\) (at least \(g/16-1\) candidates). In either parity the remaining even demand \(R\) lies in \([3g/4,g]\). There are \(\lfloor R/4\rfloor\) pairs of distinct positive odd numbers summing to \(R\); the candidate pairs are pairwise disjoint in their tile values. Every candidate tile is at most \(g < L\le m\), so it is in the original capacity pool. The original holes and the tiles spent on tiny and earlier medium demands exclude at most \(h+65P+3b\le69P\) choices, plus possibly one more for the odd tile just placed. Both odd and pair counts exceed \(69P+1\) since \(g\ge4096P\).

Finally at most \(69P\) tiles are missing. If there are any large demands, add the remaining slack to one, so their sum equals the surviving mass. The lemma applies with \(h_0\le69P\) since \(10^4((69P+3b)^2+1)\le L\). If there are no large demands, nothing remains to cover. This proves sufficiency even for an arbitrary feasible tiny assignment. In the huge-horizon branch, the bounded coordinates of the tiny DP are the only exponential computation and there is no need to enumerate the medium or large assignments to decide. The stated time bound holds in both branches.

## Compression

Return a constant-size answer instance for \(b=0\), \(W<0\), or \(m\ge L\) with \(W\ge P^2\). For \(m<L\) with nonnegative slack, keep the instance: all demands are at most \(m^2\) and all hole indices are at most \(m\), hence \(O(1+P\log(P+1))\) bits.

In the remaining branch \(m\ge L\), \(0\le W<P^2\); the original has at least one large demand. Otherwise its demand sum is less than \(bL\), while capacity mass is at least \(m^2-2mh\ge L^2-2Lh>bL+P^2\). Use new horizon \(L\). Retain only the tiny demands and the deleted indices whose capacities are at most \(M+W\). Write \(E'\) for the mass of these retained holes and add one demand
\[
g'=L^2-E'-D-W.
\]
The retained holes lie in the new pool and \(g'\ge L\), since \(E'\le P(M+W)\le P(4096P+P^2)\), \(D\le4096P^2\), and \(W<P^2\). The new input has at most \(b\) demands and \(h\) holes. Use the original \(P\) solely to compare both inputs with the huge-horizon criterion: both have exactly the same \(P\)-tiny demands, slack and usable low capacities. Thus both have the same answer. The compressed input has the promised length and its solver need not know the original \(P\).

## Prior work and scope

The graph-theoretic reduction, hardness, and previous fixed-parameter result are in the [prefix-completion packet](theorem.md). [Tan and Teh](https://dmtcs.episciences.org/articles/13943) address sufficiently long bins without deleted capacities. [Kobayashi and Otachi](https://doi.org/10.1007/s00453-022-00962-8) study other graph-burning parameterizations, including a maximum-leaf-number algorithm which guesses certain used radii and performs a path-cover DP on the remaining radii (Theorem 4.2). The numerical theorem here allows a bounded number of arbitrary deleted radii; it does not remove the cost of guessing those radii in their algorithm. The new idea is a polynomial-size range of medium demands that are large enough for many disjoint exact repairs and small enough that their entire repair pools exist. In contrast to the prior exponential cutoff scan, medium demands never need any DP coordinate.

## Audit and reproduction

An independent internal audit checked both slack regimes, arbitrary missing indices, and the reuse of the original parameter bound in the compression proof. Run `node faster-fixed-parameter-check.cjs`: it passed 27,122 exact small cases with deletion sets, 180 forty-digit-horizon tests against an independent small-assignment check, and 585 medium-repair checks. These are sanity checks, not proof dependencies or external peer review.
