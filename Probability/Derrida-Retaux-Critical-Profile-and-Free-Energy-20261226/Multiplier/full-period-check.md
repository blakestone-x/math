# Lattice radius test across the full phase

26 December 2026. I tested the proposed limits for fixed positive spacing and rational deduction transform. I found no counterexample. Here is a derivation that handles tangential approaches to a level and supplies the two uniformity steps.

Write \(P(v)=\sum_{j\ge\ell}p_j v^j,\ \mathcal R(z)=P(z/(d+z))\), viewed as a reduced rational function. It has value one at infinity and a zero of order \(\ell\) at zero. In particular it has at least one nonzero pole. Write \(\mathcal S\) for all nonzero zeros and poles, \(r_m(t)\) for the time Taylor radius in the normalized phase of large.tex, and \(n=\lfloor t_0\rfloor,\ \phi_m=t_0-n\to\phi\). Work with a subsequence having real representatives converging to \(\phi\in[0,1]\). If the phase converges only modulo one, the two endpoints give the same formulas by the shift rule. We have
\[
             q^{-n}\log\lambda\to G(\phi)=b>0.
\]
Let \(W\) be the escape potential in lattice-upgrade.tex. Then uniformly on the real axis the proposed limit is
\[
 r_m(t)\longrightarrow
 \operatorname{dist}\big(t,\{z: W(z)=q^k b
                              \text{ for some } k\in\mathbb Z\}\big).
\]
At the finer scale, locally uniformly for real \(y\),
\[
 M r_m(t_0+y/M)\longrightarrow
 \operatorname{dist}\big(y,\{v\in\mathbb C:
                        e^{\alpha_\phi v}\in\mathcal S\}\big).
\]
In particular \(M\min r_m\to \min_{p\in\mathcal S}|\arg p|/\alpha_\phi\) with principal arguments.

## 1. An estimate up to the first macroscopic state

For the \(m\)-dependent normalized trajectory write \(x_j=X_m(t+j)\). Continue these as complex states by the recurrence only up to any first event. Their conditional means are \(d+\beta+x_j/\lambda\). At finite indices \(j\) on compact complex time disks they converge to \(X_\infty(t+j)\), by the uniform trial construction and the finite map convergence \(\Phi_m(x)=m\mathcal R(\beta+x/\lambda)\to(1+x/\ell)^\ell\) on bounded complex sets. In detail \(\lambda\beta\to\ell\), \(m/\lambda^\ell\to d^\ell/(p_\ell\ell^\ell)\), so the analytic expansion of \(\mathcal R\) at zero gives uniform complex convergence. The real normalization \(t_m(1)=0\) requires a convergent additive correction by strict monotonicity and compact convergence of the trial states. At sufficiently early negative indices the trial estimates are uniform and the states avoid the events. On compact subsets where \(W>0\), finite limiting states cannot have \(Y_\infty=0\) or \(1+X_\infty/\ell=0\), since either would make the future bounded. Thus no early event occurs there for all sufficiently large \(m\).

For large \(R\) and small \(\epsilon>0\), on \(R\le |x|\le\epsilon\lambda\),
\[
              c |x|^\ell\le|\Phi_m(x)|\le C|x|^\ell.
\]
This follows from the zero of order \(\ell\) at zero and bounded \(\lambda\beta\), uniformly in the argument of \(x\). If also \(|x_{j-1}/x_j|\le1/4\), use
\[
        x_{j+1}=x_j+(x_j-x_{j-1})\Phi_m(x_j)
\]
to obtain \(|x_{j+1}|\ge4|x_j|\) and
\(\log|x_{j+1}|=q\log|x_j|+O(1)\). This step has no zero or pole hit.

On any compact disk \(K\) in \(\{W>0\}\), the limiting history at all sufficiently large fixed \(J\) has \(|X_\infty(t+J)|\) arbitrarily large and predecessor ratio arbitrarily small, uniformly by the log estimate for the potential at \(J\) and \(J-1\). Thus the induction can start uniformly at \(J\). It gives
\[
 \sup_K\left|q^{-j}\log |x_j|-W(t)\right|
          \le C q^{-J}+o_m(1)
\]
up to and including the first step that crosses \(\epsilon\lambda\), when the argument for the following update might already be singular. The truncation constant is independent of \(J\). In particular if \(l=n-k\) and \(\max_K W<q^{k+1}b\) with strict gap, first take \(J\) large compared to this gap and then \(m\) large. No earlier step through \(l-1\) can reach \(\epsilon\lambda\), because even at that endpoint its upper log bound lies below \((1-\delta)\log\lambda\). Thus \(x_l\) is holomorphic and zero-free on \(K\), and \(q^{-l}\log|x_l|\to W\) uniformly by letting \(J\to\infty\). This uses the update through the addition giving \(x_l\), without evaluating \(\Phi_m(x_l)\).

