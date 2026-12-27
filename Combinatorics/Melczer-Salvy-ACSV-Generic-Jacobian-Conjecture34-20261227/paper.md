# Melczer–Salvy Conjecture 34: generic algebraic obstruction and a repaired torus theorem for analytic combinatorics

Candidate manuscript for independent mathematics and source audit, 2026-12-27. This addresses a literal complex-Jacobian conjecture and proves a separate saturation-based replacement in arbitrary dimension at degree at least seven. No external priority or software complexity claim.

## 1. Primary source and precisely distinguished domains

S. Melczer and B. Salvy, *Effective Coefficient Asymptotics of Multivariate Rational Functions via Semi-Numerical Algorithms for Polynomial Systems*, Journal of Symbolic Computation 103 (2021), 234–279, DOI10.1016/j.jsc.2020.01.001, arXiv:1905.04187v2, https://arxiv.org/pdf/1905.04187. In the primary preprint §3.2 Definition29 defines a property of degree-D polynomials to be generic if it holds outside a proper algebraic subset of the full coefficient space (for every positive degree). In §3.3, after Eqs.(15)–(19), they explicitly define W to be the set of **complex** solutions and discuss its real part \(W_{\mathbb R}\) and restricted real part \(W_{\mathbb R}^*\) with \(a_j^2+b_j^2\ne0\). The real minimality problem asks for solutions with \(0<t<1\). Their simplifying assumption (J2) is full row rank of the Jacobian of (15)–(19) at its solutions, not just those real eligible solutions. Conjecture34 on preprint p.22 says (J2) holds generically. The paper subsequently uses complex polynomial solving in its complexity argument, so the unrestricted algebraic domain matters. Our disproof is of this literal all-complex-solutions assumption. It is not a counterexample to real minimality or a proof that any concrete numerical implementation returns incorrect asymptotics.

The later K. Lee, S. Melczer and J. Smolčić, *Homotopy techniques for analytic combinatorics in several variables*, SYNASC2022, arXiv:2208.04490v2, https://arxiv.org/pdf/2208.04490, Remark1.7, p.7, explicitly corrects the old assertion that both multipliers \(\nu_1,\nu_2\) must be nonzero; at least one suffices, and they introduce the second chart (8′). They also explain that the extra Jacobian assumption is mainly for complexity; extra equations can give extra irrelevant solutions. J. Smolčić, *Algorithms for Analytic Combinatorics in Several Variables*, Waterloo 2023 thesis, §3.1.2, https://dspacemainprd01.lib.uwaterloo.ca/server/api/core/bitstreams/c4faa627-b3a1-438d-b0ea-20f21f11d173/content#page=38, likewise credits the chart correction. All of that is prior, not the contribution here. The relevant real condition \(t\in(0,1)\) was already part of the original minimality test. Our replacement theorem proves generic regularity and finiteness of projection-critical candidates on a corresponding algebraic torus, not a first discovery that real t=0 is irrelevant.

We assume H has real coefficients (as in the original rational/input-integer setting). All generic claims are algebraic in the coefficient vector: we can extend its coefficients formally over \(\mathbb C\), prove exclusion outside a proper complex algebraic subset, then restrict to real/rational coefficients. Real polynomials belonging to the resulting Zariski-open set exist since real space is Zariski dense; likewise rational coefficient vectors are Zariski dense.

**Theorem A (literal obstruction).** For every number of variables \(n\ge4\) and every positive degree D, the original complex system (15)–(19) for generic real-coefficient H of degree D has a solution with \(t=0\) at which its Jacobian loses at least \(n-3\) rows of rank. Hence Conjecture34 as literally stated is false. The obstruction occurs even if every \(a_j^2+b_j^2\ne0\) and H(0)≠0. It disappears from the real minimality domain \(0<t<1\).

**Theorem B (repaired theorem).** For every fixed n≥1 and every degree \(D\ge7\), generically H has regular nonzero-coordinate critical points, and the complex system (15)–(19) restricted to
\[
t\ne0,\qquad \prod_j(a_j^2+b_j^2)\ne0
\tag{1}
\]
has full row rank at all its solutions. Moreover on this restricted variety the critical locus of the projection to t is finite. Consequently for such generic real H with H(0)≠0 the original smooth-critical-point minimality problem can be reduced to checking finitely many complex algebraic candidates, retaining the real points with \(0<t<1\), using both multiplier charts or equivalently projective dependence equations. We prove only this geometric regularity and set-theoretic finiteness, not the old unsaturated Jacobian statement, not a nonsingular square-system Kronecker bound or numerical complexity theorem, and not a guarantee that the separate analytic hypotheses for coefficient asymptotics hold. The corrected assertion also holds for degree D=1 by an explicit proof below; degrees 2–6 are not settled here. The degree bound seven in the general proof is a sufficient independent first-jet interpolation bound, not a sharp threshold.

