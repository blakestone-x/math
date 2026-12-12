# Exact second moments and the four-deletion histogram for greedy insertion

Use the setting of [batch 728](Fathom-proof-batch-2026-12-09-728utc.md).
An oriented parent circle on \(1,\ldots,m\) has circular Manhattan
breadth at least \(k+2\), and \(m\ge2k+1\). Put \(N=m+1\); an indexed
child inserts \(N\) into an old gap, then cuts one of the \(N\) edges.
Its deficit \(L_k\) is \(\binom Nk\) minus its distinct standardized
\(k\)-deletion patterns. Set
\[
 w_t=\binom{m-t}{k-t},\qquad I_t=t(2N-t-1)\quad (1\le t\le k).
\]

## The second moment for every k

For each pair \(0\le i<j<k\), let \(d\) be the shortest old circular
position distance between \(m-i\) and \(m-j\). Choose the orientation
putting the latter at distance \(d\) in the positive direction with
the former at zero. For each \(D\in\{d,d-m\}\), take all half-integers
\(x\) with
\[
 |x|\le k-i-\tfrac12,\qquad |x-D|\le k-j-\tfrac12.
\]
Set \(h=|x|+1/2,\ \ell=|x-D|+1/2\) and
\(\lambda=h+\ell\) if \(x\) is strictly between \(0,D\), otherwise
\(\lambda=\max(h,\ell)\). Then the exact sum of squared deficits is
\[
 \sum_Q L_k(Q)^2
  =\sum_{t=1}^k I_t w_t^2
   +2\sum_{i<j}\ \sum_{D\in\{d,d-m\}}\ \sum_x
       (N-\lambda)w_{i+h}w_{j+\ell}.
\]
The pair sum can omit \(2i>k-3\). Dividing by \(mN\) gives the second
moment, and subtracting the square of the universal mean gives the
variance. Pairwise distances among the top \(k\) old values determine
it; no cyclic triple ordering is needed. Unlike the mean, it need
not be independent of the parent.

To see this, the single-child formula of batch 728 gives additive
sources indexed by \(m-i\): the source contributes \(w_{i+h}\) if the
linear distance \(h\) to \(N\) is at most \(k-i\). For each fixed
\(i,h\) there are two old gaps at that short distance and \(N-h\)
cuts avoid its short path, so \(I_t=\sum_{h=1}^t2(N-h)\) counts
the occurrences of a source of type \(t=i+h\). These give the diagonal
terms after squaring. To count the simultaneous sources fix gap
midpoint \(x\) in the short-distance footprint of the first old value.
A footprint has diameter at most \(2k-1<m\), and these two lifts of
the second old value suffice, without duplicate intersections. The
short paths from the inserted point to the two values are disjoint
in edges if \(x\) lies between \(0,D\); otherwise they are nested.
Exactly \(N-\lambda\) cuts avoid their union. Finally any overlapping
footprints require \(d\le2k-i-j-1\), whereas circular breadth gives
\(d\ge k+2-j+i\), proving the cutoff \(2i\le k-3\).

## Complete four-deletion histogram for m at least 13

Specialize \(k=4\), so that every overlapping pair includes the maximum
old value, and no three sources meet. For \(j=1,2,3\), put
\[
 A_j=[d(m,m-j)=6-j],\qquad B_j=[d(m,m-j)=7-j],
\]
and
\[
 P=2(N-6)A_1+2(N-5)A_2+(N-4)A_3,\qquad
 U=(N-7)B_1+(N-6)B_2+(N-5)B_3+(N-4)A_3.
\]
The histogram of \(L_4\) over all \(mN\) children is

| Deficit | Number of indexed children |
| ---: | ---: |
| \(w_1\) | \(I_1\) |
| \(w_2\) | \(I_2\) |
| \(w_3+1\) | \(P\) |
| \(w_3\) | \(I_3-P\) |
| \(2\) | \(U\) |
| \(1\) | \(I_4-P-2U\) |
| \(0\) | \(mN-\sum_{t=1}^4 I_t+P+U\) |

Exactly \(m-20+\sum_{j=1}^3(2A_j+B_j)\) insertion gaps have zero
deficit for every cut. These are statements about four deletions,
not about the optimizer of total patterns over all lengths.

For the histogram, an overlapping pair must have distance at least
\(6-j\) by breadth and at most \(7-j\) by the footprint limit.
No longer arc also qualifies when \(m\ge13\). With \(m\) at 0 and
\(m-j\) to its right, the case \(B_j\) touches at \(x=3.5\) and
merges two unit contributions for \(N-(8-j)\) cuts. The case \(A_j\)
has \(x=2.5,3.5\). At \(2.5\) it merges \(w_3,1\) for \(N-(7-j)\)
cuts. At \(3.5\) it merges \(1,w_3\) for the same number of cuts
if \(j\le2\); at \(j=3\) the midpoint is beyond both old entries,
the paths are nested, and it merges \(1,1\) for \(N-4\) cuts.
This gives the \(P,U\) corrections. The count of gaps clean for
every cut is the complement of the union of the four footprints,
whose individual sizes sum to \(8+6+4+2=20\); overlaps have two
or one gaps as stated, and triple intersections are absent.

## Exact replay

The [standalone checker](../verify/greedy-allk-second-732.js)
literally standardizes all four-deletion subsets of 1,146 children
of three modular parents. It also checks the second-moment kernel
against the single-child formula across 4,162,954 children of
1,931 indexed parent/parameter choices with \(k\le8,m\le60\).
For \(m=18,k=4\) the modular parents of strides 5 and 7 give
squared-deficit sums 17,678,802 and 17,678,742, respectively,
certifying that the variance is genuinely not universal.
