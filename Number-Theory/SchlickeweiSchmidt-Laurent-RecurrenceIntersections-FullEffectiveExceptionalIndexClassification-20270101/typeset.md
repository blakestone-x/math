# Full effective determination of the common-value pairs of nondegenerate polynomial-exponential recurrences

**Blake Stone, January 1, 2027**

**Conditional input and historical priority.** This paper is conditional on the announced effective Subspace Theorem of Alpöge and an anonymous collaborator, as precisely transcribed by Goel [G, Theorem 2.2 and Appendix A]. It builds on [B]'s effective small-sum and matching proof. Goel [V, Theorem 6.3] already proves the effective all-pair logarithmic ratio bound for minimal multivariate vanishing blocks by the announced Vojta inequality, and Theorem 3(c) the corrected nondegenerate two-sided non-torsion scalar cutoff; these are direct prior for the initial matching constraints. Section 2 below extends that argument to the full non-torsion algebraic domain by global height growth and a finite-place version of its local estimate. The classical qualitative classification, including its exceptional nonlinear exponential families and computability of the infinite families, is due to Laurent and Schlickewei–Schmidt. Their Acta Arithmetica 1995 paper [SS], Theorems 1–4, gives quantitative bounds on the **number** of exceptional isolated solutions and effective descriptions of the infinite families; in particular, Theorem 3(a,b) leaves at most its explicit M_1 solutions beyond an effectively computable index bound and off its effectively computable affine family. Our new conditional conclusion is removal of the remaining index-unbounded finite exceptions: we give a terminating algorithm determining the **whole exact solution set**, not just its infinite families, quantitative cardinality or decision of infinitude. No unconditional proof of the announced foundational theorem, first qualitative classification, or first decision of infinitude is claimed.

## Abstract

For two internally nondegenerate polynomial-exponential recurrences over a number field, each having at least one non-torsion characteristic root, we give a conditional algorithm that returns their exact common-value index pairs as a finite list and finitely many explicit affine or exponential one-parameter families. The algorithm allows arbitrary characteristic-root multiplicities, any number of co-dominant roots, no archimedean growth requirement, the exceptional rank-one nonlinear case, and both one-sided and bi-infinite integer indices. The new step is an effective bound on all isolated indices *including degenerate scalar equalities*, beyond the known nondegenerate bound [V]. After extending the effective spectral matching and logarithmic strip of [B] to the global-height setting, a polynomial resultant restricts the common finite-prime divisibility of the matched coefficient polynomials. Unless a matched equation is of the classical exceptional monomial-versus-constant form, its surviving linear factors are units outside a place set of logarithmic size in the strip offset. A rank-two instance of the announced effective Subspace Theorem then bounds the main index by a power of the offset, contradicting the strip for large indices. In the exceptional case, a root extraction produces an explicit polynomial-exponential parameterization. Rationality, all other spectral equalities and torsion constraints reduce to effective one-variable zero-set problems; integrality reduces to elementary rational denominators and eventual periodic modular arithmetic. This yields exact finite exception enumeration rather than another ineffective finiteness result.

## 1. Statement and historical comparison

Let K be an explicitly given number field embedded in C. Let

    U(n)=Σ_{i=1}^r P_i(n) α_i^n,
    V(m)=Σ_{j=1}^s Q_j(m) β_j^m,                         (1)

with nonzero P_i,Q_j∈K[X], nonzero α_i,β_j∈K, and each family internally nondegenerate (no quotient of distinct roots in a family is a root of unity). The characteristic multiplicities are encoded by the coefficient polynomials. Assume each family contains at least one root not a root of unity. No assumption on the chosen archimedean spectral radii or on existence of a common expanding absolute value is imposed. We first treat nonnegative indices and then arbitrary signed indices. This is precisely the exclusion of pure polynomial-times-root-of-unity sequences that appears in the historical qualitative theory.

**Theorem 1 (complete effective common-values classification).** Under the conditional input above there is an algorithm returning the exact set

    {(n,m)∈N²: U(n)=V(m)}                                  (2)

as a finite subset of N² together with a finite union of families of the following forms:

    (n,m)=(p t+p_0, q t+q_0),  t=0,1,2,...,               (3)

or

    n=A L^t+B t+C,  m=A' L^t+B' t+C',  t=0,1,2,...,       (4)

where p,q are positive integers, p_0,q_0 are nonnegative integers, L≥2 is an integer, A,A'>0 and B,C,B',C' are rational, and all displayed parameter values give nonnegative integer indices. In each family of type (4), at least one of B,B' is zero. The exact numerical parameters and every finite exceptional pair are computable, without a bound on the permissible computation time. The returned union need not be disjoint. The same conclusion holds for integer indices (n,m)∈Z², allowing independent fixed signs on the two coordinates of each family (3) or (4), together with an exact finite set.

Consequently complete common-value enumeration and deciding any exceptional pair outside the explicitly computed families are effective. Deciding infinitude was already possible classically in the related-case framework of [SS].

When a full spectral power matching does not exist, (2) is finite and the generalized height argument in Section 2 supplies the exact effective table. If the matched roots generate a group of rank at least two modulo roots of unity, only the affine type (3) and a finite set are required (Corollary 2 in Section 7). Nonlinear type (4) genuinely occurs at rank one, e.g. n2^n=2^m, with (n,m)=(2^k,2^k+k), k≥0, already known historically.

**Historical comparison.** Laurent [La] and Schlickewei–Schmidt [SS0, SS] established the qualitative matching and affine/exponential families; [SS, Theorem 3] gives an effective affine family with at most M_1 unbounded-index exceptions, and Theorem 4 the corresponding exceptional exponential families. The exact citations and scope are given below. We address only the residual finite-index effectivity gap, conditional on the announced theorem.

## 2. Effective spectral matching throughout the non-torsion domain

