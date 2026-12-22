# Exact semidefinite formulation for all odd-branching-degree tree inequalities

Dec22. Generalizes Tree worker's subcubic SDP theorem the prior subcubic argument to arbitrarily high degree, provided all branching degrees are odd. Uses exact local polynomial dual and degree preservation gate [degree rigidity](degree-rigidity.md). Primary BCNS arXiv:2305.16542v2 signed tree question §8. Novelty provisional.

## Theorem

Let T_1,...,T_s be any finite list of connected positive-edge trees with degrees only in {1,2,3,5,7,...} (arbitrary mixtures of odd branching degrees, no even degree≥4). Let c0,c_1,...,c_s be arbitrary real coefficients (rational for algorithmic data). Universal inequality
c0+Σ_i c_i t(T_i,U)≥0
on all bounded real symmetric kernels, or on the PSD integral-operator restriction, is equivalent to an explicit finite system of affine coefficient equalities and positive-semidefinite matrix inequalities. In particular every signed or PSD domination query from ANY tree of this degree class to ANY connected tree is exactly reducible to rational semidefinite feasibility over the reals, after the simple degree-preservation/positivity/size gates. Maximum vertex degree unrestricted. This is an exact SDP/SOS characterization, not a one-sided relaxation or assertion of polynomial-time numerical certification.

## 1. Leaf rooting gives a hidden degree-two reduction

Root each T_i at a leaf. For every proper descendant rooted input type H_j in the union list, let z_j be edge-output variable and F_j(z) its child input monomial, as in exact local dual. If descendant root is an original leaf, degree F_j=0. If original vertex degree2, exactly one child and degree F_j=1. Otherwise original branching degree d≥3 odd, children d−1 even, so degree F_j positive even. Thus ORDINARY polynomial degrees of all F_j are either zero, one, or even. Every root H_i product is just its single branch output variable (root chosen leaf), so p(z)=c0+Σ c_i R_i(z) has degree≤1. Each skew difference q_ij=F_i z_j−F_j z_i and each symmetric form entry B_ij=(F_i z_j+F_j z_i)/2 has terms of ordinary degree1,2, or ODD≥3; there are NO even-degree monomials above degree2 in any of these polynomials. This is true even when the two terms of one entry have different ordinary degrees.

By exact local dual, universal inequality in signed domain is equivalent to global polynomial nonnegativity of P=p−lambda·q for some real multipliers. In PSD domain use P=p−lambda·q−tr(M B) with symmetric M PSD. All terms of these polynomials belong to the degree set just described, plus constant. For a globally nonnegative real polynomial, any nonzero term of highest homogeneous degree odd is impossible: fix vector where its top homogeneous part nonzero, and evaluate along opposite unbounded rays, obtaining opposite signs. In particular if any coefficient of degree≥3 survived in P, then its largest such degree would be odd and violate nonnegativity. Therefore ALL coefficients of degree≥3 must vanish. The remaining polynomial is of degree≤2.

Write it uniquely as (1,z)^T A(1,z) with A symmetric augmented coefficient matrix (off-diagonal half coefficients). Global nonnegativity is exactly A PSD: necessity homogenize on any vector (u,v) with u≠0, writing u² P(v/u)≥0, and take u=0 by continuity; suff immediate. Thus impose vanishing high-odd-degree coefficients, affine equality of remaining coefficients to augmented A, and A PSD, with optional M PSD for PSD-domain correction. All equations affine in matrix entries and lambda. This is the promised exact finite SDP.

## 2. Explicit size and graph-algebra square representation

If r distinct rooted input types, A dimension r+1, M dimension r, at most r(r−1)/2 antisymmetry mixing variables. Each input monomial recorded via child multiplicity vector; total sparse monomial entries among q/B ≤2r², regardless of high maximum degree, and input tree sizes bound all multiplicities. Thus the SDP constraints are constructible in polynomial time from explicit trees. No claim exact feasibility decidable in polynomial time (boundary cases may be irrational/singular).

Factoring PSD A into rank-one squares shows any valid linear tree inequality in this class is exactly a sum of integrals of squares of affine-linear combinations of rooted edge-output functions z_j(x). In PSD host version, factor M into rank-one products, giving additionally sum of nonnegative edge form contributions <G,A_operator G>, with each G linear combination of rooted input functions F_j. Symmetry correction equations integrate to zero. This is exact square representation on the indicated host class, not merely a sufficient SOS ansatz. Square factor coefficients need not rational even for rational input.

## 3. Full outgoing comparison algorithm for the degree class

For source H in this odd-branching class and target arbitrary connected J, first compare isomorphism and edge counts. Independently proved normalized odd-branching degree rigidity via rank-one PSD hosts implies J must ALSO have no even branching degree≥4 and n_d(H)/e(H)=n_d(J)/e(J) for every odd d≥3. Thus every surviving pair belongs entirely to this degree class (possibly large branching degrees). Apply positivity gate: source must be signed-positive or PSD-positive according to domain unless identity. These gates have exact explicit reflection-symmetry tests.

Then use full cross-size two-tangent criterion (signed and PSD all parities as established): with E=e(H),m=e(J),a=E/m≥1, the two linear inequalities
t(H,U)−s a t(J,U)+a−1≥0 for s=±1
on corresponding domain are equivalent to target domination, positive source comparison to absolute target. Apply Theorem1 SDP to both, rooting both at leaves. The optional s=−1 redundant if target positive or related by −U parity in unrestricted signed domain. This decides entire outgoing comparison via exact finite rational SDP feasibility (all gates explicit/computable); no SOS incompleteness remains for this degree class.

This theorem extends subcubic maximum degree three to arbitrary odd branching degrees because rooting at a leaf avoids a root monomial of even high degree, while every odd branching vertex's child product has even degree and the dual correction adds one output factor, making high terms odd. If source has an even branching degree≥4 the correction can contain high even terms and this reduction need not apply. No claim arbitrary trees admit exact SDP formulation. Independent cold reconstruction passed. External review outstanding.
