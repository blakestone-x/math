# An effective decision and witness algorithm for arbitrary partition reducibility in the multivariate Schwartz–Zippel problem

## Abstract and exact source question

Doğan, Ergür, Mundo and Tsigaridas, *The Multivariate Schwartz–Zippel Lemma*, SIAM Journal on Discrete Mathematics 36(2) (2022), DOI 10.1137/20M1333869, arXiv:1910.01095v5, state an open algorithmic problem in their abstract and immediately after Theorem 1.6: detect partition reducibility for arbitrary block dimensions, not merely products of hypersurfaces. We give an unconditional decision and witness algorithm, exploiting their own finite-grid Lemma 2.3 and classical Gröbner elimination. We include a direct simultaneous interpolation proof, degree-explicit input sizes, positive and negative certificates, extension to systems of polynomials, and a separate compact first-order construction that makes no degree-bound assumption about witness varieties. The key finite-grid implication is explicitly credited to the source; our contribution is the algorithmic completion and the uniform certificate constructions. No priority beyond the source comparison is asserted.

## 1. Scope

Let K be an algebraically closed field, and let lambda=(r_1,...,r_m) be a partition of n into positive integers, not necessarily equal. Write x=(x_1,...,x_m) for blocks x_i in K^{r_i}. Let f_1,...,f_s be finitely many polynomials in K[x], and let Z denote their common zero set. We call Z lambda-reducible when there are positive-dimensional affine algebraic sets C_i in K^{r_i} such that their Cartesian product lies in Z. If irreducible varieties are desired, choose one positive-dimensional irreducible component from each C_i; the product remains contained in Z. This is exactly Definition 1.5 of the source for K=C and s=1. The source's Theorem 1.6 finds hypersurfaces in each block, which in dimensions at least three does not encompass all positive-dimensional varieties. The open statement after that theorem asks for a detecting algorithm for arbitrary lambda. We address the geometric problem as stated, not an arithmetic variant requiring rational points or rational irreducible components. The source also discusses rational-coefficient input in its separate hypersurface Problem 3.1; the present algorithm is valid for rational or algebraic coefficients, but the witnesses may require algebraic extensions. It is not a rational-Diophantine solvability algorithm.

When discussing an algorithm over K, we require an effectively presented coefficient field k embedded in K, with computable exact arithmetic and equality. For the usual symbolic algebraic input, k=Q, a number field, or a finitely generated rational function field is sufficient. Equivalently, in the algebraic arithmetic model we count exact operations and equality tests on the coefficients. This convention is needed because arbitrary complex numbers need not have finite effective representations. Algebraic extensions of k used for symbolic witnesses can be presented by defining polynomials. The decision is independent of which algebraically closed extension of k is chosen.

The empty system is trivially reducible (choose whole spaces), and a system having a nonzero constant polynomial is trivially irreducible because Z is empty. Discard zero polynomials. After these immediate tests, assume s>=1 and D=max_j deg f_j>=1. For each block i define D_i=max_j deg_{x_i} f_j, where the degree is total degree in that block, with other block variables as coefficients. Put d_i=max(1,D_i), B_i=d_i^{r_i}+1 and M_i=binom(r_i+D_i,r_i). Block degree zero means that every f_j is independent of x_i and causes no difficulty. All powers and binomial coefficients are finite explicitly computable integers.

## 2. Finite-grid equivalence and constructive simultaneous proof

**Theorem 1.** The following conditions are equivalent.

(i) Z is lambda-reducible.

(ii) There exist B_i distinct points u_{i,1},...,u_{i,B_i} in each K^{r_i} such that every f_j vanishes on every tuple in their Cartesian product.

(iii) The sets in (i) may be taken to be preimages under degree-D_i Veronese (monomial evaluation) maps of linear subspaces. In particular each defining family for C_i has at most M_i equations, all of degree at most D_i.

For a single polynomial, taking every d_i=D recovers the source's Lemma 2.3, which proves the implication (ii) to (i). The reverse direction is immediate because a positive-dimensional affine algebraic set over an algebraically closed field has infinitely many points. For the simultaneous system and blockwise degree version, we provide the following direct proof.