The companion [B, Theorems 1–3] obtains the effective matching and strip when both archimedean spectral radii exceed one, and also gives near-collision estimates in that domain. We need its exact equality theorem in greater generality. The following proof extends the same mechanism, using global heights to compare independent indices. No analogous archimedean gap statement is claimed here for contracting or bounded archimedean sequences.

### 2.1. Local and global effective height growth

Use the same normalized absolute values, weights e_v, field degree D, and projective/scalar heights as in [B, Section 2]. Fix a finite set T of finite places containing all nonunit places of the roots and all finite poles of polynomial coefficients, so every root is an O_T-unit and every term at an integer index is an O_T-integer. Write S_T for T together with all archimedean places.

The two effective cancellation lemmas of [B, Section 3] apply to actual nonzero values. In particular Lemma 3.1 says a zero relation Σ c_iη_i=0 on units η_i∈O_T^× with coefficient heights at most H forces some ratio h(η_i/η_j)≤C(1+H), where C is effective for fixed T and number of terms. Lemma 3.2 says a relative exponentially small sum at a chosen archimedean place, with unit heights O(N) and evaluated coefficient heights O(log N), forces a close ratio of height O(log N). The proof of that lemma works verbatim at **every** place w∈S_T: replace a largest coordinate form by the sum at w and use coordinate forms at all other places. The resulting product bound is

    Λ(x)≤exp(−e_w δN+DqH−Dq h(x))

when |Σ x_i|_w≤max_i|x_i|_w exp(−δN). The same absolute height upper bound h(x)=O(N), pairwise ratio lower bound, fixed form set, and t_0 chosen sufficiently large give the announced Subspace Theorem and then the contradiction by Lemma 3.1. This calculation uses no Archimedean topology; at a finite place e_w=1 and the same independent coordinate frames are valid. Thus the asserted relative lower bound is effective at each fixed place.

Apply this to U(n) with units α_i^n after excluding the finitely many integer roots of its fixed nonzero coefficient polynomials. These units have pairwise ratio height n h(α_i/α_j), linear with positive fixed coefficient by nondegeneracy. If there is a single term, the same estimate is immediate from its scalar coefficient height, without using a rank-one form of the theorem. At each fixed w∈S_T, set R_w=max_i|α_i|_w>0. The maximum individual term differs from R_w^n by at most polynomial factors, in both directions, because the scalar coefficient heights are O(log(n+2)); for each nonzero c, exp(−D h(c)/e_w)≤|c|_w≤exp(D h(c)/e_w). The ordinary triangle inequality at archimedean places and the ultrametric inequality at finite places give the upper estimate for the sum. The previous paragraph gives the lower estimate. Consequently for every fixed ε>0, effectively for all sufficiently large n,

    |log |U(n)|_w − n log R_w|≤ε n                         (5a)

and in particular U(n)≠0. This recovers a weaker form of the one-index local growth already established in [G, Theorem 1.1]; we credit that prior result and give the argument for the exact generality needed here.

Since U(n) is integral outside S_T, its scalar height is D^{-1}Σ_{w∈S_T} e_w log⁺|U(n)|_w. The function log⁺ on logarithms is 1-Lipschitz, so (5a) yields the effective global growth law

    h(U(n))=Λ_U n+o(n),    Λ_U=D^{-1}Σ_{w∈S_T}e_w log⁺R_w.
                                                               (5b)

The notation log⁺R_w means max(0,log R_w). The error in (5b) is effective in the every-fixed-ε sense. The coefficient Λ_U is strictly positive: any nontorsion root α has h(α)>0 by Kronecker's theorem, and h(α)≤Λ_U by comparison term by term. Because each sequence has at least one such root, the same argument gives h(V(m))=Λ_V m+o(m) with Λ_V>0. This yields effective constants c,C>0 such that each height is at least c times its index for all sufficiently large indices, and at most C times its index plus one for all indices. Finite initial values are covered by exact evaluation. Thus every sufficiently large equality U(n)=V(m) has

    min(n,m)≥c' N,   N=max(n,m,2),                         (5c)

for an effective c'>0. This follows by bounding the height of the sequence at the larger index below and that of the other above. It also excludes a bounded index paired with an unbounded one. Both sequences are eventually nonzero. No common expanding place is needed; the positive global height rates may come from different places.

### 2.2. The effective strip and full matching

For each original nondegenerate sequence there is at most one torsion root, since two would have torsion ratio. In the zero relation U(n)−V(m)=0, combine the contributions of these torsion roots (if present) into a single term with unit base 1 and coefficient equal to their signed sum. This coefficient belongs to O_T, has height O(log(N+1)), because powers of roots of unity have height zero, and may be deleted if it vanishes. All non-torsion-root terms are kept separately, with units α_i^n or β_j^m, and actual nonzero coefficients of height O(log(N+1)). Beyond a computable cutoff every fixed polynomial coefficient is nonzero. Thus at least one nontorsion term of each sign remains; the relation has at least two nonzero terms.

Apply the zero-relation Lemma 3.1 of [B]. Some unit ratio has height O(log(N+1)). It cannot be two roots of the same sequence, by (5c) and internal nondegeneracy, nor a torsion and nontorsion pair, because the latter ratio has height a positive constant times n or m. Hence it is a nontorsion cross pair α_i^n,β_j^m. If the two roots are multiplicatively independent modulo torsion, the fixed S-unit logarithmic lattice gives an effective height lower bound c'' max(n,m), as explained in [B, Section 2]. If dependent with opposite signed lattice directions, the same lower bound follows by adding their positive coordinate sizes. Both possibilities are excluded for large N. Therefore the roots are positively dependent modulo torsion, so for a coprime positive pair (a,b),

    α_i^b/β_j^a∈μ(K),    |an−bm|≤C_0 log(N+1).          (7)

