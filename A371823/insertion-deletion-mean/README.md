# A universal mean for deletion deficits of insertion-and-cut children

Let an oriented circle carry the entries \(1,\ldots,m\), with shortest
cyclic position distance \(d\). Assume \(k\ge1,\ m\ge2k+1\), and
\(d(x,y)+|x-y|\ge k+2\) for distinct old values. Put \(N=m+1\).
Insert \(N\) into any of the \(m\) gaps, then take any of the \(N\) cuts
to read a linear child. For a child \(Q\), let \(L_k(Q)\) be the difference
between \(\binom Nk\) and its number of distinct standardized
\(k\)-deletion patterns.

**Theorem.** The total deficit across all indexed \(mN\) children is
\[
 \sum_Q L_k(Q)=2\left[N\binom N{k-1}-\binom{N+1}{k-1}\right],
\]
independent of the parent. For \(k=3\) the full deficit histogram depends
only on two cyclic distances among the three largest old entries.
These statements do not determine the maximizing child for
total pattern count across all lengths.

## Deficit of one child

Suppress \(N\) in a fixed linear child. Each linear distance is at least
its parent circular distance, so this linearization has breadth at
least \(k+2\). By [Bevan, Homberger, and Tenner's breadth characterization](https://arxiv.org/abs/1608.06931),
its \(k\)-deletions and \((k-1)\)-deletions are injective within their
respective pattern lengths (the zero-deletion case is immediate).
The occurrences retaining \(N\) are internally injective: deleting
the maximum from the resulting pattern recovers a \(k\)-deleted
old pattern. The occurrences omitting \(N\) are internally injective
by the other layer. Thus each cross-class coincidence contributes
exactly one to the deficit.

In an occurrence without \(N\), let \(D\) be the \(k-1\) missing old
values and \(v\) the largest retained value. On removing the maximum
from two matching patterns, injectivity of the \(k\)-deleted old
patterns forces the remaining original subsets to coincide. Conversely,
the matching occurrence exists exactly when \(D\) contains all old
values larger than \(v\) and all old entries strictly between \(v\)
and \(N\) in the linear child. Then the two different maxima occupy
the same slot in the same old subset. Thus for each \(v\) the loss
is the number of \((k-1)\)-subsets containing this mandatory union.

Write \(v=m-i\), and let \(h\ge1\) be its positive linear position
distance from \(N\). Only \(i<k\) can contribute. If a larger
\(w=m-j\) is interposed, then \(j<i\) and
\[
 k+2\le d(v,w)+i-j\le h-1+i-j .
\]
So at most \(\max(0,i+h-k-2)\) larger values are interposed.
For \(i+h\le k\) the two sets are disjoint and the union has
size \(i+h-1\). For \(i+h>k\) the union has size at least \(k\).
Therefore the contribution of \(v\) is
\(\binom{m-i-h}{k-i-h}\) when \(i+h\le k\), and zero otherwise.
This is the per-child threshold-weight specialization of the
single-child insertion argument, rather than a claim of priority
for the breadth criterion.

## The sum and the three-deletion histogram

For fixed \(v,h\le k\), there are exactly two insertion gaps giving
short-arc distance \(h\) to \(v\), one in each direction.
The assumption \(m\ge2k+1\) ensures that the other arc is too long.
For each gap, \(N-h\) of the cuts preserve the short arc.
Grouping by \(t=i+h\) gives
\[
 \sum_{t=1}^k t(2N-t-1)\binom{m-t}{k-t}.
\]
Since \(\binom{m-t}{k-t}=[x^{k-t}](1-x)^{-(m-k+1)}\),
the series for \(\sum t x^t\) and \(\sum t(t+1)x^t\) give
the asserted binomial expression.

For \(k=3\) retain the hypothesis \(m\ge11\) for the following
histogram. Write
\(A=[d(m,m-1)=4]\), \(B=[d(m,m-2)=3]\), and
\(T=(N-5)A+(N-4)B\). The table is exact:

| Deficit | Indexed children |
|---:|---:|
| \(\binom{m-1}{2}\) | \(2N-2\) |
| \(m-2\) | \(4N-6\) |
| \(2\) | \(T\) |
| \(1\) | \(6N-12-2T\) |
| \(0\) | \(mN-12N+20+T\) |

Indeed the three relevant old values have respective short-arc
radii 3, 2, 1. For the largest old value, the three possible
contributions at \(h=1,2,3\) are \(\binom{m-1}2,m-2,1\).
For the second-largest they are \(m-2,1\) at \(h=1,2\); for the
third-largest only 1 at \(h=1\) is possible. Before any overlaps,
the three positive categories have \(2N-2,\ 4N-6,\ 6N-12\)
individual incidences. View the old gaps as the midpoints of
edges on the parent circle. An eligible radius \(r\) covers the
gap midpoints within \(r-1/2\) of the old value.
The parent breadth gives separations at least 4, 3, 4 for the three
pairs in order \(01,02,12\). Thus the only overlaps are a single
touch for pair \(01\) when \(A=1\) and a single touch for \(02\)
when \(B=1\). There is no triple and no second touch on a long
arc because \(m\ge11\). In either overlap the two contributions
are both one. The short arcs to the two values are edge-disjoint
and have lengths 3 and 2, or 3 and 1. Hence their respective
numbers of common bad cuts are \(N-5\) and \(N-4\). Each such
cut trades two separate unit entries for a single double deficit.
The same footprint count shows that exactly \(m-12+A+B\)
insertion circles have zero deficit at every cut. ∎

The companion replay literally standardizes each deletion pattern.
It checks the aggregate sum and the three-deletion histogram over
2,038 children of six valid circular parents with breadth at least
the required threshold. These results do not claim an optimum
for any open greedy row or historical priority.
