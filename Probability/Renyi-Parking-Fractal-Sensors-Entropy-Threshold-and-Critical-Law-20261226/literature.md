# Cantor errors, posterior extremes and the random walk at the boundary

Literature comparison, 26 December 2026

The statistical experiment starts after parking is complete. In the [companion paper](../Renyi-Parking-Imperfect-Observation-Bayes-Recovery-and-Pixel-Alignment-20261226/README.md), the small openings that distinguish the last few arrivals have scaled widths $r$ of intensity $dr$. At each point there is an independent split $V$ uniform on $[0,1]$ and an independent clock of rate $r$. The mark can be written as $D+(rV,r(1-V))/\lambda$, with $D=(E_0-E_-,E_+-E_0)$ from three independent position errors. The present question is what remains inferable as $\lambda$ grows when each error has the same fixed, self-similar law.

## 1. What is already known about the entropy and the small scales?

For $E=\sum_{j\ge1}B^{-j}\xi_j$ with fair bits, the digit of $D$ is zero with probability $1/4$ and takes six other values with probability $1/8$ each. Its entropy is $H=(11/4)\log 2$. Combining the two identical zero outcomes before computing entropy matters. The two coordinates share their middle error.

**The dimension calculation is classical.** For $B>3$ the seven similarity pieces are separated. For a typical digit sequence the log mass of its depth-$n$ cylinder divided by $n$ tends to $-H$. Diameter and separation are comparable to $B^{-n}$. Thus the local dimension of the measure at a typical point is $H/\log B$, whereas the support has dimension $\log 7/\log B$. This is a direct instance of the theory of self-similar measures. See [Feng and Hu, *Dimension theory of iterated function systems*, Theorem 2.8 and the finite-to-one observation after Theorem 2.2](https://arxiv.org/abs/1002.2036). The value $2^{11/4}$ is where this local dimension crosses one. The inference statement requires a separate argument.

**The value one has a potential-theoretic explanation.** In the positive quadrant the unscaled measure of the two free lengths has density $1/(x+y)$. The posterior normalizer is its convolution with the error law $\nu$. For a full radial kernel, integration over radii gives

$$
 \int\frac{\nu(du)}{\|y-u\|_1}
    =\int_0^\infty \nu(B_1(y,t))\,\frac{dt}{t^2}.
$$

At points of exact local dimension above one the integral is finite near zero, and below one it diverges. This elementary criterion leaves open the borderline, the restriction to a southwest quadrant and the moving center of the ball. It also concerns a typical point. A decoder competes over all the points and can exploit exceptional local geometries. For a fixed direction an entire symbolic prefix may admit no smaller competing vector. Replacing the directional kernel by a radial one can therefore lose information about rare events.

**Viewing measures at successive magnifications has established theory.** [Pyörälä, Theorem 1.1](https://arxiv.org/abs/2103.14018) proves uniform scaling and generation of an ergodic fractal distribution under weak separation. [Fraser, Theorem 2.2](https://arxiv.org/abs/1502.05609) studies the structure of micromeasures for separated similarity systems and Gibbs measures. See also [Käenmäki, Sahlsten and Shmerkin](https://arxiv.org/abs/1401.0231) on tangent distributions and the dynamics of magnification. These results give context for recentering at the sampled error and retaining the past digits. Averaging over magnification times does not determine a posterior along an individual sequence $\lambda=aB^n$. [Winter, §3](https://arxiv.org/abs/1403.5201) treats related lattice versus nonlattice phenomena for geometric contents. Arithmetic scaling permits a periodic profile. Establishing a nonconstant optimal success profile needs evidence beyond that observation.

## 2. The closest statistical precedent for log-periodic recovery

[Wu and Verdú, *MMSE Dimension*](https://doi.org/10.1109/TIT.2011.2158905), is especially relevant. Their [*Optimal Phase Transitions in Compressed Sensing*, §2.2 and Remark 21, Fig. 8](https://arxiv.org/abs/1111.6822) gives a direct account of their earlier Theorem 16 for ternary Cantor input. They describe oscillation of $\mathrm{snr}\,\mathrm{mmse}$ with period two in $\log_3\mathrm{snr}$. This is a direct precedent for periodic behavior in the logarithm of the amplitude of additive Cantor noise. Indeed, for independent standard Gaussian $Z$ and Cantor $X$, let $Y=\lambda X+Z$. Then

$$
 \mathbb E\big[(Z-\mathbb E[Z\mid Y])^2\big]
  =\lambda^2\mathbb E\big[(X-\mathbb E[X\mid Y])^2\big].
$$

Thus their curve can be read as scalar recovery of $Z$ with an increasingly large singular disturbance, at $\mathrm{snr}=\lambda^2$. The period in $\log_3\lambda$ is one. The same authors' phase-transition work also establishes the importance of information dimension in analog compression. The parking problem involves a joint error law on the plane, one-sided corrections, a Poisson set of contenders and a hidden ordering that remains random even under perfect measurements. The earlier [parking study's singular example](../Renyi-Parking-Imperfect-Observation-Bayes-Recovery-and-Pixel-Alignment-20261226/atomic-extensions.md) uses increasingly separated digit scales. That construction permits different subsequential limits. A geometric sequence of scales has a much more rigid structure.

## 3. Walk survival, exponential functionals and local time

Write $p_v$ for the digit masses. At the successive ancestor scales the mass ratios times inverse lengths produce successive factors $1/(Bp_v)$ when reading the digits backward from resolution $n$. The logarithms are independent, with mean $H-\log B$ and variance $3(\log2)^2/16$ in the fair case. This product at a sampled point yields an ordinary random walk. The original self-similar measure is deterministic. A theory of random multipliers across an independently weighted branching tree would require extra assumptions. Here the dependence on the sampled path, and the possibility of a correction in the required direction, must both be retained.

* [Wei Xu, *Asymptotics for Exponential Functionals of Random Walks*, Theorem 2.7](https://arxiv.org/abs/2201.02975) treats expectations of functions of sums of exponential walk weights, obtaining a persistence probability times a constant under the stated hypotheses. [Afanasyev, Geiger, Kersting and Vatutin, Theorem 1.1](https://arxiv.org/abs/math/0503657) show that survival of a critical branching process in a random environment is asymptotically a constant times survival of an associated walk. These provide close analogies for an averaged posterior functional controlled by paths staying close to a fixed barrier. In parking the coefficients include directional tests and the last-car decision also takes a maximum.
* [Wachtel, *Transition phenomena for ladder epochs of random walks with small negative drift*, Theorem 1 and p. 5](https://arxiv.org/abs/0905.1186) studies the transition when drift times the time horizon is comparable to the fluctuation scale. The Brownian correction for adverse standardized drift $u>0$ is
  $u\int_u^\infty v^{-2}e^{-v^2/2}\,dv=[\varphi(u)-u\Phi(-u)]/\varphi(0)$.
  This is precisely the ratio of the parking profile at $\kappa=-u$ to its value at zero. Here $\varphi,\Phi$ denote the standard Gaussian density and distribution function. The Brownian factor itself therefore has a precedent. A growing barrier, discrete ties and the conversion from walk survival to optimal ranking still require care.
* [Busani and Seppäläinen, Theorem 2.2](https://arxiv.org/abs/2010.08767) give uniform bounds on the running maximum in the small-drift regime. [Shneer and Wachtel](https://arxiv.org/abs/0902.2185) recall Kingman's finite-variance heavy-traffic limit for the all-time maximum of a walk with drift $-\delta$. Multiplying the maximum by $\delta$ gives the exponential limit with distribution $1-\exp(-2x/\sigma^2)$ for $x\ge0$. This is the natural candidate for a list limit when $\delta\log K$ stays of order one. Weak convergence alone does not settle a shrinking window of order $\delta\log(1/\delta)$. [Schulte-Geers and Stadje](https://arxiv.org/abs/1601.00609) instead study time spent on one side of zero at small drift. For this application, counts of visits near the running extremum control the sum of exponential weights. A local time limit for the full signal is unnecessary.
* [Mendonça, June 2026 preprint](https://arxiv.org/abs/2606.23553) studies small-drift record rates, including skewness effects for stable laws. Its record statistic concerns the walk itself. The observed ranking here comes from integrating out a hidden walk separately at each possible winner.

## 4. Lists, ranks and the exponential rate

[Sason and Verdú, Theorem 8](https://arxiv.org/abs/1701.01974) treat Bayesian list decoding and conditional entropy for finite hypothesis sets. [Li, Theorem 3.3](https://arxiv.org/abs/1809.10921) gives a large-deviation principle for the conditional rank of a discrete random sequence under regularity assumptions on its limiting cumulant generating function. These works clarify why allowing a list naturally leads to entropies and fluctuation scales. In this experiment the ranked item is the point with the last clock, and the point process of competitors is part of the observation.

There is an exact algebraic comparison on the low-base side. Write $H_\alpha(p)$ for Rényi entropy in nats. The quantity

$$
 \chi(t)=-\log\mathbb E[(Bp_v)^t]
        =t[H_{1+t}(p)-\log B]
$$

is computed under the sampled digit law. For independent words of that law the exponent of the probability of falling among the first $\exp(n(R+\log B))$ most likely words, when $0<R+\log B<H$, is

$$
 \sup_{t\ge0}\frac{\chi(t)-tR}{1+t}.
$$

For example, specialize Li's theorem to independent symbols and no side information and substitute the negative moment parameter $-t/(1+t)$. This gives a benchmark for any claimed list exponent. In the one-sided correction problem, the two coordinatewise minimal digits together have mass $1/4$. A prefix containing only these digits can suppress all ancestor corrections in that prefix. This supplies a second mechanism with cost $\log4$ per digit, and the uncapped word calculation misses it. In particular the statistical issue is whether the direction of correction changes the entropy formula on part of the parameter range.

## Search coverage and limits

Searches used arXiv metadata and full preprints, OpenAlex records and citing works, Crossref titles and zbMATH entries. Terms included Cantor and singular noise, information dimension, noisy order statistics and concomitants, self-similar scenery, lattice scaling, potential kernels, local dimension and local time, multiplicative cascades, random environment, exponential functionals, small-drift ladder epochs, heavy traffic, conditional ranks, list decoding and sequential adsorption. The search included citation checks for Wu and Verdú, Xu, Wachtel and Pyörälä. Several database requests failed or were rate limited. The original MMSE Dimension journal text was unavailable in this search. Its Cantor discussion was checked against the authors' detailed account in their subsequent paper. Equation and theorem numbers refer to the linked preprints.

I found strong precedents for the individual dimension, log-periodicity, walk-survival and ranking ingredients. I did not locate a prior derivation of the posterior competition from the seven error differences, the directional correction constraint, or the resulting coupled last-identity and history thresholds for a self-similar sensor. This search does not certify priority.

## 5. Later checks on the confidence and row transitions

The claim about a jump at $B=1/P$, for $P=p^3+(1-p)^3$, concerns a posterior threshold held strictly positive as the word length grows. In the borderline potential calculation a string of zero digits has multiplier $BP=1$. The change at this line is related to a critical pointwise singularity of a potential. The statistical claim combines the large values of that potential with an ordered prefix of the true word. The insertion event, the list exponent and the average affinity have different optimizers. [The analysis](confidence.md) gives the distinctions and the $1/n$ window.

The sharp first-row criterion is related to the classical idea of confusable inputs in [C. Shannon, *The zero error capacity of a noisy channel*](https://doi.org/10.1109/TIT.1956.1056798). The comparison concerns the logical obstruction to decoding. Here the full error row is drawn before the reports are seen and every bit is requested. There is no codebook choice or maximization of a communication rate. The strict lower regime uses the free lengths of a saturated street to turn a chain of differences of two Cantor errors into overlapping laws of reported positions. The passage to linearly many mistakes uses independent disjoint sets of proposals and a common-density construction.

Additional OpenAlex and zbMATH screening used combinations of directional Riesz potentials, self-similar measures, level sets, exponential integrability, posterior confidence, Bayesian guessing, fractal noise, large deviations for guesswork, zero-error additive channels, parking reconstruction, hard rods and adsorption history. Three relevant title records on guesswork were [Pfister and Sullivan](https://zbmath.org/5454849), [Christiansen and Duffy](https://zbmath.org/6727866) and [Li](https://zbmath.org/7101660). These searches returned many unrelated results, and queries including one parking reconstruction search encountered server errors or rate limits. The added screen did not identify a match to the two claims. It is not an exhaustive search for equivalents.