There are finitely many candidate positive slopes, determined effectively by all pairs of nontorsion roots; the close-ratio height is a fixed positive multiple of |an−bm|. The threshold and constant C_0 can be chosen over the finite list. If no such slope exists the equality set is effectively bounded. Otherwise each sufficiently large equality lies in at least one of these computable strips.

On any such strip write n=bt+r_0 with 0≤r_0<b and m=at+k, so

    |k|≤C_1 log(N+1),    t≥c_1 N                         (8)

for effective C_1,c_1>0, since bk=bm−an+a r_0 and (5c) holds. Group the bases α_i^b and β_j^a modulo torsion. Choose one representative γ_G in each group. Each group contains at most one root from each sequence, by internal nondegeneracy, and grouping gives the exact identity

    U(n)−V(m)=Σ_G A_G(n,m) γ_G^t,
    A_G=Σ_{i∈G}P_i(n)α_i^{r_0}(α_i^b/γ_G)^t
          −Σ_{j∈G}Q_j(m)β_j^k(β_j^a/γ_G)^t.

Each coefficient A_G belongs to O_T and has height O(log(N+1)): the torsion factors have height zero, r_0 is bounded, and |k| obeys (8), allowing either sign. This includes the possible torsion-root group; its basis has height zero but all distinct group ratios have fixed positive height. If a nonzero A_G remains, any pair of distinct remaining unit groups has height difference at least c'''t≥c''''N. With just one remaining term the sum is nonzero. With two or more, Lemma 3.1 would force a close pair O(log N), a contradiction for sufficiently large N. Thus every group coefficient vanishes. Every original polynomial is nonzero at these indices, so no singleton group can vanish. The full spectra are bijectively matched after relabeling, and each group cancellation gives

    α_i^b/β_i^a∈μ(K),   P_i(n)α_i^n=Q_i(m)β_i^m
                       (i=1,...,r=s).                   (5)–(6)

Conversely the termwise equalities imply U(n)=V(m) by summing, at all indices. This proves the effective matching-and-strip theorem in the general nontorsion domain. The effective threshold N_0 is obtained by the same explicit linear-versus-logarithmic estimates in [B], now using comparison (5c) rather than archimedean relative growth. If none of the finitely many slopes has a complete matching, all equality pairs lie in the computed bounded square and are exactly enumerable.

If complete matching exists, its slope is unique even without archimedean growth: take H_U=max_i h(α_i)>0 and H_V=max_j h(β_j)>0. Multiplication by a root of unity preserves absolute heights, so (5) implies bH_U=aH_V. Thus any two complete matching slopes have the same coprime positive ratio. For a given slope the matching itself is unique by nondegeneracy. We have therefore reduced the entire problem to one exact finite system of matched term equations and one computable strip, plus the finite bounded table, as required. This is an effectivization of the classical Laurent theorem in the historical nontorsion domain, rather than a new qualitative matching classification.

Choose W divisible by the orders of all torsion ratios ζ_i=α_i^b/β_i^a. Split t into its W residue classes, denoted τ, and r_0 into its b possibilities. In each class (6) reads

    P_i(bt+r_0) α_i^{r_0} ζ_i^τ
        = Q_i(at+k) β_i^k.                               (9)

There are finitely many such classes, all computable. Select any matched pair whose roots are nontorsion, indexed i_*. Such a pair exists by assumption and (5); its β=β_{i_*} has h(β)>0 (its absolute value at a given embedding need not exceed one). Abbreviate P,Q,β and c=α^{r_0}ζ^τ≠0. The necessary equation is

    c P(bt+r_0)=β^k Q(at+k).                              (10)

With r_0,τ fixed, we separate cases depending on the actual polynomial degrees and their distinct roots. It is enough to analyze this single nontorsion pair to handle the whole system; the other equations restrict the resulting candidate set. In particular no hypothesis of a dominant real root or a multiplicative rank bound is needed.

## 3. A uniform effective two-unit estimate

We make explicit the favorable dependence on a varying place set. Work in any fixed explicit number field L (later a finite extension of K), with D=[L:Q], absolute values and weights normalized as in [B, Section 2]. Let T be a finite set of finite places, S_T all infinite places together with T, O_T the S_T-integers, and

    D_T=1+log|disc L|+Σ_{v∈T} log Np_v.

The announced theorem [G, Theorem 2.2] says that for r variables, R_0 fixed linear forms of coefficient height H(Lforms), independent r-form frames at each place, and parameter t_0, the hypotheses

    Λ(x)≤exp(−(r+1/(t_0+1))D h(x)),
    h(x)> C_ST(r,R_0,D,t_0)(D_T+H(Lforms))

give a nonzero relation y·x=0 of projective height ≤4^r(r+1)^2(1+H(Lforms)), independent of T and t_0. The constant multiplying D_T is effective and does not grow with the set except through D_T itself. This exact dependence is essential below.

**Lemma 1.** For nonzero u,v∈O_T^× and nonzero d=u−v∈L,

    h(u/v) ≤ max{2h(d), C_ST(2,3,D,1)D_T,144}.            (11)

**Proof.** Use x=(u,v), whose projective height equals h(u/v), and the three forms X_1,X_2,X_1−X_2, of coefficient height zero. At each place in S_T omit a largest coordinate and replace it by X_1−X_2. These two forms are independent, determinant ±1. The local product is |u v d|_v/||x||_v³; multiplying weighted products over S_T cancels u,v by their unit product formula. Outside S_T both coordinates are units and ||x||=1. Also ∏_{S_T}|d|_v^{e_v}≤exp(D h(d)). Therefore

    Λ(x)≤exp(D h(d)−3D h(x)).

If h(x) exceeds the first two bounds in (11), both announced hypotheses for rank 2 and parameter t_0=1 hold. The output y=(y_1,y_2) has both coordinates nonzero since u,v≠0, and u/v=−y_2/y_1; its height is at most 4²·3²=144. This proves (11), including the possibility that the maximum is attained in a boundary case. \(\square\)

