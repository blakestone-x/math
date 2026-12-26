# Elmer–Kohls Conjecture 4.9: exact maximal zero-separating degree for every finite group

Internally audited mathematical manuscript, 26 December 2026. No public release or claim of settled priority in this note.

## Abstract

Let G be a finite group, k an algebraically closed field of characteristic p>0, and P a Sylow p-subgroup. The global zero-separating degree sigma(G) of Elmer and Kohls is exactly |G| if and only if P is normal and G/P is cyclic. In particular their Conjecture 4.9 has an affirmative answer. The necessity follows from an orbit-polynomial argument over a universal linear form, which avoids group classification and assumptions on Sylow structure. We also give an explicit lower-bound witness on the regular representation and a pointwise degree upper bound for vectors whose orbit spans dimension at least two. In nonmodular characteristic the classification reduces to the known cyclic-group result.

## 1. Exact primary source and scope

Jonathan Elmer and Martin Kohls, "Zero-separating invariants for finite groups", arXiv:1308.0991v1 (5 August 2013), J. Algebra (2014), DOI 10.1016/j.jalgebra.2014.03.044.

Primary: https://arxiv.org/pdf/1308.0991

On PDF p.2 the authors define sigma(G,V) as the smallest degree d such that invariants of degree at most d form a sigma-set, i.e. distinguish every point outside the nullcone from zero. They explain that for finite G the nullcone is {0}. They define sigma(G)=sup_V sigma(G,V) over all finite-dimensional kG modules. The bound sigma(G)<=|G| is cited there. Their Theorem 1.3(b), and specifically Theorem 4.3, give sufficiency of a normal Sylow p-subgroup with cyclic quotient. Conjecture 4.9, p.15, asks whether maximal sigma forces normality of a Sylow p-subgroup. The text after it explains the resulting expected full classification. Theorem 1.3(a) previously gives the cyclic normalizer quotient restriction, and Theorem 1.3(c) gives a sharper gap for p-nilpotent groups with nonnormal Sylow p-subgroup. The question on beta_sep at the end of the same paragraph is distinct and is NOT answered or claimed here.

The authors work over algebraically closed k. In characteristic zero or characteristic not dividing |G| their Proposition 1.2 credits Cziszter–Domokos for the cyclic-group classification and their stronger quantitative gap. That part is not a new priority claim. The mechanism here is useful in modular characteristic and works uniformly. Classical elementary symmetric orbit invariants and the bound sigma(G)<=|G| are not new.

## 2. Definitions

Let N=|G|. For any finite-dimensional kG-module V and nonzero v in V define
  d_G(v)=min{d>=1 : there exists homogeneous f in k[V]^G of degree d with f(v)!=0}.
Then sigma(G,V)=max_{0!=v in V}d_G(v) for nonzero V, and sigma(G)=sup_V sigma(G,V). Pointwise existence follows by choosing a linear functional l nonzero on all points of the finite orbit Gv (a finite union of proper hyperplanes cannot cover an infinite field), and using its orbit norm product_{g in G} l(gx). This polynomial is homogeneous invariant of degree N and nonzero at v. In particular d_G(v)<=N for every nonzero v. The set of possible d_G(v) over all modules and vectors is a nonempty subset of {1,...,N}; hence sigma(G) is a maximum realized by a module and a vector, not just a supremum approached in increasing dimension. For the trivial group the same argument gives 1.

Write N=QM with Q=p^a the p-part of N and gcd(M,p)=1 when char(k)=p>0; put Q=1,M=N in characteristic zero. In positive nonmodular characteristic Q=1. Write mu_M(k) for all M-th roots of unity; these are M distinct scalars in algebraically closed k and form a cyclic group.

## 3. Main theorem and proof

Theorem. Over an algebraically closed field of positive characteristic p, sigma(G)=N if and only if a Sylow p-subgroup P is normal in G and G/P is cyclic. More generally with the convention Q=1 in characteristic zero this remains true, where P is the trivial subgroup in characteristic zero. In all characteristics, if sigma(G)=N then there exists a surjective group homomorphism chi:G->mu_M(k) with kernel of order Q.

Proof of necessity. Suppose sigma(G)=N. By Section 2 choose a finite-dimensional kG-module V and v!=0 with d_G(v)=N. Fix a basis of V, let y=(y_1,...,y_d) be algebraically independent indeterminates, and write L_y(x)=sum_i y_i x_i for the universal linear functional. Form the polynomial
  F_v(T,y)= product_{g in G}(T-L_y(gv)) in k[y_1,...,y_d,T].