Let nu_i(x_i) be the column of all monomials x_i^alpha with |alpha|<=D_i, including 1, in arbitrary fixed order. Every f_j has a unique representation as a multilinear form T_j of the m columns nu_i: extend the coefficient tensor by zeros for monomials absent from f_j. Thus f_j(x)=T_j(nu_1(x_1),...,nu_m(x_m)). This is a multilinear form on K^{M_1} x ... x K^{M_m}, not a claim that f_j is multilinear in its original variables.

Suppose (ii). Define W_i as the linear span of nu_i(u_{i,a}), 1<=a<=B_i. Multilinearity and all grid equations imply that T_j vanishes on W_1 x ... x W_m for each j. Put

    C_i = {x_i : nu_i(x_i) belongs to W_i}.

Writing a basis of the annihilator of W_i as row vectors gives at most M_i polynomial equations of degree <=D_i. All B_i distinct sample points belong to C_i. If C_i were zero-dimensional, its number of distinct points would be at most d_i^{r_i} by affine Bézout for a finite zero set of polynomials of degree <=d_i. This bound is strict relative to B_i. Hence C_i has positive dimension. The degree-zero case nu_i=(1) gives C_i the whole space directly, because W_i contains 1. For all x_i in C_i the columns belong to W_i; the tensor vanishing proves that the product lies in Z. This proves (iii) and (i).

For completeness the finite-case affine Bézout bound used here does not require a complete-intersection input. Given finitely many equations of degrees <=d defining a finite nonempty set S in K^r, choose r successive linear combinations of the equations as follows. At each step, for each positive-dimensional irreducible component of the preceding common zero set at least one original equation fails to vanish identically on it, because the common zero set of all equations is finite. The linear combinations that vanish identically on each such component form a proper linear subspace of the coefficient space. There are finitely many such components; an infinite field is not the union of finitely many proper linear subspaces. Choose a combination outside their union. Cutting by it lowers the dimension of each positive-dimensional component by at least one or removes it, by the elementary hypersurface dimension bound. Every point of S remains in the intersection. After r steps the resulting intersection is finite, still containing S. The classical affine Bézout inequality for r equations of degrees <=d bounds the number of isolated common points by d^r; equivalently one may use the projective Bézout inequality with isolated affine intersection multiplicities at least one. If at a step no positive-dimensional component remains, stop and append arbitrary original equations without introducing larger components (or repeat an equation). The asserted cardinality bound follows. This is the finite-set part of the source's Theorem 2.1; no claim that saturation preserves a chosen generating-degree bound is needed.

No irreducibility, smoothness, generic coordinate choice, or Chow-form computation is required by the construction.

## 3. Exact decision via a finite polynomial system and certificate construction

For each block choose a coordinate h_i from 1,...,r_i. There are prod_i r_i choices. For that choice introduce unknown coordinates U_{i,a,b}, a=1,...,B_i, b=1,...,r_i, and one inverse variable z_i. Define

    Delta_i = product_{1<=a<b<=B_i}(U_{i,a,h_i}-U_{i,b,h_i}).

Form the finite polynomial system

    f_j(U_{1,a_1},...,U_{m,a_m}) = 0
       for every j and every (a_1,...,a_m) in prod_i [B_i],
    z_i Delta_i - 1 = 0    for i=1,...,m.                 (A)

All coefficients belong to k. The inverse equation exactly enforces pairwise distinct values of the chosen coordinate, not an invalid inequality such as sum of squares over C. It is sufficient to consider coordinate-distinct grids: every positive-dimensional affine set has at least one coordinate projection with infinite image, because otherwise it would lie in a finite Cartesian product of finite coordinate sets. Hence if Z is reducible there is a choice h_i and B_i points on each factor with distinct chosen coordinates, so (A) has a solution. Conversely every solution is a grid of distinct points; Theorem 1 gives witness C_i. This proves equivalence.

