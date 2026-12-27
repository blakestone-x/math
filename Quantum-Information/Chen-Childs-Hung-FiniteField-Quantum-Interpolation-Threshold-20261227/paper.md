# Multivariate quantum interpolation over every sufficiently large finite field: exact positive-success threshold and perfect success at twice that threshold

Two independent internal mathematical/source audits passed. This is a prior-derived resolution of two explicit questions in Chen–Childs–Hung, not a new Alexander–Hirschowitz theorem or quantum query lower-bound technique.

## Primary source and question

Jianxin Chen, Andrew M. Childs, Shih-Han Hung, "Quantum algorithm for multivariate polynomial interpolation", Proc. R. Soc. A 474, 20170480 (2018), DOI10.1098/rspa.2017.0480, https://pmc.ncbi.nlm.nih.gov/articles/PMC5806014/ and https://arxiv.org/pdf/1701.03990v2. The polynomial degree d and number n of variables are positive fixed integers, q is finite field size tending to infinity, J=binom(n+d,d). Source Eq. (1),(31) defines the characteristic-zero threshold
k_C(n,d)=n+1 if d=2,n>=2;
k_C=ceil[J/(n+1)]+1 if (n,d)=(4,3),(2,4),(3,4),(4,4);
k_C=ceil[J/(n+1)] otherwise.

Source §5, printed p. 13, asks (i) whether k_Fq may be bounded by C k_C with C independent of d, proposing 2 k_C as a plausible upper bound; (ii) whether k_C queries already achieve positive limiting (bounded-away-from-zero) success probability. The source itself explains how an affirmative answer to (ii) would imply 2k_C queries suffice for *perfect* success, via a projective-line incidence argument. This geometric argument is prior, credited verbatim in substance below. The paper also speculates k_Fq<=k_R, stronger than k_Fq<=2k_C if the real top typical rank is smaller, and asks real/complex general query lower bounds and computation of preimages. Those stronger questions are not resolved here.

The query model is the paper's addition oracle and arbitrary computation between oracle accesses. No claim is made of time-efficient implementation of a multidimensional inverse or arbitrary simultaneous growth in n,d,q. All constants only depend on fixed n,d.

## 1. Statement

For every positive n,d, let J and k_*=k_C(n,d) above. For each finite field F_q and k>=0 define the moment map
 Z_k: (F_q^n x F_q)^k → F_q^J,
 Z_k((x_i,y_i)_i)_a = sum_{i=1}^k y_i x_i^a, |a|<=d,
 R_k(q)=Im Z_k.
Here a ranges over all nonnegative n-index monomials of total degree <=d, including a=0. Zero weights permitted, so R_k includes all smaller ranks and is closed under multiplication by any field element.

Then uniformly through *all* characteristics, fixed n,d:
(a) For every k<k_*, |R_k(q)|/q^J <= C_{n,d,k}/q.
(b) For every q>Jd, at k=k_*,
 |R_{k_*}(q)|/q^J >= (1−Jd/q)/(d+1)^J.
(c) For every q>Jd+2(d+1)^J, R_{2k_*}(q)=F_q^J.

Thus k_* is the exact threshold for nonvanishing optimal worst-case quantum interpolation success probability as q→∞; 2k_* queries have success probability exactly 1 for every sufficiently large finite field, not merely 1−o(1). The success at k_* need not tend to one. The exact threshold for success tending to one may lie strictly between these bounds.

Parts (a),(b) imply that fields of fixed small characteristic, including characteristic 2 when d≥2, are covered. The proof uses the actual monomial moment map, not a polynomial written as a sum of d-th powers, since the factorial-based Waring identification can fail in small characteristic.

## 2. Characteristic-free Hermite interpolation gives a full Jacobian

Let K be algebraically closed of an arbitrary characteristic. For k points in K^n consider the Hermite evaluation map on polynomials f of total degree <=d:
 H_k(f)=(f(x_i), ∂_1 f(x_i),...,∂_n f(x_i))_{1<=i<=k}.
This is the affine form of evaluation of homogeneous degree d forms in P^n on the union of k double points, using the chart X_0=1. A degree-d homogeneous form vanishes on a double point in this chart if and only if its dehomogenization has value and first derivatives zero at the chart point; first-order Taylor expansion is valid in every characteristic. This is not the condition of only absolute homogeneous gradient vanishing in a characteristic dividing d; the value is retained throughout.

