# Verification

- Frozen mathematical note: 7,115 bytes, including robust Jordan-degree argument for the ten generic types absent from CHEVIE; separate exact tiny-case note 2,531 bytes.
- Independent root and discovery-lane cold audits passed. Initial visual ambiguities in Tong–Viet Table 1 were resolved by reading the actual text, and additionally eliminated by an exact polynomial certificate and the omitted-type Jordan odd-index bound. Both tiny tables independently checked against original data, with separate exact replay.
- Primary source: C. A. Schroeder arXiv:2609.26464v2 (December 1, 2026), Conjecture 3.5. Actual current source read. Its Theorem 3.6 addresses one PSU3 Weil row, not these Ree families.
- Both generic Malle/CHEVIE tables (2F4.1 and 2F4.2) read in full at immutable GenericCharacterTables.jl commit 7b4e6e01d00786141c33dd44b4b195c7f937d322. Class-length formulas, class sums, and degree lists identical. Footer explicitly identifies ten missing types; Tong–Viet arXiv:1103.3937v2 Table 1 read in text and visually. ATLAS/GAP tiny tables from CTblLib 1.3.11-1 actual MOT entries, file ctotwis1.tbl (source URLs in manuscript).
- Exact generic checker: all 51 class length × centralizer = group order identities, 32 semisimple centralizer bounds, 37 degree-polynomial inequalities after x=2+t PASS. Uses Sympy exact rational polynomial coefficients. Entire proof including character theory remains ordinary mathematics.
- Exact tiny checker: all 22 and 29 rows and all 40 divisors each PASS using Fraction, Ramanujan sums, and power maps (no floating-point approximation).
- Current own exact search and raw WRS index 14,045 records gave zero same-scope results; targeted historical search found table sources and the author's original conjecture but no same-scope proof. No exhaustive priority claim.
- Two clean pdflatex builds, two pages, each visually inspected; no overfull boxes or missing references. One harmless bibliography line underfull.
- Run: `python check-generic.py` (requires Sympy), `python check-tits.py` (standard Python library).
