total 68
-rw-r--r-- 1 agent agent  9522 Dec  8 03:59 double-pair-obstruction.md
-rw-r--r-- 1 agent agent  3975 Dec  8 03:58 verify_double_pair_obstruction.js
-rwxr-xr-x 1 agent agent 41856 Dec  8 03:57 verify_residual
-rw-r--r-- 1 agent agent  4372 Dec  8 03:57 verify_residual.cpp
# A double-pair obstruction for bridgeless cubic kernels

Let \(s(L(G))\) denote the adjacency signature of the line graph of a finite connected simple root \(G\), and let \(c=|E(G)|-|V(G)|+1\) be its cyclomatic number.

**Theorem.** Suppose that the branch kernel of \(G\) admits a bridgeless cubic expansion \(C\) in which at most four vertices lie outside double pairs. For \(c=14\) one has \(s(L(G))\le7\); for \(c=15\) one has \(s(L(G))\le8\). This covers arbitrary subdivisions and pendant trees. It does not determine either unrestricted rank. Here a *double pair* consists of two vertices joined by two parallel kernel edges. At these ranks the bridgeless cubic graph has no loops or triple edges, and its double pairs are vertex-disjoint.

The key difference from an ordinary acyclic-matching obstruction is that both vertices of a double pair can be used when its parallel copies are both signed terms. An equation on one of the parallel copies costs a dimension; the test explicitly covers that alternative.

## Uniform loss certificate

Use the pin-and-equation relaxation of the [acyclic-matching manuscript](forest-bounds.md), the lemma preceding its acyclic-matching argument: for \(N=2c-2\) vertices of \(C\), start with unit diagonal squares; prescribe arbitrary pins, and make each edge either a signed bilinear term \(2\epsilon x_ux_v\) or an equation \(x_u=\epsilon x_v\). If \(W\) is the solution space and \(F\) the resulting restricted symmetric form, the maximum of \(\operatorname{sig}(F|_W)\) over those choices bounds \(\mu=s(L(G))+c-1\). In particular this relaxation includes the paid options from the original reduction, after converting each one to a coordinate pin as shown there.

For a fixed choice, let \(E\) consist of the double pairs with at least one parallel edge assigned to be an equation. Delete both endpoints of each pair in \(E\). In the remaining simple skeleton (all parallel copies identified), choose a matching \(M\) of \(h\) **originally single** edges whose endpoints induce a forest in this skeleton. Then
\[
\operatorname{sig}(F|_W)\le N-|E|-h.
\]
Indeed, for each matching edge \(uv\) with sign \(\epsilon\), take the line \(x_u=-\epsilon x_v\) on those two coordinates. If the edge is a signed term, the two unit squares and its term cancel. If the edge is an equation, both coordinates vanish upon intersection with \(W\). Let \(V\) be the direct sum of these \(h\) lines, with every other coordinate zero. On \(W\cap V\), the surviving nonmatching terms act on the forest obtained by contracting the matching in the induced skeleton and enforcing the other equation relations. More explicitly, equations to coordinates outside the support force a variable to zero; after the remaining equation edges are contracted, one may delete zero classes and absorb signs in the free variables. An active double pair has both copies signed, since every other pair was deleted from the support when defining \(E\). Its copies do not give any equation on their common adjacency, and their two terms aggregate to a single possible weight \(0,\pm2\). Thus no surviving term becomes a diagonal term: in this forest that would need an alternative equation path closing a cycle. The restricted form is a zero-diagonal signed weighted forest, hence bipartite and of signature zero.

From each pair in \(E\) take one of its equations. These \(|E|\) equations are independent because the pairs are disjoint. Their functionals all vanish on \(V\), so \(W+V\) is in their common nullspace, of dimension \(N-|E|\). Consequently
\[
\dim W-\dim(W\cap V)=\dim(W+V)-\dim V\le N-|E|-h.
\]
Interlacing from the zero-signature subspace gives the bound. This argument also makes clear why one may not indiscriminately ignore every parallel copy in the induced-forest test.

To force the theorem it is enough, for every subset \(E\) of at most five double pairs, to find such a matching of size at least \(6-|E|\). Larger subsets already give a bound using \(h=0\). Loss six yields \(s(L(G))\le c-7\), as required.

## Exact scope of the finite replay

Contract the two vertices of each double pair to a degree-two double unit, discarding both parallel edges inside each pair. The resulting graph is connected and bridgeless. At the orders in question it is simple: parallel links at two units would saturate both units and form their own component; parallel links between an ordinary vertex and a unit would leave one link at that ordinary vertex, which would be a bridge. Distinct ordinary vertices could not have parallel links because they would themselves have been a double pair.

