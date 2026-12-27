# Two terminals in the same small set

Research draft · 27 December 2026

## Statement and role

Let $K$ be a fixed connected simple bridgeless graph with $w\ge3$ vertices and distinct terminals $u,v$. Write $P$ for an $N$-point set in the plane, $L=\log(2N)$, and suppose the largest line occupancy is $o(N)$ along the sequence under study. This restriction suffices for a proof by contradiction about small graph support. If some line contains $\gg N$ points on a subsequence, drawing any fixed connected graph entirely on that line gives $\gg_G N^{|V(G)|-1}$ records. Indeed, fix the root and use a spanning tree, since a prescribed distance allows at most two points at each step.

**Mixed-terminal lemma.** Fix $0<\epsilon<1$. For all sufficiently large $N$ there is $P_0\subset P$ of size at least $(1-\epsilon)N$ with the following property for **every** $S\subset P_0$ of size $s\ge N/L^8$. Out of the $s^2N^{w-2}$ assignments with $u,v$ in $S$ and the other vertices in $P$, retain a family of injective drawings of relative size at least $1-\epsilon$. In this family a prescribed edge-length list together with the position of **either** terminal leaves at most $B=B(K,\epsilon)$ drawings. The family can depend on $S$. The exponent 8 can be replaced throughout by any fixed number.

In particular the matrix counting pairs of retained drawings having the same local record, indexed by the two entry positions and the two exit positions, has row and column sums at most $B s N^{w-2}$. Choose the first drawing with its entry fixed and then a competitor with the other entry fixed. Interchange entry and exit for the column bound.

