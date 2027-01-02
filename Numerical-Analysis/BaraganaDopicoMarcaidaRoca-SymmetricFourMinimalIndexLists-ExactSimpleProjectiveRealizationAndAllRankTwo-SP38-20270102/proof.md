# Four prescribed minimal-index lists in complex symmetric matrix polynomials: exact realization of all simple projective spectra and the full normal-rank-two problem

Blake Stone — January 2, 2027.

## Abstract

Baragaña, Dopico, Marcaida and Roca asked in §7 of their 2025/2026 work for structured analogues of their inverse realization theorem prescribing the complete eigenstructure and all four minimal-index lists of a polynomial or rational matrix. For complex symmetric polynomial matrices, we give a full explicit criterion for arbitrary size, grade and rank whenever all specified projective elementary divisors are simple and occur at distinct points, and a full criterion for arbitrary projective multiplicities at normal rank at most two. The polynomial inverse problem reduces exactly to a square symmetric matrix of weighted homogeneous entries, whose weights are the prescribed column-space minimal indices. In the all-rank simple case the only additional obstructions are a nested Hall condition and zero surplus at each tight negative-weight prefix, because these tight parts extract square factors from the determinant. A bidiagonal weighted chain and monomial cofactor expansion realize every remaining homogeneous determinant, with arbitrary prescribed finite and infinity roots. At rank two a common invariant factor is removed, leaving a primitive weighted symmetric block. When its low-capacity diagonal is forbidden the residual determinant must be a square, and otherwise every residual determinant is realized by interpolation. The exact unrestricted higher-rank multiplicity problem remains open here.

## 1. Problem, data and main results

All coefficients and projective points are over C, and symmetric means transpose symmetric, not Hermitian. A square matrix polynomial P(λ) of size n and grade d (the degree may be less than d) has normal rank r, 1≤r≤n. Its polynomial is an n by n matrix with entries of degree at most d. Its finite elementary divisors are given by polynomial Smith form; the infinity divisors are the zero elementary divisors of rev_d P(μ)=μ^d P(1/μ). As usual, for every projective point z there are r local nonnegative Smith exponents α_{z,1}≤⋯≤α_{z,r}, zeros included, and all but finitely many points have all exponents zero. A grade, n, r and finite support of these exponent lists specify all projective elementary-divisor data. In C[λ] the corresponding invariant factors are the products of the finite linear factors with these exponents, up to nonzero constant multiples. Infinity is part of the chosen grade, not an extra affine parameter value.

The rational column and row spaces have dimension r; each has a list of r minimal indices (degrees of a polynomial minimal basis). The left and right rational nullspaces have dimension m=n−r, each with its list of m minimal indices. In the symmetric case the two column/row lists must be identical, say u_1≤⋯≤u_r (nonnegative integers), and the nullspace lists identical, say e_1≤⋯≤e_m. Their degree sums also must agree:

    a = Σ_{j=1}^r u_j = Σ_{i=1}^m e_i.               (1)

For regular r=n the latter list is empty and a=0, so every u_j=0. The zero matrix r=0 is immediate with no divisors, empty column/row lists and n zero null indices. We consider d≥1; the grade-zero case also follows directly (all lists and projective data empty/zero and rank realized by a constant diagonal matrix).

Let

    w_j=d−2u_j,              W=Σ w_j=rd−2a.           (2)

The degree sum of prescribed projective divisors must be W, by the classical index-sum theorem [IS]. All w_j have the same parity as d, but may be negative. Sort the negative weights as −a_1,…,−a_h where a_1≥⋯≥a_h>0, and the nonnegative weights as b_1≥⋯≥b_l≥0 (h+l=r). Here the a_i are weight magnitudes, unrelated to their total-index parameter a in (1). For i=1,…,h set

    k_i = #{j : b_j≥a_i}.                            (3)

These counts are nondecreasing. Call a prefix i tight if k_i=i.

**Theorem 1 (all-rank simple projective data).** Suppose the projective elementary-divisor list consists of distinct simple points, each carrying exactly one exponent one and all other exponents zero. It may include the point infinity, and the empty list is permitted. A complex symmetric grade-d polynomial P of size n and normal rank r exists with the four prescribed minimal-index lists and these prescribed projective points if and only if:

