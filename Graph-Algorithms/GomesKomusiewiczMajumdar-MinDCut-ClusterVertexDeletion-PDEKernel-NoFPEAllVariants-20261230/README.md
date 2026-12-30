# Minimal bounded-degree cut enumeration: a positive kernel and an unconditional obstruction

For every fixed d≥1, Enum Min-d-Cut parameterized by cluster vertex deletion has an induced polynomial-delay enumeration kernel with O_d((k+1)^(d+2)) vertices. In contrast, no fully-polynomial enumeration kernel of any parameter-bounded size exists for any of the all-cut, minimal-cut, or maximal-cut variants. Explicit connected graphs with O(r) cluster deletion admit at least t^r different minimal or maximal d-cut edge sets. The separation is unconditional, driven by output cardinality rather than a complexity assumption.

- [Manuscript (PDF)](manuscript.pdf)
- [TeX source](manuscript.tex)
- [Exact kernel fiber checker](verify.py), [lower-bound family checker](lower_check.py), [output](verification.log)
- [Verification and prior-art record](VERIFICATION.md)

This is a companion to the [all-d-cut PDE kernel](https://github.com/blakestone-x/math/tree/49cabd42f5919cec98aabc7a503cedc858983603/Graph-Algorithms/GomesKomusiewiczMajumdar-EnumDCut-ClusterVertexDeletion-PolynomialDelayKernels-20261230). The earlier d=1 all-cut case is credited. No maximal-cut PDE result is asserted.

[Lean: explicit d-cut growth witnesses and capacity-free marking (60 declarations)](Lean/DCut/README.md). Includes actual connected graph families and the small obstruction bound; the enumeration algorithm and complexity-model implications remain in the manuscript.
