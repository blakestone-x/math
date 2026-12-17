# The ball beats every three-dimensional ellipsoid at every split

For a ball and any nonspherical ellipsoid of the same volume in three dimensions, the least area needed to divide the ball is strictly greater, at every nontrivial volume split. The result includes flattened, elongated and fully triaxial ellipsoids, even with arbitrarily different axis lengths. It closes the gap between the earlier near-half and small-share results for this class.

[Proof](theorem.md) · [Independent internal audit](independent-audit.md) · [Exact certificate](verify-pair-polynomial.js) · [Integrity manifest](3548.sha256)

An explicit spherical cut becomes strictly cheaper at fixed share as the ball is deformed along a volume-preserving path to the ellipsoid. The proof combines two covariance comparisons and a symbolic positivity certificate. Run `node verify-pair-polynomial.js` and `sha256sum -c 3548.sha256` to replay the algebra and verify the packet.

This proves the comparison for ellipsoids in three dimensions, not the broader convex-body conjecture or a classification of optimal cuts. Internally audited, not externally peer reviewed.
