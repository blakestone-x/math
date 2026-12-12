# A sharp signature bound for complex incidence matrices

*Research note, 12 December 2026. This is an AI-assisted proof proposal. The combinatorial input is Theorem A of the [all-ranks manuscript](https://github.com/blakestone-x/math/blob/main/Line-graph-signature/all-ranks/proof.tex), examined in the [accompanying audit](README.md). The argument below proves the spectral implication independently of the finite census.*

## Statement

Let $G$ be a finite connected loopless multigraph, with $n$ vertices, $m$ edges and cycle rank $c=m-n+1$. Let $B$ be a complex vertex-by-edge matrix. In each column put a complex number of modulus one at each endpoint and zero elsewhere. Write $\sigma$ for positive inertia minus negative inertia, counting multiplicities and ignoring zero eigenvalues.

**Theorem, conditional on Theorem A.** For all such $G,B$,

$$
\sigma(B^*B-2I_m)\ \le\ \left\lfloor\frac{c+1}{2}\right\rfloor .
$$

For every $c\ge0$ equality is attained by a simple graph with ordinary unsigned incidence and with $B^*B-2I_m$ nonsingular.

This convention fixes the overall sign. For ordinary simple graphs $B^*B-2I_m$ is the adjacency matrix of the line graph. For parallel edges the two shared endpoints both contribute. For an oriented real incidence matrix the nonzero eigenvalues of $BB^*$ are those of the ordinary Laplacian. In particular the theorem also bounds the excess of Laplacian eigenvalues above two over those below two by $c-1+\lfloor(c+1)/2\rfloor$.

Incidence phases constrain the line-graph weights. On a simple root, the product around a triangle from three edges at a common vertex is one. Arbitrary gains on the line graph lie outside the claim. For example, the negative adjacency matrix of $L(K_{1,3})$ has signature one at rank zero. For related conventions see [Reff, *Oriented gain graphs, line graphs and eigenvalues*](https://doi.org/10.1016/j.laa.2016.05.040).

## 1. Reduction to branches

Put $M=BB^*-2I_n$ and $s=\sigma(B^*B-2I_m)$. The two unshifted Gram matrices have identical nonzero spectra, so

$$
s=1-c+\sigma(M).
$$

The diagonal at a vertex is its degree minus two. Each edge gives a Hermitian term $2\operatorname{Re}(\bar x u y)$, with $|u|=1$. All degrees count multiplicity. We use three elementary facts about Hermitian forms.

- Restricting to a subspace of complex codimension $j$ changes signature by at most $j$, by interlacing.
- Increasing a form in positive semidefinite order cannot decrease its signature. A rank-one change of a form on the same space changes signature by at most two.
- A variable $z$ occurring only in $2\operatorname{Re}(\bar z\,\ell)$ for a linear functional $\ell$ contributes signature zero and restricts the rest to $\ker\ell$. If $\ell$ vanishes identically, simply discard $z$. Otherwise take $\ell$ as one coordinate and shift $z$ to absorb every remaining term involving that coordinate. The two coordinates form a hyperbolic plane.

In particular the third rule applies after any previous restrictions, whether or not the original equations were independent.

**Trees.** Each pendant tree can be rephased to have all coefficients one, starting at the attachment vertex. For a tree with one edge to its parent, let $a$ be the root pivot after eliminating the descendants, $l$ the negative of the eliminated tree's signature and $t$ the total correction to the parent's diagonal, including its extra degree. Then

$$
a=-1+\sum_i t_i,\qquad
l=\sum_i l_i-\operatorname{sgn}(a),\qquad
t=1-1/a .
$$

Every pivot is an odd integer divided by an odd integer, by induction from $-1$ at a leaf. Each correction has even numerator and odd denominator. The following statements therefore hold by induction as well.

- $l\ge0$. If all child losses vanish, their corrections vanish and $(l,t)=(1,2)$. Otherwise the sum of their losses is at least one.
- If $l=0$, exactly one child has loss one and the pivot is positive. Its correction must exceed one, hence must be two by the next assertion applied to this child. Thus $a=1$ and $t=0$.
- If $l=1$ and some child has positive loss, their losses sum to two and $a>0$, giving $t<1$. The other possibility is $t=2$.

For a standalone tree the root pivot becomes $a-1$. If $l=0$ this changes a positive pivot to zero. If $l\ge1$ the change cannot increase signature. Thus $\sigma(M)\le-1$, proving the rank-zero case.

For $c\ge1$, strip all pendant trees to leave the connected 2-core $H$. At any one core site, total loss zero gives zero correction. Total loss one permits replacing the correction by two. Total loss at least two offsets any signature increase from the diagonal change there. Consequently for a set $P$ of sites of total loss one,

$$
\sigma(M)\le \sigma\big(M_H+2\operatorname{diag}(\mathbf 1_P)\big)-|P|.
$$

Here $M_H$ uses the restricted incidence matrix and the degrees in $H$. Call each element of $P$ a charge of two with cost one. If $c=1$, the core is a cycle, possibly two parallel edges. Setting all charged coordinates to zero costs at most $|P|$ in the bound. When $P$ is empty set one arbitrary coordinate to zero instead. The remainder is bipartite with zero diagonal and has zero signature by negating one bipartition class. This gives $s\le1$.

**Path reduction.** Suppose $c\ge2$. Vertices of core degree at least three are branches. Follow paths between branches, allowing a path to return to its starting branch. First retain all branches and charged sites. Between successive retained sites, eliminate consecutive pairs of interior variables of diagonal zero. With terms on $x,v,w,y$ having consecutive phases $u_1,u_2,u_3$, elimination of $v,w$ contributes one positive and one negative direction and leaves phase $-u_1u_2u_3$ between $x,y$ by the Schur complement. Thus an odd segment gives a unit term. An even segment gives an equation $x=u y$ by the third rule above, for some unit $u$.

Within each branch-to-branch path identify successive variables connected by equations, with the indicated phases. Charges identified with a branch contribute their diagonals and costs there. Retain any relation between branches if all segments are equations. Returning to the same branch can give a tautology or force that branch to zero. These possibilities are covered by retaining the relation.

Otherwise each free internal group of $k_i\ge1$ charged sites has diagonal $2k_i$ at cost $k_i$. The groups in order have unit off-diagonals. Their internal block is positive definite. Indeed, rephase along the path to make the off-diagonals $-1$. With zero boundary values the form is the sum of squared successive differences plus $\sum_i(2k_i-2)|x_i|^2$.

If any $k_i>1$, eliminating the block gains one positive direction per group and subtracts a positive semidefinite correction. Discard the correction. The surplus cost is at least one, available to set one endpoint to zero by interlacing. Then any unit term may be inserted on the missing link because it vanishes on the restricted space.

If all $k_i=1$, eliminate one group at a time. The pivot two offsets its cost. Up to phases let the neighboring values be $X,Y$. The correction satisfies

$$
-\tfrac12|X+Y|^2\ \le\ -2\operatorname{Re}(\overline X Y),
\qquad
-2\operatorname{Re}(\overline X Y)+\tfrac12|X+Y|^2
=\tfrac12|X-Y|^2 .
$$

Replace the correction by the unit term on the right **before** the next elimination. This leaves the remaining diagonals unchanged until only the branch endpoints remain. The inequality also holds when those endpoints coincide. A single term with no free group needs no change.

Finally set each charged branch to zero at a cost of at most one per distinct branch, covered by its charges. Split each degree-$d$ branch into a tree of $d-2$ cubic vertices with $d$ exterior incidences, requiring equality on tree edges. Such a tree can be a path with enough free incidences at each vertex. Give each new vertex diagonal one, reproducing the branch diagonal $d-2$ on the equality subspace.

We obtain a connected cubic multigraph $C$, allowing loops, of order $J=2c-2$ by the degree sum in $H$. Its edge data consist of unit terms or phase equations. It can have coordinates constrained to zero. Write $W\subseteq\mathbb C^J$ for the solution space and $F$ for the resulting form. Every discarded charge and every lost link has been accounted for, giving $\sigma(M)\le\sigma(F|_W)$.

## 2. The forest bound on the form

Suppose a matching of size $b$ in $C$ induces a forest on its endpoints. A loop or two parallel edges count as a cycle. Set all other coordinates to zero. On a pair carrying a term $2\operatorname{Re}(\bar x u y)$ impose $x=-u y$. On a pair carrying the equation $x=u y$ also impose $x=-u y$. These conditions define a subspace $V$ of dimension $b$ before intersecting with $W$.

On $W\cap V$ each term pair cancels its two unit diagonals, and each equation pair is zero. Contract the matched edges. Remaining equations on the forest either relate two coordinates by a unit factor or set one to zero. Contract the former and propagate all zeros, including existing constraints. The surviving graph is a forest with only off-diagonal terms, so the restricted form has signature zero. No new diagonal can arise from a term within a contracted class, as that would require a cycle.

Since the codimension of $W\cap V$ in $W$ is at most $J-b$,

$$
s\le 1-c+J-b=c-1-b.
$$

This already proves the claim for $c=2,3$ by taking $b=0$.

## 3. Separators and parity

Induct on $c\ge4$. A bridge of the original graph joins two connected graphs $G_1,G_2$. Let $b_i$ be the greater of the signature for $G_i$ and that for $G_i$ with an extra leaf at its join vertex, with induced phases and the local bridge incidence. Then $s\le b_1+b_2$.

Indeed, in edge space the bridge adds one zero-diagonal coordinate to a direct sum. If its coupling is nonzero on the kernel, the third rule of Section 1 splits off a hyperbolic plane with no signature change. Otherwise eliminate the nonsingular parts. The residual real scalar is the sum of the two corresponding one-leaf Schur complements. If positive, at least one side gains one with a leaf. This proves the inequality in all cases.

For a one-vertex sum, separate the vertex into copies and join them by a length-four path with all new phases one. Elimination imposes equality and adds zero signature. The two end diagonals sum to $(d_1-1)+(d_2-1)$, the original diagonal. The cycle rank remains unchanged. Applying the bridge inequality to the new graph therefore bounds the original signature using smaller positive ranks whenever the two pieces have positive rank.

A bridge of $C$ has shores of ranks $a,b>0$ summing to $c$. A shore of order $N$ has rank $(N+1)/2$. A bridge corresponding to a core path gives a bridge anywhere along that path. For a bridge in a splitting tree, only that tree can meet both shores, giving a one-vertex sum on contraction. Restoring subdivisions and distributing pendant trees preserves both ranks. If either rank is even, induction on the corresponding smaller graphs, including possible extra leaves, gives

$$
s\le \lfloor(a+1)/2\rfloor+\lfloor(b+1)/2\rfloor=\lfloor(c+1)/2\rfloor.
$$

Hence if any bridges remain to consider, all have odd ranks on both sides and $c$ is even.

Delete all bridges in $C$. In a resulting component $D$ let $p$ be the internal cycle rank, $t$ the number of incident bridges and $r=p+t$. When bridges exist, summing $p$ and the $t$ outward ranks gives $c$, so $r$ is even. Without bridges $r=c\ge4$. In particular $r=3$ is excluded in either case.

A singleton with a loop has $r=2$ and needs no pairs. A singleton without a loop or a two-vertex double edge has $r=3$. A triple edge would be the whole graph at rank two. All other components have internal degrees two and three, with the degree-two vertices exactly the bridge ports.

Contract every double edge to one vertex, deleting both copies. A port in a double would leave at most one edge out of that pair, impossible in a larger bridgeless component. Two exits to the same third vertex would either leave a single bridge out or exhaust the component with $r=3$. Two pairs joined by both exits would also exhaust it with $r=3$. These are all ways a parallel edge or loop could persist. The resulting graph $U$ is simple, connected and bridgeless, since a bridge after contraction would have been a bridge before it.

For $j$ contracted pairs the degree-three and degree-two counts are $O=|D|-t-2j$ and $R=t+j$. Thus

$$
q=O/2+R=(|D|+t)/2=r-1.
$$

Apply Theorem A to get $\lfloor(r-2)/2\rfloor$ pairs. Lift each matched edge using the actual incidence of its exit. At most one vertex in each contracted pair is selected, so the induced graph upstairs embeds in the selected forest downstairs. Bridges between components cannot form a cycle.

With no bridges we obtain $b\ge\lfloor(c-2)/2\rfloor$. With bridges, the component tree has $k$ vertices, $\sum p=c$ and $\sum t=2(k-1)$. Thus $b\ge\sum_D(r-2)/2=(c-2)/2$. Section 2 now proves the stated bound.

## 4. Equality with no zero eigenvalues

Here is a direct construction in the ordinary simple case. It also gives a composition law for arbitrary hosts. Write inertia in the order positive, zero, negative.

**Square connection.** Take disjoint connected hosts $G_1,G_2$ with any chosen vertices $x,y$. Add a disjoint four-cycle $a b d e a$ and the edges $xa,by$, all new incidences one. The edge-space inertia is the sum of the two old inertias plus $(3,0,3)$.

To see this, eliminate $d,e$ in vertex space. The induced term between $a,b$ cancels the direct edge. Each of $a,b$ has pivot one. Eliminating them cancels the extra unit of degree at each anchor exactly. This adds $(3,0,1)$ to the direct sum in vertex space. The new graph has six more edges and four more vertices than the disjoint union, so the Gram correspondence adds two further negatives in edge space. No invertibility assumption on either host is needed.

A pentagon has edge-space inertia $(3,0,2)$. Two pentagons joined by a single bridge have inertia $(6,0,5)$. Indeed, keeping one anchor per pentagon and eliminating its four other vertices gives two hyperbolic planes per pentagon and a returning term $2|x|^2$ at its anchor. The remaining matrix has diagonal three and off-diagonal one, hence is positive definite. The extra edge-space dimension contributes a negative.

For rank $2k+1$ connect $k+1$ pentagons by $k$ square connections in any tree pattern. For rank $2k$, $k\ge1$, start with the bridged double pentagon and $k-1$ further pentagons, using $k-1$ square connections. Each connection adds one to the sum of the two host ranks. The resulting inertias are respectively

$$
(6k+3,0,5k+2),\qquad (6k,0,5k).
$$

The three-vertex path handles rank zero. Thus the ordinary simple lower witnesses can be chosen nonsingular at every rank. Related alternating-cycle constructions appear in [Paone and Paone, Theorem 5.3](https://aletheia-technologies.it/research/line-graph-signature-beyond-the-2-core/reader/) and [Francis and Uptain](https://arxiv.org/abs/2607.22874). No priority claim is intended.

## 5. Exact finite test

Run from this directory with Python 3.9 or newer.

```sh
python3 phase_check.py > recomputed.txt
diff -u phase_check.txt recomputed.txt
```

[The checker](phase_check.py) enumerates all connected loopless multigraphs on two through five labeled vertices with at most six edges, using sorted endpoint pairs with repetition. It takes fourth roots of unity at incidences. Unit row and column scalings preserve the Gram spectrum. Column scaling fixes the first incidence of each edge to one. Row scaling along a spanning tree, followed by column normalization, fixes the tree ratios to one. All remaining chord ratios are enumerated. Parallel slots are distinguished when assigning phases, so the counts concern assignments, not isomorphism classes.

The program works directly with the realification of $B^*B-2I$, which doubles each inertia count. It uses integer congruences and positive rescalings. It never forms the vertex-space matrix, suppresses a path or invokes Theorem A.

| Order | Labeled multigraphs | Assignments | Equality |
| ---: | ---: | ---: | ---: |
| 2 | 6 | 1,365 | 1 |
| 3 | 65 | 7,775 | 4 |
| 4 | 582 | 24,684 | 12 |
| 5 | 3,412 | 44,053 | 252 |
| **Total** | **4,065** | **77,877** | **269** |

[Recorded output](phase_check.txt) shows no violation. This census only samples a finite subgroup of the possible phases and a bounded range of orders and sizes. The proof above applies to arbitrary unit phases subject to its stated combinatorial input.
