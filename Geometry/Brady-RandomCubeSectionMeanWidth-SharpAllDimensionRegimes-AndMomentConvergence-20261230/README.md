# Sharp random cube-section mean widths in every dimensional regime

For a Haar random $k$-plane $E\subset\mathbb R^n$, this paper gives a single sharp asymptotic for the ambient spherical mean width of $E\cap[-1,1]^n$, along **every** sequence $1\le k\le n\to\infty$, with convergence of the normalized width in every fixed positive moment.

- If $n/k\to\infty$, the width is asymptotic to $\mathbb E\chi_k/\sqrt{2\log(n/k)}$. This includes fixed dimension and every growing sparse ratio.
- If $k/n\to\alpha\in(0,1]$, the width divided by $\sqrt n$ tends to an explicit Gaussian expression: $F(\alpha)=\sqrt{(1-\alpha)\mathbb E(|Z|-\tau)_+/\tau}$, where $\tau=\Phi^{-1}(1-\alpha/2)$, and $F(1)=\sqrt{2/\pi}$.
- The unified equivalent is $(\mathbb E\chi_k/\sqrt k)\sqrt n F(k/n)$.

[Manuscript PDF](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Verification](VERIFICATION.md)

### Scope and references

The source is [MathOverflow 490776](https://mathoverflow.net/questions/490776). The original order-of-magnitude conjecture already has a prior accepted formal proof ([Left to Solve PR 224321](https://github.com/lefttosolve2/open-math-agents/pull/224321), merged December 8, 2026; [credit record](https://lefttosolve.com/p/mo-490776)). The present result refines the absolute two-sided constants to a sharp, all-sequence asymptotic. Earlier random polytope gauge order bounds are credited to Litvak–Pajor–Rudelson–Tomczak-Jaegermann (Advances in Mathematics 195, 2005, Theorem 4.10). The exact symmetric Gaussian polytope expected-volume formula is due to [Kabluchko–Zaporozhets](https://arxiv.org/abs/1706.08092), and proportional-dimension analysis uses the [convex Gaussian min-max theorem](https://proceedings.mlr.press/v40/Thrampoulidis15.html), with related M-estimation work [here](https://arxiv.org/abs/1601.06233).

