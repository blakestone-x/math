# Uniform additive transfer between concave scoring offsets

For every finite comparison graph and every fixed picking word in Anholcer–Bartkowiak–Bosek–Grytczuk's concave scoring classes, decreasing the offset from θ to θ′ ≤ θ raises the minimum universal deletion budget by at most **ceil(2(θ−θ′))**. The same word works with those extra deletions; no new design or restriction on graph or length is required.

Therefore the unrestricted optimal normalized deletion budget has identical liminf and limsup for every fixed offset, and if the limit exists for any offset it exists for all with the same value. The square-root order extends to every fixed θ on graphs whose components have at least three vertices. The theorem does not determine convergence or the limiting constant, address the separate singleton question, or assert sharpness of factor two.

- Primary source: [Beyond Borda, arXiv:2612.45489v1](https://arxiv.org/abs/2612.45489), Section 9; source Theorem 4.2's cap generators and count test are prior.
- Earlier positive-Borda lower bound: [First in, last out, arXiv:2612.02800v3](https://arxiv.org/abs/2612.02800v3), Theorem 3.5.
- Distinct [ratio-bounded length-spectrum companion](https://github.com/blakestone-x/math/tree/54c942b0bf71a1d12e491cd1aec62db071f6a839/Combinatorics/Kelvin-AnholcerBartkowiakBosekGrytczuk-Ratio-Draft-Eventual-Residue-Spectra-20261230).

Two independent nonauthor analytical reviews passed. Exact diagnostic: 88,573 words, 2,486,814 cap rank dynamic programs, 6,908,694 transfer checks, all PASS. Compile and run `g++ -O3 -std=c++17 checker.cpp -o checker && ./checker`. The theorem has no finite test restriction.

[Compiled manuscript](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md).
