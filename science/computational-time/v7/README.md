# How much speed does a finite population lose?

**Computational time · release 7 · 20 December 2026**  
[Review checkpoint](../CHECKPOINT-2026-12-20-speed.md) · [Conjecture register](CONJECTURES.md) · [Test log](verification.txt) · [Previous release](../v6/README.md)

The strongest submission candidate is a proof of the **velocity term** in a prediction of Brunet, Derrida, Mueller and Munier. We also propose the next logarithmic correction for a sparse ordered graph and a finite deadline at which two competing corrections cancel. The predictions have prior authors. The proof attempts are new to this project. External review and a priority check are outstanding.

| Read | Main question | Recommended review order |
|---|---|---|
| [Branching-speed.pdf](Branching-speed.pdf) · 22 pages | How quickly does a branching population move when only the best $N$ survive? | Sections 1–4 first. Section 5 gives a separate exact example. Sections 6–7 are higher-risk extensions. |
| [Ordered-graphs.pdf](Ordered-graphs.pdf) · 42 pages | What is the longest path before a deadline? | Sections 1–5 suffice for the proposed speed coefficient and Stone IX. Section 12 gives a shorter proof for a restricted regime. |
| [Further-tests.pdf](Further-tests.pdf) · 26 pages | Which tasks are compulsory, where should strong vertices go, and how much depth can noise hide? | Start with the adverse placement results in Section 1. Section 6 is a separate quantum result. |

## 1. A velocity prediction from 2006

Every generation each particle has a family of children displaced from its position. The population retains the $N$ furthest right among all the children. Write $L=\log N$ and let $v_N$ be the long-run speed. With $v,D$ defined by the [mean offspring measure](particles.md), we propose
$$
 v-v_N=\frac{D}{(L+3\log L+O(1))^2}.
$$
The leading answer $D/L^2$ is known in important cases. The coefficient 3 in the width is the [published prediction](https://www.stats.ox.ac.uk/~berestyc/Articles/EBP18_v2.pdf#page=78). See also [Mallein, equation (5.2)](https://www.math.univ-toulouse.fr/~bmallein/publications/hdrBMallein.pdf#page=103). We address the velocity at this precision. No law of the fluctuations or ancestry is claimed.

- **Core argument.** [Upper bound](binary-upper.md) · [killed-walk bounds](branch-kernel.md) · [lower bound](binary-lower.md). The numbers of children and jump sizes are bounded, every parent has at least one child and some have more than one. Parents are independent across families and generations. The critical tilt is finite, positive and nondegenerate. Siblings may be dependent.
- **Extensions.** Two independent children with [Gaussian displacements](gaussian.md), then [exponential moments around the critical interval](tails.md) under the binary hypotheses of [Bérard and Gouéré](https://arxiv.org/abs/0811.2782). These extensions need extra scrutiny at large overshoots.
- **An exact limitation.** [Giving two siblings the same jump](replicas.md) at capacity $2N$ replicates the entire position process for independent siblings at capacity $N$, with multiplicity two. Both models have the same mean family measure. Thus a universal next width constant determined by that measure alone is impossible.
- **A numerical limitation.** The shifted expression beat the leading one in 12 of 12 larger settings, yet overestimated all 12 measured speeds. These are two coupled laws at six sizes. The runs cannot prove the coefficient. At the largest capacity the smaller discrepancy still exceeded 14 between-run standard errors.

![Speeds in the Bernoulli example](speed.png)

## 2. A graph with a deadline

For independent forward edges of probability $p$, put $L=\log(1/p)$ and $T=np$. This time the population and the time horizon play separate roles. The proposed [joint bounds](graph.md) predict the longest path from vertex 1 to within bounded mean absolute error throughout $L^2\le T\le C L^3$. Choosing the start freely adds $L$ edges up to the same accuracy. The gain from the third-order speed correction cancels the terminal penalty at $T=L^3/(\pi^2\mathrm e)$.

- [Record upper bound](records.md) · [terminal correction](terminal-upper.md) · [strip kernel](kernel.md) · [competing families](forest.md). At fixed small $p$, then as $p$ decreases, these imply the coefficient $3\pi^2$ of $\log L/L^3$ in $C(p)/(\mathrm e p)$ proposed by [Mallein and Ramassamy](https://arxiv.org/pdf/1610.04043#page=6). [Two selection comparisons](selection.md) give related consequences.
- [Tree paths](lower.md) · [splits and repeated meetings](overlaps.md) · [free-start upper](free-upper.md) and [lower](free-lower.md) bounds. A [buffer argument](buffer.md) compares both heights to the actual speed at arbitrary larger horizons.
- [Shorter long-regime proof](long.md) · [earlier, weaker discrete upper bound](upper.md). The latter is available as a separate note. The proposal for [Stone IX](../v6/CONJECTURES.md) needs neither of these nor the earlier critical law.

## 3. Separate studies and warning signs

**Placement.** [Exact ordering and more simulations](finite-placement.md) show that one strong vertex is best first, while multiple strong vertices can lack a common best order across all thresholds. The earlier limiting formula predicted about 1.145 edges of loss against a measured 2.023 with standard error 0.022 in one finite graph. At 875,341 vertices it predicted 0.605 against 1.087 with standard error 0.055. This rules out using the leading formula as a precise finite estimate there. It leaves the asymptotic question open.

**Compulsory vertices.** [A two-point law](pivots.md) predicts that almost all or almost none of the vertices of a target path are shared by every successful path in a critical regime. This relies on earlier proposed critical-window estimates. Exact small deletion checks passed. At the largest simulated size 17 of 63 successes still had an intermediate fraction.

**Brownian placement.** The continuum objective stands apart from its proposed graph application. We give a [candidate proof of connected support at small budgets](support.md), the [small-budget profile](profile.md) and a [different large-budget limit](large.md). The full connectedness question remains open.

**Quantum depth.** For arbitrarily long paths of qubit laboratories with depolarizing noise $p$, the proposed [weak-noise lower bound](quantum.md) improves from 1.84839 to 2.0054616 for the lower limit of $p$ times the required batch count. It depends on the earlier finite game and amplification results. The exact limit remains open.

## 4. Reproduce the diagnostics

From this directory, with assertions enabled, run

~~~sh
sha256sum -c SHA256SUMS
python3 verify.py > /tmp/computational-time-v7.txt
diff -u verification.txt /tmp/computational-time-v7.txt
~~~

The recorded environment used Python 3.12.16, NumPy 2.3.5, SciPy 1.17.0, mpmath 1.3.0 and g++ 14.2.0 in C++17 mode. The two C++ simulations build in temporary directories. Random generators and printed floating values can vary across toolchains. Run [plot.py](plot.py) with Matplotlib 3.10.8 on a working copy to redraw the figure.

[Particle](particle_check.py), [strip](kernel_check.py), [placement](finite_check.py) with [C++ source](layers.cpp), [pivotal](pivot_check.py), [Brownian](support_check.py) and [quantum](quantum_check.py) diagnostics are run by [verify.py](verify.py). The [recorded outputs](verification.txt) mix exact rational checks, finite enumeration, floating calculations and simulation. None is formal verification of a limiting proof. Every manuscript chapter has editable Markdown and TeX math in this folder.

These models already specify which operations or edges are available. A law of depth under those assumptions leaves open why physical clocks measure proper time.
