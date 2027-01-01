# Exact dual polynomial conductivity hierarchies for anisotropic Gamma–Beta redistribution on every Euclidean lattice

Blake Stone — January 1, 2027

## Abstract

Consider a product Gamma equilibrium on \(\mathbb Z^d\) with arbitrary common shape \(k>0\). A nearest-neighbor bond in direction \(i\) redistributes its total energy according to the conditional Beta\((k,k)\) law, at rate comparable to \(E^{\alpha_i}\), \(0\leq\alpha_i<2k\). We prove convergence of *both* finite polynomial variational hierarchies for each direction of the conductivity quadratic form. The lower hierarchy uses local polynomial divergence certificates, not arbitrary nonlocal flows. The result extends the one-dimensional exponential/uniform redistribution conclusion in our companion [2] to all these shape parameters, all Euclidean dimensions, anisotropic rates and a single common corrector across directions. The central new argument is a finite-energy graph approximation on a finite permutation quotient of a labelled relative-particle lattice. Rescaling Laguerre coefficients by their Gamma normalization turns joint directional constraints into exact graph conservation. This is an exact statement about the conductivity variational problem, not a derivation of hydrodynamics for arbitrary rates.

## 1. Model and statement

Fix an integer \(d\geq 1\), shape \(k>0\), and product probability \(\mu=\operatorname{Gamma}(k,1)^{\mathbb Z^d}\), with unit scale. Coordinates are \(x_z\). The translation operator \(\tau_z\) is chosen so that \(\tau_z x_y=x_{y+z}\). Let \(e_1,\ldots,e_d\) be the positive coordinate basis. In direction \(i\), put \(E_i=x_0+x_{e_i}\). A redistribution independently replaces the two coordinates by \(E_i B\) and \(E_i(1-B)\) with \(B\sim\operatorname{Beta}(k,k)\), leaving all others unchanged. Denote the new configuration by \(x'\). The conditional expectation \(R_i\) given all coordinates outside the pair and \(E_i\) is exactly this redistribution averaging. Conditional on that data the old and new proportions are independent and identically distributed.

The rate \(\phi_i(E)\) is a positive measurable function with
\[
  c_i E^{\alpha_i}\leq\phi_i(E)\leq C_i E^{\alpha_i},
  \qquad 0<c_i\leq C_i<\infty,\quad 0\leq\alpha_i<2k.
  \tag{1}
\]
All statements concern \(E>0\), which has full equilibrium probability. The law on old/new pairs is symmetric. Let \(\mathcal C_i\) be the real \(L^2\) space with measure \(\mu(dx)\phi_i(E_i)\operatorname{Beta}(k,k)(dB)\) and \(\mathcal C=\bigoplus_{i=1}^d\mathcal C_i\), endowed with its summed inner product. Write
\(D_if(x,x')=f(x')-f(x)\).
For a local function \(f\) (a measurable function of finitely many coordinates), let
\[
  \mathscr D_i f=\sum_{z\in\mathbb Z^d}D_i\tau_z f.
  \tag{2}
\]
Only finitely many shifts can contribute. Define \(\mathcal G\) as the closure in \(\mathcal C\) of \(\mathscr D f\) for all local \(f\in L^2(\mu)\) such that the vector in (2) has finite norm. No assumption that individual summands separately have finite \(\mathcal C_i\) norm is made.

For \(v\in\mathbb R^d\), set \(J_i=v_i(x_0-x'_0)\). This vector belongs to \(\mathcal C\). Our normalization of the directional conductivity quadratic form is
\[
 K(v)=\tfrac12\inf_{a\in\mathcal G}\|J+a\|_{\mathcal C}^2.
 \tag{3}
\]
For \(n=1,2,\ldots\), let \(\mathcal P_n\) be the polynomials in the sites of \([-n,n]^d\cap\mathbb Z^d\), of total degree at most \(n\). Define
\[
 U_n(v)=\tfrac12\inf_{f\in\mathcal P_n}\|J+\mathscr D f\|^2.
 \tag{4}
\]
Let \(\mathcal H_n\) consist of \(d\)-tuples of real polynomials \(h_i\in\mathcal P_n\) such that \(R_i h_i=0\) and
\[
 \sum_i h_i=\sum_{\ell=1}^d(\chi_\ell-\tau_{e_\ell}\chi_\ell)
 \quad\hbox{for some }\chi_\ell\in\mathcal P_n.
 \tag{5}
\]
This is a finite-dimensional linear space: equivalently it is the projection onto the \(h\)-variables of a finite homogeneous linear system. Its associated bond flow is
\[
 b_i(h)=-\phi_i(E_i)^{-1}D_i h_i.
 \tag{6}
\]
The weighted norm of (6) is finite, by (1), since \(\alpha_i<2k\) and a polynomial is bounded on the pair region \(E_i\leq1\) in its pair variables, with square-integrable polynomial coefficients in the remaining independent sites. Set
\[
 L_n(v)=\tfrac12\sup_{h\in\mathcal H_n}
        \{2\langle J,b(h)\rangle-\|b(h)\|^2\}.
 \tag{7}
\]

**Theorem.** Under (1), for every \(k>0\), every finite \(d\geq1\) and every \(v\),
\[
 0\leq L_n(v)\uparrow K(v),\qquad U_n(v)\downarrow K(v).
 \tag{8}
\]
Each finite extremum is attained. For any finite trial pair \(f,h\) of the indicated kind, the exact gap between its upper and lower objectives equals \(\frac12\|J+\mathscr Df-b(h)\|^2\). Both approximation sequences converge uniformly in \(v\) on compact subsets of \(\mathbb R^d\).

The statement for non-power rates in (1) is intentional: approximation uses the equivalence of weighted norms, not commutation of the rate with the Laguerre generator. We do not assert the conclusion for faster degeneracy \(\alpha_i\geq2k\), arbitrary site-dependent equilibrium shapes, nonconditional redistribution laws, or hydrodynamic limits.

## 2. Hilbert-space complement and the exact certificate conditions

The conditional independent pair gives, for \(R_i g_i=0\),
\[
 \|D_i g_i\|_{\mathcal C_i}^2
   =2\int\phi_i(E_i)|g_i|^2\,d\mu.
 \tag{9}
\]
Thus pair gradients of centered weighted functions form closed subspaces of the respective \(\mathcal C_i\). They contain the components of \(\mathcal G\): indeed \(D_iF=D_i(I-R_i)F\) for a finite local sum \(F\) in (2), and conditional integration proves (9), even if \(F\) itself is not in the weighted space. The vector \(J\) belongs to their direct sum, represented by \(g_i=-v_i(x_0-R_i x_0)\).

Let \(b^*=\operatorname{Proj}_{\mathcal G^\perp}J\). It is in that direct sum, so \(b_i^*=D_i g_i\) with \(R_i g_i=0\). Put \(h_i=-\phi_i(E_i)g_i\). These functions obey
\[
 R_i h_i=0,\qquad
 \sum_i\int |h_i|^2\phi_i(E_i)^{-1}\,d\mu<\infty.
 \tag{10}
\]
In particular \(h_i\in L^q(\mu)\) for every \(1\leq q<2\): apply Hölder and (1) to \(\phi_i^{q/(2-q)}\), whose expectation is finite. For all local polynomials \(f\), orthogonality in \(\mathcal C\) says
\[
 \sum_i\sum_z \int h_i\,\tau_z f\,d\mu=0.
 \tag{11}
\]
This follows from conditional independence and (9) in polarized form. Terms where the shifted support misses the bond vanish by \(R_i h_i=0\), hence the sum is finite.

Conversely, a tuple of local polynomials satisfying (5) and \(R_i h_i=0\) yields \(b(h)\in\mathcal G^\perp\). For a general local \(f\in L^2(\mu)\) with \(\mathscr Df\in\mathcal C\), let \(F_i\) be the finite sum of shifts in (2). Conditional old/new independence, square integrability of \(h_i,F_i\) under \(\mu\), and Cauchy–Schwarz in \(\mathcal C_i\) yield
\[
 \langle b_i(h),D_i F_i\rangle_{\mathcal C_i}
 =-\iint (D_i h_i)(D_iF_i)\,d\mu\,d\operatorname{Beta}
 =-2\int h_i F_i\,d\mu .
\]
Each ordinary expectation is absolutely integrable, irrespective of separate weighted norms on the shifted summands. Enlarge the finite sums by zero terms and use translation invariance to write their sum as \(\sum_z\int H\tau_z f\,d\mu\), \(H=\sum_i h_i\). In (5) each difference telescopes: for \(\chi_\ell\), the expectations against disjoint shifted supports are constant rather than necessarily zero, but their differences vanish outside a finite set and the two translated sums cancel on boxes containing all nonconstant terms. This proves the assertion.

We will prove that tuples obeying (10)–(11) can be approximated in \(\sum_i L^2(\phi_i^{-1}d\mu)\) by such finite polynomial tuples. By (9) this approximates \(b^*\) in \(\mathcal C\). The Hilbert-space identity
\[
 2\langle J,b\rangle-\|b\|^2
   =\|b^*\|^2-\|b-b^*\|^2\qquad(b\in\mathcal G^\perp)
 \tag{12}
\]
then proves the lower limit. For any \(a\in\mathcal G\) the upper-minus-lower difference is \(\|J+a-b\|^2/2\), by orthogonality.

## 3. Gamma smoothing and weighted polynomial degree approximation

The following arguments are given for the exact weights \(E_i^{\pm\alpha_i}\); (1) transfers convergence to the actual rate and inverse-rate weights. Let \(P_t\) be the countable product of the standard Laguerre semigroups on \(\operatorname{Gamma}(k,1)\), generated in one variable by \(x\partial_x^2+(k-x)\partial_x\). On the degree-\(m\) product orthogonal-polynomial sector it acts as \(e^{-tm}\).

For clarity, the usual finite-dimensional Laguerre hypercontractivity theorem applies to *all* shapes \(k>0\): Graczyk–Loeb–Lopez–Nowak–Urbina [3], Lemma 3.1, with Laguerre type \(k-1>-1\). Their proof explicitly includes types in \((-1,-1/2)\) via Korzeniowski's kernel estimate, and tensorization. For each fixed \(t>0\) there is \(q_t<2\), \(q_t>1\), with \(\|P_t f\|_2\leq\|f\|_{q_t}\), with the same bound for any number of sites of this fixed shape. Cylinder approximation extends the contraction to the countable product. Consequently every \(h_i\) from (10) has \(P_t h_i\in L^2(\mu)\) for every \(t>0\).

We also need strong continuity in the inverse-power norm, not just in ordinary \(L^2\). Put \(u=1-e^{-t}\). The conditional law of the evolved pair total, from initial total \(E\), is \(uY\), where conditionally on \(N\sim\operatorname{Poisson}(e^{-t}E/u)\), \(Y\sim\operatorname{Gamma}(2k+N,1)\). Indeed the Laplace transform of one evolved coordinate with initial value \(x\) is
\[
 (1+u\lambda)^{-k}
 \exp[-e^{-t}x\lambda/(1+u\lambda)];
\]
it follows by substituting the exponential-affine function in the backward equation, or directly from the Laguerre kernel, and the two independent coordinates give the asserted transform. For \(0<\alpha<2k\), the gamma ratio
\(\Gamma(2k+m-\alpha)/\Gamma(2k+m)\leq C(1+m)^{-\alpha}\), by Stirling's formula and the finitely many remaining \(m\). Also, for \(N\sim\operatorname{Poisson}(\lambda)\),
\(\mathbb E(1+N)^{-\alpha}\leq C(1+\lambda)^{-\alpha}\): split at \(N=\lambda/2\), and bound the lower tail by an exponential Chernoff bound, with a separate constant for \(\lambda\leq1\). For all \(t>0\),
\[
 P_t E_i^{-\alpha}\leq C u^{-\alpha}
   (1+e^{-t}E_i/u)^{-\alpha}\leq C e^{\alpha t}E_i^{-\alpha}.
 \tag{13}
\]
For \(\alpha=0\) it is immediate. Positive powers obey
\[
 P_t(1+E_i^\alpha)\leq C(1+E_i^\alpha),\qquad 0<t\leq1.
 \tag{14}
\]
For (14), choose an integer \(m\geq\max(1,\alpha)\). The positive integer moment of the conditional gamma mixture, using the rising factorial and Poisson moments, is bounded by \(C(1+E_i^m)\) on that time range. Jensen gives the real-power bound.

Since \(P_t\) is reversible for \(\mu\), Jensen and (13)–(14) give bounded operators, uniformly for \(0<t\leq1\), on \(L^2(E_i^{-\alpha}d\mu)\) and \(L^2((1+E_i^\alpha)d\mu)\). They are strongly continuous at zero: bounded continuous cylinders are dense in each finite weighted measure; conditional coordinate means and variances from the gamma mixture show convergence in probability to the initial coordinates for each fixed initial point, and dominated convergence proves convergence on bounded continuous cylinders. Uniform boundedness then gives convergence on the whole weighted space.

The translation operators commute with \(P_t\). We record explicitly why \(R_i\) also commutes. Write \(r_m(k)=(k)_m/m!\), and \(l_m=L_m^{(k-1)}/\sqrt{r_m(k)}\), the normalized one-site Laguerre polynomial. For pair indices \(p,q\) and \(m=p+q\),
\[
 R_i[l_p(x_0)l_q(x_{e_i})]
 =\frac{\sqrt{r_p(k)r_q(k)}}{r_m(2k)} L_m^{(2k-1)}(E_i).
 \tag{15}
\]
Conditional beta moments show the expression is polynomial of degree at most \(m\); it is orthogonal to lower-degree polynomials of \(E_i\) because the original tensor polynomial has degree sector \(m\). Comparing leading terms using
\(\mathbb E[B^p(1-B)^q]=(k)_p(k)_q/(2k)_{p+q}\)
gives (15). The target polynomial is itself in degree sector \(m\), since its inner product with any lower-total-degree tensor polynomial vanishes by conditional beta integration. Tensoring outside the pair proves degree preservation, hence commutation in \(L^2\). Contraction and density extend it to each ordinary \(L^q,\ 1<q<2\); in the relevant weighted spaces \(R_i\) is a contraction because the weight depends only on the pair total.

For fixed total degree \(m\), the weighted norm of any (possibly infinite) degree-\(m\) sector \(F\) satisfies
\[
 \|F\|_{L^2(E_i^{-\alpha}d\mu)}
 \leq C(m+1)^C e^{4\sqrt m}\|F\|_2.
 \tag{16}
\]
Here and below constants may depend on \(k,\alpha\) but not on the number of sites. To prove it, expand in the at most \((m+1)^2\) pair polynomials \(l_p l_q\), with coefficients in the remaining sites, all orthogonal outside the pair as needed for Parseval. On the region \(E_i\geq1\) the weight is at most one. On \(E_i\leq1\), the coefficient formula
\[
 L_j^{(k-1)}(x)=\sum_{\ell=0}^j
 \frac{(-x)^\ell\Gamma(j+k)}
      {\ell!\,(j-\ell)!\,\Gamma(k+\ell)}
\]
and gamma ratio estimates give
\(|l_j(x)|\leq C(j+1)^C\sum_{\ell\geq0}j^\ell/(\ell!)^2
\leq C(j+1)^C e^{2\sqrt j}\)
on \(0\leq x\leq1\). The last series is bounded by the square of the series for \(e^{\sqrt j}\). Take Cauchy–Schwarz over the finite pair expansion and integrate the integrable pair weight. This proves (16), including infinite outside coefficient expansions by approximation.

Analogously, for the positive weight one has
\[
 \|F\|_{L^2((1+E_i^\alpha)d\mu)}
   \leq C(m+1)^C\|F\|_2.
 \tag{17}
\]
Choose integer \(a\) with \(2a\geq\alpha\). Multiplication by either site energy, by the normalized Laguerre three-term recurrence, has at most three nonzero coefficients per input index, of magnitude \(O_k(j+1)\) at index \(j\). It maps the span of degrees at most \(m\) to degrees at most \(m+1\) with norm \(O_k(m+1)\). Therefore \(\|E_i^a F\|_2\leq C(m+a+1)^a\|F\|_2\). Since \(E_i^\alpha\leq1+E_i^{2a}\), (17) follows.

For \(t>0\), write \(P_t h_i=P_{t/2}(P_{t/2}h_i)\) with the inner function in ordinary \(L^2\). The spectral exponential decay beats the factor in (16), so its finite-degree truncations converge in the inverse-power norm. They retain (10)–(11). Indeed (15) gives centering sectorwise. For a product polynomial of degree \(m\), reversibility and the eigenvalue identity for \(P_t\) multiply every term in (11) by \(e^{-tm}\) when \(h_i\) is replaced by \(P_t h_i\). The finitely many contributing shifts remain exactly the same by pair centering; ordinary \(L^q\) duality justifies this identity for the original \(h_i\). Degree projection does not change the condition tested against the matching degree, and all other degree tests are zero. It thus suffices to approximate each finite degree sector by finite-site polynomials retaining these constraints.

## 4. Joint coefficient graph

Fix a positive total degree \(m\). For a finite-support multiplicity vector \(\xi:\mathbb Z^d\to\mathbb N_0\) with \(\sum_z\xi_z=m\), let \(l_\xi=\prod_z l_{\xi_z}(x_z)\). These form the degree-\(m\) orthonormal basis. Write \(h_i=\sum_\xi a_{i,\xi}l_\xi\) at this degree.

By pair centering, \(a_{i,\xi}=0\) unless \(\xi\) touches the pair \(\{0,e_i\}\). For each fixed outside pattern \(\omega\) and pair sum \(r\geq1\) with \(|\omega|+r=m\), equation (15) says
\[
  \sum_{p+q=r}\sqrt{r_p(k)r_q(k)}\,
      a_{i,\omega+p\delta_0+q\delta_{e_i}}=0. \tag{18}
\]
Testing (11) against \(l_\xi\) gives, for each translation orbit \(O\) of patterns of mass \(m\),
\[
   \sum_i\sum_{\xi'\in O:\ \xi'\ {\rm touches}\ \{0,e_i\}}
       a_{i,\xi'}=0. \tag{19}
\]
Indeed a nonempty finite pattern has no nonzero translational stabilizer, since repeated translation would give infinite support. Thus each pertinent translate is counted once. The number in (19) is at most \(2dm\).

Construct a countable bipartite multigraph \(B_m\). Left vertices are the pattern translation orbits \(O\); right vertices are triples \((i,\omega,r)\) as in (18). For each \(i,\xi\) touching its pair, include a separate oriented edge from the orbit of \(\xi\) to the corresponding right triple. Multiple edges are retained. Left degrees are at most \(2dm\), right degrees at most \(m+1\). Define the rescaled edge value
\[
   F_{i,\xi}=a_{i,\xi}\prod_z\sqrt{r_{\xi_z}(k)}. \tag{20}
\]
For fixed \(m,k\) the multiplier in (20) lies between two positive finite constants, since there are only finitely many integer partitions of \(m\) and \(r_0(k)=1\). It is invariant on translation orbits, and at a right vertex its fixed outside factor leaves exactly the weights in (18). Thus (18) and (19) say precisely that \(F\) has zero divergence at every vertex. Its ordinary edge \(\ell^2\) norm is equivalent to the coefficient norm.

The key graph claim is that every square-summable divergence-free edge flow on \(B_m\) is the edge-norm limit of finite-support divergence-free flows. We prove it in full, because merely cutting off coefficient support need not retain conservation.

## 5. Finite circulations on the relative-particle graph

For a connected, locally finite multigraph with unit edge weights, write \(\mathcal E(f)=\sum_{\{u,w\}}|f(u)-f(w)|^2\), counting edge multiplicities. Say finite functions are energy-dense if every real finite-energy function can be approximated in the seminorm \(\mathcal E^{1/2}\) by finitely supported functions (constants do not affect this seminorm).

We first prove this property on the labeled relative-position graph \(A_m\). A configuration of \(m\) labeled particles modulo common translation has coordinates \((y_1,\ldots,y_{m-1})\in(\mathbb Z^d)^{m-1}\), anchoring the last at zero. Join configurations by moving one labeled particle one nearest-neighbor step. In anchored coordinates the step moves an individual coordinate by a unit vector if it is not the anchor, or shifts all coordinates by the same unit vector if the anchor moves. For \(m=1\) it is one vertex, and the property is immediate. Otherwise this is a connected Cayley graph of an integer lattice with a finite symmetric generating multiset containing the ordinary coordinate steps.

Here is a direct proof of energy-density. Given a finite-energy function \(f\), its edge-gradient vector is in \(\ell^2\). Orthogonally project that gradient onto the closure of gradients of finite-support functions. Any \(\ell^2\) edge-vector limit of such gradients integrates to zero along each finite cycle, hence is itself the gradient of a globally defined finite-energy function: fix a base vertex and integrate along finite paths; finiteness and equality of path integrals follow from the cycle property. The residual is therefore a finite-energy gradient orthogonal to all finite gradients, and the vertex indicator tests imply its potential is harmonic. For a harmonic finite-energy function \(g\), each ordinary coordinate difference \(g(\cdot+e)-g\) is in \(\ell^2\) and harmonic by translation invariance of the Cayley graph. A square-summable harmonic function \(u\) on this graph is zero: its bounded graph Laplacian satisfies
\(\langle u,-\Delta u\rangle=\sum_{\{x,y\}}|u(x)-u(y)|^2=0\),
so \(u\) is constant, and on the infinite graph only zero is square-summable. Hence every ordinary coordinate difference of \(g\) is zero and the residual gradient vanishes. This proves energy-density on \(A_m\).

The finite permutation group of particle labels acts by graph automorphisms on \(A_m\) (permutation followed by reanchoring). Let \(Q_m\) be its simple quotient graph, omitting loops; its vertices are precisely unlabeled occupation patterns modulo common translation. A quotient edge corresponds to a feasible move of a single particle. Distinct quotient vertices connected by an edge are lifts of some ordinary adjacent labeled vertices. Every vertex fiber has at most \(m!\) elements; every non-loop edge has a bounded positive number of lifts, with bound \(m!\) times the degree of \(A_m\). Consequently the energy of any lifted quotient function on \(A_m\) lies between its quotient energy and a constant multiple of it. Lift a given finite-energy quotient function, approximate it by finite functions on \(A_m\), and average these over the finite permutation group. The approximants remain finitely supported, the energy error does not increase by convexity, and the averaged functions descend to \(Q_m\). The lower comparison proves energy-density on \(Q_m\).

We transfer this property to \(B_m\) without invoking an abstract graph invariance theorem. A left vertex is identified with its counterpart in \(Q_m\). For each right vertex \(r\), choose one incident left vertex \(A(r)\), and define \(A\) on left vertices as the identity. Two consecutive quotient vertices connected by a single particle move have a path of length two in \(B_m\): translate the departure and arrival bond to a positive anchored pair (use the smaller coordinate endpoint in that direction), keep the outside pattern fixed, and use the right triple defined by that pair. Conversely, for each \(B_m\) edge, the images under \(A\) differ by redistribution of at most \(m\) particles within the anchored pair, so have \(Q_m\) distance at most \(m\), including zero. The map \(A\) has bounded fibers, since a right vertex assigned to a left vertex must be incident to it and left degree is bounded. These facts also show connectedness of \(B_m\); \(Q_m\) is connected and each right has a left neighbor.

For a finite-energy function \(f\) on \(B_m\), its restriction \(g\) to the left vertices has finite \(Q_m\)-energy. For each quotient edge choose the length-two path above, apply the inequality that the squared endpoint difference is at most twice the sum of path edge squares, and sum: a given \(B_m\) edge is used only for quotient edges with endpoints within a bounded graph distance of its left vertex, hence at most a uniformly bounded number because degrees are bounded. Conversely any finite-energy \(g\) on \(Q_m\) pulls back to \(g\circ A\) with energy bounded by a constant times the quotient energy. Choose bounded-length paths in \(Q_m\) for the \(B_m\)-edge images; each quotient edge is used only for \(B_m\) edges with image within bounded quotient distance, and bounded fibers/degrees again give uniformly bounded congestion. These comparisons hold also for differences of functions.

Approximate \(g\) in quotient energy by finite functions and pull them back. The pullbacks are finite because \(A\) has bounded fibers. The residual \(f-g\circ A\) vanishes on left vertices and is square-summable on right vertices: its value at \(r\) equals the difference across the single chosen edge to \(A(r)\), so the sum of its squares is bounded by \(\mathcal E_{B_m}(f)\). Truncations of this residual on finite sets converge in edge energy because degrees are bounded, using \(\mathcal E(u)\leq2\sup\deg\,\|u\|_{\ell^2}^2\). Adding the two approximations proves energy-density on \(B_m\).

Finally let \(Z\) be the closed subspace of divergence-free \(\ell^2\) edge flows on \(B_m\), with the prescribed orientation. It is closed because every vertex has finite degree. Let \(Z_0\) be the closure of its finitely supported members. An element of \(Z\cap Z_0^\perp\) has zero integral along every finite oriented cycle (including two-edge cycles from distinct parallel edges), since a cycle flow is a finite member of \(Z\). Thus it is the gradient of a real global finite-energy potential, by the same path integration argument. Its zero divergence makes it orthogonal to all finite gradients. Energy-density on \(B_m\) now makes it orthogonal to itself, so it is zero. Hence \(Z=Z_0\), proving the graph claim.

## 6. Recovery of exact local polynomial divergences

For each fixed degree \(m\), apply the graph claim to (20) and undo its positive bounded multiplier. We obtain finite coefficient arrays converging in ordinary sector norm and obeying (18)–(19) *exactly*. Their associated fields are local polynomials. By (16), convergence holds in the inverse-power norm of each bond. By (15) the fields remain pair-centered.

For any such finite array set \(H=\sum_i h_i\). Equation (19) means its scalar coefficients sum to zero along every translation orbit. Only finitely many orbits contribute. In one orbit choose a representative \(l_\zeta\), write the orbit contribution as \(\sum_z c_z\tau_z l_\zeta\) with finitely supported \(c\), \(\sum_z c_z=0\). Choose a reference translation \(z_0\). This equals \(\sum_{z\ne z_0}c_z(\tau_z-\tau_{z_0})l_\zeta\). For each \(z\), join \(z_0\) to \(z\) by a finite coordinate path. The operator difference telescopes along its signed coordinate steps; each step is a translate of \(\pm(I-\tau_{e_\ell})\). Summing produces local polynomials \(\chi_\ell\) with (5). There is no degree change, and all supports are finite. Finite sums over sectors preserve the same conditions.

For arbitrary (10)–(11), first take \(t\downarrow0\) in the weighted norm using (13); then truncate the degrees in \(P_t h_i\) as in Section 3; then approximate each retained sector by the finite arrays just constructed. The weighted norm equivalence from (1) and diagonal selection prove the required simultaneous approximation. Each approximating tuple and its polynomial divergence witnesses belong to some \(\mathcal H_n\). This completes the lower limit in (8) by (9), (12).

## 7. Upper core and finite quadratic matrices

It remains to justify that polynomial correctors are dense for the full domain in (3). For an arbitrary local admissible \(f\) in that domain let \(F_i\) be the finite sum of translated copies with supports touching the bond, and \(g_i=(I-R_i)F_i\). Since \(f\in L^2(\mu)\), we have \(g_i\in L^2(\mu)\); by (9), \(g_i\in L^2(\phi_i d\mu)\). By (1) it is therefore in \(L^2((1+E_i^{\alpha_i})d\mu)\).

Let \(f_{t,N}\) be the total-degree \(N\) cutoff of \(P_tf\); it is a polynomial on the same finite set of sites as \(f\). Translation and pair centering commute with \(P_t\) and with degree truncation, so the centered finite sum of translates of \(f_{t,N}\) on bond \(i\) equals the degree cutoff of \(P_t g_i\). For a support that touches the bond only after some shifts, include the same original finite list throughout; additional irrelevant shifts contribute zero after centering. For fixed \(t>0\), (17) and exponential degree decay show these centered sums converge in the positive weighted norm to \(P_tg_i\) as \(N\to\infty\). For \(t\downarrow0\), (14) and weighted strong continuity give convergence to \(g_i\). Equation (9) and (1) conclude \(\mathscr D f_{t,N}\to\mathscr Df\) along a suitable sequence in \(\mathcal C\). Since every finite polynomial corrector eventually belongs to \(\mathcal P_n\), the upper limit follows.

For each \(n\), the images \(\mathscr D\mathcal P_n\) and \(b(\mathcal H_n)\) are finite-dimensional linear subspaces of \(\mathcal C\), hence closed. Orthogonal projections establish attainment in (4), (7), handle null coefficient directions without division, and show the objectives are quadratic forms in \(v\). Nested trial spaces give monotonicity, and zero is an admissible lower trial. Each matrix coefficient of the quadratic form converges by polarization of the limit on \(e_i\) and \(e_i+e_j\). Since \(d\) is fixed, this is convergence in matrix norm, equivalently uniform convergence on compact sets of driving vectors. The gap identity from Section 2 holds on every pair of trials. This proves the theorem.

## 8. Scope, motivation, and comparison

Gaspard–Gilbert [1] derive complementary variational principles and report numerical convergence of lower and upper polynomial hierarchies in the one-dimensional square-root-rate uniform redistribution model. Their printed PDF §5.4, p.14 and §8.3, p.24 explicitly leave completeness of the lower trial family unproved. Our companion [2] proves completeness in that original case. The present theorem contains it and extends the mathematical density mechanism to nonintegral energy shapes, even \(0<k<1/2\), distinct directional exponents, and dimensions \(d\geq2\), where the divergence is genuinely joint across bond types.

We use the classical Laguerre semigroup hypercontractivity theorem, not a new result about it. Gamma/Beta energy exchange and Laguerre polynomial techniques are established model constructions, and the Hilbert-space primal/dual principle is not new. Sasada [4] studies thermal conductivity and static/dynamic contributions in reversible energy exchange models; Gaspard–Gilbert [5] study polynomial upper variational bounds in their earlier work. Bannai–Sasada [6] prove a general Varadhan decomposition of shift-invariant closed \(L^2\)-forms for finite local-state systems on Euclidean lattices. This is a related but different constraint (closed forms rather than square-summable divergence-free coefficient flows), and their stated theorem has finite local state space. The result proved here is the precise two-sided finite hierarchy convergence for the infinite-state conditional Beta models in (1), by weighted smoothing and finite circulation density. It neither identifies all closed forms for general interactions nor proves existence or diffusive scaling of an arbitrary microscopic infinite-volume process. No laboratory or material-design claim is made.

## References

[1] P. Gaspard and T. Gilbert, *Complementary variational principles for the thermal conductivity of stochastic energy exchange processes*, arXiv:2612.22591v1. https://arxiv.org/abs/2612.22591 . Section and page references above refer to the actual PDF version.

[2] B. Stone, *Exact convergence of the Thomson lower hierarchy for uniform energy redistribution*, January 1, 2027. Immutable companion: https://github.com/blakestone-x/math/tree/990ab8e991937472a42c8ec7bb6d31bc89eae97e/Mathematical-Physics/GaspardGilbert-ThermalConductivity-UniformRedistribution-ExactThomsonLowerHierarchyConvergence-20270101 . The precise original-model proof and its source-specific normalization are given there.

[3] P. Graczyk, J. J. Loeb, I. López, A. Nowak and W. Urbina, *Higher order Riesz transforms, fractional derivatives, and Sobolev spaces for Laguerre expansions*, Journal de Mathématiques Pures et Appliquées 84 (2005), 375–405, Lemma 3.1 and Remark 3.2. Author-text PDF: https://citeseerx.ist.psu.edu/document?doi=c5faec957cf4d02e67e7e9e9c527950cd0c9f73d&repid=rep1&type=pdf . In particular, the proof covers types \(\alpha>-1\), including \((-1,-1/2)\), and tensorization.

[4] M. Sasada, *Thermal conductivity for stochastic energy exchange models*, arXiv:1611.08866. https://arxiv.org/abs/1611.08866 .

[5] P. Gaspard and T. Gilbert, *Dynamical contribution to the heat conductivity in stochastic energy exchange processes*, arXiv:1611.05809. https://arxiv.org/abs/1611.05809 .

[6] K. Bannai and M. Sasada, *Varadhan's decomposition of shift-invariant closed \(L^2\)-forms for large scale interacting systems on Euclidean lattices*, Electronic Journal of Probability 31 (2026), DOI:10.1214/26-EJP1534. https://doi.org/10.1214/26-EJP1534 .
