# The 32 forbidden patterns for Bevan's checkerboard C₉ class

[Bevan's 2025 slide](https://sites.cs.st-andrews.ac.uk/pp25/program/slides/bevan.pdf#page=27) marks a 32-pattern basis as conjectural. An all-size witness bound plus a complete exact search proves the cardinality and identifies the full list, with 20 patterns of size five and 12 of size six.

- [Proof and complete basis](theorem.md)
- [Reproduction](audit.md): `g++ -std=c++17 -O3 basis.cpp -o basis && ./basis 14 C9`
- [Exact search output](search.txt)
- [Exact enumeration](../bevan-c9-exact-enumeration-3724/theorem.md)

Internal mathematical and code audit passed. This result does not settle the other basis conjectures and was not verified in Lean.
