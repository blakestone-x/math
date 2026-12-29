# First-derivative chromatic reconstruction with independent repeated skeleton weights

**Status:** complete analytic reconstruction theorem for the stated broad class; independently internally audited. Stanley's general tree conjecture remains open.

[Standalone manuscript (PDF)](manuscript.pdf) · [LaTeX proof](manuscript.tex) · [Verification and source comparison](VERIFICATION.md)

Let T be a proper tree of order at least three (each nonleaf adjacent to a leaf), and weight each vertex in its nonleaf skeleton by 1 plus the number of its attached original leaves. Suppose all vertices with repeated weights form an independent set; these vertices may have arbitrary internal degrees. Then Awan's first derivative Φ_T=π(∂X_T/∂p₁), π(p₁)=0, determines T among **all unweighted trees**, without arithmetic separation on the integer weights. The full chromatic symmetric function X_T therefore also distinguishes T from every tree.

The proof recovers unknown common-neighbor counts through the two-edge forest layer, subtracts a formal matching baseline and known wedge corrections, establishes strict row diagonal dominance in a Laurent coefficient system, and reconstructs maximal cliques. A nonzero top derivative layer detects properness of an arbitrary tree competitor. The companion weighted forest polynomial theorem reconstructs any positively integer-weighted tree whose repeated-label vertices form an independent set from only its top three factor layers. The p₁-free X specialization alone is asserted among proper opponents only.

This extends the multiplicity-isolated repeated-leaf theorem of [Awan, arXiv:2609.13464v2](https://arxiv.org/html/2609.13464v2) and related Zeng work, not Stanley's unrestricted conjecture. Compile twice with standard pdflatex/AMS and microtype.