The proof uses the [dense drawing manuscript](../beyond-bridgeless/dense.tex), in particular its path and cycle arguments in §§2–3 and rotation estimate in §4. These are separate proof candidates. The underlying external input for light pairs is the uniform ordered-pair version of the [weak pinned planar distance theorem](https://github.com/openai/math/blob/main/preprints/The-weak-pinned-planar-distance-theorem-September-23-2026/paper.pdf). We make no rate assumption on its little-oh error.

## 1. Deletions that persist for restricted variables

In the dense drawing manuscript take its size bound to be $w$ and its ambient cardinality to be $N$. Use its small fixed constants $e,\rho,\sigma,d_i$, in particular $\rho=10we$, $\sigma=\rho+e$ and $T=N^{1-\rho}$. A pair $(a,x)$ of distinct points is light when the number of points of $P$ on its circle about $a$ is less than $N^e$.

For arbitrary domains $A,B\subseteq P$ of sizes at least $N/L^8$ the fraction of nonlight distinct pairs in $A\times B$ is $o(1)$ uniformly. Here is why the weak theorem suffices. Let $m=\lfloor N/L^8\rfloor$. Sample independent uniform $m$-subsets of $A,B,P$ and take their union. Conditional on a given nonlight $(a,x)$ being selected by the first two samples, the third sample puts at least $(3m)^{e/2}$ points on its full circle with probability $1-o(1)$. Indeed its expected count is at least $mN^{e-1}$ and its variance is at most its mean. The weak theorem at exponent $e/2$ on the union, which has between $m$ and $3m$ points, permits only $o(m^2)$ such ordered pairs. Taking expectations proves the assertion. Coincidences also cost $o(1)$ in any fixed product.

In §§2–3 of the dense drawing argument, all discarded counts **after** the lightness and distinctness requirements save a fixed power of $N$ in the ambient product. More precisely these include the $O(N^{10d_w})$ exceptional points on multiple rich curves, the strict slack in the folding inequalities $2\sigma+5\sum_{h<i}d_h+we<d_i$, the prefix error $O(N^{k-1+je}T)$ in a $k$-cycle with $j=k-2$, the independent-quadruple error $O(N^{k-1+4\sigma})$ and the plane error $O(N^{k+3\sigma-d_1})$. The lists and curves use the original ambient $P$. Each deletion therefore still costs $o(1)$ of a fixed product where any coordinates have domains of size at least $N/L^8$. We use the following conclusions.

* On a retained path of $j$ edges a fixed record and **both** endpoint locations allow at most $2^j$ paths.
* On a retained $k$-cycle ordered about a pin $a=x_0=y_0$ with a competitor of the same record, either $a,x_{k-2}$ lie on a common rich line or, for an isometry $U$ fixing $a$ and $I\subseteq\{1,\ldots,k-1\}$,
  $$
  y_t=U\left(\prod_{i\in I,\ i>t}^{\searrow}s_{L_i}\right)x_t .
  $$
  Here $s_{L_i}$ is reflection in the unique rich line through $x_i$, larger indices on the left. Richness means at least $N^{1-d_w}$ points. The full product fixes $a$.

Impose the open-path requirement on every proper subpath as needed. Only finitely many restrictions are used. In particular once the location of any other cycle vertex is fixed together with the pin and the record, both arcs together allow at most $2^k$ retained drawings.

## 2. Preparing the ambient pins

Use a small auxiliary error $\xi>0$. Constants below may depend on $w,\xi$. By the rotation estimate of §4 of the dense drawing manuscript, from $P\times P$ we can retain a set $E$ of light pairs, missing at most $\xi^2 N^2$ pairs, for which
$$
 \sum_{a\in P}\sum_g m_a(g)^2\le C_\xi N^3,\qquad
 m_a(g)=\#\{z:(a,z)\in E,\ gz\in P\}.
$$
Here $g$ runs over rotations about $a$ with nonzero contribution. Apply the estimate with a smaller tolerance and use the weak pair theorem. Its heavy pin exclusion is empty eventually by the assumption on lines. Retain in $P_0$ only pins missing at most $\xi N$ partners and satisfying $\sum_g m_a(g)^2\le C_\xi N^2/\xi$. At most $2\xi N$ pins are lost. This choice is independent of $S$.

In a cycle step the pin domain $A$ will be either $S$ or $P$. For **ordinary** free vertices (those with domain $P$) we can require $(a,z)\in E$, losing at most $\xi$ of the assignments per requirement, and have
$$
                  \sum_{a\in A,g}m_a(g)^2\ll_\xi |A|N^2 .            \tag{1}
$$
For $A=P$ use the aggregate estimate directly.

## 3. A cycle with at most one additional restricted vertex

Let the pin range over $A$ as above. Among the other vertices at most one, denoted $b$ when present, has domain $S$. Denote by $V$ the product of the sizes of all these domains including $A$. We prove that at arbitrarily small fixed relative cost we can bound multiplicity by a constant for the given pin and record. Start with §1. Delete assignments with any ordinary free vertex on a common rich line with the pin. For fixed $a$ this costs $o(N)$ choices at each such vertex since there is at most one rich line through $a$. Split the drawings into two classes according to whether $a,b$ lie on a common rich line, using just the negative class if there is no $b$. It suffices to bound multiplicity separately on these classes.

### A common rich line

If $b$ is adjacent to $a$, the fixed radius allows at most two positions for $b$ on the unique rich line through $a$, and each position gives at most $2^k$ retained drawings by §1. Otherwise, if possible, order the cycle so $x_{k-2}$ is ordinary. This works except on a 4-cycle with opposite terminals. In the displayed comparison formula of §1 no ordinary index can occur in $I$ after a deletion of relative size $o(1)$. In fact let $i$ be the largest ordinary index in $I$. Any subsequent reflection is at $b$ and fixes $a$. Holding the other original entries fixed, the lower-index reflections send $a$ to a determined point $a'$. If $a'=a$, the $i$-th line must contain $a$, already excluded. Otherwise it is the perpendicular bisector of $a',a$, costing $o(N)$ choices of $x_i$. Sum over the bounded number of subsets. Thus $y_b=U x_b$ in vertex-index notation, so the competitor's point at $b$ lies on this same line at a fixed radius. Again there are at most two possibilities followed by the arc bounds.

**Opposite vertices of a 4-cycle.** Write the drawing as $(a,z,b,t)$ and the competitor as $(a,z',b',t')$, using vertex names also for positions. Both $b,b'$ are on the same unique rich line through $a$. Center at $a=0$ and take that line as real axis. Delete assignments with $\operatorname{Re} z=\operatorname{Re} t$ at relative cost $o(1)$ by the line hypothesis. Equal radii $|b|=|b'|$ already give bounded multiplicity by the arc argument. For unequal radii put
$$
 h=(b,b')/(b^2-b'^2)\in\mathbb R^2 .
$$
Subtraction of the edge equations gives a line in the $h$-plane for each ordered match $(z,z')$,
$$
        (\operatorname{Re} z)h_1-(\operatorname{Re} z')h_2=1/2 ,
$$
and likewise for $(t,t')$. Empty equations may be ignored. The two lines are distinct because the right side is fixed and the original projections differ.

At fixed $a$ use the multiset of lines from all matches with $|z|=|z'|>0$ and $(a,z)$ light. It has size at most $N^{1+e}$. At a point $h$ let $D$ be the number of lines there with multiplicities, and $D_*$ the largest single-line multiplicity. When $D-D_*\ge T$ at least $T^2$ ordered pairs of distinct geometric lines counted with multiplicity meet there, since their number is at least $D(D-D_*)$. There are $O(N^{2\sigma})$ such $h$ per pin. Each determines $b$ by inversion, so delete these possibilities at cost $o(1)$ of $S$.

At every remaining intersection choose one largest line by a fixed tie rule. At least one of the matched vertices uses a line other than this one. If it is $t$, fix $a,z,b$. There are at most $N^{2e}$ competing prefixes $z',b'$ by lightness, hence for each prefix a determined $h$ and fewer than $T$ choices for $(t,t')$ off the largest line. Delete the resulting originals. Their relative cost is at most $N^{2e}T/N=o(1)$. Reverse $z,t$ for the other case. This proves the common-line assertion.

### No common rich line

Use the formula of §1. If $I$ is nonempty and its largest index is ordinary, the same fixed-bisector deletion as before applies. If the largest index corresponds to $b$, its line is also prescribed by the other original entries, since the case $a'=a$ was excluded. Delete these assignments when the prescribed line has fewer than $\xi s$ points of $S$, at cost $O_w(\xi)$ in relative size. There are $O_\xi(1)$ lines with at least $\xi s$ points of $S$, by counting pairs. Among the remaining comparisons of this type $|x_b-a|=|y_b-a|$ because $y_b=U x_b$. At fixed $a,y_b$ there are $O_\xi(1)$ possibilities for $x_b$ by circle-line intersection. Given these, there are at most two choices for $U$ and the remaining original entries and the subset $I$ determine every image. These comparisons therefore cost $O_{w,\xi}(V)$ in total.

It remains to count the comparisons where one isometry applies throughout, that is, $I$ empty. If there are two ordinary free indices, require their pairs with the pin to be in $E$, and exclude collinearity of the resulting triple using the line hypothesis. Split by orientation sign of that triple. For a comparison within a sign class, $U$ must be a rotation. Thus (1), times the number of ways to choose the other original entries, gives $O_{w,\xi}(V)$ comparisons. Splitting by a sign costs at most a factor of two on recombining the multiplicities. We may split into signs before counting all types.

### The triangle with one ordinary and one restricted free vertex

Only the $I$ empty comparisons need further treatment. Write $z$ for the ordinary vertex, and require $(a,z)\in E$. Split by the sign of $(a,b,z)$, excluding collinear triples at cost $o(1)$ since $z$ ranges over $P$. For the restricted vertex we need a second rotation estimate.

Partition the pin domain $A$ into groups $A_j$ of sizes between $s$ and $2s$ (one group if $A=S$). Apply the rotation lemma to $Q_j=A_j\cup S$ with tolerance small in terms of $\xi$, so $s\le |Q_j|\le3s$. On the pins of $A_j$ lying on none of its heavy lines, this gives a retained relation $E_j\subset A_j\times S$ missing at most $\xi s^2$ pairs on these pins, including the nonlight pairs in $Q_j$ by the weak theorem there. These lightness tests are additional to the original ambient ones. Each $Q_j$ has $O_\xi(1)$ heavy lines for its fixed threshold. On those lines the number of triples $(a,b,b')\in A_j\times S^2$ with $|a-b|=|a-b'|$ is $O_\xi(s^2)$. Indeed each distinct target pair admits at most one such pin on a given line unless the line is its bisector, in which case reflection determines the partner and the total is still $O(s^2)$ per line. The diagonal has the same bound. For each triple and choice of $z$ a bounded number of isometries, hence of images of $z$, are possible. This costs $O_\xi(|A|sN)$ over all groups.

On the other pins impose $E_j$ on $(a,b)$ at aggregate relative loss at most $\xi$. For $a\in A_j$ put
$$
   m'_a(g)=\#\{b:(a,b)\in E_j,\ gb\in S\}.
$$
The rotation estimates on $Q_j$ give $\sum_{a\in A,g}m'_a(g)^2\ll_\xi |A|s^2$ by summing the $O_\xi(s^3)$ estimates over groups. Thus (1) and Cauchy–Schwarz bound the same-sign rotation count by
$$
 \sum_{a\in A,g}m'_a(g)m_a(g)\ll_\xi |A|sN=O_\xi(V).
$$
This handles the last case.

Consequently, on the retained cycle drawings the sum of the squared multiplicities at fixed pin and record over all pins and records is $O_{w,\xi}(V)$. The sum over the common-line class obeys this estimate directly from its bounded multiplicity. Recombining classes costs only a fixed factor. Delete classes of multiplicity above a sufficiently large constant to lose at most another $\xi V$ drawings. This proves the cycle claim with loss $O_w(\xi)+o(1)$.

## 4. Assembly

Begin at terminal $u$. As in §6 of the dense drawing manuscript, each remaining connected component has at least two edges into the already included vertices, since a unique such edge would be a bridge. Connect two such edges by a simple path using only new vertices internally. This adds a cycle rooted at one old vertex or a path between two distinct old vertices. Repeat until all vertices are included. At every cycle step the pin domain is $S$ or $P$ and at most one new vertex has domain $S$ because $u$ is already present. Hence §3 applies. At open steps use §1. Lift each loss to the full product by freely choosing all unrelated entries. Keep all injective assignments satisfying the finitely many restrictions. The pin and the record determine each step up to a fixed bounded multiplicity, so their product bounds the full multiplicity. Extra edges only impose more restrictions.

Repeat starting at $v$ with the same $E,P_0$, and intersect the two families. Choose $\xi$ sufficiently small in terms of $w,\epsilon$ and then $N$ sufficiently large. The total relative loss is at most $\epsilon$, giving the statement.
