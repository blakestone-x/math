# Han Conjecture 2.13 — exact unshifted base-three Hankel gap law

For every integer polynomial ρ with ρ(0)=1 and ρ≡1−2x²+2x³+2x⁵ mod9, define G(x)=∏ρ(x^{3^j}). Every n≥1 satisfies v₃(H_n(G))=1 if n≡4,6 mod9, 2 if n≡5 mod9, and 0 otherwise. This proves the literal unshifted Conjecture 2.13 using the degree-four continued-fraction gaps and two first-order kernel moments. It does not assert a general solution for other gap classes.

- paper.pdf / paper.tex: standalone mathematical proof.
- verify.js: exact all-word modular certificate, 30 installed rows, 90 transitions; run `node verify.js`.
- verify_independent.py: independently authored exact checker, SymPy 1.14.0; run `python verify_independent.py`. Alternate retained-row closure has 292 generators, 876 transitions.
- lean/: formal proof of generic determinant residual algebra only; no Lean claim for the continued fraction, Cartier automaton or full theorem.
- VERIFICATION.md: audit and priority receipts.

Han's M4mod9 mod-nine technique and gap-end method, prior binary digital Hankel recursions, and the separate shifted Conj.2.19 companion are credited. AI-assisted independent research; internal hard audits and exact computation are not outside peer review.

