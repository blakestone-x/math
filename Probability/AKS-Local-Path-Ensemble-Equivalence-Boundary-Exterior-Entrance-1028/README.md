# Local path-ensemble equivalence for limited Brownian occupation

This manuscript establishes total variation comparison of any fixed observed path window, under the rare conditioning that time spent outside [-1,1] is at most a fixed budget, to an explicit horizon-dependent soft-wall diffusion. The comparison is uniform for bounded initial positions and positive budgets in compact intervals. It extends the known interior-start weak taboo limit to the boundary entrance and gives the joint Gaussian entrance-time fluctuation and independent shifted taboo path from fixed exterior starts.

The fixed boundary/exterior occupation probability asymptotics were already proved in our [0850 companion](https://github.com/blakestone-x/math/tree/6b9093b6f48b538edf2617130152fa8ebe258a7a/Probability/Aurzada-Kolb-Schickentanz-Boundary-Exterior-Occupation-Asymptotics-0850). The present proof strengthens them to uniform estimates as a tool, not a new claim of that fixed-parameter result. See PRIOR-ART.md and the two exact mathematical audit receipts. These are internal mathematical audits, not external peer review or Lean verification. No growing observation-window or boundary-to-limiting-taboo total variation claim.

Compile twice with pdflatex paper.tex; verify shipped files with sha256sum -c SHA256SUMS.