**Corollary.** If u=t−ρ, v=t−σ with ρ≠σ and t an integer, and both are O_T-units, then

    log max(1,|t|)
       ≤ 2 max{2h(σ−ρ),C_ST(2,3,D,1)D_T,144}
           +h(ρ)+h(σ)+2 log 2.                           (12)

Indeed q=u/v≠1, and t=(qσ−ρ)/(q−1); the elementary height rules give the claimed inequality with h(q) from (11). More generally the left side is h(t) for algebraic t. Formula (12) is uniform over all finite T. It does not replace a moving place set by a fixed one or by an uncontrolled constant.

## 4. The nonexceptional branch: effective index bound

Fix r_0,τ and the selected nontorsion equation (10). Work in a fixed finite extension L splitting P and Q into linear factors. Enlarge a fixed finite set T_* so that α,β,c, all nonzero leading coefficients, a,b and any nonzero coefficient denominators under discussion are units or integral as required; also include all finite places at which any root of P,Q is nonintegral. Such a finite set can be computed by exact number-field arithmetic. For a fixed integer offset k, put

    A(T)=P(bT+r_0),   B(T,k)=Q(aT+k).

The capital T in this display is a polynomial variable, not a place set. The unit relation (10) implies equality of finite valuations of A(t),B(t,k) outside T_* whenever both evaluations are nonzero. We can restrict to these nonzero evaluations: P(n),Q(m) each has a bounded finite set of integer roots, and Section 2 implies any large common-value pair has both indices large. All bounded-index exceptions can be included by enlarging the finite square cutoff N_0. In fact either polynomial vanishes on finitely many explicit integers and (10) requires the other to vanish too, so this exclusion can be made directly.

### 4.1. Both polynomials are nonconstant

Over the function field L(k), the polynomials A(T) and B(T,k) are coprime. Every root of A(T) is a fixed constant ρ=(ρ_P−r_0)/b. Every root of B(T,k) is σ(k)=(σ_Q−k)/a for a root σ_Q of Q. Since k is an indeterminate, no such constant root equals an affine root of nonzero slope −1/a. Consequently the resultant

    E(k)=Res_T(A(T),B(T,k))                               (13)

is a nonzero polynomial in L[k], computable by a finite determinant. The standard adjugate identity for the Sylvester matrix gives

    E(k)=C(T,k)A(T)+D(T,k)B(T,k),                         (14)

where C,D have coefficients integral outside T_* (enlarge T_* once for fixed denominators if needed). To verify the integral assertion, one may form the Sylvester matrix over O_{T_*}[k], multiply by its adjugate, and read off the column corresponding to the constant coefficient; no division by any polynomial in k is needed. At a specialized k the identity remains valid, even if a degree dropped. Here degrees in T are actually fixed.

For any k with E(k)≠0, define

    T_k=T_* ∪ {finite places v: ord_v E(k)≠0}.

Then

    D_{T_k}≤C_2(1+log(|k|+2))                             (15)

with effective C_2. Indeed h(E(k))≤C_3+C_4 log(|k|+2) by polynomial height bounds, and the log prime norms in its support are at most 2D h(E(k)) by the product formula. Outside T_k, all evaluations in (14) are integral and E(k) is a unit, so min(ord_v A(t),ord_v B(t,k))=0. Their valuations are equal by (10), hence both are units. Since their leading coefficients are units and all linear factors are integral there, every factor t−ρ or t−σ(k) is a unit in O_{T_k}. These factors are nonzero by our cutoff.

Choose one fixed root of each polynomial; let ρ be from A and σ(k) from B. For the k under consideration they are distinct because E(k)≠0 (and each is explicitly of the indicated form). In (12), h(ρ),h(σ(k)),h(σ(k)−ρ) are bounded by C_5(1+log(|k|+2)) by height calculus. Together with (15) this proves

    log max(1,t)≤C_6(1+log(|k|+2)).                     (16)