Compute a Gröbner basis for the ideal generated by (A) over k for each coordinate choice. The algorithm returns YES if one of these ideals is proper and NO otherwise. By the weak Nullstellensatz, properness is exactly existence of a common zero over an algebraic closure of k. It is also exactly existence over K, because scalar extension to a field is faithfully flat, and an algebraic closure of k embeds into any algebraically closed K containing k. One can instead use any exact algebraic-geometry polynomial-system feasibility routine.

This is a single finite algorithm; there is no search over increasing degrees or an unbounded list of candidate varieties. In particular it terminates on both reducible and irreducible inputs. Each branch has sum_i r_i B_i + m variables and s prod_i B_i + m equations. Grid-equation degree is at most D and the inverse-equation degree is <=1+binom(B_i,2). The number of branches is prod_i r_i. Standard exact Gröbner algorithms terminate on polynomial ideals over any effective field. These explicit counts give upper bounds polynomial in D and s when n is fixed for the input system size in dense descriptions (r_i and m are then fixed), not a claim of polynomial-time Gröbner computation.

**Negative certificate.** On each branch of a NO result, the basis contains 1. Retaining ideal-membership operations produces an identity 1=sum_l A_l E_l, where E_l are that branch's equations and A_l are polynomials over k. Exact coefficient equality verifies the certificate. A finite collection of these identities over every choice h is a complete certificate of irreducibility, because any reducible input would supply a solution on some branch.

**Positive certificate.** A solution to one successful branch can be constructed over an algebraic closure of k. For rational/algebraic inputs this can be done without any new algorithmic assumptions: enumerate elements of the computably presented algebraic closure and test finite tuples in the equations, which terminates once properness has already been established. Usual zero-dimensional slicing and triangular or rational-univariate representations are more efficient, but are unnecessary for termination. More generally one can either use an effective algebraic closure of the input coefficient field or represent a witness by a maximal ideal of a finite type k-algebra and algebraic defining equations. The elementary enumeration explanation presupposes a countable effective coefficient field with effectively enumerable algebraic elements and arithmetic; in a pure algebraic arithmetic model the proper ideal itself is a symbolic existence certificate and no claim is made that arbitrary field elements can be enumerated.

One can present the positive certificate simply as the finite grid encoded by algebraic numbers with exact arithmetic. The receiver checks all equations, verifies coordinate distinctness, and computes row-reduced bases of W_i^perp to produce the degree-bounded witnesses C_i in Theorem 1. An alternative small certificate uses basis columns of W_i, computed from the accepted grid, reducing tests of the coefficient tensor to prod_i dim W_i evaluations. To verify the positive dimension of a separately supplied C_i one may compute a Gröbner basis and Krull dimension directly.

The argument applies even if some r_i=1: positive dimension forces C_i=K, since every proper Zariski closed subset of the affine line is finite. The proof handles this without special exceptions, and no hypersurface of a one-dimensional block is incorrectly declared positive-dimensional. M_i=1 and D_i=0 are likewise covered.

## 4. Compact subspace and coordinate-projection formulation

There is a distinct first-order formulation avoiding the large explicit grid and using a number of existential unknowns depending on the monomial dimensions M_i. This can be useful when a polynomial-system implementation already supports quantifier elimination or symbolic parameters.

Introduce arbitrary square M_i by M_i matrices A_i of unknown entries, and unknown linear forms ell_i on K^{r_i}. Allow A_i to have any rank, including singular; its image is W_i. Let a_{i,b} be its b-th column. Require the finite tensor equations

    T_j(a_{1,b_1},...,a_{m,b_m}) = 0
       for every j and all b_i in [M_i].                    (B)

By tensor multilinearity these say exactly that T_j vanishes on the product of all matrix images. Define C_i={x_i: nu_i(x_i) in image(A_i)} as before. To enforce positive dimension without any degree argument, use, for every i, the first-order condition

    for all t in K there exist x_i in K^{r_i}, u_i in K^{M_i}
      such that  A_i u_i = nu_i(x_i),   ell_i(x_i)=t.         (C)

If (C) holds, C_i has infinitely many points, hence positive dimension; (B) then implies the product inclusion.

