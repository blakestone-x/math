# 26 December 2026 · self-similar measurement errors

## Starting point

The previous [imperfect-observation study](../Renyi-Parking-Imperfect-Observation-Bayes-Recovery-and-Pixel-Alignment-20261226/README.md) proposed a Poisson experiment for recovering parking histories, and left the fractal case open. We refreshed the research queue, AGENTS.md, the earlier checkpoint and concurrent work through 9ca06ba3. A recent geometric RSA project studies a different model. This run keeps the previous measurement assumptions. The time of observation is after saturation, with all spatial indices retained.

## Predictions before numerical tests

Use independent errors E equal to the sum of independent bits times B to successive negative powers. The two visible errors at a rare center are D=(E0−E−,E+−E0). For fair bits the seven difference digits have weights 1/4 and six copies of 1/8. Predict a threshold at the exponential of the Shannon entropy of this distribution, B*=2^(11/4), separating bases 6 and 7. A threshold depending on the entropy of one error, or on the number of different digit pairs, would give different answers.

Write λ=aB^n, with 1≤a<B. For B>B*, predict persistence of positive last-car accuracy, possibly with periodic modulation in log λ. For B≤B*, expect accuracy to vanish. In the critical window B=B* exp(κσ/√n), σ=√3 log(2)/4, the predicted sharp last-car probability is
$$
 [\phi(\kappa)+\kappa\Phi(\kappa)]\,\frac{\log n}{\sigma\sqrt n}
$$
with standard normal density and CDF. At exact criticality a separate internal derivation via a skip-free walk obtained the same constant. This formula concerns very large n, where n is itself logarithmic in the noise amplitude. The Hellinger gain for a censored history at a fixed positive fraction of the final time scale should instead have order 1/√n. The extra logarithm should be specific to selecting a single best label.

To distinguish these possibilities, first test survival of the reversed log-likelihood walk below a growing ceiling, both at the center and at perturbed bases. Separately evaluate posterior mass on small rates by summing over first disagreement scales. Check the signs for bases 5, 6, 7, 8 and the entropy boundary. At fixed 6, biasing the bits enough should restore information even with unchanged error support. For large bases compare λ=B^n to λ=B^(n+1/2) to distinguish convergence to a constant from phase dependence.

## Predictions for allowing a list

The sharp single-choice calculation suggests that the same walk maximum should govern the number of names needed for a given probability of including the last car. Predict the following before checking the list calculations.

* At criticality a list of size exp(x σ√n) should capture a fraction 2Φ(x)−1 of true winners for x>0. More generally, at B=B* exp(κσ/√n) the limit should be the CDF at x of the maximum of a Brownian motion with drift −κ on the unit interval.
* For log K=o(√n), the numerator of the sharp formula should be proportional to log K + (log n)/2. For K=n this predicts a factor of three improvement over one name.
* Below the critical base a positive limiting fraction should require about exp(n(H−log B)) names. Shifting the log of this budget by x σ√n should give a normal CDF profile. This prediction would distinguish information dimension from geometric dimension of the support.

The walk recursion up to 262,144 digits gave 0.033281 at the central growing ceiling versus a leading prediction of 0.032390. For standardized drifts −1 and +1 in log B the ratios were 1.0554 and 0.9742. These are first-passage probabilities. They do not by themselves test the inference theorem.

## Test on the informative side

Let δ=log B−H decrease to zero from above. For an indefinitely long word the log weights form a random walk of negative drift −δ. Predict that the limiting single-choice success at any phase vanishes as (2δ/σ²) log(1/δ), and the excess log affinity over the empty action vanishes linearly in δ. This is a check on whether a small persistent amount of information is lost continuously at the entropy boundary. Test the walk survival separately from the posterior mechanism.

## Two more boundaries inside the zero-success region

An independent derivation for the fair-bit list problem points to a cap on the large-deviation rate. For each difference digit v with probability p_v set χ(t)=−log Σ p_v(B p_v)^t. Predict the exponential list exponent at log K/n→R is max over t≥0 of (min(χ(t),−log(p(1−p)))−tR)/(1+t), for biased as well as fair bits. In the fair case the predicted cap switch is near B=3.423468294 for one name. A word with no strictly lower alternative has probability governed by the two coordinatewise minimal digits. This requires checking equal coordinates in the lexicographic comparison, not just the count of strictly favorable digits.

