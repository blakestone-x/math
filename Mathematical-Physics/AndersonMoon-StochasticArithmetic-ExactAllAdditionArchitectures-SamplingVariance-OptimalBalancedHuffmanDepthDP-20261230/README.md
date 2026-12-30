# Exact stochastic addition architecture optimization

For the unit-rate stochastic arithmetic modules of [Anderson–Moon](https://arxiv.org/abs/2611.11069v1), exact stationary sampling variance on every addition DAG is a sum of nonnegative impulse contributions. For all binary trees, equal-input complete depth-balanced trees minimize EVERY finite nonnegative sampling measure. Weighted Huffman minimizes long-run sample-mean variance, but explicit four-leaf counterexamples show it need not minimize finite-sample variance. An exact O(n^4) arithmetic-model dynamic program solves finite weighted depth optimization, and independent unrolling decreases any sharing noise (without resource constraints).

Source §6.2 prior equal complete and chain comparisons, classical covariance and Huffman results credited. No nonlinear mixed-operation or hardware constraint claim. See manuscript.pdf and VERIFICATION.md.
