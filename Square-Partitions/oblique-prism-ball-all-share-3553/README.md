# The ball beats triangular, quadrilateral and pentagonal prisms at every split

In three dimensions the result covers right and oblique prisms. More generally, it holds when the orthogonal shadow perpendicular to the extrusion has a corner of at most 117°. Every such prism has a shortest dividing surface strictly below 99.9% of the equal-volume ball’s at every nontrivial split.

[Proof](theorem.md) · [Independent internal audit](independent-audit.md) · [Exact checker](verify-prism.js) · [Integrity manifest](3553.sha256)

The proof uses two paired corner cones, a projected cut and a plane. Run `node verify-prism.js` to replay the 2,000 rational cells and both tails. No all-hexagon or actual minimizing-cut claim. Internally audited, not externally peer reviewed.