1. the column and row lists agree, the two nullspace lists agree, their common sums obey (1), and the total number of simple projective points equals W in (2);
2. the nested Hall inequalities k_i≥i hold for every i=1,…,h;
3. every tight prefix k_i=i satisfies
\[
          \sum_{j=1}^i(b_j-a_j)=0.                  (4)
\]

Conditions (3)–(4) are vacuous if h=0. The matching conditions are explicit arithmetic tests on the prescribed column-space minimal indices; they do not depend on the positions of the distinct simple projective points. The theorem gives a completely constructive proof. In particular the four-list inverse problem with no projective divisors at all is fully solved: W=0 and the Hall inequalities force exact opposite-weight pairing (and arbitrary remaining zero weights), so the tight condition holds automatically.

**Theorem 2 (full rank one and rank two).** For r=1 arbitrary projective elementary-divisor multiplicities are realizable exactly when the equal lists/sums and degree total above hold, i.e. the only weight is nonnegative and equals the total specified divisor degree.

For r=2, write u≤v for the common two column-space indices, and define

    D_{11}=d−2u,    D_{12}=d−u−v,    D_{22}=d−2v.

Let g_1(X,Y),g_2(X,Y) be homogeneous invariant factors encoding all prescribed projective points and their two local exponent lists: each point contributes its first exponent to g_1 and its second to g_2. Thus g_1 divides g_2; the factors are defined up to nonzero constants with the usual homogeneous linear factors (for infinity use Y). Put δ=deg g_1 and

    A=D_{11}−δ,     B=D_{12}−δ,     C=D_{22}−δ,
    F=g_2/g_1.                                       (5)

Assume the two pairs of lists coincide as above, (1) holds, and deg g_1+deg g_2=W=2D_{12}. Then such a symmetric polynomial exists with these arbitrary projective invariant factors if and only if

    B≥0, and if C<0 then F is a square up to scalar.   (6)

The latter means every homogeneous linear factor occurs to even exponent in F, including the factor Y at infinity. If C≥0 no further restriction on F beyond its degree is needed. This is a full rank-two solution of the structured four-list problem, not just the simple-spectrum subcase. It also gives explicit counterexamples to inferring the symmetric realization merely from equal pairs of lists and the unrestricted matching/degree conditions.

These statements address the literal structured inverse question of [BDMR, §7], which they identify as challenging even before adding the two column/row lists. The precise editorial complex-symmetric specialization is SP-38 [NLA]. The question with arbitrary multiplicities at rank r≥3 is not claimed resolved; the results here are the full simple-projective class for every rank and the full arbitrary-projective class for ranks one and two.

## 2. Exact reduction to a weighted symmetric homogeneous problem

This elementary but important reduction preserves the degree cap, all four lists, and infinity. It is not enough to use an unstructured realization with matching degree sums and symmetrize it: that can change Smith data or introduce square-factor restrictions. We give both directions.

Suppose the column/row lists and nullspace lists agree respectively and satisfy (1). By De Terán–Dopico–Mackey–Van Dooren [Z, Theorem 6.1], arbitrary equal-sum nonnegative degree lists have dual minimal bases N(λ) of size r by n with row degrees u_j and M(λ) of size m by n with row degrees e_i, satisfying NM^T=0. Their row-leading coefficient matrices have full row rank and they have full row rank at each finite parameter value. This established result works over arbitrary fields and provides a constructive zigzag model. Let U=N^T, of size n by r with column degrees u_j. It has full column rank everywhere, including its column-leading coefficient matrix U_{\rm lead}. It admits a square unimodular polynomial completion V=[U,\widehat U] (standard completion of a minimal basis, see [S, discussion following Theorem 3.5]). The case r=n is U=I with no M.

We seek a symmetric rationally invertible r by r polynomial S(λ) with entrywise bounds

    deg S_{ij}≤d−u_i−u_j=(w_i+w_j)/2.                (7)

A negative bound means the entry is zero. Form

    P=U S U^T=V diag(S,0_m) V^T.                     (8)

