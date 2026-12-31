# Improved uniform phylogenetic display-count bound

Every binary reticulation-visible phylogenetic network on n labelled leaves displays at most

**B^((n−1)/3), where B = (35/2)(399/400)^(2/5) ≈ 17.482487.**

This lowers the previous global base of 35/2 = 17.5 by an exponential-in-n factor. The proof quantifies the local slack of non-equality stars and extracts further dependence through a matching of unused reticulation incidences among equality-pair components.

The original bound 18 and the subsequent local and global 35/2 bounds are credited to [Pons Viver (2026)](https://arxiv.org/html/2612.00047v2) and [Henry Chan Jung (2026)](https://doi.org/10.5281/zenodo.24981864), respectively. The new contribution is the strict uniform improvement below 35/2, not the original star partition or local comparisons.

- [Five-page manuscript](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Exact arithmetic and structural checker](check.py)
- [Technical verification](VERIFICATION.md)

The optimal global exponential constant and the exact maxima in the central parameter region remain open.
