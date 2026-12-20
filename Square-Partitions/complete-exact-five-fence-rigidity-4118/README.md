# Five-step fence rigidity

If a strictly convex planar wall has a globally defined proper equal-length fence successor and five successive steps return to the start from every point, the wall must be a circle. Both winding numbers are covered at C² arclength regularity, including walls allowed to have zero curvature at individual points.

[The proof](theorem.md) combines a corrected winding-two argument with a new winding-one trace certificate. Run `node check.cjs` to reproduce the 252 exact interval tiles. This proves the rigidity theorem under the stated successor assumption; it does not prove that such successors arise for all optimal fence problems or that the disk wins at every area split. The proof was independently checked internally, not externally peer reviewed.