Its degree is at most d by the entrywise weighted bounds. Its normal rank is r. Its rational column space equals the column space of U because S invertible and U^T surjective over C(λ). Thus those columns form a minimal basis of that space with precisely the u_j. The rational right nullspace of P is ker N since U injective and S rationally invertible; the minimal basis M^T gives exactly e_i. Symmetry supplies the left and row lists. The unimodular congruence (8) preserves all finite Smith exponents (with additional identically zero directions).

For the infinity data, regard each S_{ij} as a homogeneous binary form

    s_{ij}(X,Y)=Y^{d-u_i-u_j}S_{ij}(X/Y)               (9)

of its specified nonnegative degree; if the prescribed degree is negative it is identically zero. This is the standard identification of polynomials of bounded degree with homogeneous forms of that grade, so no leading-degree equality is assumed for an individual entry. Let U^\infty(μ) be the individually reversed columns μ^{u_j} U_j(1/μ). Their values at μ=0 form the full rank U_{\rm lead}. Then exactly

    rev_d P(μ)=U^\infty(μ) S^\infty(μ)
                                       U^\infty(μ)^T,
    S^\infty_{ij}(μ)=s_{ij}(1,μ).                   (10)

Because U^\infty has full column rank at zero, it can be completed by columns to an invertible matrix of local analytic germs, whose determinant is a unit near zero (choose constant extra columns giving a nonsingular value). Thus the local nonzero Smith data of rev_d P at zero equal those of the square block S^\infty, again with zero directions adjoined. Similarly at any finite point they equal those of s_{ij}(λ,1) by (8). Thus one may work directly with the weighted homogeneous symmetric matrix s of (9) and its local Smith exponents in these two projective charts. Its determinant is a homogeneous form of total degree W, since every nonzero permutation term has total degree Σ_{i}(d−u_i−u_{\pi(i)})=W. This is the exact ambient projective determinant degree, not a claim on the affine degree when some roots are at infinity.

Conversely, suppose P is an arbitrary polynomial realizing the stipulated lists. Choose a polynomial minimal basis U of its rational column space with degree list u_j (unique as a list). Its row-leading rank and full finite rank are standard. Let W_0 be a polynomial left inverse from a unimodular completion, so W_0 U=I. The rational column space of P is that of U, hence U W_0 P=P; by transpose P W_0^T U^T=P. Put

    S=W_0 P W_0^T.

This is a symmetric polynomial with P=U S U^T and rank r; since P has rank r and S is square size r, S is rationally invertible. Its degrees obey (7) exactly, as the following leading-degree argument shows. Let

    k=max_{S_{ij}≠0}(u_i+u_j+deg S_{ij}).

The coefficient of λ^k in U S U^T is U_{\rm lead} T U_{\rm lead}^T, where T has the leading coefficients of those entries S_{ij} attaining the maximum in the corresponding positions and zero elsewhere. T is nonzero. Since U_{\rm lead} is injective and U_{\rm lead}^T surjective, this product is nonzero (multiply by a left and right inverse over C). Every term of P has degree at most k, so deg P=k. As the given grade is d, k≤d and (7) follows. The local Smith equivalences of (8)–(10) apply to this U too. Finally the degree sum (1) is necessary because U^T and a minimal right nullspace basis are dual (rational row space U^T equals that of P), and the established dual minimal-basis index equality gives their equal sums. Our exact reduction is proved.

Thus, after the list agreement/sum conditions, the four-list symmetric problem is equivalent to the following weighted regular problem: construct a square symmetric matrix s of homogeneous binary forms of degrees (w_i+w_j)/2 where negative degrees force zero, such that its projective local Smith exponent lists equal the prescribed ones. It retains all arbitrary column-space degrees, not merely their sum.

## 3. Necessary arithmetic conditions for the simple case

Permute the weighted coordinates so the nonnegative weights b occur as the low part and negative weights −a_i as the high part. All high-high matrix entries are zero. The high rows can have nonzero entries only against the low columns j with b_j≥a_i. Their eligible sets are nested prefixes {1,…,k_i}. This crosses parity automatically because all weights have the same parity as d.

