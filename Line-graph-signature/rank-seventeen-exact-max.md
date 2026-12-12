# The exact line-graph signature maximum at cycle rank 17

**Theorem.** Among finite connected simple graphs \(G\) with cyclomatic number 17, the largest adjacency signature \(s(L(G))\) of the line graph is 9. There is no bound on the order of \(G\), its subdivisions, or its attached trees.

The proof uses both the [unrestricted rank-16 bound](rank-sixteen-exact-max.md) and the seven-edge acyclic matching theorem for every simple connected bridgeless subcubic unit graph of fictitious rank 16 established by its loop-only part. The older rank-15 loop-only result supplies the corresponding six-edge acyclic matching. No new upper-bound enumeration is needed. Write \(r(U)=|V(U)|-c(U)+2\) for the fictitious rank.

## Kernels with bridges

Take a cubic expansion \(C\) of the branch kernel of \(G\). If a bridge splits \(C\) into sides of ranks \(a,b\), then \(a+b=17\). Each side has an odd number \(n_i\ge1\) of vertices, and its internal degree sum is \(3n_i-1\) (loops counted twice). Its rank therefore equals \((n_i+1)/2\), which is at least one. Thus \(a,b\in[1,16]\); a rank-zero side is impossible even for a synthetic bridge.

The [edge and one-vertex separator bounds](https://github.com/blakestone-x/math/blob/a51be32f81f76705ea09768b00d0631257b7f600/Line-graph-signature/separator-signatures.md) apply. In particular, contracting the splitting trees of a synthetic bridge leaves a one-vertex separator of the same two ranks. The sharp values through sixteen give
\[
s(L(G))\le f(a)+f(b)
=\left\lfloor\frac{a+1}{2}\right\rfloor+\left\lfloor\frac{b+1}{2}\right\rfloor=9,
\]
since \(a,b\) have opposite parity. This includes a \(1+16\) split.

## Bridgeless kernels and unit graph

With no bridge, \(C\) has no loop: a cubic vertex with a loop and an edge to the rest would create a bridge. Compress each double pair to one degree-two unit. The resulting \(U\) is simple, connected, bridgeless and subcubic, has \(r(U)=17\), and its \(O\) ordinary degree-three vertices and \(R\) degree-two units satisfy \(O/2+R=16\). Its acyclic matching lifts to the qualifying matching in \(C\), and seven edges give \(s(L(G))\le17-1-7=9\) by the acyclic matching lemma.

If \(O=0\), the graph is a cycle of length 16: select seven matched edges pairing fourteen consecutive vertices. If \(R=0\), its order is 32, and [Fürst–Rautenbach, Theorem 2](https://arxiv.org/pdf/1710.10076) gives at least eight acyclic matched edges, of which seven suffice.

Otherwise suppress the degree-two units to a loopless cubic multigraph seed and annotate each edge by its chain length. If one unit can be removed along a positive-length chain with the resulting \(U'\) still simple, then \(U'\) is connected and bridgeless, has \(r(U')=16\), and hence has a seven-edge acyclic matching. Inserting a single subdivision on an edge \(ab\) never reduces the acyclic matching size. If \(ab\) was not matched, keep the same matching; all old endpoints remain but the \(ab\) edge disappears, and the new vertex is not selected. If \(ab\) was matched, replace that edge by \(a\)–new, leaving \(b\) unselected. Removing \(b\) and adding a new leaf at \(a\) preserves the forest of matched endpoints. This lifts the seven-match witness.

## When a single unit is not removable

A unit along a chain of length at least two is removable, since shortening leaves at least one unit and introduces no zero-length parallel link. A length-one chain is removable unless its parallel bundle already contains a zero-length edge. If \(O=2\), the seed is a triple edge, so if every unit is unremovable the lengths are bounded by \((0,1,1)\), incompatible with \(R=15\). If \(O>2\), a connected cubic seed cannot have a triple edge. Thus when there is an unremovable unit there is a doubled \((0,1)\) bundle. Its local unit graph comprises a triangle \(u,v,w\), where \(w\) is the degree-two unit, with two exterior links \(ua,vb\). The exterior is connected, since each component requires two of the spokes to avoid a bridge. The two exterior endpoints are distinct: a common endpoint would have no remaining link (making a component too small), or only one remaining link (a bridge).

- If \(a,b\) are nonadjacent, replace the triangle by one edge \(ab\). This preserves simplicity, connectedness, and bridgelessness. Three vertices and one independent cycle have disappeared, so the fictitious rank goes down by two to 15. Take a six-edge acyclic matching there. If it uses \(ab\), replace it by \(au,bv\), leaving \(w\) unselected; in the selected graph the old edge is replaced by the path \(a,u,v,b\). Otherwise leave all old matches and add \(uw\); the new selected edge attaches to the old forest at most at \(a\). In either case there are seven.
- If \(a,b\) are adjacent, both are ordinary. If either had degree two, the five-vertex module on \(u,v,w,a,b\) would have at most one exterior link, impossible in connected bridgeless \(U\) of larger order. The two exterior links of this larger module have distinct outside endpoints \(c,d\) by the same cut argument, and the outside is connected. Replace the entire five-vertex module by \(c,z,d\), with one new degree-two unit \(z\). The path has a distinct internal vertex so is simple even if \(cd\) already exists. The order decreases by four and the usual cycle rank by two, again giving fictitious rank 15. If the smaller six-edge matching uses \(cz\), replace it by \(ca\) and \(uw\); among selected endpoints the new vertices form a path attached only to \(c\), since \(v,b\) remain unselected. If it uses \(dz\), reflect the choice. If \(z\) was unmatched, add \(uw\) and leave \(a,b,v\) unselected. These choices gain one edge without creating any selected cycle.

Both replacements preserve bridgelessness: the replacement edge or path lies on a cycle via an outside route, and every old outside edge has a bypass whenever needed because a bypass through the old module can be rerouted through the replacement. This proves the upper bound in every graph.

## Sharpness

The \(F_8\) case of [Paone's amplifier, Theorem 6.2](https://aletheia-technologies.it/en/research/unbounded-signature-line-graphs/reader/) has 77 vertices and 93 edges, with line-graph inertia \((51,0,42)\) in positive/zero/negative order. Starting from \(C_5\), append eight successive quadrilateral–pentagon modules by one bridge to the new \(C_4\) at \(x_0\); another bridge joins the adjacent \(x_1\) to \(y_0\) on the new \(C_5\). Use \(y_1\) as next outgoing port. The cyclomatic number is 17 and the signature is 9. The adjacent independent `verify_rank17_witness.py` constructs exactly this graph and checks the inertia of its 93-dimensional line adjacency form by rational congruence. No classification of attaining graphs is claimed.
