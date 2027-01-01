---
title: "Convergence of local Thomson bounds for stochastic energy redistribution: a polynomial-flow density theorem"
author: "Blake Stone"
date: "January 1, 2027"
---

## Abstract

Gaspard and Gilbert (arXiv:2612.22591, December 2026) derive complementary Dirichlet and Thomson principles for stochastic heat conduction. In their non-gradient model, a neighboring pair redistributes its total energy uniformly at a rate proportional to the square root of that energy. Their finite polynomial Thomson trial spaces yield rigorous lower bounds, but the convergence of these bounds to the conductivity is explicitly left unresolved. We prove that convergence, more generally for a uniform redistribution rate \(cE^\alpha\), \(0\le\alpha<2\), at exponential-product equilibrium. The approximation problem reduces to density of local polynomial spatial coboundaries in a weighted Hilbert space of pair-centered, weakly divergence-free functions. Gaussian Ornstein–Uhlenbeck regularization handles the rate singularity in the inverse weight and preserves both constraints. In each fixed Laguerre degree the coefficient constraints become precisely zero-divergence conditions on a bipartite graph of finite-particle configurations modulo translation and local pair redistributions. This graph has no nonconstant finite-Dirichlet-energy harmonic functions, by comparison with an orthant of a lattice, so finite circulations are dense. The resulting local polynomial flows approximate the optimal current and establish convergence of the very centered-window trial families used by Gaspard and Gilbert. We also prove polynomial density for the upper variational principle, giving a terminating exact-bracketing scheme for their square-root model. No numerical value beyond the cited finite approximations or hydrodynamic limit theorem is claimed.

## 1. Model, source question, and statements

We use the normalization \(T=1\), lattice spacing one, and a general fixed positive rate factor \(c>0\). The equilibrium measure is the iid exponential product on energies \(x=(x_i)_{i\in\mathbb Z}\), \(x_i\ge0\), with density \(e^{-x_i}\) at each site; denote this probability measure by \(\mu\). A neighboring pair \((x_0,x_1)\) of total energy \(E=x_0+x_1\) is redistributed at rate
\[
\varphi(E)=cE^\alpha,\qquad 0\le\alpha<2;
\tag{1}
\]
given an event, \(x_0'\) is uniform on \([0,E]\) and \(x_1'=E-x_0'\). Put \(\eta=x_0-x_0'\). The transfer kernel in the notation of Gaspard and Gilbert is \(W_\eta(x_0,x_1)=\varphi(E)/E\) on \([-x_1,x_0]\), with values at \(E=0\) immaterial (a null event). Their precise model [1, equations (45)–(46), §§8–9] has \(\alpha=1/2\) and \(c=4/(3\sqrt\pi)\) in their units. The constant-rate case \(\alpha=0\) is the classical gradient KMP redistribution model.

