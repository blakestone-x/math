# Independent cold audit, Janson Problem 21.2 finite-variance degree process

December 23, 2026. Read exact 16,048-byte original proof manuscript. PASS, complete symbolic proof. No external peer review.

Primary source arXiv:1112.0510v1 p135 Problem20.2 (published 21.2) asks whether the joint CLT, all moments and bounded-error estimates (20.5)–(20.9) extend to critical finite variance alone, infinite variance, and subcritical. Candidate answers first regime only. Janson arXiv:1312.1211 Example2.2 explicitly derives finite-var joint weak CLT and covariance (2.6) via Section8; credit covariance as prior, as candidate already does. Strong O(1) remainder source exactly (20.9).

Reconstruction:
- LLT upper/lower on lattice and cyclic rotation ensure exact bridge count law. Characteristic inversion on maximal span interval valid because support lies −1+hZ, event admissible. Perturbed characteristic function with bounded H obeys 1−|ψ|²≥(1−|φ|²)/2−C/n by independent copy cosine inequality; Gaussian domination near zero, exponential outside. Covariance equals conditional Gaussian projection. Centering at n p consistent.
- Finite variance yields sum sqrt(p_j)<∞ via j²p_j and j^−2 Cauchy–Schwarz. Empirical ℓ¹ norm expectation bound, bounded differences (2/√m per coordinate replacement) give subGaussian. Split into iid halves then condition; event ratio bounded since at least constant fraction of observations outside any half. Thus uniform ℓ¹ tails and norm concentration, finite coordinate CLT plus tail tightness ∴ ℓ¹ Gaussian convergence. Constructed Gaussian sums converge L²/absolute as stated; covariance direct. Polynomial-growth continuous expectations uniformly integrable by norm tail. No unjustified moment conditions.
- Distribution (3) normalizes and has mean exactly one; p0,p1 and every p_j≥2 positive. Riemann-sum characteristic expansion subtracts analytic second order, integrable singularity u^{2−α} near0, u^{1−α} at∞ (2<α<3), strict real positive and imaginary negative coefficients.
- Exact R1 Fourier difference leading iθ t; real integral equals −θ∫t Im(φ^{n−1}), dominated by n|Im φ||φ|^{n−2}; rescale gives coefficient −θ bIα A_{α+1}, power n^{−α/2} integral, denominator Ω(n^−1/2). Mean correction n^{(3−α)/2}; sign nonzero at d≠1.
- R2−2R1+1 exact square in Fourier, leading −θ²t²; cubic absolute error O(n^−2)=o(n^{−(1+α)/2}). Fractional real expansions by telescoping φ^m−g^m, dominated polynomial Gaussian; factor e^{it} after scaling n^{α/2−1} incurs O(n^{(α−3)/2})→0. Quotient second correction −θ² b Rα Cov(X²,|X|^α)n^{−α/2}; positive covariance by strict monotonicity. (R1−1)²=O(n^{1−α})=o(n^−α/2). Other exact variance bracket n-error O(n^{(3−α)/2}) smaller than n^{2−α/2}. Correct signs/exponents/constants and strict negative variance correction.
- Thus all finite-var normalized moments positive and O(1) mean/variance remainder false; no infinite-var or subcritical claim.

No logical gap found.
