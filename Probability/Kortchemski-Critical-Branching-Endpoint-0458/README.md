# Endpoint lower-tail bound for size-biased critical branching

**Status:** complete resolution of Kortchemski's question following Proposition 6 (2017), and a cumulative small-population extension in the entire normal domain of attraction. Independent claim-first internal mathematical audit passed; not external peer review or formally machine-verified.

## What is proved

For a critical nondegenerate offspring law with generating-function defect (g(x)=f(1-x)-1+x=x^\alpha h(x)), (1<\alpha\le2), where (h) is slowly varying at zero, the uniform lower-tail exponent `alpha` for the size-biased generation population holds **if and only if** the ratios (h(u)/h(v)), (0<u\le v\le x_0), are bounded for some (x_0>0). Thus the endpoint is false without an additional hypothesis, and for normal attraction it holds precisely in the finite-variance case. The proof gives uniform two-scale bounds, and explicit offspring counterexamples.

For any growing threshold (k_n) with (k_n p_n\to0), the paper also gives exact cumulative ordinary and size-biased small-population equivalents, where (p_n) denotes survival probability. The strictly stable ordinary equivalent is prior work; its size-biased version follows from partial summation. The new scope includes infinite-variance normal attraction without regularly varying offspring tails. The paper gives a lacunary example demonstrating this distinction.

- [PDF](paper.pdf)
- [LaTeX source](paper.tex)
- [Prior-art and scope gate](PRIOR-ART.md)
- [Independent internal audit](AUDIT.md)

This is an exact generating-function argument, not a pointwise local limit or a result about a tree conditioned on total size. No external mathematician has yet certified this work.

