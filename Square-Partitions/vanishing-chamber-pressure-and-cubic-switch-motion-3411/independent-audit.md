# Independent mathematical audit: vanishing-chamber pressures and the two cubic switches

**2026-12-17 UTC. Verdict: PASS (internal mathematical review).**  
Reviewed `theorem.md`, SHA-256 `a18bded735e9b6665b5c4da24f1cd0e6bec7be219e0db5b91a09e438f4aaae9b`.

I checked the argument against the four immutable inputs [Q], [H], [N], [P] cited in the manuscript, including the exact version of [P] (3391), rather than assuming a differentiable family of minimizing clusters. The following checks reconstruct the pressure and switching arguments. They are not an independent proof of every prior result, formal verification or external peer review.

## 1. Scaled ring and signs

In the notation of [Q], changing to centroid-zero Euclidean measure \(k\) gives \(\ell=r k^{-1/n}(1+O(r^2))\). On bounded scaled sets the metric and its first derivatives differ from flat by \(O(r^2)\). The fixed-size \(C^2\) bound of [H] therefore gives the \(C^1\) expansion of the scaled unit normal \(N=e+rQx+O(r^2)\) after Euclidean normalization at the center, with \(e^TQ=0\). In particular [Q, (3)–(4), (14)] applies to **both** \(Qx\) and \(Q(x-a_*e)\) with the transported signs, not just an unsigned Wulff deficit. The physical tilt \(O(r^{n+1})\) becomes \(O(r^2)\) in scaled area. Replacing \(N\) by \(e\) in this quadratic estimate is valid on compact sets by bounded rescaled area [N, §§3–4].

Off the small support, the scaled mean curvature is \(O(\ell)\); the ambient embedding contributes \(O(\ell)\) as well. [N]'s single-sheet argument applies on the compact ring by local convergence of perimeter measures to multiplicity one. The density bounds exclude sheets in the top and bottom cutoff strips. Thus the graph \(f\) on the ring has small \(C^1\) norm and \(\|\nabla f\|_2=O(r)\). For \(n\ge3\) the ring is connected. For \(n=2\) I checked the missing relation between the two components directly: flux of \(\chi_A+\chi_E/2\) across \(AB,EB,EA\) has respective coefficients \(1,+1/2,-1/2\) with outward normals of \(A,E,E\). Testing with the cutoff horizontal unit field makes the first contribution \(O(r)\) by tilt and the other two together \(O(r)\) by [Q, (4)]. In the two graph intervals the integrated columns are a common constant plus \(f(y)\); the integrals of the horizontal cutoff derivative are \(+1,-1\). Separate interval Poincaré estimates thus give \(a_--a_+=O(r)\). This establishes the shared-center estimate (8) even with no control of the common offset by \(O(r)\).

## 2. First variation without moving the completion

I reconstructed (9) from [H, (6)–(7)]. The flux of \(\chi_A+\chi_E/2-\chi_D\) paired with \(tN\) is \(p_A(|A|+|E|/2-|D|)\). It contains the **signed** small-boundary contribution \(+(t/2)\int\zeta N\cdot\nu_E\). Moving this to the residual integral yields \(1-c\zeta N\cdot\nu_E\), not an absolute-value density. The same completion, foliation and multiplier are valid for nearby compactly supported perturbations: only the unchanged exterior traces enter the gluing. The \(p_A\delta|A|\) contributions then cancel, giving precisely \(\ell(p_E-p_A/2)\delta |F|_g\) on the left of (10).

In the dilation core, the Euclidean normal has zero material derivative and the metric adds \(O(r^2)\). Volume variation is \(nk+O(r^2)\). The area term and the transport of \(N\) give
\[
 (n-1)W_g-cr\int\zeta\,\nu_E\cdot Q(x-a_*e)\,dS+O(r^2)
           =(n-1)nk+O(r^2).
\]
The signed affine-field estimate is essential here. On \(AB\), the scalar part of \(DY\) drops out of the normal derivative, while the rank-one term contributes at most \(|\nabla\theta|\cdot|(x-a_*e)\cdot\nu_A|\). Only the graph ring remains, and (7)–(8) bound the latter factor in \(L^2\) by \(O(r)\). Differentiating the squared tilt and using Cauchy–Schwarz gives \(O(r^2)\), with the same order or smaller for the area and metric terms. This proves \(\ell(p_E-p_A/2)=n-1+O(r^2)\), including its normalization. No derivative of a profile remainder has been taken.

## 3. Every-minimizer slopes and integration

With three positive volumes the two volume differentials are independent: a dependence would make a nontrivial linear combination of the two indicators constant on the connected manifold, impossible on the third region. The two-field flow construction gives quadratic upper supports in the two volume coordinates. At interior limits the positive coefficients \(t/2,t/2,1-t/2\) and convergence of minimum energies imply strict BV convergence separately. Tangential-divergence integrals then converge by the normal approximation argument of [N, §5]. The same two fields continue to work locally with bounded second derivatives, which establishes bounded slopes and uniform supports on compact interior subsets, including at coexistence.

The estimate for \(p_A\) follows by testing [Q, (2)] at both signs of \(r^{(n+1)/2}\) and using [Q, (1)] and the \(C^{1,1}\) Taylor bound. At fixed centered volume, the supports yield the claimed derivative at almost every positive small \(v\), with remainder bounded by \(Cv^{1/n}\). Integration on positive compact intervals and continuity at zero give (3). The fixed-centered-mass specialization of the sheared lens in [Q, §3] has fixed enclosing radius; its negative term at order \(v^{1+1/n}\) precludes a uniform little-oh refinement of (1).

## 4. The switch inequalities

At the first coexistence point the two limiting bulk slopes are \(6,9/2\), at the second \(\pi,0\), from [P], [N] and the slab geometry. The limiting tube derivative is \(\sqrt{\pi/a_0}\) in each case. The pressure gaps are uniform for all sufficiently small positive volumes. At a positive limiting volume, compactness and the strict-BV argument retain both separated slope intervals. The standard and slab-lens families are closed there by their explicit formulae and strict geometric clearance ([P, §1] and [3382, §1] as cited by [P]). Off the corresponding switch [P] either forbids that outer type or requires only that type, with a single bulk pressure. Thus the switch locations are continuous. This does not presume closure of the class called middle at every parameter.

For \(m'>m\), applying the upper supports toward each other with the high bulk slope at \(m'\) and low one at \(m\) gives the term \((p_{\rm low}-p_{\rm high})(m'-m)\) in their sum. It has the necessary negative sign. After subtracting the common small-volume singular term, the other slopes are \(O(v^{1/3})\) and \(O(w^{1/3})\). Absorb the mass-square error by continuity on compact positive subintervals first. Dividing by the increment after local Lipschitz continuity is established makes the local quadratic constant disappear. Integrating \(|m_i'(v)|\le C v^{1/3}\) and using the limiting values from [P] gives (4) up to zero. Subtracting \(v/2\) gives strict decrease on a sufficiently short initial interval. This comparison controls both thresholds at every pair of nearby volumes, not just almost-everywhere slopes.

I found no material gap in these claims under the stated hypotheses. In particular this result does not establish differentiability everywhere, smooth motion of minimizers, uniqueness of the middle geometry, or an extension away from the small-volume edge.
