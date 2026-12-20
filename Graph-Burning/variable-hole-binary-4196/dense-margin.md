# A sharp linear endpoint margin for dense fixed-cardinality subset sums

Let \(A=[1,n]\setminus B\), \(h=|B|\), \(H=\max(h,2)\), and \(m=n-h\). Let \(L_q,U_q\) be the sums of the \(q\) smallest and largest entries, respectively. If \(n\ge128H\), then for each \(2\le q\le m-2\) every integer in \([L_q+66H,U_q-66H]\) is the sum of \(q\) distinct entries of \(A\). The dependence on \(h\) is optimal in order even for arbitrarily large \(n/h\).

This improves the dense \(O(h\log(h+2))\) margin of [batch 4195](../central-restricted-sums-4195/theorem.md); its unrestricted \(O(h^2)\) margin and its \(q=1,m-1\) obstruction are unchanged. No priority claim is made. [Károlyi](https://ir.cwi.nl/pub/13654/) obtains long intervals at balanced cardinalities for much weaker density. [Lev](https://www.sciencedirect.com/science/article/pii/S0012365X9880006X) gives near-endpoint margins for unrestricted cardinality.

## Two elementary observations

From the smallest to the largest \(k\)-subset of an ordered set, successively increase one selected rank by one, without collisions. The step in the sum is at most the largest adjacent entry gap. This uses one step per unit of total rank increase and also covers \(k=0\). In an integer interval of width \(v\) entries with \(d\) deleted values, the sums of two distinct surviving values contain the translate of \([2d+3,2v-2d-1]\) by twice the interval's location parameter (so that location zero gives \([1,v]\)). Indeed, every sum in that range originally has at least \(d+1\) representations by distinct unordered pairs, by \(\lfloor (z-1)/2\rfloor\) on the lower half and reflection on the upper half. The pairs for one sum are disjoint, so not all can be hit by \(d\) deletions.

## Small selection count

Complementing reduces to \(q\le m/2\). If \(q<32H\), choose \(q-2\) elements \(F\), then choose a distinct pair from the remaining elements. With \(d=h+q-2\), the resulting sums contain \(\sum F+[2d+3,2n-2d-1]\). Along the rank walk of \(F\) these full intervals are contiguous in union: step at most \(h+1\), interval width \(2n-4d-4\ge h\) since \(d<33H\) and \(n\ge128H\). If \(L_{q-2},U_{q-2}\) are the two extreme sums for \(F\), then \(L_q-L_{q-2}\ge3\), \(U_q-U_{q-2}\le2n-1\). The union misses at most \(2d<66H\) from each extreme.

## Reserve a window and use only two of its entries

Now \(32H\le q\le m/2\), let \(W=8H\), and reserve the \(W\) integer positions immediately after the \(q\)th surviving entry \(a_q\). They all exist since \(n-a_q\ge m-q\ge(n-h)/2>W\). If \(d\le h\) holes occur inside the window, the two-entry sums contain the full translated interval \(J=2a_q+[2d+3,2W-2d-1]\). Its width is at least \(12H-4\ge W+h\). Outside the window there are at least \(m-W\ge q-2\) surviving entries and the maximum adjacent gap is at most \(W+h+1\); this follows by counting missing entries between neighbors. Walk the outside \((q-2)\)-subsets from first to last and translate \(J\) by their sums. They give a single full interval \([L^-,U^-]\) of attainable sums.

At the bottom, keep the first \(q-2\) originally surviving entries; none is in the window. Replacing the last two of the first \(q\) by the pair at the lower end of \(J\) costs at most \(2W+h+1\le18H\), since \(a_q-a_{q-1}\le h+1\). Thus \(L^-\le L_q+18H\). At the top, start from the largest \(q\) original entries and insist on exactly the pair giving the upper end of \(J\) inside the window. If \(k\) of those original entries were in the window, first remove them, add this pair, and balance the count outside. After canceling overlapped changes, there are at most \(\max(k,2)\le W\) replacements, each costing at most \(n-1\). Balancing is possible since \(0\le q-2\le m-W\), and the outside set has at least \(m-W\) entries. Thus \(U^-\ge U_q-Wn\).

Reflect by \(x\mapsto n+1-x\). This gives a second full interval \([L^+,U^+]\) of attainable sums with \(L^+\le L_q+Wn\) and \(U^+\ge U_q-18H\). The original width satisfies \(U_q-L_q\ge q(m-q)\), by comparing the matched endpoint ranks. Since \(q\in[4W,m/2]\), it is at least \(4W(m-4W)\ge4W(n-33H)>2Wn\). The two intervals overlap, using also \(18H\le Wn\). Their union contains the asserted interval.

## Order-sharp example and algorithmic scope

For \(h\ge4\), delete the first \(h\) odd integers and make \(n\ge128h\) as large as desired. The smallest pair sums to 6; the odd integer \(2h+1\) is unattainable since the first available odd integer is \(2h+1\) and the other entry is positive. This missing sum lies \(2h-5\) above the lower extreme and farther below the upper extreme. Thus no \(o(h)\) uniform dense margin is possible. The convex central certificate in batch 4195 may use \(\min(34H\lceil\log_2(H+1)\rceil,66H)\) when \(n\ge128H\). This theorem itself neither decides the boundary branches nor handles multicolor allocations.

## Reproduction and independent internal audit

Run `node dense-check.cjs` for 315 intervals in 45 dense cases, containing 31,607,775 exact target sums. A separate referee reconstructed the window and overlap proof and verified 1,316,857 central values independently. No external peer review.