## 2. The macroscopic radius

For a compact disk \(K\) in \(q^k b<W<q^{k+1}b\), the estimate gives \(|x_{n-k}|/\lambda\to\infty\) uniformly. Since \(\mathcal R\to1\) at infinity, all later steps grow by a factor at least \(m/3\) for large \(m\), preserving the predecessor bound and precluding any event. Every closed disk at a real center off the levels, of radius strictly below the distance to their union, lies in one gap. Reaching \(W=0\) would require crossing a positive level. This gives the lower bound.

Conversely fix \(W(t_*)=q^k b\). Use an arbitrarily small closed disk around \(t_*\) inside \(0<W<q^{k+1}b\). The potential is nonconstant harmonic there. Local constancy would force that constant throughout the positive component, impossible by continuity at its boundary or by the shift for the entire plane. Both strict sides occur on open subsets. Thus \(x_{n-k}/\lambda\to0\) on the lower side and its modulus tends to infinity on the upper side. If some nonzero pole \(p\) were avoided by \(\beta+x_{n-k}/\lambda\) along a subsequence, then \(x_{n-k}/(\lambda(p-\beta))\) would omit zero and one. Montel gives a meromorphic subsequential limit or the constant infinity, incompatible with the two open-set limits. Hence events approach every point of every level. This establishes the upper bound. All distances are one-periodic and 1-Lipschitz, so convergence is uniform in real time. Closedness of the level union is unnecessary.

## 3. The scale of the least radius

On a fixed disk near \(\phi\) where \(0<W<qb\), \(x_n\) is holomorphic and zero-free and \(\Re(q^{-n}\log x_n)\to W\) uniformly. Interior gradient estimates for harmonic functions give locally uniform convergence of the holomorphic logarithmic derivatives to the derivative of the local extension of \(G\). Since \(q^n/M\to1/(\ell G(\phi))\) and \(x_n(\phi_m)=\lambda\), integration along straight segments gives for all complex \(h\to0\)
\[
          \log(x_n(\phi_m+h)/\lambda)
                      =M h\big(\alpha_\phi+o(1)\big),
\]
with the branch zero at \(h=0\). Thus \(\beta+x_n(\phi_m+v/M)/\lambda\to e^{\alpha_\phi v}\) locally uniformly on the \(v\)-plane.

At any \(v\) mapping to a nonzero zero or pole, Hurwitz gives actual hits nearby. On compact sets avoiding this preimage, \(x_n/\lambda\) and \(\mathcal R(\beta+x_n/\lambda)\) stay away from zero and infinity. Since the predecessor ratio tends uniformly to zero, \(|x_{n+1}|/\lambda\to\infty\) and all later steps are regular. The two implications give local distances, uniformly on compact real intervals by the Lipschitz inequality.

For the global minimum one must test sequences with \(M|\Re h|\to\infty\) and \(M|\Im h|\) bounded. Any event approaching the real line has real part tending modulo one to the unique real crossing \(\phi\), by the macroscopic result and strict monotonicity of \(G\). Translate to \(\phi_m+h\), \(h\to0\). The logarithm estimate gives \(|x_n|/\lambda\to\infty\) or \(|x_n|/\lambda\to0\) along a subsequence with fixed sign of \(\Re h\). The first case escapes directly. In the second case \(\log|x_n|\sim\log\lambda\) since \(M|h|=o(M)\). The annulus estimate applies once more, giving \(\log|x_{n+1}|\sim q\log\lambda\), again escaping. Thus every event with bounded scaled imaginary part has bounded scaled displacement from the crossing. Approximating the distance infimum by events to within \(o(1/M)\) proves the minimum formula. The set \(\mathcal S\) is finite, nonempty and avoids the positive real ray, so the limiting constant is strictly positive.

## 4. Local counting limit and pole multiplicity

For each fixed \(p\in\mathcal S\), define
\[
   H_m(t)=q^{-n}\log|x_n(t)-\lambda(p-\beta)|
\]
on the open region \(0<W<qb\). More precisely, on any given compact subset these functions are defined and subharmonic in a neighborhood for all sufficiently large \(m\) by Section 1. The additive normalization by \(\lambda\) is immaterial for Laplacians. The functions are locally bounded above for large \(m\) by \(\max(W,b)+o(1)\). On each of the two strict sides \(W<b\) and \(W>b\), the larger of the two moduli dominates exponentially on compact subsets, giving local uniform convergence to \(\max(W,b)\). The level \(W=b\) has planar measure zero since \(W\) is a nonconstant harmonic function on every sufficiently small disk in this region. By subharmonic compactness, every subsequence has a further subsequence converging locally in \(L^1\). Collapse to minus infinity on any disk is excluded by the values on an open strict side. The almost-everywhere identification forces convergence of the original sequence in \(L^1_{\rm loc}\).

