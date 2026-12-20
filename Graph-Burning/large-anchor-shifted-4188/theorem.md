# Exact shifted burning with a large residual gap

Let the available capacities be $2t+1,2t+3,\ldots,2(t+m)-1$, except for $h$ specified holes. There are $b\ge 1$ positive gap demands, and a capacity may serve at most one gap. Put $P=b+h+1$, $H=8(t+1)$, and $A=H(2t+H)$.

**Theorem.** When $t\ge 64P$ and some designated gap has demand at least $A$, feasibility is equivalent to the following finite signature: there are at most five distinct surviving capacities for each demand less than $H$, disjoint globally, which cover those small demands; after removing all of these capacities the total remaining capacity is at least the sum of all other demands. This criterion is a bounded-dimensional integer linear program with affine demands and affine hole indices. For $t<64P$, the earlier deleted-capacity criterion treats the shifted problem directly by declaring the first $t$ original capacities to be holes.

## Proof

Necessity is by trimming: any five surviving tiles have mass at least $5(2t+1)\ge H$ for $t\ge 64P$, so every small demand needs at most five of whatever capacities were assigned. Discard the other assignments to these small demands. The remainder still has enough mass to cover all other demands.

For sufficiency take any signature satisfying the criterion and retain its small-demand covers. Keep the designated gap untouched until the end. Before covering it, we cover every other remaining demand *exactly*. The invariant is that available mass is at least the sum of remaining demands; exact moves preserve it. In particular, if $j$ is the current largest surviving relative index in $[1,m]$, then
$$
 j(2t+j) \ge \text{available mass} \ge A .
$$
The polynomial on the left is strictly increasing in nonnegative $j$, so $j\ge H$.

For each remaining nondesignated gap write $g$ for its positive residual. Initially $g\ge H$. Give it the largest available tile while $g>3(t+j)$, subtracting its capacity. The residual immediately after each such step is greater than $t+j$, where $j$ is the index before the step, so is still at least $H$. Stop with $H\le g\le 3(t+j)$. Removing successive maxima does not create holes below the current maximum. Besides the original holes, at most $5b$ tiles were removed for the small demands and at most $3b$ are used by the repairs below, so there are at most $8P$ holes at the time of each repair, not counting its optional odd tile.

Put $a=2t+1$ and $M=2(t+j)-1$. If $g$ is odd, take an available odd tile in the real interval $[g/4,g/3]$. The lower endpoint is at least $2t+2>a$ and the upper endpoint is at most $t+j\le M$. The interval contains at least $g/24-1$ odds, more than $8P$, so a surviving tile exists. Let $R$ be the remaining demand, or set $R=g$ if $g$ was even. In either case $R$ is even and $2g/3\le R\le g$.

The eligible first coordinates of an unrestricted odd pair summing to $R$ form the odd integers in
$[a,M]\cap[R-M,R-a]$. The real interval has width
$\min(M-a,R-2a,2M-R)$. We have $R-2a\ge 2g/3-g/2=g/6$ since $2a\le g/2$; $2M-R\ge t+j-2\ge g/3-2$; and $M-a=2j-2\ge g/6-2$ since $j\ge t$ and $g\le 3(t+j)$. Thus there are at least $g/24-2$ disjoint unordered pairs of distinct odd coordinates (remove the possible diagonal and pair each coordinate with its reflection). Each unavailable tile can destroy at most one pair. As $g/24-2\ge(t+1)/3-2>8P+1$, even after the optional odd choice an available pair exists. This repair therefore spends at most three tiles and fills the gap exactly. Finally assign all remaining tiles to the designated gap; its size is met by the invariant. No bound on slack was used.

## Graph Burning compiler

Under the convention that arbitrarily many isolates count as zero leaves, [the earlier algorithm](../max-leaf-fpt-4182/theorem.md) gives affine marked radii and gap demands in each geometric branch once the smallest $t$ radii are reserved for the isolates by exchange. Cases with $k<t$ or no remaining core are direct. If $t<64P$, count the omitted prefix as holes in the earlier $2^{O(P'log(P'+1))}$ gap-cover compiler with $P'$ bounding $b+h+t$. Otherwise, for each geometry guess a designated gap and constrain it to have size at least $A$. Guess which other gaps are small, and whether each small gap gets one through five indices. Introduce one integer variable per chosen tile; constrain its relative index to $[1,m]$, and require all chosen indices distinct and different from the marked relative indices, branching on the order for each disequality. Their capacities are affine. Impose small-demand coverage and
$$
 m(2t+m)-\sum_{\text{marked }r}(2r+1)-\sum_{\text{small tiles }s}(2s+1)
  \ge \sum_{\text{other gaps }i}g_i ,
$$
where $r,s$ in this display are absolute radii, not relative indices. All branch counts and integer program dimensions are bounded by a function of the nonisolated maximum leaf parameter. Even though $A$ is quadratic in $t$, it is a fixed input constant and only a linear inequality in the variables is used. The procedure is exact for branches with an anchor, and in particular certifies covers in this regime without enumerating positions or radii. If every feasible cover has an extractable anchored configuration then it is also a complete decision procedure under that promise. A no-instance of these branches is not a global no-instance when a cover may lack an anchor.

The anchor promise is meaningful beyond the [bounded-ratio regime](../shifted-gap-cover-regimes-4184/theorem.md): a gap of order $t^2$ is unbounded in units of the smallest tile. It does not imply that the earlier high-slack bound holds. The present signature cannot be made valid merely by replacing $A$ with $Ct$ for an absolute $C$, retaining the same small cutoff and no other tests. Fix even $m=2q$ with $q>\max(C,10)$, use no holes, and let $t>2m^2$. The two demands $g=(2q+1)t$ and $m(2t+m)-g$ both exceed $Ct$ and $H$ for sufficiently large $q$, and slack is zero. The first demand strictly exceeds the sum of any $q$ tiles but is strictly less than any $q+1$ tiles, hence cannot be met exactly. The remaining unrestricted case needs a different treatment of cardinality bands.

## Prior art and scope

[Kobayashi–Otachi §5](https://doi.org/10.1007/s00453-022-00962-8) ask for fixed-parameter tractability by maximum leaf number, and [Tan–Teh](https://dmtcs.episciences.org/13943) study unshifted full consecutive odd partitions. The [prior deleted-capacity algorithm](../prescribed-prefix-gap-cover-4171/faster-fixed-parameter.md) handles bounded holes and gives the repair template; it does not allow arbitrarily long omitted prefixes in the parameter. The new signature handles unbounded shift and ratio when a single residual gap stays large enough to maintain a broad live repair pool. This is not full zero-weight-isolate FPT, a statement about online burning, or a graph-vertex compression.

## Reproduction

Run `node check.cjs` for deterministic constructive replays of tight and positive slack, with arbitrary and concentrated holes, plus exact cardinality-band obstruction checks. The finite replay checks the construction; it is not a proof dependency.


**Independent internal audit.** A reviewer other than the proposer reconstructed the parity repair and checked the interval, hole bounds, affine compiler and obstruction. The reviewer reproduced all checker counts. No external peer review.
