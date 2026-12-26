# Discrete errors, history recovery and statistical rate theory

Supplementary literature comparison, 26 December 2026

## A known information measure behind the whole-history objective

Let $X$ be the perfect layout, $Y$ the measurement and $Z$ the censored time vector. The observation is made independently of the times given $X$. A decoder using only $Y$ produces a joint law $P_{XY}Q_{Z\mid Y}$ for the three variables. In particular the two optimization problems in the paper can be written

$$
 -2\log\mathcal A_L(b)=
 \inf_Q D_{1/2}(P_{XYZ}\Vert P_{XY}Q_{Z\mid Y}),\qquad
 \mathcal D_L(b)=
 \inf_Q d_{\rm TV}(P_{XYZ},P_{XY}Q_{Z\mid Y}).
$$

Both identities follow by integrating over the common marginal $P_{XY}$. The first is exactly one version of **conditional Sibson mutual information**, using natural logarithms. [Tomamichel and Hayashi, §IV.C.2, Eqs. (72)–(75)](https://arxiv.org/abs/1511.04874) call this choice of alternative a recovery channel and derive the Rényi minimization in a finite-alphabet setting. [Esposito, Wu and Gastpar, Definition 3, Eq. (4)](https://arxiv.org/abs/2102.00720) explicitly distinguish the convention from several other definitions with similar names. [Bondaschi and Gastpar, Eq. (50)](https://arxiv.org/abs/2508.10282) also use it for batch prediction. The parked layout is random, the observed photograph plays the role of side information and the clock law is the prediction target. The conditional square-root rule is the Hellinger case of [Corcuera and Giummolè's predictive rule](https://doi.org/10.1111/1467-9469.00149), as in [Maruyama and Ohnishi, Eq. (1.9)](https://arxiv.org/abs/1605.05899). The symbols for the divergence parameter differ between these literatures.

This puts the discrete transition in a standard statistical language. The quantity $2C_* I_*/z^2$ is a limiting conditional information at order one half. The TV version asks for the closest approximation among the same recovery channels, fixing the full $(X,Y)$ marginal. Allowing this marginal to move would define a different problem.

## Which parts of the rate calculation have precedents?

**Poisson divergences.** [Leskelä, Theorems 5.1 and 6.2](https://arxiv.org/abs/2404.00294) gives explicit Rényi divergences for Poisson process laws, including marked processes. As a result, exponentials of integrals in Hellinger calculations are expected. The parking argument still has to identify all the alternative error corrections in each small triangle and optimize over arbitrary dependent decoders. The Poisson formula alone compares two specified laws.

**Accumulation of rare errors.** [Cai and Wu, §2.2, Eqs. (23)–(26)](https://arxiv.org/abs/1211.2265) use product Hellinger affinities to characterize detection thresholds in sparse mixture problems. [Ditzhaus and Janssen, Theorems 2.1–2.2](https://arxiv.org/abs/1709.07264) treat non-Gaussian, infinitely divisible limits of log likelihood ratios on detection boundaries. The logarithm of the common mass in the parking calculation is itself a Poisson integral. This is a close analogy in the limiting probability theory, with a distinct statistical target. The parking decoder approximates an entire conditional distribution given every reported site. [Arias-Castro and Wang, §2](https://arxiv.org/abs/1505.01247) study rare changes of Poisson means, and [Butucea, Ndaoud, Stepanova and Tsybakov, §4](https://arxiv.org/abs/1512.01832) distinguish almost full and exact support recovery. These comparisons caution against presenting a difference between recovering a small part and recovering everything as inherently surprising in statistics.

**Why a square root appears.** In the parking experiment $O(\lambda/q)$ sites have sensor width of order $1/q$. A regular alternative density contributes posterior mass of order $1/q$ against the singular own density proportional to $1/s$ at width $s$. The integrated cost is therefore of order $\lambda/q^2$. This scale is natural from the accumulation of rare alternatives. More specific information lies in the ordered list of alternatives and the coefficient $C_*$. The prior mass of the apparent vertex cancels to leading order, while the masses of the competing vertices remain. This cancellation can fail when an atom becomes very rare in a sequence of experiments. For Bernoulli errors, apparent vertices of masses asymptotic to $p$ and $p^2$ explain the two separate parameters $qp$ and $qp^2$.

**Discrete and singular errors.** [Wu and Verdú, *MMSE Dimension*](https://doi.org/10.1109/TIT.2011.2158905) show that a Gaussian signal can be recovered in mean square from a large independent discrete disturbance, by exchanging the roles of signal and noise in their normalized MMSE calculation. They also describe oscillations for singular input laws. See the discussion around Eq. (85) of [Ghasemzadeh, Barletta and Dytso](https://arxiv.org/abs/2612.33440v1). That scalar dichotomy groups finite and countably infinite discrete laws together. The parking calculation asks whether the set of competing corrections across a growing number of sites still permits accurate inference of the joint clock law.

## Many jumps and additive combinatorics

The underlying uniqueness question for the finite alphabet is close to classical Sidon sets of order three or $B_3$ sets. See [Nathanson, *The Bose–Chowla argument for Sidon sets*, §1, Theorem 1 and Corollary 1](https://arxiv.org/abs/2104.12711). Every $B_3$ set suffices for the maximal jump count. The error model permits collisions with a constant triple, so it can also use sets outside that class. The combinatorial construction of sets with unique sums is classical. The statistical application asks which sums occur as the costs of distinct competing corrections and how many changes of limiting fidelity they generate.

## Search limits

Searches covered arXiv titles, abstracts and accessible papers, OpenAlex records and zbMATH searches on conditional Sibson information, conditional independence and TV, recovery channels, Hellinger prediction, Poisson divergences and detection boundaries, discrete additive noise, exact support recovery, rare mixture limits, order statistics, marked extremes and Sidon sets. Several OpenAlex searches were rate-limited. The Wu–Verdú comparison uses the article abstract and a later exposition, and the Corcuera–Giummolè comparison uses the abstract and Maruyama–Ohnishi. Equation references are to the linked preprint versions. The sources located explain the information functional, product effects and Poisson accumulation. The search did not locate a prior calculation of the ordered correction coefficient, the two distinct Bernoulli thresholds, or the history crossover for noisy parking. This finding is provisional.