Write \(x'\) for the configuration after this single pair transfer. The exchange derivative is \(Dg(x,x')=g(x')-g(x)\). Let \((\tau^k f)(x)=f((x_{i+k})_i)\) be the lattice shifts and, for a local function \(f\), put
\[
\mathcal D f=\sum_{k\in\mathbb Z}D(\tau^k f).
\tag{2}
\]
Only finitely many terms are nonzero. The exchange Hilbert space \(\mathcal C\) has inner product
\[
\langle b_1,b_2\rangle_{\mathcal C}
=\mathbb E_\mu\left[\varphi(E)\,\mathbb E_{x_0'\mid E}
          b_1(x,x')b_2(x,x')\right].
\tag{3}
\]
Let \(\mathcal G\) be the closed linear span in \(\mathcal C\) of \(\mathcal D f\) for the local, equilibrium-square-integrable functions with \(\mathcal D f\in\mathcal C\). This is the local class of [1, §4 and page 4], with its finite-energy restriction for the Dirichlet functional. Define the variational conductivity
\[
\kappa=\frac12\inf_{v\in\mathcal G}\|\eta+v\|_{\mathcal C}^2 .
\tag{4}
\]
This is exactly their local Dirichlet formula (27), in these units. Whenever the Green–Kubo identification of their §4 holds with that local core, \(\kappa\) is the corresponding Green–Kubo conductivity. We address the variational quantity (4) itself and do not assume or prove a separate dynamical core or hydrodynamic theorem.

The complementary Hilbert-space projection principle in [1, equations (30)–(32), (41)] gives an optimum \(a_*\in\mathcal G^\perp\) with \(a_*-\eta\in\mathcal G\), and for every \(b\in\mathcal G^\perp\) the lower value
\[
\kappa_b:=\frac12(2\langle \eta,b\rangle_{\mathcal C}
                   -\|b\|_{\mathcal C}^2)
=\kappa-\frac12\|a_*-b\|_{\mathcal C}^2 .
\tag{5}
\]
We explicitly take this already established complementary principle as the starting point, rather than claiming it anew. Its lattice-gas antecedent is Shapira [2, Theorem 3.7]. The substantive unanswered question stated in [1, §5.4, printed pp.13–14, §8.3, p.24 and §9, p.27] is whether the specific local flows used in the numerical lower bounds actually approximate \(a_*\), and hence whether their lower values converge to \(\kappa\).

For a function \(h\), write
\[
Rh=\mathbb E_\mu[h\mid E,(x_i)_{i\notin\{0,1\}}],
\tag{6}
\]
the conditional averaging over the uniform pair split. In [1, equations (56)–(60)] the local admissible flows for the square-root model are generated by
\[
\psi=\chi-\tau\chi,\qquad R\psi=0,\qquad
g=-\frac{\psi}{\varphi(E)},\qquad b=Dg,
\tag{7}
\]
where \(\chi\) ranges over local polynomials in consecutively indexed energy variables. Their lower principle is applied to these \(b\)'s, also optimizing their scalar normalization. The source Eq. (58) is exactly the pair-centering constraint in (7). Its explicit identity (61) will be used below.

**Theorem 1 (local polynomial lower-bound convergence).** In the model (1), for every \(0\le\alpha<2\), the optimum \(a_*\) in (5) is the \(\mathcal C\)-norm limit of flows of form (7) with \(\chi\) a real local polynomial. Consequently the supremum of the lower bounds (5) over these polynomial flows is precisely \(\kappa\).

In particular, let \(r\ge3\), \(s\ge0\) and take the polynomial \(\chi\) supported on the centered consecutive interval
\[
I_r=[-\lfloor(r-1)/2\rfloor,\,r-1-\lfloor(r-1)/2\rfloor]\cap\mathbb Z
\]
of total degree at most \(s\), subject to \(R(\chi-\tau\chi)=0\), exactly the centered choices in [1, equation (60) and figure 2]. Let \(L_{r,s}\) be the supremum of the lower functional (5) over the resulting flows (7). Then
\[
\lim_{r,s\to\infty} L_{r,s}=\kappa.
\tag{8}
\]
The spaces are nested in each index; the joint limit means that for every tolerance there exist \(r_0,s_0\) such that every \(r\ge r_0,s\ge s_0\) is within that tolerance.

**Theorem 2 (polynomial upper core).** Local polynomial functions are dense in the local Dirichlet-gradient space defining \(\mathcal G\) in (4), in its \(\mathcal C\) norm. In particular the finite polynomial upper trial spaces of [1, equations (49)–(51)] exhausting consecutive support and total degree have decreasing optimal values converging to \(\kappa\).

For the source's exact square-root model, Theorems 1 and 2 establish convergence of the two numerical trial hierarchies to the same variational conductivity. As the source gives exact rational algebra for their finite matrices (upper bounds rational, lower bounds rational multiples of \(1/\pi\) in the stated units), this also gives an algorithm to bracket that conductivity to arbitrary prescribed accuracy with verified arithmetic. No convergence rate for the hierarchy or extrapolated numerical value is claimed.

The Hilbert-space reduction, constrained approximation by an Ornstein–Uhlenbeck smoothing, and finite-particle graph argument are the new steps. Sasada [4] establishes earlier gradient/static-conductivity relations for stochastic energy-exchange models; these do not identify the density of the complementary admissible-flow hierarchy for the present non-gradient model. We first prove the density theorem needed for the lower bound.

## 2. The exact reduction to a weighted scalar function

Condition on the exterior energies and on \(E\). Under equilibrium the old split \(x_0\mid E\) is uniform on \([0,E]\), and under the exchange averaging in (3) the new split is an independent uniform variable. In particular \(R\) of (6) is the equilibrium conditional expectation, and for any rate-dependent weight that is a function of \(E\) it is also the orthogonal projection in the corresponding weighted \(L^2\) space.

Let \(\mathcal V=\{g: Rg=0,\ \mathbb E_\mu[\varphi(E)g^2]<\infty\}\). It is a Hilbert space with the weighted norm, and the map \(g\mapsto Dg\) from it is an isometry up to the factor \(\sqrt2\):
\[
\|Dg\|_{\mathcal C}^2=2\mathbb E_\mu[\varphi(E)g^2].
\tag{9}
\]
The identity follows by conditional independence of the two splits and their common zero conditional mean. In particular this pair-gradient range in \(\mathcal C\) is closed. Any pair derivative \(DF\) of a finite-valued square-integrable local function with finite exchange norm is in this range by taking \(g=F-RF\), since the general conditional variance identity gives (9) for this centered version. For local \(f\) in the class defining (2), use \(F=\sum_k\tau^k f\) summed only over the finitely many shifts which can meet the pair. Then \(\mathcal D f=DF\) and the same conclusion holds. Also \(\eta=D(-x_0)\), with its pair-centered representative square-integrable for the weighted norm in (9).

It follows that \(a_*\), being \(\eta\) plus a vector of \(\mathcal G\), belongs to this closed pair-gradient range. Thus there is some \(g_*\in\mathcal V\) such that \(a_*=Dg_*\), without assuming a priori that an infinite formal translation sum \(F_*\) is a genuine equilibrium-square-integrable function. Put
\[
h_*=-\varphi(E)g_* .
\tag{10}
\]
Then \(Rh_*=0\) and \(h_*\in L^2(\mu,w)\), where from now
\[
w(x)=E^{-\alpha},\qquad
\|h\|_w^2=\mathbb E_\mu[w h^2].
\]
The multiplicative constant \(c\) is immaterial for this weighted norm. The local exchange generator is \(L_0g=\varphi(E)(Rg-g)\); if \(Rg=0\), this is \(-\varphi(E)g\), and (10) is precisely the divergence \(L_0g_*\) of the pair gradient in the weighted sense. In terms of \(h=-\varphi g\), (9) becomes
\[
\|Dg\|_{\mathcal C}^2=\frac2c\|h\|_w^2 .
\tag{11}
\]

Since \(E\) has Gamma shape two, \(w\) is integrable for \(\alpha<2\), and all positive moments of \(E\) are finite. In particular every finite-coordinate polynomial \(F\) has \(\mathbb E_\mu[w F^2]<\infty\) and \(\mathbb E_\mu[F^2/w]<\infty\). Pair-centered weighted \(L^2(w)\) functions are integrable without weight by Cauchy–Schwarz, because \(\mathbb E_\mu w^{-1}<\infty\).

For any local polynomial \(f\), conditional independence of the two splits gives
\[
\langle a_*,D(\tau^k f)\rangle_{\mathcal C}
=2\mathbb E_\mu[\varphi(E)g_*\tau^k f]
=-2\mathbb E_\mu[h_*\tau^k f].
\tag{12}
\]
All these quantities are finite by the weighted Cauchy–Schwarz inequality just noted. If the shifted polynomial is supported off the pair its expectation on the right is zero because \(Rh_*=0\). Orthogonality to \(\mathcal D f\) therefore implies the finite-sum constraint
\[
\sum_{k\in\mathbb Z}\mathbb E_\mu[h_*\tau^k f]=0
\qquad\text{for every local polynomial }f .
\tag{13}
\]
We will prove the following weighted approximation lemma.

**Lemma 3.** Let \(0\le\alpha<2\). If \(h\in L^2(\mu,w)\), \(Rh=0\), and \(h\) satisfies (13) for every local polynomial, then there are local polynomials
\[
h_n=\chi_n-\tau\chi_n,\qquad Rh_n=0
\tag{14}
\]
such that \(\|h_n-h\|_w\to0\).

The remainder of the lower-bound proof will be immediate from (11) and this lemma. Note that the lemma concerns a strongly weighted norm, while (13) is an unweighted translation condition. It is not the tautological assertion that local polynomials are dense in weighted \(L^2\); both constraints must be preserved exactly.

## 3. Constraint-preserving weighted regularization

Realize each exponential energy as
\[
x_i=\frac12 (Z_{i,1}^2+Z_{i,2}^2),
\]
where all coordinates \(Z_{i,k}\) are independent standard Gaussians. We identify energy functions with their coordinate-pair-rotation-invariant functions in this Gaussian product space. Let \(P_t\) be the product Ornstein–Uhlenbeck semigroup, in the convention that each coordinate is replaced by
\(e^{-t}Z+\sqrt{1-e^{-2t}}\,G\)
with an independent standard Gaussian \(G\). By radial symmetry it preserves the energy-function subspace, as well as locality of finite-coordinate functions. It commutes with shifts.

The conditional operator \(R\) is, on the energy subspace, Haar rotation averaging of the four Gaussian coordinates at sites 0 and 1. At fixed total squared radius the two pair radii split their sum according to Beta\((1,1)\), that is, uniformly. Since the Gaussian OU semigroup commutes with orthogonal rotations, \(R P_t=P_t R\). This identity holds first on bounded functions and then on the spaces below by the respective continuous extensions. Also \(R\) is a contraction in the weighted norm since its averaging fixes \(E\).

We give explicitly the required weighted continuity of \(P_t\). For a four-dimensional standard Gaussian \(G\), for \(0<p<4\) there is \(C_p<\infty\) such that
\[
\mathbb E|z+\sigma G|^{-p}\le C_p |z|^{-p}
\qquad(z\ne0,\ \sigma\ge0).
\tag{15}
\]
For \(\sigma>0\) scale it out. With \(u=z/\sigma\), if \(|u|\le2\), the integral of \(|u+G|^{-p}\) over a unit ball about its singularity is uniformly bounded by the finite integral of \(|y|^{-p}\) in dimension four, and the rest is bounded by one. If \(|u|>2\), on \(|u+G|\ge |u|/2\) the bound is \(2^p|u|^{-p}\). On the complementary ball the Gaussian density is at most \(C e^{-|u|^2/8}\), so the integral there is at most \(C_p e^{-|u|^2/8}|u|^{4-p}\le C'_p |u|^{-p}\). These two cases give (15) by adjusting the constant (and \(\sigma=0\) is trivial).

For \(0<\alpha<2\), \(w=E^{-\alpha}=2^\alpha|Z_{\{0,1\}}|^{-2\alpha}\). Applying (15) with its vector \(z=e^{-t}Z_{\{0,1\}}\) implies
\[
P_t w\le C_\alpha e^{2\alpha t}w
\quad\text{almost everywhere}.
\tag{16}
\]
For \(\alpha=0\) this is simply \(P_t1=1\). By Jensen and the reversibility of the Gaussian semigroup under the product Gaussian measure,
\[
\|P_t h\|_w^2\le\mathbb E_\mu[w P_t(h^2)]
=\mathbb E_\mu[h^2 P_t w]\le C_\alpha e^{2\alpha t}\|h\|_w^2.
\tag{17}
\]
One can first apply this to bounded functions and then extend, or use Tonelli for the nonnegative terms. The bound is uniform for \(0\le t\le1\). Bounded continuous cylinder functions of the energies are dense in \(L^2(\mu,w)\): cylinder sigma fields increase to the product sigma field, \(w\) is integrable, and finite-dimensional probability measures admit bounded continuous functions dense in \(L^2\). For these functions \(P_t h\to h\) pointwise and in the weighted norm by bounded convergence, so (17) and density give strong continuity at zero on all of \(L^2(\mu,w)\).

For \(h\) in this weighted space, Hölder gives \(h\in L^q(\mu)\) for every \(1\le q<2\): indeed
\[
\mathbb E_\mu |h|^q
\le \|h\|_w^q
\left(\mathbb E_\mu w^{-q/(2-q)}\right)^{(2-q)/2}<\infty .
\]
The classical Nelson Gaussian hypercontractive inequality, equivalently Gross's Gaussian logarithmic Sobolev inequality [3], yields \(P_t:L^q\to L^2\) contractively when \(q-1\ge e^{-2t}\). The dimension-free statement passes from finite-coordinate functions to the countable product by cylinder approximation. Thus
\[
P_t h\in L^2(\mu)\cap L^2(\mu,w) \quad\text{for every }t>0.
\tag{18}
\]
The definition of \(P_t\) here is the same Gaussian Markov kernel in both norms, as follows by truncation and integrability.

If \(h\) satisfies the assumptions of Lemma 3, then \(h_t=P_t h\) has \(Rh_t=0\). It also satisfies (13). For a local polynomial \(f\), the reversible Gaussian OU identity yields
\[
\mathbb E_\mu[(P_t h)\tau^k f]
=\mathbb E_\mu[h\, P_t(\tau^k f)]
=\mathbb E_\mu[h\,\tau^k(P_t f)] .
\tag{19}
\]
The identity is justified by \(h\in L^q\) for some \(q>1\) and the finite moments of the polynomial (or by truncation). The function \(P_t f\) is again a polynomial on the same finite support: the Gaussian integral of a polynomial in the shifted Gaussian coordinates is a polynomial in the original coordinates, and radial invariance keeps it a polynomial in the energies. Because both \(h,h_t\) are pair-centered, terms in (19) supported off the pair vanish, so summing involves only finitely many shifts. Applying (13) to \(P_t f\) proves (13) for \(h_t\). Thus the weighted smoothing preserves the exact two constraints.

## 4. Reduction to fixed total Laguerre degrees

Let \(L_n\) be the orthonormal Laguerre polynomials for the exponential law, with the convention of [1, equation (48)]. The products
\[
L_\xi(x)=\prod_{i\in\mathbb Z}L_{\xi_i}(x_i),
\qquad \xi_i\in\mathbb N_0,\quad
|\xi|:=\sum_i\xi_i<\infty
\]
form an orthonormal basis of \(L^2(\mu)\) (the support of \(\xi\) is finite). Write \(\mathcal H_s\) for the closed degree-\(s\) span \(|\xi|=s\), and \(\Pi_s\) for its unweighted orthogonal projection. The Gaussian OU acts on \(L_\xi\) by \(P_t L_\xi=e^{-2t|\xi|}L_\xi\): radial Laguerre degree \(n\) at a site is Gaussian Hermite degree \(2n\), as can also be checked from the radial OU generator \(2[x\,d^2/dx^2+(1-x)\,d/dx]\) and the Laguerre differential equation. Product eigenfunctions and completeness give the assertion on every degree space.

Each \(\mathcal H_s\) has a continuous embedding into \(L^2(\mu,w)\), with a bound growing only subexponentially with \(s\). Indeed from the elementary Laguerre expansion,
\[
|L_n(x)|\le\sum_{k=0}^n\frac{n^k}{(k!)^2}
\le \left(\sum_{k\ge0}\frac{(\sqrt n)^k}{k!}\right)^2
=e^{2\sqrt n}
\qquad(0\le x\le1).
\tag{20}
\]
A function in \(\mathcal H_s\), or in the sum of degrees at most \(s\), has an expansion in the finitely many pair polynomials \(L_i(x_0)L_j(x_1)\), \(i+j\le s\), with coefficient functions of the outside variables in ordinary \(L^2\). On \(E\le1\) each pair energy lies in \([0,1]\), so (20) and Cauchy–Schwarz over at most \((s+1)^2\) pair terms bound the squared absolute value by
\[
(s+1)^2 e^{8\sqrt s}
\sum_{i+j\le s}|F_{ij}(x_{\rm outside})|^2.
\]
Integrating this in \(w\,d\mu\) over \(E\le1\) uses \(\mathbb E_\mu[w1_{\{E\le1\}}]<\infty\), and the pair and outside laws are independent. On \(E\ge1\), \(w\le1\). Orthonormality of the pair basis now gives, for a constant depending only on \(\alpha\),
\[
\|F\|_w\le C_\alpha (s+1)e^{4\sqrt s}\|F\|_{L^2(\mu)}
\quad\left(F\in\bigoplus_{k\le s}\mathcal H_k\right).
\tag{21}
\]

For every \(t>0\), apply this to the Laguerre degree expansion of \(h_t=P_t h=P_{t/2}(P_{t/2}h)\), using \(P_{t/2}h\in L^2(\mu)\) by (18). Its degree components satisfy
\[
\|\Pi_s h_t\|_w
\le C_\alpha(s+1)e^{4\sqrt s}e^{-ts}\|P_{t/2}h\|_2.
\tag{22}
\]
The series of the right side converges. Consequently the partial degree sums converge absolutely in the weighted space to \(h_t\) (they also converge in ordinary \(L^2\), and because the two measures are equivalent their limits agree). It remains to approximate each fixed-degree component subject to both exact constraints.

The conditions \(R h_t=0\) and (13) pass to each \(\Pi_s h_t\). For the former, [1, equation (61)] gives the exact conditional polynomial identity
\[
R\big[L_i(x_0)L_j(x_1)\big]
=\frac1{i+j+1}L^{(1)}_{i+j}(E),
\tag{23}
\]
where \(L_n^{(1)}\) is the generalized Laguerre polynomial with leading coefficient \((-1)^n/n!\). It follows also by observing that conditional averaging of the product is a polynomial of degree \(i+j\), orthogonal to all lower degrees in \(E\) by product orthogonality, and that its leading coefficient after uniform split is \((-1)^{i+j}/(i+j+1)!\). The addition theorem \(L_n^{(1)}(x+y)=\sum_{i+j=n}L_i(x)L_j(y)\) then shows that \(R\) preserves each total degree and commutes with its orthogonal projection. The latter identity also follows by summing (23) and observing that the conditional-invariant polynomial spans the degree-\(n\) symmetric radial subspace. For (13) it suffices to test against a single product \(L_\xi\), which is of fixed total degree; its shifts have that degree as well. Thus the constraints apply separately in each degree.

For \(s=0\), the pair-centering constraint gives the zero component. For \(s\ge1\), the fixed-degree problem is a question about square-summable real coefficient arrays
\[
F=\sum_{|\xi|=s}a_\xi L_\xi.
\tag{24}
\]
We analyze it exactly in the following sections.

## 5. The coefficient constraints and a bipartite graph

For fixed \(s\ge1\), by (23), \(RF=0\) is equivalent to the following constraints: for each fixed outside-pair index pattern \(k=(\xi_i)_{i\notin\{0,1\}}\) with \(\sum_{i\notin\{0,1\}}\xi_i=s-n\), and each remaining pair degree \(n\ge0\),
\[
\sum_{j=0}^n a_{(k,j,n-j)}=0.
\tag{25}
\]
To justify passing to these coefficients, \(R\) is an ordinary orthogonal projection and (23) describes the image of the finitely many pair alternatives for each outside pattern; distinct outside patterns and total degrees yield orthogonal products of outside Laguerre polynomials and generalized Laguerre polynomials in \(E\). In particular all \(a_\xi\) with \(\xi_0+\xi_1=0\) vanish by the \(n=0\) case.

For the translation constraint (13), fix a nonzero finite index pattern \(\xi\) of total degree \(s\). Its lattice translates are distinct. Orthogonality of products implies that (13) for \(f=L_\xi\) is exactly
\[
\sum_{\xi'\in[\xi]} a_{\xi'}=0,
\tag{26}
\]
where \([\xi]\) is its orbit under integer translations. There are only finitely many potentially nonzero summands, since by (25) a nonzero coefficient must have its index support touching the pair \(\{0,1\}\), and any one finite pattern has only finitely many such translates (at most \(2s\)). Conversely (26) for every orbit gives (13) for every local polynomial.

Define a bipartite multigraph \(\mathcal B_s\) as follows.

- A left vertex is a translation orbit of a configuration of \(s\) indistinguishable particles on \(\mathbb Z\). We identify the configuration with the finite multi-index \(\xi\).
- A right vertex is the outside-pair pattern \(k\) and a pair degree \(n\ge1\), with total number \(s\) including that degree, as in (25).
- An edge is a full multi-index \(\xi\) with \(\xi_0+\xi_1\ge1\); its left vertex is \([\xi]\), and its right vertex is its outside index pattern with the sum \(n=\xi_0+\xi_1\). Distinct full configurations are distinct edges, even if they have the same endpoints. Orient every edge from its left to its right vertex.

Every left vertex has degree at most \(2s\), every right vertex has degree \(n+1\le s+1\), and all these vertices have at least one incident edge. The constraints (25)–(26) are precisely zero divergence at every vertex for the real flow with edge values \(a_\xi\): the two signs of the incidence convention differ on left and right, but zero sums are unchanged. The coefficient norm \(\sum_\xi |a_\xi|^2\) is exactly the \(\ell^2\) edge-flow norm. In particular the problem is to show that finite-support zero-divergence flows are dense in the zero-divergence subspace of \(\ell^2(E(\mathcal B_s))\).

We now establish that property geometrically; we do not assume it for an arbitrary locally finite graph, where it can fail.

## 6. The graph of particle gaps has no finite-energy harmonic functions

A left vertex of \(\mathcal B_s\) corresponds bijectively to a gap vector in
\[
H_s=\mathbb N_0^{s-1}.
\]
Indeed represent its \(s\) sorted particle positions by \(z_1\le\cdots\le z_s\) with \(z_1=0\); the gaps are \(z_{i+1}-z_i\) for \(1\le i<s\). Equip \(H_s\) with its ordinary nearest-neighbor graph structure; \(s=1\) is the single-vertex case.

We prove that \(\mathcal B_s\) has the same finite-energy approximation property as \(H_s\). First it is connected. A move of one particle from any site to one adjacent site gives a two-edge walk between its original and resulting left vertices through a right vertex: translate the pair involved to positions \(0,1\); only the split of the same total within that pair changes. Conversely every right vertex only admits these pair splits (possibly moving more than one particle at once). For two adjacent gap vectors, increasing a particular gap by one can be implemented by moving every particle on its right by one site to the right, one at a time. Moving the rightmost ones first achieves exactly the intended shifted multiset, including coincidences. A decrease of a positive gap is implemented by moving its right subgroup left, starting at its leftmost particle; the gap being positive ensures the desired sorted positions. At most \(s\) single-particle moves are needed. Thus any adjacent pair of gap vectors gives a path of length at most \(2s\) between the associated left vertices in \(\mathcal B_s\). Connecting gap vectors by nearest-neighbor steps proves connectedness of all left vertices, and each right vertex touches a left; the whole graph is connected.

Choose for each right vertex any one of its adjacent left vertices. Define maps
\[
A:\mathcal B_s\longrightarrow H_s,\qquad
B:H_s\longrightarrow\mathcal B_s
\]
by mapping a left vertex to its gap vector, a right vertex to the gap vector of its chosen left neighbor, and \(B\) to the left vertex of the specified gap vector. Then \(AB=\mathrm{id}\), and \(BA\) moves any vertex of \(\mathcal B_s\) a distance at most one (zero at left vertices). The map \(B\) takes each edge of \(H_s\) to endpoints joined by a path of length at most \(2s\). The map \(A\) has the analogous bounded-length property: for an edge joining a left vertex and a right vertex, its two image left configurations arise from two splits at the same adjacent pair, with outside positions identical. Moving a number of particles between two adjacent sites changes each sorted position by at most one in a common coordinate frame. Thus every corresponding gap changes by at most two, and the image gap vectors have \(\ell^1\) distance at most \(2(s-1)\). Finally \(B\) is one-to-one, and fibers of \(A\) have uniformly bounded size (the left vertex and no more than \(2s\) incident right vertices can map to a given gap vector).

We include the needed finite-energy consequence directly rather than invoking a general quasi-isometry theorem. For a connected graph \(J\), write
\[
\mathcal E_J(f)=\sum_{\{v,w\}\in E(J)}(f(v)-f(w))^2 ,
\]
counting parallel edges individually. Functions of finite energy modulo constants form a Hilbert space in this norm: fixing the value at one vertex, an energy-Cauchy sequence converges at every vertex by the Cauchy–Schwarz bound along a finite path, and its gradients converge in \(\ell^2\). In this space the orthogonal complement of the closure of finitely supported vertex functions consists exactly of the finite-energy harmonic functions. Indeed testing the energy pairing against the unit delta at a vertex gives the sum of the differences to all its neighbors, with edge multiplicity, which is zero precisely for harmonic functions. Energies are not ordinary counting-measure \(\ell^2\) norms of the vertex functions; finite-energy harmonic functions are the relevant objects.

There are no nonconstant finite-energy harmonic functions on \(H_s\). For \(s=1\) this is immediate. For \(s\ge2\), reflect a harmonic function on \(\mathbb N_0^{s-1}\) evenly across the half-integer hyperplanes at \(-1/2\) in each coordinate (send a negative integer \(i\) to \(-i-1\)). This gives a harmonic function on all of \(\mathbb Z^{s-1}\): at a boundary the added opposite neighbor has exactly the same value, contributing zero to the Laplacian. The energy is multiplied by at most \(2^{s-1}\) (edges across the reflecting hyperplanes have zero energy), so it remains finite. Each discrete coordinate derivative is now an \(\ell^2\) harmonic function on \(\mathbb Z^{s-1}\), since harmonicity commutes with translation and finite energy gives square-summability. Such a function is zero: the bounded graph Laplacian on \(\ell^2\) has
\(\langle u,-\Delta u\rangle=\mathcal E(u)\);
if \(\Delta u=0\), then all edge differences vanish, and the constant \(\ell^2\) function on the infinite connected lattice must be zero. Hence all derivatives of the reflected function vanish, and the original function is constant. It follows by the preceding Hilbert-space statement that finitely supported functions are dense modulo constants in the energy space of \(H_s\).

The maps \(A,B\) transfer this density to \(\mathcal B_s\). Here are all the estimates. Pulling back a function on either graph along the map from the other graph has energy bounded by a constant (depending on \(s\)) times its original energy. For each source edge choose a destination path joining its images of the bounded length just proved. Cauchy–Schwarz bounds the squared pullback difference by that length times the sum of the squared edge differences along the chosen path. Each destination edge can lie on only boundedly many of these chosen paths: if the path contains it, the first image vertex lies in a fixed-radius ball about that edge, which has bounded size on the bounded-degree destination graph; each such vertex has only boundedly many preimages, and the source has bounded degree. Summing establishes the energy bound, for both maps. Also the pullback under \(A\) of a finitely supported function is finitely supported, by the uniform bound on its fibers.

Let \(f\) be any finite-energy function on \(\mathcal B_s\). The pullback \(f\circ B\) has finite energy on \(H_s\), so it is an energy limit modulo constants of finitely supported \(g_n\) on \(H_s\). By the energy bound, \(g_n\circ A\) approximates \(f\circ B\circ A\) in energy on \(\mathcal B_s\). On the other hand,
\(q=f-f\circ B\circ A\)
vanishes at every left vertex and at a right vertex is just the difference of \(f\) across its one selected adjacent edge. The selected edges of different right vertices are distinct, so \(\sum_v |q(v)|^2\le\mathcal E_{\mathcal B_s}(f)<\infty\). Since \(\mathcal B_s\) has bounded degree, the truncations of this \(\ell^2\) function to finite vertex sets converge to it also in energy, using \(\mathcal E(q)\le2\,(\sup\deg)\|q\|_{\ell^2}^2\). Adding the two approximations shows that every finite-energy \(f\) on \(\mathcal B_s\) is an energy limit modulo constants of finitely supported functions. In particular its finite-energy harmonic functions are constant. This argument explicitly covers the boundary of the gap orthant, repeated particle positions, and parallel edges. It is an elementary instance of the usual bounded-degree rough-isometry energy argument.

Now let \(\mathcal Z\) be the closed space of zero-divergence \(\ell^2\) edge flows on \(\mathcal B_s\); it is closed since at each vertex zero divergence is a finite linear constraint. Let \(\mathcal Z_{\mathrm{fin}}\) be its subspace of finite-support flows. We claim that
\[
\overline{\mathcal Z_{\mathrm{fin}}}^{\,\ell^2}=\mathcal Z.
\tag{27}
\]
If not, the residual orthogonal space within \(\mathcal Z\) contains a nonzero flow \(a\). Every finite oriented cycle defines a finite-support divergence-free flow with signed unit circulation, including a two-edge cycle of parallel distinct edges. Thus the line integral of \(a\) around every finite cycle is zero. By connectedness, integration along finite paths from a base vertex defines a function \(f\) on vertices with gradient \(a\), up to a common constant: independence of path follows because every finite closed walk is a sum of finite cycles and retraced edges. Since \(a\in\ell^2\), \(f\) has finite energy. Its harmonicity is exactly the zero divergence of \(a\). We just proved that such \(f\) is constant, hence \(a=0\), a contradiction. This proves (27).

## 7. Completion of the constrained density lemma

Return to the fixed total degree \(s\) component of \(h_t\). Its coefficients satisfy (25)–(26) and form a zero-divergence \(\ell^2\) flow on \(\mathcal B_s\). By (27) it is the \(\ell^2\) limit of finite-support coefficient arrays satisfying the same constraints. Each array defines a local polynomial of degree \(s\); its associated pair-centered and translation constraints hold exactly. By orthonormality the convergence is in ordinary \(L^2(\mu)\), and by the fixed-degree weighted bound (21) also in \(L^2(\mu,w)\).

For such a finite polynomial, the translation constraint (26) has the stronger algebraic conclusion \(F=\chi-\tau\chi\) for a local polynomial \(\chi\). Explicitly, group its finitely many nonzero coefficients by translation orbit. For one orbit choose a representative polynomial product \(L_\xi\) and write the corresponding polynomial component as \(\sum_k a_k\tau^k L_\xi\), with finite support in \(k\) and sum \(0\). Define \(b_k=\sum_{i\le k}a_i\); then \(b_k\) also has finite support and
\[
\sum_k a_k\tau^k L_\xi
=(I-\tau)\sum_k b_k\tau^k L_\xi.
\]
Summing over the finitely many represented orbits gives the required \(\chi\). Its total degree equals \(s\). In particular, \(RF=0\) by (25) ensures \(R(\chi-\tau\chi)=0\) exactly. We have proved the desired polynomial approximation in each fixed degree.

To finish Lemma 3, given any tolerance, first take \(t>0\) small enough that \(h_t\) is within that tolerance of \(h\) in the weighted norm, by (17) and strong continuity. Then truncate the total-degree series to finitely many degrees at weighted error as small as desired by (22). Approximate each of these finitely many components by its finite-circulation polynomial at correspondingly small weighted error using (27) and (21). The sum is still a single local polynomial coboundary \(\chi-\tau\chi\) and is exactly pair-centered. Taking the tolerance to zero produces (14) and proves Lemma 3.

Apply it to \(h_*\) of (10). For the approximating \(h_n=\chi_n-\tau\chi_n\), put \(g_n=-h_n/\varphi(E)\). Then \(Rg_n=0\), \(g_n\in L^2(\varphi\,d\mu)\), and in fact \(g_n\in L^2(\mu)\). To see the latter at the only possible singularity \(E=0\), note that the polynomial identity \(Rh_n=0\) at \(E=0\) forces \(h_n(0,0,x_{\rm outside})=0\) for all exterior variables. For \(E\le1\), its absolute value is then bounded by \(E\) times a finite polynomial-growth function of those variables. Thus \(g_n^2\) is bounded there by that squared function times a constant multiple of \(E^{2-2\alpha}\), integrable against the Gamma(2) law for every \(\alpha<2\); at larger \(E\) all moments are finite. The pair generator satisfies \(L_0g_n=h_n=\chi_n-\tau\chi_n\). This is exactly the admissibility condition [1, equations (34), (37), (56)–(60)]. More directly, for any local equilibrium-square-integrable test \(f\) of finite exchange energy, the integration identity
\[
\langle Dg_n,\mathcal D f\rangle_{\mathcal C}
=-2\sum_k \mathbb E_\mu[h_n\tau^k f]=0
\]
holds by detailed balance (as in (12)), integrability of the local polynomial \(h_n\) with \(f\in L^2\), and telescoping of the local coboundary. The only terms are those meeting the pair, since \(Rh_n=0\); the sum over all shifts of the coboundary against \(f\) is zero by translation invariance, or by telescoping over increasing symmetric finite shift intervals where the terminal terms are eventually equal to their product means. Consequently \(b_n=Dg_n\in\mathcal G^\perp\). By (11),
\[
\|a_*-b_n\|_{\mathcal C}=\sqrt{2/c}\,\|h_*-h_n\|_w\longrightarrow0.
\tag{28}
\]
Equation (5) proves convergence of their lower values to \(\kappa\).

Each \(\chi_n\) is supported on a finite set of sites and has finite total degree, so it belongs to a centered consecutive interval \(I_r\) once \(r\) is large enough and to the stated degree family once \(s\) is large enough. The intervals \(I_r\) are nested and exhaust \(\mathbb Z\). Thus the lower values in their actual centered polynomial families converge as in (8), proving Theorem 1. This is exactly the approximation of \(a_*\) left open in [1, §5.4]. We use the full polynomial space at each support and degree; the proof does not give a convergence rate or a guarantee for a fixed support and increasing degree alone.

## 8. Polynomial upper core

Although the source already states convergence for an exhausting local upper class, we establish explicitly that the stated polynomial family exhausts the local exchange-gradient norm in this model. This also makes the simultaneous exact-bracketing conclusion self-contained at the variational level (4).

Let \(f\) be any equilibrium-square-integrable local function with finite \(\|\mathcal D f\|_{\mathcal C}\). Sum its finitely many shifts whose supports meet the pair to obtain \(F\), so \(\mathcal D f=DF\). Put \(g=(I-R)F\); it is in ordinary \(L^2(\mu)\), and in \(L^2(\mu,\varphi(E))\) by (9). Thus it belongs to ordinary \(L^2\) with the additional positive weight \(v(E)=1+E^\alpha\).

The same OU \(P_t\) is strongly continuous on \(L^2(\mu,v)\). Indeed for \(0\le t\le1\) the positive Gaussian moment bound gives \(P_t E^\alpha\le C_\alpha(1+E^\alpha)\): write the four-dimensional OU vector as \(e^{-t}z+\sqrt{1-e^{-2t}}G\), use \(|x+y|^{2\alpha}\le C_\alpha(|x|^{2\alpha}+|y|^{2\alpha})\) for \(\alpha>0\), and the finite Gaussian moment (the zero case is trivial). Then \(P_tv\le C v\), and the Jensen, reversibility, and dense bounded-cylinder argument of (17) gives the desired continuity. Since \(P_t\) commutes with \(R\) and with translations, the local function \(P_t f\) satisfies
\[
\mathcal D(P_t f)=D(P_t g).
\]
Here the finite sum of all originally relevant shifts remains valid, even if smoothing reduces the effective support. By (9) and weighted continuity this approaches \(\mathcal D f\) in \(\mathcal C\) as \(t\downarrow0\).

For a function \(H\) in degrees at most \(s\) the positive-weight norm obeys the simple degree-dependent bound
\[
\|H\|_{L^2(v\,d\mu)}\le C_\alpha (s+1)\|H\|_{L^2(\mu)}.
\tag{29}
\]
Indeed \(E^\alpha\le1+E^2\) for \(0\le\alpha<2\). The usual normalized Laguerre three-term identity
\[
xL_n(x)=(2n+1)L_n(x)-(n+1)L_{n+1}(x)-nL_{n-1}(x)
\]
(with the last term zero at \(n=0\)) shows that multiplication by \(x_0\) or \(x_1\) on the degree-\(\le s\) space has ordinary \(L^2\) norm at most \(C(s+1)\) into the degree-\(\le s+1\) space: decompose into the three shift/diagonal coefficient operators and apply their bounded coefficient norms. The argument is unchanged with outside-variable coefficient functions by orthogonality. Multiplication by their sum \(E\) has the same bound, and \(\|H\|_v^2\le2\|H\|_2^2+\|EH\|_2^2\) gives (29).

Fix \(t>0\). Since \(g\in L^2(\mu)\), the spectral expansion of \(P_t g\) has degree-\(s\) component \(e^{-2ts}\Pi_s g\). Estimate (29) makes its series absolutely convergent also in the positive-weight norm. Let \(f_{t,S}=\sum_{s=0}^S\Pi_s P_t f\). Because \(f\) is local, these are ordinary polynomials on its same finite support: only finitely many multi-indices can have bounded degree within that support. Both \(R\) and shifts commute with the projections onto total degree. Consequently
\[
\mathcal D f_{t,S}=D\left(\sum_{s=0}^S\Pi_s P_t g\right),
\]
again using the same originally relevant finite shift set; shifts disjoint from the pair give zero. The series convergence in \(L^2(v\,d\mu)\) and (9) imply \(\mathcal D f_{t,S}\to\mathcal D(P_t f)\) in \(\mathcal C\) as \(S\to\infty\).

First choosing \(t\) small and then \(S\) large thus approximates \(\mathcal D f\) by polynomial gradients. Taking spans and closures proves Theorem 2 for exactly the variational class (4). Any local polynomial support can be shifted into a sufficiently large consecutive interval, without changing \(\mathcal D f\) by (2); hence the source's upper support and degree spaces exhaust this gradient closure.

## 9. Certified bracketing and physical scope

For \(c=4/(3\sqrt\pi)\) and \(\alpha=1/2\), Gaspard and Gilbert exhibit exact finite-dimensional formulas for their upper polynomial matrix elements (their equations (52)–(53)) and for the lower polynomial-coboundary linear constraint and matrix elements (equations (58)–(61), p.22). We check the lower functional in our conventions: for a polynomial \(\psi=\chi-\tau\chi\) with \(R\psi=0\), \(g=-\psi/\varphi(E)\) satisfies \(L_0g=\psi\). Detailed balance and \(\eta=-D x_0\) give
\(\langle\eta,Dg\rangle_{\mathcal C}=2\mathbb E_\mu[x_0\psi]\) and (11) gives \(\|Dg\|^2_{\mathcal C}=2c^{-1}\mathbb E_\mu[\psi^2 E^{-\alpha}]\). Maximizing over the overall scaling of the flow, its lower bound is therefore
\[
\kappa\ge c\frac{(\mathbb E_\mu[x_0\psi])^2}
                    {\mathbb E_\mu[\psi^2 E^{-\alpha}]},
\tag{30}
\]
exactly their Eq. (59) at the square-root rate. Pair centering also gives \(\mathbb E_\mu[E\psi]=0\). All polynomial expectations here are finite.

For the square-root model, the source's lower constraint uses rational coefficients by (23), and the denominator in (30) is a rational multiple of \(\sqrt\pi\): in each polynomial monomial on the pair, integrate using the independent uniform split of \(E\), then with its Gamma\((2,1)\) density and the factor \(E^{-1/2}\). All outside polynomial expectations are rational. With the prefactor \(c=4/(3\sqrt\pi)\), the quadratic lower value optimized over any finite polynomial coefficient space is a rational multiple of \(1/\pi\). Its null directions are removed by exact rational linear algebra, as in the source, or by solving the consistent semidefinite quadratic optimization. For upper polynomial spaces the same beta integrals and Gamma half-integer moments, multiplied by \(c\), give rational matrix coefficients, so their optimized values are rational. These are the source's exact finite-algebra properties, not new integral formulas.

Theorems 1 and 2 show that these monotone finite trial bounds meet at exactly \(\kappa\) as their support and degree grow. Thus an algorithm can enumerate increasing centered lower windows and upper windows with increasing degrees, compute every finite bound with exact rational algebra and certified arbitrary-precision enclosures of \(\pi\), and stop once the certified interval width is below a requested positive rational tolerance. Such a step exists by convergence. No quantitative bound on the number of sites, degree, or arithmetic cost needed for a prescribed accuracy has been proved. The numerical extrapolation in [1] remains their numerical estimate; our result removes the theoretically possible residual gap between the limits of the two infinite hierarchies but does not assert that any particular extrapolated finite table attains a prescribed accuracy beyond its rigorous finite bounds.

The result concerns the stochastic uniform-energy-redistribution model with exponential equilibrium and rates (1). In particular, it establishes completeness of the polynomial Thomson families of [1], not merely positivity of the conductivity, which they had already established. It neither derives Fourier's law from deterministic mechanics nor proves a hydrodynamic limit, transport-rate convergence for other kernels depending separately on the two energies, or any universal approximation rate. The new mathematical mechanism is preservation and density of the exact pair and translation constraints, and we have stated the variational/local-core scope explicitly.

## References

[1] P. Gaspard and T. Gilbert, *Complementary variational principles for the thermal conductivity of stochastic energy exchange processes*, arXiv:2612.22591v1, December 14, 2026, https://arxiv.org/abs/2612.22591v1. Explicit unresolved convergence in §5.4 (p.14, after Eq. (41)), §8.3 (p.24), and §9 (p.27); specific kernel (45)–(46), admissible flows (56)–(61).

[2] A. Shapira, *A Thomson-type variational principle for diffusion coefficients*, arXiv:2606.04636v2, June 30, 2026, https://arxiv.org/abs/2606.04636v2. Theorem 3.7 (lattice-gas Thomson principle) is a direct antecedent of [1].

[3] L. Gross, *Logarithmic Sobolev inequalities*, American Journal of Mathematics **97** (1975), 1061–1083, DOI 10.2307/2373688. Classical Gaussian semigroup hypercontractivity (Nelson) and its logarithmic-Sobolev characterization.

[4] M. Sasada, *Thermal conductivity for stochastic energy exchange models*, arXiv:1611.08866, https://arxiv.org/abs/1611.08866. Prior characterization of static conductivity versus the gradient condition.

## Reproducible finite structural diagnostic

The companion diagnostic enumerates fixed total degrees 1–6 on finite coefficient windows of radii 0–3. Over these 24 finite tests, there are 3,002 labeled coefficient edges, 2,607 vertices, and 711 exact fundamental cycles. Every computed signed cycle satisfies both integer zero-sum constraints and its finite translation antiderivative recovers the coefficient coboundary exactly. A separate 9,206 edge-pair gap-comparison test and 33,399 explicit one-gap-step particle-transfer tests all pass. These tests target the incidence and gap geometry used in §§5–6; they are finite falsification checks, not the infinite-graph density proof. Diagnostic Python SHA-256 d2589dc200d2cd3f4edabdcf3628e41203b3e33ef4bc192daa70919294fc3dfe; output SHA-256 90efa3803551b8cfbcec63682834f87236362e7465102248aeafd458c652a9c2.
