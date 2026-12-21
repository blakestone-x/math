# Identical observations, different speed laws

**20 December 2026 · Release 8**  
[Publication assessment](../CHECKPOINT-2026-12-20-families.md) · [Earlier proofs](../v7/README.md) · [Verification log](verification.txt)

**The primary manuscript is [Hidden-families.pdf](Hidden-families.pdf), 15 pages.** Pick any maximum population size you can observe. Two populations can produce exactly the same retained particles and family trees for as many generations as you like, at all capacities up to that ceiling. Even their mean offspring measures can agree. We propose that beyond the observed range their slowdowns can have different powers of the logarithm of capacity.

The [finite construction](indistinguishable.md) is elementary. The [third-order proof](width.md) and [leading-speed proof](leading.md) are research drafts. The latter are what turn a coupling into a statement about asymptotically incompatible speeds. No independent referee or formal proof checker has certified these arguments.

## The example in one minute

Each parent jumps one step with probability one quarter and otherwise stays where it is. Its children all take that same jump. The number of children has mean two. If the observer can keep at most $M$ particles, then every family of size at least $M$ can be replaced by exactly $M$ copies without changing any surviving position. One can put a very different distribution above that ceiling while preserving both its probability mass and its contribution to the mean. The observer cannot count discarded children.

The speed deficit is the infinite-population speed minus the long-run speed at capacity $N$. Let $L=\log N$. For the example write $F(t)=\mathbb E[J\mathbf1_{\{\log J>t\}}]/2$ for the tail seen by a typical child, where $J$ is the number of siblings including itself. The constants $\theta,\sigma^2,K$ are defined in [the main proof](width.md). They stay fixed across all five constructions.

| Hidden tail | Proposed consequence |
|---|---|
| Bounded family size | Effective width $L+3\log L+O(1)$ |
| Cubic with amplitude $3\sigma^2/2$ | The logarithmic correction disappears |
| Cubic with amplitude $3\sigma^2$ | The coefficient changes from $+3$ to $-3$ |
| Quadratic with amplitude $\sigma^2$ | The leading slowdown is multiplied by $2.0457485\ldots$ |
| $F(t)\sim1/t$ | Slowdown of order $1/L$ instead of $1/L^2$ |

![Two regimes for rare large families](phase.png)

For general bounded displacements use the tilted family law in the manuscript. Under its non-extinction, finite mean and critical-tilt conditions the two proposed sharp tests are

- The leading deficit $K/(\theta L^2)$ holds asymptotically exactly when $t^2F(t)\to0$.
- The width $\sqrt{K/(\theta(v-v_N))}=L+3\log L+O(1)$ holds exactly when $\mathbb E[J(\log J)^3]<\infty$.

The final section of [the width argument](width.md) separates the bounded remainder from the weaker requirement of a correct logarithmic coefficient. These statements concern the effect of relaxing reproduction assumptions. They preserve the binary prediction under the hypotheses stated in release 7.

## Additional manuscripts

**[Fluctuation-laws.pdf](Fluctuation-laws.pdf), 20 pages.** The [all-rank estimate](fluctuations.md) and [Gaussian limit](gaussian-limit.md) concern bounded branching walks. The [graph study](interface.md) predicts two distinct thresholds. For sparse independent forward edges let $L=\log(1/p)$. A Gaussian limit for the final height requires many blocks of order $L^3/p$ in the stated regime. Convergence of the full centered path to Brownian motion away from time zero requires a further $(\log L)^2$ factor. These are separate, higher-risk results and rely on earlier bounds. The variance multiplier is unresolved.

**[Selection-and-noise.pdf](Selection-and-noise.pdf), 25 pages.** [Internal audit of release 7](referee.md) · [Brownian selection by rank](continuous.md) · [Dependent siblings with unbounded jumps](families.md) · [Lévy motions](levy.md) · [Adding a survivor](residual.md) · [Quantum path refinement](noise.md). The last note proposes an improved qubit upper constant below 13.113253 and a ratio bound of two between the upper and lower weak-noise limits. Its quantum interpretation uses the prior finite game. [Stone VI, XI and XII](../v7/CONJECTURES.md) remain open.

## Reproduction

Run these commands here with Python assertions enabled.

~~~sh
sha256sum -c SHA256SUMS
python3 verify.py > /tmp/computational-time-v8.txt
diff -u verification.txt /tmp/computational-time-v8.txt
~~~

The [runner](verify.py) uses [phase_check.py](phase_check.py), [residual_check.py](residual_check.py) and [noise_check.py](noise_check.py). The environment used Python 3.12.16, NumPy 2.3.5, SciPy 1.17.0 and mpmath 1.3.0. Use [plot.py](plot.py) with Matplotlib 3.10.8 in a working copy to regenerate the figure. The curve is a numerical calculation of the predicted coefficient, without rare-family simulation. Floating results may differ across platforms. Page sources are editable Markdown with TeX equations.