If k_i<i for some i, the i high rows corresponding to the largest a_1,…,a_i are supported in fewer than i low columns. They are linearly dependent over C(λ), so the determinant is zero. Hence any full normal rank s must satisfy k_i≥i. Equivalently b_i≥a_i for all i≤h, and l≥h. This also proves each prefix surplus sum in (4) is nonnegative.

Suppose k_i=i is tight. Then the first i high rows have nonzero entries only against the first i low columns. Similarly, by symmetry the first i high columns have nonzero entries only against the first i low rows. Let Q_i be that square high-low block. Every nonzero determinant term must pair the i high rows with the first i low columns bijectively, and independently the i high columns with the first i low rows bijectively. Removing those indices leaves a square submatrix s_{\rm rest}. Expanding first along these high rows and then along the associated high columns gives the exact factorization, up to sign,

    det s= ± det(Q_i)^2 det(s_{\rm rest}).             (11)

This reasoning is valid even if the low rows also interact with other low or high coordinates outside the prefix; they have already been eliminated by the two compulsory bijections.

Since det s nonzero, det Q_i nonzero. It is homogeneous of degree

    T_i = (Σ_{j=1}^i b_j−Σ_{j=1}^i a_j)/2 ≥0.        (12)

Indeed every nonzero permutation term in Q_i has that degree. For a prescribed set of distinct simple projective points the determinant of s has only simple homogeneous linear factors. A nonconstant homogeneous binary form over C has a projective zero (factorization into homogeneous linear forms, also including Y), and its square has multiplicity at least two there. Thus (11) forces det Q_i nonzero constant and T_i=0. This proves every tight-prefix zero-surplus condition (4), including cases where the forbidden repeated point would be infinity. Necessity of all listed arithmetic conditions is now established.

## 4. Sufficient construction for arbitrary squarefree homogeneous determinant

Assume the conditions of Theorem 1. Let F(X,Y) be the homogeneous form of degree W whose zeros are the prescribed distinct simple projective points, with any nonzero overall scalar (constant when W=0). We construct s with det s a nonzero scalar multiple of F. Its projective local Smith lists are then exactly as desired, because a simple determinant zero of a square matrix on a local chart forces exactly one exponent one and all others zero.

### 4.1. Neutral tight-prefix reduction

Put i_0 equal to the largest tight prefix i (or zero if none). If i_0>0 then (4) and b_j≥a_j for j≤i_0 force b_j=a_j individually for all those j, since their nonnegative differences sum to zero. For each corresponding high-low pair the symmetric two-dimensional block

    [[0,1],[1,0]]

has the required weighted entry degrees: the off-diagonal degree is (b_j−a_j)/2=0, the zero diagonals satisfy any caps, and its determinant is a nonzero constant. We take these pairs in direct sum, assigning zero to their couplings to the other coordinates. Remove them from the still-to-be-realized weight lists. Since the removed total weight is zero, W is unchanged. For each remaining high at index i', its eligible count among the remaining lows is k_{i_0+i'}−i_0≥i'+1, because the original prefix larger than i_0 is not tight and satisfies k_i≥i. Thus the residual lists have **strict Hall**

    b_{i+1}≥a_i for i=1,…,h,                          (13)

where we relabel after removal. In particular if h>0 then at least h+1 low coordinates remain. If there are no remaining high coordinates, all remaining weights b_j are nonnegative. Partition the prescribed W simple roots arbitrarily among scalar blocks of degree b_j, possible because their sum is W. Place the corresponding homogeneous form on each diagonal and zeros elsewhere. This realizes F (up to a nonzero scalar) and completes that case. It also handles r=1 in the simple case and an entirely empty residual list.

### 4.2. One weighted bidiagonal chain

Suppose h>0 after this removal. Use the first h+1 nonnegative weights b_1,…,b_{h+1}. The leftover low weights b_{h+2},…,b_l will later be realized by scalar blocks. For i=1,…,h put

    p_i=(b_i−a_i)/2,    q_i=(b_{i+1}−a_i)/2.          (14)

