# Verification — exact monomial Gram and tiled order discriminants

## Internal mathematical audits

The exact 10,315-byte proof note received independent FULL mathematical PASS from Odd, Matroid, and Kelvin root. The reviewers checked:
- monomial coordinate occupancy formulas for arbitrary fractional ideals, with square-generated rather than ordinary squares in pure principal terms;
- upper inclusion by mixed multilinearity and transpose pairing;
- exact cyclic polarization: choose the slot permutation so its composition with the involution of shared coordinates is one cycle; the complementary determinant assignments must be constant on this cycle, yielding exactly two transposed terms with the same sign;
- weighted coefficient extraction without division or infinite-field assumptions;
- tiled order primeness, actual center, reduced trace, and trace closure from characteristic-coefficient cycle products, including nonnormal base domains;
- explicit characteristic-two and characteristic-not-two examples and the top and lower ideals.

No substantive mathematical defects were found. The polished manuscript preserves the exact theorem and scope; final source fidelity and PDF compile/render are to be recorded by root before publication. No external peer review or Lean formalization is asserted.

## Exact diagnostics

Author executed check.js via V8. It enumerates all involutions on coordinate sets of size 1 through 8 and all nonempty distinct row supports, constructs the exact slot permutation, then checks all row-choice masks. Across 1,115 involutions, 230,063 row supports and 5,581,534 assignments, exactly two qualifying assignments occurred in every support. Output is preserved in check.json. This checks the support-selection combinatorics; the coefficient and sign argument is analytic.

Odd independently reconstructed the cyclic selection proof and executed a separate sign diagnostic covering 527 coordinate subsets, 19,764 choices and 1,054 surviving signs, PASS. This second run is an internal audit receipt; the included author checker does not claim to reproduce those exact independent counts.

## Prior and version verification

Current canonical main before this research: f56fbb5871c46190e6f3f52fe47d5babb39d2586, complete untruncated Algebra tree (3,887 entries), current and both archived Kelvin indexes and both README archive variants checked for tiled/monomial discriminant terms. The earlier direct predecessor Pointed-Pfaffian-Discriminants-Exact-DVR-And-Pinched-Valuation-Gaps, immutable 88686c44dbf63193e648012325dc0b4170ebc377, covers characteristic-two pointed/Pfaffian structure and valuation results, not the arbitrary-coordinate cyclic polarization identity.

Brown–Yakimov, DOI10.1016/j.aim.2018.10.024, published journal §2.4(1) was directly checked via ScienceDirect primary HTML search response. It already correctly states the top ideal is (x,y)^2 for the rank-two example in characteristic not two. The arXiv v4 PDF §2.4(1) and Glasgow institutional accepted PDF p.9 were separately inspected (the latter visually via screenshot); both omit that exponent. The journal fixed it, so no claim of a new published correction is made. The published example is prior; the exact global formula over arbitrary fractional ideal arrays and all lower degrees is the contribution.

Rolling 90-day and older searches for tiled/matrix orders, modified discriminants and exact hyperbolic ideals located adjacent classical tiled-order theory and the published special case, not the exact cyclic-polarization identity. Priority remains provisional; final live-main check recommended.

Final lead check reran the included Node.js checker (exit zero, exact counts matched), compiled LaTeX twice successfully after editorial macro and alignment fixes, and rendered all five pages for visual review. No final compiler warnings or overfull boxes.
