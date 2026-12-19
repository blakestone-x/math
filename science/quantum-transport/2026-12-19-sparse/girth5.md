# Six active probes without triangles or squares

Consider a finite **symmetric unitary** matrix on two one-mode leads and one-mode probes. Draw a graph using the nonzero probe-to-probe entries off the diagonal. A component is active if one of its probes meets a lead.

**Theorem.** If the graph has no triangles or squares, all active components together have at most six vertices. This bound is attained. In particular the same sharp bound holds for the structural graph of a symmetric rational unitary, and the [contact-count obstruction](../2026-12-19-ring/ring.md) gives a uniform positive gap from the unrestricted power ceiling.

This extends the [short girth-six argument](girth.md). A single energy witnessing the structural support suffices. Unlike the shorter proof, one case below uses symmetry of amplitudes.

## 1. Local constraints

Write $u_j\in\mathbb C^2$ for column $j$ projected onto the lead rows. The absence of triangles and squares gives the following facts from the [short proof](girth.md).

* At distance two the projections have nonzero inner product, since the columns share exactly one internal row. At distance greater than two the projections are orthogonal.
* At a degree-three vertex the neighbors' projections are pairwise independent. The three neighbor columns restricted to the lead rows and the central row are a nonzero orthogonal basis of $\mathbb C^3$. The same argument bounds every degree by three.

If two components are active then within either one all projections lie on a line. This excludes a degree-three vertex and excludes a path of four vertices as a component. On a cycle of length at least six opposite or sufficiently separated projections would be nonzero and orthogonal. On a five-cycle the one-dimensional constraint alone needs an extra argument given below.

Indeed, for a five-cycle on one line apply a diagonal unitary congruence to give all projections the same direction with positive real coefficients. If $b_i$ is the symmetric entry on consecutive edge $i,i+1$ with indices modulo five, orthogonality at distance two forces $\bar b_i b_{i+1}<0$ for all $i$. The product cannot be negative. Thus two active components have at most three vertices each. There cannot be more than two, since projections on distinct components are orthogonal.

It remains to exclude a single active component of size $n\ge7$. All its projections are nonzero, since each vertex has a distance-two partner. A vertex with no such partner would be adjacent to the entire component, contrary to the degree bound. By the five-consecutive-vertices argument in the short proof, there is at least one vertex of degree three.

For each vertex put
$$
         X_j=\frac{u_j u_j^\dagger}{\|u_j\|^2}-\frac12 I_2 .
$$
These traceless Hermitian matrices have equal nonzero norm. Parallel lines give equal matrices and orthogonal lines give opposite matrices. Two matrices from neighbors of a degree-three vertex are linearly independent over the reals, since the lines are distinct and nonorthogonal. Moreover the three neighbor matrices admit a strictly positive linear combination equal to zero, which we call the triple relation. Indeed normalize the three restricted orthogonal columns to unit norm and take the top two rows. Their row Gram matrix is $I_2$. Taking the traceless part gives the relation with strictly positive coefficients.

## 2. A vertex of degree three cannot have a partner at distance three

Fix any degree-three vertex $x$. Its three neighbors define three branches. Each vertex at distance two belongs to a unique branch according to its parent, by the absence of squares. There are no vertices at distance four or more, since their projections would be orthogonal to all three independent pairs at $x$.

Every vertex in layer two must have an edge to another branch in layer two. Otherwise it is at distance at least three from both other neighbors of $x$. Similarly every vertex in layer three needs at least two parents in layer two from different branches. Two parents from the same branch would form a square.

All layer-three projections are parallel, being orthogonal to $u_x$. Two such vertices must be adjacent. Otherwise they must be at distance two, but a common layer-two parent has only one spare edge after its parent and its required cross-branch link. A common layer-three neighbor has at least two parents, also leaving at most one edge. Thus there are at most two vertices in layer three.

### A vertex with two parents

Suppose $y$ in layer three has just two parents $t,u$, from branches $p,q$ respectively. Denote the omitted branch by $v$. Then $u_v$ is parallel to $u_x$, since both are orthogonal to $u_y$. Every layer-two vertex is at distance at most two from $v$, because its projection has nonzero inner product with $u_x$. In particular $t,u$ must each attach to a child of $v$, respectively $w,z$. These children are distinct by the absence of squares through $y$. The neighbor sets of $t,u$ are now full.

If $y$ is the only vertex in layer three, it has degree two. Neither $p$ nor $q$ has any further child. Such a child would be at distance at least three from $y$ by saturation of $t,u$, hence have a projection parallel to $u_x$, forbidden at its degree-three parent. Thus $w$ is at distance at least three from $q$ and $z$ from $p$. It follows that
$$
              X_w=-X_q,\qquad X_z=-X_p,\qquad X_v=X_x .
