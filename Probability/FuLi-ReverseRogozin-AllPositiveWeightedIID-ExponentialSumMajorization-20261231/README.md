# Reverse Rogozin majorization for all positive weighted IID sums

For all sample sizes and every positive weight vector, real IID log-concave inputs with a fixed density height give a sum that majorizes the matching exponential sum. The theorem also applies to independent, non-identical inputs with common left-mode probability. It gives sharp output Rényi entropy bounds at every order, including min-entropy, and classifies equality. Arbitrary independent log-concave inputs admit a common-quantile comparison and a universal additive log 2 correction.

The exact theorem is in [manuscript.pdf](manuscript.pdf), with LaTeX source. Fu and Li's [two-input paper](https://arxiv.org/abs/2510.09206v3) explicitly identifies extensions to three or more variables and higher dimensions as an open direction. The present result resolves the one-dimensional positive weighted IID portion, not the entirety of the arbitrary independent, unequal-modal-mass, or multidimensional problem. Their two-variable theorem and distance-expanding transport are credited. Output Rényi entropy at fixed input density height is not the same as an output-minus-input Rényi increment (except at min-entropy).

The proof uses expanding quantile maps and conditioning on a common Gamma(2) uniform-mixture representation. No numerical experiments or external packages are required.
