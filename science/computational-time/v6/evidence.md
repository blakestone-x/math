# Numerical tests and discrepancies

**Two questions.** Does the homogeneous shift improve a distributional prediction? Does moving a thin layer change height in the direction and by the amount the asymptotic law suggests? All calculations use synthetic ordered graphs. The [log](verification.txt) contains every case and run size. These checks cannot establish an asymptotic result.

## 1. Nine homogeneous settings

The [rank sampler](sample.cpp) draws a geometric index for the best reachable predecessor. A vertex is unreachable if the index exceeds the reachable count. [Direct enumeration](path_check.py) on every graph through six vertices matches the rational rank recurrence in all 15 tests. Two series for the excursion maximum agree within $10^{-12}$ at 180 points.

For the full tree the tails $g_k(t)=\Pr(F_t\ge k)$ satisfy $g_0=1$ and
$$
              g_k(t)=1-\exp\left(-\int_0^t g_{k-1}(s)\,ds\right).
$$
This follows by thinning the first generation according to descendant success. We integrate on a uniform grid by the trapezoid rule. An initial 8,192 versus 16,384 comparison missed the $0.0002$ agreement criterion in the largest case. The 32,768 and 65,536 comparisons pass in every case. Agreement between grids is a convergence diagnostic.

Across 18,900 graphs the largest absolute difference between the empirical and predicted cumulative probabilities decreased in eight settings. In the 47,717-vertex case it fell from 0.6808 to 0.0836. The shifted prediction still differs by more than the per-case 95% Dvoretzky–Kiefer–Wolfowitz sampling radius 0.0351. For 5,965 vertices the gap rose from 0.0170 to 0.0205, both within that radius. These comparisons use cumulative probabilities. They do not estimate total variation or give simultaneous confidence guarantees. The final three settings were added after examining the first six, with the shift formula unchanged.

![Rooted path length distributions in nine finite ensembles](rooted-cdf.png)

## 2. Reordering a thin layer

In a [separate paired experiment](layer_check.py) use identical predecessor ranks within each block but move the more connected block from the beginning to the middle. The first nine settings use 7,125 pairs. Every mean path is shorter with the block in the middle. The continuous approximation to the mean loss in edges is
$$
    -\log\big(q+(1-q)e^{-\mathrm e w}\big),\qquad
    q=\Pr(\mathcal E(1/2)\le a\mid\sup\mathcal E\le b).
$$
The script computes $q$ by integrating the squared killed-kernel entrance profile at time one half. It plugs the finite values of $\log(1/p_d)/\sqrt{\mathrm e T}$ into the limit. Paired standard errors refer only to sampling variation of the observed difference.

| Clock $T$ | Width | Predicted | Observed | Paired SE |
|---:|---:|---:|---:|---:|
| 30 | 0.40 | 0.602 | 0.485 | 0.046 |
| 30 | 1.44 | 1.103 | 1.331 | 0.076 |
| 30 | 3.04 | 1.145 | 2.118 | 0.083 |
| 50 | 0.40 | 0.542 | 0.469 | 0.071 |
| 50 | 1.40 | 0.959 | 1.249 | 0.108 |
| 50 | 3.00 | 0.996 | 1.759 | 0.129 |
| 100 | 0.40 | 0.564 | 0.455 | 0.124 |
| 100 | 1.40 | 1.010 | 1.564 | 0.181 |
| 100 | 3.00 | 1.050 | 1.815 | 0.206 |

**The quantitative discrepancy is substantial.** At $T=30,w=3.04$ the difference exceeds eleven paired standard errors. The numbers rule out a precise plug-in approximation at these sizes. The [mean calculation](means.md) also suggests that asymptotic lattice rounding is far too small to explain such a gap. This is a reason to challenge the proof and measure rates of convergence.

## 3. A follow-up at fixed scaling parameters

The first nine settings change $a,b$ with $T$. After inspecting them we held the target exponents at $a=0.188,b=0.36$ with width 2, rounded the two vertex counts and adjusted probabilities to preserve $T$ and the width. We used the finite log rates in the formula. The additional 4,300 pairs gave the following results.

| Clock $T$ | Vertices | Predicted | Observed | Paired SE |
|---:|---:|---:|---:|---:|
| 32 | 875 | 0.564 | 0.799 | 0.047 |
| 72 | 10,803 | 0.598 | 1.068 | 0.078 |
| 128 | 103,992 | 0.602 | 1.151 | 0.123 |
| 200 | 875,341 | 0.605 | 1.273 | 0.169 |

The absolute discrepancy increases across these point estimates. There is no evidence here of quantitative convergence to the proposed shift. The largest background log rate $\log(1/p_b)$ is still only about 8.4. The proof loses polynomial factors in generation against asymptotically small exponentials, so the size of the graph alone is a poor guide to the size of its error. The observed direction is consistent with the predicted ordering. Neither a finite-size explanation nor a defect in the asymptotic argument can be ruled out by these runs. No numerical test of the diffuse optimizer is claimed.

The homogeneous barrier result and the two original conjecture statements have no dependence on the inhomogeneous model, the placement optimization or the mean comparison. The added claims should be reviewed separately.
