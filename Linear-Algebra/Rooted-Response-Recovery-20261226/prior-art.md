# Where the proposed results sit

Search record for 26 December 2026. Priority remains open. The project concerns an observation model and the exact loss from incomplete access. Schur complements, switching signs, moment matching and polynomial approximation all have established histories.

## Directions screened

* In probability, a collection of conditional variances compresses several correlations into one scalar per subset. A target and three sensors already exhibit a factor of two between residual variances.
* In network identification, an externally loaded one-port response reports the same Schur complement. Hidden nodes with zero direct coupling defeat the simplest singleton algorithms.
* In numerical linear algebra, graph distance controls polynomial matrix entries. Here some entries are measured in incompatible local sign conventions. A long loop can carry no unknown sign at all, while a short loop far from the port can be essential.
* In approximation and estimation, matching moments bounds uncertainty over measures. The extremal measures need to arise from matrices on the *specified graph*, with matching *entire local response functions*. Matching a finite list of moments alone supplies no such construction.

The first approach was to count the sensors on a shortest route. This misses signs on cycles. Charging only for cycle length fails on the change-of-root example in Section 5. Treating every untested cycle as an independent sign fails even on a complete graph, where triangles through the root span everything. These failures led to using both a cycle span and a return length.

## Closest overlaps