For each fixed l in V^*, the coefficient of T^{N-j} of the function x -> product_g(T-l(gx)) is, up to sign, the elementary symmetric function of degree j in the N linear forms l(gx). It is a homogeneous invariant in x of degree j, because right multiplication by any h permutes g in G. Thus for j=1,...,N-1 its evaluation at v vanishes, for every l. Since k is infinite, the coefficient polynomial in y vanishes identically (use univariate interpolation in each variable, or the usual polynomial identity principle). Equivalently one may expand each coefficient in y first and note that each scalar coefficient is itself a homogeneous invariant in x. We conclude
  F_v(T,y)=T^N+c(y).
Substitute T=L_y(v), a root in k[y] from the identity group element, to get
  F_v(T,y)=T^N-L_y(v)^N.
In positive characteristic this factors as
  (T^M-L_y(v)^M)^Q
    = product_{zeta in mu_M(k)} (T-zeta L_y(v))^Q.
In characteristic zero the same displayed formula holds with Q=1. These are precisely the linear monic factors in T with their indicated multiplicities: L_y(v) is a nonzero polynomial, and all M roots are distinct in the fraction field k(y). Equality of the two factorizations in k(y)[T], a polynomial ring over a field, shows for every g that L_y(gv)=zeta L_y(v) for a unique zeta in mu_M(k). Equality of linear forms in the independent indeterminates means gv=zeta v as a vector. Moreover each scalar zeta occurs exactly Q times among g in G.

Define chi(g) by gv=chi(g)v. Because v!=0, scalar uniqueness and linearity give chi(gh)=chi(g)chi(h). The observed multiplicities prove chi is onto and |ker chi|=Q. In positive characteristic dividing N the kernel is a normal Sylow p-subgroup, and all Sylow p-subgroups coincide with it. In nonmodular characteristic the kernel has order one, yielding G cyclic. This proves necessity and the cyclic quotient directly.

Proof of sufficiency, including an explicit witness. Assume P is normal of order Q and G/P cyclic of order M, including Q=1 or M=1. Choose a character chi:G->k^* factoring through that cyclic quotient and with image mu_M(k), possible because p does not divide M (or char(k)=0). Let V=kG have the left regular basis e_g, g in G, with h e_g=e_{hg}. Set
  v=sum_{g in G} chi(g)^{-1}e_g.
All coordinates are nonzero and h v=chi(h)v. Let f be any homogeneous invariant of positive degree d with f(v)!=0. Invariance and homogeneity imply chi(h)^d=1 for all h, so M divides d.

In the dual coordinate functions x_g evaluating e_g components, G permutes variables by left multiplication. Homogeneous invariant polynomials are linear combinations of sums over distinct monomials in each G-orbit: uniqueness of monomial coefficients proves this in every characteristic without averaging. Since f(v)!=0, at least one such orbit sum O of degree d has nonzero value at v. As M divides d, for every monomial u of degree d and h in G,
  (h u)(v)=u(h^{-1}v)=chi(h)^{-d}u(v)=u(v).
Thus O(v)=s u(v), where s=|G:Stab_G(u)| is the monomial orbit size. The nonzero value implies p does not divide s in positive characteristic. Hence the order of Stab_G(u) is divisible by Q, and this stabilizer contains some Sylow p-subgroup P' of G, of order Q. (For Q=1 the divisibility conclusion is automatic.) Since u is fixed by P' and P' acts freely by left multiplication on the index set G of coordinate variables, its exponent is constant on each P'-orbit of size Q. The total monomial degree d is therefore a multiple of Q. Since gcd(Q,M)=1, we obtain N divides d. This forces d>=N. The orbit norm upper bound gives d_G(v)=N, so sigma(G)=N.

This concludes the proof. The sufficiency statement is credited to the original Elmer–Kohls Theorem 4.3; the above argument re-proves it on a directly specified regular-module witness and does not claim new prior priority for sufficiency. No classification of finite simple groups, modular character tables, or p-nilpotence hypothesis is needed for necessity.

## 4. A constructive pointwise refinement

