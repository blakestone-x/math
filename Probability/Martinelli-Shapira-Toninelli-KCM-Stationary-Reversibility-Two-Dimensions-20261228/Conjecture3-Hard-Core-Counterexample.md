# A hard-core coexistence counterexample to the general stationary-law classification of Martinelli–Shapira–Toninelli

Two independent mathematical/source audits passed. External human review and historical priority remain provisional. No claim that the underlying hard-core phase transition is new. This argument does not depend on any newly developed KCM reversibility theorem.

## 1. Exact source and scope

Fabio Martinelli, Assaf Shapira and Cristina Toninelli, arXiv:2510.20461v1, https://arxiv.org/html/2510.20461v1 . Section 1.3 and Eq. (1.5) use a Bernoulli reference with healthy spin 1 probability p=1−q, vacancy 0 probability q, and single-site heat-bath flips constrained by a function of the other spins. Section 2 defines general finite-range monotone KCM, including the FA-jf family, and Definition 2.1 defines the bootstrap map BP as iterated legal removal of healthy sites. Theorem 2.2 identifies equality of the bootstrap final configuration with being in the same source-defined ergodic component, i.e. finite-local legal-flip reachability, as in prior Cancrini–Martinelli–Roberto–Toninelli Corollary 3.7. This is exactly the common component occupied by the two phases. Conjecture 3, HTML lines 232–235, proposes that every stationary measure of a KCM is a mixture over bootstrap configurations beta of the reference product measure conditioned on BP=beta. The conjecture as displayed has no assumption of reference ergodicity, translation-invariance, or one-facilitation. The adjacent separate results and the paper title focus on several more specialized classes; the negative argument below targets only the explicitly general Conjecture 3, not those specialized claims.

## 2. The counterexample

Take d=2 and the all-neighbor-facilitated nearest-neighbor FA-4f model. Precisely,

  c_x(eta) = 1{ eta_y=0 for every y with |x-y|_1=1 },

  Lf(eta) = sum_x c_x(eta) [p(1−eta_x)+q eta_x] (f(eta^x)−f(eta)).

Here eta^x flips eta_x; clocks have rate one before successful heat-bath flips. This is a finite-range translation-covariant monotone legal constraint independent of eta_x and satisfies the original assumptions. If the paper normalizes heat-bath with the equivalent refresh generator, the displayed generator is its exact flip expansion.

Let I be the set of configurations with no adjacent healthy (occupied) pair. Then

     BP^{-1}(all-zero configuration) = I.                 (1)

Proof: if eta has an occupied adjacent pair x,y, then each member of the pair prevents the other's deletion. By induction every iteration retains both. Conversely, if eta is in I, then each occupied point has all four neighbors vacant and is deleted on the first iteration. In fact for arbitrary eta the set of surviving healthy vertices is exactly the union of endpoints of originally occupied nearest-neighbor edges. Removing isolated occupied vertices cannot affect any other occupied vertex.

The set I is invariant under the KCM. Every occupied point dies at rate q, since it has only vacant neighbors. A vacant point becomes occupied at rate p precisely when doing so creates no occupied edge. These are exactly the continuous-time single-site hard-core heat-bath dynamics on the square lattice with activity lambda=p/q, up to the harmless common clock scaling. A blocked vacant point has rate zero and a legal one refreshes to 1 with probability p=lambda/(1+lambda). In particular, the invariant class I is not a singleton or a frozen set: it has legal changes at every occupied point.

## 3. Every hard-core Gibbs phase is a stationary KCM law on this bootstrap fiber

For a hard-core Gibbs measure nu at finite positive activity lambda, the conditional distribution at x given the other coordinates is delta_0 if any neighbor is occupied and otherwise Bernoulli(lambda/(1+lambda)). Thus c_x is measurable in the exterior, and where c_x=1 the two legal flip fluxes agree:
  
  nu(eta_x=0 | exterior) p = q p = nu(eta_x=1 | exterior) q.

Where c_x=0 both rates are zero. This proves one-site detailed balance under nu for every bounded local function, hence generator symmetry and zero integral of Lf.

For completeness, stationarity does not require any unproven generator-core claim. Fix a finite box Lambda; dynamics updating only sites in Lambda and freezing all exterior coordinates has the Gibbs conditional law as invariant by the same detailed balance. Integrated over the frozen exterior, nu is invariant for every such finite-volume dynamics. Couple these dynamics to the full finite-range bounded-rate graphical construction, using identical clocks and refresh coins on Lambda. For any fixed local observation on a finite set A and t<infinity, disagreement can only arise from an influence chain of clock rings from A to outside Lambda viewed backward in time. An ordered nearest-neighbor chain of length r has mean at most t^r/r! under rate-one clocks; there are at most |A|4^r possible walks (one can include own-site steps and replace 4 by 5). The sum over r at least dist(A, Lambda^c) vanishes as Lambda exhausts Z^2. Thus full stationary finite-dimensional marginal expectation follows by bounded convergence. The same argument for two time-observations and finite-volume detailed balance shows reversibility, although only stationarity is needed.

