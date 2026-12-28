# Source comparison and proof review

**28 December 2026.** This is the authoring AI's review of the [paper](Tori-and-interlacements.pdf). The mathematical proofs are proposals for independent checking. The priority comparison is provisional.

## What was known

- [Li, Shi and Xu, arXiv:2411.16398v3](https://arxiv.org/pdf/2411.16398v3), Theorems 0.1 and 0.2 and §0.1, prove the sharp constant one for early torus coverage at fixed $\gamma>(d+2)/(2d)$ below one, and give the logarithmic order on the whole interval. The paper explains the coupling obstruction below the sharp range and uses loop insertions. We also repair holes by insertions. Our comparison is directly on the walk with a clock determined by the exterior. [Belius](https://doi.org/10.1007/s00440-012-0467-7) obtained the central Gumbel limit. [Dubroff and Kahn](https://arxiv.org/abs/2109.01237v2) give fixed-linear exponential smallness on all finite simple graphs, which we use for positivity in Theorem 6.
- [Li and Shi, arXiv:2611.14448v1](https://arxiv.org/pdf/2611.14448v1), Proposition 0.6 and Remark 6.3, give the subcritical fixed-fraction capacity law and two bounds at $2g_0\log N$ separated by a factor of four. They ask for the sharp interlacement rates in §0.4(3). Their equations (6.10)–(6.13) contain the window, functional and conjectured transition coefficient in our Theorem 2. We propose the proofs, an extension to moving offsets $o(\log N)$, and an occupation statement. Their separate Gaussian hard-wall theorems concern a different random field. The Gaussian tail prefactor shifts the centering.
- [Lawler and Limic](https://www.math.uchicago.edu/~lawler/srwbook.pdf), Theorems 4.3.1, 6.3.8 and 6.3.9, give the Green kernel asymptotic, harmonic first-difference estimates and Harnack comparison. We use a fixed dimension $d\ge3$. The continuum operator here is the inverse of $-\Delta/(2d)$. The continuum energy in (5) is $\frac12\int|\nabla F|^2$. This accounts for the different appearances of $g_0/(8d)$ and $g_0/(16d)$.
- Sznitman developed the interlacement process. Li and Sznitman used tilted interlacements for disconnection. The path construction in §5 recovers the needed identities on finite sets. The additional design choice is to move the tilt off the unrevealed bridges. Li and Shi's Lemma 1.1 justifies smooth plateau competitors for capacity on a Lipschitz domain.

## Where a proof could fail

| Check | How the manuscript addresses it |
|---|---|
| Conditioning on exit and duration together can force a nearly deterministic bridge. | Lemma 3 conditions on an exit vertex alone. The harmonic ratio telescopes and cancels on the diagonal. The same proof bounds the chance of hitting a second target uniformly below one after the first. |
| The exterior data might concentrate expected visits at a few sites. | Lemma 4 uses a tangent valid on every record. A single site with small conditional mean already pays more than the sum of all the proposed tangents in its box. For all other records the two-site error is exponentially smaller. |
| An average conditional vacancy does not control a rare box with a large chance of failure. | Inequality (12) compares a high moment of the one-site conditional vacancy with an adjacent-pair vacancy on the same record. This permits discarding whole bad boxes. Independence and Jensen give (15) on records of high probability. |
| An exterior stopping rule might bias the unknown interiors. | The clock in §3.1 stops on the sum of conditional passage means. Its overshoot is at most a power of $r$. For a given record the actual lengths remain independent. The error exponent $n/r^{63}$ dominates $ne^{-r}$ even for very slowly diverging $r$. |
| The torus walk may be bipartite. | The survival estimate averages a skip of two consecutive possible lengths. This cancels the frequency $-1$. Nonnegativity of the killed transition matrix controls the absolute spectral radius. |
| Inserting excursions into a path might give many copies of the same path. | For fixed inserted positions, deletion recovers the original stopped prefix. Original prefixes are incomparable since the actual stop is a walk stopping time. The count of possible position sets costs $o(ne^{-r})$ in logarithm. |
| Fixed times per site leave too little room for long connections. | Section 4 chooses a translated grid with few cut steps, encodes fragments by their endpoints in an expanded Euler circuit, and pays for connecting paths with a small reserved fraction of faster cubes. Sending that fraction to zero uses $C>1$. |
| A typical likelihood estimate need not hold on an event of exponentially small probability. | Section 8 solves a discrete Dirichlet problem in every unrevealed box. The entire likelihood then depends only on the exterior. The harmonic replacement lowers energy and changes the tilted diagonal by $o(1/\log N)$. This lets us impose the typical likelihood constraint *before* the conditional covering event. |
| Conditional occupation is different from the conditional mean given the record. | Section 9 controls the mean by varying the dual test in the cover bound. The bridge fluctuations have probability with negative logarithm growing faster than the covering cost, so the estimate survives conditioning. |

## Finite checks and their limits

Run `bash verify.sh`. [check.py](check.py) works over the rationals. It solves two small killed-cube problems and compares hitting via harmonic functions and via restricted Green matrices. It also applies harmonic replacement on finite killed chains, compares Schur complements after inversion, checks entropy and variance, and decodes repaired stopped paths. The finite killed chains test algebra independent of the infinite-lattice approximation. [linear_check.py](linear_check.py) cuts and joins walks, verifies coverage and length and then decodes the original steps. It includes all three by three torus Hamilton paths from a fixed start. The arguments about volume exponents require the analytic estimates and counting bounds in the paper.

## Useful next questions

The estimate in Theorem 5 has a coarse restriction on the partition size. The exit-time scale and the cost of taking a union over signs could both be improved. A sharper question is to characterize the smallest regions on which conditional coverage forces nearly uniform time allocation. At fixed $C$ the proof gives existence and qualitative properties of the volume rate without an explicit optimizer. In two dimensions the deep-site Green function diverges and the uniform pair gap closes. The estimates in this paper cannot simply be continued to $d=2$.


## Scoped independent review update

**Independent RI review update (28 December):** [two separate cold mathematical audits passed](Independent-RI-Status.md) the random-interlacement moving-window and conditional occupation-profile portions (Theorems 2 and 8), pinned to the original source commit. Prior search found no exact overlap; external priority and peer review remain provisional. The broader torus/linear-rate parts have a first internal mathematical review only.
