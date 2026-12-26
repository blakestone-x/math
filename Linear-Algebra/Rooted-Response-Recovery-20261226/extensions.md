# Follow-up bounds and questions

26 December 2026. These supplementary arguments extend the estimates in the manuscript. They use the definitions of Section 7. The independent manuscript audits cover the main rates in the paper. The refinements below have a separate status and no formal verification.

## When the group size is bounded

**Proposed corollary.** Fix an upper bound $K$ for $k$ and any $2K$ distinct nonnegative scalar loads. With only those loads and $1\le r\le k\le K$, the upper bound of Theorem 7.1 improves to

$$
2E_{r-1}(\phi)+O_{a,b,K,\phi,\mathrm{loads}}(\eta),
\qquad
\eta=\epsilon(n/k)^{r-\alpha}.
$$

Thus no logarithmic loss is needed in this regime. The matching lower constructions already handle all loads. There is no bound here on the constant as $K$ grows.

**Proof.** At $y=b/(b+t)$, let $C=I-H/b$ and $D_S(y)=\det(I-yC_{SS})$. The gain equals $y/b$ times a quadratic form in $\operatorname{adj}(I-yC_{SS})$ divided by $D_S(y)$. Multiply the difference of the two gains by $D_S\widetilde D_S$. For nonempty $S$ the result is a polynomial of degree at most $2K$ with zero constant coefficient. Both determinants are in $(0,1]$ on $[0,1]$. At the specified points this polynomial has absolute value at most $\epsilon$ for absolute discrepancy, or at most $\epsilon(\|g_S\|^2+\|\widetilde g_S\|^2)/a$ for relative discrepancy. Invert the fixed interpolation matrix, including the known zero at $y=0$. Each coefficient has the same bound up to a fixed factor. The first $K$ Taylor coefficients of $1/(D_S\widetilde D_S)$ are uniformly bounded, by expanding at most $2K$ factors $(1-\lambda y)^{-1}$ with $0\le\lambda\le1-a/b$. Recover the gain coefficients through order $r$ by multiplication. Apply the block sum (11) of Section 7.1. The count is $O_r((n/k)^r)$ for absolute discrepancy and the mass-weighted count $O_r((n/k)^{r-1})$ for relative discrepancy. The polynomial approximation argument finishes the proof.

## Two improvements with unrestricted group size

**Proposed refinements.**

1. Under relative discrepancy alone, the remainder in Theorem 7.1 can be bounded by $O_{a,b,r,\phi}(\eta\log^{2r-2}(1/\eta))$. In the notation of its proof, $1/(a+t)\le y/a$, so $|D(y)-\widetilde D(y)|\le C\eta y$. Apply the same polynomial truncation and Markov bound to the difference divided by $y$. The highest coefficient required now has order $r-1$.
2. For either discrepancy convention, if $r\ge2$ and $\eta>0$ is small, the weaker convergence estimate using $r$ tuned loads actually needs only $r-1$ loads. The coefficient of $y$ in the difference is exactly zero since both coupling vectors have norm one. Sample at $y=\delta i/(r-1)$, $1\le i\le r-1$, with $\delta=\eta^{1/(r+1)}$. The powers $2,\ldots,r$ give an invertible matrix after scaling columns by $\delta^{-\ell}$. Its rows are those of an ordinary Vandermonde matrix times positive row factors. The same uniform tail estimate therefore works. For $r=1$ the upper bound $2E_0$ is automatic.

## Research queue

**First question.** In the growing-size theorem, can one use *two fixed physical loads*, say 0 and 1, while retaining its limiting result? Exact two-profile inversion at every finite dimension does not imply this. The rational interpolation proof above needs more settings and the few-load proof sends loads to infinity. Even the case $r=2$ with $k/n\to0$ merits separate study.

**Conjecture for testing.** Under the full scalar sweep, for fixed $r$ and $a,b$, the difference in each of the first $r$ full moments of $I-H/b$ is $O_{a,b,r}(\eta)$ uniformly in $k$ and $n$. The bounded-$K$ proof gives evidence only with a size-dependent constant. A possible route to refutation is to arrange cancellation of higher moments on all small sets so that the low coefficient of the aggregate response is larger than its size on $[0,1]$ by a growing factor. A near-extremal polynomial for Markov's inequality alone would not suffice. It would have to arise simultaneously from the compatible principal blocks of two positive matrices.

**Critical scale.** For $\epsilon\sim c(k/n)^{r+1-\alpha}$ and $r<k$, determine the limiting diameter as a function of $c$. The construction with $r+1$ clusters gives one family to optimize. It is unresolved whether equal cluster sizes are extremal, or whether the limit depends on the growth of $k$.

**Structured systems.** For graph Laplacians or matrices with prescribed edge signs, the folded pairs may not belong to the class. Separate the gain from forbidden sign changes from the gain due to diagonal or row-sum constraints. For a general Hermitian matrix the obstacle is different. Conjugating every entry preserves all the readings while reversing phases around the cycles.

**Individual transcripts.** Find an efficient certificate for the actual range left by a given set of numbers, with error bars and a lower bound on each nonzero coupling. Theorem 2.1 measures the largest such diameter at zero error over all possible sets of readings. A particular transcript may have much smaller diameter.