Proposition. Suppose W=span_k(Gv) has dimension r>=2, and let H=Stab_G(v). Then there exists a nonzero-at-v homogeneous orbit elementary symmetric invariant of degree at most N-(r-1)|H|. More precisely, for every hyperplane U of W that contains r-1 independent orbit vectors, one can choose a linear functional l on V with kernel intersecting W exactly U. Let b be the number of distinct orbit points in U. Then the invariant
  e_{N-b|H|}((l(gx))_{g in G})
is nonzero at v, has positive degree, and b>=r-1.

Proof. Choose r linearly independent vectors in Gv, and let U be the span of the first r-1. This is a proper hyperplane of W and excludes the last vector. Extend a nonzero linear functional on W whose kernel is U to V. Among the multiset (l(gv)) there are exactly b|H| zeros, because each orbit point has exactly |H| preimages in G. There is at least one nonzero entry. The elementary symmetric polynomial of degree equal to the number of nonzero entries evaluates to the product of those nonzero entries, since every other term includes a zero. It is nonzero. Degree N-b|H|<=N-(r-1)|H|. As above, it is invariant by permutation of the group index.

A related bound follows by selecting a hyperplane containing a prescribed orbit line while excluding another orbit line: if L=kv and J={g:gv in kv}, and the orbit does not span only that line, then any hyperplane containing L but not every orbit point produces at least |J| zeros counting the group elements. Thus d_G(v)<=N-|J|. These are pointwise bounds, not a universal relative gap such as N/l. Such a stronger uniform gap outside the extremal class is not claimed.

For collinear orbit, chi is the scalar character, of image size m' dividing M. The orbit polynomial is (T^{m'}-l(v)^{m'})^{N/m'}. Writing N/m'=Q t with p not dividing t, the first nonleading coefficient in T has degree Q m' and is nonzero for l(v)!=0 by the binomial theorem (in char zero Q=1). So d_G(v)<=Q m'. Equality need not hold for an arbitrary module because smaller invariants may exist; the regular-module witness establishes it in the maximal case. If m'<M this yields a degree strictly below N. No assertion classifies the separating degree beta_sep(G), which compares two arbitrary orbits rather than one orbit to zero.

## 5. Reproducibility and limitations

The proof consists of elementary polynomial identities and group action counting; no numerical experiment is required. All key formulas work also in the edge cases G={1}, a=0, M=1 (p-groups), and zero-dimensional V is irrelevant to the global supremum. The necessity argument can be checked mechanically by taking the T-coefficients as symbolic polynomials in the basis-coordinate formal variables y; positive degree j of each coefficient in x and invariance are explicit. Factoring over k(y) only uses uniqueness of monic linear factors. Nonzero v is essential so that L_y(v) is not the zero polynomial. Algebraic closedness matches the source; no general finite-ground-field classification is asserted. The result is a theorem of invariant-degree extremality and does not assert bounds on generating invariant rings in modular characteristic.

## 6. Priority check and provenance

The exact source was inspected before the proof. Conventional searches on 26 December 2026 used the terms (i) "zero-separating invariants" "Conjecture 4.9"; (ii) "Elmer" "Kohls" "Conjecture 4.9" invariant solved; (iii) "normal Sylow" "cyclic" maximum degree modular finite groups; (iv) "zero-separating" "orbit polynomial" Sylow normal; (v) exact title and terms resolved/normal Sylow/orbit polynomial. They returned the original paper and related works, but no exact subsequent proof was located. Exact GitHub connector searches for arXiv ID 1308.0991 and author pair Elmer Kohls in the research repository returned no matches. The source's nonmodular and sufficiency results are credited explicitly; the orbit polynomial itself is classical, as is orbit separation using its coefficients. Specialist archive full-text access was not available/authorized in this context; no exhaustive WRS or AI Proof Watch negative claim is made. Novelty and priority are provisional pending broader independent literature verification. No claim of external peer review, and no additional source problem count for pointwise refinements.

References:
- J. Elmer and M. Kohls, Zero-separating invariants for finite groups, arXiv:1308.0991, https://doi.org/10.1016/j.jalgebra.2014.03.044 (2014), Proposition 1.2, Theorems 1.3 and 4.3, Conjecture 4.9.
- H. Derksen and G. Kemper, Computational Invariant Theory, Springer, classical orbit polynomial degree bounds (as credited in source).
- K. Cziszter and M. Domokos, nonmodular sigma degree bound and cyclic extremality, original paper's reference [3] and Proposition 1.2 therein.
