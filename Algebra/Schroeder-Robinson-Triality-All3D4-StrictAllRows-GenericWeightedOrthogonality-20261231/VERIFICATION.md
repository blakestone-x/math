# Verification

- Frozen mathematical proof 4,799 bytes and exact Sympy checker 21,385 bytes.
- Independent root cold and exact checker replay PASS. Independent discovery-lane cold and separate raw-source symbolic parser reconciled all six arrays (class lengths, degrees, type-2 values, low row, row6, class-sum counts) in each of the three immutable generic tables: all 18 matches PASS. Separate replay of exact certificate PASS.
- Primary Deriziotis–Michler Trans. AMS303 (1987), 39–70, DOI10.1090/S0002-9947-1987-0896007-9. Corrected generic files at immutable commit 7b4e6e01d00786141c33dd44b4b195c7f937d322 of GenericCharacterTables.jl; all three full bodies read, then verified pinned. Blob hashes 3D4.0 1213232fe066f940bfeb8886ab94d5daaaf3b799; 3D4.11 60c3231fda0a774f437c58cb793d46d3be933ff8; 3D4.13 c7bc73f7f3a1f69131cbb28f4dd4b890d1a62baf.
- Exact current Schroeder arXiv2609.26464v2 Conj.3.5, original question remains general. Focused historical exact triality result search found table source but no same-scope positivity theorem. Own exact triality/filtered local conjugating search zero.
- Exact algebraic outputs: class counts q^4+q^3+q²+q+5 or +6, class mass identities, centralizer polynomials, shifted coefficient inequalities for all high types, low row margins 7/134 and exceptional q2 row6 margin37. Not numerical sample testing.
- Two clean pdflatex builds; 2 pages visually checked, no overfull boxes or undefined references; one harmless bibliography underfull.
- Reproduce: `python check.py` (Sympy required).
