# Bevan's four-cell permutation class C1: exact count

Use one horizontal and one vertical cut in a permutation plot. Require the bottom-right cell to rise and the other three to fall. The proof gives the generating function for the number of distinct permutations that pass this test, answering the C₁ counting question on [Bevan's 2025 slide (PDF p. 27)](https://sites.cs.st-andrews.ac.uk/pp25/program/slides/bevan.pdf#page=27).

Unlike [C2](../bevan-c2-exact-enumeration-3721/README.md), this class can have disconnected legal cut positions. Classifying and counting both kinds of disconnection is what makes an exact answer possible.

- [All-size proof](theorem.md)
- [Audit and scope](audit.md)
- [Direct finite replay](check-c1.js): `node check-c1.js` through size eight, or `node check-c1.js 9`.
- [Counts through size nine](counts.csv)

The proof was independently audited internally. Neither the conjectured basis nor general unicyclic enumeration is settled here.
