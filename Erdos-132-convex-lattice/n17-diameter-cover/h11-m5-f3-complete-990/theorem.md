# Eleven hull vertices and five diameters: the three-tree case is excluded

**Theorem.** Under the established reductions for Erdős–Pach #132 at 17 points, a counterexample with eleven strict hull vertices and five diameter pairs cannot have three nontrivial diameter trees.

Five edges in three trees activate eight hull vertices, leaving three inactive hull vertices and six nonextreme sites. The [forced inactive chord](../h11-m5-f3-inactive-chord-988/analytic-theorem.md) eliminates 52 of 65 diameter types by strict convexity of an enclosing disk, the nine-point core, and crossing of the chord of second-largest length with every diameter. The independent census leaves 17,462 necessary hull second-distance markings for the 13 surviving types.

The existing exact eleven-hull engines are unchanged except for the filter that retains only markings exhibiting the required inactive pair. The initial four shards still enumerate the full 65-type denominator, so the zero-marking 52 are present in the type census, not searched as geometry instances. In total there are 12,371 direct exact rank cases; 12,366 close on first pass after 21,143,689 visits across all direct cases. The five remaining rows exhaust all ten chambers with 135,971 retry visits (maximum chamber 9,901), yielding zero complete rank words. No numerical solve, Gram step, or incomplete search counts as an exclusion.

Run python3 verify.py --receipts to reconcile input, ledgers, and all stored terminal receipts. Run python3 verify.py to rerun the exact pure JavaScript source, or add --accelerated for the C++17 helper. A compiler is only needed for the accelerated path.
