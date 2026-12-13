# Independent audit: the sampling frontier on an asymptotic lattice

**PASS.** Internal mathematical review, not a formal proof or external peer review. Scope: one positive limiting mesh $p$, with arbitrary cumulative drift, and the specified scale $s_n\sim S(n)$; no equality on every cell is asserted.

SHA-256 checked:

* theorem b229152fb083b02de21e77ea099e48fd72991fcc036e5298b19512841b32c595
* verify.py 9471a0177d2951a9b216dd61a06c3edcd432a707bef593b38d5d93d8c5518b29
* replay.txt e08dbafc721d83f63d028392a770514662d4ed8b9d634bb0099a931b59c17a19; isolated python3 -IB verify.py produced the same digest.
* 1885 input previously independently checked: db2e55f6c6798cc77d89b893bc4da0c36158df65f2aaf3dbe3fc982bb88fc8b0.

## Straightening and folding

The piecewise affine straightener has late slopes uniformly approaching one; its global displacement need not be bounded. Therefore its ratio to the identity tends to one, its pushforward preserves intensity and uniform unit-interval bounds, and its effect on every fixed-window convolution tends uniformly to zero. The two tails are controlled using the eventual bi-Lipschitz bound and Gaussian summability. This works in reverse, including for a periodic measure with atoms on cell boundaries. Folding uses the half-open convention, so each atom is counted exactly once. Summing the omitted translates and omitted cells costs $O(1)$ before averaging, uniformly up to both cell endpoints. The weak compactness step gives the lower bound for every pair of limsups, and the periodically repeated measure with the inverse straightener gives the reverse inequality for the optimization. The upper region and realization of all intermediate pairs use the line result 1885, not an unjustified claim that every attainable pair is periodic.

## Two walk certificates and signs

The norm loss $2a\min g_p$ is positive for interior radii; the initial step is counted even for the start at zero. The resolvent equation gives $\rho_a=\alpha_a\eta_a+1_{S_a}(g_p*\rho_a)\,dx$ and $\nu_a=\delta_0+1_{S_a}(g_p*\nu_a)\,dx$. Thus in the two second derivatives the only negative atoms are respectively the two edge charges and the center charge. Reflection and affinity give constant values on the closed plateau. The primal rises strictly from the center to the edges by positive curvature and zero center slope. The dual has zero slope at the right edge because there is no dual atom there; integrating the strictly positive hole curvature backwards gives negative slope on $(0,a)$ and a strict minimum on the plateau. No analogous strictness is required of the checker on its discrete cycles.

The convolution identity and the mass of the center atom give $M\min v_a\le u_\rho(0)+\nu_a(S_a)\max u_\rho$, with both inequalities tight at the candidate. At its sampled level every optimizer must be supported on $S_a$ and have constant potential equal to the same peak on that set, by the everywhere-positive density of the first retained step. The difference of two candidates therefore has energy zero. The Fourier coefficients are positive at every frequency including zero, with factor $1/p$ in the circle inversion using unnormalized length. Hence the measures coincide. The cases of midpoint atom and constant density at the two ends follow from strict convexity between cusps and the mean, respectively.

The resolvent is operator-norm continuous in the interior; the moving initial atoms themselves need only weak continuity because the first convolution is variation-continuous. All limiting measures as the hole fills or vanishes are forced by support or by constant potential. Distinct supports preclude repeated sampled levels. Strict decrease of the dual plateau mass follows from coupling surviving paths and strict first-step loss. The supporting-line inequalities then squeeze each secant slope to $-1/\nu_a(S_a)$, with the asserted endpoint signs and strict convexity.

## Constants and rigidity

For a small hole, $g_p*\rho_a=\gamma+o(1)$ uniformly. Integrating twice in the hole gives height over trough $\gamma a^2/2+o(a^2)$ and height over mean $2\gamma a^3/(3p)+o(a^3)$, yielding the factor $4\sqrt2/(3p\sqrt\gamma)$. At the other end the two starting atoms carry all but $O(b)$ mass with $b=p/2-a$. Taylor expansion at the smooth minimum gives $q-\ell\sim M g_p(p/2)b^2/2$; the derivative drop one at the cusp gives the peak loss $Mb/2+o(b)$, yielding $\sqrt{M/(2g_p(p/2))}$.

Uniqueness forces the folded measures themselves to converge on the lower boundary. The truncated mixed and periodic self-energies are both $NMU+o(N)$ by the support condition, weak folding and summable boundary errors. The other self-energy is at most $NMU+o(N)$, sufficient by line positive definiteness. The Fourier multiplier lies in $[0,c/2]$ and is integrable, so inversion and Plancherel yield the stated signed-energy and squared-potential bounds for these compactly restricted measures. The uniform Lipschitz estimate then converts mean-square integral convergence to mean-square convergence of cell suprema, including maxima at cell endpoints. The profile error after straightening back is uniform on late windows by the full-sequence $o(1)$ and local distortion bounds. Deleting sparse growing blocks preserves intensity and recurrence of both extrema elsewhere, but forces arbitrarily deep isolated failures.

## Additional independent check

For a separate continuous analogue, replace the wrapped step density by the constant $1/p$ and use $K(t)=p-|t|/2+t^2/(2p)$ in centered circle coordinates. Direct integration gives the primal mass $\gamma a$ at each endpoint plus $\gamma\,dx$ on $S_a$, and the dual $\delta_0+dx/(2a)$ there (with its center atom at zero). The same second-derivative signs and the supporting-slope identity can then be checked by integrating quadratics over the actual intervals, not by discretizing the circle. Run python3 -IB independent.py. For 240 interior radius choices the test checks 13,680 paired potential evaluations and 5,280 supporting inequalities exactly. This is a non-Gaussian diagnostic, not a limiting argument. The contextual comparison to [Alfonsi and Schied](https://arxiv.org/abs/1201.2756) concerns a different energy problem and is not used as an input.
