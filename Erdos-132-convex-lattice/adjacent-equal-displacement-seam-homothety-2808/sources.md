# Scope and verification

The theorem derives the homothety in any stated diameter forest directly from the original fan geometry, opposite spokes, the circle intersection and Ptolemy's inequality. Only the final order-21 interpretation uses [2795](https://github.com/blakestone-x/math/blob/a3f9f7f66dd0ee1778478050e1f09e79d44301da/Erdos-132-convex-lattice/n21-minimum-selected-seams-2795/theorem.md). No full finite-order exclusion is made. No claim of historical priority.

Run `python3 -IB verify.py | diff -u replay.txt -`. The diagnostic uses exact six-point rational examples with diameter forest a four-vertex path and two selected matching isolates. It is not a premise of the analytic theorem.
