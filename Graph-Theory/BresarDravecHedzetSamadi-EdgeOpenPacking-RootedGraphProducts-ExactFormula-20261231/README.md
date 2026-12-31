# Edge open packing of rooted graph products

An exact five-case formula for every rooted product G ∘ᵣ H, answering Problem 1 of Brešar, Dravec, Hedžet and Samadi (2025).

Each rooted copy of H contributes a baseline packing, plus a score determined by whether its root is unused, isolated among the selected roots, or is the centre or leaf of a base star. Optimizing these scores gives a closed case formula involving independence, edge open packing, and two explicit profiles of G: maximum induced star-forest order and weighted isolated-vertex/induced-matching size. The profiles depend only on G and may be evaluated through ordinary independence numbers on induced subgraphs.

The theorem includes every ordinary corona product and recovers the previously known subdivided-star case of Pandey and Santra (December 2026).

- [Paper (PDF)](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Original paper and Problem 1](https://arxiv.org/abs/2406.04020v2)
- [Recent subdivided-star result, Corollary 25](https://arxiv.org/abs/2508.01935v2)
- [Exact diagnostic](check.cpp), [output](check.log): all 5,276 labelled rooted small factor pairs pass.

Reproduce the diagnostic with `g++ -O3 -std=c++17 check.cpp -o check && ./check`. It compares the factor prediction against direct product enumeration, not a second application of the formula. No general polynomial-time algorithm is asserted.