Both are nonnegative integers by (13) and common parity of weights. Define the h by h+1 matrix B(X,Y) with just two possibly nonzero entries in each row:

    B_{i,i}=X^{p_i},     B_{i,i+1}=Y^{q_i},          (15)

all others zero. Each entry has exactly its permitted homogeneous degree, including constants if an exponent is zero. Let A=diag(A_1,…,A_{h+1}) be a diagonal homogeneous block with A_j of degree b_j, to be specified. Define the symmetric chain block

    s_chain = [[A,B^T],[B,0_h]].                     (16)

It obeys every weighted entry-degree rule. Its homogeneous determinant degree is

    W_{\rm ch}=Σ_{j=1}^{h+1} b_j−Σ_{i=1}^{h}a_i.     (17)

The h by h minors deleting column j of B are explicit monomials:

    m_j = X^{Σ_{i<j} p_i} Y^{Σ_{i≥j} q_i}.          (18)

Indeed deleting one column divides the remaining lower/upper triangular blocks into the product of diagonal X entries up to that column and off-diagonal Y entries after it. The same identity includes j=1,h+1 with the empty sum zero.

The determinant of (16) is exactly

    det s_chain = (−1)^h Σ_{j=1}^{h+1} A_j m_j².      (19)

One can see this directly by determinant permutations: the h high rows must consume h different low columns, and the h high columns similarly consume h low rows, so exactly one low-low entry occurs. Because A is diagonal this entry has the same row and column j. Its complement has block form [[0_h,B_{\widehat j}^T],[B_{\widehat j},0_h]], determinant (−1)^h det(B_{\widehat j})². Summation gives (19), with no additional terms or sign ambiguity.

The square monomial m_j² contributes degree in X equal to

    s_j=Σ_{i<j}(b_i−a_i),                            (20)

and degree in Y equal to Σ_{i≥j}(b_{i+1}−a_i). Their sum is W_ch−b_j. Thus as A_j ranges over all homogeneous forms of degree b_j, its term A_j m_j² ranges over all monomials of total degree W_ch whose X exponent lies in the integer interval

    [s_j, s_j+b_j].                                  (21)

These intervals cover every integer from 0 to W_ch. Indeed s_1=0, s_{j+1}−s_j=b_j−a_j lies between 0 and b_j, so the next interval starts inside the previous one. The last endpoint s_{h+1}+b_{h+1} is exactly W_ch. All endpoints are integral and every interval lies within [0,W_ch] because the complementary Y degrees are nonnegative.

Consequently every homogeneous form F_ch of degree W_ch is a linear combination of these terms. More concretely, expand F_ch into binary monomials, assign each exponent to any one of the intervals (21) containing it, divide that monomial by m_j², place its coefficient in A_j with the fixed overall sign (−1)^h. This is an explicit finite linear allocation algorithm and (19) then gives det s_chain=F_ch. No polynomial square root or nonlinear solve is needed in this step, and the positions of the roots are unrestricted.

For completeness, B has full row rank h at every projective point: if both X,Y nonzero every minor in (18) is nonzero; at X=0 the minor j=1 is a nonzero pure Y monomial; at Y=0 the minor j=h+1 is a nonzero pure X monomial. Thus s_chain always has rank at least 2h, so even if F_ch has repeated zeros it has at most one nonzero elementary-divisor exponent at each root. We use only the simple-spectrum consequence for general-rank Theorem 1, but this fact explains the cyclic weighted chain mechanism.

### 4.3. Assemble the prescribed projective roots

The remaining W desired simple roots split arbitrarily into W_ch roots for the chain, and b_j roots for each leftover j=h+2,…,l. The count is exact because their degree sum equals W and the earlier neutral blocks contributed no weight. All numbers are nonnegative by (14)–(17). Choose each corresponding homogeneous product of linear factors. Realize the chain determinant by (19)–(21), place the remaining products in scalar diagonal blocks, and take their direct sum with the neutral constant pairs from §4.1. This is the desired s obeying all weight rules. Its determinant is a nonzero scalar multiple of F, hence has precisely the stipulated local Smith exponents at every projective point. Finally the dual minimal basis construction (8)–(10) realizes the given four minimal-index lists, grade, size and rank. This proves sufficiency and Theorem 1.

