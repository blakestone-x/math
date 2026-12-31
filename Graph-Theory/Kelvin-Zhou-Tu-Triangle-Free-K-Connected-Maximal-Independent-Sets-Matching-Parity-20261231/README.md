# Sharp parity asymptotics for triangle-free k-connected graphs

For each fixed k≥2, let M_k(t) be the largest number of maximal independent sets in a triangle-free k-connected graph having matching number t. Set b=max(k,ceil(5(k−2)/2)). Define m(s)=5^(s/2) for even s, and 2·5^((s−1)/2) for odd s. The theorem proves

**M_k(t)=m(t−b)(1+O_k(η_k^t))**, for some η_k<1.

The leading constant is exact on both parity subsequences. The proof also forces the eventual Gallai–Edmonds residual structure: five-cycles and isolates off a cut of size b or b+1, with exactly one additional edge component in one of the odd-phase alternatives. In the b+1 alternative all five-cycles have the same b-neighbor subset.

This is distinct from Zhou–Tu's unrestricted k-connected theorem for t≥3k+1. The general triangle-free matching-number bounds and equality cases of Shi–Tu–Wang, the order bounds of Hujter–Tuza, and the classical Gallai–Edmonds machinery are credited. No new claim for k=1, exact finite optimum, or complete isomorphism classification is made.

- `paper.tex`: full analytical proof.
- `VERIFICATION.md`: two independent reviews.

Compile with `pdflatex paper.tex` twice.


[Compiled manuscript (PDF)](paper.pdf)
