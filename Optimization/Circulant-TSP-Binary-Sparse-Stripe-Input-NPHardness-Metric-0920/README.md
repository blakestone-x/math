# NP-hardness in the binary sparse-stripe circulant TSP input model

**Result:** symmetric circulant TSP is NP-hard when the number of vertices n is encoded in binary, the allowed stripes and their costs are listed sparsely, and unlisted stripes are forbidden. The construction uses at most four distinct finite cost values. A separate reduction establishes the same hardness for finite metric costs represented by a binary default value plus a sparse list of exceptions.

There is also an NP-hardness result for prescribed-endpoint minimum-cost Hamiltonian paths in the same compressed model, with only two finite cost levels. This contrasts with the classical polynomial greedy algorithm for Hamiltonian paths with free endpoints.

**Important boundary:** this is not NP-hardness for the standard symmetric circulant TSP input consisting of all floor(n/2) costs. The reduction's n can be exponentially large in the binary input, so explicitly writing out all coordinates is not polynomial-time. The ordinary explicit-vector complexity question remains open here. We do not claim membership in NP for the general compressed language, or hardness with a fixed number of listed stripes.

The proof reduces standard Subset Sum to an exact-number coin sum; a modular endpoint constraint and alternating-trail argument force that sum, and contracting the diameter matching transfers feasibility to genuine symmetric circulant Hamiltonian tours. The binary encoding is the one used for the [two-stripe problem in P](https://arxiv.org/html/2207.10254v1), but this hardness proof allows the number of listed stripes to grow.

[Proof PDF](paper.pdf) · [LaTeX](paper.tex) · [Internal mathematical audit](audit.md) · [Targeted prior-art comparison](prior-art.md) · [Exact Python checks](check.py) · [Replay](replay.txt)

Companions: [all-even-order vertex counts](https://github.com/blakestone-x/math/tree/30c4a4b3bb2797639a08c9d3d3f6e5fb4f3feaeb/Optimization/Circulant-TSP-Superpolynomial-Actual-Vertex-Counts-All-Even-Orders-0907) and [complete order dichotomy for actual tour vertices](https://github.com/blakestone-x/math/tree/807ec84b01f397d88426be4bbdad277ce3595971/Optimization/Circulant-TSP-Complete-Order-Dichotomy-Actual-Vertex-Counts-0914). The latter's lower bound on enumeration does not itself give hardness; this packet supplies an independent arithmetic reduction in the compressed input model.

The manuscript passed independent internal mathematical review. External peer review, Lean formalization, and exhaustive prior-art clearance are not claimed. The optional Python 3 standard-library checker reproduces finite instances; the general result is analytic.
