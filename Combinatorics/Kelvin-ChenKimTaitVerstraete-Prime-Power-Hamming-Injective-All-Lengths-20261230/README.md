# Asymptotically optimal injective Hamming colorings at all lengths

For each fixed prime-power alphabet size q≥2, the square of the length-n Hamming graph satisfies
```
1+(q−1)n ≤ χ₂(n,q) ≤ (q−1)n [1+O_q((log log n)^2/log n)].
```
For q≥3 the square chromatic number equals the injective chromatic number. This establishes the injective-coloring half of Chen–Kim–Tait–Verstraete Conjecture 1.3 for every fixed prime-power alphabet. The original source credits q=2,3 to earlier work; no new claim for these two asymptotics. The distinct coupon-coloring assertion was treated recently by Tanaka and is not claimed here.

The proof combines the authors' known projective-code block composition (Theorem 1.2(3)) with a simultaneous integer-exponent and prime-fitting argument using the unconditional Baker–Harman–Pintz short-interval theorem. It applies to every sufficiently large integer length, not merely a subsequence.

The theorem also gives convergence for varying prime powers satisfying log q=o(sqrt(log n)), and all growing integer alphabets in the same regime. Fixed non-prime-power alphabets remain outside the proof.

- [Compiled proof](manuscript.pdf) · [TeX](manuscript.tex)
- [Verification and scope](VERIFICATION.md)

Primary source: [Chen–Kim–Tait–Verstraete, On Coupon Colorings of Graphs](https://mathweb.ucsd.edu/~jverstra/coupon.pdf), Discrete Applied Mathematics 193 (2015), 94–101. Further review and priority checks are welcome.

A direct companion corollary gives the acyclic chromatic number asymptotic to half the degree, χ_a(H(n,q))∼(q−1)n/2, with the same quantitative relative errors and alphabet regimes, using Jamison–Matthews' product theorem and prime bound. The binary asymptotic is independently prior (Kırtışoğlu, arXiv:2612.31272v1); no star-coloring result is claimed.

## Structural companion

[Sharp additive actual-image obstruction and rigidity](Additive-Actual-Image-Obstruction-and-Rigidity/README.md) explains the limitations of separable additive colorings, without asserting an unrestricted fixed-composite obstruction.
