# Independent audit of the three-component and few-edge theorem

**PASS**, internal nonauthor AI audit of [theorem.md](theorem.md),
SHA-256 `bd715bf0ac9fec15d4a0e5cd8b70ce69a0486da26b60a965606b366f30185ebc`.
I checked the twelve cited interfaces, including the exact pinned
2352 and 2359 statements, and independently reconstructed the
application. I previously audited the 2341 input; this audit
does not purport to rerun every predecessor. It is neither
external peer review nor a formal proof.

## Conditions and costs

The all-star exceptions are genuine global results: 2183's
all-deficit corollary covers three arbitrary stars, and 2086
covers four or more, including single edges. After those cases
a nonstar remains, so at $h=3$ the bound $k\le2$ is automatic.
Acyclicity makes the diameter rare. Failure makes every smaller
rank rich, hence the ratio bounds by 1319, with artificial labels
only below the actual minimum. The four disjoint edges used for
the scale have at least two cross-component direction gaps. Their
sums after exchange are bounded by two across components and
$D+1$ otherwise, since two new diameters would create a cycle.
Thus the half-gap sum in 2322 §1 applies without its order-nineteen
hypothesis. At $D=28/25$ the displayed cosine is below $7/10$
since $327\cdot159>(1325-1568\cdot7/10)^2$. This gives both
$D<2/\sqrt3$ and $D^2-1<.255$.

The half-period has $a-h$ edges and $a$ index increments,
giving exactly $h$ jumps and $a-2h$ singles. Subtracting the
first single of each multi-edge component ($\beta$) and the
repeated single advances ($u$) leaves precisely the possible
change marks. Adding two per jump gives $a-\beta-u$ before
actual misses. This uses 1964's active-only rule even with
fewer than two isolates; 1867's full inequality is unnecessary.
Intermediate leaves still participate in measurements and in
the two flanking edges of a change. The disk hypothesis of
2255 §2 holds by the bounding-box bound. Each seam chord is
strictly below one by comparison across a different component;
its near junction is strictly closer than $w$ to its pivot.
Hence the only actual second contacts are on ordinary sides,
also at $m=w$. With no cuts the baseline count outside the
actives is $n-a-i$, giving exactly
$$
 \mu(1)-n=\sum_J(j_J-b_J)-\beta-u-b-i .
$$

## The double-selection interfaces

A full jump beside a multi-edge block has preceding edge $ZR$
after row exchange if needed. Lifting through the half-period
interchange, the cyclic restriction is $W,N,R,S,Z$.
The two marks at this jump use $W,R$, not $Z$; there is no
second meeting of the same two blocks. Thus $ZN,ZS$ are low,
as is $WZ$ by the common mate. The doubles have exactly the
stated supports. All $n-7\ge14$ other sites are low to both,
with no auxiliary-auxiliary restriction. These are precisely
the seven roles and scale in 2341.

For 2359 I checked the two assignments
$(B,P,F,Q)=(W,N,R,S),(N,W,S,R)$. The second reverses the
order and exchanges the marked crossed legs while preserving
the ordinary support sides. Thus $BQ=1$, $PF$ is the other
leg, $BF=PQ=D$. All unlisted pairs are low. If the other leg
is low and the ordinary lengths differ, the $n-6\ge15$
auxiliaries include the proposed extra site. Otherwise the
extra site must hit exactly one active corner at one and be
low at all five other anchors; $n-7\ge14$ more remain.
Neither application spends an auxiliary twice.

There is at most one adjacent pair of single-edge blocks.
For its full selection the preceding block does not meet
the second single-edge block at $h>3$. At $h=3$ it is a
nonstar, so its other terminal edge uses neither endpoint
of its current terminal edge, even with repeated advances.
Thus either adjacent mark supplies a valid extra site for
2359. Either adjacent selection does too, by exact supports
and no cuts. This gives two different flanks of score $-2$,
even at $h=3$. The total is at most $h-5$, insufficient
against $\beta+1\ge h-1$.

## Nonstar ends and the boundary order

Without a score-two jump the total of all losses plus $u+b+i$
is at most $k-1\le1$. At a nonstar end with terminal run of
length one and first mark present, the actual list is
$ZV,ZR,WR,NS$. Its order starts $W,N,V,R,S,Z$ after the
allowed reflection. The four low across-block slots
$ZN,ZS,VN,VS$ follow from the unique meeting and apply also
when $V$ is intermediate. The other low active slots are
$WZ,RV,WN,RS$. At $F_1$ the four diameters, three units
$WV,WS,NR$, and one double with either pair of supports
give both literal modes of 2352, with all $n-7$ other sites
low to that double. At $A_2$ the site $V$ has exactly the
one required unit to $W$ among the four active corners
and is low to the doubles, as needed in 2359.

The two distinct terminal pivots cannot use the same repeated
advance. Their incident jumps are distinct, and the first and
last change marks have distinct central edges unless $t=3$.
Only a single missing mark in that block can therefore cover
both ends on budget one. It forces zero restored leaves and
cannot pay at an end of another nonstar. The sole nonstar
is a literal bare path on four vertices, covered with the
remaining stars by 2180 at three components or 2157 beyond.

At $n=21$, ten smaller rich lengths alone would require
$220>210$ pairs. Thus the ten-label gate is automatic under
failure there. This does not drop the weak minimum or no-cut
conditions, nor allow three or more single edges at $h\ge4$.
