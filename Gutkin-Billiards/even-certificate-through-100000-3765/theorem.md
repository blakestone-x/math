# Exact finite Gutkin certificate through index 100,000 (even indices)

Use the [exact lead congruence](https://github.com/blakestone-x/math/blob/b8cb32d96f192cff7e40ade2d139eac52cfda776/Gutkin-Billiards/all-even-prime-order-irreducibility-3759/theorem.md), the [unitary-divisor and plus-center evaluation](https://github.com/blakestone-x/math/blob/b9e0ea5361a27fdaee33cd84c766f8c3e2b7c28c/Gutkin-Billiards/even-factor-evaluation-3628/theorem.md), and the [height window](https://github.com/blakestone-x/math/blob/b9e0ea5361a27fdaee33cd84c766f8c3e2b7c28c/Gutkin-Billiards/minus-center-irreducibility-3637/theorem.md). For a proper split, take \(L\le M\), \(LM=n-1\), \(L>1\). Both leads are products of whole prime-power blocks, \(d=\deg F\) is even and satisfies \(2\le d\le n-4\), \(C=F(-1)\mid n/2\), \(D=F(1)\mid n(n^2-1)/6<n^3\). The exact plus-center evaluator forces
\[
 C L^{n-1}\equiv 2^d \pmod{n+1}.
\]
By the height window, \(D n^d/(C L^n)\in[R_n,1]\), with \(R_n=(1-n^{-2})(1-n^{-1})^{-n}/3>1/2\) for \(n\ge4\) by Bernoulli. Thus \(n^d\le C L^n<n L^n\) and \(L^n\le C L^n\le 2D n^d<2n^{d+3}\). If \(n^{d_0}\le L^n<n^{d_0+1}\), these give \(d\le d_0+1\) and \(d\ge d_0-4\) (the latter is conservative).

The standalone exact checker enumerates every unitary smaller lead for 49,999 even indices \(4\le n\le100000\). 247 indices, 254 smaller leads survive the \(n^2\) congruence. For all these 254 leads, test every even \(d\) in the rigorous window and every positive divisor \(C\) of \(n/2\). The single congruence modulo \(n+1\) rules out all 19,896 resulting pairs. The logarithm in the checker only seeds the exact integer power comparison and cannot alter any elimination. This is a certified finite range, not a new infinite family or a claim of prior range priority.


## Separate exact boundary sharpening

For \(n=2^s m\), \(s\ge2\), \(m<4\cdot2^s-3\) odd, the [large two-power theorem](https://github.com/blakestone-x/math/blob/aa32071d72cf7cd407d66034498c7d76c7c894b9/Gutkin-Billiards/even-small-order-and-dominant-two-power-3764/theorem.md) left possible exceptions at \(m=2^{s+1}\pm1\) when \(s+1\) is a power of two. The plus boundary in fact always gives irreducibility. In the only remaining case \(s+1\) is a power of two, so \(s\) is odd and \(c=2^s\equiv2\pmod3\). The only prospective proper leads are \(c+1\) and \(2c-1\), both divisible by 3, contradicting the unitary leading-coefficient partition. The minus boundary under the specified power-of-two condition remains an exception to that general result, not an assertion of reducibility.