The argument is valid at every admissible d,r and weight list, even when some U column degrees exceed d, provided the explicit pairing tests allow them. It also proves the assertion about the completely singular case W=0: matching sorted b_j≥a_j gives Σ_{j≤h}(b_j−a_j)≥0 and leftover b_j≥0; W=0 makes all these zero individually. Then every high can pair with an equal opposite weight, with leftover zero weights represented by nonzero scalar constants. No additional eigenvalue or real-sign constraints occur for complex transpose symmetry.

## 5. Full normal-rank-two arbitrary projective multiplicity criterion

We now abandon the simple-spectrum assumption and solve r=1,2 for arbitrary projective local Smith lists, with repetitions and any infinity exponents.

For r=1 the homogeneous block is scalar of weight w=d−2u. Its determinant is itself, and all specified exponents are realized by taking the homogeneous product of the corresponding linear factors provided w equals their sum, as required by (1)–(2). Its weighted degree is exactly w. This proves rank one.

Let r=2 with sorted u≤v. The weighted homogeneous block has entries s_{11},s_{12},s_{22} of respective prescribed (possibly negative) degrees D_{11},D_{12},D_{22}. Symmetry gives s_{21}=s_{12}. The prescribed two nonzero local invariant exponents at each point determine homogeneous factors g_1,g_2 with g_1|g_2 as above. Their degrees satisfy deg g_1+deg g_2=2D_{12}. Every entry must be divisible by g_1: at each projective point all entries have vanishing order at least the smallest local exponent. The factorization of homogeneous binary forms into linear factors makes divisibility simultaneous over every point, including Y. Conversely, if all entries are so divisible and the residual entries have no common projective zero, the first residual invariant factor is trivial at every point.

Divide s by g_1. We must realize a residual symmetric block

    T=[[a,b],[b,c]]                                   (22)

where the entries are homogeneous forms of degrees A,B,C from (5), or zero when the corresponding degree is negative, whose entries have no common projective zero, and whose determinant is the prescribed homogeneous F=g_2/g_1 up to nonzero scalar. Here A≥B≥C because u≤v; also A+C=2B and deg F=2B. The two residual local invariant exponent lists will be trivial first factor and exactly the zero orders of F second, because for a rank-two matrix the first local Smith exponent is the minimum entry valuation and the sum is the determinant valuation. Multiplying back by g_1 adds its local vanishing order to both, giving the exact prescribed local lists (including infinity).

If B<0 then F would have negative degree, impossible. Equivalently b=c=0 (C≤B) forces zero determinant. If C<0 then c=0, so det T=−b²; necessarily F is a homogeneous square up to scalar. This is a genuinely stronger structured restriction: an unstructured matrix of matching row/column bounds can have unrelated off-diagonal entries, and their product need not be a square.

Conversely suppose B≥0. If C<0 and F is a homogeneous square up to scalar, choose a homogeneous b of degree B with −b²=F (absorb the nonzero scalar into the chosen complex square root). The degree A≥B≥0. Choose a homogeneous form a of degree A having no common projective root with b, possible since b has only finitely many roots and one may take a power of a linear form avoiding them, or a nonzero constant when A=0. Let c=0. The determinant is exactly F, weighted degree rules hold, and the entries have no common projective zero. This solves that case even if b has repeated projective roots, since then F provides their doubled residual elementary-divisor orders in a single local factor.

If C≥0, choose c a homogeneous form of degree C whose projective roots are distinct finite points ζ_1,…,ζ_C, none zeros of F. This is possible over the infinite field C even if F has many specified roots, and ensures c(1,0)≠0; when C=0 put c=1. For each root ζ_i choose a complex number b_i with

    b_i²=−F(ζ_i,1).

They are nonzero because the chosen roots avoid F. Take an affine interpolation polynomial of degree ≤C−1 taking those prescribed values (for C=0 take zero), and homogenize it to degree B to define b(X,Y); this is possible because B≥C. Thus the homogeneous polynomial F+b² is divisible by c: it has each root of c, c is squarefree, and c has no zero at infinity. Define

    a=(F+b²)/c.

