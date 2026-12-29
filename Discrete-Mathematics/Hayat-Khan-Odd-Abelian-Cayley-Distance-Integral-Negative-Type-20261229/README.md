# Odd abelian Cayley graphs with integral negative-type distance spectrum

**Status:** complete classification in the stated class; two independent internal mathematical audits; no external peer review or Lean formalization. Priority provisional.

[PDF](manuscript.pdf) · [Source](manuscript.tex) · [Audit](AUDIT.md)

Every connected finite simple Cayley graph of odd order over an abelian group has integral distance spectrum with exactly one positive eigenvalue if and only if it is a Cartesian product of cliques. The direct-product group structure is characterized too. This gives odd-q Hamming cospectral rigidity within this abelian Cayley class. Hayat–Khan Problem 7.1 in its unrestricted class remains open. Klotz–Sander's Galois atoms, Huang–Li's integrality equivalence, and classical Fourier/Ramanujan machinery are credited. No even-order or nonabelian extension claimed.

Four pages visually checked. Compile twice with pdfLaTeX. SHA-256 source 8aef58aa76bb4ec258629811d3b16999a900200c8230f8243b120fe37a5b2470; PDF e683718e8c7e8b1b19cdd68623fd9d0ebdec41d90bc067696fd246b0643276cd.

**Formalization:** [actual abelian group structural theorem and product adjacency in Lean](Lean/OddCayley/README.md), 16 declarations; Fourier/spectral input and converse remain prose.

**Beyond abelian Cayley graphs:** [odd-prime-power Hamming distance spectral rigidity in arbitrary connected transmission-regular graphs](Transmission-Regular-Hamming-Rigidity/README.md); q≥5, not unconditional.
