# Fathom proof batch 1020: exact repunit stabilization and further nineteen-point exclusions

## Repunit arrays

The [sharp stabilization theorem](../A277055-A277058/row-stabilization-1020/proof.md) gives the first index from which **every** entry in a row has reached its permanent minimum. For the [nonzero-digit array A277058](https://oeis.org/A277058), it is ceil(b/2) in every base b. For the [all-digit array A277055](https://oeis.org/A277055), it is 1 in base 2, 3 in base 4, b/2 in even bases above 4, (b+1)/2 for b ≡ 1 mod 4, and (b+3)/2 for b ≡ 3 mod 4. This proves the permanent tail, not all earlier entries.

## Erdős–Pach at nineteen points

- [Sixteen hull vertices with a single diameter](../Erdos-132-convex-lattice/n19-nine-h16-m1-1020/theorem.md), [with two through seven](../Erdos-132-convex-lattice/n19-nine-h16-direct2-7-1020/theorem.md) and [with eight diameter pairs](../Erdos-132-convex-lattice/n19-nine-h16-m8-1020/theorem.md) are excluded. The two direct calculations use 11,527 and 12,809 independently reconciled diameter graphs and account for all cutoff rows by complete retries. At sixteen hull vertices only counts nine, ten, and eleven remain.
- [A regular decagon saturates at fifteen sites](../Erdos-132-convex-lattice/n19-nine-regular10-1020/theorem.md) when at most nine distances are allowed. The exact argument tests every radial axis, including nonsplit quadratic roots, and bounds possible additions by a compatibility graph without assuming distinct actual sites always have distinct residues.

- The [inactive-hull graph is bipartite](../Erdos-132-convex-lattice/n19-nine-inactive-hull-1020/theorem.md), which bounds the number of active hull vertices and forces a diameter forest when at most five are active. The [two-marked-core proof](../Erdos-132-convex-lattice/n19-nine-h6-two-marked-1020/theorem.md) rules out another six-hull sector: two hull vertices sharing the same sole nonextreme second-distance neighbor must themselves be at one of the two largest distances.

The general nineteen-point case remains open.