$$
The triple relations at $x$ and $v$ now put $X_x$ in both the strictly positive and strictly negative spans of the independent $X_p,X_q$, impossible.

If there are two layer-three vertices, they are adjacent and each has two parents. Both omit the same branch since their projections are parallel and the three neighbors of $x$ have distinct projection lines. Their four parents are distinct and fill the $p,q$ branches. Each parent needs an edge to one of $w,z$, filling all remaining slots. This is a cubic graph on twelve vertices.

In that cubic graph every vertex has ten vertices in its closed radius-two ball and hence two at distance three. Applying the same argument at each vertex shows that each has a parallel neighbor, namely the omitted branch. This neighbor is unique by independence, and no non-neighbor can be parallel since all distance-two pairs meet at a degree-three vertex. Hence there are six pairs of parallel lines. Each pair has an orthogonal pair from layer three, unique because the lead dimension is two.

Consider the parallel pair $x,v$. Its four outside neighbors $p,q,w,z$ belong to four distinct pairs. Two from the same endpoint cannot be parallel, and a parallel pair across endpoints would form a square. These four pairs therefore exhaust the other pairs besides $x,v$ and its orthogonal pair. The matrices $X_p,X_q$ are independent, so $X_w,X_z$ are precisely $-X_p,-X_q$ in some order. The same two triple relations give the same contradiction.

### A vertex with three parents

The preceding exclusions apply with any degree-three vertex as root. The only possibility left in layer three is a single $y$ with three parents, one in each branch. All three parents have degree three by the cross-branch rule. Looking back from $y$ shows the three neighbors of $x$ have degree three as well. Hence the component has $1+3+6+1=11$ vertices, including at least eight of degree three. It cannot be cubic by parity. But the radius-two ball of a vertex of degree at most two has size at most seven. Some degree-three vertex would therefore be at distance three or more from that low-degree vertex, already excluded since any layer-three vertex must have three parents. This finishes Section 2.

## 3. Classifying the remaining graphs

Every degree-three vertex now has the entire component in its radius-two ball. If no two degree-three vertices are adjacent, the three branches at one such vertex each have at most one child. To reach seven vertices they must each have exactly one, and the three children form a path by the cross-branch rule and absence of triangles.
For branches $p,q,r$ and corresponding children $a,b,c$ in path order, $X_a=-X_r$ and $X_c=-X_p$ by distance three. The triple relations at the root and at $b$ give opposite strict signs for the coefficients of $X_q$ in the basis $X_p,X_r$.

Otherwise choose adjacent degree-three vertices $p,q$, with remaining neighbors $a_1,a_2$ and $b_1,b_2$ respectively. These four vertices are distinct and independent in the graph, since triangles and squares are absent. Each remaining vertex must be within distance two of both $p,q$, so is adjacent to some $a_i$ and some $b_j$. Each such pair allows at most one vertex, denoted $c_{ij}$, and no $c_{ij}$ can have another $a$ or $b$ neighbor. Two $c$ vertices can be adjacent only at opposite corners of this two-by-two array. At least one corner is present. Exchange the two sides and permute indices as needed.

* If a row or column is empty, say row two, $a_2$ is at distance three from both $b_1,b_2$, contradicting independence at $q$.
* If three corners are present with $c_{22}$ missing, $c_{11}$ is at distance three from both $a_2,b_2$, making their projections parallel. But $a_2,b_2$ have distance at least three from each other.
* If exactly the two diagonal corners are present and are not adjacent, $c_{11}$ again forces $u_{a_2},u_{b_2}$ parallel. Now $a_1$ has distance two to $a_2$ and distance three to $b_2$, impossible.
* If all four corners are present, all $a_i,b_j$ have degree three. In order that $c_{2j}$ be within distance two of $a_1$, both diagonals between opposite corners have to be present. This gives the Petersen graph, excluded below.
* The final possibility is two diagonal corners joined by an edge. This needs a phase argument in Section 5.

## 4. Excluding the Petersen graph

