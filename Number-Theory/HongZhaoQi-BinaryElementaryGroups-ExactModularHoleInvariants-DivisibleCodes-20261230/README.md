# Modular holes of elementary abelian binary groups via divisible codes

The manuscript determines every nonzero modular-hole invariant of an elementary abelian binary group. For the zero residue it gives closed formulas for moduli with two-adic valuation at most two and an exact inverse correspondence to minimum-length divisible codes for all higher valuations. The parity-check construction and Walsh congruence also describe all nonzero-residue obstructions.

Hong–Zhao (Discrete Mathematics 2024, DOI 10.1016/j.disc.2024.113967) and Qi (arXiv:2612.45852) motivate the zero-sum problem. Schmid's odd-modulus p-group formula, Bonisoli's equidistant codes, Ward's repetition theorem and the classical doubly-even code bounds are credited.

[Manuscript](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Supporting records](VERIFICATION.md)

The finite diagnostic is reproducible with Python 3.8 or newer: `python checker.py`. It exhausts ranks 1–3 and moduli 2–16, omitting the infinite zero-hole case modulo two. This is a consistency check, not a proof of the general theorem.

[Complete nonzero-residue theorem in Lean](Lean/NonzeroModularHoles/README.md)

[Full binary modular-hole theorem in Lean](Lean/FullBinaryModularHoles/README.md): zero and nonzero residues, exact low-power formulas and general divisible-code threshold.
