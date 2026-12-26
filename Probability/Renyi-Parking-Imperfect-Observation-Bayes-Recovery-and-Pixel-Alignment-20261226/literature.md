# What is already known about a blurred parking photograph?

Literature comparison, 26 December 2026

A unit car occupies an interval of length one. Let continuum parking on a street of length $L$ finish, then record every accepted start with finite resolution. The spatial order and number of cars are available. Can the viewer identify the last accepted car? How closely can the viewer recover the conditional joint law of all arrival times that an exact photograph would give? This order of operations matters. Moving the grid into the parking rule would change which cars ever arrived.

## The closest precedents

**A noisy saturated model already exists.** [Kuronen, Myllymäki, Loavenbruck and Särkkä, *Point process models for sweat gland activation observed with noise*](https://doi.org/10.1002/sim.8891), [preprint §§4.1–4.2](https://arxiv.org/abs/2005.01517), generate a planar simple sequential inhibition process by uniform proposals with exclusion distance $R$, continuing until no more points fit. They independently displace each location by Gaussian noise with covariance $\sigma^2 I$, then independently thin the pattern with retention probability $p$. For simulation they discuss approximating saturation by a run of failed attempts. They estimate $R,\sigma,p$ by approximate Bayesian computation. The disturbed process models a latent gland pattern. At $p=1$ its mechanism is particularly close to observing a jammed hard-core process with independent errors. Their Gaussian perturbations have unbounded support, whereas the bounded-error parking experiment preserves spatial order for sufficiently small errors. A separate model in their §3 uses the activation order. This paper rules out a broad originality claim for adding noise after saturation. It leaves open what one can learn about the final successful deposition from such a pattern as the window grows.

**Birth times given accepted sites are a classical inferential target.** [Rao, Adams and Dunson, *Bayesian inference for Matérn repulsive processes*](https://doi.org/10.1111/rssb.12198), [preprint Thm. 2, Eq. (10), §5.2, Eq. (18)](https://arxiv.org/abs/1308.1136), give the finite-horizon density involving a space-time exclusion region and sample latent birth times given observed locations with rejected points as auxiliary data. They credit [Huber and Wolpert](https://doi.org/10.1239/aap/1261669580) for the hard-core density. A different observation scheme occurs in [Penrose and Shcherbakov](https://arxiv.org/abs/1005.2335), who use an ordered sample for inference on cooperative sequential adsorption. A wider connection is [Crane and Xu](https://arxiv.org/abs/2005.08794) on the order in which vertices arrived given one snapshot of a growing tree.

[He, *From Local Decisions to Saturation in Random Sequential Adsorption* (17 December 2026), §§4.2 and 6.1](https://doi.org/10.5281/zenodo.25323427), uses exclusion volumes to integrate over accepted histories and studies when a specified point’s eventual coverage can be determined, including a unit-rod result. This provides a recent example of inference about saturation from a snapshot. Its target is the future status of a fixed location. The photographic problem looks backward from saturation and asks which random location was filled last.

**The geometric clues are established.** [Ziff (1994)](https://doi.org/10.1088/0305-4470/27/18/003) studies the imprint of arrival history on the jammed state, including neighboring gaps for dimers. [Cieśla, §3](https://arxiv.org/abs/1607.06668), studies saturation times numerically and motivates choosing the smallest remaining target. The local singularity for two adjacent gaps appears in [Subashiev and Luryi, Eqs. (16)–(20) and (29)](https://arxiv.org/abs/0911.1532), following [Rintoul, Torquato and Tarjus](https://doi.org/10.1103/PhysRevE.53.450). For small adjacent gaps $x,y$ the contribution of their simultaneous creation has the form

$$
\int_0^\infty t^2 F(t)e^{-t(x+y)}\,dt
\sim \frac{c}{x+y},\qquad
F(t)=\exp\left[-2\int_0^t\frac{1-e^{-v}}v\,dv\right],
\qquad c=e^{-2\gamma}.
$$

Set $w=x+y$ and $u=x/w$. The Jacobian $w$ cancels the singularity. This already suggests intensity $cL\,dw\,du$, hence an order-one number of competing widths of order $1/L$ and an approximately uniform split. The density calculation alone gives neither a Poisson limit nor an upper bound on what the entire inexact photograph can reveal. The [companion study of exact observations](../Renyi-Parking-Last-Car-Inference-and-Sharp-Time-Transition-20261226/README.md) supplies the reference experiment. The lattice version there changes the allowed starts during parking. Its discrete widths have a different origin from rounding a finished street.

## An exact link to existing extreme-value theory

At perfect resolution the companion study obtains a Poisson limit for scaled widths $r_i=cLw_i$ with intensity $dr$ on $(0,\infty)$, each carrying an independent mean-one exponential $E_i$. The largest scaled arrival time is $\max_i E_i/r_i$. Choosing the car with the least total adjacent space works exactly when a common point achieves both maxima in

$$
\left(\max_i\zeta_i,\ \max_i\zeta_i E_i\right),\qquad \zeta_i=1/r_i.
$$

The transformed points have intensity $\zeta^{-2}d\zeta$. This is a bivariate simple max-stable law with spectral vector $(1,E)$. Thus the perfect-resolution success probability has a second derivation by [Dombry, Ribatet and Stoev, *Probabilities of concurrent extremes*](https://doi.org/10.1080/01621459.2017.1356318), [preprint Thm. 2, Eq. (10)](https://arxiv.org/abs/1503.05748). For $E'$ an independent copy of $E$ their formula specializes to

$$
p=\mathbb E\left[\frac{1}{\mathbb E[\max(1,E'/E)\mid E]}\right]
 =\int_0^\infty\frac{z e^{-z}}{z+e^{-z}}\,dz
 \simeq 0.55522846.
$$

The inner expectation at $E=z$ is $1+e^{-z}/z$. Their Theorem 4 identifies $p$ with Kendall's $\tau$ of this bivariate law. This observation credits the general formula independently of who evaluated this integral. Applying it requires the parking limit. It calculates success for a specified choice. A proof that this choice is optimal given all observations is a separate step, especially once a rounded observation pools several possible widths and splits.

For related selection problems see [Khorrami Chokami and Kratz, *On the relation between extremal dependence and concomitants*](https://arxiv.org/abs/2301.08856), which considers variables paired with extreme order statistics, [Zuk, Ein-Dor and Domany](https://arxiv.org/abs/1206.5280) on top-list overlap under noisy scores, and [Jeong, Dytso and Cardone, Thms. 2–3](https://arxiv.org/abs/2105.03015) on permutation recovery at low and high Gaussian noise. In the parking problem even exact spatial scores leave the exponential clocks random, and adjacent reported differences share measurement errors.

## Why the phase needs its own comparison

[Privman and Yan, *Random sequential adsorption on imprecise lattice*](https://arxiv.org/abs/1606.01823) and [Verma and Privman, §2 and Fig. 2](https://arxiv.org/abs/1711.08515) study deposits restricted to intervals around lattice sites. The latter explicitly discuss period one in the ratio of rod length to pitch for the **types of convergence to jamming**. This is particularly close terminology. In that work the substrate influences deposition. The photographic experiment keeps the underlying jam and all arrival times fixed while the instrument varies.

Fractional-part effects are standard in discretization. [Janson, *Rounding of continuous random variables and oscillatory asymptotics*, §4, Lemma 4.1](https://arxiv.org/abs/math/0509009) studies subsequences indexed by fractional shifts. [Rapp, Dawson and Goyal, §II.B](https://arxiv.org/abs/1811.06856) review when independent subtractive dither produces independent uniform errors without overload. A common random shift of one camera grid has a different effect. Write $1/d=K+\theta$ with $K$ integral and $0\leq\theta<1$. If $U$ is the fractional pixel position of the leftmost of three successive starts, their two reported separations after subtracting $K$ pixels apiece satisfy

$$
I=\lfloor U+\theta+x/d\rfloor,\qquad
I+J=\lfloor U+2\theta+(x+y)/d\rfloor .
$$

A change from flooring to nearest rounding shifts $U$. Even if $U$ is uniform, as $x/d,y/d\to0$ the mark becomes $(0,0)$ at $\theta=0$ and is equally likely to be $(0,1)$ or $(1,0)$ at $\theta=1/2$. The three errors therefore cannot simply be replaced by independent uniform errors. Dependence of the observation law on phase alone would leave open whether the optimal probability changes. The substantive question is how the information in the least populated bins changes that probability and the best attainable rate.

## The same optimization occurs in telescope design

There is an exact match for the one-variable optimization in the tuned grid calculation. Let $\lambda=cLd$, $\ell=1-\{2\theta\}$, and $a=\sqrt{\lambda}\,\ell$. With $a>0$ held fixed as $\lambda$ grows in the limiting experiment, the coefficient of $1/\sqrt{\lambda}$ in the tuned success probability is

$$
B(a)=2\,\frac{1-\exp(-a^2/2)}{a}.
$$

[Klepser, *The optimal on-source region size for detections with counting-type telescopes*](https://doi.org/10.1016/j.astropartphys.2017.01.005), [preprint §3, Eqs. (3)–(6)](https://arxiv.org/abs/1701.04731), obtains precisely this shape up to a positive multiplicative constant. For a circular Gaussian point spread function the signal within radius $a$ in units of the Gaussian standard deviation is proportional to $1-\exp(-a^2/2)$. On a spatially uniform background the square root of the expected background count is proportional to $a$. Klepser’s simplified high-count detection significance therefore has the same positive maximizer $a\simeq1.58520106$, solving $\exp(a^2/2)=1+a^2$.

In the parking calculation the numerator comes from the probability of at least one candidate in the minimal span class, whose limiting Poisson mean is $a^2/2$. In fact, if $N$ is Poisson with this mean then $B(a)=a\,\mathbb E[1/(1+N)]$. The reciprocal reflects the cost of identifying one member among competitors. Equivalently, the survival probability of the distance to the closest point of a planar Poisson process of intensity $1/(2\pi)$ is $\exp(-a^2/2)$. This explains why a Gaussian aperture formula can reappear even for a deterministic pixel grid. The numerical optimizer and the scalar objective have a precedent. The reduction of an optimal parking decision to that objective is the relevant issue.

## A close analogue of large additive errors

[Wu and Verdú, *MMSE Dimension* (2011)](https://doi.org/10.1109/TIT.2011.2158905) already describe a discrete versus absolutely continuous distinction and oscillation for singular laws. The connection is clearest after exchanging the roles of signal and disturbance. Let $Y=\lambda X+Z$ with $Z$ standard normal independent of a bounded random variable $X$. Then

$$
\mathbb E[(Z-\mathbb E[Z\mid Y])^2]
 =\lambda^2\mathbb E[(X-\mathbb E[X\mid Y])^2].
$$

Thus their high signal-to-noise result is exactly a **large additive error** result if the target is $Z$ and the error is $\lambda X$. The left side tends to zero for discrete $X$, to one for absolutely continuous $X$, and can oscillate for self-similar singular $X$. See also [Ghasemzadeh, Barletta and Dytso, December 2026 preprint, discussion at Eq. (85)](https://arxiv.org/abs/2612.33440v1) on these results and their comparison with other measures of estimation error. Consequently even the failure of a coarse-noise limit for a singular law has a strong precedent. The parking setting uses two dependent position differences, a Poisson collection of competitors and a zero-one loss on the maximizing clock. The scalar mean-square identity does not settle that decision problem.

## Statistical tools and boundaries of the claim

[Lund and Rudemo (2000)](https://doi.org/10.1093/biomet/87.2.235) treat point processes disturbed by measurement error, thinning and extra points. [Guttorp et al., *What you see is not what is there*](https://doi.org/10.1214/24-STS953), [preprint §3](https://arxiv.org/abs/2310.02292), explicitly include rounding among location errors and review likelihoods involving hidden correspondences. Related work includes [Chakraborty and Gelfand](https://doi.org/10.1214/10-BA504) on mislocated point patterns and [Collins et al., 2026 preprint, §2](https://arxiv.org/abs/2606.05374) on displacement, imperfect detection and identifiability for spatial Poisson models. [Woo, December 2026 preprint](https://arxiv.org/abs/2612.16082) studies the entropy of the unknown matching between a Poisson pattern and its displaced copy. Here one sees one pattern with spatial order retained. A car's temporal rank is hidden even if its spatial index is known.

For predicting the conditional time density $p$ that a perfect observation would give, the action under squared Hellinger loss is the normalized square of $\mathbb E[\sqrt p\mid\text{reported data}]$. This follows from Cauchy–Schwarz and is an instance of the $\alpha=0$ predictive rule of [Corcuera and Giummolè (1999)](https://doi.org/10.1111/1467-9469.00149), as presented by [Maruyama and Ohnishi, Eq. (1.9)](https://arxiv.org/abs/1605.05899). The parking-specific work lies in determining the posterior and the attainable risk.

The closest precedents separately supply the disturbed jam, posterior birth times, local singularity, concurrence identity, phase effects, numerical optimizer, scalar noise dichotomy and predictive rule. The search found no source combining these into a limiting experiment for identifying the last success from every rounded or perturbed accepted position, or deriving a sharp change in the optimal recovery rate by tuning the phase of a common observation grid. These are provisional boundaries for a claim of originality.

## Search and access limits

The search covered OpenAlex records and citing works, Crossref title searches, arXiv abstracts and accessible papers, zbMATH entries and a Zenodo repository search. Terms included random parking, sequential inhibition, Matérn type III, birth times, disturbed or perturbed hard-core patterns, location error, point pattern deviations, imprecise lattice, rounding, dither, permutation recovery, concomitants, extremal concurrence and predictive density under alpha-divergence. Citation searches included Kuronen et al., Lund and Rudemo, Rao et al., Privman and Yan, Ziff, and Dombry et al. A further search for the optimizing constant and Gaussian aperture size led to the telescope comparison. Section and equation references above refer to the linked preprints where available. The comparisons to Ziff, Lund and Rudemo, Chakraborty and Gelfand, Huber and Wolpert, Rintoul et al., Wu and Verdú, and Corcuera and Giummolè use abstracts, bibliographic records or the cited later expositions for material unavailable in full. Some search requests were rate-limited or failed. Preprints may change. Missing records and equivalent formulations in other fields remain possible. This is a literature comparison, with no independent certification of priority.
