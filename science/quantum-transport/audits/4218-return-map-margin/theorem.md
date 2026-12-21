# Explicit margins for a finite return-map audit

This is a mathematical acceptance specification for the proposed [chaotic current construction](../../2026-12-20-dynamics/chaos.md), not a physical circuit, finite parameter set, or experimental result. The starting hypotheses are a finite model with a locally invariant attracting graph, real analytic physical flow and current as in the draft, and an injective Poincaré map on its current-marker section extending as a local diffeomorphism past \(\mathcal N\). A value/derivative estimate below does not establish these starting properties.

Use the reference map (2) in that paper, \(\lambda=1/(128k^5)\), \(k\ge2\), and the paper's \((\theta,w)\) coordinates with the product max norm (Euclidean norm on the complex \(Y\) coordinate). Suppose the candidate map differs from the reference by at most
\[
 \epsilon_k=\frac1{8k^3}
\]
in each value block and each first derivative block, uniformly on \(\mathcal N\) (angular differences taken in a common periodic lift). This suffices for strict trapping, the angular guard (3) and the stronger stable derivative sum \(<k^{-3}\) used for the five-sample argument.

Indeed write \(L=k\lambda/(1-\lambda)=k/(128k^5-1)\le1/(127k^4)\). The target angular error and both its derivative norms are \(\le L\), and \(\|\partial_\theta g\|\le\max(L,3\lambda/2)\); adding \(\epsilon_k\) makes all four terms smaller than \(1/40\), even at \(k=2\). The stable derivative sum after perturbation is bounded by
\[
 \max(L,3\lambda/2)+\max(\lambda,k^{-4})+2\epsilon_k
 \le \frac{1+1/127}{k^4}+\frac1{4k^3}<k^{-3}.
\]
It follows in particular that the stable block norm is less than \(1/2\). Reference outputs have radial margin \(1/2-\lambda\), \(Y\)-disk margin \(1-3\lambda/2\), and clock-radius margin at least \(15/64\) relative to their respective boundaries. The value perturbation has norm at most \(1/64\), so all margins stay positive.

The paper also needs reliable phase identification in the **exact** current readout. Require on the section that the two calibrated values at the prescribed delays be within Euclidean error \(1/(1000k)\) of \((\cos\theta,\sin\theta)\), and separately check threshold isolation, direction and uniform transversality of the current marker. The angular error is \(<1/(100k)\): in a frame where the target is \((1,0)\), the observed real part exceeds \(1-1/(1000k)\), so the angle is at most the arctangent of the ratio of that error to this lower bound. Together these checks suffice for the solenoid and analytic exact-sampling arguments of the draft. A noisy-observation guarantee requires a quantitative separation of the **whole** compact attractor's sampled signals at the desired state resolution and is not implied by these inequalities.

For \(k=2\), the return tolerance is \(1/64\) in the stated normalized coordinates, with delayed-readout vector error at most \(1/2000\). What remains is to produce a finite physical parameter list, validate the attracting graph and current-defined return numerically with rigorous enclosure, and give the band/contact and current/noise scales in physical units. No device validation, novelty priority, or external peer review is implied.
