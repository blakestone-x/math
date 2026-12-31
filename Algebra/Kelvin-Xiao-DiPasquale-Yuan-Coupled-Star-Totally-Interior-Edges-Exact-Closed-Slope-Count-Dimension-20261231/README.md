# Closed slope-count dimension of coupled-star planar splines
We give an explicit all-degree formula for bivariate smooth spline dimension on a triangulated disk when all totally interior edges form a star with k≥2 edges and specified local direction margins. At the center the distinct total-edge directions are disjoint from boundary-neighbor directions; at each leaf its total-edge direction is distinct from all boundary-neighbor directions and the latter count is at least two. The formula applies if the center has at least k+1 boundary-neighbor slopes, or at least k with at least two leaves having at least three. It remains valid in coupled, nongeneric legal configurations.

This is a substantial restricted answer to DiPasquale–Yuan's two-meeting-edge Problem 1 and no-interior-triangle Problem 2, beyond Xiao's exact matrix criterion and including arbitrary star size under the stated conditions. It is not a full solution to either open question, nor a claim of sharp sufficient margins, arbitrary forest geometry independence, or a universal 2r+1 regularity threshold.

Files: paper.tex, README.md, VERIFICATION.md, check_exact.js, exact-output.txt. Run the checker using Node.js with no dependencies. It builds the coefficient matrix of the ideal differential directly and computes ranks over Q by primitive integer elimination.