The characteristic-free generic double-point interpolation theorem gives maximal rank min(J,k(n+1)) except for the familiar quadratic and four sporadic exceptions. In particular H_{k_*} has full column rank J over every characteristic. Exact primary references supporting this characteristic scope:
* Karen A. Chandler, "A brief proof of a maximal rank theorem for generic double points in projective space", Trans. AMS 353 (2001), 1907–1920, DOI10.1090/S0002-9947-00-02732-X. Actual published PDF text available at https://scispace.com/pdf/a-brief-proof-of-a-maximal-rank-theorem-for-generic-double-54l72g7r3b.pdf . Its opening explicitly works over an infinite field K; Theorem 2 covers degrees >=4 and states the relevant quartic exceptions. It proves the high-degree and quartic cases without characteristic restriction. Direct AMS publisher PDF URL unavailable to our web reader, but published primary article copy (typeset pagination, DOI, theorem text) inspected.
* Karen A. Chandler, "Linear Systems of Cubics Singular at General Points of Projective Space", Compositio Math. 134 (2002), 269–282, DOI10.1023/A:1020905322129. Exact publisher PDF https://www.cambridge.org/core/services/aop-cambridge-core/content/view/6E4F70C2C464E35892DD09F2EE2D5BFC/S0010437X02000702a.pdf/div-class-title-linear-systems-of-cubics-singular-at-general-points-of-projective-space-div.pdf , printed p.269, Theorem 1 explicitly assumes an arbitrary infinite field K and gives cubic maximal rank except (n,k)=(4,7). It notes Waring equivalence requires appropriate characteristic; the interpolation theorem does not.
* Classical Alexander–Hirschowitz, "Polynomial interpolation in several variables", J. Algebraic Geom. 4 (1995), 201–222, and their earlier papers, credited throughout. Independent November2026 Jean-Marc Couveignes supervised interpolation notes https://www.math.u-bordeaux.fr/~jcouveig/interpolation.pdf Theorem6.1, Remark6.3, Table1 explicitly distinguishes characteristic-free Hermite rank from small-characteristic Waring failure; notes say earlier actual Hirschowitz 1985 §1.5 and Alexander–Hirschowitz 1992 Theorem0.1 establish stated characteristic scope. We rely primarily on Chandler's directly read statements, not an AI-authored survey by itself.

For clarity, the edge cases do not require those references. For d=1, evaluation and n derivatives at one point determine an affine polynomial. For n=1, k consecutive distinct points each of multiplicity 2 impose independent linear conditions until 2k exceeds d: a polynomial vanishing to double order there is divisible by product (X−x_i)^2, so kernel dimension max(0,d+1−2k) over every characteristic. For d=2,n>=2, n+1 projectively independent double points determine a quadric over every characteristic: by projective change map them to coordinate vertices, the value at each kills the corresponding square monomial, while the transverse first-order derivatives kill each mixed monomial. A general configuration lies in an affine chart and gives injectivity. For the sporadic exceptions choose k_* as defined, strictly above exceptional k, so appropriate higher k is full rank; for degree4 n=2,3,4 respectively the excluded k are 5,9,14.

Now differentiate Z_k as a polynomial map over K, using actual affine input coordinates. Its column corresponding to y_i is (x_i^a)_a; its column corresponding to the j-th coordinate of x_i is y_i(∂_j x_i^a)_a. At y_i=1, the Jacobian is the transpose of H_k in the monomial coefficient basis. The chart restrictions and generic injectivity therefore show that for k=k_* some J×J Jacobian minor is a nonzero polynomial over K, hence also over its prime field F_p. This applies to every p independently, with no need that one fixed integral minor survives all p. Its total degree is at most Jd, since each coordinate of Z_k has degree <=d+1 and differentiation lowers by one. No assumption on separability of a map of d-th powers is made.

## 3. Uniform finite-field image-density lower bound