Conversely suppose lambda-reducibility. Theorem 1 constructs W_i; equivalently take W_i=span nu_i(C_i^{old}) for initial witnesses, so its preimage contains the old positive-dimensional variety. Choose any matrix whose columns span W_i. Every positive-dimensional affine algebraic set admits a linear form with image all of K on some positive-dimensional irreducible component. This is the usual linear Noether normalization lemma over an infinite field: for an irreducible affine variety of dimension r>=1 in affine space, a generic choice of r linear coordinates defines a finite dominant map to A^r. A finite dominant morphism is surjective by lying-over; the first coordinate has image K. In more detail, use the standard linear-projection version of Noether normalization, by selecting a projective linear projection avoiding the variety at infinity. Its finite map is obtained after choosing generic linear forms; algebraic closure ensures such forms exist. This proves existence of ell_i with (C), independent of possible other components. Thus the system (B),(C) with existential A_i and ell_i is equivalent to reducibility.

Effective quantifier elimination for algebraically closed fields now gives another exact algorithm from

    exists A_1,...,A_m, ell_1,...,ell_m :
        (B) and (C)_1 and ... and (C)_m.

Critically, the matrices and forms are chosen before the universal t; allowing their entries to vary with t would not certify a single product. There is no need to enumerate possible ranks or degrees of defining equations for C_i. There are sum_i (M_i^2+r_i) outer existential scalar variables, s prod_i M_i tensor equations of degree m in matrix entries, and m separate universal/existential blocks of the stated dimensions with polynomial equations. The original polynomial coefficients enter linearly into the tensor equations. This is a compact alternative logical formulation, not a claim that its quantifier elimination is faster than the direct finite-grid Gröbner test.

Moreover, treat the coefficients of the input f_j of given block-degree bounds as free parameter variables in either algorithm. Quantifier elimination produces a quantifier-free Boolean combination of polynomial equalities in those parameters which describes the entire reducibility locus. Consequently the locus is constructible in the coefficient affine space, uniformly over each algebraically closed field of fixed characteristic, and can be represented explicitly by an elimination process. We make no claim that it is Zariski closed or give a simple defining equation. One must preserve inequations through elimination; the naive Zariski closure of a projection would generally not give the exact parameter locus.

## 5. Application to the original theorem and limitations

For the exact source case K=C,s=1, the algorithm detects precisely the class of exceptional polynomials excluded by the multivariate Schwartz–Zippel incidence bound (Theorem 1.7). It applies to all positive block sizes and to products of varieties of arbitrary positive dimensions. Its positive output consists of finite exact witness data or explicit bounded-degree equations for factors; its negative output consists of finitely many algebraic contradiction identities. This fills the algorithmic request after Theorem 1.6 without any extra geometric assumption. It does not improve the incidence bound itself, prove arithmetic rational-point existence, or claim practical feasibility at large degree. The finite witness theorem with global D was already established in the source. The standard weak Nullstellensatz, Gröbner bases, affine Bézout and algebraically closed field quantifier elimination are classical tools; the direct subspace construction expresses why they apply to precisely this open algorithmic problem. The algorithm works for arbitrary characteristic for the mathematical existence equivalence, with effective arithmetic hypotheses as above. No complexity lower bound or polynomial-time claim is made.

Primary source and conventional search performed on 26 December 2026: Doğan–Ergür–Mundo–Tsigaridas, arXiv:1910.01095v5 (22 November 2021), Definition 1.5, Theorem 1.6 and following open paragraph, Theorems 2.1 and 1.7, Lemmas 2.2 and 2.3; journal DOI 10.1137/20M1333869. Earlier EuroCG 2020 paper explicitly asked the same general partition algorithm question. Their cited predecessor Mojarrad, Pham, Valculescu and de Zeeuw solves or analyzes the two-dimensional Cartesian product case. Conventional indexed exact-title, author, open-question and reducibility/Gröbner searches recovered the original question and special-case literature but no later explicit general decision algorithm. The transparent use of the source's Lemma 2.3 means the basic decision observation is a direct consequence of existing mathematical content; novelty of the algorithmic packaging is provisional. Independently internally audited. No external human acceptance or Lean verification claimed.
