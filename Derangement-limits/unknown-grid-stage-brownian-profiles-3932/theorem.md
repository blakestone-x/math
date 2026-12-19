# Stage Brownian motion and quantile bridges in bounded unknown-template grids

December 19, 2026 UTC. Independently internally audited. Use the model of [3930](https://github.com/blakestone-x/math/blob/c4326d4bfdff85fc569c2aef989743a3cf7ac636/Derangement-limits/unknown-bounded-grid-templates-3930/theorem.md): fixed stage count \(k\ge2\) and any finite allowed family of pin patterns of fixed maximum width \(M\), no original template supplied. Decode the canonical normalized record from a uniformly sampled distinct permutation of size \(n\); on undecoded outputs define its stage word by an arbitrary convention. A record gives a stage label to each value \(1,\ldots,n\). Write \(N_j(m)\) for the number of stage-\(j\) values at most \(m\).

Take the trimmed deterministic normalized-record automaton of 3930, expand every weighted token edge into a unique unit-edge path, and label each unit edge by the stage of its value offset in that token. Multiple edges are counted with multiplicity. Denote by \(A(\theta)\) its adjacency matrix, with each edge of stage \(j\) having weight \(\exp(\theta_j)\), let \(\lambda(\theta)\) be the Perron eigenvalue near \(\theta=0\), and put
\[
\mu=\nabla\log\lambda(0),\qquad \Sigma=\nabla^2\log\lambda(0).
\]
Each \(\mu_j>0\), \(\sum_j\mu_j=1\), and \(\ker\Sigma=\mathbb R{\bf1}\). As \(n\to\infty\), linearly interpolate the counts on their value mesh before centering:
\[
\left(\frac{N_j(\lfloor nt\rfloor)-nt\mu_j}{\sqrt n}\right)_{j=1}^k
\ \Rightarrow\ B(t)\quad\text{in }C([0,1],\mathbb R^k),
\qquad \operatorname{Cov}(B(s),B(t))=(s\wedge t)\Sigma .
\]
The fluctuations of stage endpoints are thus \(B_j(1)\), not conditioned to vanish individually.

A concrete permutation-geometric consequence is the centered position profile: for each stage \(j\) and \(y\in[0,1]\), put
\[
H_{j,n}(y)=\sum_{i<j}N_i(n)+N_j(\lfloor ny\rfloor)
\]
(with interpolation). This differs by at most \(M\) from the actual position of any stage-\(j\) value when evaluated at its rank fraction \(y\). Jointly in \(C\), the centered profile \(\{H_{j,n}(y)-n(\sum_{i<j}\mu_i+\mu_j y)\}/\sqrt n\) tends to \(\sum_{i<j}B_i(1)+B_j(y)\).

There is also a bridge statement in the inverse parametrization. Given \(N_j(n)>0\), define \(Q_{j,n}(u)\) at each grid point \(u=r/N_j(n)\), \(1\le r\le N_j(n)\), as the value at position \(r\) within that stage divided by \(n\). Set \(Q_{j,n}(0)=0\) and interpolate linearly. Jointly with the counts and stage sizes,
\[
\sqrt n\,(Q_{j,n}(u)-u)\ \Rightarrow\
-\frac{B_j(u)-uB_j(1)}{\mu_j};
\]
the resulting vector bridge field is jointly independent of all \(B_i(1)\). Values on rare undecoded outputs or empty stages may be assigned arbitrarily.

## Path coupling to a Markov chain

The trimmed unit adjacency \(A=A(0)\) has the unique primitive dominant component and simple eigenvalue \(\lambda\) of 3930's spectral companion. Write \(r,\ell\ge0\) for right/left eigenvectors with \(\ell^T r=1\), \(s\) for the start state and \(v\) for the accepting indicator. Thus
\[
A^m v=\lambda^m((\ell^T v)r+O(\rho^m)),\qquad
a_n=e_s^T A^n v=\lambda^n((\ell^Tv)r_s+O(\rho^n))
\]
entrywise, for some \(\rho<1\); \(r_s>0\), \(\ell^Tv>0\). This uses the strict spectral gap and absorbs any subdominant Jordan factors. Consider the Markov chain on states with \(r_x>0\), initialized at \(s\), in which each edge \(x\to y\) is taken with probability \(r_y/(\lambda r_x)\). Edges to zero-\(r\) states receive probability zero.

For an individual length-\(l\) edge path from \(s\) ending at \(x\), the two measures (prefix of a uniform accepted path of length \(n\), and Markov chain) give respectively \((A^{n-l}v)_x/a_n\) and \(\lambda^{-l}r_x/r_s\). Set \(m=n-l\). Sum the absolute difference using \(\sum_x(A^l)_{sx}=O(\lambda^l)\) and the expansions above, to get \(O(\rho^m+\rho^n)\) total variation, including states with \(r_x=0\). Every accepted path corresponds to a distinct normalized record and conversely because the base automaton is deterministic and intermediate paths retain token identity. Choose \(m=\lceil\log^2n\rceil\). The last \(m\) edge rewards, and their centering, affect the sup-norm of the rescaled process by \(O(m/\sqrt n)=o(1)\). One can couple the prefixes and then append respective conditional completions; no assertion that the full untruncated path has vanishing TV is needed.

## Additive chain limit, Hessian, and positive contrasts

On positive-\(r\) states the chain has the dominant component as its unique closed irreducible class: every positive-\(r\) state reaches that component (by the spectral decomposition or \((A^m r)_x=\lambda^m r_x\) and subdominant components), and no return from a strict successor can occur. A uniformly bounded-length route with positive probability from each transient state gives an exponentially decaying entrance-time tail. The stationary law on the dominant component is \(\pi_x=\ell_xr_x\); it is strictly positive there and sums to one. For reward \(f(e)=e_j\) on an edge of label \(j\), let \(\mu^*=\mathbb E_\pi f(e)\). On the irreducible class solve the finite-state vector Poisson equation \((I-P)h=\mathbb E[f(e)-\mu^*\mid X_0=\cdot]\) (the right hand side is stationary centered). The edge increments
\[
D_i=f(e_i)-\mu^*+h(X_i)-h(X_{i-1})
\]
are bounded martingale differences, and subtracting their cumulative sum from the original centered rewards leaves a bounded coboundary. Ergodicity gives convergence of the predictable covariance at time \(nt\), divided by \(n\), to \(t\,\mathbb E_\pi[D_1D_1^T]\), uniformly in \(t\) by boundedness and a finite time mesh. The martingale functional CLT (bounded increments give Lindeberg; use scalar projections or the vector theorem) yields Brownian motion from any class start. The exponentially tight entrance time before the class changes neither centering nor limit. 

For the equality with the analytic derivatives, restrict to the dominant component, where the edge-weighted matrix for the stationary chain at tilt \(\theta\) is diagonally similar to \(A_{\rm dom}(\theta)/\lambda\). The log-mgf per step is thus \(\log\lambda(\theta)-\log\lambda(0)\) plus \(O(1/N)\) in \(C^2\) near zero for \(N\) steps: use simple spectral analytic perturbation and an exponentially decaying complement on a small complex polydisc, followed by Cauchy differentiation. The same \(\lambda(\theta)\) remains dominant near zero since the zero-pattern SCC structure is fixed and there is a gap. The finite-time expectation per step is \(\mu^*\); its covariance per step converges to \(\mathbb E_\pi DD^T\) by martingale orthogonality and the bounded coboundary (the covariance error is \(O(N^{-1/2})\)). Consequently \(\mu=\mu^*\) and the diffusion matrix equals \(\Sigma\).

The accepting reset state \(d\) supplies cycles of equal length \(2M+1\): labels \(A_jA_1^{2M}\) and \(A_1^{2M+1}\), both from \(d\) back to \(d\). They are live since any active token can be concatenated at acceptance, and both cycles stay in the dominant component. Every label occurs on a positive-probability stationary edge of one of these cycles, giving \(\mu_j>0\). If a contrast \(a\in\mathbb R^k\) has \(a^T\Sigma a=0\), its martingale difference is zero on every such positive edge. Hence a cycle's total contrast equals its length times \(a\cdot\mu\) by telescoping. Subtract the two equal-length cycles to obtain \(a_j=a_1\) for each \(j\). Conversely the all-ones contrast has a deterministic unit reward on each step, so is in the kernel.

## Relation to the permutation

For a given normalized record, each stage's entries are ordered by successive disjoint value bands, with individual long blocks in decreasing order. A stage-\(j\) value's position in its own stage differs from its increasing stage-rank by at most the width of one band, at most \(M\). Adding all earlier stage sizes proves the position bound. The inverse profile differs uniformly by at most \(M/n\) from the ordinary quantile function for the stage-\(j\) empirical value distribution when defined on the same stage-rank grid: the within-block reversal only reassigns values from that band. The stage empirical CDF is \(N_j(\lfloor ny\rfloor)/N_j(n)\). By the joint Brownian convergence and \(\mu_j>0\),
\[
\sqrt n\left(\frac{N_j(\lfloor ny\rfloor)}{N_j(n)}-y\right)
\Rightarrow \frac{B_j(y)-yB_j(1)}{\mu_j}
\]
uniformly, using interpolation or the asymptotically bounded \(1/N_j(n)\) mesh in the CDF. For completeness write this CDF as \(F_n(y)=y+n^{-1/2}E_n(y)\). For its generalized inverse \(\widetilde Q_n\), \(\sup_u|\widetilde Q_n(u)-u|\le\sup_y|F_n(y)-y|+1/n\) with a harmless value-grid error, and its defining CDF error is at most \(1/N_j(n)\). Uniform stochastic equicontinuity of \(E_n\) gives \(\sup_u|E_n(\widetilde Q_n(u))-E_n(u)|=o_P(1)\), hence the desired negative bridge limit. This includes \(u=1\) (last stage rank) by the same inequality and \(u=0\) by convention. Matching on grid points, linear interpolation preserves the \(o_P(1)\) equivalence, since their mesh tends to zero and the limiting bridge is continuous. Cross-covariance of all bridges with all endpoint vectors vanishes because \(\operatorname{Cov}(B_j(u),B_i(1))=u\Sigma_{ji}\); joint Gaussianity gives independence. Finally, 3930's exponentially small total variation from normalized records to canonical decoded uniform outputs transfers every statement.

## Attribution and reproducibility

Terminal multivariate symbol-count statistics in primitive rational models are established in [Goldwurm, Macci, Vignati and Villa](https://arxiv.org/abs/2602.02391); compare [Albert–Atkinson–Bouvel–Ruškuc–Vatter](https://arxiv.org/abs/1108.6319) for regular languages of fixed geometric grid classes. The bounded unknown-template specialization here supplies the stopped-prefix conditioning argument, reset-cycle kernel, rank profiles, and inverse quantile bridges; no priority claim. Standard martingale functional CLT is used. Exact finite replay is separate from asymptotic proof.

## Corollary: an inversion-count central limit theorem

Let \(I_n\) be the number of inversions of the uniform distinct permutation. Then
\[
\frac{I_n-\frac12 n^2\sum_{i<j}\mu_i\mu_j}{n^{3/2}}
\ \Rightarrow\ N(0,V),\qquad
V=\int_0^1 g(t)^T\Sigma g(t)\,dt>0,
\quad g_l(t)=t\sum_{j>l}\mu_j+(1-t)\sum_{i<l}\mu_i .
\]
Within-stage inversions can occur only within bands of size at most \(M\), so contribute \(O(Mn)\). For \(i<j\), write \(F_{j,n}(y)=N_j(\lfloor ny\rfloor)/n\). The cross-stage inversion count divided by \(n^2\) is exactly the Stieltjes integral \(\int_0^1 F_{j,n}\,dF_{i,n}\) with step CDFs; equality of values from two distinct stages cannot occur. Writing \(E_{j,n}=\sqrt n(F_{j,n}-\mu_j y)\), this equals a main term \(\mu_i\mu_j/2\) plus
\[
n^{-1/2}\left[
 \mu_j\left(E_{i,n}(1)-\int_0^1 E_{i,n}(y)\,dy\right)
 +\mu_i\int_0^1 E_{j,n}(y)\,dy
 +\int_0^1 E_{j,n}\,d(F_{i,n}-\mu_i y)
\right].
\]
The last integral tends to zero in probability. Indeed \(d(F_{i,n}-\mu_i y)\) has deterministically bounded total variation and tends weakly in probability to zero by uniform CDF convergence, while the interpolated \(E_{j,n}\) is tight in \(C\) and the step/interpolation discrepancy is at most \(1/\sqrt n\). A finite sup-norm net for a tight compact set of test functions proves the assertion without any independence. The limiting linear functional of \(B\) equals the Gaussian integral \(\sum_l\int g_l\,dB_l\) by integration by parts. At \(t=0\), its coefficient vector has strictly increasing components since the \(\mu_l\) are positive, so it is not a multiple of the all-ones vector. Continuity and the proved covariance kernel imply \(V>0\).


The actual mean and variance also have these leading behaviors: \(\mathbb E I_n=\frac12 n^2\sum_{i<j}\mu_i\mu_j+o(n^{3/2})\) and \(\operatorname{Var}(I_n)\sim n^3 V\). Indeed, for the normalized count paths of the Doob chain, bounded martingale increments and the martingale maximal fourth moment inequality give a uniform bound on the fourth moment of their sup norms. The Poisson coboundary is bounded and the transient entrance time has an exponential tail, so the same bound applies from the initial state. Couple prefixes using \(m=\lceil\log^2n\rceil\) as above: the \(O(m/\sqrt n)\) tail error is harmless, and on the exceptional coupling event the deterministic \(O(\sqrt n)\) sup norm multiplied to the fourth power costs \(O(n^2\rho^m)=o(1)\). Exponentially rare decoder failure is handled by the same deterministic bound. The normalized inversion expansion displayed above is bounded in absolute value by a constant times the sum of these sup norms, plus \(O(n^{-1/2})\), because its signed integrators have bounded total variation. Fourth-moment boundedness yields uniform integrability for its first two powers, proving the assertions.

For a small benchmark, with \(k=2\) and only the pin pattern \(11\), the grammar is free on \(A_1,A_2,11\). Write \(u=e^{\theta_1},v=e^{\theta_2}\). The growth eigenvalue solves \(1=(u+v)/\lambda+u^2/\lambda^2\); in particular the two values of a long token both contribute to the tilt. With no pins the covariance is the ordinary multinomial \(\operatorname{diag}(\mu)-\mu\mu^T\) with \(\mu_j=1/k\).

Run the finite checker with Node: 94 expanded states, 26 reset identities, 34,904 normalized records, 264,835 geometric rank checks, 2,255 exact acceptance and moment identities, and 34,904 exact inversion decompositions. This supplements the analytical proof.