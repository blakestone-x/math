# Grafting a cubic core without increasing line-graph signature defect

For a connected simple graph \(X\), write \(c(X)=|E(X)|-|V(X)|+1\) and \(s(L(X))\) for the number of positive minus negative adjacency eigenvalues of its line graph. Define
\[
D(X)=2s(L(X))-c(X)-1.
\]

**Theorem.** Let \(C\) be a finite connected cubic multigraph, counting loops twice. Let \(B\) be a subdivision of \(C\) that is simple, and \(H\) a connected simple host. Assume \(H\) and \(B\) are edge-disjoint, meet in a nonempty set \(S\) of original vertices of \(C\), and have simple union \(G\). If \(C-S\) is simple, then \(D(G)\le D(H)\). In particular this applies to every connected simple cubic core, even with bridges, and to multigraph cores when all loops and parallel pairs meet the attachment set.

## Proof

Write \(k=|S|\), \(N=|V(C)|\), and \(M_X=Q(X)-2I\), where \(Q\) is the signless Laplacian. The unsigned incidence matrix and its transpose give the same nonzero squared singular values, so
\[
s(L(X))=\operatorname{sig}(M_X)-c(X)+1,\qquad
c(G)-c(H)=N/2+k.
\]
Here \(\operatorname{sig}\) is positive minus negative inertia. Pinning \(S\) to zero splits the form of \(G\) into the pinned forms of \(H\) and \(B\). The two corrections to the difference of signatures are each at most \(k\), by interlacing. Thus
\[
\operatorname{sig}(M_G)-\operatorname{sig}(M_H)
   \le 2k+\operatorname{sig}(M_B\text{ with }S\text{ pinned}).
\]

In the pinned form of \(B\), every unpinned branch vertex has diagonal 1 and every internal subdivision vertex has diagonal 0. Eliminating pairs of adjacent internal vertices splits off a positive-negative pair and leaves a signed link. An odd-length path therefore contributes a term \(\pm2x_ux_v\). An even-length path leaves one internal variable \(z\) with term \(2z(x_u\pm x_v)\) up to signs. These remaining internal variables pair hyperbolically against the independent equations \(x_u\pm x_v=0\); dependent equations leave null directions. The resulting signature is the unit-diagonal signed-link form restricted to the equation and pin space. This reduction also holds if a terminal is pinned; a loop of \(C\) has its terminal pinned by hypothesis and contributes zero signature.

A unit-diagonal block on \(t\) branch coordinates with an acyclic matching of size \(h\) has signature at most \(t-h\), as in the [acyclic-matching obstruction](forest-bounds.tex). Briefly, restrict to one line for each matched edge, chosen opposite to its sign: the two diagonal squares cancel if the edge is a term, and the line is forced to zero if the edge is an equation. All other coordinates are zero. Terms and equations between the chosen lines form a forest, even after contracting equation edges and deleting pinned coordinates, since the matched endpoints induce a forest. Its bipartite quadratic form has signature zero. Intersecting the \(h\)-dimensional subspace with the equation space has codimension at most \(t-h\), giving the bound.

Let \(a,b,d\) count the components of \(C-S\) isomorphic to an isolated vertex, \(K_{2,3}\), and a once-subdivided \(K_4\), respectively. There is no \(K_{3,3}\) component: all its vertices would have their original degree 3 within it, contradicting connectedness and nonempty \(S\). Every isolated vertex or \(K_{2,3}\) component consumes three edges across the cut, so \(a+b\le k\). Applying [Fürst–Rautenbach, Theorem 2](https://arxiv.org/abs/1710.10076) to the nonisolated components after deleting the \(d\) subdivided-\(K_4\) components gives an acyclic matching of size
\[
h\ge (N-k-5d-a-b)/4.
\]

Each subdivided-\(K_4\) component in fact has signature at most **3**, even with an optional pin at the subdividing vertex. With at least two independent constraints the dimension is at most 3. If there is exactly one independent constraint, it is a pin at that vertex or an equation on a single edge. Distinct internal edges give nonproportional equations, so there can be no additional constraint in this case. There is an unconstrained edge with both endpoints outside the support of the sole constraint; assigning opposite signed unit values on that edge gives a nonzero isotropic vector in the four-dimensional space. This rules out positive definiteness. If there are no constraints, signature at least 4 in dimension five would require a positive semidefinite form of rank at least four. But in a positive semidefinite Gram matrix, an edge of value \(\pm1\) between unit diagonal entries makes the two unit vectors parallel. Connectivity would force all five vectors parallel and hence the graph to be complete, a contradiction. The only boundary edge of this component meets the subdividing vertex, so it can impose no other type of pin.

It follows that the pinned \(B\) signature is at most \(N-k-h-2d\). Since
\[
h+2d\ge (N-k-a-b+3d)/4\ge (N-2k)/4,
\]
we get \(2(\operatorname{sig}M_G-\operatorname{sig}M_H)\le3(N/2+k)\). Substituting the incidence identity gives \(D(G)\le D(H)\).

## Scope and verification

The [exact checker](verify_graft_exception.js) computes inertia by integral Schur complements and covers all \(4^7\) signed-term/equation assignments on the exception block, both with and without its boundary pin. The maximum signature was 3 in 32,768 cases. The argument above is independent of that enumeration.

The theorem excludes rank-14 signature 8 and rank-15 signature 9 for this graft class: a graft adds at least two cycles and the existing [exact bounds](forest-bounds.tex) cover the resulting host ranks at most 12 and 13, respectively. Host rank zero uses the tree case of [Paone–Paone, Proposition 5.2](https://aletheia-technologies.it/research/line-graph-signature-beyond-the-2-core/reader/). The unrestricted rank-14 and rank-15 problems remain open here.