Identify vertices with the two-element subsets of $\{1,2,3,4,5\}$, edges joining disjoint subsets. Explicitly take $p=12$, $q=34$, $a_1=35$, $a_2=45$, $b_1=15$, $b_2=25$ and $c_{ij}$ the pair disjoint from $a_i,b_j$. For every three distinct labels $i,j,k$ the matrices $X_{ij},X_{ik},X_{jk}$ thus have a triple relation. Write $Y_i=X_{1i}$ for $2\le i\le5$. For distinct $i,j>1$, $X_{ij}$ is a strictly negative linear combination of $Y_i,Y_j$. Substitution in the relations for $i,j,k>1$ shows every three of the four matrices $Y_i$ have a strictly positive combination summing to zero. This is impossible. The independent $Y_2,Y_3$ would express both $Y_4,Y_5$ with strictly negative coefficients, contradicting the relation on $Y_2,Y_4,Y_5$.

## 5. The eight-vertex phase obstruction

It remains to exclude diagonal corners $c_{11},c_{22}$ joined by an edge. Reorder the four degree-two vertices and four degree-three vertices as
$$
 (a_1,a_2,b_2,b_1)=(s_0,s_1,s_2,s_3),\qquad
 (p,c_{22},q,c_{11})=(h_0,h_1,h_2,h_3).
$$
Each $h_j$ meets $s_j,s_{j+1},h_{j+2}$ with indices modulo four. The projections at $s_j,s_{j+2}$ are orthogonal. Use a unitary change of the two lead rows by congruence and diagonal phase congruences on the probe ports. This makes the projections of $s_j$ positive multiples of the real vectors $e(\alpha_j)=(\cos\alpha_j,\sin\alpha_j)^\top$ with
$$
 (\alpha_0,\alpha_1,\alpha_2,\alpha_3)=(0,\phi,\pi/2,\pi/2+\phi),
 \qquad 0<\phi<\pi/2.
$$
Indeed the first two lines are independent and nonorthogonal and the last two are their perpendiculars. Extend by $\alpha_{j+4}=\alpha_j+\pi$.

At $h_{j+2}$ the triple relation makes $X_{h_j}$ a strictly positive combination of $X_{s_j},X_{s_{j+1}}$. For a real projection direction $e(\alpha)$ the matrix $X$ is represented by $(2X_{11},2X_{12})=(\cos 2\alpha,\sin 2\alpha)$. The double-angle gap is strictly less than $\pi$. Hence $X_{h_j}$ is real and a further diagonal phase choice makes $u_{h_j}$ a positive multiple of $e(\beta_j)$ for
$$
                     \alpha_j<\beta_j<\alpha_{j+1}.
$$

For indexing, each shift of a vertex by four now denotes the **negative** of its coordinate vector, on rows and columns alike. This convention is consistent with $\alpha_{j+4}=\alpha_j+\pi$, $\beta_{j+4}=\beta_j+\pi$. Write the symmetric entries as
$$
       B_j=S_{h_j,s_j},\qquad C_j=S_{h_j,s_{j+1}},\qquad
       D_j=S_{h_j,h_{j+2}}.
$$
For $s_j,s_{j+1}$ the only common internal row is $h_j$. Their lead projections make an acute angle, so $\bar B_j C_j$ is strictly negative real. The same holds for $\bar C_j B_{j+1}$ by using $h_j,h_{j+1}$ with common row $s_{j+1}$, since $\beta_{j+1}-\beta_j<\alpha_{j+2}-\alpha_j=\pi/2$. Thus all $B_j$ have the same phase.

Finally $s_j,h_{j+2}$ meet only in row $h_j$ internally, and the angle $\beta_{j+2}-\alpha_j$ lies strictly between $\pi/2$ and $\pi$. Hence $\bar B_j D_j$ is strictly positive real. All $D_j$ have the same phase, contradicting $D_{j+2}=-D_j$ by symmetry and the sign convention. This eliminates the last case.

The [six-vertex examples](girth.md) have no triangles or squares. They prove sharpness of the support count. They do not assert any specified power.

## 6. Why both excluded cycle lengths matter

Allow triangles but still forbid squares. Start with the three-leaf star example in [the short proof](girth.md). Add a reflecting port at each leaf and mix that leaf and its new port by a real two-dimensional rotation under congruence. Choose angle $\pi/4$ and reflection amplitude one. Each leaf diagonal differs from one, so the two new vertices are adjacent. Both meet the center and a lead. This produces three triangles with a common center, seven contact probes and no square.

Allow squares but still forbid triangles. With $m\ge2$, let $u$ be the constant unit vector of length $m$. Use two groups of $m$ probes with internal block
$$
        \begin{pmatrix}0&I-uu^\top\\ I-uu^\top&0\end{pmatrix}.
$$
Swap the two null directions, one in each group, with the two leads. The resulting symmetric orthogonal matrix has complete bipartite internal graph and $2m$ contact probes.
