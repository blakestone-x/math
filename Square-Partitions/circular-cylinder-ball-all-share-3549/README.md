# The ball beats every finite right circular cylinder at every split

At any nontrivial volume split, the shortest fence in a three-dimensional right circular cylinder is strictly smaller than the shortest fence in an equal-volume ball. The conclusion holds for every aspect ratio, from very flat cylinders to very tall ones. It does not identify the best cut in the cylinder.

[Proof](theorem.md) · [Independent internal audit](independent-audit.md) · [Exact certificate](verify-cylinder.js) · [Integrity manifest](3549.sha256)

The proof uses three explicit types of cut: a plane, a lifted cut of the base disk, and a sphere centered on the rim. An exact rational program verifies the intermediate range, and a limiting corner bound handles arbitrarily small volumes. Run `node verify-cylinder.js` and `sha256sum -c 3549.sha256` to reproduce the checks. Internally audited, not externally peer reviewed.
