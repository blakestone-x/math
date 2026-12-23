# Two conjectures on normalized hierarchical complexity

**Status:** two internal independent mathematical audits pass on the exact manuscript. Not Lean-formalized or externally peer-reviewed. Priority remains provisional.

Smith and Smith (PLOS Complex Systems, 2025) gave two explicit conjectures on their normalized measure of network statistical complexity.

- **Conjecture 1 (false):** the measure is not universally below 1/3. A connected 7-vertex graph has exactly 21√2/80 > 1/3; an infinite connected family approaches 4√2/15. Optimizing the star-and-matching family gives about 0.37768. The sharp universal supremum remains unproved.
- **Conjecture 2 (true):** sparse random geometric graphs at fixed average-degree scale have normalized complexity converging to zero almost surely, with rate O(log² n/[n(log log n)²]). This holds in any fixed Euclidean dimension with bounded sampling densities and radius of order n^(-1/D), under any coupling between sample sizes.
- A direct argument also gives an almost-sure O(√(log n/n)) rate for fixed-density dense Erdős–Rényi graphs. Their qualitative zero-limit is already the source's Theorem 2, not a new conjecture resolution.

The original authors' star/matching example is explicitly credited; the new counterexample uses different proportions and its connected complement. No novel concentration inequality is claimed.

- [Manuscript PDF](paper.pdf) | [LaTeX source](paper.tex)
- [Independent mathematical audit](COLD-AUDIT.md) | [Complementary audit](COMPLEMENTARY-AUDIT.md)
- [Source and prior-art search](PRIOR-ART.md)
- [Checksums](SHA256SUMS)

Compile with pdfLaTeX twice. No external datasets or computational certificates are needed for the proofs. Verify packet integrity with `sha256sum -c SHA256SUMS`.