## 4. A rational parameter with two different laws on the same fiber

Classical high-activity hard-core phase coexistence dates to Dobrushin (1968). A direct modern primary theorem is Blanca, Chen, Galvin, Randall and Tetali, *Phase Coexistence for the Hard-Core Model on Z^2*, arXiv:1611.01115v2; Combinatorics, Probability and Computing 28(1), 2019, DOI 10.1017/S0963548318000238. Authors' public full PDF: https://academicweb.nd.edu/~dgalvin1/pdf/taxi_final.pdf . Theorem 1.1 proves phase coexistence for every lambda>5.3506. The authors also give the weaker analytic condition lambda>(5+3 sqrt(5))/2, physical PDF page 6, sufficient here. Choose q=1/7 and p=6/7, so lambda=6>(5+3 sqrt(5))/2 (since sqrt(5)<7/3). Hence there exist distinct hard-core Gibbs probability measures nu_1 and nu_2. No computer-dependent estimate of the true critical fugacity is used. Both laws are supported on I and stationary for this exact same KCM by Sections 2–3. By (1) their BP pushforward is the same point mass at the all-zero configuration, beta_0.

## 5. Why the mixture classification cannot represent both

Any meaningful family of reference conditioned laws pi_beta used in the conjecture is fixed by the reference model and is supported on the fiber BP=beta. This is the defining property of conditioning on the stated event; grant arbitrary freedom in selecting a version on the reference-null fiber. Suppose both stationary laws had the claimed representation nu_i = integral pi_beta d m_i(beta). Push forward under BP. Fiber support gives BP_*nu_i = m_i. But BP_*nu_i=delta_beta0, so m_1=m_2=delta_beta0. Consequently nu_1=pi_beta0=nu_2, contradiction.

In particular, this is not merely a problem of undefined conditioning. Under Bernoulli p=6/7, pi(BP=beta0)=pi(I)=0, since countably many disjoint prescribed lattice edges have independent probability p^2>0 of being simultaneously occupied. A version of a regular conditional probability is only prescribed pi_BP-a.e.; one can freely choose a probability on this null fiber. But **no single choice supported on the fiber can represent all stationary laws**, including both coexistence phases. If one instead allows a different arbitrary adversarial version for each stationary law and permits it to violate the support requirement on null fibers, the statement ceases to be the advertised classification. The argument disproves its literal fixed conditional-family interpretation, with the freedom on null fibers addressed explicitly.

The underlying geometric obstruction is phase coexistence inside a single mobile bootstrap component. The example demonstrates that a bootstrap configuration does not by itself determine the Gibbs phase on the unblocked set. A theorem permitting additional within-fiber phase labels would not be contradicted. No claim is made for models whose reference dynamics are ergodic, for FA1f specifically, or for a restriction to fiber laws arising only pi_BP-almost surely.

## 6. Prior gate and status

Checked source v1 directly; source ID 2510.20461 and general Conjecture 3 wording. Existing repository exact-ID search before developing returned no hit, at the time of search (parallel KCM reversibility work does not prove this counterexample and is not used). General scholarly web searches combining source ID, Conjecture 3, hard core, stationarity, bootstrap, and the source authors revealed the classical hard-core and foundational KCM literature but no exact prior statement of this counterexample. Direct World Research State live catalog (13,749 works and 13,943 versions at check) returned 0 for 2510.20461 and 0 for kinetically constrained. Direct Diderot live search (330 papers) returned no match for kinetically constrained. The TruReturing conjecture catalog https://www.trureturing.org/conjectures.html?lang=en had no indexed full-page text match for Martinelli or kinetically constrained; its open-math catalog had no latter match either. This search is not proof of historical priority; especially the underlying hard-core Glauber and phase-coexistence facts are classical and explicitly credited. The contribution is a very short prior-derived counterexample to the specific general classification, not a novel coexistence theorem. All claims need independent cold audit before release.


[Source scope and ICM 2026 parallel conjecture](Conjecture3-Source-Editorial.md) · [Independent Energy audit](Audit-Conjecture3-Energy.md) · [Independent Formal lane audit](Audit-Conjecture3-Formal.md).
