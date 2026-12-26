# Independent audit of the projection-deficit argument

26 December 2026. I read the combined proof from the arc Poisson equation
through the binary construction and checked the following possible
failures. I found no gap in the two asymptotic coefficients or in the
bounded-exception conclusion. This is an internal mathematical review.

## Marked links and leaves

A marked link in a cycle of length $j$ has alternative resistance at
most $j-1$, hence missing probability at least $1/(3j)$. Adding the
marked links to a *forest* spanning the unmarked components therefore
retains the claimed rank and excludes short cycles. In the depth-first
partition, joining corresponding endpoints within two groups and using
two distinct nontree links makes a closed walk of length at most
$2\lfloor\sqrt n/(20K_0)\rfloor+2$. Each nontree link occurs once, so
some simple cycle survives even if the tree portions overlap. This gives
the bounded rank for fixed $K_0$. The constants are allowed to grow with
$K_0$ since the argument first lets $n$ tend to infinity.

All unmarked links are nonbridges. A vertex of degree one in the marked
quotient cannot have a marked loop, and its sole boundary link is a
bridge. Its preimage is an entire terminal of the bridge tree.
If $a$ marked links are missing in the sampled tree, the unmarked
forest acquires $r_0-a$ extra pieces. Components splitting into two or
more pieces account for at most $2(r_0-a)$ potential leaves. Each
omitted path loses one incidence and contributes at most one new
pendant leaf, hence at most $2a$ in addition. A missing direct link
is covered by temporarily adding and then contracting a pendant edge.
Contractions in a tree cannot increase the leaf count. No marked loop
short enters the sum for large $n$, so the sampled-tree bound does not
reuse the terminal orientation charge.

## High degrees and the metric estimate

Logarithmic averaging charges a high-to-low crossing by at most the
reciprocal of the lower degree. Parallel incidences count separately.
For a removed high vertex the direct internal links either number at
most two or have fewer than $D/4$ possible distinct neighbors, so the
loss to the normalized sum over retained vertices is bounded per removal.
The two-end voltage test requires a single link. Its cross term in the
energy is $+2c_e/(d_i d_j)$, giving the stated minus sign in the lower
bound. Restricting the random spanning tree to $K'$ then upgrades the
one-sided estimate to total absolute error $o(\sqrt n)$. The retained
link surplus is $(3/2-1-3/40)|K'|-o(\sqrt n)$. The distinct residual
vertex charge supplies $3|K'|/40$. Only $o(\sqrt n)$ terminal
subtractions affect those components.

I checked the tau identity by expanding the squared difference of the
two orientation probabilities. The correction for a random vertex root
is $+\mathbb E R(S,T)$. In the application a root outside the component
is moved to its attachment, then shorts are contracted. This preserves
the positive-edge orientation law. The tau inequality yields
$(b_B-1)/6\le2V_B+3X_B^0$. The incidence estimate at internal degree
two is essential when using this to charge components with many
external bridges.

## Recovering the logarithm

The centroid grouping works for any subset of tree edges. The $j$th
edge assigned to a leaf sees at least $j$ distinct descendant vertices.
The masses are at least $2/N$ and at most $1/2$, exactly the range where
the cost increases. The interpolation remainder is bounded when the
number of groups has order $\sqrt n$. In the second application use
only parents of regular vertices, leaving all branch-entry edges free.
The loss from excluded shorts is absorbed since
$(1+J_*)(1+J_*+Z)/\sqrt n=O(1)+o(1)(J_*+Z)$ along the pinned sequence.

For the discounted-distance argument I checked segment endpoints
before and after suppression. Putting labels at the upper endpoint
ensures the charge at a branch counts only mass below its incoming
edge. For each next branch its entire original descendant mass is a
disjoint share of that of its parent. Convexity gives the two-child
bound at masses zero and one half. A half-open layer is an antichain
because every nonroot branch step costs at least one half. Counting
the root as a possible label position, the sum of outgoing child counts
in a layer is at most twice the number of positions plus $1+r_*$.
This uses the excess-child allowance only once. The resulting
$2^{-x/2}$ lower-tail estimate is integrable, leaving a bounded entropy
error. Absorbing $2\log_2(1+r_*)$ into $J_*/4+O(1)$ is valid uniformly.

## Finite checks and construction

I reran the polynomial certificate and the expanded terminal enumeration.
The seven coefficient counts were $135,135,135,135,209,204,2151$,
with no negative terms. The rooted isomorphism counts by order two
through seven were $5,36,182,822,3149,778$. They represent 3,771,684
labeled rooted cases. The minimum was $28/25$. The expanded method
uses a grounded integer Laplacian after inserting all mandatory
subdivision vertices. For orders two and three the currents also
agree with direct weighted spanning-tree enumeration.

In the construction the mass before path target $j$ on the triangle
side is $(7+2j)/N$. The two fixed inflows differ in magnitude by
$1-(16+4j)/N$. Each mass contributes to at most
$\lceil\log_2 t\rceil$ branching ancestors, independent of the
subdivision length. Together these confirm the upper bound with
coefficient one on $\log_2 n$.