The history gain should instead have exponent max χ(t) on [0,1], with no cap. For fair bits its switch is predicted at B=2^(13/5), just above six. The tilted walk should determine these exponents even for biased errors. An apparent barrier was controlling high moments of the density of the signal near zero. At any positive value of χ(t), B^t times the (1+t)th power of the largest digit probability is less than one, which is enough for local integrability. The following tests check the competing formulas, including the special prefix mechanism.

## Removing the scale restriction for the absolute limits

A direct attempt to transfer a window containing every possible mistaken correction imposes an artificial upper bound on λ. The upper bound for fixed lists can instead reveal all large-scale digits of every error and use the smaller remaining experiment. The harder lower bound can screen marks by posterior probability of a genuinely small rate. Under negative drift, a fractional exponential moment of the walk gives polynomially small probability of a posterior rate far above a bounded true one. Exchanging the true and posterior draws bounds the number of false hits from large real rates. Ordinary nonpeak gaps have logarithmic density singularities, but the polynomial tail can absorb these. This should work for arbitrarily fast growth of λ as long as the spatial labels are retained, a crucial part of the model.

## Prospective large-displacement street check

Test a cheap integer-base decoder, with the complete integer part of each noisy pair available, at n=30 digits. Round each reported gap divided by the phase to the nearest integer, require a valid 30-digit head with the seven allowed signed digit pairs, and retain small signed residuals consistent with a nonnegative gap and the noise tail. Pick the smallest residual sum. At B=4096 and phase 64, predict success above 0.45 on long streets even though the displacement scale is far larger than the street. At B=6 and phase 4 expect success below 0.15. This particular decoder misses some viable heads. It cannot establish the optimal exponent or discriminate all near-critical bases. Use the same streets and digits for all cameras. Test finer residual truncations and compare with exact-layout success.

## Outcome and revision of the scale prediction

The [manuscript](paper.pdf) contains the resulting theorems. The phases are indexed by the fractional part of $\log_B\lambda$, with the two endpoints identified. At fixed $p$ the information boundary is $\log B=H$ for the entropy of the shared-difference digit. In the critical window the list and affinity formulas have a common drift factor. The gain in log affinity over the empty report has a conditioned-walk coefficient and loses the extra logarithm present for the best single label. Below the boundary the two capped and restricted variational formulas above give different exponential rates. A separate posterior-confidence question has a discontinuous answer at $B=1/(p^3+(1-p)^3)$ for biased bits in the indicated range, with an explicitly optimized $1/n$ window.

**Important correction to a possible extrapolation.** A finite street and the unbounded Poisson experiment do not have the same number of hidden digits at arbitrary noise growth. The original amplitude is correct for the fixed-list absolute limits and fixed positive cutoff limits. For the sharp critical law and for growing lists, first strip the exactly readable rows. For each fixed base this leaves

$$
 n_{\rm eff}=\min\{\lfloor\log_B\lambda\rfloor,\lfloor\log_B L\rfloor\}+O(1).
$$

This matters even for the order of the decay. For instance at $\lambda=B^L$ and criticality, putting the raw count into the street formula would give $\log L/\sqrt L$ in place of the much larger $\log\log L/\sqrt{\log L}$. Reading leading rows requires exact reported values and spatial labels. It follows from the left wall and the fact that every free length is below one almost surely.

There is a second, sharp law for the hidden errors themselves. A whole leading row is readable almost surely precisely on the upper side $d\ge B(B-1)/(B-3)$ in the fixed-parameter large-street problem. Strictly below, any estimator makes a linear number of bit errors with exponentially high probability. The proof builds two local templates with identical reports then uses a positive common part of their laws in independent tiles. A first attempt using just a single large middle shift would leave an illegal gap for some bases near three. A finite chain through the signed tail support removes that obstruction. [Rational constructions](checks/ambiguity.txt) include base 3.01 and normalized separation within $10^{-10}$ of one.

## What was checked

