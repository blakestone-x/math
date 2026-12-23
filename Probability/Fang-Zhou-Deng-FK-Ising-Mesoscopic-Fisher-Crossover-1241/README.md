# Mesoscopic cluster-density crossover in complete-graph FK Ising

Blake Stone, 23 December 2026.

For every integer sequence k→∞, k=o(n^(2/3)), throughout the complete-graph FK Ising critical window, the expected cluster density satisfies

```
E N_k/n ~ k^(-5/2) F_theta(k/sqrt(n))/sqrt(2 pi),
F_theta(x) = Z_theta^(-1) integral exp(theta*w^2/2 - w^4/12 - x*w^2/2) dw.
```

The same law holds after removing one largest cluster. The small-cluster Fisher exponent 5/2 and amplitude agree with earlier predictions; the exact crossover at sqrt(n) leads instead to n^(1/4)/(Z_theta k^3) above this scale and below n^(2/3). This matches the intermediate-scale mechanism in the companion reduced-susceptibility theorem and is not a direct result for the separately conditioned Ising sector of Fig. 5 in Fang–Zhou–Deng.

The full TeX proof and PDF are included. Reproduce with two pdflatex runs. SHA256SUMS pins all files. Both independent internal reviewers passed the exact final manuscript; this is not external peer review or a formal verification certificate.
