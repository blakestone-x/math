# Boyer's path comparison for hosts of four-regular factors of girth at least 70

**Theorem.** If a finite simple graph \(G\) contains a spanning four-regular subgraph \(H\) of girth at least 70, the zero-forcing count at every seed size is at most the path count. The same holds with any one of \(G\)'s vertices suppressed as a forcing actor, compared to the endpoint-suppressed path. No assumptions on bipartiteness or extra edges of \(G\) are imposed. The proof gives a 2-dominating set of \(H\) of size \(<0.4591|V(H)|\). It does not settle the unrestricted conjecture or all four-regular graphs.

## The selection process on the infinite 4-regular tree

Give each vertex an independent uniform time in \([0,1]\); in time order add it to the selected set exactly when the resulting selected subgraph still has maximum degree at most two. A decision is a function of previous decisions within distance two. The decreasing-time dependence paths almost surely have bounded length from each vertex: the probability of a strictly decreasing graph-square path of length \(j\) is at most \(16^j/(j+1)!\) by a union bound. Thus the process is defined consistently on the infinite tree as well as on finite graphs.

In a branch, the root has three children and its parent is absent. Write \(C(t)\) for the probability that the branch root is not selected by \(t\) and \(B(t)\) for the probability that it is selected with at most one selected child. The arrival density for branch-root acceptance is
\[
 -C'=C^3+3BC^2+3B^2C .
\]
Indeed it needs at most two already selected children, each with at most one selected child of its own; the three branches are independent before root selection. Define \(D(0)=0,\ D'=C^3+3BC^2\). For a child still unselected when its parent selects at \(s\), \(D(t)-D(s)\) is the **unconditional mass of the subset** that attempts and can be accepted in \((s,t]\) if its selected parent remains unsaturated. Before the child's own attempt, it had no effect on its descendants, so eligibility requires at most one already selected child of its own, and each such child unsaturated. The actual parent stops accepting new neighbors at degree two. In counting the event its final degree is at most one, potential arrivals can be used without this stop: the event requires no arrival if one child was already selected, and at most one otherwise.

Let \(d=D(t)-D(s)\). At branch root selection time \(s\), the contribution when all three child roots are initially unselected is \((C(s)-d)^3+3d(C(s)-d)^2\); when one is already selected and eligible it is \(3B(s)(C(s)-d)^2\). Thus
\[
 B(t)=\int_0^t[C(s)-d]^2[C(s)+2d+3B(s)]\,ds .
\]
Put \(S=C+D,\ E=C-2D+3B\), and use integrals \(I,J,K\) from zero with derivatives \(S^2E,2S(S-E),E-4S\). Expanding the integrand gives
\(B=I+DJ+D^2K+2tD^3\).
For the actual degree-four tree root its selection probability \(R(t)\) satisfies
\[
 R'=C^4+4BC^3+6B^2C^2.
\]
The polynomial system for \((C,D,I,J,K,R)\) starts at \((1,0,0,0,0,0)\). Its strict interval enclosure \(0.5476<R(1)<0.5477\) is replayed by check.cjs with outward-rounded integer intervals on scale \(10^{80}\). Each time step \(1/1000\) first verifies the derivative and first-exit box of radius \(1/20\) around the interval start, then evaluates Taylor terms through degree eight by polynomial coefficient recursion and encloses the ninth normalized derivative everywhere on the box. Taylor's theorem gives the next endpoint enclosure. No floating-point decisions enter.

## Explicit finite-girth error

An actual dependence step of graph distance two through a middle vertex \(x\) requires that \(x\)'s time precede the source time: an unselected later vertex cannot have degree needing a check. A distance-one dependence similarly requires the target time to precede the source. Use the directed graph allowing all such potential dependencies. In a tree ball, a shortest directed path first reaching tree depth \(\rho\) is induced in the square of the tree. Any square chord could shortcut: its one-edge path needs only the decreasing endpoints, and for a two-edge shortcut its middle lies on the concatenated tree walk along the original subpath. This middle is either an intermediate endpoint of smaller time or a bypass with time before the time of its own source. Either way it precedes the chord's source. Thus the shortcut is still allowed. This argument only uses the ball of radius \(\rho+1\), since the first reaching step can end no farther than \(\rho+1\).

A square-induced path from the root of a tree advances along one ray. Inductively a step turning back or sideways puts the next vertex at distance at most two from the vertex before the source, creating a chord. Two consecutive length-one steps also form a chord. There are 4 first length-one choices and 12 first length-two choices; the continuation counts \(m_{ab}\) for previous step length \(a\), next length \(b\), are \(m_{11}=0,m_{12}=9,m_{21}=3,m_{22}=9\). For a ray with lengths \(s_1,\ldots,s_\ell\), the probability that the endpoint labels decrease and every length-two middle precedes its source is exactly
\[
 \prod_{j=1}^{\ell}(1+s_j+s_{j+1}+\cdots+s_\ell)^{-1}.
\]
Integrate endpoint times from the last to the first; every two-edge bypass adds one factor of its source time. In the checker, ray weights for fixed total distance \(d\), first length \(a\), last length \(b\), omit the first-step multiplicity and are scaled by \((d+1)!\). Initialize one-step scaled weights 1 and 2. Prepending length \(a'\) multiplies the scaled weight by \(m_{a'a}\), additionally by \(d+2\) if \(a'=2\), since its new probability factor is \(1/(d+a'+1)\). First reaching distance \(\rho\) ends either there or at \(\rho+1\) with last length two. The integer recurrence verifies that at \(\rho=33\) the probability of any such path is less than \(.0067\).

For girth at least 70, the radius-34 ball at every vertex is an induced tree with the same vertices and edges as the radius-34 ball in the infinite tree. Couple those labels. If no dependency reaches depth 33, all reached vertices have depth at most 32, their decisions read only within radius 34, and the root decision agrees in both graphs. The reach event uses the common ball, so there is only one error term. Each vertex is selected with probability \(>.5476-.0067=.5409\). Some realization therefore leaves an unselected set \(W\) of size \(<.4591 n\). Every vertex outside \(W\) has at least two \(H\)-neighbors in \(W\), so \(W\) is nonempty for \(n>0\) and is a fort in every host \(G\). Neither a single shared-edge neighbor nor monotonicity of zero forcing is invoked.

By [4085's girth-seven theorem](../degree-four-factor-transfer-4085/girth-seven.md), ranks \(k\le .46n\) already satisfy both inequalities. At ranks \(k>.46n\), every seed disjoint from \(W\) fails, with or without root suppression, and their count \(\binom{n-|W|}{k}\) dominates the endpoint-suppressed path's failed-set count \(\binom{n-k}{k}\). The ordinary path target is smaller. The empty graph is immediate.

**Prior art and verification.** See [Boyer et al.](https://arxiv.org/abs/1801.08910) and [the distance-hereditary result](https://arxiv.org/abs/2605.10836) for the conjecture. Sequential bounded-degree acceptance is a known adsorption rule; see the [threshold model](https://doi.org/10.1007/s10955-016-1583-z). [Gamarnik–Goldberg](https://doi.org/10.1017/S0963548309990186) use decreasing-label locality for independent sets and matchings. [Hoppen–Mansan](https://doi.org/10.1016/j.dam.2022.01.002) establish 2-domination bounds for sufficiently large girth; no claim of priority or a universally improved domination constant is made here. The explicit finite-girth criterion and path-coefficient consequence are what this proof certifies. Independent internal reconstruction checked the branch conditional probabilities, polynomial expansion, earlier-time dependence and path weighting, and the exact interval checker was replayed. Run node check.cjs.
