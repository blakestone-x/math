# Fixed-element Filippov contractions: complete field-characteristic classification

For every arity n ≥ 3, an alternating n-bracket is universally forced to satisfy the Filippov identity by all of its fixed-element (n−1)-Filippov contractions **exactly when n is odd and the field has odd prime characteristic p dividing n−1**.

The negative answer in characteristic zero is already due to Mikołaj Rotkiewicz (2003), and is explicitly credited. The contribution is the exact modular characteristic boundary, including positive cases and finite-dimensional constructions in every negative case, derived by a signed odd-graph linear-algebra reduction. Alternating in characteristic two means repeated-input vanishing.

- `paper.tex`: self-contained proof, including the classical integral Bier basis and modular dual certificates.
- `VERIFICATION.md`: analytical and diagnostic checks.
- `checker.js`: optional exact modular recurrence checks (finite diagnostics only, not the theorem proof).

Primary source: [Grabowski–Marmo (1999)](https://arxiv.org/abs/math/9902128v3); [Rotkiewicz (2003), journal PDF](https://www.iam.fmph.uniba.sk/amuc/_vol-72/_no_1/_rotkiewicz/rotkiewicz.pdf).

[Read the PDF](paper.pdf).
Independent diagnostics: `node independent-matrix.js` and `python3 independent-gfp.py` (NumPy).
