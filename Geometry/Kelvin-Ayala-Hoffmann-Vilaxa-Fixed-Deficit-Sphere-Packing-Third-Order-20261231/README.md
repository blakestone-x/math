# Sharp fixed-deficit asymptotics for finite sphere-packing second moment

**Status:** Complete analytic asymptotic theorem and optimizer structure, independently checked by two nonauthor mathematical reviews. Not externally peer reviewed or Lean-formalized. Research priority provisional.

[Manuscript PDF](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Verification](VERIFICATION.md)

For fixed integer r≥1, let N centers of unit spheres lie in dimension d=N−r−1, all mutual distances at least two. With the source normalization M=(1/2) sum of squared distances from their centroid, we prove

**M_min = N−1 + 2r/N + 4r²/N² + 4r(r²+2r−1)/N³ + O_r(N⁻⁴).**

Every minimizing configuration, after relabeling, has r disjoint dominant noncontact pairs, each squared-distance excess 4+8/N+O_r(N⁻²). Between each two pairs the total excess is 16/N+O_r(N⁻²). For r≥2 one may select a representative per pair so almost all cross-pair excess lies on representative-to-representative edges; the remaining cross-pair excess totals O_r(N⁻²). Excess involving any of the other N−2r vertices totals O_r(N⁻³).

An explicit finite configuration has r dominant pair excesses a=4+8/(N−r−1) and excess b=(a²−16)/4 between each two representatives, zero otherwise. The proof verifies its exact Gram rank and matches its moment through the displayed orders for **every** unrestricted minimizer as N grows with r fixed.

This is not a finite unrestricted optimizer classification for r≥2 or a fixed-dimensional sphere-packing density result.

**Prior:** Ayala Hoffmann–Henry Vilaxa, [arXiv:2612.45060v1](https://arxiv.org/abs/2612.45060v1), already gives finite algebraic candidate reduction and a computer-assisted exact five-sphere triangular bipyramid theorem. The earlier [d+2 exact theorem](../Ayala-Hoffmann-Vilaxa-Sphere-Packing-DPlusTwo-Second-Moment-Bipyramid-20261229/README.md), including a compiled Lean lower bound and attainment, fully establishes r=1; that case is prior, not claimed here as novel. Classical Gram characterization and the prior minimal-energy sphere-cluster objective are credited. New scope is fixed r≥2, unrestricted sharp asymptotic and optimizer organization.