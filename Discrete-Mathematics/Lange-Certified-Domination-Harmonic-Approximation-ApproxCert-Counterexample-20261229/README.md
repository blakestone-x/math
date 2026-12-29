# Certified domination: harmonic approximation and a published pseudocode counterexample

**Status:** Both scoped contributions passed two independent internal mathematical audits; exact 54-vertex replay reproduced in independent implementations. Not externally peer-reviewed or fully Lean-formalized. Novelty provisional.

[Manuscript PDF](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Python replay](replay.py) · [Expected output](replay.out) · [Audit](AUDIT.md)

We give a deterministic H_(Δ+1)-approximation for minimum certified domination in arbitrary simple graphs (maximum degree Δ), with exact treatment of Δ≤2. Mandatory supports, residual greedy covering and repeated pruning/repair yield the bound. This matches the leading logarithmic factor of Lange's recent hardness theorem up to the stated degree bound. The classical greedy, structural and swap ideas are credited; no weighted variant or approximation guarantee for ApproxCert itself is claimed.

Separately, a 54-vertex minimum-degree-two graph is a counterexample to the **literal published one-pass Algorithm 3 pseudocode** of Raczek–Miotk, IEEE Access 2025, DOI 10.1109/ACCESS.2025.3532392, Theorem 3. With an allowed fixed scan order it produces a dominating set but leaves two selected vertices with exactly one outside neighbor. The authors' actual implementation was not inspected and no software defect is asserted. Reproduce with `python3 replay.py` and compare to replay.out.

Primary Lange arXiv:2612.42334v1 and IEEE Access algorithm, earlier Dettlaff certified domination results and classical harmonic set cover credited. Exact historical/24-month/90-day equivalent-term, WRS and own checks found no matching approximation or published pseudocode correction as of December 29, 2026. Priority provisional.

Compile twice with pdfLaTeX. Source SHA-256 2b2f83d91ff595a254568ee17ebc6984c2cd1681059f5580352238e2be1dcf26; PDF f35e6b27537fa56e2215350a5acd8790a48f92219b92236be8aa70427105729e. Replay SHA 21d1403cd998d4c36c67f5d8a359ac38d5a17a416c1fc2167a7cbbbac8149e62, output f2f872ded679503a2dc70e2a1c02cfc1b967a855fcb6692825c5e9e6e7c77f06. Four pages visually inspected.

## Kernel verification of the finite example

[Lean proof and clean replay](Lean/LiteralCounterexample/README.md). The exact literal 54-vertex witness is verified by ordinary kernel decision procedures. 17 declarations, 34 duplicate standard-or-fewer axiom reports (32 with no axioms, 2 with propext only). The actual counterexample theorem is axiom-free. This checks the finite modeled pseudocode, not the authors' software implementation.