We use a basic elementary counting lemma. Suppose F:F_q^N→F_q^J is given by J polynomials of degree at most D, N>=J, and a J×J Jacobian minor is a nonzero polynomial over F_q. If q>J(D−1), by the polynomial zero bound (Schwartz–Zippel) there exists a point of F_q^N where that minor is nonzero. Freeze the N−J unselected source coordinates at their values there to get a square polynomial map G:F_q^J→F_q^J of degree <=D whose Jacobian determinant is still nonzero as a polynomial. That determinant has degree <=J(D−1). Hence at least q^J−J(D−1)q^{J−1} source points have nonzero determinant. For each z∈F_q^J, at most D^J of these nonsingular points can lie in the fiber G(x)=z. Indeed they are isolated intersection points over the algebraic closure: independent gradients of the J defining equations give zero-dimensional local intersection and multiplicity 1 at such a point. The affine Bézout bound for isolated intersections is the product of equation degrees, <=D^J; this remains valid if the entire fiber has other positive-dimensional components because the bound counts only its isolated components. Equivalently use the standard generalized Bézout inequality for the sum of degrees of isolated irreducible components of a polynomial intersection. This fact holds over an algebraic closure of any characteristic.

Counting the nonsingular source points by their target values gives
 |Im F| >= |Im G| >= [q^J−J(D−1)q^{J−1}]/D^J.
For F=Z_{k_*}, D=d+1, proving (b). No delicate claim about geometrically irreducible fibers, rational points on arbitrary varieties, or Lang–Weil equivalence of image and closure is used; nonsingular isolated point counting suffices for a positive density. The explicit lower bound remains uniform even as p varies along q→∞.

Schwartz–Zippel here can be proved directly by induction on variables: for nonzero polynomial of degree e in last variable, use leading coefficient polynomial total degree <=D−e for exceptional first coordinates, and at most e roots at other coordinates, giving <=D q^{N−1}. This bound holds even when degree≥q, where it may be trivial.

## 4. Doubling by cone incidence (source's prior observation)

Let p∈F_q^J be a point outside R_{2k_*}. Every affine line through p contains at most one point of R_{k_*}. Otherwise two distinct u,v in R_{k_*} on the same line express p as a linear combination au+bv. Since R_{k_*} is closed under all F_q scalars and R_{2k_*}=R_{k_*}+R_{k_*}, this is impossible. (Also p not in R_{k_*} since 0 in R_{k_*}.) Every point in R_{k_*} thus determines a different affine line through p. There are (q^J−1)/(q−1) directions through p. Hence
 |R_{k_*}| <= (q^J−1)/(q−1) <= 2q^{J−1} for q>=2.
But our lower bound gives |R_{k_*}| >= (q−Jd)q^{J−1}/(d+1)^J > 2q^{J−1} whenever q>Jd+2(d+1)^J. Contradiction. This proves (c).

This is exactly the geometric observation suggested in Chen–Childs–Hung §5; the new application is proving its missing nonvanishing-density hypothesis by characteristic-free Hermite Jacobian and isolated-point Bézout. The incidence constant and explicit q threshold are elementary, deliberately not optimized.

## 5. Uniform vanishing below threshold via primitive integral equations

For k<k_*, source Theorem3.5, Eq30 (Alexander–Hirschowitz characteristic-zero dimensions) and Corollary3.7 imply the complex moment-map image lies in a proper algebraic subset of C^J. In detail, its projective homogenization is the k-secant cone of the degree-d Veronese (affine chart dense), and the characteristic-zero dimension is strictly less than J at k<k_*. Thus there is a nonzero polynomial relation in C[T_1,...,T_J] vanishing identically on Z_k.

This relation can be taken over Z primitive, and then survives every characteristic. To see this explicitly, choose a finite total degree M at which a nonzero complex relation exists. The map sending its coefficient vector to coefficients of its composition with the integer polynomial map Z_k is represented by a finite matrix over Z. A nonzero kernel over C implies rank deficiency over Q (rank computed by minors). Choose a nonzero rational kernel vector, clear denominators and divide by gcd to obtain a primitive integer polynomial A(T). Its composition A(Z_k) is identically zero in Z[source variables]. Primitivity means for each prime p at least one coefficient is nonzero modulo p, so reduction bar A is a nonzero polynomial over F_q for every characteristic p and still vanishes on R_k(q). Its degree is at most M, depending only on fixed n,d,k. The polynomial zero bound gives |R_k(q)|<= M q^{J−1}, establishing (a). This avoids erroneously deducing non-dominance in characteristic p from differential rank alone (which could miss inseparable dominant maps).

