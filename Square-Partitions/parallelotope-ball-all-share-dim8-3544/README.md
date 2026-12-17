# Every skew eight-dimensional box loses to the ball

At **every volume split**, the shortest fence in any eight-dimensional skew box has less than 99.9% of the area of the shortest fence in its equal-volume ball. This adds dimension eight to the [verified comparison in dimensions three through seven](https://github.com/blakestone-x/math/tree/3c340dfbf1847a1e42e6e12e1a62c923f8f7acb4/Square-Partitions/parallelotope-ball-all-share-3-to-7-3541). The new argument combines the angles of the projected corner cones with Gaussian sign correlations to show that if none of the corner cuts is good enough, a shorter projected cut is forced.

[Proof](theorem.md) · [Independent audit](independent-audit.md) · [Integrity manifest](3544.sha256)

Run `node verify-dim8.js` and `node independent-replay.js`. Both use exact BigInt arithmetic and independently enclosed cap integrals. This comparison neither classifies the minimizing cuts nor extends to dimension nine or all convex bodies. Internally audited, not externally peer reviewed.
