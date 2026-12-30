# Near-diagonal and growing-order Borsuk bounds

**Status:** two internal independent analytical audits passed. External review pending.

[Proof PDF](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md) · [Parent fixed-order and exact diagonal result](../README.md)

For 1 ≤ s ≤ n − 2, the higher-point Borsuk number satisfies **n + 1 ≤ bₙ₋ₛ(n) ≤ n + s + 2** whenever **n ≥ s(s + 2) + 2**. In particular bₙ₋₁(n) ≤ n + 3 for all n ≥ 5.

More generally let λ = (n + 1)/k, 2 ≤ k ≤ n. When n ≥ ⌈4λ²⌉, there is a universal constant C with bₖ(n) ≤ C n√λ log(2λ) exp(λ/2). This is linear in dimension for k a fixed positive fraction of n.

The strict balanced-simplex threshold is exact **for that cap-cover construction**, not an exact partition-number classification. Optimal n + 2 fixed-direction covering geometry cannot meet the worst-case strict threshold at k = n − 1, but that does not preclude a better set-adaptive partition.

Known generalized Jung and spherical-cover geometry credited: Hare–Jarry-Bolduc–Kerleau–Royer LAA 680 Thm 3.2, Böröczky–Wintsche, and Litvak–Sonnleitner–Szczepanski. This companion does not count as a separate resolution of MathOverflow 519622.

Reproduce the arithmetic diagnostic with `node verify.js`; compile with `pdflatex manuscript.tex` twice. The proof is analytical.