For k=0 the image is zero and the same statement is immediate. Because the source has finitely many k<k_*, constants can also be made uniform over that finite list.

## 6. Translation to quantum query probability

Chen–Childs–Hung §3.2.1 Eq. (10) prepares a uniform quantum superposition indexed by one representative source tuple for each z∈R_k; k phase queries attach the additive character χ(z·c), then a finite-field Fourier measurement yields true coefficient vector c with success probability |R_k|/q^J, exactly and independently of c. Use any nontrivial additive character of F_q (e.g. from its field trace), yielding orthogonality of the q^J character states. The representatives can be selected by finite brute force, so their existence imposes no computational assumption in the query-only model. Source §4 Lemmas4.1–4.2 proves the matching upper bound on average success of arbitrary k-query algorithms under uniform coefficients c and therefore also on optimal worst-case success. Thus the source model's optimal worst-case success is precisely |R_k|/q^J. Applying (a)–(c) gives the claimed sharp positive-success threshold and perfect double-query upper bound.

The construction only uses finite F_q and eventual q>d, where degree<=d coefficient vectors define distinct functions; no issue of polynomial identity as functions for tiny q interferes with the asymptotic theorem. No query gates beyond the source oracle's k phase queries are counted.

## 7. Earlier 2016 conjectures 4 and 5: prior quadratic obstruction and literal defect correction

Childs, van Dam, Hung, Shparlinski, "Optimal quantum algorithm for polynomial interpolation", arXiv1509.09271, https://arxiv.org/pdf/1509.09271, §5 printed p15 Conjectures4 and5 conjecture high-probability success whenever k>J/(n+1), for all fixed n,d. In literal universal form this fails when n=3,d=2, J=10, k=3>2.5 but k_*=4, or more generally whenever the quadratic threshold n+1 exceeds floor((n+2)/2)+1. The source's own 2018 followup §5 already states k_Fq(n,2)=n+1 and therefore effectively records the quadratic restriction; do not claim this counterexample as new.

Our lower bound gives a uniform all-characteristic O(1/q) failure in the analogous sporadic case (n,d)=(3,4), where J=35, k=9>35/4=8.75 but k_*=10. Here the standard catalecticant gives an explicit simple polynomial obstruction independently: index a 10×10 matrix by monomials of degree <=2 in three variables, and fill (a,b) entry z_{a+b}. A moment vector in R_k is a sum of k rank-one outer products of degree-two monomial evaluation vectors, so the matrix has rank <=k. Its determinant is a nonzero polynomial modulo every characteristic: choose evaluations at 10 generic points giving a full-rank evaluation matrix in the degree<=2 basis, which exists over any algebraic closure (independent monomials over an infinite field; one point at a time), and use all weights 1 so matrix=V V^T, determinant det(V)^2≠0. Thus rank-nine is impossible outside the zero set of that determinant. This is a prior catalecticant consequence, no claim of first objection. The earlier 2016 conjectures may remain interesting when k exceeds the corrected k_* threshold; no assertion of generic high-probability success at that smaller query number.

## 8. Priority and scope

Direct original paper and journal source checked, and exact author followup 2018 vs 2016 clearly distinguished. Conventional queries for Chen–Childs–Hung, finite-field multivariate query interpolation 2k_C, AH Hermite characteristic, prior and newer source status yielded the original and classical interpolation papers, not a directly stated resolution of these particular §5 questions. Current internal repo exact code search arXiv1701.03990 zero after main 635c7191af6b079d3f06f5eec1dc914ca3ba7d25. Root reran exact live repository and specialty-indexed queries on December 27, 2026; no exact resolution appeared. Direct comparison with Sophie Decoppet, arXiv:2212.03939 §5.2, finds only broader vector interpolation estimates, not this degree-independent exact threshold. Direct specialist archive coverage is incomplete; negative search is provisional only. We explicitly credit the entire classical AH/Chandler and source quantum query construction, optimality theorem, and source doubling incidence idea; no first priority claim. The missing link is a transparent polynomial-counting application connecting those ingredients.

No new AH characteristic theorem, no asymptotic success-one at k_C, no claim k_Fq<=k_R exactly, no time complexity result, no algorithmic security or physical/device claim.
