# Independent internal audit of simultaneous distance representatives (2138)

**PASS** for theorem.md SHA-256
`4a1654ad17083954dca1cf3babef51042f806dfad7ef3d31d991768f48b6e1c1`.
This is an analytic nonauthor review, not external peer review, formal verification or a priority claim. I checked the precise scopes of the individual-rank inequality in 2135 (98acf170…) and the global thresholds in 1971 (ffaf4f08…).

## Rank selection and transfer

For any first $r$ rich ranks in the order of nondecreasing **matching sizes**, the sum of the signed excesses is at most their positive-part sum and hence at most $n-a$. Their total multiplicity is at least $r(n+1)$. The rank indices need not be monotone: their distinct decremented values form an $r$-subset of $[1,K-1]$, so the sum is at most $G_r$. This gives (1) even with unrepresented or unrealized ranks and arbitrary tie ordering. Each forbidden vertex removes at most one edge of a chosen matching, independently of which other ranks produced the forbidden set.

## Prescribed diameter

The chosen diameter is not itself a candidate at the first rich length. If all edges at that length met its endpoints, at most two of the other $n-2$ sites could be counted twice, since two distinct circles of the same radius meet in at most two points. Thus at most $n$ edges would exist. The avoiding representative need not extend to a larger matching at its own rank.

For $r\ge2$, the prescribed pair, first representative and $r-2$ prior blocks forbid $4+2(r-2)h$ vertices. Failure leaves at most $h-1$ surviving edges and gives $v_r\le(2r-3)h+3$. The difference to the next upper bound is $h-1\ge0$. The last product estimate has difference $(K-r-1)(K-r-2)$, nonnegative for integer $2\le r\le K-1$. Using $2G_r\le K(K-1)$ now gives $3v_rG_r\le(r-1)n$, contradicting the positive $a+r$ in (1). At $n=3K(K+1)$ the floor gives $h=1$ exactly. The empty list, a singleton list and $K=2$ require no inductive step.

## At most one rare distance

The contrapositive of 1971 yields both $n<34a-37$ and $n<85\nu_1-37$: the odd alternative actually has $-53$ and is stronger. No cut, hull or support qualification was lost. The diameter is the only possible rare rank here, and at least two distances exist for $n\ge5$. When $q>0$, first take the smallest individual rich matching's $q$ edges. Its existence follows from (1) at $r=1$ and $M\ge34(K-1)$. Next the unprescribed diameter block exists since $\nu_1>n/85\ge3q$ and only $2q$ vertices are forbidden. This step would not authorize prescribing the diameter block in advance.

At the next rich step there are exactly $rq$ previous edges including the diameter block, not $(r-1)q$. The ratio $(2r+1)G_r/(r-1)$ is at most $K(K+1)$ for $r\ge4$ by the same quadratic comparison. For $r=2,3$ its values $5(2K-3)$ and $21(2K-4)/4$ are bounded by $34(K-1)$. The floor $3Mq\le n$ therefore suffices even at equality; the case $q=0$ is vacuous. Finally $K(K+1)-34(K-1)=K^2-33K+34$ equals 2 at 32 and increases thereafter; $85$ is already smaller. As an auxiliary check I replayed these integer products and first floor transitions for all $2\le K\le1000$ and admissible $r$. The proof uses the algebraic identities, not this cutoff.

Replacing one endpoint by a strictly farther vertex of the preceding convex layer always works by strict convexity of squared distance, even if the other endpoint is itself on that layer. Repeating for both endpoints gives the depth-sum estimate. The conclusions concern simultaneous disjoint edges of specified ranks, not a contradiction to the existence of a set with only one rare rank.

Signed by an independent internal referee, 2026-12-13.