## 2. Polynomial complexification and critical block

For real-coefficient H write \(H(x+iy)=H_R(x,y)+iH_I(x,y)\) for its real and imaginary polynomial parts. To complexify, regard x,y and the coefficients of these polynomials as algebraic variables; for real H coefficients the polynomial identities
\[
H_R(x,y)+iH_I(x,y)=H(x+iy),\quad
H_R(x,y)-iH_I(x,y)=H(x-iy)
\]
hold even when x,y are now complex. Make the invertible complex-linear change
\[
u=a+ib,\quad v=a-ib,\quad U=x+iy,\quad V=x-iy,\quad
\lambda=\lambda_R+i\lambda_I,\quad \mu=\lambda_R-i\lambda_I.
\]
Write \(P_H(z)=(z_j H_j(z))_{j=1}^n\), where \(H_j=\partial H/\partial z_j\). Adding and subtracting the original Eqs.(15)–(17), using the elementary derivative identities, gives exactly
\[
H(u)=0,\quad P_H(u)=\lambda\mathbf1;\qquad
H(v)=0,\quad P_H(v)=\mu\mathbf1.
\tag{2}
\]
For example \(a_j\partial_{x_j}(H_R+iH_I)+b_j\partial_{y_j}(H_R+iH_I)=(a_j+ib_j)H_j(a+ib)\). The two directions are independent after complexification; for real a,b they become conjugate naturally. Equations (18)–(19) become
\[
H(U)=H(V)=0,\qquad U_j V_j=t u_jv_j \ (1\le j\le n).
\tag{3}
\]
These transformations are invertible constant row operations and variable changes on the equations, preserving full-rank tests. In particular (1) becomes exactly \(t\ne0\) and all coordinates of u,v nonzero; then (3) forces every coordinate of U,V nonzero as well. In the original all-complex variety no t or coordinate saturation was imposed in Assumption J2.

