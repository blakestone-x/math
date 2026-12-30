# Unregularized graded Schrödinger–Föllmer sampling for polynomial boundary orders

[Kaneko–Nakano arXiv:2611.02542v1](https://arxiv.org/abs/2611.02542v1) §5 asks for other schemes; mixture regularization fails for β≤1/2 and gives slower upper rates for β≤1.

Exact-drift Euler with quadratic time grid t_i=T[1−(1−i/n)^2] gives path/terminal KL O(1/n), TV O(n^-1/2) for **every β>0** in the source assumptions, without any target mixture or smoothing. Natural modified assumptions permit discontinuous β=0 (uniform bounded C² domain) and integrable boundary blowup −1<β<0 with graded exponent m>2/(1+β). Core proof: no terminal score required for the tilted drift martingale; restriction entropy increases to terminal; boundary heat Fisher split and weighted Stieltjes cost. No optimality or lower bound, no Monte Carlo drift-estimation guarantee.

[PDF](manuscript.pdf) | [LaTeX](manuscript.tex) | [Verification](VERIFICATION.md)

Prior uniform positive smooth SF results and Ren–He–Ouyang graded cutoff grid credited. No first generic grid claim. Source-specific upper rate priority provisional, no external peer review or Lean proof.



[Universal regularity-agnostic grid under logarithmic Hellinger regularity](UniversalGridLogHellinger/README.md): much broader finite-second-moment targets and log³ Fourier square-root moment, same upper rate without exponent input or compact support.


[Exact Fisher constants on Lipschitz domains](ExactFisherConstantsLipschitzDomains/README.md): same source constants under uniform distance/gradient boundary assumptions, classical Minkowski content credited.