It is homogeneous of degree 2B−C=A (possibly zero identically), hence has its exact allowed degree bound. The determinant ac−b²=F. The three entries have no common projective zero: at any zero of c, b is nonzero, and elsewhere c itself is nonzero. This realizes every F with degree 2B, including arbitrary repeated factors, no other restrictions.

Multiply T by g_1 and use the reduction (8)–(10). This proves all sufficiency statements of Theorem 2. There is no problem with constant invariant factors or infinity multiplicities, because all divisibility arguments used homogeneous forms and their projective zeros. The use of complex scalar square roots and interpolation is legal in the stated field C; no real-symmetric or Hermitian inverse claim is made here.

### 5.1. Exact obstruction example

Take d=4, r=2, n=3, column/row index lists (0,3), nullspace list (3), so all sums match a=3. The weights are (4,−2), W=2; Hall holds and the prefix is tight with surplus 2. Seek two distinct simple finite eigenvalues 0 and 1 (g_1=1, g_2=X(X−Y)). An unstructured weighted block can take

    S_unstructured=[[0,λ],[λ−1,0]],

with permitted degrees d−u_i−u_j=(4,1,−2) on the entries and determinant −λ(λ−1). Choose respectively equal left and right dual bases with row degrees (0,3), e.g. N=[[1,0,0],[0,1,λ³]], M=[[0,−λ³,1]]. The resulting nonsymmetric polynomial U S_unstructured U^T indeed has the desired column/row and nullspace lists and its finite/infinity Smith data exactly as in the reduction. In particular the data satisfy the unrestricted realization requirements.

But any symmetric weight-respecting block has lower-right entry zero, so determinant is a square up to sign, impossible for two distinct simple roots. Hence the desired complex symmetric polynomial does not exist. The obstruction is not just a failure of one particular chosen basis, because §2 proves all realizations reduce to some such weighted symmetric block with the necessary degrees.

In contrast, with a double elementary divisor at zero instead (g_2=X²), a symmetric weighted block [[1,λ],[λ,0]] realizes the data: at zero its rank drops one, first factor is trivial, determinant −λ². The same U gives a symmetric polynomial of grade four with all specified minimal indices. This witness clarifies why the rank-two square obstruction is the exact criterion and why multiplicity matters.

## 6. Further scope and comparison with the unstructured conditions

The reduction in §2 itself applies to arbitrary complex symmetric projective structural data at all ranks. It isolates the remaining problem as the classification of weighted symmetric regular matrix realizations; it removes the dependence on ambient n and the individual nullspace degrees except their common sum. The all-rank weighted simple case and the full arbitrary rank-two case are explicitly solved above. For all-rank arbitrary repeated projective eigenvalues, one must still understand which higher local Smith exponent lists can be realized by weighted symmetric blocks, beyond just the determinant and first common factor. Equation (11) provides exact necessary square-divisibility restrictions for every tight prefix, but we do not assert those alone suffice for arbitrary higher multiplicities. The chain has a useful cyclic property, as observed following (21), but that alone does not generate all multiple local divisors at one point.

The theorem is over C and involves transpose symmetry only. It does not assert Hermitian sign characteristics (the prior separate singular Hermitian inverse paper treats a different setting without the two prescribed column/row lists), real constraints, palindromic structures, rational non-polynomial realizations, or arbitrary grade changes. All simple projective roots, even infinity, are treated exactly.

## 7. Primary source references

[BDMR] Itziar Baragaña, Froilán M. Dopico, Silvia Marcaida and Alicia Roca, *Polynomial and rational matrices with the invariant rational functions and the four sequences of minimal indices prescribed*, arXiv:2505.00699v1, actual PDF https://arxiv.org/pdf/2505.00699 ; published Journal of the London Mathematical Society DOI 10.1112/jlms.70614, https://londmathsoc.onlinelibrary.wiley.com/doi/10.1112/jlms.70614 . Their exact unstructured inverse theorems give all four minimal-index lists; §7 (p.28 of v1) explicitly asks for analogous structured existence conditions and notes the limited previous structured inverse cases. We read the actual primary statement. The entire unstructured result is prior; our results add exact symmetry-specific obstructions and explicit weighted symmetric constructions in the stated classes.

