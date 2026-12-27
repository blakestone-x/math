# Exact monotone completeness for finite known-label bipartite pure-state ensembles: a correction to the literal 2025 Theorem 3

Status: two independent internal mathematical/source audits passed; no external acceptance or first-priority claim. This is an affirmative theorem for **all finite pure-state ensembles with available input labels**, not arbitrary mixed-state LOCC. It combines two classical ingredients with the exact source definition and exposes a common-channel assumption in the published negative argument.

## 1. Source and scope

Gilad Gour, Infinite number of conditions for local mixed-state manipulations, Phys. Rev. A 72, 022323 (2005), https://arxiv.org/pdf/quant-ph/0504095, defines a distribution-to-distribution operation on p.2 by conditional operations T_i chosen for the known state label i, with output probabilities obtained by summing over i. His later conjecture (p.4) concerns all bipartite mixed-state distributions; his Proposition 2 gives a special result for two pure qubit states in each distribution. The present theorem completes the pure-state subcase, not his entire mixed-state conjecture.

C. L. Liu, Baoqing Sun and D. L. Zhou, Insufficiency of Pure-State Ensembles in Characterizing Transformations of Entangled States under LOCC, Phys. Rev. A 111, 052417 (2025), https://doi.org/10.1103/PhysRevA.111.052417, direct current arXiv PDF https://arxiv.org/pdf/2512.21665 (v1), p.4, paragraphs preceding Theorem 3, use a per-input ensemble operation T_j, with target probabilities q_l=sum_j p_j q_{l|j}. Their Theorem 3, Eq. (20), states that all averaged entanglement monotone inequalities do not suffice. Their proof pp.4–5 instead demands one common channel on the unlabeled mixture. This distinction matters: the literal per-label model has the opposite theorem, as follows. The journal abstract also reports the negative ensemble conclusion, but the detailed line-by-line proof inspected here is the arXiv version. We do not refute their Theorems 1–2, which address the unlabeled density matrix. If their intended Theorem 3 refers to a common instrument acting without the label, our result is instead a precise correction of the definition/scope, not a refutation of their hidden-label assertion.

## 2. Theorem

Let D={(p_i,phi_i):1<=i<=m}, D'={(q_j,psi_j):1<=j<=n} be finite ensembles of pure bipartite states on finite-dimensional local spaces (dimension can be enlarged by local zero-padding). Assume positive probabilities; zero-probability elements may be removed. A known-label operation means Alice and Bob can choose an LOCC protocol depending on i, outputting psi_j with conditional probability r_{j|i}, and sum_i p_i r_{j|i}=q_j. Then equivalent are:

(A) Such an LOCC operation exists.

(B) For every bipartite entanglement monotone E (nonincreasing in expectation under LOCC), sum_i p_i E(phi_i) >= sum_j q_j E(psi_j).

(C) A finite linear feasibility system exists: c_{ij}>=0 with sum_j c_{ij}=p_i, sum_i c_{ij}=q_j, and sum_j c_{ij} E_k(psi_j)<=p_i E_k(phi_i) for every i and k=2,...,d, where d is the common Schmidt length after padding and E_k is the sum of the d-k+1 smallest Schmidt probabilities.

In (B) it suffices to test monotones of the form
E_g(phi)=g(E_2(phi),...,E_d(phi))-g(0),
where g is the minimum of at most m affine functions with nonnegative coordinate slopes. These are continuous symmetric concave functions of the Schmidt probabilities, nonnegative and zero on product states. They extend to mixed-state entanglement monotones by convex roof. Thus the result remains true even if (B) tests all standard convex-roof entanglement measures on the encompassing system. A positive normalization at the maximally entangled state is harmless for any separator. If the Schmidt eigenvalues and weights are encoded as rationals, (C) is a polynomial-bit linear program and a rational infeasibility certificate yields an explicit rational piecewise-linear pure-state separator. No algorithm for exact algebraic spectral input is claimed.

## 3. Proof

Sort the Schmidt probability vector in descending order, padding by zeros to dimension d. The tails x_i=(E_2(phi_i),...,E_d(phi_i)), y_j=(E_2(psi_j),...,E_d(psi_j)) are nonnegative coordinate vectors in R^{d-1}. d=1 is trivial since every state is product and all targets can be prepared locally; assume d>=2.

(A) implies (B) by strong monotonicity applied separately to each input, followed by summation against p_i.

(A) iff (C): the Jonathan–Plenio pure-state to ensemble theorem gives precisely E_k(phi_i)>=sum_j r_{j|i} E_k(psi_j) for each k (together with the total probability one). This theorem is also stated in Gour's source as its Eq. (4). Multiply by p_i and set c_{ij}=p_i r_{j|i}; conversely divide by p_i and use the Jonathan–Plenio protocol independently for each i. Every finite ensemble of requested pure-state outputs is covered, including duplicate Schmidt spectra and different local Schmidt bases by conditional local unitaries.

It remains to prove (B) implies (C). Write all row, column, and coordinate inequalities as equalities, adding nonnegative slack s_{ik} to the left side of the coordinate inequalities. If the resulting system has no nonnegative solution, Farkas' lemma supplies dual multipliers alpha_i, beta_j in R and vectors gamma_i coordinatewise nonnegative, such that

alpha_i+beta_j+gamma_i dot y_j>=0 for every i,j,

sum_i p_i(alpha_i+gamma_i dot x_i)+sum_j q_j beta_j<0.

