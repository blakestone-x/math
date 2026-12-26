# 26 December 2026 · research log

## Before running the street simulator

The other candidates were fluctuations of greedy independent sets on trees and peak counts of random acyclic orientations induced by a permutation. Preliminary bibliographic probes led us to focus on parking, with a testable difference between a narrowest-target heuristic and random waiting times. The earlier repository projects on Pinsky’s lattice mean gap integral and Fan–Mani variable lengths study different observables.

With c = exp(−2γ), predict a spatial Poisson limit for successful times T in the coordinate cL/T. Also predict independent rate-one exponential limits for cL times the largest saturated gap’s deficit from 1 and for 2cL log L times the smallest gap, the latter with a uniform logarithmic birth time. At the lattice crossover use b/(exp(hT)−1), b = L exp(−2H_{k−1})/h, h = 1/k. Mean kinetics alone do not imply these joint laws.

In a completed street the width assigned to a car is the sum of its two adjacent spaces plus h. The three competing predictions are that the narrowest car wins with probability approaching one, that geometry is asymptotically uninformative, or that each small width runs a separate exponential clock. The third predicts 0.555228458706... in the continuum, a nontrivial rank distribution, and eventual loss of individual predictability for fixed k. Quantitative predictions were written to checks/predict.py before simulation. For a further test, when the effective late time is cL, the continuum probability that two independent proxy histories of the same layout BOTH finish by this time should tend to exp(−3/2), versus exp(−2) if geometry carried no information.

We also predict a strictly earlier breakdown of the independent-clock reconstruction, around sqrt(L) log L. Rare middle cars with two younger neighbors make the critical correction. This is a prediction about total variation of a conditional distribution. Raw draws of finishing times cannot directly test that distance.

## After the first runs

At length 8192, 6588 of 12000 narrowest-car guesses succeeded. The largest-gap and late-count checks agreed well. The small-gap CDF at 1 was 0.70658, well above its proposed limit 0.63212. The discrepancy persists across the first three sizes. It led to a correction. Count the number of cars *creating* small gaps. A car creating two counts once. The exponential approximation using the stationary mean number of gaps predicts 0.72248 there. Counting the creators gives 0.70029. Both correction and comparison with these first data are **post hoc**.

Before a second run, predict that for L=4096 setting y by L times the stationary rate of creating a gap at most y equal to 1 will yield a minimum-gap CDF close to 0.63212. The number of creating cars should be nearly Poisson(1), and the number of small gaps should have a visibly higher mean. At this size the uncorrected leading threshold should give a CDF near 0.70. The next independent seed also tests a flat distribution of the transformed time z and counts creation events directly. A finite run does not certify a bound on the approximation error.

## Fixed grid prediction

The small value of the proxy second moment in the first k=4 run, despite ordinary Gumbel behavior, motivated a fixed-grid analysis. For dimers, before adding any k=2 simulation, the transfer integral predicts m_h/(c_h h)=(3 exp(2)−13)/6. At the cutoff Z=1 the surrogate completion probability should concentrate at exp(−(3 exp(2)−13)/6), far below the actual exp(−1). A calculation from finite components suggests the independent model can be corrected by a distinct thinning factor per location. The fixed-grid proof is an additional argument outside the first two proof audits.

## Results of the held-out runs

The 30,000-street experiment gave 0.63170 below the corrected cutoff and 0.70257 below the leading one. The mean number of creating cars was 0.99663, compared with 1.06230 individual small gaps. Counts in successive quarter intervals of the late coordinate were 7431, 7375, 7542 and 7510. The new dimer run at length 4096 gave 0.36967 for actual completion versus 0.36788 predicted. The empirical mean square of the proxy completion probability was 0.04717 versus 0.04709 predicted. The independent clock approximation can fail even where the unconditioned last-time limit is correct.

## Obstacles and corrections

- Replacing each wait by its mean gets the geometry of the last few holes partly right, then forces the wrong winner. The clock mark persists after scaling. The decisive rank distribution is a geometric mixture.
- Independence of final gaps would bypass the hard part of the maximum-gap problem. The proof instead counts pairs of prior proposals with a displacement near two. Two witnesses can share an endpoint, which leaves just one free spatial origin.
- For the censored history a union bound on every apparently old center would count a full square of logarithmic scales. In the lower triangle the small changes vanish in aggregate by conditional relative entropy. Only the upper triangle survives. The exact five-car check evaluates the boundary 162/187 as well as the two sides. A related fixed-layout theorem selects weighted independent sets of late peaks.
- The strict failure of a smallest-width guess can occur with only three cars. Initial enumeration on 104 finite small lattice models found a tie-breaking issue but no strict counterexample to every minimizer. Perturbing the widths on a finer mesh and in the continuum produced one. The paper gives the exact conditional probabilities.
- For fixed mesh, shared lengths can vanish exactly. Cutting there factors the conditional density. The proof of the coarse-grid correction uses those pieces and the atom at the smallest possible width. It needs a different argument from the refining-grid proof.
- The statement with a power error concerns the marginal minimum-gap void probability. A positive near-unit gap and a tiny child can share the very same parent. This contribution vanishes more slowly in the joint convergence proof.

## Status and next question

The [manuscript](paper.pdf), [lattice extension](lattice-supplement.md), [comparison with earlier research](literature.md) and [verification guide](README.md) specify the claims, internal checks and limitations. The standing research plan, recent main commits and nearby Pinsky and Fan–Mani projects were checked. These results do not update counts in earlier releases.

The most informative next experiment is to round the positions *after* continuous parking, randomizing the grid offset, and vary the rounding width through the inverse-length scale. Does the conditional experiment have a nontrivial limiting success curve there? Rounding changes the observation channel while retaining the continuum process. Moving the proposal grid, as in this paper, changes the process itself. This distinction matters when testing how stable the inference is.
