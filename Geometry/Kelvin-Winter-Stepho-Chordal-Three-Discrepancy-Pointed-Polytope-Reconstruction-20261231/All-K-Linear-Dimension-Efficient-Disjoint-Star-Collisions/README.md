# Dimension-efficient examples for every k≥3

For every k≥3, two nonisometric convex (k+2)-polytopes on 3k vertices have the same labeled graph, edge lengths and interior radii, while exactly k disjoint two-edge discrepancy stars differ (Gram rank 2k). This saves dimension over the previous all-k family d=2k−1 while retaining the number of vertices and discrepancy rank/support.

- k=3 is Stepho's prior d5 n9 example; k=4 is the exact d6 n12 companion.
- k=5 is a new exact pentagonal-tail d7 n15 certificate with all10 spokes missing and no extra nonedges.
- Every k≥6 follows by gluing triangular-slice blocks of sizes three and four; the common graph is complete k-partite with triples, adding one measured-equal nonedge to every star.

Proof: shared zero-first-factor triangle, independently exposed first-factor labels and strict separation for intra-block edge preservation; generic common tail metric and independent block scales rule out even unpointed isometry. No minimum dimension or d4 claim.

Reproduce: pdfLaTeX paper.tex twice; node checker-four-triangle.js; node checker-five-pentagon.js. See VERIFICATION.md.


[Proof PDF](paper.pdf) · [Verification](VERIFICATION.md)