We establish basic generic critical-block facts in every degree D≥1. Let \(M=\binom{n+D}{n}\) be the dimension of all complex polynomials of degree ≤D, including affine lower terms, restricting at the end to polynomials of exact degree D. At each fixed z in the torus \((\mathbb C^*)^n\), first jets of H at z are arbitrary (affine polynomials suffice). The n linear conditions \(H(z)=0\) and \(P_H(z)\in\mathbb C\mathbf1\) have independent rank n. The incidence variety over the torus is a rank-\((M-n)\) vector bundle in the coefficient variables and is irreducible of dimension M. The condition that the n equations in z (after omitting λ and using differences of components of \(P_H\)) have singular Jacobian is a proper closed algebraic condition in this incidence: one regular witness is
\[
H_0(z)=1-\sum_{i=1}^n z_i^D.
\]
Its critical points satisfy \(z_i^D=1/n\) for every i, and are in the torus. Linearize with \(d\zeta_i=dz_i/z_i\). The differential of H is \(-D/n\sum d\zeta_i\), and the log-gradient component differentials are \(-D^2/n\,d\zeta_i\). Thus the n equations (value and differences) have invertible Jacobian. Since the incidence is irreducible, the singular locus just described has dimension at most M−1; its image closure under coefficient projection also has dimension at most M−1. This proves all torus critical points regular for generic coefficients. They are then isolated, hence finite because a quasi-affine algebraic set of dimension zero is finite. Existence holds generically too: the same H0 regular witness and complex implicit function theorem show that the coefficient image contains a nonempty Euclidean-open neighborhood; the image is constructible (Chevalley's theorem), hence dense and contains a nonempty Zariski-open subset. At any critical point the addition of λ and its defining equation preserves nonsingularity of the square (n+1) system in (z,λ) by eliminating that variable.

No critical points off the torus occur generically: if z has nonempty proper support I, \(H(z)=0,P_H(z)=\lambda\mathbf1\) imply λ=0 and \(H_i(z)=0\) for all i∈I. These are |I|+1 independent affine jet constraints on H restricted to the coordinate face. The variable stratum has dimension |I|, so its incidence image closure has dimension at most M−1. The zero-vector case is excluded by H(0)≠0, a generic condition. Similarly singular points of H anywhere are excluded generically by H=0 and the n derivative constraints (n+1 independent constraints for fixed point, with n point variables). Hence every torus critical point generically has λ≠0 as well. All these generic assertions can be intersected finitely. This independent argument also explains the related source's prior generic critical-point regularity in Prop.30; no novelty claimed for this basic block fact.

## 3. Theorem A: generic rank loss from the discarded zero-t fiber

For generic H of positive degree, H(0)≠0 and the restrictions of H to its first and second coordinate axes are nonconstant. This is a nonempty Zariski-open condition, since e.g. their leading degree-D coefficients can be nonzero. Each has a complex root, necessarily nonzero. Let \(\xi,\eta\) be these roots; choose
\[
U=(\xi,0,\ldots,0),\qquad V=(0,\eta,0,\ldots,0),\qquad t=0.
\]
Then H(U)=H(V)=0, and \(U_jV_j=0=t u_jv_j\) for all j. Independently choose any generic critical point u from §2, and take v=u and μ=λ. Thus (2)–(3) have a complex solution with all u_jv_j≠0. This meets even the original nonzero-condition imposed on a,b in the *restricted real* discussion, as it is \(a_j^2+b_j^2=u_jv_j\).

In the differential of \(U_jV_j-t u_jv_j\) for every \(j\ge3\), both U_j,V_j and t vanish. The row is just \(-u_jv_j\,dt\), a nonzero multiple of the same dt linear functional. Thus the \(n-2\) such rows contribute at most one independent row, so the total Jacobian fails full row rank by at least \(n-3\). This is an obstruction at actual affine complex solutions, not infinity, and persists for every H in a nonempty Zariski-open subset in every positive degree. It proves Theorem A for n≥4. In degree 1 one can even take arbitrary \(H=h_0+\sum h_j z_j\) with all h nonzero and choose \(u=v\) with \(u_j=-h_0/(n h_j)\). Axis roots \(\xi=-h_0/h_1,\eta=-h_0/h_2\) give the same explicit witness.

There is no analogous assertion that these t=0 points are real: if x,y are real, t=0 and Eq.19 force x=y=0, contradicting H(0)≠0. So the original paper's statement that 0 is not in the projection of \(W_{\mathbb R}\) is correct. It is the guess about full rank everywhere on the **complex** variety used for algebraic solving that fails. We do not infer that these particular t=0 points satisfy the old square extended critical equations (20), nor claim those equations must be positive-dimensional in any degree just from this example. The rank assumption itself is the disproof target.

## 4. First-jet interpolation needed for a repaired genericity theorem

We give an elementary interpolation fact. For any s distinct points \(z^{(1)},\dots,z^{(s)}\in\mathbb C^n\), arbitrary prescribed values and first derivatives of a polynomial at them can be realized by a polynomial of degree at most \(2s-1\). For each ordered pair i≠j choose an affine linear form \(\ell_{ij}\) vanishing at \(z^{(j)}\) but nonzero at \(z^{(i)}\). The polynomial
\[
B_i(z)=\prod_{j\ne i}\ell_{ij}(z)^2
\]
has degree \(2s-2\), has zero value and all first derivatives at every other point, and is nonzero at its own point. Multiplication by a suitably chosen affine polynomial \(L_i\) allows the value and gradient of \(B_iL_i\) at \(z^{(i)}\) to be prescribed independently: first prescribe \(L_i(z^{(i)})\) using the nonzero value factor, then solve linearly for its gradient using the product rule. Summing gives all specified jets. Thus for D≥7, jets at any ≤4 distinct points are independent surjective linear measurements on the coefficient space. At torus points this is equally true for H and its log-gradient \(P_H\), whose coordinates are merely nonzero-scaled first derivatives. The property holds uniformly as an algebraic rank statement for every distinct-point configuration, no generic-position assumption about the points themselves.

We use standard elementary dimension facts over \(\mathbb C\): for a constructible parameter stratum of dimension b and surjective linear measurement to a fixed space of jets of dimension J, constraints on those jets of codimension h give incidence dimension at most b+M−h. Indeed each jet fiber in coefficient space has constant dimension \(M-J\), and the target subset has dimension \(J-h\); local trivialization on nonzero minors or the fiber dimension theorem gives the bound. The image of a constructible incidence of dimension ≤M−1 has proper closure in coefficient space. For dimension ≤M the generic fibers of the projection to coefficient space are zero-dimensional or empty (for each irreducible component, nondominant ones can be removed; dominant ones have generic fiber dimension dim component−M), hence finite. All strata used below are algebraic or locally closed, with only finitely many collision patterns; these conclusions apply to their closures or constructible projections as appropriate.

## 5. Full rank of the saturated system for D≥7

Restrict to a generic H satisfying §2's elementary critical-block facts including smoothness of H=0 and nonzero critical λ. Fix any solution of (2)–(3) in region (1) and put \(c_j=u_jv_j\ne0\). The n product equations in (3) can locally (indeed globally on the torus) eliminate V via
\[
V_j=\frac{t c_j}{U_j}.
\tag{4}
\]
Their Jacobian in the eliminated coordinates V is diag U_j invertible. The original critical blocks in u,λ and v,μ are nonsingular and separate. Thus full row rank of the full system is equivalent to independent differentials of the two remaining H equations as functions of U,t at fixed u,v. Write \(p=P_H(U),q=P_H(V)\), both nonzero by smoothness, and use log differentials \(dU_j/U_j,dt/t\). The two gradient rows are
\[
(p,0),\qquad (-q,\sum_j q_j).
\tag{5}
\]
They are linearly dependent exactly when \(p,q\) are proportional nonzero vectors and \(\sum_j q_j=0\) (and then \(\sum_j p_j=0\) too).

In a rank defect, neither U nor V can equal either original critical point u or v: at those points the coordinate sum of log-gradient is \(n\lambda\) or \(n\mu\), nonzero. Split the possibilities \(u=v\) or not; let b_c=1 or 2 denote the number of distinct original critical points. Their positions contribute \(b_c n\) free coordinates and their critical-point jet conditions contribute \(b_c n\) independent constraints on H (one value and n−1 equalities of log-gradient coordinates each). Critical multipliers are determined by the jets and never add dimension.

**Case U≠V.** The distinct jet points are the \(b_c\) original critical points and U,V (at most four). Once u,v are fixed, freely choosing (U,t) determines V by (4), with ≤n+1 complex dimensions. At U,V the values must both vanish, imposing 2 conditions. The possible pair \((p,q)\in(\mathbb C^n)^2\) where both are nonzero, proportional and both sum to zero has dimension n: choose \(p\) in the sum-zero hyperplane, dimension n−1, and a nonzero scalar q/p, dimension1. (When n=1 it is empty, and there is no such rank defect.) Its codimension in 2n is n. Thus the additional independent jet codimension is n+2, by §4 interpolation, which exceeds the added variable dimension n+1 by one. The total incidence dimension is at most
\[
M+b_c n+(n+1)-[b_c n+(n+2)]=M-1.
\]

**Case U=V.** This point is distinct from u and v as above. Relations \(U_j^2=t c_j\) determine U from t up to finitely many coordinate signs, so this adds one dimension to the original critical-point position variables. Rank defect now requires \(H(U)=0,\ \sum_j U_jH_j(U)=0\), two independent linear jet constraints at a new torus point. Again interpolation yields incidence dimension at most \(M+b_c n+1-(b_c n+2)=M-1\).

There are finitely many cases, so removing their coefficient-image closures yields a nonempty Zariski-open set where no rank defect anywhere on the saturated variety is possible. Together with the generic critical-block regularity and elimination (§2, (4)), this proves full row rank throughout the region (1).

## 6. Finiteness of saturated projection-critical candidates

For the same generic system, its smooth fiber for fixed u,v has dimension \(n-1\) in (U,t). The projection to t is critical if and only if p,q are proportional, both nonzero. To justify, consider adding the row \(dt/t\) to the independent rows (5); its membership in their span is equivalent to a nontrivial relation \(\alpha p-\beta q=0\) in U columns. If proportionality holds and the rows (5) are independent, \(\sum q_j\ne0\) by §5, so such a nontrivial relation produces a nonzero t-column and hence \(dt/t\) in their span. Conversely if \(dt/t\) is in their span, the U columns must cancel, forcing proportionality. This also covers n=1, where all isolated points are critical for the projection and proportionality is automatic.

We repeat incidence dimension counts including coincidences, now without the sum-zero condition.

**U,V distinct from u,v and each other.** As before the critical blocks cost \(b_c n\) jet constraints balanced by their variable dimension. The extra variables are ≤n+1. With p,q nonzero and proportional their set has dimension n+1 (choose p freely nonzero in \(\mathbb C^n\), choose nonzero scalar), codimension n−1 in 2n. Together with H(U)=H(V)=0 this costs n+1 independent new constraints by §4. Thus the incidence dimension is at most M, giving generic projection fibers finite on this stratum.

**U=V distinct from u,v.** It adds only one position dimension by \(U_j^2=t c_j\); H(U)=0 is one independent new constraint, while proportionality is automatic. Dimension ≤M, hence generic finite.

**At least one of U,V equals u or v.** For each H there are finitely many original critical pairs from §2. After fixing such a pair, if e.g. U=u, then V=t v by (4); if U=v, then V=t u, and symmetrically if V coincides with either critical point. The remaining zero condition is \(H(t v)=0\) or \(H(t u)=0\), a nonzero univariate polynomial since \(H(0)\ne0\). It has finitely many possible t, and the remaining vector is determined. This proves finite count on all collision strata, including U=V coincident with one or both original critical roots. We do not need jet independence there. In particular the familiar t=1 solutions may persist and pose no problem.

Thus the union of these projection-critical cases is finite for generic coefficients, proving the second claim of Theorem B. Equivalently the set is cut out on the torus by (2),(3) and all 2×2 minors of the matrix with rows p,q. To encode in polynomial equations one can retain U,V and impose the nonzero conditions via localization or an auxiliary inverse variable for their product with t; the resulting complex candidate set is finite, with its inverse variable uniquely determined. In a multiplier version use a projective dependence between p,q including both charts, as credited to the later source for the original representation; no assumption that both multipliers in the original real equations are nonzero is needed.

For D=1 and all nonzero linear coefficients and constant h0, critical points are the single vector \(u=v=(-h_0/(n h_i))_i\). At any U,V with H(V)=0 we have \(\sum q_j=\sum h_j V_j=-h_0\ne0\), proving saturated full rank. Projection criticality gives p,q proportional and both component sums equal \(-h_0\), so p=q and U=V. The relations \(U_j^2=t u_j^2\) then give U_j=sign_j sqrt(t) u_j; H(U)=0 implies \(sqrt(t)\sum_j sign_j=n\), hence finitely many sign choices and t. This proves the degree-one supplemental assertion. No degree-two–six generic torus claim has been made.

## 7. Relation to the actual real minimality test

For H real and a genuine torus critical point \(u=a+ib\) with real a,b, put v=conjugate u. Equations (3) for real x,y,t mean U=x+iy and V=conjugate U, so \(U_jV_j=|U_j|^2=t|u_j|^2\). At t>0 all coordinates are nonzero. The original source's real test asks whether there is any zero in the common radial-polydisk scale \(0<t<1\) (using its Lemma3(iii) minimality criterion). For each fixed u, the real set with t∈[0,1] is compact because \(|U_j|^2\le |u_j|^2\), zero level sets are closed, and t bounded. It has a point at t=1 (U=u) and none at t=0 because H(0)≠0. If there is any point with t<1, there is a minimum t in the open interval (0,1). On the smooth real solution manifold there, t attains a local minimum and its differential vanishes on every tangent direction. Smoothness follows from the saturated complex Jacobian full rank (the original real equations then have full real rank as well), with fixed real a,b; real tangent space complexifies. Therefore this minimum point belongs to the projection-critical candidates just proved finite. Conversely any real candidate with 0<t<1 is already a witness to nonminimality. One may thus solve the finite saturated algebraic candidate system and select its real solutions satisfying the actual inequalities to certify the original real minimality predicate. This is valid under the proven generic assumptions; it supplies a repaired finite-candidate mathematical basis, not a proof that every denominator (or sparse family) meets them, not nonsingularity of a particular square chart polynomial system at its isolated solutions, and not the old bit-complexity estimates. The source's additional smooth Hessian, numerator and minimal-critical-point hypotheses for asymptotic expansions are separate.

## 8. Priority and scope

The primary preprint literal W complex, J2 assumption and Conj34 were directly checked. Later Lee–Melczer–Smolčić Remark1.7 chart correction and Smolčić thesis are essential prior, credited; they note the complexity role of J2 but do not in the inspected passages establish either this generic t=0 obstruction or a high-degree generic torus rank/finiteness theorem. The author's current direct publication list https://melczer.ca/publication/ and Salvy https://perso.ens-lyon.fr/bruno.salvy/publications/ list the source and adjacent homotopy/ACSV work; targeted title/claim/J2/t=0 searches including specialist indexed queries did not retrieve an exact matching disproof or repaired theorem. Direct user repo source ID 1905.04187 and broad terms yielded no matching source paper; a SauersML organization code search for the author pair returned nothing. These negative checks are provisional, not comprehensive priority clearance. Genericity here is with respect to the complete degree-D coefficient space and main diagonal direction, not arbitrary imposed sparse supports nor arbitrary constrained subclasses. The disproof is specifically of unsaturated algebraic full row rank at complex solutions; no invalidation of already-correct minimality outputs is asserted. The correction uses ordinary Hermite interpolation and incidence dimension theory explicitly; no first genericity technique claim.