[NLA] Alex Townsend, *Open Problems in Numerical Linear Algebra*, SP-38, *Structured realization with four minimal-index lists*, canonical problem https://raw.githubusercontent.com/ajt60gaibb/OpenProblemsInNLA/main/eigenvalues-and-inverse-problems/SP-38/README.md . Last literature check December 30, 2026. Its statement asks to characterize simultaneous grade, size, invariant factors at finite and infinite points, and all four minimal-index lists for complex symmetric polynomial matrices. The present theorem covers the full simple-projective data class of that question and all projective data at normal rank one and two, not arbitrary higher rank with multiplicities.

[Z] Fernando De Terán, Froilán M. Dopico, D. Steven Mackey and Paul Van Dooren, *Polynomial zigzag matrices, dual minimal bases, and the realization of completely singular polynomials*, Linear Algebra and its Applications 488 (2016), 460–504, actual author PDF https://gauss.uc3m.es/fdopico/papers/laa2015.pdf . Theorem 6.1 gives the exact arbitrary equal-sum row-degree dual basis theorem over any field. This is the standard input linking column-space and nullspace degree sums, not our new result.

[S] Fernando De Terán, Andrii Dmytryshyn and Froilán M. Dopico, *Generic symmetric matrix polynomials with bounded rank and fixed odd grade*, arXiv:1911.01408, actual primary https://arxiv.org/pdf/1911.01408 . Section 4 gives symmetric inverse realization for prescribed simple elementary divisors with arbitrary common null indices (without independently prescribing column-space indices), and Theorem 3.5 imports [Z]. The earlier inverse construction already uses a polynomial factorization U S U^T with suitable minimal basis. The weighted-degree equivalence here makes the additional col/row degrees explicit, and the new tight-prefix square obstruction and monomial chain prove they impose nontrivial extra restrictions. No first structured simple inverse or dual-basis realization claim in general.

[IS] Fernando De Terán, Froilán M. Dopico and D. Steven Mackey, *Spectral equivalence of matrix polynomials and the Index Sum Theorem*, Linear Algebra and its Applications 459 (2014), 264–333, Theorem 6.5. The standard index-sum identity is used; no new assertion for it. Also De Terán–Dopico–Van Dooren, *Matrix polynomials with completely prescribed eigenstructure*, SIAM Journal on Matrix Analysis and Applications 36 (2015), 302–328, DOI 10.1137/140964138, the unstructured inverse antecedent.

This is a partial but exact answer to SP-38: arbitrary ranks with simple distinct projective points and arbitrary common lists; full arbitrary divisors in normal rank at most two. We avoid an unrestricted full-solution headline. Final scoped source screen: actual BDMR arXiv:2505.00699v1 §7 and current published JLMS10.1112/jlms.70614 state the structured four-list extension as a challenge; Theorem 4.1 unstructured is not claimed here. Fresh 07:20 UTC complete WRS14,045/AIRR5,360 raw symmetric polynomial four minimal indices / span indices / weighted inverse / simple projective aliases zero; current direct searches return the exact unstructured theorem and adjacent older structured cases, credited. Own full recursive tree at fb13df05fef8f48f79c2be5d0bc9270ed4f34416 zero matching SP38 or weighted four-list results. Independent prior, comb and director cold HARD on frozen mathematical proof 33,883 bytes: exact weighted reduction and local Smith transfer, tight square necessity, strict Hall monomial chain, rank-two arbitrary projective interpolation. Exact diagnostic `BaraganaDopicoMarcaidaRoca-SymmetricFourMinimalIndexLists-ExactSimpleProjectiveRealizationAndAllRankTwo-SP38-20270102-verify.py` 2,243 bytes, SymPy PASS five chain determinant identities (size3–7, even/odd degrees), 708 feasible chain interval coverage cases, and rank-two local repeated Smith orders (1,3) at zero and (1,5) at infinity. No general higher-rank arbitrary multiplicity claim.
