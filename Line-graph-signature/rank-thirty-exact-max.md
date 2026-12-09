# Exact line-graph adjacency signature maximum at cyclomatic number 30

**Theorem.** For every finite connected simple graph $G$ of cyclomatic number $30$, the adjacency signature of its line graph is at most **15**, and there is such a graph whose line-graph signature is exactly **15**. This verifies the rank-30 case of Paone–Paone Conjecture 5.4; it does not settle later ranks.

Here the adjacency signature is the number of positive eigenvalues minus the number of negative eigenvalues, counted with multiplicity. The upper bound uses the [cubic expansion and acyclic-matching inequality](forest-bounds.tex). The complete [rank-30 structural reduction](rank30-reduction/README.md), using the [earlier rank-28 proof](rank-twenty-eight-exact-max.md), covers pendant trees, bridge decompositions, unit chains and the doubled-bundle cases. It reduces the remaining constructive target to a fourteen-edge acyclic matching in each simple bridgeless cubic short seed: ordinary order $O$ even with $16\le O\le46$ and precisely $R=29-O/2$ independently subdivided links (one unit per marked link).

## Upper-bound certificates

For triangle-free short seeds, ordinary girths four and five are handled by the existing [ambient square and pentagon reductions](rank22-final-transfers/README.md). At ordinary girth at least six, a decorated 6-cycle must be an unmarked ordinary hexagon; the [unmarked-ring transfer](rank24-reduction/README.md#unmarked-ring-of-length-six-in-a-bridgeless-seed) applies also with marked spokes. These transfers gain one edge from the rank-28 thirteen-edge acyclic matching. All remaining ordinary and decorated high-girth classes are covered here:

| Ordinary order | Proof of fourteen acyclic edges |
|:--|:--|
| 16, 18, 20 | [16](rank30-o16/README.md), [18](rank30-o18/README.md), [20](rank30-o20/README.md): exact independently audited certificates |
| 22 | [Full deficiency proof](rank30-o22-complete/README.md), including the strict three-clean quotient reduction and an independently audited 361-shore local gate |
| 24, 26, 28 | [24](rank30-o24-complete/README.md), [26](rank30-o26-complete/README.md), [28](rank30-o28-complete/README.md) |
| 30 through 46 | [Order 30 marked-shore proof](rank30-reduction/o30-marked-shores.md), then [the remaining high-order quotient bounds](rank30-reduction/README.md#triangle-free-orders-at-least-30) |

For short seeds containing triangles, use the [earlier rank-30 triangle reduction](rank30-reduction/README.md): repeated external neighbors take the four-side cap, and a triangle or spoke mark takes the portable marked-triangle transfer. Otherwise the triangle is sterile. Contract it, marking one new spoke at the contracted vertex, and use the [spoke-absorption transfer](rank18-sterile-triangle-absorbs-spoke-subdivision.md) to lift the matching to the original graph. Contraction lowers $O$ by two and adds one mark, so the quota remains $R=29-O/2$. The base order 16 has only three unmarked links, too few for a sterile triangle with three distinct unmarked spokes. Induction on $O$ therefore closes all triangle-bearing short seeds once the triangle-free classes above are proved.

Consequently the acyclic-matching inequality gives $s(L(G))\le 30-1-14=15$ in the remaining short-seed case, completing the upper bound by the structural reduction.

## Attainment, two exact calculations

The [rank-30 witness](rank30-reduction/README.md#lower-witness) attaches a square by one bridge to the fourteen-module rank-29 amplifier. It has 135 vertices and 164 edges, and $164-135+1=30$. Exact rational inertia and independent exact characteristic-polynomial root counting both give line-graph inertia $(89,1,74)$, in positive, zero, negative order. Hence the signature is $89-74=15$ and the upper bound is attained.

Both methods were replayed for this final certificate: [rational inertia receipt](rank30-o22-complete/rank30-witness-rational.txt) and [characteristic polynomial receipt](rank30-o22-complete/rank30-witness-polynomial.txt). The nonzero-factor coefficient stream SHA-256 is `883a0cef9ae125efe7757070dfd15ce5df85d322dddb01f348bb91a47d7df419`.
