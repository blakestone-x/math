# Verification

## Scope and independent review

Two independent nonauthor analytical reviews passed the complete theorem, including the arbitrary-cost addendum and the Polish-space extension. The first reviewer (research coordinator) independently reconstructed the canonical measure, Hellinger inequality under vague convergence, strict joint posterior equality, time averaging, spectral selection, and singular-mass regularization. The second reviewer (independent pure-math worker) checked all of these separately, including the initialization and all-time conclusion in the joint half-density ODE without assuming joint quasi-invariance.

Final exact manuscript fidelity is checked separately from proof review. No numerical simulation or formal proof assistant is claimed for this analytic result.

## Specific checks

- The positive exponential time kernel makes the saturated measure quasi-invariant; its singular input part need only have disjoint fixed-null-support translates almost everywhere, not a jointly absolutely continuous translate family.
- Vague spectral convergence implies distributional convergence of characteristic functions, not pointwise convergence when spectral mass escapes.
- The generator difference quotient gives the exact cost and its lower semicontinuity/convexity. The variance lower bound is measurement information monotonicity in this framework, not a new classical Fisher inequality.
- Laplace time convolution gives an equivalent, uniformly RN-bounded probability of finite directional cost, even when the original law is singular, and preserves ergodicity.
- Weighted trajectory occupations average exactly to the target phase law. Hilbert-valued Fourier Plancherel gives the exact average squared residual and expected centered spectrum independent of the quantum seed's energy distribution.
- The strict equality argument uses the joint saturation with marginal reference equal to the target; fiber norms remain positive under regularization. Equality of joint and marginal costs implies zero derivatives of normalized posterior half-densities; complete-group ergodicity then forces a deterministic target law.
- Joint tightness includes the general Polish case: tight barycenters imply tight random phase laws, and bounded expected spectral second moments imply tight random spectral laws.
- Equality in the characteristic-function disk forces full spectral equality for pure selected packets at finite cost.
- For arbitrary cost, Laplace smoothing, affinity lower concavity and weak upper semicontinuity, and dominated Fourier testing give the required vague spectral limit; no claim of characteristic convergence at singular mass.
- The two-point exact static-flow example shows why pure-state nonergodic mixture saturation is not universally valid under the stated axioms.

## Source and priority checks

Direct primary sources: Braunstein–Caves 1994 DOI10.1103/PhysRevLett.72.3439 (classical measurement Fisher inequality); Pollard arXiv:1107.3797v2 (conditional score and insufficiency caution); Velhinho 2017 DOI10.3390/math5030044 §8 (standard quasi-invariant half-density representation); Eswarathasan–Nonnenmacher 2017 DOI10.5802/aif.3137 (quasimode time averaging); OpenAI/math family 391 V immutable commit a2bbc6fd79ca59f967fa6599169d1e688ca75185 (source-relative energy/lifetime motivation). The recent quantum Fisher information work arXiv:2504.21306 concerns a distinct parameter-sensitivity problem.

Repository and targeted older/rolling-90-day queries did not identify the exact prescribed-law ergodic saturation theorem. Live review included math commit 170ea168d1d0bf64de103d6e2a99b5a04ef543aa and science commit 6a9067f98ef0a81d60eb4796bc5a69e84f62341b; the earlier orbital manuscript is explicitly credited. No absolute priority or external acceptance claim.

