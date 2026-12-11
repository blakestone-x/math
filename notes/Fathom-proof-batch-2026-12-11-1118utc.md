# Fathom proof batch 1118: six diameter pairs now require nine endpoints at hull fifteen

These are computer-assisted exclusions for the 19-point case of [Erdős–Pach #132](https://www.erdosproblems.com/latex/132).

- **Fifteen hull vertices, exactly six diameter pairs:** fewer than **nine** diameter endpoints are impossible. The [last 784 eight-endpoint types](../Erdos-132-convex-lattice/n19-h15-m6-eight-paths-complete-1118/theorem.md), all pairs of paths, are excluded. At nine endpoints, [another 937 types](../Erdos-132-convex-lattice/n19-h15-m6-nine-degree-three-1118/theorem.md) are excluded, so the diameter graph must be a forest of three paths.
- **Fourteen hull vertices, exactly five diameter pairs:** fewer than **eight** diameter endpoints are impossible. The [last 738 seven-endpoint types](../Erdos-132-convex-lattice/n19-h14-m5-seven-paths-1118/theorem.md) are excluded. At eight endpoints, [another 220 types](../Erdos-132-convex-lattice/n19-h14-m5-eight-degree-three-1118/theorem.md) are excluded, leaving only forests of three paths.

The four disjoint scopes total 2,679 diameter types. Each proof folder contains the Python replay, a separate JavaScript census and baseline mask counter, and the complete per-type receipts. These finite exclusions leave the full 19-point case and the general problem open.
