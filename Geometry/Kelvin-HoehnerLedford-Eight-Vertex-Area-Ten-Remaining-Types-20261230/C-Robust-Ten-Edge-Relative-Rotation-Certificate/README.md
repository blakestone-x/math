# A global relative-rotation certificate near the eight-vertex candidate

This is a new conditional global result for the remaining labeled triangulation `C` in Hoehner–Ledford's eight-point maximal-area problem ([arXiv:2205.09096v4](https://arxiv.org/abs/2205.09096v4), Problem 7.3; [published paper](https://doi.org/10.1016/j.disc.2023.113595)).

**Theorem.** Fix the certified symmetric D₂d candidate, of surface area approximately 8.122235502138. Every origin-interior convex realization of the labeled triangulation C (including triangulations of polygonal facets) whose ten inner-pair/cross-plane edge squared half-chords differ by at most 10⁻⁴ from the reference has area at most the reference, with equality only congruence. The other eight edge lengths are unrestricted.

The proof reconstructs two four-vertex blocks from their ten internal Gram entries. Their relative position is a proper rotation, covered by four compact quaternion charts. Exact geometric support cuts and directed interval area/mean-value bounds leave only the established anisotropic local maximality cube.

- [Proof manuscript](manuscript.pdf) ([LaTeX](manuscript.tex))
- [Exact checker](checker.js)
- [Verification and pinned dependencies](VERIFICATION.md)

Run Node.js:
```sh
for k in 0 1 2 3; do node checker.js "$k" 100; done
```

The second argument is measured in units of 10⁻⁶ in squared half-chord d = (1 − p_i·p_j)/2. The complete author replay used 129,020 interval nodes (37,270 geometric cuts, 176 local leaves, 27,066 strict upper-bound leaves).

**Scope:** the general eight-vertex maximum remains unresolved. This result proves a global conditional bound with a nonzero ten-dimensional localization box; it does not prove an arbitrary global maximizer lies in that box. This work has internal independent checks, not external referee acceptance or a first-priority claim.
