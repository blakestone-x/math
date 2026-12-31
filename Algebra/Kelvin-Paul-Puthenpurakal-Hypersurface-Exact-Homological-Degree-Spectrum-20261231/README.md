# Exact homological Hilbert degree spectrum over hypersurfaces

**Main theorem.** For any local hypersurface, finite auxiliary module `N`, proper ideal `I`, and nonfree maximal Cohen–Macaulay module `M` in the natural eventual finite-length domain, three parity-summed Tor/Ext Hilbert functions have the same degree:

$$
\max\{r_0,\dim(\operatorname{NF}(M)\cap\operatorname{IPD}(N))\}.
$$

Here the baseline `r0` is the common degree on punctured-free maximal Cohen–Macaulay modules, NF is the nonfree locus, and IPD is the infinite-projective-dimension locus. The theorem applies even when `N` is not perfect and `I` is non-primary.

**Further exact conclusions:** the baseline is expressed using two finite graded Rees–Tor modules; every attainable degree lies in an explicitly determined integer interval, all of whose integers occur; and whenever the intersection dimension exceeds the baseline, the leading coefficient is an exact sum of Hilbert–Samuel multiplicities. The two Ext functions are pointwise equal to the Tor function of the dual module.

**Why it matters.** [Paul–Puthenpurakal, arXiv:2612.48114v1](https://arxiv.org/html/2612.48114v1) prove degree invariance for special non-primary ideals and leave the opposite Ext function restricted. Earlier [Puthenpurakal, arXiv:2506.23241v1](https://arxiv.org/html/2506.23241v1) supplies the baseline and exhibits failures of unrestricted invariance. Our exact support formula explains both invariance and noninvariance in a substantially broader setting. Established periodicity, thick-category classification, Artin–Rees and Ext–Tor duality are explicitly credited.

**Verification:** two independent internal mathematical reviews, no claim of Lean formalization or external acceptance. Higher-codimension complete intersections and individual parity leading coefficients are outside this paper's scope. See paper.tex and VERIFICATION.md.

[Compiled manuscript (PDF)](paper.pdf)

**Audited companion:** [All-codimension covariant Ext: exact Koszul baseline](All-Codimension-Covariant-Ext-Koszul-Baseline/README.md).
