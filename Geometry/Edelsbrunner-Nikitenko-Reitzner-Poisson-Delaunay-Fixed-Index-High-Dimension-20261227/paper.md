# Poisson–Delaunay generalized Morse intervals: exact high-dimensional asymptotics for every fixed pair of indices
AI-assisted manuscript dated 27 December 2026. Two independent internal mathematical/source audits passed; priority provisional. This is a sharp fixed-index resolution of the first question on interval constants, not the full growing-index problem or a claim about total face numbers.

## Source, prior and statement
H. Edelsbrunner, A. Nikitenko, M. Reitzner, *Expected sizes of Poisson–Delaunay mosaics and their discrete Morse functions*, Adv. Appl. Probab. 49 (2017), 745–767, arXiv:1607.05915 (https://arxiv.org/pdf/1607.05915), §6 Question1 printed p18 asks asymptotics of C^d_{l,k} and D^d_j as d→∞. Lemma10 p13 and Eq16 earlier give interval intensity in terms of spherical simplex volume moments weighted by the number of visible facets. Their reflection method p12 and explicit d≤4 formulas are prior. We use their entire stochastic representation and the classical affine and spherical Blaschke–Petkantschin formula of Schneider–Weil (Theorems7.2.7,7.3.1). The team's concurrent Bauer–Schneider–Weil circumball coefficient manuscript already evaluates C^d_{l,l} exactly for arbitrary finite d,l; credit that result, not claimed here. The present theorem gives the genuinely distinct all-fixed-index high-d off-diagonal asymptotics, and evaluates diagonal asymptotic prefactors directly by a local Gram-matrix calculation (also independently checks the diagonal parent).

Conventional exact source and specialist-index queries found no matching fixed-index off-diagonal asymptotic. Live exact source-ID repo search returned zero immediately before this work; parent diagonal manuscript is concurrent and explicitly cited. Prior related Poisson–Voronoi face numbers are substantial: Kabluchko–Thäle–Zaporozhets arXiv1805.01338v3 Theorem1.23 and 1.25 give exact expected f-vectors of stationary Poisson–Voronoi typical cells via polarity and asymptotics of fixed low-dimensional faces; Kabluchko arXiv2110.08201 studies fixed and linearly growing faces for distance exponent fixed, not the present signed intervals. Irlbeck–Müller arXiv2506.02607 Theorem6 gives the same regular-simplex exponential base for number of fixed-codimension faces of a typical Poisson–Voronoi cell *in probability*, and explicitly promises finer asymptotics in forthcoming work. Their regular-volume estimates, Proposition7 typical near-regular faces, and the simpler exponential base itself as related geometric prior are credited. No novelty claim for Poisson–Voronoi f-vector questions. Separate prior weighted Delaunay k≤2 and top-dimensional simplex volume asymptotics do not use the signed fixed-index moment limit below. Priority provisional, direct specialty archives incomplete.

Set ω_j=jκ_j=2π^{j/2}/Γ(j/2), κ_j=π^{j/2}/Γ(1+j/2). For each fixed pair 1≤l≤k, let d≥k be ambient dimension. Define
\[
 L_l=\sqrt{l+1}\left(\frac{l+1}{l}\right)^{l/2},
 \quad A_l=\frac{\Gamma(l)}{(l+1)!}\frac{\sqrt{2l}(2\pi)^{(l-1)/2}}{(l+1)^{l/2}}.
\]
Then the exact asymptotic equivalent is
\[
 \boxed{C^d_{l,k}\sim {k-1\choose l-1}A_l\,d^{(l-1)/2}L_l^d,\qquad d\to\infty.}
\tag{1}
\]
In particular C^d_{l,k}/C^d_{l,l}→binom(k−1,l−1) for every fixed pair, and C^d_{l,k}^{1/d}→L_l. For l=1 this gives C^d_{1,k}∼2^{d−1}, uniform over any fixed finite range of k, with equality at k=1 for every d. C^d_{0,0}=1 and C^d_{0,k}=0 for all k≥1 (the latter also prior).

Here C^d are the source intensities at unit Poisson intensity, normalized per unit ambient volume of centers of the largest simplex of the interval. With arbitrary intensity λ they multiply by λ. No uniform claim for k or l growing with d; in particular the source total simplex count D_j^d involves all upper indices k up to d and cannot be inferred by summing only fixed-index asymptotics.

## 1. Exact signed integral and intensity
For a nondegenerate simplex u_0,...,u_k∈S^{k−1}, let α_i be affine barycentric coordinates of 0, sum α_i=1. Almost surely none is zero, and facet i is visible exactly if α_i<0. A single positive coefficient is impossible because then its corresponding unit vector would equal a positive linear combination of the other unit vectors with total coefficient <1. Thus negative count m=k−l leaves l+1 positive coefficients with l≥1.

Write Δ_j for unsigned j-dimensional simplex volume, b_{ab}=∏_{i=a-b+1}^a ω_i/∏_{i=1}^b ω_i. Let M_{l,k}(p) denote the unnormalized (surface Lebesgue product) integral of Δ_k^p with exactly l+1 positive barycentric coefficients. Let M(l,s) be the critical restricted integral on (S^{l−1})^{l+1}, all coordinates positive, as evaluated exactly in the concurrent circumball parent. By ENR, or affine/spherical BP and Mecke with empty ambient ball,
\[
 C^d_{l,k}=\frac{b_{dk}(k!)^{p}\Gamma(k)}{d(k+1)!\kappa_d^k}M_{l,k}(p),\quad p=d-k+1.
\tag{2}
\]
Indeed the radial factor is r^{dk−1}e^{-κ_dr^d} and unordered tuples divide by (k+1)!, giving the factor Γ(k)/(dκ_d^k). The normalized ENR E_{l,k}^d multiplies by ω_k^{k+1} to give M_{l,k}(p), verifying their Factor(k,d) identically. For l=k, M_{k,k}(p)=M(k,p).

## 2. New deterministic signed-volume maximum
Fix labels for l+1 positives, m=k−l≥1 negatives. For a nondegenerate tuple their positive vertices span an affine l-plane L+h where L is linear and h∈L^⊥. Decompose each positive vertex as h+r a_i where r=√(1−|h|²), a_i∈S^{l−1} in L. Decompose negatives as z_j+v_j where z_j∈L, v_j∈L^⊥; matrix V has columns v_j, j=1,...,m. Let t_j be negative absolute barycentric weight divided by sum positive weights. Then t_j>0, T=Σt_j<1, and h=Vt, since projection of positive vertices is h. Positive normalized tangent target is Σ t_j z_j/r, which must lie in the relative interior of the simplex of a_i.

The volume factorizes by the edge determinant, discarding tangential components of the m extra edge columns against the l positive edge columns:
\[
 \Delta_k=\frac{l!}{k!}\Delta_l(a)r^l\,|\det(v_1-h,\ldots,v_m-h)|
 =\frac{l!}{k!}\Delta_l(a)r^l|\det V|(1-T).
\tag{3}
\]
The last equality uses rank-one determinant lemma, also valid for singular V by continuity; nondegenerate tuple forces invertible V. Hadamard gives |det V|≤∏|v_j|≤1. The usual regular-simplex maximum on S^{l−1} is Δ_l≤L_l/l!, with equality only at centered regular simplex (proof in §5), and r≤1. Hence
\[
 \sup_{\text{fixed strict sign pattern}}\Delta_k=L_l/k!.
\]
The supremum is approached by setting z_j=0, v_j orthonormal, t_j=ε>0, h=Vt and a_i regular; tangent target 0 is interior and T<1. Exact equality is possible in the closure only when T=0, h=0, all z_j=0, V orthonormal and positive group centered regular. Thus every sequence of sign-pattern tuples with volume approaching L_l/k! clusters (up to rotations) at precisely these configurations: in (3) each normalized factor belongs to [0,1] and must tend to 1; in particular T→0, r→1, |det V|→1 and Δ_l→maximum. More formally nondegenerate limits have sign weak inequalities by continuous barycentric coordinates; degeneracy would force volume zero. This gives a uniform strict volume gap on complement of any sufficiently small neighborhood of the described compact maximizer set, even though strict sign domain is open.

This characterization is distinct from unconstrained inscribed regular-simplex extremum: the maximizing shape on an off-diagonal stratum approaches a regular positive l-simplex with m orthonormal, perpendicular extra vertices. The extra negative weights tend to zero. It is the source of the different exponential base by lower index.

## 3. Restricted spherical disintegration
For m≥1 we derive the following asymptotic with all constants. Define
\[
 Z_{p,l,m}=\int_{B_l}(1-|z|^2)^{(p+m-1)/2}\,dz
 =\pi^{l/2}\frac{\Gamma((p+m+1)/2)}{\Gamma((p+m+l+1)/2)},
\]
\[
 W_{p,m}=\int_{(S^{m-1})^m}|\det(w_1,\ldots,w_m)|^{p+1}\,d\sigma^m
 =\omega_m^m\prod_{i=1}^m\frac{\Gamma((p+1+i)/2)\Gamma(m/2)}
 {\Gamma(i/2)\Gamma((p+1+m)/2)}.
\tag{4}
\]
The second identity follows by Gram–Schmidt: squared distance of independent uniform vector to previous span has beta law with parameters i/2,(m−i)/2 when remaining normal space has dimension i, independent in law of preceding columns; integrate successively. The i=m factor is exactly1, also m=1 gives W=2 (counting measure S^0).

Let \(\widehat M_{l,k}(p)=M_{l,k}(p)/\binom{k+1}{l+1}\) be one specified strict sign pattern. We prove
\[
 \widehat M_{l,k}(p)\sim
 b_{kl}(l!)^m\left(\frac{l!}{k!}\right)^p M(l,p+m)
 \frac{\Gamma(p+1)}{\Gamma(p+m+1)} Z_{p,l,m}^{\,m}W_{p,m}.
\tag{5}
\]
Here p→∞, l,k fixed; the argument permits real p large, although d gives integer p.

Apply affine BP of the first l+1 positive vertices, restricted to ambient unit spheres. Locally on |h|<1 the measure in variables h,L,a is
\[
 b_{kl}(l!)^m \Delta_l(a)^m r^{lm+(l+1)(l-2)}\,dh\,d\nu_l(L)\,d\sigma^{l+1}(a).
\tag{6}
\]
To verify, use ordinary affine BP for l+1 Euclidean points, disintegrate the affine plane by its perpendicular shift h and Haar probability orientation. Its Jacobian is b_{kl}(l!)^m Δ_l(y)^m, where y coordinates in L. For each y_i=s_i a_i, polar measure s_i^{l−1}ds_i dσ; ambient radius is R_i=√(|h|²+s_i²), so ds_i/dR_i=R_i/s_i. Restriction to R_i=1 gives s_i=r and radial factor r^{l−2} per point; Δ_l(y)^m=r^{lm}Δ_l(a)^m. More rigorously apply affine BP to independent thin smooth radial shells approximating surface measure, with continuous compactly supported test functions localized in a chart with |h| bounded away from1. The inner radial Jacobian stays bounded there, and DCT proves (6), first for continuous tests then measurable by measure uniqueness. Plane/radius degeneracies are outside the local neighborhood of §2, suffice for the Laplace argument. This includes l=1 with S^0 counting measure and ordinary one-dimensional two-ray polar coordinates.

For each negative unit vector write v_i=√(1−|z_i|²)w_i. Sphere area element in these coordinates is (1−|z_i|²)^{(m−2)/2} dz_i dσ(w_i). This follows by ordinary surface Jacobian graph calculation: tangent sphere factor (√(1−|z|²))^{m−1}, z tangent metric I+zz^T/(1−|z|²) determinant 1/(1−|z|²), product stated; m=1 branches w=±1. Haar orientation integral is1 since all expressions are rotationally invariant. Now substitute h=Vt, dh=|det V|dt, and use (3). Write β=lm+(l+1)(l−2). Up to the fixed leading factor b_{kl}(l!)^m(l!/k!)^p, the exact local integrand is
\[
 \Delta_l(a)^{p+m}r^{lp+\beta}(1-T)^p
 |\det(w_1,\ldots,w_m)|^{p+1}
 \prod_{i=1}^m (1-|z_i|^2)^{(p+m-1)/2}.
\tag{7}
\]
Its domain has t_j>0,T<1 and tangent target Σt_j z_j/r strictly inside simplex a, with the previously chosen neighborhood restriction. The additional Jacobian is |det V|, yielding exponent p+1 not p.

To justify matched asymptotic, drop restrictions except t>0,T<1 and all independent factor domains, provisionally replace r^{lp+β} by1. The unrestricted t integral equals Γ(p+1)/Γ(p+m+1) by simplex beta integral. The a integral over all spheres is asymptotic to M(l,p+m), since the unique volume maximizers are centered regular simplices, and the critical sign condition holds throughout a neighborhood. Under normalized product probability measures of these factors, a approaches regular maximizer orbit, z_i→0, w columns approach orthonormal, and pT is tight (indeed T has Beta(m,p+1) distribution, E pT≤m). These claims follow from compactness/maximizer gap for a and w, and explicit beta integral for z; any open neighborhood of maximizer has positive measure, so normalization has the correct exponential rate. Then h=Vt has |h|≤T, and p|h|²→0 in probability, ensuring r^{lp+β}→1 in probability. For p large exponent lp+β≥0, this factor is bounded by1. The tangent target norm ≤T max |z_i|/r→0 in probability; simplices near the regular orbit contain a common radius ball about 0 (compactness and continuity of facet support distances), so positive sign condition holds with probability→1. All localized restrictions likewise hold with probability→1. Bounded convergence gives integral relative factor→1.

The portion of original sphere integral outside this neighborhood is exponentially negligible by §2; the right side of (5) is of size (L_l/k!)^p times polynomial in p by §5's ordinary Laplace formula (or even just its exponential rate and explicit gamma factors). Thus the local derivation suffices globally, with no unverified coarea behavior at |h|=1. This proves (5).

## 4. Cancellation to the simple binomial ratio
Combine (2) and (5) and divide by the exact diagonal C^d_{l,l} (whose exponent is p+m=d−l+1). All factorial and label factors cancel, including
\[
 \frac{(l+1)!}{(k+1)!}{k+1\choose l+1}=\frac{1}{m!},\qquad
 b_{dk}b_{kl}/b_{dl}=b_{d-l,m}.
\]
Consequently
\[
 \frac{C^d_{l,k}}{C^d_{l,l}}\sim
 \frac{\Gamma(k)}{\Gamma(l)m!}
 b_{d-l,m}\kappa_d^{-m}
 \frac{\Gamma(p+1)}{\Gamma(p+m+1)}Z_{p,l,m}^mW_{p,m}.
\tag{8}
\]
Let R=Σ_{r=l}^{k−1}r=lm+m(m−1)/2. With fixed indices, Stirling ratios give
\[
 b_{d-l,m}\kappa_d^{-m}\sim
 \frac{d^{m+R/2}(2\pi)^{-R/2}}{\prod_{i=1}^m\omega_i},
 \quad \frac{\Gamma(p+1)}{\Gamma(p+m+1)}\sim d^{-m},
 \quad Z^m\sim(2\pi/d)^{lm/2},
\]
\[
 W_{p,m}\sim (2\pi^{m/2})^m
   \left(\prod_{i=1}^m\Gamma(i/2)\right)^{-1}
   (d/2)^{-m(m-1)/4}.
\]
The last constant divided by ∏ω_i equals π^{m(m−1)/4}×2^{m(m−1)/4}, which precisely cancels the remaining (2π) exponents. All powers of d cancel as well. Thus the factor after Γ(k)/[Γ(l)m!] tends to1, giving binom(k−1,l−1). This is an exact relative asymptotic with no unknown constant.

## 5. Independent exact diagonal prefactor: local Gram Laplace
For completeness, for each fixed l calculate M(l,s) as s→∞. The case l=1 is exactly M(1,s)=2^{s+1}. Let l≥2. Write U=[u_0,...,u_l], u_i∈S^{l−1}, G=U^TU, and
\[
 H=\frac{l}{l+1}G+\frac{1}{l+1}{\bf1}{\bf1}^T.
\]
It is Gram matrix of the l+1 unit columns (√(l/(l+1))u_i,1/√(l+1)). Thus Δ_l=(L_l/l!)√det H. Hadamard gives determinant≤1, equality iff H=I, equivalent to all off-diagonal entries of G equal −1/l. Then U is a centered regular simplex (Σu_i=0 by Gram identity) and the ordered maximizers form a single O(l) orbit with trivial stabilizer since the vectors span R^l. This orbit is compact and lies strictly inside the all-positive barycentric domain. Its induced Riemannian volume in the product of spheres is
\[
 \operatorname{vol}(\mathcal O)=
 \left(\frac{2(l+1)}{l}\right)^{l(l-1)/4}\prod_{i=1}^l\omega_i.
\tag{9}
\]
Indeed at regular simplex Σu_i u_i^T=(l+1)I/l, so tangent skew matrix A has squared norm Σ|Au_i|²=(l+1)||A||_F²/l. Frobenius volume of O(l) is 2^{l(l−1)/4}∏ω_i: the fibration O(j)→S^{j−1} by first column has fiber O(j−1), horizontal tangent min Frobenius norm √2 times spherical tangent norm, and both metrics invariant. Inductively multiply 2^{(j−1)/2}ω_j, with O(1) two points. Scaling to induced metric gives (9).

Let \(e=(\delta G_{ij})_{i<j}\) at regular simplex. Its image is hyperplane Σ_{i<j} e_ij=0 because Σu_i=0. The derivative J: tangent product→edge coordinate space has kernel exactly tangent to O(l) orbit: if δG=U^TδU+δU^TU=0, then Ux=0 implies U^TδU x=0, hence δU x=0 since U^T injective. Therefore δU=A U for some A and δG=0 forces A skew. For arbitrary edge coordinates b=(b_ij), J* b has i-th tangent component projection of Σ_{j≠i} b_ij u_j onto u_i^⊥. Using regular Gram,
\[
 \|J^*b\|^2
 =\frac{l+1}{l}\left(2\sum_{i<j}b_{ij}^2-\frac1l\sum_i(\sum_{j\ne i}b_{ij})^2\right).
\]
Let R be unsigned vertex–edge incidence of complete graph K_{l+1}, RR^T=(l−1)I+11^T, eigenvalues 2l on constants and l−1 with multiplicity l. Thus JJ* has zero eigenvalue on constant edges, eigenvalue (l+1)^2/l² with multiplicity l, and 2(l+1)/l with multiplicity (l+1)(l−2)/2. The latter multiplicity follows dimension #edges−(l+1), valid for l=2 as zero.

Since H=I offdiag perturbation at first order equal (l/(l+1))e and exact diagonal1, log Δ_l=log(L_l/l!)−(1/2)(l/(l+1))² Σ e_ij²+O(||e||³). In normal directions to maximizer orbit the negative Hessian of log Δ therefore has positive eigenvalues 1 (mult l) and 2l/(l+1) (mult (l+1)(l−2)/2). Its normal dimension is s_l=l(l+1)/2−1=(l−1)(l+2)/2. The Hessian is uniform along orbit by orthogonal invariance. Compactness gives strict global maximum gap away from any tubular neighborhood; within tube smooth Taylor with uniform cubic error and positive Hessian provides standard Gaussian dominated limit by scaling normal coordinates by s^{-1/2}. More explicitly, use compact finite charts of normal bundle with volume Jacobian tending uniformly to1 at zero, choose small fixed tube where quadratic loss dominates cubic, and dominated convergence to Gaussian integral on all normal fibers. This proves
\[
 M(l,s)\sim
 \left(\frac{L_l}{l!}\right)^s
 \left(\frac{2\pi}{s}\right)^{s_l/2}
 \sqrt{2}\left(\frac{l+1}{l}\right)^{(l^2-l-1)/2}
 \prod_{i=1}^l\omega_i.
\tag{10}
\]
The constant is vol orbit (9) divided by square root of Hessian determinant. Direct l=1 counting matches (10), since s_1=0 and the prefactor equals2.

Take s=d−l+1 and apply (2) diagonal. The remaining b_{dl}κ_d^{-l}∼d^{l+l(l−1)/4}(2π)^{-l(l−1)/4}/∏ω_i, by gamma ratios. Multiplying by (2π/s)^{s_l/2}, 1/d from (2), and Euler factorials gives polynomial d^{(l−1)/2}, and net (2π)^{(l−1)/2}. Also L_l^s=L_l^d L_l^{1−l}; multiplication by √2((l+1)/l)^{(l²−l−1)/2} reduces exactly to √(2l)/(l+1)^{l/2}. This yields diagonal A_l stated in (1), independent of parent coefficient formula, and combining §4 proves the theorem.

## 6. Limits
The source asks both interval and total simplex counts; (1) gives **every fixed lower and upper index**, with exact equivalent and a universal binomial ratio, but not growing k or l, nor total D_j^d. Since D_j^d involves upper bounds up to ambient d, fixed-index asymptotics alone cannot sum it. Classical and recent typical Voronoi cell results already address other expected or typical face regimes; do not claim those new. The stochastic representation and low-dimensional exact constants are prior. The new mechanism is off-diagonal signed-volume extremizing geometry followed by a positive/negative support split and exact local disintegration, which forces all dimension-dependent gamma prefactors to cancel. No publication or public edits; independent review required.