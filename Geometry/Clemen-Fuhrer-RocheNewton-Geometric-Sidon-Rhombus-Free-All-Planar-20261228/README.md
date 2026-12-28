# Rhombus-free subsets of arbitrary planar point sets

**Theorem.** Every finite planar set of n distinct points contains a rhombus-free subset of size Ω(n^(2/3)), with an absolute implicit constant. This removes the rich-line hypothesis from Clemen–Führer–Roche-Newton [Geometric Sidon Problems, Theorem 8 and §5](https://arxiv.org/html/2606.05841v1#S5), answering their explicit question affirmatively. The previous unrestricted lower bound contained an additional (log log n/log n)^(1/3) loss.

[Four-page manuscript PDF](manuscript.pdf) · [TeX](manuscript.tex) · [Complete proof](proof.md) · [Three cold audit summary and source comparison](audit.md).

The method isolates O(n²) rhombi with rich diagonals using incidence geometry and then uses the Guo–Warnke pseudorandom independent-set theorem on the remaining good hypergraph; constant thinning removes the bad family without losing the exponent. The exact new codegree bound Γ≤2 follows from equilateral triple completions. Source incidence machinery and Guo–Warnke theorem credited. Optimality of exponent, distance Sidon problems, and external priority not claimed. Internal audits are not peer review.

SHA-256 PDF `905ca574c539bcb1e42f4f103855bb24115c28a82a30abc029b3df8cde1fb3ce`; TeX `5e9097bce4cfc1861fda95836441fac7325471d0d5cff3a3fee85e00a38431ef`.


[Actual Lean geometry and finite incidence core](Lean-Actual-Geometry-Incidence/README.md). Kernel checked Γ≤2, Δ3≤3 and exact bad-rich-diagonal count; probabilistic asymptotic remains prose.
