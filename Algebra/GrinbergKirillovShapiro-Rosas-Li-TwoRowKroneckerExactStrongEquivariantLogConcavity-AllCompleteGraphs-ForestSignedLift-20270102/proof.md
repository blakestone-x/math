# Strong equivariant log-concavity of two-row Specht modules: exact complete-graph multiplicities and the signed forest extension

January 2, 2027. Candidate for independent audit.

## 1. Exact source question and statements

D. Grinberg, A. Kirillov and B. Shapiro [GKS], *Matching algebras and their Dunkl subalgebras*, [arXiv:2609.34260v3](https://arxiv.org/html/2609.34260v3), November 1, 2026, §6 Conjecture 6.3, conjecture the existence, in characteristic zero, of an \(\operatorname{Aut}(G)\)-equivariant injection
\[
P_{i-1}(G)\otimes P_{j+1}(G)\hookrightarrow P_i(G)\otimes P_j(G),
\qquad 1\le i\le j<\nu(G), \tag{1}
\]
where \(P_k(G)\) is the span of matching polynomials \(\prod_{\{a,b\}\in M}(x_a-x_b)\), \(|M|=k\), and \(\nu(G)\) is the matching number. Automorphisms permute the variables and hence send a matching polynomial to a possibly signed matching polynomial. The complete graph specialization is explicitly identified in the paragraph after their Conjecture 6.3 with the Specht modules \(S^{(n-k,k)}\) and the associated Schur-positive Kronecker difference. The authors credit Gui's stable result for fixed \(i,j\) and sufficiently large \(n\) (Gui Theorem 5.4), and ask for all admissible \(n\). They also note that Li's unsigned matching representation theorem does not directly solve the problem because of the orientation signs and the possible relations among the products.

We prove the complete graph specialization, with the exact irreducible multiplicities of its nonnegative difference. We also give a signed extension of Li's theorem and the resulting full forest case, and a saturation transfer to other classes. We do not prove (1) on arbitrary graphs.

**Theorem 1 (all finite two-row balancing inequalities).** For \(n\ge2\), let \(V_k=S^{(n-k,k)}\), \(0\le k\le\lfloor n/2\rfloor\). Over \(\mathbb C\), or any characteristic-zero field,
\[
V_{i-1}\otimes V_{j+1}\hookrightarrow V_i\otimes V_j
\quad\text{as }S_n\text{-modules for }1\le i\le j<\lfloor n/2\rfloor. \tag{2}
\]
Equivalently for every partition \(\lambda\vdash n\),
\[
\Delta_\lambda=
g((n-i,i),(n-j,j),\lambda)
-g((n-i+1,i-1),(n-j-1,j+1),\lambda)\ge0. \tag{3}
\]
Here \(g\) is the classical Kronecker coefficient. Moreover, if \(\ell(\lambda)\le4\), pad it as \(\lambda=(\lambda_1,\lambda_2,\lambda_3,\lambda_4)\) with trailing zeros and put
\[
\begin{split}
a&=\lambda_3+\lambda_4,\quad b=\lambda_2-\lambda_3,\\
c&=\min(\lambda_1-\lambda_2,\lambda_3-\lambda_4),\quad
L=a+b+1,\quad D=i-j-1 .
\end{split}
\]
Then the exact answer is
\[
\boxed{\displaystyle
\Delta_\lambda=\max\{0,\,
 \min(L+c,j+1,a+b-D)-\max(L,a-D)+1\}.} \tag{4}
\]
For \(\ell(\lambda)>4\), \(\Delta_\lambda=0\). Thus (4) describes the complete Schur-positive virtual difference, not just its sign. Iterating (2) gives monotonicity under any balancing of the two second-row lengths at fixed sum. We explicitly use Rosas's classical exact two-row Kronecker rectangle formula [R], Theorem 4, as the substantive antecedent; the new insight is what happens when its starting lattice point moves along a fixed-sum diagonal.

**Theorem 2 (signed matching representations and forest consequence).** For every finite simple graph \(G\), let \(W_k(G)\) be the linear space with a basis indexed by matchings of size \(k\), on which \(\sigma\in\operatorname{Aut}(G)\) acts by the product of its edge orientation signs times the permuted matching. Then the sequence \(W_k(G)\) is strongly equivariantly log-concave in characteristic zero. In particular the GKS Conjecture 6.3 is true for every forest \(G\), because in this class the matching polynomials are linearly independent in every degree. The theorem is a signed lift of S. Li's existing unsigned injection [Li], not a first unsigned matching result.

**Theorem 3 (arbitrary centrally saturated graph).** For any graph \(G\) on \(n\) vertices and admissible \(i,j\) as in (1), if the two central degrees are saturated, \(P_i(G)=P_i(K_n)\) and \(P_j(G)=P_j(K_n)\), then (1) holds. The outer degrees do not have to be saturated. This includes all complete multipartite graphs, all degrees \(i,j\le\kappa(G)\) of chordal graphs, and every graph with the known sufficient common-neighbor closure or linkedness hypotheses in the central degrees. The saturation antecedents are [GKS] and [DM] (complete multipartite and common-neighbor closure) and the separately audited chordal result [CB]. No statement about arbitrary nonsaturated quotient representations is inferred from Li's injection.

## 2. Rosas's formula in the coefficient convention

We first make the coordinate convention explicit to avoid confusion between the southwest/northwest path drawing and the algebraic coefficient indices. Work with formal variables \(x,y\). By the standard Schur comultiplication identity used in [R], for \(\lambda\vdash n\)
\[
s_\lambda(1,x,y,xy)
=\sum_{\mu,\nu\vdash n,\ \ell(\mu),\ell(\nu)\le2}
 g(\mu,\nu,\lambda)s_\mu(1,y)s_\nu(1,x).
\]
This also shows that if \(\ell(\lambda)>4\) all the multiplicities in question vanish (the four-variable Schur specialization is zero, and the right-hand products of two-variable homogeneous Schur polynomials are independent in their homogeneous alphabets, or use the standard GL\(_2\times\)GL\(_2\) specialization before setting the first variables to one). Multiplying by \((1-x)(1-y)\), the coefficient of \(x^p y^q\) for \(0\le p,q\le\lfloor n/2\rfloor\) is precisely
\[
g((n-p,p),(n-q,q),\lambda), \tag{5}
\]
since \((1-x)s_{(n-p,p)}(1,x)=x^p-x^{n-p+1}\), and the second term has exponent above half the degree. Thus no unstable-range correction from the Schur numerator remains in the admissible quadrant.

Write \(\phi=(1-x)(1-y)s_\lambda(1,x,y,xy)\), and \(\zeta=(1-xy)(y-x)\phi\). In the rational coefficient expansion from [R], Eq. (12) followed by its recurrence,
\[
\phi=\zeta \frac{1}{1-xy}\frac1y\sum_{r\ge0}(x/y)^r .
\]
For any given nonnegative coefficient of \(x^p y^q\) this is a finite coefficient calculation after expanding \((1-xy)^{-1}=\sum_{k\ge0}(xy)^k\), because \(\zeta\) is a polynomial in nonnegative exponents and any contributing \(k+r\le p\). A monomial \(x^u y^v\) of \(\zeta\) contributes to \([x^p y^q]\phi\) exactly if
\[
p-u=k+r,\qquad q+1-v=k-r
\]
for some \(k,r\in\mathbb Z_{\ge0}\). Such a pair is unique, and exists if and only if
\[
u+v\le p+q+1,\quad u-v\le p-q-1,\quad
u+v\equiv p+q+1\pmod 2. \tag{6}
\]
Equivalently \(p-u\ge |q+1-v|\) with matching parity. This is the reachability condition in the lattice convention of the coefficient expansion, with the first coordinate \(p\) decreasing by one on each step and the second coordinate moving by either \(+1\) or \(-1\). Every such integer endpoint can be reached while retaining nonnegative coordinates (perform any needed increasing steps in the second coordinate before the decreasing steps); no intermediate negative coordinates are required. This explicitly specifies the convention even if the picture is transposed.

Now use the exact source formula [R, Theorem 4, printed pp. 7–8; see also the rectangle identification at printed p. 11]. For \(0\le p\le q\le\lfloor n/2\rfloor\), with \(a,b,c,L\) as in Theorem 1 and
\[
d=|\lambda_1+\lambda_4-\lambda_2-\lambda_3|,\qquad U=a+b+c+d+2,
\]
define the two inclusive integer rectangles
\[
R_-=\{a,\ldots,a+b\}\times\{L,\ldots,L+c\},\qquad
R_+=\{a,\ldots,a+b\}\times\{U,\ldots,U+c\}.
\]
The theorem says that the Kronecker coefficient (5) is the number of points in \(R_-\) satisfying (6), minus the number in \(R_+\) satisfying (6):
\[
g((n-p,p),(n-q,q),\lambda)
=\#\mathcal A_-(p,q)-\#\mathcal A_+(p,q). \tag{7}
\]
We retain the source's exact signs and endpoints, including the \(+1\) shift in the starting second coordinate. The proof in [R] uses the Jacobi alternant and summation of its 24 signed terms to these two rectangular terms; we use that primary formula and do not claim a new expression for individual Kronecker coefficients.

To provide an independent numerical check of both conventions, our finite exact checker in Section 5 uses the alternant itself and the coefficient expansion, independently of the rectangles. In the ordering of rows \(1,y,x,xy\), [R, Eq. (10)] gives
\[
\phi=
\frac{
\det\left[z_\ell^{\lambda_m+4-m}\right]_{\ell,m=1}^4
}{
xy(1-xy)(y-x)(1-x)(1-y)
},\qquad(z_1,z_2,z_3,z_4)=(1,y,x,xy). \tag{8}
\]
The denominator is the Vandermonde after the initial multiplication by \((1-x)(1-y)\). Expanding (8) as in the preceding coefficient derivation yields the integer coefficients directly. Thus the path orientation, parity and endpoints in (7) have a separate exact check.

## 3. Fixed-sum balancing and the exact new multiplicity

Let \(A=\lambda_1-\lambda_2\ge0\), \(C=\lambda_3-\lambda_4\ge0\), so \(c=\min(A,C)\) and \(d=|A-C|\). By straightforward arithmetic
\[
U=\lambda_2+\lambda_4+\max(A,C)+2
  =\frac{n+|A-C|}{2}+2
  >\lfloor n/2\rfloor+1 . \tag{9}
\]
The strict inequality holds also when \(n\) is odd because the displayed integer is at least \(\lceil n/2\rceil+2\) when \(|A-C|\) is the smallest admissible positive odd value; in any case \(U\ge n/2+2\).

This observation fixes the behavior of the subtractive rectangle. Every point \((u,v)\in R_+\) satisfies \(v\ge U>q+1\), since all admissible \(q\le\lfloor n/2\rfloor\). In the reachability condition \(p-u\ge|q+1-v|\), the absolute value is exactly \(v-q-1\). Thus on this rectangle condition (6) reduces to just
\[
u+v\le p+q+1,\qquad u+v\equiv p+q+1\pmod2 .
\]
It depends only on the sum \(p+q\). The cardinality \(\#\mathcal A_+\) is therefore constant along any admissible fixed-sum diagonal.

In the positive rectangle \(R_-\), the full condition (6) is present, but when \(p\) increases by one and \(q\) decreases by one, its first inequality and parity stay unchanged while its second inequality is relaxed by two. Thus \(\mathcal A_-\) only grows. This proves the monotonicity of (7) for every partition \(\lambda\) and all admissible degree pairs \(p\le q\) that remain in the admissible quadrant after balancing. There is no asymptotic or stable-size hypothesis. Comparing the particular old pair \((i-1,j+1)\) with the new pair \((i,j)\) gives (3). By semisimplicity over characteristic zero and the fact that Specht modules give a split complete set of irreducibles over that field, nonnegative multiplicity difference proves the desired equivariant injection (2).

We can count the nonnegative difference exactly. Set \(S=i+j+1\) and \(D=i-j-1\). The old reachability difference bound is \(u-v\le D-2\), the new one is \(u-v\le D\); the sum bound and parity stay identical. Since \(D\equiv S\pmod2\), and \(u-v\equiv u+v\pmod2\), a newly admitted point must satisfy \(u-v=D\) exactly (the intermediate integer \(D-1\) has wrong parity). Conversely equality \(u-v=D\) together with \(u+v\le S\) gives a new point, and the parity is then automatic. Hence \(\Delta_\lambda\) equals the number of integer points in \(R_-\) on this single diagonal with the sum condition. Substitute \(u=v+D\); the inequalities become
\[
L\le v\le L+c,\quad a-D\le v\le a+b-D,\quad
2v+D\le S.
\]
The last bound is \(v\le (S-D)/2=j+1\). The inclusive integer interval has precisely the cardinality stated in (4). This proves the theorem including its explicit nonnegative decomposition and all corner cases (zero-width rectangles, trailing zero parts, and endpoints of the admissible triangle).

Observe that the proof gives the corresponding inequality for finite \(n\) from the exact Rosas formula; the cited Gui stable inequality is a related antecedent but no stability theorem is needed in this derivation.

### 3.1. Numerical log-concavity on every fixed-sum diagonal

The same exact rectangle geometry implies a stronger numeric statement about each irreducible coefficient, not merely (3).

**Corollary 1.1.** Fix \(n\), \(\lambda\vdash n\), and an integer \(m\) with \(0\le m\le2\lfloor n/2\rfloor\). For the integer interval
\[
\max(0,m-\lfloor n/2\rfloor)\le p\le
         \min(m,\lfloor n/2\rfloor),\qquad q=m-p,
\]
the nonnegative sequence
\[
g_p=g((n-p,p),(n-q,q),\lambda)
\]
is log-concave:
\[
g_p^2\ge g_{p-1}g_{p+1} \tag{10}
\]
whenever the three terms are in the interval. It has interval support (or is identically zero), is symmetric under \(p\leftrightarrow m-p\), and is nondecreasing up to its central value(s). This is a finite-size numerical Kronecker log-concavity statement in the specific two-row, fixed-sum direction; no analogous assertion is made for general triples of partitions or other directions.

Proof. If \(\ell(\lambda)>4\) it is identically zero. Otherwise use the same rectangle \(R_-\) and let \(S=m+1\). For integers \(d\equiv S\pmod2\), define \(q_d\) to be the number of points \((u,v)\in R_-\) with \(u-v=d\) and \(u+v\le S\). The exact count is
\[
q_d=
\max\left\{0,\min(L+c,(S-d)/2,a+b-d)-\max(L,a-d)+1\right\}. \tag{11}
\]
All endpoints are integers on this parity class, so there is no further floor or rounding term. The function inside the outer maximum is a concave piecewise-affine function of the real variable \(d\): a minimum of affine functions is concave and the negative of a maximum of affine functions is concave. Its strict positive set is an interval, so the positive support of the sequence \(q_d\) on the parity lattice is an interval (possibly empty). On any three consecutive lattice points on which both exterior terms are positive, concavity gives the middle term at least their arithmetic mean, hence at least their geometric mean. If either exterior term is zero, the corresponding log-concavity inequality is automatic. Thus \(q_d\) is a finitely supported nonnegative log-concave sequence on its step-two lattice, with no internal zeros. Finiteness also follows directly from the bounded rectangle \(R_-\).

The count of the lower rectangle satisfying (6) is the cumulative sum \(F_D=\sum_{d\le D,\ d\equiv S(2)}q_d\), where \(D=p-q-1=2p-m-1\). For completeness cumulative sums of a nonnegative log-concave sequence \(a_j\) with interval support are log-concave. Indeed \(a_i a_j\ge a_{i+1}a_{j-1}\) for \(j\le i\) by the monotonic consecutive ratios on its positive support; if a factor vanishes the inequality follows from interval support, since a nonzero right side would make both intermediate indices \(j,i\) lie in the positive support between \(j-1\) and \(i+1\). Summing over \(j\le i\), with \(A_i=\sum_{j\le i}a_j\), gives
\[
a_iA_i\ge a_{i+1}A_{i-1}
\quad\Longleftrightarrow\quad A_i^2\ge A_{i-1}A_{i+1}.
\]
Apply this to the parity lattice reindexed by consecutive integers. The sequence \(F_D\) is nondecreasing and log-concave.

For the fixed-sum left half \(p\le q\), equation (9) shows that the subtractive rectangle count is a single constant \(K\ge0\), so \(g_p=F_{2p-m-1}-K\) throughout this half. Subtracting a nonnegative constant from a log-concave nonnegative sequence preserves its log-concavity on intervals where the result is nonnegative. To verify the exact three-term assertion, take a log-concave triple \(x,y,z\ge0\) with \(x,y,z\ge K\). The difference
\[
(y-K)^2-(x-K)(z-K)
=y^2-xz+K(x+z-2y)
\]
is affine in \(K\). At \(K=0\) it is nonnegative, and at \(K=\min(x,z)\) it is the square \((y-K)^2\), also nonnegative. Since the actual \(K\) is between these endpoints, the difference is nonnegative. The Kronecker coefficients themselves are nonnegative, so this applies to every admissible triple in the left half. Their values are nondecreasing there from the monotonicity of \(F_D\), and any initial zeros precede all positive terms.

Symmetry of the Kronecker product interchanges \(p,q\), giving a reflected nonincreasing right half with the same log-concavity inequalities. At the center for even \(m\), the sole middle term is at least both neighbors, which are equal; for odd \(m\), the equal two central values are at least their immediately exterior neighbors. The remaining center inequalities are therefore valid as well. Consequently the full symmetric interval is log-concave and has interval support. This proves (10). \(\square\)

This proof does not rely on a general log-concavity theorem for Kronecker coefficients (which would be substantially more difficult and can have exceptional phenomena outside the present direction). It uses the individual coefficient formula in [R] and the same fixed-sum invariant of the subtractive rectangle established above.

## 4. Two transfer mechanisms for the graph conjecture

### 4.1 Centrally saturated graphs

For every graph \(G\) on \(n\) vertices, \(P_k(G)\subseteq P_k(K_n)\) canonically, by its subset of allowed matching products, and both spaces carry the action of \(\Gamma=\operatorname{Aut}(G)\le S_n\). If \(P_i(G)=P_i(K_n)\) and \(P_j(G)=P_j(K_n)\), restrict the \(S_n\)-equivariant injection from Theorem 1 first to the subgroup \(\Gamma\), and then to the subspace \(P_{i-1}(G)\otimes P_{j+1}(G)\) of its original domain. Its target is by the hypotheses exactly \(P_i(G)\otimes P_j(G)\). Restriction preserves injectivity and equivariance. This proves Theorem 3. In particular, [DM] already proves every complete multipartite graph saturated at all feasible matching degrees, hence (1) now holds on all complete multipartite graphs. The same argument applies to the \(k\)-linked, matching-complement, and common-neighbor closure conditions in [GKS, DM], and to the chordal graph criterion of [CB] whenever the central degree is at most connectivity.

### 4.2 Signed lift of Li's exact injection and forests

Fix arbitrary reference orientations of the edges. For \(\sigma\in\Gamma\) and oriented reference edge \(e\), let \(\epsilon_\sigma(e)\in\{\pm1\}\) encode whether \(\sigma\) sends its orientation to the reference orientation of \(\sigma(e)\) or its reverse. If \(w_M\) is a matching basis element, define the signed action
\[
\sigma w_M=\left(\prod_{e\in M}\epsilon_\sigma(e)\right) w_{\sigma(M)} .
\]
The sign convention composes correctly under two automorphisms, because the sign for each individual oriented edge does. Thus this is a representation \(W_k(G)\), and the canonical polynomial map \(w_M\mapsto p_M\) is \(\Gamma\)-equivariant onto \(P_k(G)\). For any ordered pair of matchings its tensor sign is the product of the edge signs, counted with multiplicity in the union edge multiset \(M\uplus N\); an edge occurring twice contributes its squared sign, equal to one.

Li [Li, §§2–3] constructs an explicit linear map \(\Phi_{i,j}\) between the ordinary unsigned matching-pair permutation modules of sizes \((i-1,j+1)\) and \((i,j)\). It is a linear combination of pairs obtained by swapping the two colors on a suitable odd alternating path of the single-colored part of the union of the two matchings, with coefficients specified by Li. In particular every output pair of a basis element has exactly the same **uncolored edge multiset** as its input. The map is equivariant for the ordinary unsigned permutations, and injective in characteristic zero by Li's Theorem 1.2 and its proof of this very map (the direct summands reduce to Boolean inclusion/hard Lefschetz). We import the explicit map and its injectivity from that primary source.

Use the same matrix of coefficients on the signed matching-pair spaces. Injectivity is unchanged as a linear-algebra property because the underlying basis and coefficient matrix are identical. For equivariance, fix one input pair and an automorphism \(\sigma\). Multiplication by the tensor orientation sign for that input is a single scalar \(c_\sigma\) determined by its edge multiset. Every output term has the same multiset, so its orientation sign under \(\sigma\) is exactly the same scalar \(c_\sigma\). Consequently the unsigned equivariance identity, multiplied by \(c_\sigma\), is precisely the signed equivariance identity on that basis pair; linearity proves it on the entire space. This proves the signed injection for every graph. Importantly, this argument does not assert that the map descends to a quotient by matching-product relations.

For a forest, the linear forms \(x_a-x_b\) for its oriented edges are linearly independent: a nonzero combination would have a nonzero coefficient at an appropriate leaf, or successively eliminate leaves. Extend them to linear coordinates in the ambient polynomial ring. Their distinct matching products are then distinct monomials in independent variables, and hence independent. This proves the exact \(W_k(G)\cong P_k(G)\) equivariant isomorphism for a forest, equivalently the polynomial facet of [GKS] Proposition 5.16. The signed injection therefore gives (1) in every degree of every forest, proving Theorem 2. If the graph contains cycles, this final independence argument is invalid and is not used.

## 5. Exact diagnostic and sources

The diagnostic `TwoRowKronecker-RosasFixedSum-ExactAlternantDiagnostic-20270102.js` checks the alternating determinant (8) by enumerating its 24 terms and extracting coefficients through the geometric denominator series in exactly the coefficient convention stated. It independently compares each result with the rectangle formula (7), then checks each multiplicity difference with (4) and its nonnegativity. This verifies all admissible coefficient cells for \(1\le n\le26\), including all partitions of \(n\) with at most four parts (and zero-padding). The portable V8/Node integer replay passed 114,617 coefficient cells and 79,623 admissible difference cells, also checking the numerical log-concavity inequality (10) at all 79,623 corresponding central triples. The proof above is analytic/combinatorial for all \(n\); this is a finite exact check, not the proof.

[GKS] Darij Grinberg, Anatol Kirillov, Boris Shapiro, *Matching algebras and their Dunkl subalgebras*, [arXiv:2609.34260v3](https://arxiv.org/html/2609.34260v3), Theorem 4.1 (complete graph Specht identification), Proposition 5.16 (forests), and exact Conjecture 6.3 and its complete-graph specialization in §6.

[R] Mercedes H. Rosas, *The Kronecker product of Schur functions indexed by two-row shapes or hook shapes*, J. Algebraic Combinatorics 14 (2001), 153–173, [arXiv:math/0001084v1](https://arxiv.org/pdf/math/0001084), Theorem 4 (printed pp. 7–8), Eqs. (8)–(12) and rectangle identification p. 11 of the preprint. The exact finite formula, including all integer cell geometry, is credited. Our contribution is the fixed-sum diagonal observation (9) and the resulting explicit difference (4), not the older individual-coefficient result.

[Li] Shiyue Li, *Equivariant log-concavity of graph matchings*, Algebraic Combinatorics 6(3) (2023), 615–622, [DOI 10.5802/alco.284](https://doi.org/10.5802/alco.284), §§2–3. Existing linear map preserving the uncolored edge multiset and its injection theorem credited. Only the orientation-sign twist is emphasized here.

[Gui] Tao Gui, *Conjectures on the reduced Kronecker coefficients*, Theorem 5.4, the stable one-row reduced coefficient inequalities cited by [GKS]. We make no first stable-range claim.

[DM] *Sharp degree thresholds for matching Specht saturation*, December 30, 2026, [immutable manuscript](https://github.com/blakestone-x/math/blob/d34819febadaec6d49bb8e4d2d5f23af2a2acb67/Algebra/GrinbergKirillovShapiro-DunklMatchingSaturation-SharpOreMinimumDegree-AllCompleteMultipartite-20261230/manuscript.tex). Exact common-neighbor closure/complete multipartite saturation antecedents.

[CB] *Matching Specht spaces on cactus and block-decomposed graphs: exact cycle relations, Hilbert recurrences, and chordal saturation*, January 2, 2027, [immutable proof](https://github.com/blakestone-x/math/blob/b713c917529b7d297992136da2e78d2459fe3b5d/Algebra/GrinbergKirillovShapiro-DunklMatching-CactusExactAllDegreeRelations-BlockTreeHilbertRecurrence-ChordalSaturation-20270102/proof.md). Exact chordal saturation corollary.

Fresh broad WRS (14,045) and AIRR (5,383) exact topic/title searches and current focused queries found no independent finite-all-size proof matching this result. The source explicitly cites stable-range results only. Current scope distinct from the classical formulas for individual coefficients, Li's unsigned injection and prior stable inequalities. Independent verification: root, prior, and comb independently reconstructed the entire finite rectangle proof, signed equivariance, and numerical log-concavity extension (cold HARD receipts on January 2, 2027). Root also verified the primary Rosas Theorem 4 and equation (10), and actual GKS Conjecture 6.3. Complete own-repository alias gate found no matching result. Final scoped current-prior gate passed; no external peer-review or priority assertion is made.
