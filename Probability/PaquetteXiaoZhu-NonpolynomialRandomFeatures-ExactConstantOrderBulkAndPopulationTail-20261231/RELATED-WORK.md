# Source and exact dependency

This is a dependent strengthening of Blake Stone, *The logarithmic bulk spectral law of nonpolynomial random features under power-law Gaussian covariance* (31 December 2026), whose exact frozen MD has SHA256 2c667f2f5427555bf17e9f95e1a45639b3ac80767a3545ce0666b5640982d155. The companion's Gaussian angular separation, constant-order lower bound, Hermite normalization and explicit ReLU/Heaviside energy tails are direct prerequisites.

- Elliot Paquette, Ke Liang Xiao and Yizhe Zhu, [Power-Law Spectrum of the Random Feature Model](https://arxiv.org/abs/2603.14578v2), November 19, 2026. Theorem 2.3 covers polynomial activations; §2.1, Open Question 1 and Appendix H concern nonpolynomial activations and the finite-width numerical high-Hermite floor.
- Zhichao Wang and Yizhe Zhu, [Deformed semicircle law and concentration of nonlinear random matrices for ultra-wide neural networks](https://doi.org/10.1214/23-AAP2010), Ann. Appl. Probab. 34(2), 1896–1947 (2024), §1.3 and §6 provide related Hermite-based extreme-eigenvalue methodology.

The strengthening is the matching constant-order finite-width bulk and deterministic population trace tail, including countably infinite input covariance, via a dyadic Hermite profile rank bound of exp(O(K^{1/α})). Standard Hermite/Mehler and angular lower bounds are credited. No individual population head or least-eigenvalue rate, fixed multiplicative limiting constant, fixed finite input-dimension asymptotic, or training scaling law is asserted.
