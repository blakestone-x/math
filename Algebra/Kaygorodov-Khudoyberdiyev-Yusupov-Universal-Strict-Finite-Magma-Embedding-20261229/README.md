# Universal strict finite magma algebra embeddings

[Four-page manuscript](manuscript.pdf) · [LaTeX](manuscript.tex) · [Bibliography](references.bib) · [Verification](VERIFICATION.md) · [Kernel-checked binary coordinate construction](formal/README.md).

Complete affirmative answer to Question 7 / Conjecture 7 in [Kaygorodov–Khudoyberdiyev–Yusupov, arXiv:2612.38449](https://arxiv.org/abs/2612.38449): for each n≥1 a **single** magma on n⁴+1 elements works over every field and contains an isomorphic copy of every n-dimensional arbitrary bilinear algebra. The ambient multiplication table has exactly one basis-vector output per input pair, not adjustable scalar coefficients. Also extends to any fixed finite signature of multilinear operations of arity at least two.

The elementary, slightly larger n⁴+n+1 binary construction (arbitrary field and actual curried bilinear map on finite coordinate space, strict table multiplication, injective linear homomorphism) is Lean kernel-checked. The improved bound, standard basis transport to arbitrary finite-dimensional vector spaces, lower bound and multilinear signature extension are mathematical prose. No claim of optimal ambient size, unital/associative preservation or same-dimensional Q10 degeneration. Two independent internal mathematical audits, priority provisional, no external peer review.
