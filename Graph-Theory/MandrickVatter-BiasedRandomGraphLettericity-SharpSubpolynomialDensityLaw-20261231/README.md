# Sharp random-graph lettericity at arbitrary bias and subpolynomial density

For independent edge probabilities p=p_n with log(1/min(p,1−p))=o(log n), the saving in lettericity is asymptotic to 4 log(n)/[−log(p³+(1−p)³)], in probability and every fixed positive moment. Explicit cutoffs bound the expectation up to o(1). Crossing pairs, rather than nested pairs, govern the entropy at nonuniform bias.

The setting extends Mandrick–Vatter, [EJC 31(4) #P4.53](https://doi.org/10.37236/12411), and our [uniform-random-graph result](https://github.com/blakestone-x/math/tree/bfc8c7fefab9fdb77902913b17a65c19c36ac88e/Graph-Theory/MandrickVatter-UniformRandomGraphLettericity-SharpTypicalSavings-20261231). The proof credits the source structural restrictions and uses a biased shared-edge conditional moment argument. No general polynomial sparsity or deterministic extremal claim is made.

- [Manuscript (PDF)](manuscript.pdf)
- [Proof source](revised.md)
- [Exact diagnostics](check.py) and [receipt](check.txt)