With no ordinary vertices, the result is a cycle of \(D=c-1\) double units. When \(E\) is empty, choose all single links around the cycle except one, obtaining a matching of size \(D-1\) in the original skeleton and leaving an induced forest. Otherwise choose every single link between surviving neighboring units. The matched endpoints induce a forest because at least one unit has been removed, and \(|E|\) plus the number of surviving links is at least \(\lfloor D/2\rfloor\). For the latter claim fix \(\lfloor D/2\rfloor\) disjoint links in the cycle of units; at most \(|E|\) of these links meet \(E\). In both ranks the loss is at least six.

If the number \(O\) of ordinary vertices is positive it is even, since \(N=O+2D\). Suppress every chain of degree-two units to a seed edge. This produces a loopless connected bridgeless cubic multigraph on \(O\) vertices. A loop would use two incidences at a vertex and make the remaining edge a bridge unless the whole graph were the all-degree-two case already handled. At \(O=2\) the seed is a triple edge. At \(O=4\) it is either \(K_4\), or a four-cycle with two opposite sides doubled: if there is a doubled pair, each endpoint has one other port. These ports must lead to different vertices, since otherwise the fourth vertex could not have degree three without a loop or another edge to a saturated vertex. The remaining two vertices must then be doubled. No triple edge can occur in a connected seed on four vertices.

The number of units is exactly \(D=c-1-O/2\). The verifier distributes these nonnegative chain lengths on the seed edges in all ways; it keeps an arbitrary length order on parallel seed copies and forbids two zero lengths in one parallel bundle, as otherwise parallel original edges would join nominally ordinary vertices. No positive chain length is truncated. This enumerates all cubic graphs in the stated scope, possibly with repetitions across seed automorphisms.

## Exact matching check

For each allowed distribution, test every subset \(E\) of at most five of the \(D\) marked double units. The original single edges internal to the surviving portions of chains can all be chosen provisionally: at a double unit, the two external links meet *different original vertices*, so they are matching-compatible. Select independently at most one incident link at each ordinary vertex and discard inconsistent choices (an ordinary-ordinary direct edge needs both selections; an ordinary-double link needs its double unit not deleted). This describes a candidate matching made solely of originally single edges.

A cycle on its selected endpoints can only travel between ordinary vertices along either an untouched zero-length seed edge with selected ends or a *complete* positive-length chain for which every link was chosen. A partial chain is acyclic and cannot connect two ordinary vertices. The verifier builds the graph on selected ordinary vertices first with the zero-length edges and complete one-unit chains, rejecting a choice if these form a cycle. Next it considers complete chains with at least two units. If such a chain closes a cycle, it drops one of that chain's internal single links. Its two endpoints were double-side vertices and cannot be matched by any other selected edge, so the modification kills that entire connection without changing the other tested connections. The retained connections form a forest, and so do the selected endpoints in the full skeleton. This method produces a concrete witness of the indicated size for every tested mask; no completeness claim about all possible matchings is needed for a successful row.

| Rank | Ordinary vertices | Seed | Length distributions | Equation subsets tested | Unresolved |
| --- | ---: | --- | ---: | ---: | ---: |
| 14 | 2 | Triple edge | 18 | 28,548 | 0 |
| 14 | 4 | \(K_4\) | 4,368 | 4,472,832 | 0 |
| 14 | 4 | Doubled square | 1,118 | 1,144,832 | 0 |
| 15 | 2 | Triple edge | 20 | 47,600 | 0 |
| 15 | 4 | \(K_4\) | 6,188 | 9,814,168 | 0 |
| 15 | 4 | Doubled square | 1,609 | 2,551,874 | 0 |

Run `node verify_double_pair_obstruction.js`. The code also reconstructs a literal original skeleton at a fixed stride and checks that the witness is a matching of sufficient size and that the entire induced skeleton is a forest. An [independent C++ implementation](verify_double_pair_obstruction.cpp) (`g++ -O3 -std=c++17 verify_double_pair_obstruction.cpp -o check && ./check 4`) matches the totals for \(O\le4\), with independent seed generation. These exact computations do not use floating-point inertia tests.

This argument is complementary to the [mixed ordinary-forest bound](https://github.com/blakestone-x/math/blob/d62e84dc1ce5da0a9e2be4696a512b706ee52b88/Line-graph-signature/ordinary-forest-with-loops.md) and to the [small-separator bounds](https://github.com/blakestone-x/math/blob/a51be32f81f76705ea09768b00d0631257b7f600/Line-graph-signature/separator-signatures.md). In particular it also covers the cyclic ordinary seed \(K_4\); it is not an application of a bridge split. The unresolved problem still includes bridgeless kernels with more ordinary vertices, and bridged kernels not covered by the prior separator or forest bounds. No priority claim is made.