* [Walk propagation](checks/walk.txt) and [list tests](checks/lists.txt) gave a survival ratio 2.93949 for the tripled ceiling at 262,144 digits. The larger-list predictions at $x=0.7$ and at the midpoint for base six were 0.516073 and 0.5, with walk results 0.516353 and 0.499392. [Overshoot checks](checks/onset.txt) tested the positive-$\delta$ limit. These check components of the proof.
* In the [insertion experiment](checks/posterior.csv) at 4,096 digits, phase one and base six, the fair sample mean for the posterior mass below two fell below reporting resolution. With $p=1/4$ it was between 0.263 and 0.276 in the two subdivisions. At base seven with fair digits it was between 0.082 and 0.088. Sampling error and the true-tail truncation are separate sources of uncertainty.
* On [10,000 complete streets](checks/streets.csv) the simple decoder met the two predicted inequalities at all three lengths. The longest streets gave 46 hits at base six versus 549 at base 4096, and 553 for the narrowest exact opening, out of 1,000 trials. Changing between eight and sixteen residual digits did not change those counts. Both comparisons use the original order. The experiment cannot establish an optimal probability, or the size of the oscillation near the boundary.
* [The exact certificates](checks/certify.txt) enclose the list switch, history switch and main entropy boundary. [The numerical grid](checks/rates.txt) also covered biased cases and the newly derived posterior-confidence optimizer. The latter was checked after the derivation.
* [Lean](formal/README.md) checked 131 finite statements in twelve modules with no added axioms. It does not check the infinite limits. The [verification guide](checks/README.md) explains each saved output. See the [literature comparison](literature.md) for prior dimension, log-periodic estimation, random walk, rank and decoding results.

## Obstacles and adversarial review

The first likelihood calculation using just typical digit frequencies gave neither the critical logarithm nor the low-base list rate. At criticality a decoder can afford to look for a high posterior probability among many labels. The walk ceiling is therefore logarithmic even with one guess. A history action is evaluated at all coordinates and has a bounded, integrable contribution after disintegration. Below the transition, rare prefixes with no strictly smaller correction can make a mark much easier to use. Omitting this mechanism yields the familiar uncapped guessing exponent, which fails for some bases above three. Finite enumeration and an independent Lean proof confirm that equal digits in one coordinate cannot be discarded prematurely.

Independent reviews reconstructed the fair walk and the subcritical optimization, checked the biased case, and tested the full-street posterior argument. One correction concerned the inner signal density in the confidence proof. Its difference from the rescaled potential is bounded by the **square** of the scale-to-cutoff ratio, as the omitted kernel bound must also be multiplied by the density prefactor. This is a bounded factor on the fixed inner scale and does not change the rate. In the row proof, requiring the reports inside a smaller common box makes the overlap exact. These are internal reviews.

Comparing every possible candidate using the original growing-window estimate fails when the physical error is of order one. A useful replacement is to count conditional total variation only on the part of each rate law that can matter, with all larger rates represented by a single absent symbol. This controls the product posterior after granting $O(\log\log L)$ extra rows when needed. On the unusually informative marks the true coarse prefix can almost always be reconstructed. An endpoint estimate for the walk controls the loss from withdrawing the grant. To control overflow of a small list, compare the chance of at least one true small rate to the chance of at least two in the product law. This avoids multiplying a TV error by the square of the number of cars. The [alternative list proof](street-lists.md) uses localization and support lengths instead. [The informative-side comparison](unrestricted.md) gives an independent uniform estimate.

## Limits and highest-value next question

The conditional history target is the distribution of times after a specified cutoff, given the true layout. The history score measures the accuracy of a proposed distribution from the noisy layout. It does not claim the realized times can be predicted exactly. The relative subcritical exponential rates require the Poisson model or a sufficient approximation regime on the street. The critical and onset formulas now allow arbitrary growth with the effective count. All these results use $B>3$, independent bits with fixed bias, exact real reports, original spatial order and independent errors added after parking. Universality outside this family remains open.

The most informative next test is to add **rounding after** the singular displacement, with a mesh comparable to the narrowest openings. The deterministic row argument explains why a small loss of precision could matter despite the large scale of the disturbance. Does the critical list coefficient survive, and does the history coefficient depend on the position of the rounding grid? The earlier pixel and additive analyses address the individual operations. Their composition would test the boundary between the geometric separation argument and the information-based decision law.