The identity \(\Delta\log |f|=2\pi\sum \operatorname{ord}_z(f)\delta_z\) for nonzero holomorphic \(f\) thus gives the distributional limit of the normalized counting measures, namely \((2\pi)^{-1}\Delta\max(W,b)\). Their positivity promotes it to vague convergence by compact cutoff bounds and approximation of continuous test functions. These are first hits since the earlier history is regular and has nonvanishing ordinary mean locally on the region. The proof applies as well to other positive components if one wishes to count all hits in the indicated open set. The potential cannot be locally constant there, as noted above.

If \(p\) is a pole of order \(d_p\) and the local hit has order \(j\), the ordinary mean at index \(n\) has a pole of order \(jd_p\), since its preceding value is regular and nonzero. Then the next conditional mean tends to infinity, and the complex escape estimates give a holomorphic energy on a punctured neighborhood. The remaining product of normalized multipliers tends to one as the ordinary mean diverges, by the uniform \(O(1/|s|)\) estimate at infinity and geometric growth. Hence that product extends holomorphically with value one. The local escaping energy has exactly the same pole order \(jd_p\). This statement does not assume that the escaping component of the original real-energy germ contains every such punctured neighborhood.

## 5. Direct check of the submitted lattice-radius and hit-density proofs

I subsequently examined scratch/lattice-radius.tex at SHA-256 02fe7887154ce6560d9d28065da44ceaa52e5f18daa1253c1ce9e2597a406b01, the version extended to meromorphic generating functions in the manuscript, and hit-density.tex. I found no substantive gap. The manuscript uses a local holomorphic logarithm with a small imaginary normalization and Rouché in place of the Montel argument above. The disk can be enlarged slightly because of the strict upper cutoff. Hence a branch exists, and a lower bound on \(|x_k|\) excludes zeros there. Taking the branch at the center with imaginary part bounded by \(\pi q^{-k}\) is always possible. Convergence of real parts gives compact convergence of its derivative by harmonic gradient estimates, and the normalization fixes the constant. The limiting logarithm is nonconstant, so Rouché on sufficiently small circles applies even at a critical point with multiplicity greater than one. Restricting the positive level union to the component of the real axis leaves the real distance unchanged since a crossing of its boundary must pass through smaller positive levels.

For the meromorphic extension the only additional target accumulation possible is \(-d\), which belongs to the singular set whenever this occurs. The cost transform is regular at one because it is meromorphic and has limit one there from the physical real side. Therefore the composed transform is regular at infinity. Its isolated zero at zero and positive real values ensure that the enlarged set of nonzero zeros and singularities is compact and is disjoint from the nonnegative real ray. In particular the least angle is attained and positive. The estimate for \(A\) when \(|x_N|/\lambda\to0\) and \(|x_N|\to\infty\) uses its fixed zero order at the origin. This estimate continues to hold outside the strict power cutoff used earlier, as its proof needs only \(\beta+x_N/\lambda\to0\) and \(\lambda\beta=O(1)\). This checks the tangential argument in the final part of lattice-radius.tex.

The general-index transfer in hit-density.tex has \(q^{-k}\log\lambda\to q^jG(\phi)\) with \(k=N-j\), agreeing with the first-index calculation above. At a regular point of the potential level the jump of the normal derivative of \(\max(W,a)\) is \(|\nabla W|\). An isolated critical point has a finite local system of arcs in the coordinate supplied by a primitive of the harmonic gradient. The omitted circle has length tending to zero and both the function and its one-sided derivatives remain bounded, so it carries no extra mass. The assertions about isolated poles and regular zeros use only first encounters with nonzero preceding means. They are properly stated locally.

I also checked two-limits.tex. In the second order of limits, translating the Fourier contour vertically is valid on every closed, strictly smaller strip by the exponential tails at both real ends. A better positive-frequency root rate would give a wider holomorphic strip by conjugation symmetry and Fourier inversion. The exponential substitution is locally invertible at each nonzero singular target and the wider strip minus its countable preimages is connected, so this would remove a genuine singularity. For a finite law there is one nearest lower pole, of order the greatest lattice cost in units of \(d\). Moving the contour to imaginary part \(-2\pi/\alpha_\phi\) gives a nonzero polynomial leading coefficient of degree one less than that order, with the next horizontal integral exponentially smaller. The example with mass shared equally between \(d\) and \(3d\) gives angles \(3\pi/4\) for the nearest zeros and \(\pi\) for the pole. This confirms the strictly different exponential rates.
