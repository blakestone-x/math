# A finite vertex-penalized quotient for very weak communication

When the minimum interblock edge scale rho = (N epsilon)^(-1/theta) is comparable to or larger than log N, dense finite-block first-passage percolation reduces to a finite random type graph. The actual geodesic uses exactly the minimum cross edges of the type route that minimizes crossing weight plus one logarithmic penalty per visited block. The route penalty matters at the critical ratio rho/log N -> kappa > 0 and vanishes on the leading scale when kappa is infinite.

After subtracting the finite random crossing cost and the visited-block logarithmic centers, passage fluctuations are a sum of independent mean-field limits, with an independent Gaussian hopcount. The internal paths have a full conditional Markov-path approximation.

- [Five-page manuscript](manuscript.pdf) · [LaTeX](manuscript.tex)
- [Positive communication parent](https://github.com/blakestone-x/math/tree/db812106b8f6e37c46566aaeb8a7d034a8eeecd1/Probability/DeyKim-FPP-ClosingSpectralGap-FiniteBlock-CriticalTypeBridge-20261231) · [Rare crossing companion](https://github.com/blakestone-x/math/tree/e00236c83bfc3a143ca91daec39830921daf0354/Probability/DeyKim-FPP-VanishingCommunication-PolynomialRareTypeJump-20261231)
- Scope: finite dense reversible blocks, kappa in (0,infinity], all fixed Weibull exponents, limiting communicating endpoint types or same block.
