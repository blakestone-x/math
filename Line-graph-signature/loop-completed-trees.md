# Exact bounds at ranks 14 and 15 for loop-completed trees

Start with a finite subcubic tree \(T\) on \(n\) vertices and complete each missing incidence to degree three by attaching a distinct new vertex with one loop. Call the resulting cubic multigraph \(C(T)\). If a connected simple graph \(G\) admits this cubic expansion, then
\[
 s(L(G))\le7\quad(n=12),\qquad
 s(L(G))\le7\quad(n=13).
\]
These are cycle ranks 14 and 15, respectively. The class includes the family on which the repository's acyclic-matching bound alone is sharp as an obstruction. The claim includes arbitrary subdivisions and pendant trees as allowed by the expansion relaxation; it does not resolve either unrestricted rank.

## Reduction and bounded search

Use Lemma “the cubic form” in [Acyclic matchings and sharp line-graph signatures](forest-bounds.tex), specifically its **first** (paid) relaxation. It bounds \(\mu=s(L(G))+c(G)-1\) by the signature of a unit-diagonal signed form on the equation space minus the payments. A path is represented by a signed term, a signed equality, or deletion at cost one; a paid vertex charge increases its diagonal by two. The lemma already accounts for subdivisions and pendant trees.

Let \(J=2n+2\) be the number of cubic vertices; the cycle rank is \(c=J/2+1=n+2\). Gauge away signed link choices on the underlying tree by changing signs of coordinates. An odd loop is maximized by its positive contribution \(+2x^2\), which dominates the negative sign and any deletion or tautological loop equality. The only other potentially useful loop option is the negative equality \(x=-x\), pinning its coordinate.

Ordinary link equalities contract a forest and are independent. Among loop pins on a contracted component, retain just one: any redundant pin may be replaced by a positive loop term because the component is already zero. In this normalized representation, let \(d\) count the independent equalities, pins, and paid deletions and charges. The score is at most \(J-d\) by dimension and the payments. Thus \(d\ge7\) already gives at most 19 at rank 14 and 21 at rank 15. It remains to enumerate \(d\le6\).

## Exact rooted dynamic program

Root the ordinary tree at an old leaf. A state stores \(d\), the score already eliminated (signature minus payments), and one boundary form at root coordinate \(x\):
- \(R(r)=r x^2\) with rational \(r\);
- \(H=2xz\) with an independent free \(z\);
- \(P_0\), the constraint \(x=0\).

At an ordinary vertex begin with \(R(1+2k)\), and at a loop vertex begin with \(R(3+2k)\), for \(k\) paid charges. The loop vertex may instead start pinned. If a child is joined by an equality, identify its terminal with \(x\), add its residual, and increment \(d\). If the child link is deleted, close the child's residual and pay one. For a term \(2xy\) linking parent \(x\) and child terminal \(y\), a child \(R(r)\), \(r\ne0\), gives signature \(\operatorname{sgn}(r)\) and shift \(-x^2/r\) by Schur complement. A child \(R(0)\) gives \(H\). A child \(H\) splits off a hyperbolic plane after completing its free variable, and a child pin contributes zero. Pinned residuals override other residuals; coupling residuals absorb regular diagonals by shifting their free variable. Closing at the root adds zero for a pin or a coupling and \(\operatorname{sgn}(r)\) for a regular residual.

For a fixed \(d\), retain the best score for each residual. Among regular residuals a larger coefficient and at least as large a score dominate a smaller coefficient: it is a positive semidefinite update on the shared terminal, valid under all remaining restrictions and external couplings. No floating point is used.

Every old tree has a leaf. Removing a chosen old root leaf leaves a nonplane rooted tree with at most two children per vertex. Generate these shapes recursively by taking zero, one, or an unordered pair of smaller shapes. Restore the leaf and insert the required loop vertices. Multiple roots of a single unrooted tree may be enumerated; this does not affect the upper bound.

| Rank | Old vertices | Rooted shapes | Histogram of per-shape maximum score, \(d\le6\) |
|---:|---:|---:|---|
| 14 | 12 | 451 | \(18:273,\ 19:172,\ 20:6\) |
| 15 | 13 | 983 | \(19:242,\ 20:675,\ 21:66\) |

The [Python checker](verify_loop_completed_trees.py) computes these exact histograms using rational arithmetic. A separate BigInt rational implementation reproduced both histograms. Combined with the \(d\ge7\) dimension bound, the scores are at most 20 and 21, respectively, giving the stated signatures after subtracting \(c-1\).

## Sharpness witnesses

Use the old trees below; for each degree deficit attach a fresh terminal by a bridge and put a 5-cycle through that terminal. Unless specified otherwise, all tree links and terminal bridges have length one.

- Rank 14: old edges \((0,1),(1,2),(1,3),(3,4),(3,5),(5,6),(5,7),(7,8),(7,9),(9,10),(9,11)\). Subdivide each of \((1,3),(3,5),(5,7),(7,9)\) once.
- Rank 15: old edges \((0,1),(1,2),(2,3),(3,4),(4,5),(4,6),(6,7),(6,8),(8,9),(8,10),(10,11),(10,12)\). Subdivide each of \((0,1),(4,6),(6,8),(8,10)\) and the new bridge at old vertex 2 once.

The [direct verifier](verify_loop_tree_witnesses.js) builds the original simple graphs, constructs their line-graph adjacency matrices, and checks their inertia by exact integer Schur pivots, without using the relaxation or the rooted search. The positive/negative/zero inertias are respectively \((53,46,0)\) and \((57,50,0)\). Both signatures are 7, so the class maximum is exactly 7 at both ranks.
