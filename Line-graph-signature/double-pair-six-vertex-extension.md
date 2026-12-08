# The six-ordinary-vertex extension

This is a continuation of [the double-pair obstruction](double-pair-obstruction.md). Both rank-14 and rank-15 upper bounds continue to hold when the bridgeless cubic expansion has at most **six** ordinary vertices (vertices not in double pairs). The smaller counts \(0,2,4\) are already covered there. Here \(O=6\), so the number of double units after contraction is \(D=c-4\).

## Seed coverage

Suppress the chains of double units to obtain a loopless connected bridgeless cubic multigraph of order six. There are exactly five seed types, distinguished by the number of double pairs in this *seed*:

- Zero: the two simple cubic graphs of order six, \(K_{3,3}\) and the triangular prism, whose complements are two triangles and a six-cycle.
- One: one double unit inserted on an edge of \(K_4\). Suppressing the pair gives either \(K_4\) or a four-cycle with opposite sides doubled. The latter has two parallel bundles and cannot allow at most one zero-length chain in each bundle after reinserting only one unit. All \(K_4\) edges are equivalent.
- Two: two double units inserted into the triple-edge seed with sorted lengths \((0,1,1)\), the only composition of two units with at most one zero length among the three parallel copies.
- Three: the doubled three-unit cycle.

Use the same full distribution and equation-mask test as before. Its input sizes and outcomes at \(O=6\) are:

| Rank | \(K_{3,3}\) | Prism | One double pair | Two double pairs | Three double pairs | Total distributions | Equation masks tested | Unresolved |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 14 | 43,758 | 43,758 | 19,958 | 8,973 | 3,963 | 120,410 | 76,821,580 | 0 |
| 15 | 75,582 | 75,582 | 35,240 | 16,257 | 7,404 | 210,065 | 215,106,560 | 0 |

The exhaustive C++ verifier in the earlier note takes an optional maximum seed order: compile with `g++ -O3 -std=c++17 verify_double_pair_obstruction.cpp -o verify_residual` and then run `./verify_residual 6`. The [separate six-vertex sample audit](audit_o6_samples.js) uses the five explicitly listed seeds, reproduces all distribution counts, and verifies literal induced-skeleton matching witnesses on 2,106 rank-14 and 5,712 rank-15 masks sampled deterministically. It is not a substitute for the full C++ scan.

## Insertion monotonicity

The same rank-15 row also follows from rank 14 without another exhaustive scan. For a loopless cubic kernel, write \(B(C)=\min_E(|E|+h(C-E))\), where \(E\) is any subset of double pairs, \(C-E\) means deleting both endpoints of its pairs, and \(h\) is the maximum size of a matching of originally single edges whose endpoints induce a forest in the simple skeleton.

Suppose a double pair \(x,y\) is inserted into an originally single edge \(uv\), replacing it by \(u-x\), two copies of \(x-y\), and \(y-v\). Fix any \(E\) in the new kernel. If the new pair is not in \(E\), use a witness from the old kernel with the same \(E\). An unmatched \(uv\) can just be removed. A matched \(uv\) is replaced by the two links \(ux,yv\), subdividing the previously induced forest and increasing the matching size by one. If the new pair is in \(E\), use a witness from the old kernel for the other pairs in \(E\), and drop \(uv\) if matched. The possible loss of one matching edge is paid for by the extra unit in \(|E|\). Therefore \(B(C)\) never decreases upon inserting a double unit.

At rank 15 and \(O=6\) there are eleven double units distributed over nine seed edges, so at least one chain has length two or more. Removing one unit from that chain preserves its positive length and the bridgeless cubic structure, and gives a rank-14 kernel with \(O=6\). The rank-14 bound \(B\ge6\) thus implies it for this rank-15 kernel. The unrestricted ranks remain open.
