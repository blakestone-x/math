# Exceptional shifts of binomial rays

A fixed arithmetic digit-matrix characterization for the exceptional shifts in [Li–Yuan–Zhang, arXiv:2612.43690v1, Problem 6.8](https://arxiv.org/abs/2612.43690v1), and several structural theorems beyond the source's finite offset-pair search.

- For fixed integers a>b>0 and prime p not dividing a, the exact test has a finite state space independent of the sizes of the integral shifts, including noncoprime slopes.
- For every upper shift c, the number of exceptional lower shifts d in an interval of length X is O(X^(1−ε)) for some ε>0, uniformly in c and the position of the interval.
- For coprime slopes, normalized exceptional shifts have an exact computable logarithmic counting exponent. In a coefficient-divisible case the exceptional set is either the singleton known normalized branch or is infinite, with forced affine geometric progressions.
- At (a,b,p)=(7,3,2), the full exceptional set consists exactly of δ=7d−3c in {2,3} or δ=3−2^j (j≥1) or δ=3+3·2^j (j≥0). This proves that finite fixed-modulus congruence lists cannot describe every case.

The source's primitive-root classification and original finite test, as well as the [previous own signed-digit coefficient-unit theorem](https://github.com/blakestone-x/math/tree/main/Number-Theory/Li-Yuan-Zhang-Shifted-Binomial-Rays-Unit-Coefficients-No-Vanishing-20261229), are explicitly credited. The new arithmetic characterization is a fixed digit-matrix product, not a first decision procedure or a claimed finite union of congruence classes.

[PDF](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md)

[Exact binary exceptional-shift proof in Lean](Lean/ExactBinaryNonperiodic/README.md).