| Work and source inspected | What is shared | What changes here |
|---|---|---|
| [Del Hougne, Virtual VNA](https://arxiv.org/abs/2403.08074), Sections II–III, equations (4)–(10), algorithm and one-accessible-port discussion | Schur response, load changes, sign ambiguity, open circuit plus two finite states, quadratic measurement counts. | The direct column step loses information at zero coupling. We give all-support inversion for positive definite real systems with two **ordered profiles** and an off state, plus the sharp error if only certain sensors can be switched on together. |
| Hsu, [Affine Realizations under Sparse Conductance Edits](https://github.com/easyvibecoding/math/blob/a7131e9a4cf4bfee14082f54b72904cd4dc03895/research/path-solve/sparse-edits.tex), Section 1 and completion results, and [Exact Affine Realizations under Sparse Interventions](https://github.com/easyvibecoding/math/blob/7e2ff94fbaf39d5dc6533e3c63e3369661b9e72f/research/path-solve/exact-sparse-interventions.tex), Section 1 | Downward-closed supports, interaction graph, reached components and a path argument already appear for the **span of vector corrections**. Realization order with independent edit strengths is studied, including indirect couplings. | The target here is the information in the **scalar transcript** at two profiles. Exact signed recovery on all reachable sets and the worst extrapolation error are different questions. Hsu also permits singular Gram matrices beyond our main model. |
| [Urschel, Brunel, Moitra and Rigollet](https://arxiv.org/abs/1703.00539), Definition 1 and Proposition 1, [ICML version](https://proceedings.mlr.press/v70/urschel17a.html) | Cycle sparsity measures the largest cycle length needed in a shortest cycle basis for symmetric principal-minor recovery. Magnitudes and cycle signs are the right data. | Their measurements include unrooted principal minors directly. Our experiments may never see a remote minor or a connecting sign. Root access is charged once in the budget, twice in the error law. |
| [Brunel and Urschel](https://arxiv.org/abs/2404.06302), Theorems 1–3 | Sparse principal-minor assignment with charged edges, quadratic query bounds and perturbation results in a more general matrix class. | We cannot request arbitrary principal minors. Our recovery, diameter and small-error limit are for the scalar Schur measurements in (1). |

## Does a simpler method suffice?

**Yes, if continuous independent loads are free.** On a connected tested root component form the full symmetric block $A$ with $A_{00}=\tau$. For variables $u,z$,

$$
\det(A+\operatorname{diag}(u,z))
  =\det(H+\operatorname{diag}z)\,[u+\tau-f(z)].
$$

The left side is irreducible by [Al Ahmadieh, Lemma 5.1 and Theorem 5.2](https://arxiv.org/abs/2309.00806v2) since the symmetric support is connected. Its coefficients as a linear polynomial in $u$ are relatively prime. Thus the reduced denominator of $\tau-f(z)$, normalized by its leading monomial, and the matching numerator give every principal minor by coefficient extraction. Components disjoint from the root cancel. Recover signs by standard symmetric principal-minor theory. This explains why an independent-sweep reconstruction claim alone would be weak. Two common load settings do not directly provide that rational function. The peeling and two-attachment argument supplies the missing implication.

A related recovery from the principal eigenvalue under variable diagonal potentials appears in [Pemmasani, Lemmas 3.1–3.3](https://arxiv.org/abs/2611.14587v2). [Aravind et al.](https://arxiv.org/abs/2603.04255), introduction and oracle model, concern learning symbolic determinants and principal-minor access. Historical leads checked through bibliographic records and citations include [Engel and Schneider (1980)](https://doi.org/10.1016/0024-3795%2880%2990234-7) and [Rising, Kulesza and Taskar](https://doi.org/10.1016/j.laa.2014.04.019).

**Yes, for the graph-free exact upper bound.** Local moment agreement can be added over walks grouped by their distinct vertices. The new question is how much improvement any particular graph and family permit and whether a matrix with that same support can realize the largest gap. Ignoring the family loses, for instance, the distinction between guaranteed degrees $k-1$ and $2k-1$ on a deep tree.

## Other sources and methodological debts

* [Horton (1987)](https://doi.org/10.1137/0216026) supplies the shortest-path-tree cycle candidates. [Chickering, Geiger and Heckerman](https://doi.org/10.1016/0020-0190%2894%2900231-M) study the bottleneck cycle basis. The [rooted bases of Eppstein, McCarthy and Parrish](https://arxiv.org/abs/1504.04931) require passage through a specified edge. Our access-cost calculation permits a route to a remote cycle. The proof under zero vertex prices is included.
* [Lin and Chu (2015)](https://doi.org/10.1109/TMTT.2015.2436400) concerns one-port recovery with auxiliary circuits and port reduction. Only the abstract was available to the literature reviewer. [Virtual VNA 4.0](https://arxiv.org/abs/2612.08415) concerns a tunable load network and Fisher-information-based design. Our deterministic diameters are distinct from a local information calculation, and our real model does not cover general complex devices.
* [Demko, Moss and Smith (1984)](https://doi.org/10.1090/S0025-5718-1984-0758197-9) and [Frommer, Schimmel and Schweitzer, Section 1](https://arxiv.org/abs/2009.01589) give the decay and polynomial-locality context. [Kraus, Vassilevski and Zikatanov, Corollary 2.2](https://arxiv.org/abs/1002.1859) gives the classical reciprocal approximation error.
* [Wu and Yang, Section 2.2, (2.9) and Theorem 2.2.1](https://arxiv.org/abs/2104.07317v2) explicitly give **twice** the best approximation error as the worst moment-matched gap and the reciprocal-derivative alternation weights. The normalization in [an earlier Appendix A, Lemma 5](https://arxiv.org/abs/1504.01227v2) needs care when comparing equations (53) and (54). The manuscript proves the required identity directly. [Genest et al., Sections 2–3](https://arxiv.org/abs/1605.00708) give the reversal and alternating-sign theory of persymmetric Jacobi matrices. Our extra constraint is realization on a prescribed graph while preserving all allowed responses.
* [Khetan and Oh, Sections 1.2 and 4](https://arxiv.org/abs/1703.06327) use weighted closed walks with sampled matrix entries. [Klusowski and Wu](https://arxiv.org/abs/1802.07773) estimate motifs under vertex sampling. [Braverman, Krishnan and Musco](https://arxiv.org/abs/2104.03461) study spectral density estimation with graph access. Section 7 uses a Bernoulli selection polynomial as a deterministic identity for **scalar resolvent tests**. The coefficient bound controls the entire remaining series uniformly as the number and size of groups grow.

## Search limits

The search combined arXiv queries and downloaded papers, Crossref bibliographic queries, OpenAlex records and citation lists, accessible manuscripts in GitHub, and a repository screen including the research plan, ledger, recent catalog and neighboring projects. Queries included principal-minor assignment, cycle sparsity, symmetric determinant representations, transfer functions under diagonal perturbations, sparse interventions, tunable port loads, inverse decay, spectral estimation by sampling, best uniform approximation, moment matching and persymmetric matrices. Some API requests were rate-limited. Publisher full texts were incomplete. The two Hsu preprints were read at the linked source revisions. No assertion of an exhaustive search follows.

No duplicate statement was identified in the checked material. Additional searches in network synthesis and optimal recovery may change that assessment. In this repository the Fourier determinantal process projects concern fluctuation laws. The [nested-speckle study](../../Applied-Mathematics/Idier-Nested-Speckle-Full-Covariance-Intermediate-Annulus-Exact-Identification-20261226/README.md) uses full optical covariance, a different observable.
