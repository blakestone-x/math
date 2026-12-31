# Explicit exact quintuple-packing formulas for all large even orders

A refinement of the [pinned rank-five cyclic-flat result](https://github.com/blakestone-x/math/commit/87ebf9331956b551d3c0880fb0acce2998d5e678), which answered the rank-five part of Wang–Wang [arXiv:2612.43490v1](https://arxiv.org/abs/2612.43490).

Let A₅(n) be the maximum number of five-subsets with no repeated four-subset. For every sufficiently large even n:

- If n=6k, let s=1 for odd k and s=3 otherwise, and λ=n·binom(n,2)/12+sn/4. Then A₅(n)=floor((binom(n,4)−λ)/5).
- If n≡2 or 4 mod 6, let λ₀=binom(n,3)/4. Then A₅(n)=(binom(n,4)−λ₀−τ)/5, where τ=6 if n≡3 mod 5, and τ=0 otherwise.

The rank-five cyclic-flat maximum is consequently 2+A₅(n) at all these orders. Every maximizing rank-five matroid is paving, by the preceding result.

The divisible-by-six formula uses a bounded adjustment of the previously constructed correction graph. The other two even classes require either a classical deleted design (zero correction) or a six-edge correction, with a local vertex-excess obstruction proving that a one-edge correction is impossible. This companion gives an exact answer for every sufficiently large even order; it does not give the odd-order formulas or an explicit numerical threshold, and is not a second independent resolution of the rank-five problem.

Files: paper.tex, paper.pdf, arithmetic-check.py, check-output.txt, VERIFICATION.md.
