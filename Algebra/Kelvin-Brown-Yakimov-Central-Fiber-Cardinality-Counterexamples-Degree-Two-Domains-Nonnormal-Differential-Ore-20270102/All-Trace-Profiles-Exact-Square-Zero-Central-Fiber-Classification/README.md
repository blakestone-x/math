# Exact square-zero central-fiber classification for every admissible PI trace profile

**Main theorem.** Over any algebraically closed field, in every characteristic, we classify the full square-zero radical-bimodule spectrum of central fibers of prime affine PI algebras finite over their centers, for every admissible trace multiplicity profile. Every permitted array has a realization of all its entries in an affine PI **domain** of the prescribed PI degree, with exactly the specified actual trace-center points and multiplicity rows. The center may be chosen nonnormal.

Let `a_ji` be the trace multiplicities, `d_i` the simple dimensions, `T_i = {j : a_ji > 0}`, and `h_il = max_j(a_ji a_jl)`. Then a directed radical multiplicity array `r` is realizable precisely when:

1. `r_il ≥ h_il − δ_il`, and `r_il = 0` if `h_il = 0`.
2. For any unit-maximal column `i` with `r_ii > 0`, delete that column and all its incident row vertices from the bipartite trace-incidence graph. There must be a remaining component with nonempty boundary not contained in any directed saturation set `{j in T_i ∩ T_l : a_jl = r_il}` or `{j in T_i ∩ T_l : a_jl = r_li}`, for `l ≠ i`.

No additional restriction applies to a nonunit-maximal diagonal, or to zero diagonal radical. The necessary conditions hold even when the radical is not square-zero. The theorem classifies across allowable centers, not over a prescribed fixed center; no claim is made about arbitrary higher-Loewy multiplication types.

The proof combines scalar-action lifting on minimally generated Peirce modules, component-boundary compatibility, tree elimination, and repeated pure local anchors with zero intersections of generic dual subspaces. The explicit domain ambient uses a multi-divisor Weyl/quantum-torus deformation, with exact central reduction and fusion of normalization copies into the prescribed actual trace points. A separate split-order/domain transfer also gives domain attainment.

- [Complete manuscript (12-page PDF)](paper.pdf)
- [LaTeX source](paper.tex)
- [Verification and prior-art record](VERIFICATION.md)
- [Exact diagnostic](repeated-anchor-diagnostic.js) and [recorded output](diagnostic-output.json)
- [SHA-256 manifest](MANIFEST.sha256)

The diagnostic checks finite examples of the tree projection and product-span mechanisms; it is not the proof. The manuscript has received independent mathematical checks; external peer review and external priority remain provisional.