Equations (8) and (16) contradict each other for t, hence N, sufficiently large: log(c_1 N)≤C_6(1+log(C_1 log(N+1)+2)) is eventually false. A computable threshold can be obtained by monotonicity after differentiating elementary functions, or by elementary estimates log x≤x^δ for any fixed positive δ and an explicit large cutoff. For example choose L_0 large enough that for all L≥L_0, C_6(1+log(C'_1(L+1)))<L+log c_1; this holds since the left derivative is <1/2 once L>2C_6 plus a constant, and checking the inequality at a sufficiently large L yields the claimed cutoff. Put L=log N and enlarge N_0 accordingly.

It follows that all sufficiently large solutions in this class must have E(k)=0. The integer roots of this fixed nonzero polynomial constitute a finite computable list; they can be determined by exact polynomial arithmetic or a Cauchy bound followed by exact tests. In particular the previously unbounded logarithmic offset is now in a computable finite set. This argument does not depend on either selected polynomial having simple roots.

### 4.2. One polynomial is constant and the other has at least two distinct roots

Suppose first Q is constant. Equation (10) implies that A(t) is already an O_{T_*}-unit, as β and the nonzero constant Q and c are units there (include their fixed support). Every factor of A(t) over L is therefore an O_{T_*}-unit. Take two distinct fixed roots ρ,σ of A. Formula (12) bounds log max(1,t) by a fixed computable constant. This bounds t and hence, by (8), every large pair. If P is constant and Q has two distinct roots, take two roots of B(T,k). They are affine shifts of distinct fixed roots of Q; their difference is a fixed nonzero value, and their scalar heights are O(1+log(|k|+2)). Since B(t,k) is again a unit, (12) gives (16), which contradicts (8) past an effective cutoff.

Thus there are no unbounded-offset families in this branch. One may simply return a finite table after increasing the global cutoff.

### 4.3. Both polynomials constant

The selected equation is β^k=cP/Q with fixed nonzero right side. As β is not a root of unity, h(β)>0 and h(β^k)=|k|h(β). Thus |k| is bounded by the explicit ratio h(cP/Q)/h(β). Enumerate this finite list and test the equation exactly; no ineffectivity from real logarithms occurs.

### 4.4. Solving all fixed offsets

For each computable integer k retained in the preceding branches, test the whole matched system (9) with that k, r_0 and τ fixed. Its coefficients are now fixed algebraic numbers, and each equation is a polynomial equation in t. If at least one nonzero polynomial remains, enumerate its finitely many integer roots by a Cauchy bound or exact factoring, and retain precisely those satisfying all equations, t≡τ mod W, and n=bt+r_0,m=at+k nonnegative. If every equation is identically zero as a polynomial in t, the solutions are exactly t≡τ mod W with n,m≥0. Since a,b>0, this is one arithmetic ray with an effectively computable starting point and step W. In index coordinates it is (3) with positive integer steps.

Thus the nonexceptional branches produce an exact finite table plus computable affine rays. The only remaining case is the selected equation with one polynomial constant and the other having exactly one distinct root, of arbitrary positive multiplicity. This is precisely the classical exceptional shape identified by Laurent and [SS0, Lemmas 3–4, Section 8]. We now give a direct effective solution covering it without leaving unknown finite indices.

## 5. The exceptional parameterization and exact tests

Suppose Q is constant and P(X)=p_0(X−ρ)^d with d≥1 and p_0≠0. The selected equation (10) becomes

    (n−ρ)^d=C β^k,                                       (17)

with explicit nonzero C. Split all integers k by k=dj+\(\ell\), where \(\ell\)∈{0,...,d−1}, j∈Z (this includes negative k). For each \(\ell\) choose all d complex-algebraic roots A of Cβ^\(\ell\) in a finite splitting extension. Then (17) is equivalent to one of the parameterizations

    n(j)=ρ+A β^j,
    k(j)=dj+ell,
    t(j)=(n(j)−r_0)/b,
    m(j)=a t(j)+k(j).                                    (18)

The roots can be computed by factoring the fixed polynomial over a number field. They are nonzero and all d roots are included, so no root-of-unity branch is lost. Conversely (18) satisfies the selected equation exactly whenever t(j) is an integer in the prescribed residue class (the class was used to derive C).

If P is constant and Q(X)=q_0(X−σ)^d, the selected equation gives (m−σ)^d=C β^{−k}, and the same split yields

    m(j)=σ+A β^{−j},   A^d=C β^{−ell},
    k(j)=dj+ell,
    t(j)=(m(j)−k(j))/a,
    n(j)=b t(j)+r_0.                                    (19)

Both (18) and (19) have one coordinate of the pure form v(j)=v_0+A λ_0^j, where λ_0=β or β^{-1} is nontorsion; the other coordinate and t are affine rational combinations of this value and j. In both cases all algebraic constants are explicitly known. No claim that all j satisfy integrality, reality, positivity or the other matched equations is made.

We show how to impose those exact restrictions algorithmically.

### 5.1. Effective one-variable zero sets of polynomial-exponential functions

We use a basic conditional consequence of the announced theorem, already derived in stronger explicit forms in [G, Lemma 2.5] and [B, Lemma 3.1]. We repeat the argument to clarify that it applies also to the parameters in (18)–(19), which may include negative j and degenerate root families.

**Lemma 2.** Given a finite polynomial-exponential function H(j)=Σ_i R_i(j)γ_i^j over an explicit number field, with R_i∈L[X] and γ_i∈L^×, the exact zero set in Z is effectively a finite set plus finitely many affine arithmetic progressions or rays. In particular one can compute its intersection with any such set.

For nonnegative j, split into residue classes modulo a common multiple of all torsion orders of root ratios, computable from the unit-group relation lattice. Substitute j=Mh+r, h≥0, and group equal bases γ_i^M. The grouped polynomial coefficients are fixed polynomials. If all are identically zero, that whole residue class consists of zeros. If only one is nonzero, its roots form a computable finite set. Otherwise exclude all integer roots of the nonzero grouped coefficients by finite computable cutoffs. The surviving coefficient values have height O(log(h+2)), in an O_T with fixed T, and every pair of distinct unit bases has nonzero ratio height growing linearly in h. [B, Lemma 3.1] says a zero would require a pair of unit heights separated by only O(log(h+2)), contradiction beyond an effective threshold. Thus the exceptional zeros can be enumerated completely. For negative j, apply the same argument to H(−h), using inverse bases and the polynomial arguments −h. This proves the lemma. Finite intersections of the computed representations use elementary integer congruences (Chinese remainder theorem with finite interval checks).

This is the effective one-index problem and is not claimed as an original result; it is stated here because its applicability to a **parameterized nonlinear family** is the key to removing remaining exceptional indices.

### 5.2. Rationality and the other matched equations

For each parameterization (18) or (19), work in an effective finite Galois extension L/Q containing all the constants (take the normal closure of their defining number fields). Impose rationality of both n(j),m(j) by the finitely many equations

    n(j)−σ(n(j))=0,   m(j)−σ(m(j))=0
           for σ∈Gal(L/Q).                              (20)

Each is a one-variable polynomial-exponential function (the conjugation fixes integer j). Their vanishing is exactly rationality, not merely real-valuedness, since the fixed field of Gal(L/Q) is Q.

For each remaining matched pair, use the equation from (9) rather than substituting variable powers α_i^{n(j)} directly. On the intended class it is

    P_i(n(j)) α_i^{r_0} ζ_i^τ
        − Q_i(m(j)) β_i^{dj+ell}=0.                       (21)

Each left side is a polynomial-exponential function in j over L: n(j),m(j) are sums of a polynomial of degree ≤1 and one geometric term (18) or (19); powers and products of such functions remain finite sums of polynomial coefficients times fixed nonzero bases raised to j. The factor β_i^{dj+\(\ell\)} is another geometric term. Thus (21) has a directly computable finite expansion in the class of Lemma 2. This observation avoids the invalid operation of treating β^{γ^j} as a polynomial-exponential function. The matching identity has already removed such double exponentials.

Use Lemma 2 to compute and intersect the zero sets of all equations (20),(21). We obtain a computable finite set of integers j and finitely many one-sided arithmetic rays (split a two-sided progression into two rays). For every j in this set, rationality and all spectral equations in their reduced form hold exactly. We still have to enforce the integrality and residue of t(j) and the nonnegativity of n,m; these tests cannot simply be replaced by a heuristic check.

The finitely many exceptional j can be checked by exact number-field arithmetic; retain a pair if t(j) is an integer congruent to τ mod W and n,m are nonnegative. When t is integral, n=bt+r_0 and m=at+k are integral automatically. Such a point satisfies the entire original system (6), because the exact congruence reinstates the torsion powers omitted in (21).

### 5.3. On every infinite ray the geometric base becomes rational

Consider one of the computed infinite rays j=j_0+M h, h=0,1,..., where M is a nonzero (possibly negative) integer. By (20), the selected coordinate v(h), equal to n or m as appropriate, is rational for every h≥0 and has the form

    v(h)=v_0+A' λ^h,   A'≠0, λ=λ_0^M.                    (22)

The number λ is not a root of unity because λ_0 is not. In particular λ≠1 and A'≠0, so the first difference v(1)−v(0) is nonzero. Taking the exact ratio of consecutive first differences gives

    λ=(v(2)−v(1))/(v(1)−v(0)) ∈ Q.

Then v_0=(v(1)−λv(0))/(1−λ) and A'=v(0)−v_0 also belong to Q. All three rational values can be computed exactly from the known algebraic constants. If λ<0, split h by parity, replacing the base by λ²>0 and changing the prefactor; otherwise retain the existing ray. This splitting preserves (20),(21) and keeps the starting index explicit. Afterward λ is a positive rational other than 1. In this parameter h, the expressions for k and t have the form

    k(h)=k_0+k_1 h   (k_0,k_1∈Z, k_1≠0),
    t(h)=A'' λ^h+B'' h+C'',                             (23)

with explicit rational A'',B'',C'' and A''≠0. Indeed t is obtained from v by subtracting a fixed r_0 in (18) or the affine k in (19) and dividing by b or a, respectively. The coefficient of λ^h is therefore nonzero. The other index is then obtained from the affine formula n=bt+r_0,m=at+k.

This rationality step is decisive: without it, modular arithmetic on an arbitrary algebraic base would not justify integrality. Here rationality on the entire ray has been proved exactly by the one-variable zero test, and the geometric representation proves rationality of the base.

### 5.4. Exact integrality and congruences on that ray

Write λ=u/v in lowest positive integer terms. If v>1, take any prime p dividing v. Then v_p(A''λ^h)=v_p(A'')−h v_p(v) tends to −∞, whereas v_p(B''h+C'') is bounded from below by min(v_p(B''),v_p(C'')) for all integer h, using v_p(0)=+∞. If B''=C''=0 this lower bound is +∞ and the same conclusion is immediate. Thus for all h past a computable integer cutoff, the two terms in t(h) have distinct valuations, the first is negative and is the smaller, and

    v_p(t(h))=v_p(A''λ^h)<0.

So t(h) is not integral beyond that cutoff. Enumerate the finite prefix exactly. This covers every rational nonintegral λ, whether larger or smaller than one. No unbounded sporadic exceptions to this p-adic argument exist because the strict valuation inequality is uniform for all later h.

If v=1, then λ=L is a positive integer, and L≥2 since λ≠1. Choose a positive integer D_0 clearing the denominators of A'',B'',C'', so

    D_0 t(h)=A_0 L^h+B_0 h+C_0,
       A_0,B_0,C_0∈Z.

The joint requirements t(h)∈Z and t(h)≡τ mod W are exactly

    A_0 L^h+B_0 h+C_0 ≡ D_0 τ  (mod D_0 W).              (24)

This is one finite modular recurrence. The state (L^h mod D_0W, h mod D_0W) evolves deterministically on a finite set, so it has a computable finite preperiod and a computable period, obtained by iterating until a state repeats. Test (24) on the preperiod and on every point in the period. The satisfying h form an explicit finite set plus finitely many arithmetic rays. This works even when L and the modulus are not coprime; no multiplicative inverses are assumed. It also handles negative rational coefficients and negative k.

Finally enforce nonnegative n,m. On each surviving infinite h-ray, t(h)=A'' L^h+O(h) with a nonzero rational leading coefficient (after reparameterizing the ray, the base remains an integer ≥2 and the sign of that coefficient is unchanged). Since a,b>0 and k(h)=O(h), both n(h),m(h) have nonzero exponential leading coefficients of this same sign. If it is negative, both eventually negative, and a computable finite prefix contains all possible nonnegative pairs. If it is positive, both eventually positive, with a computable threshold; test the finite prefix and retain the infinite tail. These cutoffs are effective by elementary exponential domination of a linear function (choose h beyond the point where L^h/h is increasing and verify a strict inequality there). Reparameterize each tail to start at zero. The resulting pair is exactly (4): the originally selected coordinate retains the pure exponential-plus-constant form, the other gets a linear term from k, and both leading coefficients are positive rationals. Divisibility and torsion congruences hold for every parameter by (24), and exact common-value equality follows from all matched equations.

This finishes the exceptional branch with a complete exact description and with no assumption on how many other roots are present or on their multiplicative dependence.

## 6. Completion of the algorithm

For each finite choice of r_0 and τ, inspect the selected nontorsion pair equation (10).

* Both polynomials constant: Section 4.3 yields finitely many offsets.
* Both nonconstant, or exactly one constant and the other with at least two distinct roots: Sections 4.1–4.2 yield a computable global index cutoff outside a finite list of possible offsets (empty when appropriate).
* One constant and the other single-root power: Sections 5.1–5.4 give all candidate solutions satisfying the entire matched system on that class, with the exceptional exponential parameterization and every finite leftover point.

Handle fixed offsets by Section 4.4. Take the maximum of all global cutoffs used by Section 2 and the finitely many branches in Section 4, search every (n,m) in that bounded square by exact field arithmetic for U(n)=V(m), and include those pairs. If Section 2 had already shown no full matching, simply return this table without branches. Each reported family and each additional point from the branches satisfies every exact pair equation (6) and has nonnegative integer indices, so is a genuine solution; the bounded table is itself evaluated directly. Conversely every common-value pair outside the table satisfies Section 2's strip and matching, belongs to one of the finitely many classes, and is covered by that class's proof. Thus the union is exactly (2). All operations terminate by fixed finite searches, elementary exact algebra, explicit upper bounds from the conditional theorem, or finite-state recurrence detection. This proves Theorem 1.

For a specified index pair, membership in each reported infinite family is decidable: affine rays use direct integer arithmetic; exponential families with positive rational leading coefficients grow eventually strictly in both coordinates, with a computable starting threshold and a computable parameter bound for a specified finite coordinate value. The finite prefix is checked directly. Thus one can delete from the finite table any pair already belonging to a reported family, obtaining the exact finite exceptions outside the infinite families if desired.

For bi-infinite integer indices, perform this algorithm on the four pairs U(ε n), V(ε' m), n,m≥0, ε,ε'∈{−1,1}. Their roots are α_i^ε,β_j^ε', their polynomial coefficients P_i(ε n),Q_j(ε' m), and both nondegeneracy and nontorsion hypotheses are preserved. Each output pair is sent to (ε n,ε' m). The union gives all integer-index common-value pairs, with the finite sets and the independently signed affine/exponential families as asserted; any zero-index duplication is harmless. No assumption about growth in one real time direction is needed. This proves the signed-index extension of Theorem 1.

This algorithm is not merely a proof of finite cardinality of the residual exceptional set. The exact finite set is enumerated because the global square cutoff for residual unmatched pairs and the exceptional parameter zero sets are both computable. This is the precise strengthening of the historical result.

## 7. Rank at least two: no exceptional exponential families

**Corollary 2.** If a full matching exists and the group generated by the matched roots modulo torsion has rank at least two, the exact solution set is a finite set plus finitely many arithmetic rays of type (3). The integer parameters and the complete finite set are computable. This is the fully effective version, within the stated nontorsion and nondegeneracy domain, of the classical nonexceptional classification in this rank setting.

The qualitative absence of nonlinear infinite families in this situation is already implicit in [SS0, Section 9] and the exceptional definition in [SS]. The following direct independent resultant proof shows exactly why the matching offsets become effectively bounded.

Choose two paired roots β_1,β_2 independent modulo μ(K). Such a pair exists because the full matching equates powers modulo torsion, so the two families have the same rational span of unit-group directions. For a fixed index residue class as above, the two equations (9) are

    F_i(T,k,Y_i)=A_i(T)−C_i Y_i B_i(T,k)=0,
    Y_i=β_i^k,  i=1,2,                                  (25)

where A_i(T)=P_i(bT+r_0), B_i(T,k)=Q_i(aT+k), and C_i is fixed nonzero. The polynomials A_i and B_i are coprime over K(k) by the same constant-root versus affine-root argument as in Section 4.1; this also holds if either is a nonzero constant.

If for either selected equation both input coefficient polynomials are constant, the equation directly bounds |k| by the scalar height identity because β_i is nontorsion, and Section 4.4 applies. Otherwise both F_i have positive generic degree in T. Consider their Sylvester resultant as a polynomial in the three independent indeterminates:

    E_2(k,Y_1,Y_2)=Res_T(F_1(T,k,Y_1),F_2(T,k,Y_2)).
                                                               (26)

It is a nonzero polynomial. To see this, regard F_1 as a polynomial over K(k,Y_1), and take any root in its algebraic closure. If it also were a root of F_2 over the extension obtained by adjoining the independent indeterminate Y_2, then the constant and linear coefficients in Y_2 of F_2 at that root would both vanish. That would give A_2=B_2=0 at a common root over an extension of K(k), contradicting coprimality. Every root of F_1 in an algebraic closure after adjoining Y_2 is one of its already algebraic roots over K(k,Y_1), since the roots of the fixed polynomial are unchanged by extension. This proves the assertion. Degree-zero equations were handled above, so the Sylvester determinant truly vanishes whenever two specialized positive-degree polynomials have a common finite root. It also vanishes for any simultaneous finite root after a specialization drops degrees, as the usual evaluation-vector kernel of the fixed-size Sylvester matrix shows.

Expand E_2 as a finite sum Σ_{e_1,e_2} R_{e_1,e_2}(k)Y_1^{e_1}Y_2^{e_2}, grouping identical exponent vectors. Since it is nonzero, at least one coefficient polynomial is nonzero. Substitute Y_i=β_i^k. Distinct exponent vectors give distinct nontorsion ratios of bases β_1^{e_1}β_2^{e_2}, by the multiplicative independence assumption. Thus the substituted function is a nonzero internally nondegenerate polynomial-exponential function of k. By the effective one-variable argument of Lemma 2, its zero set on all integers k is finite and exactly computable. Every solution of (25) gives such a zero. This bounds all possible offsets effectively (within the class), with no unknown exceptions. Now solve each k by Section 4.4 and include the original bounded table. No nonlinear family can survive, and the corollary follows.

## 8. Exact consistency examples and diagnostic

The classical n2^n=2^m gives (n,m)=(2^k,2^k+k), k≥0. Replacing 2 by −2 in the first sequence forces k≥1 by the sign of n; both are correctly retained by the exceptional parameterization. For the contracting case n·2^{−n}=2^{−m}, the exact nonnegative pairs are (2^k,2^k−k), k≥0, showing why global growth in height rather than absolute value matters. The recurrence equality 1+2^{−n}=1+4^{−m} gives n=2m for all signed indices and illustrates the harmless canceled torsion group. In the rank-two example n2^n+n3^n=2^m+3^m, the matching equations n=2^k=3^k force n=m=1; any incidental bounded non-matching pair is separately captured by the finite table. These examples do not prove the announced theorem. The supplementary exact Diagnostic.js and output record 1,004 checks of denominator cutoffs, non-coprime modular periods and signed nonlinear algebra.

## References

[B] Blake Stone, *Effective gaps and exact spectral matching of the common values of polynomial-exponential recurrences*, January 1, 2027, companion manuscript, Theorems 1–3, Lemmas 3.1–3.2. Immutable https://github.com/blakestone-x/math/blob/ef69a4aa50d8d5df55b0aafabd2545ce3d04843a/Number-Theory/Petho-EvertseLaurent-PolynomialExponentialRecurrences-EffectiveSpectralMatching-GapDichotomy-20270101/paper.md .

[G] Dave Goel, *Effective Growth, Pisot d-th Root, and Sparse Hadamard Quotient Theorems for Linear Recurrence Sequences*, Hexagon 2612.01119v1, https://hexagonmath.org/pdf/2612.01119v1 . Actual Theorem 2.2 and Appendix A reproduce the announced effective Subspace Theorem of Alpöge and an anonymous collaborator (December 7, 2026); Lemma 2.5 is the effective one-index polynomial-exponential antecedent, and Theorem 1.1 is effective growth. The theorem statement's first threshold is linear in the logarithmic place support, and its output height is independent of the place set. Both features are used exactly in Lemma 1 here. Goel's companion *Multiple reachability is decidable for diagonalizable linear maps of the plane and for rotations in every dimension*, Hexagon 2612.00955v1, https://hexagonmath.org/pdf/2612.00955v1 , Theorems 3.1,3.2,3.4, supplies the adjacent effective S-unit, lower-sum and constant-coefficient Laurent machinery.

[La] Michel Laurent, *Équations exponentielles polynômes et suites récurrentes linéaires*, Astérisque 147–148 (1987), 121–139, actual Theorem 3 and Lemmas 1–2, https://www.numdam.org/item/AST_1987__147-148__121_0.pdf . Also *Équations exponentielles-polynômes et suites récurrentes linéaires, II*, J. Number Theory 31 (1989), 24–53, DOI:10.1016/0022-314X(89)90050-4. These are the classical qualitative decomposition, logarithmic-neighborhood bounds and termwise matching antecedents.

[SS0] H. P. Schlickewei and W. M. Schmidt, *Linear equations in members of recurrence sequences*, Ann. Scuola Norm. Sup. Pisa 20 (1993), 219–246, actual Proposition 2 and Sections 8–9, especially Lemmas 3–4, https://www.numdam.org/article/ASNSP_1993_4_20_2_219_0.pdf . This already distinguishes the exceptional monomial-versus-constant equations, ordinary affine families, and exceptional exponential families; our parameterization is not a new qualitative form.

[SS] H. P. Schlickewei and W. M. Schmidt, *The intersection of recurrence sequences*, Acta Arithmetica 72 (1995), 1–44, DOI:10.4064/aa-72-1-1-44, official digitized PDF https://matwbn.icm.edu.pl/ksiazki/aa/aa72/aa7211.pdf . Actual (1.15),(1.20), Theorems 1–4 and Corollary 1. Theorem 3(a,b), printed p.5, explicitly leaves at most M_1 exceptional solutions beyond the effective index bound (1.27) and computed affine family (1.28). Theorem 4 gives analogous effective families and bounded-number exceptions for the exceptional case. The exact qualitative/classification and cardinality results are explicitly prior. Our conditional advance is bounding every isolated exceptional index and returning the complete exact set in the full nondegenerate nontorsion domain (including signed integer indices).

[V] Dave Goel, *The Skolem Problem Is Decidable in Every Finitely Generated Commutative Ring*, Hexagon 2612.01979v2, December 2026, https://hexagonmath.org/pdf/2612.01979v2 . Theorem 6.3 (printed pp.20–21) already gives effective logarithmic ratio and projective-term height bounds for each minimal vanishing block of a multivariate polynomial-exponential system, using the reported effective truncated Vojta inequality. Theorem 3(c) gives the corrected two-sided non-torsion nondegenerate scalar index cutoff, and a counterexample with a one-sided torsion family. These are direct prior for the initial ratio bound. Goel's vector linear orbit-intersection algorithm (§8.3) uses available dual Jordan coordinates λ^n and nλ^n, which can force an affine relation and are not available for arbitrary scalar projections. Neither that vector theorem nor the nondegenerate scalar bound determines the complete set of degenerate scalar common-value pairs, including isolated exceptions and nonlinear families. The latter full exact scalar effectivization is the remaining contribution here; no claim is made for the already solved vector orbit-intersection problem or first effective minimal-sum bound.

[P] Attila Pethő, *Common values of a class of linear recurrences*, Indagationes Mathematicae (2022), DOI:10.1016/j.indag.2022.07.002. The recent source describes the effective gap problem and earlier restricted dominant-root cases; the source is directly credited in [B].

Independent cold review and refreshed current/raw/own priority screening, including the exact [V] comparison, support the full all-index scalar degenerate effectivization in the stated signed nontorsion domain, not the credited nondegenerate or vector results. The conditional input remains explicit. No first unconditional solution or first description of the exponential families is claimed. The case where either input is a pure polynomial times a root-of-unity sequence is explicitly excluded; its polynomial-only or general perfect-power intersection questions are not answered here.
