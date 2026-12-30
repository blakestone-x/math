# Exact Ohba blocker endpoints for clique joins of K(3,b)

The integral one-unit gap in Section 9 of Khamseh–Salmani Safarpour, [arXiv:2612.46422v1](https://arxiv.org/abs/2612.46422), is closed for every integer t≥0:
`κ_t = 1 + (t+2) ceil((t+2)/2)`.

Consequently, the join of K_t and K_(3,b) is (t+2)-choosable exactly when b≤(t+2) ceil((t+2)/2). The threshold Ohba number τ0(3,b) is min{k≥2: k ceil(k/2)≥b}−2.

* Even k=t+2: the fractional and integral minima coincide at f(k)+1.
* Odd k≥5: every fractional blocker number strictly exceeds f(k), sufficient for the integral endpoint. The exact fractional minimum is not claimed.
* k=3: an exhaustive finite exact certificate excludes every six-blocker cover. k=2 and the extremal upper assignment are source prior.

The main proof is analytic apart from k=3. It relies substantially on the source's SDR and compression lemmas, dense packing theorem and explicit local SPC packing construction, transfer theorem and upper assignment. The older construction of Cano et al. ([arXiv:2403.06291v3](https://arxiv.org/abs/2403.06291), [journal DOI](https://doi.org/10.1007/s00373-026-03039-3)) is credited. This is a dependent advance on those results, not an independent reproof of them.

## Reproduction

Run `node k3-checker.js` with a current Node.js version. The checker uses exact integer and BigInt masks, no floating arithmetic. It covers 1,291 canonical list-assignment fixtures and reports zero covers with at most six blockers. See VERIFICATION.md for checks and scope.

No extension to arbitrary first bipartition size, generalized Ohba parameters, exact odd fractional endpoint, or external acceptance is asserted. Prior-art searches did not locate a matching full endpoint, but cannot prove exhaustive novelty.


[Compiled manuscript](manuscript.pdf). Run `node independent-k3-checker.js` for independent memoized replay.
