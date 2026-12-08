# A sharp strengthening of Graffiti.pc Conjecture 157

**Theorem.** Let G be a finite nontrivial connected simple graph, let v be any vertex, and let R be the set of vertices farthest from v. Write L for the maximum number of leaves of a spanning tree, f for the number of degree-one vertices of G, and e for the number of edges with both ends in R. Then
```
L − f ≥ |{u ∈ R : degree_G(u) > 1}|,
e ≤ (L − f)(L − f − 1)/2.
```
The second bound is attained for every e that is a positive triangular number, with any prescribed number of degree-one vertices.

This proves the entire [Graffiti.pc Conjecture 157](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=90), announced August 8, 2005, and still marked open in the catalogue we checked. The conjecture asks for L ≥ f + √(2e), when v is a center maximizing the edge count of its outer distance layer.

## Proof

Choose one parent for each vertex other than v, at distance one less from v than that vertex. The parent edges form a spanning tree: every parent chain reaches v, and the n−1 edges connect all n vertices.

No vertex in R has a child, since no vertex is farther from v. Each vertex in R is therefore a leaf of this tree. Every original degree-one vertex of G is also a leaf in **every** spanning tree, because its sole incident edge must be included. Counting the union of these sets of leaves gives the first inequality.

An edge inside R cannot touch a degree-one vertex of G: both endpoints already have distinct parent edges leading toward v. Thus all e edges lie among the k vertices counted on the right of the first inequality. Simplicity gives e ≤ k(k−1)/2 ≤ (L−f)(L−f−1)/2. In particular √(2e) ≤ L−f, proving the conjecture. The single-vertex graph, if included, is trivial: e=f=0.

## Sharpness

Choose r ≥ 2 and f ≥ 0. Start with a clique on r+1 vertices, choose a vertex v of the clique, and attach f new pendant vertices to v. Since v is universal, R is the set of all other vertices; among them the r original vertices span a clique and the rest are isolated. Hence e=r(r−1)/2. The spanning star centered at v gives L=r+f, the largest possible. This makes both displayed inequalities equalities. When f=0, every vertex is a center and has the same outer edge count; for f>0, v is the unique center.

## Cross-check

Run `node check.js` with Node.js. It generates all spanning trees via Prüfer codes and checks both inequalities at each root of every connected labeled graph on 2–6 vertices (164,030 graph/root pairs). The proof above is not limited to those orders and does not depend on the checker.