Indeed, the columns for the nonnegative slacks force the sign gamma_i>=0 and the columns for c_{ij} force the first displayed inequalities; the right-hand-side dot product is the second expression.

Define g(z)=min_i(alpha_i+gamma_i dot z). A minimum of finitely many affine functions is concave, and nonnegative slopes make g coordinatewise nondecreasing. At every input x_i, g(x_i)<=alpha_i+gamma_i dot x_i, whereas every output y_j obeys g(y_j)>=-beta_j. Consequently

sum_i p_i g(x_i) <= sum_i p_i(alpha_i+gamma_i dot x_i) < -sum_j q_j beta_j <= sum_j q_j g(y_j).

This is a strict separation.

To check the quantum monotone, each E_k(lambda) is the minimum over all subsets of d-k+1 coordinates of the sum of those coordinates, hence symmetric and concave on the whole probability simplex. The composition of concave coordinate functions with a concave coordinatewise nondecreasing function g is concave. Explicitly, for any lambda,lambda' and a in [0,1], first compare their vector of tails at the convex combination to the convex combination of their tail vectors, then apply the two defining properties of g. The composition is symmetric as well. Thus g(E_2,...,E_d)-g(0) is a valid pure-state entanglement monotone by Vidal's characterization; it is nonnegative by monotonicity of g and vanishes on product states. Every pure-state monotone constructed this way extends by the convex roof to a mixed-state monotone, by the standard Vidal construction. In fact the 2025 source itself describes precisely these two facts at Eq. (15)–(16). Subtracting g(0) from both ensemble means preserves the strict inequality because both probability masses sum to one. This contradicts (B). It also proves the restricted family suffices, with at most m affine pieces. Rational Farkas certificates can be chosen with polynomial encoding size for rational LP data; the ordinary polynomial-time LP feasibility algorithm applies. QED.

This is the finite-support version of coordinatewise increasing-concave-order / supermartingale-coupling duality (Strassen 1965) applied to Schmidt tails, not a novel probability coupling theorem. The quantum ingredients Jonathan–Plenio and Vidal are classical; the point is the exact source-defined known-label characterization and the false negative claim under that definition.

## 4. Direct inspection of the published negative witness

The source p.4–5 lists two maximally rank-r entangled input pure states phi_1,phi_2, with different local Schmidt supports, and two target rank-r pure states psi_1,psi_2, which have Schmidt probability lists that majorize the rank-r uniform list. Every pure rank-r target has that majorization property. Consequently Nielsen's deterministic pure-to-pure LOCC theorem permits every one of the four mappings phi_i -> psi_j. The source itself invokes Nielsen and states the corresponding two-by-two monotone inequalities at printed p.5.

With known input label i, Alice samples j according to (q,1-q), sends j to Bob and implements the deterministic Nielsen protocol for that (i,j). This is an admissible per-label T_i, and r_{j|i}=q_j for every i. Therefore the very ensemble pair proposed by their Theorem 3 is transformable under their preceding definition. The argument is independent of whether the two input states are orthogonal or whether one party can alone distinguish them: the label is supplied, not measured from an unlabeled system. It is also independent of source typographical slips in the displayed state indices.

By contrast, a common LOCC channel on rho=sum_i p_i |phi_i><phi_i| cannot be obtained by averaging the conditional channels in general: the cross terms T_j(|phi_i><phi_i|) for j not equal to i are unconstrained. The p.5 contradiction with Theorem 1 requires precisely that unavailable implication. For unlabeled input, one can impose a common instrument and the above LP is then only a necessary condition; nothing here establishes sufficiency. In particular, the source's other mixed-state counterexamples remain outside our scope.

## 5. Classical references and recent priority

- G. Vidal, Entanglement monotones, J. Mod. Opt. 47 (2000), 355–376, https://arxiv.org/abs/quant-ph/9807077. Symmetric concave Schmidt functions and convex-roof extension.
- D. Jonathan and M. B. Plenio, Minimal Conditions for Local Pure-State Entanglement Manipulation, Phys. Rev. Lett. 83, 1455 (1999), erratum 84, 4781 (2000), https://arxiv.org/pdf/quant-ph/9903054v2 and https://doi.org/10.1103/PhysRevLett.83.1455. Pure-to-ensemble exact tails.
- M. A. Nielsen, Conditions for a Class of Entanglement Transformations, Phys. Rev. Lett. 83, 436 (1999). Deterministic majorization.
- V. Strassen, The existence of probability measures with given marginals, Ann. Math. Statist. 36 (1965), 423–439. The finite Farkas argument is increasing-concave-order coupling duality. No novel duality claimed.

Current source/priority gate 2026-12-28 filename convention: direct current arXiv 2512.21665 and DOI abstract confirm Eq.(20) negative conclusion, source exact per-label context and common-channel proof. Direct Gour 0504095 confirms known-label and arbitrary mixed-state conjecture scope. Search terms for ensemble/entanglement monotones/Gour/Farkas/Strassen, exact 2512.21665 with correction and registries, and 0504095 with conjecture/registries did not return a prior exact affirmative correction in inspected results. Broad live repository search on 2512.21665, 0504095, Gour pure-state ensemble LOCC monotones and Liu Sun Zhou insufficiency pure-state ensembles returned no matching math repository files. This limited negative search is not proof of priority. Classical Strassen/Jonathan–Plenio/Vidal ingredients explicitly credited; the exact known-label correction is the scoped result, not a new general resource-theory theorem. No external contacts; external peer review remains pending.
