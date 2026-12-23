# Exact counting and Euclidean volume of tropical polytopes and polytropes

**Status:** Internally audited mathematical proof; not external peer review or formal verification. Originality/priority provisional. This is an elementary deduction using established results, not a claim of new poset counting theory.

This manuscript answers Questions 10.1 and 10.2 of Gaubert and MacCaig (2019) for standard binary rational/integer tropical generator inputs, with dimension variable:

- Counting ordinary integer points is #P-complete.
- Computing exact Euclidean volume is #P-hard, and its explicitly computable integer normalization is #P-complete.
- Both lower bounds already hold for full-dimensional polytropes given by actual tropical vertex lists that are square 0/1 matrices. A polytrope is a tropical polytope that is also ordinarily convex.
- The same classifications hold for bounded rational difference-constraint descriptions of polytropes.

The concise proof combines known order-polytope counting identities with an explicit irredundant binary tropical vertex matrix. The upper bounds count lattice points and unit permutation simplices using polynomial-time exact membership. Raw rational volume is not itself an integer-valued #P function. No claims of fixed-dimension hardness or approximation hardness for polytropes.

- [Manuscript PDF](paper.pdf)
- [TeX source](paper.tex)
- [Independent internal audit receipts](COLD-AUDIT.md)
- [Prior-art search and limitations](PRIOR-ART.md)
- [Exact revision record](REVISION.md)
- [Checksums](SHA256SUMS)

Source: [Gaubert–MacCaig, arXiv:1706.06467](https://arxiv.org/abs/1706.06467), [DOI:10.1142/S0218196719500061](https://doi.org/10.1142/S0218196719500061). Section 10, Questions 10.1 and 10.2. Established classical ingredients are credited in the paper.

Rebuild: pdflatex -interaction=nonstopmode -halt-on-error paper.tex twice. Verify using sha256sum -c SHA256SUMS.
