# Spectral infinite divisibility and directional drift for Brownian exit from an interval

**Status:** Complete analytical proof with two independent mathematical reviews. No external peer-review, formal-proof or numerical-validation claim.

## Results

For $X_t=x+\mu t+W_t$ started at $x\in(0,1)$ and unconditional first exit time $T$ from $(0,1)$:

- An exact infinite-divisibility criterion in terms of all zeros of $\sin((1-x)z)+e^\mu\sin(xz)$, including complex zeros, repeated zeros and cancellations with the real Dirichlet rates. When the criterion holds, the Lévy density is the explicit spectral-exponential difference divided by time.
- Infinite divisibility for drift toward the nearer endpoint (including zero drift), and for every drift at the midpoint.
- Non-infinite-divisibility for all sufficiently strong drifts toward the farther endpoint at every fixed nonsymmetric starting point. Explicit example: $x=1/3,\mu=4$.
- For moving initial position $x=\eta/\mu$, fixed $\eta>0$, $\mu\to+\infty$, the limit of $\mu T$ is Bernoulli with success probability $1-e^{-2\eta}$, in distribution and every positive moment. Non-infinite-divisibility follows eventually in this regime.

## Attribution and scope

[Di Nardo–D'Onofrio–Lanteri, arXiv:2612.31176v1](https://arxiv.org/abs/2612.31176v1) already give the exit-transform and arbitrary-order moment/cumulant methods for one- and two-boundary cases. Classical Brownian and GBM scaling transforms, one-sided and endpoint-conditioned hitting-time decompositions (Kent; Lin), midpoint and hyperbolic-function laws (Pitman–Yor; Steutel–van Harn) are prior.

The contribution is the unconditional two-sided exit law spectral criterion and its directional and moving-boundary implications. It is not a finite positivity decision method, a closed intermediate drift threshold, a universal self-decomposability theorem or a general diffusion classification. Nothing here contradicts the source's moment results.

- `manuscript.tex` — complete proof and bibliography.
- `VERIFICATION.md` — independent mathematical review summary.

The proof is analytical and uses no numerical root finding.


[Compiled manuscript](manuscript.pdf).