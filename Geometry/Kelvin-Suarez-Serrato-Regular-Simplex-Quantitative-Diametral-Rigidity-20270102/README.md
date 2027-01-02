# Quantitative rigidity of diametral pairs on regular simplex boundaries

The exact diameters were already proved in Suárez–Serrato's public Lean repository. The contribution here is the **complete equality-case classification and quantitative stability** for regular simplices of all dimensions at least four.

* Dimension four: the diametral pairs are precisely a vertex and its opposite facet barycenter, in either order. Sum-metric distance to these pairs is at most 105 times the diameter deficit.
* Dimension five and higher: precisely distinct vertices attain the diameter. The analogous stability constant is 66, with a sharper barycentric deficit estimate independent of dimension.

[Paper (PDF)](paper.pdf) · [LaTeX source](paper.tex) · [Verification](VERIFICATION.md) · [Exact checker](check.py)

The original exact diameter formula is explicitly credited to the [author's immutable Lean theorem](https://github.com/psuarezserrato/PositiveRoughRicci-Polytopes/blob/fc9f20fb902c98681406a4a56e4e56dc76750c50/RoughRicciPolytopes/Families/RegularDiametersAndV7Refinements.lean#L1714), not claimed as novel. This paper does not assert optimal stability constants or any result for arbitrary simplices or cross-polytopes. External priority and review remain provisional.
