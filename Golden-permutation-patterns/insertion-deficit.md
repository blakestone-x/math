# Exact loss of deletion patterns after inserting a maximum

**Theorem.** Let the linear parent \(p\) have length \(m>k\ge1\), and suppose deleting any \(k\) entries produces a distinct standardized pattern. Insert a new maximum \(N=m+1\) to form \(q\). For each old label \(v\), let \(R_v\) be the union of old positions carrying labels larger than \(v\) and old positions lying strictly between \(v\) and \(N\) in \(q\). Then the number of distinct \(k\)-deletion patterns of \(q\) is exactly
\[
\binom{m+1}{k}-
\sum_{v=m-k+1}^{m}
\binom{m-1-|R_v|}{k-1-|R_v|},
\]
where infeasible binomial coefficients are zero.

**Proof.** The parent also distinguishes all \((k-1)\)-deletions. Otherwise two distinct survivor sets of size \(m-k+1\ge2\) would give the same pattern; removing the same positional rank gives the same shorter pattern, and some rank keeps the survivor sets distinct. Indeed, equality after erasing one entry per set could only occur by erasing the unique differing element in each set, at at most one rank.

In the child, the deletion sets retaining \(N\) are individually injective because the resulting pattern's maximum can be erased and the parent's \(k\)-deletion injectivity applied. The sets deleting \(N\) are separately injective by the parent's \((k-1)\)-deletion property. Every overlap therefore contributes exactly one to the deficit. Write a deletion of the second type as \(\{N\}\cup A\) and let \(v\) be the largest old label outside \(A\). If an old \(k\)-set \(B\) has the same resulting pattern, erasing both patterns' maxima gives the same parent pattern. Therefore \(B=A\cup\{v\}\). These two choices yield the same pattern precisely when \(v,N\) are adjacent after deleting \(A\): they are both larger than the remaining letters, so they must sit in the same gap relative to those letters. Deleting all larger old labels and everything between \(v\) and \(N\) is precisely the requirement \(R_v\subseteq A\), with \(v\notin A\). Only the top \(k\) old labels can remain maximal after \(|A|=k-1\) deletions. The displayed sum counts the possible fillers for \(A\), without overlap.

## Exact distribution over all insertions and cuts

Suppose \(k\ge2\), \(m\ge2k+1\), and the parent circle has circular breadth at least \(2k\). Here breadth is the minimum of position distance plus absolute value difference, using shortest circular position distance on the circle and ordinary distance in a linear row. All parent cuts have linear breadth at least \(k+2\); the [breadth criterion of Bevan–Homberger–Tenner](https://arxiv.org/abs/1608.06931) gives the parent injectivity used above. Put \(n=m+1\). Then:

- Exactly \(k(k+1)\) cyclic insertion gaps produce circular breadth less than \(k+2\).
- For each \(b=2,\ldots,k+1\), exactly \((b-1)(2n-b)\) of the \(n(n-1)\) distinct linear children have breadth \(b\), and each loses exactly \(\binom{n-b}{k+1-b}\) of its \(k\)-deletion patterns.
- All remaining children have the full \(\binom nk\) patterns. The total deficit over all linear children is \(2n\binom{n}{k-1}-2\binom{n+1}{k-1}\).

**Proof.** Old pair distances cannot decrease under insertion and cut. A new circular violation must involve old label \(n-d\) with \(1\le d\le k\) within new circular distance \(t\le k+1-d\). For each \(t\) there are two gaps, one on each side of that label, distinct since \(n\ge2k+2\). For \(d<e\), the old circular separation of the two centers is at least \(2k-(e-d)\), which is at least the sum \((k+1-d)+(k+1-e)\) of their gap radii. The open intervals of half-integer gap positions are disjoint, so each bad cyclic insertion has exactly one violating pair. Summing gives \(k(k+1)\) such gaps.

Exactly \(t\) of the \(n\) possible cuts lie on the short arc of the violating pair and rescue it by replacing distance \(t\) with \(n-t\). Each of the other \(n-t\) cuts has linear breadth \(b=d+t\). Summing \(2(n-t)\) over \(t=1,\ldots,b-1\) gives \((b-1)(2n-b)\). These children are distinct: erasing the new maximum recovers the rotation and insertion gap.

For the loss formula, a term with \(R_v\) small enough to contribute has at most \(k-1\) intervening points, so its linear position distance is at most \(k\). No larger old label can lie between \(v\) and \(N\) in that case: both labels would be among the old top \(k\), whose old circular distances are at least \(2k-(k-1)=k+1\). Thus if the value difference is \(d\) and the linear distance is \(t\), then \(|R_v|=(d-1)+(t-1)\). A nonzero term occurs precisely at the unique violating pair; substituting \(b=d+t\) gives the stated loss. Conversely, if there is no violating pair, there is no nonzero term.

Finally put \(j=b-1\) and sum \(j(2n-j-1)\binom{n-j-1}{k-j}\) over \(j\ge1\). The generating-function identities for \(\sum jz^j\) and \(\sum j(j+1)z^j\), with \(z=x/(1+x)\), give the total by taking the coefficient of \(x^k\) after multiplying by \((1+x)^{n-1}\).

For \(k=2\) the hypothesis is just circular breadth at least four. Exactly \(2(n-1)\) children lose \(n-2\) two-deletion patterns, exactly \(4n-6\) lose one, and all others lose none. This does **not** show which class maximizes the total patterns over all lengths, the remaining issue in [A371823](https://lefttosolve.com/p/oeis-a371823). The [exact checker](verify_insertion_deficit.js) tests all 5,332 children of four parent examples, for \(k=2,\ldots,5\).
