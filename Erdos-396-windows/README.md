# Central binomial divisibility on arithmetic progressions

Erdős Problem 396 asks whether for every width $w$ there is an $n\ge w$ such that $n(n-1)\cdots(n-w+1)$ divides $\binom{2n}{n}$. We prove a variable-step result at every width and give an exact small-prime estimate for the original consecutive window. The unit-step existence question remains open. [Original question](https://www.erdosproblems.com/396) · [Manuscript](windows.pdf) · [Editable LaTeX](windows.tex)

For each fixed width, a positive lower density of step sizes $h$ satisfy
$$
\overline{\mathrm d}\left\{n>(w-1)h:\prod_{i=0}^{w-1}(n-ih)\mid\binom{2n}{n}\right\}\ge c_w>0.
$$
The same $c_w$ works across those steps. For any prescribed $q$ one such step can be chosen from $q,2q,\ldots,M_wq$. The proof uses the positive density of the integers $m$ dividing their own central binomial coefficient, proved by Ford and Konyagin, together with finite Szemerédi and a valuation transfer for each fixed pattern. [Ford–Konyagin](https://arxiv.org/abs/1909.03903)

For consecutive windows, count once each prime $p^d\le X$ whose valuation in the product exceeds its valuation in the central binomial coefficient. The number of such primes, averaged over endpoints below $X$, tends to
$$
w\sum_{j\ge d}2^{1-j}\log(1+1/j)\sim\frac{4w}{d\,2^d}.
$$
For width 18, the fraction failing at any small prime is eventually at most $1/(2d)$ for each $d\ge7$. This gives an explicit threshold for the small-prime estimate in the Left to Solve reduction by `physbuzz`. Independently submitted Lean proofs address the qualitative bound. The large-prime survival requirement at unit step is still open. [Reduction](https://github.com/lefttosolve2/open-math-agents/blob/main/reductions/Erdos396.erdos_396.R1.H2.R1.H2.R3.lean) · [Earlier proof submission](https://github.com/lefttosolve2/open-math-agents/pull/44525) · [Second proof submission](https://github.com/lefttosolve2/open-math-agents/pull/45569) · [Live large-prime problem](https://lefttosolve.com/p/Erdos396.erdos_396.R1.H2.R1.H2.R3.H2)

Lean proves exact equality of the central-binomial valuations at $m$ and $m+i$ whenever $p\mid m$ and $2i<p$, and checks the rational budget at $d=7$. The two density theorems are proved in the paper. The standard-library Python verifier compares 9,202 shifted valuations and 5,818 product-divisibility tests against direct binomial arithmetic. Run `python3 -B verify.py`. [Lean proof](ValuationTransfer.lean) · [Verifier](verify.py) · [Output](verification.txt)
