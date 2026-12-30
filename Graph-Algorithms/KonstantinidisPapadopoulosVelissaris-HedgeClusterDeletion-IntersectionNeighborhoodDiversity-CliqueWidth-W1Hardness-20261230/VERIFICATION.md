# Verification and prior art

The theorem is scoped to W[1]-hardness for unbounded clique-width parameter, not NP-hardness for any fixed clique-width. The supplied neighborhood diversity and clique-width representations are explicit. The local P3/K3 constraint language is prior, while the reduction types their interactions so that the unlabelled intersection graph is a clique blow-up of a small bipartite quotient.

Primary source: Konstantinidis, Papadopoulos, Velissaris, ISAAC 2026.47, actual PDF §7, p. 47:12 (lines 570–573) proposes treewidth/cliquewidth as future structural parameters. Definition §6 p. 47:9; Lemmas 2 and 8 local Boolean characterization; Theorem 12 prior bi-hedge approximation and Theorem 17 prior acyclic intersection algorithm. ArXiv:2511.10202v1 §6 states the same width direction.

The earlier repository [treewidth theorem](https://github.com/blakestone-x/math/blob/3042ed97cc393386a3c16beb518d9f49309ab14b/Graph-Theory/Konstantinidis-Papadopoulos-Velissaris-Hedge-Cluster-Deletion-Hardness-and-Width-20261228/Two-Edge-Hedges-and-Intersection-Width.md) explicitly covers intersection treewidth; no duplicate result is asserted.

Finite exact diagnostic:
```
node verify.js
```
The diagnostic checks all eight local relation assignments and all 3375 three-partite graphs with two vertices per class and nonempty edge sets across every pair. It compares the exact clique solutions against threshold-retention assignments (262144 in total) and verifies every intersection adjacency.
