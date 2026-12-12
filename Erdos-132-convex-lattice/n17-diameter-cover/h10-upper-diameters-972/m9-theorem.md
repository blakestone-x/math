# The entire ten-hull nine-diameter case is impossible

**Theorem.** In a hypothetical 17-point Erdős–Pach #132 counterexample with ten strict hull vertices, at most eight diameter pairs occur.

The [global 17-point diameter-forest theorem](https://github.com/blakestone-x/math/blob/b403d27c386b9fe33a8d787e85f968f0d684aae2/Erdos-132-convex-lattice/n17-diameter-cover/n17-diameter-forest-only.md) already gives at most nine diameter pairs. A nine-edge forest on at most ten active hull vertices has exactly ten active sites and is a single tree. This is the entire candidate class, not just a sufficient partial test.

Use the same [ten-hull marking and strict convex rank rules](theorem.md) with nine upper-rank pairs and a minimum of four hull second-distance marks. Two independent enumerators agree on 36 admitted diameter trees and 2,124 marked hull inputs. Four rank shards cover 1,787 terminal masks, of which 1,769 close directly, at 11,504,381 search nodes. An exact retry of all eighteen remaining inputs takes 862,179 visits, with a maximum of 33,397 nodes in a single chamber. Every retry completes with zero full rank words. There is no numerical coordinate reconstruction and no Gram residual. This closes the entire nine-diameter class at ten hull vertices, not the other multiplicities or the conjecture.

Run `python3 verify-all.py --m9 --independent-input` to audit stored receipts and the independent input recurrence. Add `--pure` to resimulate every explored search node in Node (including the exact retry); `--accelerated` is the alternative C++17 replay engine.
