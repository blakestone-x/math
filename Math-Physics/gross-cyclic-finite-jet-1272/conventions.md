# Reproducibility appendix: short chords and endpoint normalization

The [theorem](theorem.md) uses the literal sum over k=1,…,N
in [Cheung–Remmen (CR), Eq. (124)](https://arxiv.org/pdf/2505.05553v2)
and [Basile–Remmen–Staudt, Eq. (30)](https://arxiv.org/pdf/2603.04485v2).
In particular the two diagonals at N=4 each occur twice; at N=6
the long fan diagonal u₁₄ is absent from that sum. Neither a
product over **all** diagonals nor a different rule for N=4 is
substituted.

There is a low-level difference from the evaluation in CR (125)
under this literal convention. For a diagnostic take f(x)=1−x,
so g(x)=x(1−x)² and f(1)=0. At level one, from (2) of the
theorem one gets

    R₁=3,    R_{1,1}=4,    R_{1,1,1}=4.

In fact modulo the individual variable squares the two end terms
in the exponent give x₁+x_m, even when they coincide, and the
terms at argument near one vanish. The diagonal determinant
is 3·4−4²=−4, whereas the right side of CR (125) evaluates to
zero for this f.

A second coordinate check uses CR (102)–(103). Write y_i for
y_{1,i+2} and F₀=1, F_i=1+y_i F_{i−1} for the fan polynomials.
Then x_i=y_i F_{i−1}/F_i. At equal levels one and zero transfers,
the polynomial weight in (103) is F_m: only the last fan difference
of the exponents survives. Equivalently the weight is
∏ F_i/F_{i−1} when changing variables in the fan residue. The
squarefree coefficient of F_m exp(x₁+x_m) is again 3 for m=1
and 4 for m=2,3, as seen from F_m x_m=y_m F_{m−1} and
x₁=y₁ modulo y₁². The example is a diagnostic of conventions,
not a positive spectrum.

Accordingly the theorem proves the implications of its **explicit
formulas** without presuming that any other intended convention
for the model produces identical residues, or using CR (125) as
an input. Any use for a differently normalized or differently
factorizing family would require that identification separately.
