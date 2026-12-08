# Mixed loop and doubled-edge cubic expansions

Let \(G\) be a connected simple graph of cycle rank \(c\). Let \(C\) be a cubic expansion of its suppressed 2-core, with \(J=2c-2\ge6\) vertices, as in the [cubic-form reduction](https://github.com/blakestone-x/math/blob/e4f5c2489caca4624e5b0d4ecfe08abee8157e8f/Line-graph-signature/forest-bounds.tex). A **loop vertex** bears a loop, a **double unit** is a pair joined by a double edge, and an **ordinary vertex** is neither. Let \(B\) be the induced graph on ordinary vertices. Define \(b\) to count ordinary vertices attached to **two** loop vertices and double units attached to **one** loop vertex. A loop at each of arbitrarily many *different* ordinary vertices costs nothing in \(b\).

**Theorem.** If \(B\) is a forest, then
\[
s(L(G))\le \left\lfloor\frac{c+b}{2}\right\rfloor.
\]
This proves the conjectured upper bound \(\lfloor(c+1)/2\rfloor\) on this class when \(b\le1\), and also when \(c\) is odd and \(b=2\). For \(b=0\) the stronger bound is \(\lfloor c/2\rfloor\). In particular the theorem rules out a signature of 8 at rank 14 when \(b\le1\), and a signature of 9 at rank 15 when \(b\le2\), always under the forest hypothesis. It is not a result on the unrestricted ranks.

## Projection and degree identity

Construct a connected simple subcubic graph \(U\) by deleting all loop vertices, shrinking each double unit, and simplifying parallel edges. The maximum size \(h\) of a matching of single nonloop edges with acyclic induced endpoints in \(C\), none at loop vertices, equals
\[
\max\{|M|: M\text{ is a matching of }U\text{ and }B[V(M)\cap V(B)]\text{ is acyclic}\}.
\]
Indeed such a matching cannot select both members of any double unit (their parallel edges would give a cycle), hence projects. Conversely choose a single constituent edge for each matched adjacency. Only one member of each touched double unit is selected; it has just one outside edge and hence is a leaf in the induced endpoints. Any cycle must therefore lie in \(B\). This extends the earlier [loopless projection](https://github.com/blakestone-x/math/blob/e8a0ef1649dd68880350a6f586d49c705130a614/Line-graph-signature/ordinary-forest.md). With the forest hypothesis \(h=\nu(U)\).

For the exact degree account, give a vertex of degree \(0,1,2,3\) weight \(0,1,2,1\) respectively. Conceptually shrink double units before deleting the loop vertices and simplifying. An ordinary vertex has degree 3 and weight 1, a double unit degree 2 and weight 2, and a loop vertex (counting its loop twice) degree 3 and weight 1. The sum of weights is \(J\). A loop vertex cannot be attached to another loop vertex, an ordinary vertex cannot be attached to three loop vertices, and a double unit cannot be attached to two loop vertices: each would make an isolated component of order at most four. Deleting loop vertices decreases the total by one per loop vertex. For an ordinary vertex losing just one neighbor, the weight rises from 1 to 2, canceling this cost. For an ordinary vertex losing two it stays 1, while for a double unit losing one the weight drops from 2 to 1. Each of the latter two events costs exactly two after counting the deleted loops.

Before simplifying parallel external adjacencies, any duplicated external edge joins a double unit to an ordinary vertex. Duplications between double units would isolate a component of order four; duplications between ordinary vertices would make those vertices a double unit. The ordinary vertex of a duplicated adjacency cannot have lost a loop neighbor: again this would isolate a four-vertex component in \(C\). Thus the simplification changes degrees \(3,2\) to \(2,1\) and preserves weight. The duplicate pairs have disjoint endpoints. It follows that
\[
W(U):=n_3+2n_2+n_1=J-2b.
\]

## Signature bound

[Haxell–Scott, Theorem 3(3)](https://arxiv.org/pdf/1406.7227) gives \(\nu(U)\ge\lceil(W(U)-2)/4\rceil\), since \(U\) is connected. The [acyclic matching obstruction, Section 2](https://github.com/blakestone-x/math/blob/e4f5c2489caca4624e5b0d4ecfe08abee8157e8f/Line-graph-signature/forest-bounds.tex) gives \(s(L(G))\le c-1-h\). Combining the two and substituting \(J=2c-2\) yields the stated bound. For a nonforest \(B\), any set \(X\) of ordinary vertices with \(B-X\) acyclic still certifies \(h\ge\nu(U-X)\); the Haxell–Scott bound may be applied to \(U-X\) with its actual number of components.

There are examples with arbitrarily many loop vertices, even in families of unbounded treewidth. Start with simple cubic graphs of unbounded treewidth, replace each edge by a path containing a double unit, and put extra vertices on paths, each attached to a new loop vertex. The underlying ordinary induced graph is acyclic, the original simple cubic graph remains a minor, and \(b=0\). Subdivide loops and multiple edges of the expansions as needed to obtain simple root graphs. 

## Replay

The [standalone checker](verify_ordinary_forest_with_loops.js) enumerates all 3,550 connected labeled six-vertex cubic multigraphs, then samples larger configuration graphs through 16 vertices. It validates the weight identity and compares the projected matching size with an independent enumeration of original-edge matchings for forest cases. There were 2,494 checked forest cases in the combined run, 2,095 of them with loops. The proof above holds at all ranks covered by its hypotheses; the finite checks merely audit the reduction.
