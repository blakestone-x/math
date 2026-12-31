# Every rank-one linear two-local Rota–Baxter map of nonzero weight on Witt/Virasoro is ordinary

**Complete answer to the rank-one question in §6 of Asif–Yusupov, arXiv:2612.47816v1**, with an extension from the complex numbers to arbitrary characteristic-zero fields.

The new structural result is a two-generation theorem: a linear hyperplane of the Witt algebra or the Virasoro algebra contains no pair generating the entire algebra exactly when it is an evaluation hyperplane. If the hyperplane is not itself a Lie subalgebra, it already contains two generators of the whole Lie algebra.

At nonzero weight λ, every linear rank-at-most-one two-local map with entirely unrestricted ordinary witnesses is consequently zero or

$T(x)=-\lambda E_a(x)v/E_a(v),\quad a\in k^\times,\quad E_a(v)\ne0.$

where $E_a(L_i)=a^i$ and $E_a(C)=0$. Every such map is an ordinary Rota–Baxter operator.

## Files

- `paper.tex`, complete algebraic proof.
- `checker.js`, exact integer-polynomial diagnostics for the constructive bracket identities and mixed paths.
- `VERIFICATION.md`, scope, provenance, and independent review summary.

Run the optional diagnostic with `node checker.js`. It does not replace the proof.

## Prior work and scope

[Asif–Yusupov, 2026, arXiv:2612.47816v1 §6](https://arxiv.org/html/2612.47816v1) pose the exact unrestricted rank-one question. Their Lemma 3.5 and Theorem 3.6 describe evaluation hyperplanes and ordinary rank-one operators; Proposition 3.9 gives the key necessary conditions, and Theorem 3.10 resolves the special image line spanned by $L_0$. We supply the previously missing no-generating-pairs implication. The codimension-one Lie-subalgebra classification is also credited to [Ondrus–Wiesner, Proposition 2.3, 2018](https://doi.org/10.1016/j.jalgebra.2018.01.042).

The result is internally independently audited, not formally verified in Lean or externally refereed. No unrestricted higher-rank, nonlinear, or zero-weight result is claimed.


[Standalone manuscript (PDF)](paper.pdf) · [LaTeX source](paper.tex) · [Verification](VERIFICATION.md).

