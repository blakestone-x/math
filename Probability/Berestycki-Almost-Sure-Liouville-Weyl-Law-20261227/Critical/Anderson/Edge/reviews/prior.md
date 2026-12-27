# Hsu–Labbé, sharp edge tails and the centering question

27 December 2026. I examined primary preprints through the end of the
available arXiv index and Crossref records, using titles, authors, alternate
terms including band tails, instantons, fluctuation determinants, singular
SPDE Laplace asymptotics and white-noise spectral edges. Crossref
is bibliographic. The arXiv API does not search full text exhaustively.
I found no existing rigorous proof in the two higher dimensions. This is
an assessment of overlap, not a claim of worldwide priority.

## The literal centering

Hsu and Labbé, [arXiv:2108.12230v2](https://arxiv.org/abs/2108.12230v2),
[DOI](https://doi.org/10.1007/s40072-022-00252-y), pp. 3–4, Proposition 2.3,
Appendix A and §2.5. Their results are first-order
a.s. asymptotics and bounds with an arbitrary relative error in the
large-deviation exponent. Neither the power of the prefactor nor its
multiplicative constant is determined by these bounds. Their Conjecture
1.1 uses the large root of

    L^d x^{d/2} exp(-rho x^p) = 1,  p=2-d/2, rho=d/C_d.

There are in fact two positive roots for L large. Use the diverging one.
Their scale b = 1/(p rho x^{p-1}) is right in the asymptotic comparison.
A sharp model with asymptotic exponent intensity
L^d K x^theta exp(-rho x^p) instead moves the center in units of b by
(theta-d/2) log x + log K + o(1). The more negative the energies, the
larger the center. A positive shift lowers the point process in the old
coordinates.

* **Dimension one already refutes the literal normalization.** Dumaz and
  Labbé, [1711.04700v2](https://arxiv.org/abs/1711.04700v2), Theorems 1, 2,
  eqs. (9)–(12) and the sentence before (12), take the inverse of
  m(x) ~ pi x^{-1/2} exp(8 x^{3/2}/3). Their theorem consequently gives
  intensity pi^{-1} e^y dy at the center as printed by Hsu and Labbé.
  The unit-intensity center is smaller by b log pi + o(b). Conjecture 1.2
  is unchanged under this adjustment.
* **Dimensions two and three.** Conditional on the proposed saddle estimate,
  the unshifted weak noise intensity per scaled unit volume is
  K_* epsilon^{1-d} exp(-rho/epsilon²). The power combines d constrained
  translation coordinates of cost epsilon^{-d} and a normal tail integral
  of size epsilon. Equivalently this uses the d zero modes already visible
  in the physics sources below. Spatial scaling gives additional x^{d/2},
  epsilon=x^{-p/2}. The counterterm has to be compared at the new spatial
  scale before identifying theta.
* Take beta=x^{-1/2}. In dimension two Hsu–Labbé's normalization gives
  delta_beta=beta² log(1/beta)/(2 pi), with scaled physical eigenvalue
  equal to scaled weak-noise eigenvalue **plus** delta_beta. The shifted
  threshold at -1 is therefore -1-delta_beta. In the intensity this
  multiplies by exp(-p rho delta_beta/epsilon²)=x^{-rho/(4 pi)}.
  Hence theta=3/2-rho/(4 pi) and K=K_*.
  Strictly 1/2 < theta < 1. For the upper bound on theta use
  B=||Q||_4^4 > 4 pi, e.g. Plancherel, Young and strict weighted
  Hölder for the optimizer. For the lower bound a Gaussian trial gives
  B<8 pi since the Gaussian fails the cubic equation. Here rho=B/2.
  Thus the conjectured two-dimensional normalized lowest points escape
  toward **positive** infinity if the corrected estimate holds.
* In dimension three Appendix A's defining P_+ coincides near zero with
  exp(-|x|)/(4 pi |x|), hence the leading counterterm has finite part
  -1/(4 pi). Its scaling shift is (beta-beta²)/(4 pi). The fourth-order
  counterterms only add O(beta² log(1/beta)); at this precision the
  printed O(beta² log) bound after Proposition 2.3 misses the leading
  shift. This does not affect their first-order theorem. In fact with
  their defining convolutions the log coefficient of c^{1,1} is
  4 pi/(4 pi)^3 = 1/(16 pi²), by integrating the cube of the fundamental
  singularity on the shell delta << |x| << 1. In particular one should
  use the integral definition in any comparison. Here epsilon²=beta,
  theta=2, K=K_* exp(-M/(4 pi)) with M=p rho=B/4. The lowest points at
  the conjectured normalization escape toward **negative** infinity.
* In higher dimensions an assertion of escape by itself only concerns
  ordered points. For a statement about vague convergence on all of R
  one must also control counts in fixed windows. A sharp estimate at
  the old center on independent polynomial boxes and localization across
  their boundaries suffices. In d=3 the number of such points grows by
  a polynomial factor x^{1/2} over the corrected scale. In d=2 even
  the count below each fixed rescaled threshold tends to zero.

No change in logarithmic correction to the center affects the leading
spatial scale and amplitudes in Conjecture 1.2. With sign convention
-Delta - xi use +Q² for the recentered noise. Hsu–Labbé use +xi and
therefore -Q². The shape Q/sqrt(M) and the potential Q² are explicit
in their Proposition 2.10 and following heuristic.

## Physics overlap and determinant identity

* Halperin and Lax, [Phys Rev 148, 722](https://doi.org/10.1103/PhysRev.148.722)
  and [153, 802](https://doi.org/10.1103/PhysRev.153.802), Zittartz and
  Langer [148, 741](https://doi.org/10.1103/PhysRev.148.741), Cardy
  (J. Phys. C 11 L321, 1978), Brézin and Parisi
  [Exponential tail of the electronic density of levels in a random potential](https://doi.org/10.1088/0022-3719/13/12/005)
  constitute the historical optimal fluctuation and replica works.
  I verified these references via the later papers and bibliographic
  records rather than retrieving all original journal texts.
* **Direct analogue for the constrained potential integration** is Yaida,
  [arXiv:1205.0005](https://arxiv.org/abs/1205.0005),
  [Phys. Rev. B 93, 075120](https://doi.org/10.1103/PhysRevB.93.075120).
  See (12)–(22), (42)–(47) in the preprint. He resolves the conflict in
  physics powers by taking one normal direction proportional to Q² and
  d translation directions, then treating the ground-state correction to
  second order on the complement. In particular the integrated tail
  power before converting renormalization schemes is already predicted.
* **Direct analogue for the renormalized determinant** is Rozas Garcia and
  Hofmann [arXiv:2311.14785v2](https://arxiv.org/abs/2311.14785v2),
  [Phys. Rev. E 109 L032103](https://doi.org/10.1103/PhysRevE.109.L032103).
  Their (4) is the ratio of the density to the free density. Equations
  (10)–(11) subtract the full first trace at unit **scaled** energy.
  They explicitly discuss shifts and possible logarithmic effects in
  dimension two. Equations (12)–(20) and (31) use d translation modes,
  a transverse zero mode and a fluctuation determinant. They quote
  20.06 and 8796 as prefactors in the density ratio for d=2,3 and
  identify a scheme conversion of exp(-B/(16 pi)) in d=3.
  Merely multiplying the ratio by the free density and using an
  unshifted physical energy in d=2 misses the x^{-rho/(4 pi)} factor.
* I derived a Schur determinant identity in **detcompare.tex** (citation
  detcompare-refs.tex) showing the precise match between their formula
  (31) interpreted with first-trace subtraction in (20) and our projected
  Gaussian chaos normalization. It uses the resolvents of A and -Delta+1
  and is independent of any replica continuation. This bypasses possible
  informal intermediate claims such as the statement below (20) that
  the longitudinal fluctuation eigenvector is f with eigenvalue -2.
  In fact (A-2q)Q=-2Q³. Compare their renormalized determinant, not an
  unregularized formal product. The determinants and power counting
  have direct physics precedents. A rigorous rare event law, conversion
  to the fixed spatial scheme, Poisson locations and exact joint shape
  control would be major additional content.

## Further rigorous prior and possible application

* Friz and Klose [2103.00028v2](https://arxiv.org/abs/2103.00028v2)
  Theorems 1 and 2, and Klose [2202.03358v2](https://arxiv.org/abs/2202.03358v2)
  Theorem 1.2 and Corollary 3.2 give a rigorous model for Laplace expansions
  of singular gPAM and an exponential of a centered second chaos times a
  regularized determinant. Their precise smooth-function asymptotic
  with an isolated nondegenerate optimizer is not a sharp eigenvalue
  tail for a growing domain and a translation family of optimizers.
* Matsuda [2011.09180v3](https://arxiv.org/abs/2011.09180v3), Theorems
  1.1, 3.7, 3.10 and 4.1 give the logarithmic tail for planar white-noise
  IDS, exponential integrability strictly below the critical exponent
  and logarithmic bridge self-intersection tail. The normalization is
  -Delta/2 and heat-kernel smoothing. Remark on p. 25 records the
  questions about the critical annealed moment and constant initial data.
  For Brownian motion see Bass and Chen [math/0503592](https://arxiv.org/abs/math/0503592)
  Theorem 1.1 for the critical exponent and their logarithmic tails.
  No sharp power prefactors for either centered planar self-intersection
  local time appeared in my searches. An analytic heat-transform transfer
  from polynomial cubes to these tails is developed in the manuscript.
* Nearby discrete models: Cannizzaro–Labbé–van Zuijlen
  [2505.06051v3](https://arxiv.org/abs/2505.06051v3) study correlated
  Gaussian lattice potentials. Their localized high states concern a
  different microscopic operator. Classical continuum-alloy Poisson
  statistics, e.g. Combes–Germinet–Klein [0807.0455v4](https://arxiv.org/abs/0807.0455v4),
  work in a localization regime at fixed energies rather than a
  moving edge of a renormalized white-noise model. Ghosal–Yi
  [2303.16063v1](https://arxiv.org/abs/2303.16063v1) treat high peaks of
  the PAM in d=2,3 and first-order eigenvalue estimates.
