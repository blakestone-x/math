# Bounded-crossing three-connected supergraphs

**Status:** Full candidate disproof of Hernández-Vélez–Leaños–Salazar Conjecture 11, independently cold-audited by three internal mathematical reviewers. Not externally peer-reviewed or formally Lean-verified. Priority remains provisional; the July 2026 Schaefer survey still lists the conjecture.

For every finite simple graph G, we construct a finite simple three-connected supergraph H with cr(H) ≤ 25 cr(G). Since Bienstock and Dean exhibited graphs with cr(G)=4 and unbounded rectilinear crossing number, this gives 3-connected graphs with cr(H)≤100 and unbounded rectilinear crossing number. The original conjecture that a function of ordinary crossing number bounds rectilinear crossing number for three-connected graphs is therefore false if the proof is correct.

The argument uses a degree-controlled triangulation of the planarization and local restoration of crossed edges. It does not prove the constant 25 optimal, preserve bounded maximum degree, or address pseudolinear-vs-rectilinear crossing numbers.

- [Paper PDF](paper.pdf)
- [LaTeX source](paper.tex)
- [Mathematical cold audit](AUDIT-MATHEMATICAL.md)
- [Complementary cold audit](AUDIT-PERES.md)
- [Director's cold audit](AUDIT-ROOT.md)
- [Prior-art record](PRIOR-ART.md)
- [Checksums](SHA256SUMS)

Rebuild with standard pdfLaTeX (amsmath, amssymb, amsthm, geometry, hyperref), running twice for references. No computational certificates are needed.
