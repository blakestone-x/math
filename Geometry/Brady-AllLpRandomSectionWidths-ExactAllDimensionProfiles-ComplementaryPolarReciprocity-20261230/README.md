# Random sections of all ℓ_p balls: exact profiles and complementary polar reciprocity

A sharp asymptotic for the ambient spherical mean width of a Haar random section of every fixed $\ell_p^n$ ball, along **every** dimension sequence $1\le k\le n\to\infty$ and in each fixed positive moment.

- For $1<p<\infty$, the proportional-limit coefficient is an explicit Gaussian scalar shrinkage profile, matched to both endpoints.
- For the cross-polytope ($p=1$), the nearly full section width has exact equivalent $\sqrt{2\log(n/(n-k+1))/n}$.
- For all dual exponents $p,q$, the proportional profiles satisfy the exact complementary reciprocity $F_q(\alpha)F_p(1-\alpha)=\sqrt{\alpha(1-\alpha)}$. The random complementary sections of polar balls therefore have normalized width product tending to one, with exact equivalent $\mathbb E\chi_k\,\mathbb E\chi_{n-k}/n$.

[Manuscript PDF](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Verification](VERIFICATION.md)

### Scope and credit

Extends the [cube-only sharp width profile](https://github.com/blakestone-x/math/tree/7214d479f539ef89bdc80e21527de9d2d3b94bcd/Geometry/Brady-RandomCubeSectionMeanWidth-SharpAllDimensionRegimes-AndMomentConvergence-20261230). The original order question [MathOverflow 490776](https://mathoverflow.net/questions/490776) has prior accepted formal proof [Left to Solve PR 224321](https://github.com/lefttosolve2/open-math-agents/pull/224321). Classical deterministic extremal section averages (Barthe–Guédon–Mendelson–Naor, [math/0503650](https://arxiv.org/abs/math/0503650)), random Dvoretzky sections (Paouris–Valettas–Zinn, [1510.07284](https://arxiv.org/abs/1510.07284)), the fixed-dimensional functional limit theorem of [Prochno–Thäle–Tuchel](https://arxiv.org/abs/2412.16054) (which already implies the fixed-k finite-p first-order width), and convex Gaussian min–max comparison and related M-estimation analyses (including [optimal-cost limits, Remark 3.4.11](https://arxiv.org/abs/1601.06233) and [robust-regression asymptotics](https://arxiv.org/abs/1311.2445)) are credited. The scope here is the joint all-exponent, all-dimension-sequence sharp random width profile and its complementary polar product reciprocity, not a universal inequality for fixed deterministic subspaces or first Gaussian regression analysis.

