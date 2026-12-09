# Exact deletion histograms after inserting several maxima

Let the old circle have \(m>k\) entries, with every linearization
\(k\)-prolific: all occurrences of \(m-k\) entries have distinct
standardizations. Circular Manhattan breadth at least \(k+2\)
suffices, by the
[Bevan–Homberger–Tenner theorem](https://arxiv.org/abs/1608.06931).
Insert \(r\ge1\) labeled new maxima \(m+1,\ldots,m+r\) into any
fixed circular layout. The order within a gap is part of that
layout. No breadth assumption is made on the enlarged circle.
The deficit at a cut is \(\binom{m+r}{k}\) minus the number of
distinct standardized \(k\)-deletion patterns in the linear child.

**Fixed-layout theorem.** The per-cut deficit and its complete
histogram can be recovered using at most \(k+2(k+1)(k+r)\)
old positions and all \(r\) new positions. Other old positions
enter only through binomial weights and distances between cuts.

**Two-maxima mean.** For \(r=k=2\), across all indexed circular
layouts and cuts of any parent of circular breadth at least 4,
the sum of the deficits is
\[
 4m^2(m+3).
\]
There are \(m(m+1)(m+2)\) such indexed children. Thus the mean is
\(4m(m+3)/[(m+1)(m+2)]\), independent of the parent. Neither result
identifies a maximizing child for total patterns over all lengths.

## Recovering the core

A retained occurrence has \(m+r-k\) entries. Remove its \(r\)
largest entries; the remaining \(m-k\) entries are all old.
Call this the core, and let \(M\) be its set of \(k\) missing old
values. Two equal full patterns have equal core patterns; by old
\(k\)-prolificity, at a fixed cut their core occurrences coincide.

For a given core, let \(i\) be the number of consecutive largest
old values in \(M\) (count down from \(m\) until the first
present old value). The extra \(r\) entries may be any \(r\) of
the \(r+i\) available values above the core maximum. Their signature
is their vector of slots (number of core entries before each one),
listed in increasing value order, together with the order of
the extra entries in the linear child. The signature specifies
exactly how to insert the top \(r\) ranks into the standardized core.
Thus this core's contribution is \(\binom{r+i}{r}\) minus its
number of distinct signatures. Contributions add because no two
different cores produce the same pattern.

## Compression and weighted cuts

Retain a set \(U\) of old entries: the \(k\) largest old values and
the first \(k+1\) old entries in each circular direction from each
of these and the \(r\) new positions. Retain all new entries.
Fix \(B=M\cap U\); this determines the available values above the
core maximum. To test whether two candidates are in the same
core slot, look between them in the cut linear order. If this
interval has at most \(k\) old entries they are all retained.
If it has more, at least \(k+1\) such entries are retained and
some is still in the core. Therefore equality of slot numbers
for any two candidates is exactly equality computed using
\(U\setminus B\) as the core. Signature equality requires only
that equality relation and the linear ordering of the candidates.

Sum the compressed core losses over \(B\subseteq U\), \(|B|\le k\),
weighting by \(\binom{m-|U|}{k-|B|}\) (zero if out of range).
All original cuts giving the same compressed linear order give
the same loss. For each compressed first entry their number is
its forward cyclic position distance from the previous retained
entry. These weights give the full histogram. Once the indicated
positions and distances are known, the number of enumerated
configurations depends only on \(k,r\); integer bit lengths need
not be independent of \(m\).

## Universal mean for two deletions and two insertions

Each indexed circular child is in bijection with an old cut and
an ordered choice of distinct new positions for \(X=m+1,Y=m+2\)
among \(m+2\) positions. Indeed, remove both new values from the
linear child and read the resulting old first value, and retain
the two positions. Conversely insert into the selected old
linearization and close the resulting child to recover its layout
and cut. So it suffices to sum core contributions over these choices
and the \(m\) old cuts.

A core now misses two old values. For \(i=0\) there is no contribution.
For \(i=1\) one missing value is \(A=m\) and the other is not \(m-1\).
Each core slot \(j\) consists of \(g_j\) old insertion gaps, with
\(g_j=1\) plus the number of missing old entries in that slot.
They sum to \(m+1\). Let \(s\) contain \(A\), and let \(\ell,u\) be
the gap counts in that slot before and after \(A\).
If \(X,Y\) share a slot other than \(s\), exactly one
signature is lost. If \(X\) shares with \(A\) while \(Y\) is
elsewhere, exactly one is lost; if \(Y\) shares with \(A\) while
\(X\) is elsewhere, none are lost. If all three share a slot,
one signature is lost, and one further signature is lost when
the three entries are monotone. These cases give the sum
\[
 \sum_j g_j(g_j+1)+g_s(m+1-g_s)
 +\binom{\ell+1}{2}+\binom{u+1}{2}.
\]
The last two terms count monotone orders; for either side two
labels in the same old gap have exactly one monotone order.
The value is \(4m+6\) when the two missing old entries are in
different slots and \(5m+6\) when they share one. Sharing means
they are adjacent in the old linearization. Neither circular
neighbor of \(m\) is \(m-1\) by breadth, and each of the two
neighbor pairs is adjacent in \(m-1\) cuts. The total from \(i=1\)
is \(m(m-2)(4m+6)+2m(m-1)\).

For \(i=2\), the missing old values \(A=m-1,B=m\) are in distinct
slots by breadth. Each special slot contains two insertion gaps,
before and after its one missing old entry. The \(m-3\) ordinary
slots each contain one gap. The contributions per fixed specified
ordinary slot, or for the fixed special slots, are:

| Placement type | Sum of signature losses |
| --- | ---: |
| Two distinct ordinary slots | 0 |
| \(X,Y\) in the same specified ordinary slot | 4 |
| \(X\) in the slot of \(A\), \(Y\) in the specified ordinary slot | 2 |
| \(Y\) in the slot of \(A\), \(X\) in the specified ordinary slot | 0 |
| \(X\) in the slot of \(B\), \(Y\) in the specified ordinary slot | 4 |
| \(Y\) in the slot of \(B\), \(X\) in the specified ordinary slot | 2 |
| \(X,Y\) both in the slot of \(A\) | 14 |
| \(X\) in the slot of \(A\), \(Y\) in the slot of \(B\) | 8 |
| \(X\) in the slot of \(B\), \(Y\) in the slot of \(A\) | 8 |
| \(X,Y\) both in the slot of \(B\) | 20 |

To obtain the table, for each placement take the six ordered-by-value
pairs from \(A,B,X,Y\). Each pair has signature consisting of its two
slots and their reading order. For two different slots the order
is automatic, regardless of where the ordinary slot lies; within
a common slot it is the pair's order in that slot. With two new
values in the same special slot the six linear orders of its one
old value and the two maxima are all possible exactly once. With
one new value in each special slot there are four orders, each
giving loss two. Thus the table uses neither the separation of
the special slots nor any distances to ordinary slots.

It follows that \(i=2\) contributes \(4(m-3)+8(m-3)+50=12m+14\)
per old cut. Adding these totals gives
\[
 m\big((m-2)(4m+6)+2(m-1)+(12m+14)\big)=4m^2(m+3).
\]

## Exact checks

The [standalone checker](../verify/greedy-several-maxima-737.js) tests
compressed losses against literal standardization and independently
checks the two-maxima aggregate over all placements and cuts for
several whole parents. A larger fixture has \(m=41\), old circle
\(1+(7t\bmod41)\), and \(42,43\) immediately after 41 with \(k=2\).
The compressed core uses 13 old entries, and 15 compressed groups
cover all 43 cuts; two cuts give deficit 41 and 41 cuts give
deficit 82.
