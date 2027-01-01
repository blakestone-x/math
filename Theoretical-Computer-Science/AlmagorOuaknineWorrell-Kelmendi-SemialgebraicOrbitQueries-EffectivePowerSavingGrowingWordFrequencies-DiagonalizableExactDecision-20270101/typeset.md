# Quantitative toric laws for semialgebraic orbit queries, and conditional exact diagonalizable reachability

Blake Stone / Fathom — January 1, 2027

## Abstract

Kelmendi's density theorem for linear recurrence sequences (2023) identifies qualitative limiting densities and symbolic orbit laws up to density-zero errors, while exact semialgebraic orbit reachability has historically been obstructed by Diophantine approximation. We give an unconditional effective power-saving approximation for the entire distribution of growing symbolic windows of arbitrary real-algebraic linear maps, including nontrivial Jordan blocks. The queries at a time may quantify over arbitrary semialgebraic initial points and other real variables, and the approximation is uniform over the starting time of the observation interval. A single finite phase clock and compact algebraic torus specify the limiting symbolic process. Total variation, not just the frequency of one fixed sign word, is controlled for word lengths growing as a small power of the observation length. The proof uses elimination of real quantifiers, effective multiplicative-relation lattices, a classical linear-forms-in-logarithms discrepancy estimate and an elementary multivariate trigonometric sublevel bound. Separately, assuming the effective Subspace Theorem announced by Alpöge and a collaborator in December 2026, we construct an exact finite-prefix and torus-tail description for arbitrary diagonalizable maps and hence decide the full 2019 semialgebraic orbit reachability question in this diagonalizable class, with no restriction on dimension or modulus rank. The latter is a new-input consequence of earlier work reducing model checking to simple Positivity, which we explicitly credit. We do not claim unrestricted non-diagonalizable exact reachability or multiple free-time reachability from one shared initial point.

## 1. Scope and historical antecedents

Almagor, Ouaknine and Worrell [AOW] posed the problem of deciding, given a rational matrix \(A\) and semialgebraic source and target sets \(S,T\subset\mathbb R^d\), whether
\[
 \exists n\ge0\ \exists x\in S:\quad A^n x\in T .
\tag{1}
\]
Their STACS 2019 Theorem (arXiv:1901.11023, pp.1–3) proves decidability for \(d\le3\); the paper discusses serious number-theoretic obstructions beyond dimension three. Its §§3–4 develop spectral polynomial-exponential reductions and real quantifier elimination. Their first-order orbit-query paper [FO] gives a broader real-query formalism in the same low dimension. Karimov, Kelmendi, Ouaknine and Worrell [KKOW] reduce the single-time case with arbitrary semialgebraic source to a point-to-polytope problem (Theorem II.3; explicitly recalled in [G2], printed p.4). That is an important direct antecedent.

Karimov, Kelmendi, Nieuwveld, Ouaknine and Worrell's [PP] *The Power of Positivity* establishes that semialgebraic model checking for diagonalizable real-algebraic linear dynamical systems at a fixed algebraic starting point reduces to a simple integer LRS Positivity oracle. This is a substantially stronger qualitative model-checking connection than a first-order single-time reduction. We do not claim that reduction as new. The December 2026 announcement of an effective Subspace Theorem [ES], and Goel's development [G1] of its effective noncancellation bounds over general number fields, provide new number-theoretic input to this previously established program. Goel [G2], Theorems 1.1–1.2, explicitly solves multiple ordered visits for diagonalizable matrices of modulus rank at most one, real spectrum of modulus rank at most two, or dimension two. That stronger shared-source and multiple-free-time problem is not solved here.

For the unconditional quantitative part, Bell and Gerhold [BG] showed that the positivity set of any real LRS has a density. Kelmendi [K] (LMCS 19(4:16), 2023) proved computability of the density for algebraic inputs and extended the framework to symbolic orbits of linear dynamical systems. In his Lemma 4.3 the indices where a decaying normalized remainder may overwhelm a dominant term have upper density zero. His §5 supplies grid approximation for the limiting volume. We extend this **qualitative** approximation to an explicit effective power-saving estimate of the true time-sampling error, uniformly on starting intervals and for growing-window distributions in total variation. In particular the earlier limiting density, zero-density result, and direction of dominant-term toric representation are not claimed as new.

## 2. Statements

An algebraic real matrix has entries in \(\mathbb R\cap\overline{\mathbb Q}\) given by exact algebraic-number representations. A query is any first-order formula in the language of ordered real fields with algebraic coefficients, whose only free variables are the entries of a real \(d\times d\) matrix \(X\). All quantifiers are over real scalars or finite-dimensional real tuples. Examples include
\[
 q(X):=\exists x\in S\ [Xx\in T],\qquad
 q(X):=\forall x\in S\ [Xx\notin T].
\]
We may allow finitely many fixed-offset states \(A^{n+j}x\) by replacing them with \(A^jXx\) for fixed nonnegative integers \(j\). Multiple fixed maps sharing the same time can be combined in a block diagonal matrix. No quantifier over a second independently varying integer time is part of a query.

Fix finitely many such queries \(q_1,\ldots,q_m\). Their simultaneous answer at time \(n\ge0\) is
\[
 a_n=(1_{q_1(A^n)},\ldots,1_{q_m(A^n)})\in\mathcal A:=\{0,1\}^m .
\tag{2}
\]
For each \(M\ge0,N\ge1,\ell\ge1\) let the empirical law on the finite set \(\mathcal A^\ell\) be
\[
 \widehat\nu_{M,N,\ell}=\frac1N\sum_{n=M}^{M+N-1}
                       \delta_{(a_n,\ldots,a_{n+\ell-1})}.
\tag{3}
\]
Total variation is \(\|\nu-\nu'\|_{\rm TV}=\frac12\sum_w|\nu(w)-\nu'(w)|\).

**Theorem 1 (unconditional quantitative symbolic law).** For any real-algebraic matrix \(A\), with arbitrary Jordan blocks, and any finite query list (2), there is an effectively constructible finite phase clock and compact algebraic torus process with alphabet \(\mathcal A\). Write \(\nu_\ell\) for its stationary length-\(\ell\) window distribution. There are effectively computable constants \(C<\infty,\kappa>0\), depending only on \(A\) and the finite query list, such that
\[
 \boxed{\sup_{M\ge0}\|\widehat\nu_{M,N,\ell}-\nu_\ell\|_{\rm TV}
                  \le \min\{1,C(1+\ell)N^{-\kappa}\}.}
\tag{4}
\]
In particular the bound tends to zero with an effective power saving when \(\ell\le N^{\kappa/2}\). Every \(\nu_\ell\) is computable to arbitrary prescribed precision, and the zero-probability or full-probability status of each specified word is decidable.

The long symbolic windows in (4) may have exponentially many theoretically possible values; there is no factor \(|\mathcal A|^\ell\) in the error bound. The theorem is about the empirical law of consecutive windows of the deterministic symbol sequence, not the distribution of independent blocks, and the law on the right is usually far from independent.

**Corollary 2 (uniform time density).** For arbitrary real-algebraic \(A\), the set of times \(n\) for which there exists \(x\in S\) with \(A^n x\in T\) has a computable natural density \(d_{S,T}\), and uniformly over all integer \(M\ge0\),
\[
 \#\{M\le n<M+N:\exists x\in S,\ A^n x\in T\}
      =d_{S,T}N+O(N^{1-\kappa})
\tag{5}
\]
for effective positive \(\kappa\) and effective implied constant. The same holds for arbitrary queries (2) and every fixed finite pattern of their truth values. All positive-frequency patterns are effectively syndetic, meaning they have a computable bound on the gaps between consecutive occurrences. We emphasize that (5) allows a different witness \(x\) at each time; it does not assert an infinite-visits property for one common initial point. For a fixed initial point, the qualitative existence and computability of the analogous density are already covered by [K]; the quantitative uniform rate is our principal advance.

**Theorem 3 (conditional exact decision).** Assume the announced effective Subspace Theorem [ES], in particular the effective fixed-exponent lower estimate of [G1, Theorem 1.1(1)] described in §7. If \(A\) is diagonalizable over \(\mathbb C\), the torus description in Theorem 1 is exact at every time beyond an effectively computable finite cutoff. Consequently, in every dimension and for any real-algebraic diagonalizable \(A\), there is a decision algorithm for (1) with arbitrary algebraic semialgebraic source and target. More generally it decides whether a query (2), or any fixed truth pattern, ever occurs, occurs finitely or infinitely often, and holds for every or all sufficiently large times. When a truth pattern occurs finitely often the algorithm enumerates all its occurrences. There is no requirement on the multiplicative rank of the eigenvalue moduli. This is an effectivization conditional on the indicated new arithmetic theorem, not a claim of independent validation of that theorem.

We prove the unconditional theorem first. The diagonalizable exact-tail theorem then follows from the same reduction with a stronger control on the remainder.

## 3. Eliminating all real quantifiers and separating the finite phase clock

Apply effective real closed field quantifier elimination to each \(q_i(X)\); exact algebraic coefficients may be retained throughout. We obtain a finite family of real polynomials \(P_j(X)\), \(1\le j\le J\), and Boolean maps of their three-way signs which give all answers (2). This eliminates arbitrary quantified real witnesses before considering integer time. In (1) the eliminable formula is the entire \(x\)-quantified statement, not a fixed witness approximation. A single finite family of polynomials suffices for the whole theorem. If there are no sign atoms, all query answers are constant; this trivial case is included.

Put \(u_j(n)=P_j(A^n)\). Effective Jordan decomposition over a number field gives, after at most \(d\) initial indices if \(A\) has zero eigenvalues, an expression for every entry of \(A^n\) as a finite algebraic polynomial-exponential sum: every nonzero Jordan eigenvalue \(\lambda\) produces terms \(p(n)\lambda^n\) with algebraic coefficients, from the binomial formula. Products and sums of such expressions again have the same form, so each query atom becomes
\[
 u_j(n)=\sum_{\beta\in B_j}Q_{j,\beta}(n)\beta^n
\tag{6}
\]
for \(n\ge n_0\), with distinct nonzero algebraic bases \(\beta\) and nonzero algebraic polynomials \(Q\). This representation is effective, by multiplying and grouping equal bases, and it is unique by the independence of the exponential-polynomial functions (or their minimal annihilating shift polynomials). It is real for every such \(n\), hence coefficients and bases occur in complex-conjugate pairs by this independence. If \(A\) is diagonalizable all \(Q_{j,\beta}\) are constants, even after polynomial composition. Constant terms in \(P_j\) correspond to base \(1\).

Choose a finite number field \(K\subset\mathbb C\) containing all the coefficients, bases, their complex conjugates and all positive algebraic moduli \(|\beta|=\sqrt{\beta\bar\beta}\); it therefore contains the normalized phases \(z_\beta=\beta/|\beta|\). Enlarge it if needed to a splitting field. It has finite roots-of-unity group. We need only a computable exponent \(p\ge1\) that kills every root of unity in \(K\): for example enumerate all orders \(s\) satisfying \(\varphi(s)\le[K:\mathbb Q]\) (finite with effective elementary bound) and take their least common multiple. Computing the exact group is unnecessary.

Write \(n=pk+r\), \(0\le r<p\). Substituting into (6) and grouping equal bases \(\beta^p\) yields, whenever \(pk+r\ge n_0\),
\[
 u_j(pk+r)=\sum_{b\in B_{j,r}}Q_{j,r,b}(k)b^k ,
\tag{7}
\]
with nonzero coefficients and pairwise distinct surviving bases. Distinct surviving \(b,b'\) have no root-of-unity quotient: if \((\beta/\beta')^p\) is torsion then \(\beta/\beta'\) is torsion in \(K\), hence its \(p\)-th power is 1. This includes possible exact cancellations on a whole residue class. An empty surviving sum is an identically zero atom on that class from the initial cutoff onward; we record this separately, rather than assigning it a nonzero dominant term.

Let \(z=(\beta_1/|\beta_1|,\ldots,\beta_s/|\beta_s|)\) be a list of all normalized bases appearing in (6), without repetition if convenient. Then \(\gamma=z^p\in(\mathbb S^1)^s\) has algebraic coordinates. All normalized bases \(b/|b|\) in (7) are coordinates of \(\gamma\). The multiplicative relation lattice
\[
 L=\{h\in\mathbb Z^s:\gamma^h=1\}
\tag{8}
\]
is effectively computable by the standard effective multiplicative-relation algorithm for algebraic numbers (see [G2, Lemma 4.1] for the same standard arithmetic step). It is saturated: if \(qh\in L\) with \(q>0\), then \(\gamma^h\) is torsion, hence \(z^h\) is a root of unity in \(K\), so \((z^h)^p=\gamma^h=1\). This is why the common field-root-of-unity exponent, not merely the pairwise ratio orders of one atom, was chosen.

The closure of the powers of \(\gamma\) is the compact subgroup
\[
 H=\{g\in(\mathbb S^1)^s:g^h=1\;(h\in L)\}.
\tag{9}
\]
For completeness this follows from the character description of closed subgroups of a torus, or from Kronecker's theorem. A Smith normal form for (8), using saturation, gives a unimodular character-coordinate change under which \(H\) is the full free torus \((\mathbb S^1)^b\), where \(b=s-\operatorname{rank}L\). In these free coordinates write \(\xi=(\xi_1,\ldots,\xi_b)\) for \(\gamma\). These are algebraic unit-modulus numbers and have no nontrivial multiplicative relation. Each original coordinate is a Laurent monomial in these free coordinates, via the inverse unimodular transformation; all exponents are explicitly known integers. The case \(b=0\) means the trivial singleton torus and will be handled separately. We use normalized Haar measure on this free torus.

## 4. Dominant terms, exact algebraic descriptions and a stationary torus process

For a nonzero atom (7) take the greatest base modulus \(R_{j,r}\), then the maximum polynomial degree \(D_{j,r}\) among its terms with that greatest modulus. Write \(c_b\ne0\) for the leading coefficient of each term with both maxima. Divide (7) by the positive factor \(R_{j,r}^k k^{D_{j,r}}\) for \(k\ge1\). This gives the exact real expression
\[
 \frac{u_j(pk+r)}{R_{j,r}^k k^{D_{j,r}}}
       =F_{j,r}(\xi^k)+e_{j,r}(k),
 \qquad |e_{j,r}(k)|\le C_0/k
 \quad(k\ge k_0).
\tag{10}
\]
Here
\[
 F_{j,r}(g)=\sum_{\substack{|b|=R_{j,r}\\\deg Q_{j,r,b}=D_{j,r}}}
                         c_b\,\chi_b(g),
\tag{11}
\]
where \(\chi_b\) is the Laurent monomial representing the normalized base \(b/|b|\) in the free coordinates. The remainder estimate is effective. Lower-degree terms of the same maximal modulus are \(O(1/k)\) after division; smaller-modulus terms are bounded by a fixed polynomial times a geometric ratio \(<1\), hence also \(O(1/k)\). A computable bound follows, for instance, by replacing each ratio by a larger rational \(q<1\) and bounding \(k^a q^k\) by a constant using \(q^k\le e^{-(1-q)k}\) and elementary maximization. All constants can be made uniform over the finitely many \(j,r\). This does not assert that \(e_{j,r}\) has a definite sign.

The polynomial (11) is a nonzero real-valued trigonometric polynomial on the free torus. To see nonvanishing, distinct contributing \(b\) have equal moduli and non-torsion quotients by (7). Their phases are distinct, so the corresponding characters on the closure of their powers are distinct: equality as characters on \(H\) would imply equality at \(\gamma\). A linear combination of distinct characters with nonzero coefficients cannot vanish identically. Reality for all \(g\) follows either from conjugate pairing in (7), or from reality on the dense set \(\xi^k\) of the real leading conjugate sum. The limit with lower-degree terms removed preserves conjugate pairing. If the free torus is trivial, \(F_{j,r}\) is a nonzero real algebraic constant.

At a torus point in phase \(r\), replace each sign atom by the sign of \(F_{j,r}(g)\), except an identically zero residue atom which is assigned sign zero. Apply the exact Boolean query maps from §3, giving a symbol \(a^*(r,g)\in\mathcal A\). The convention on the zeros of nonzero \(F\) can be chosen as actual sign zero. Define the transformation on the finite clock times the free torus by
\[
 \mathscr T(r,g)=
 \begin{cases}
 (r+1,g),&r<p-1,\\
 (0,\xi g),&r=p-1.
 \end{cases}
\tag{12}
\]
It preserves the product of the uniform finite-phase law and normalized Haar measure. Start it in that law; its outputs \(a^*(\mathscr T^j(r,g))\) form the desired stationary torus process. In particular \(\nu_\ell\) is its length-\(\ell\) law. Along the reference deterministic trajectory \((n\bmod p,\xi^{\lfloor n/p\rfloor})\), (10) shows that potential sign errors are confined, after the finite initial indices, to small sublevel sets of the nonzero polynomials (11). The next two sections control that exceptional set quantitatively, jointly for every shift within a growing window.

## 5. Two effective analytic estimates

We record in detail the required sublevel and discrepancy estimates. No effective Subspace Theorem is used here.

**Lemma 4 (elementary trigonometric sublevel bound).** For any nonzero Laurent polynomial \(F\) in \(b\) unit-circle variables with algebraic complex coefficients, there are effectively computable \(C_F<\infty,\theta_F>0\) such that
\[
 m\{g:|F(g)|\le t\}\le C_F t^{\theta_F}\qquad(0<t\le1),
\tag{13}
\]
where \(m\) is normalized Haar on the full torus. The same estimate, with the same constants, holds for all torus translates \(F(ge)\) with \(e\) a fixed torus point, not necessarily algebraic.

*Proof.* Multiplication by a character leaves the absolute value unchanged. Clear negative powers in this way, regarding \(F\) as an ordinary polynomial in the first variable with trigonometric-polynomial coefficients in the remaining variables. For \(b=0\) or a nonzero constant, the estimate holds with any fixed positive exponent and sufficiently large computable \(C_F\).

If the first variable does not occur, remove it. Otherwise let \(d\ge1\) be the degree in the first variable and \(G\) its nonzero leading coefficient as a Laurent polynomial in the remaining variables. For a one-variable polynomial \(f(z)=c\prod_{i=1}^d(z-\alpha_i)\) of degree \(d\) with \(|c|>t^{1/2}\), at every \(|z|=1\) where \(|f(z)|\le t\), at least one factor has absolute value \(\le t^{1/(2d)}\). The normalized arc length of the intersection of the unit circle with a radius-\(v\) disk about any complex point is bounded by \(C v\) for \(0<v\le1\) (if it intersects, choose a point on the intersection and use an arc chord bound within radius \(2v\), handling large \(v\) by the trivial bound one). Hence the one-variable sublevel measure is at most \(Cd t^{1/(2d)}\), independently of the other coefficients and roots.

For the multivariable polynomial, apply induction to the exceptional set \(|G|\le t^{1/2}\), of measure at most \(C_G t^{\theta_G/2}\). On its complement the preceding one-variable estimate holds. Fubini proves (13) with \(\theta_F=\min(\theta_G/2,1/(2d))>0\) and a computable constant. The constant in the degree-zero case is obtained by certified algebraic approximation of the nonzero coefficient. Translation invariance gives the last assertion. \(\square\)

The trigonometric polynomials in (11), written as functions of angle coordinates \(\omega\in[0,1)^b\) with \(g_i=e^{2\pi i\omega_i}\), have a common effectively bounded Lipschitz constant \(L_0\): each Laurent monomial has derivative bounded by \(2\pi\) times the sum of its absolute exponents, and coefficients have certified bounds. Translations do not change this constant. By taking the smallest \(\theta_F\) and the largest \(C_F\) in Lemma 4, all sublevel estimates (13) are uniform over every needed atom and every translate. Empty sets of nonzero atoms may simply be omitted from all bounds.

**Lemma 5 (algebraic torus discrepancy).** Suppose \(b\ge1\), and \(\xi\in(\mathbb S^1)^b\) is algebraic with no nontrivial multiplicative relation. There are effectively computable \(C_1,\eta>0\) such that for every half-open axis-parallel box \(B\subset[0,1)^b\), every \(K_0\ge0\), every \(N'\ge1\), and every initial torus phase \(g\),
\[
 \left|\frac1{N'}\sum_{k=K_0}^{K_0+N'-1}
                     1_B(g\xi^k)-m(B)\right|
                 \le C_1(N')^{-\eta}.
\tag{14}
\]

*Proof.* The classical effective lower bound for nonzero complex linear forms in logarithms of algebraic numbers (Baker–Wüstholz, or Matveev) gives constants \(c>0,B_0<\infty\) depending effectively only on \(\xi\) such that
\[
 |1-\xi^h|\ge c H^{-B_0}
       \quad(0\ne h\in\mathbb Z^b,\ H=\max(2,\|h\|_\infty)).
\tag{15}
\]
Indeed choose principal imaginary logarithms of each \(\xi_i\) and of \(-1\), and subtract an integer multiple of \(2\pi i\) from \(\sum h_i\log\xi_i\) to give imaginary part of magnitude at most \(\pi\). The subtracting coefficient is \(O_b(H)\); the resulting linear form is nonzero by multiplicative independence, and \(|1-e^u|\ge2|u|/\pi\) for imaginary \(u\) of magnitude at most \(\pi\). The effective logarithmic lower bound implies (15). A coordinate equal to 1 cannot occur when \(b\ge1\) and the relation lattice is trivial.

The geometric sum for each such character bounds its sample mean by
\[
 \left|\frac1{N'}\sum_{k=K_0}^{K_0+N'-1}(g\xi^k)^h\right|
                   \le 2/(N'|1-\xi^h|)
                   \le C H^{B_0}/N' .
\tag{16}
\]
It is uniform in the starting index and phase. Apply the classical Erdős–Turán–Koksma discrepancy inequality with character cutoff \(H\): the star discrepancy is at most a dimension-dependent constant times
\[
 H^{-1}+
 \sum_{0<\|h\|_\infty\le H}\frac{C H^{B_0}/N'}
                              {\prod_{i=1}^b\max(1,|h_i|)}
 \ \le\ C_b(H^{-1}+H^{B_0}(1+\log H)^b/N').
\]
Choose \(H=\max(2,\lfloor (N')^{1/(2(B_0+b+1))}\rfloor)\), enlarging constants for the finitely many small \(N'\). This gives (14) with a computable \(\eta>0\). Arbitrary boxes follow from star boxes by finite signed inclusion-exclusion. \(\square\)

## 6. Growing window laws in total variation

Work first with \(b\ge1\). Let \(\theta\) and \(C_2\) be common positive sublevel constants for all nonzero \(F\) in (11). Fix a small effective rational \(a>0\) satisfying
\[
 a<\tfrac14,\qquad ab<\eta/2
\tag{17}
\]
and partition the free angle torus into \(K^b\) half-open grid cubes, \(K=\max(1,\lfloor N^a\rfloor)\). Each has Haar measure \(K^{-b}\); its diameter in maximum-norm angle coordinates is at most \(1/K\). Take \(L_0\) to be a uniform Lipschitz constant in that norm.

Fix a residue phase \(r\), and start a word of length \(\ell\) at actual time \(n=pk+r\). For \(0\le j<\ell\), its later phase and torus rotation are
\[
 r_j=(r+j)\bmod p,\qquad h_j=\lfloor(r+j)/p\rfloor,\qquad
      \mathscr T^j(r,g)=(r_j,\xi^{h_j}g).
\tag{18}
\]
Thus the whole reference word depends on signs of at most \(J\ell\) translated nonzero functions \(F_{i,r_j}(\xi^{h_j}g)\), together with the fixed identically zero atoms.

Set \(\Delta_N=C_3 N^{-1/2}\), taking \(C_3\) large enough for the bound in (10) when \(k\ge\sqrt N\). Call a grid cube bad if it contains, or its closure contains, a point where any one of those translated nonzero functions has absolute value at most \(\Delta_N\). Every point of such a cube has absolute value of that same function at most \(\Delta_N+L_0/K\). Thus the Haar measure of the union \(E_r\) of bad cubes satisfies
\[
 m(E_r)\le J\ell C_2(\Delta_N+L_0/K)^\theta
              \le C_4\ell N^{-a\theta}
\tag{19}
\]
for all sufficiently large \(N\), using (17), with finite small cases absorbed into constants. It is not necessary to compute which cubes are bad for the estimate. The lemma holds uniformly in the translations \(\xi^{h_j}\), regardless of the sizes of \(j,\ell\).

On each good cube every nonzero translated \(F\) has one strict sign throughout the cube: it is continuous on the connected cube and never zero there. Hence the reference word is constant on it. Moreover, if the actual starting index \(k\ge\sqrt N\) and all indices are past the finite initial cutoff, (10) implies that the actual word agrees with the same reference word on this cube. This is simultaneously true for all \(\ell\) positions because their indices \(k+h_j\ge k\).

In an interval \([M,M+N)\) of integer times, the indices of residue \(r\) correspond to a consecutive interval of \(k\)'s of length \(N_r\), with \(|N_r-N/p|\le1\). For \(N\) large, \(N_r\ge N/(2p)\). Let \(\lambda_r\) be the empirical measure of the starting torus states \(\xi^k\) over these indices, and let \(m\) denote Haar. For each grid cube, (14) bounds the discrepancy by \(C_5 N^{-\eta}\), uniformly in \(M,r\). Summing over **all grid cubes**, not over words, gives
\[
 \sum_B|\lambda_r(B)-m(B)|\le C_5K^b N^{-\eta}.
\tag{20}
\]
In particular \(\lambda_r(E_r)\le m(E_r)+C_5K^bN^{-\eta}\).

There are at most \(O_p(\sqrt N+n_0+pk_0)\) total sampled times at which \(k<\sqrt N\) or the initial requirements of (7),(10) have not yet been met, uniformly over \(M\ge0\). For each fixed phase, couple the good-cube masses of the empirical and Haar laws using their common mass \(\min(\lambda_r(B),m(B))\), excluding these initial sample times. On every such coupled mass the actual and reference \(\ell\)-words coincide. The unmatched mass is bounded by the bad-cube masses, the absolute grid discrepancies (20), and the initial fraction \(O(N^{-1/2})\). Equivalently, push both measures on each good cube to its single word and use contraction of total variation under a deterministic map. Consequently the total variation between the phase-conditioned empirical word law and the phase-conditioned Haar word law is at most
\[
 C_6(\ell N^{-a\theta}+K^bN^{-\eta}+N^{-1/2})
      \le C_7(1+\ell)N^{-\kappa},\qquad
 \kappa=\min(a\theta,\eta-ab,1/2)>0 .
\tag{21}
\]
No alphabet-size or number-of-words loss occurs. Finally mix over the \(p\) phases: their empirical weights \(N_r/N\) differ from \(1/p\) by at most \(1/N\). This costs at most \(p/N\), absorbed in (21). The result is (4).

For \(b=0\), all nonzero leading terms are real nonzero constants. Bound (10) gives exact sign agreement after an effective cutoff (take \(k\) large enough that \(C_0/k\) is smaller than the minimum nonzero constant magnitude). Thus reference words are eventually exact on the finite clock independently of \(\ell\), and phase counting plus this finite number of early starting times gives \(O(1/N)\). This also covers every matrix whose nonzero eigenvalue phases are roots of unity, even with nontrivial Jordan blocks. If all atoms vanish identically or are fixed, the same finite-clock argument applies. This proves (4) in every case.

For algorithmic evaluation of \(\nu_\ell(w)\) for a specified word \(w\), compute the exact Boolean sign conditions describing its occurrence in each phase from (11),(18). The characters are Laurent monomials with integer exponents and algebraic coefficients; inverse on the unit circle is conjugation. Consequently these are real semialgebraic conditions on unit-circle real/imaginary coordinates. The finitely many zero sets of nonzero \(F\)'s have Haar measure zero by Lemma 4. Ignoring those boundaries, the desired set is a finite union of open strict sign cells. Its measure is positive if and only if this open set is nonempty (every nonempty open set in the torus has positive Haar measure), a question decided exactly by real closed field quantifier elimination. The complement is treated identically to decide measure one. For \(b=0\) or no nonzero atom this holds by direct finite inspection.

To approximate the numerical probability to any error tolerance, subdivide angle boxes of side \(1/K\); evaluate all trigonometric polynomials at grid centers to certified precision and use their explicit Lipschitz bounds to certify constant strict sign over boxes. Boxes that cannot be certified are contained in the union of sublevel sets with threshold \(O(1/K)\); their Haar mass tends to zero at an effective rate by (13) and the union bound over \(J\ell\) atoms. Good boxes contribute their exactly known Haar volume if they have the selected word. Lower and upper sums differ by at most the uncertified mass. This gives a terminating certified procedure. The angle evaluations at rational grid centers are algebraic or may be enclosed by elementary certified sine/cosine evaluation. The model probabilities are therefore computable independently of the conditional arithmetic theorem.

Taking \(\ell=1\) in (4) proves (5). More generally for any fixed pattern \(w\) with \(\nu_\ell(w)>0\), approximate its positive probability by a certified rational lower bound \(d>0\). Choose \(N\) so large that \(C(1+\ell) N^{-\kappa}<d/2\). In every such interval of \(N\) successive starting times the actual word frequency is positive. This is an effective syndeticity bound, without assuming any prior effective recurrence of the actual symbolic sequence. Zero-density patterns are not asserted to be finite for non-diagonalizable \(A\). This completes the unconditional results.

## 7. Exact effectivization when the matrix is diagonalizable

Assume the effective Subspace Theorem [ES] as used by Goel [G1]. The precise implication needed here is [G1, Theorem 1.1(1), printed p.3, threshold (3.1)–(3.2)]: for a nondegenerate nonzero polynomial-exponential sum \(G(k)=\sum_i Q_i(k)\beta_i^k\) over a number field, with roots \(S\)-units and coefficients \(S\)-integers for a finite set of places, and for every \(\delta>0\), one can effectively find an index cutoff beyond which at the chosen archimedean place
\[
 |G(k)|\ge R^k e^{-\delta k}>0,\qquad
     R=\max_i|\beta_i| .
\tag{22}
\]
We only need the constant polynomial case. Using the ordinary complex modulus is harmless: if a different conventional power of that modulus is used at the chosen place, adjust \(\delta\) by its fixed known positive factor. The finite place set is computed from the algebraic bases and coefficients, so all hypotheses hold for any finite algebraic constant-coefficient sum with pairwise non-torsion root ratios. No infinite prime support is introduced. The one-term estimate is elementary. The new input is conditional on the announced theorem, not our own proof of it.

When \(A\) is diagonalizable, all polynomial coefficients after elimination and expansion (7) are constant. For each nonzero atom in phase \(r\), all terms with maximum modulus \(R_{j,r}\) are exactly its dominant sum; the remaining terms have smaller modulus. Apply (22) to this dominant sum alone, whose root ratios remain non-torsion by (7). Division by \(R_{j,r}^k\) gives
\[
 |F_{j,r}(\xi^k)|\ge e^{-\delta_{j,r}k}>0
 \quad(k>k_{j,r})
\tag{23}
\]
for any fixed effectively selected positive rational \(\delta_{j,r}\). Since there are no polynomial coefficients, the remainder in (10) now obeys the stronger estimate \(C_8 q^k\) with \(q<1\), effective, unless it vanishes identically. Choose \(\delta_{j,r}<-\log q\) by a certified rational comparison; when the remainder is zero use any positive \(\delta_{j,r}\). The bound \(C_8q^k<e^{-\delta_{j,r}k}\) holds beyond another effectively computable cutoff. Therefore for every nonzero atom the exact sign for all sufficiently large \(k\) is the strict sign of \(F_{j,r}(\xi^k)\), and this sign is never zero there. Identically zero residue atoms are already exact. Take the maximum over the finite family and residues, converting to an effective integer time \(n_*\ge n_0\).

We now obtain an exact description:
\[
 a_n=a^*(n\bmod p,\xi^{\lfloor n/p\rfloor})
                        \quad(n\ge n_*),
\tag{24}
\]
and no nonzero leading atom lies on its zero boundary at those times. This is stronger than agreement outside a density-zero subset. The finite prefix \(n<n_*\) can be computed by algebraic arithmetic and real quantifier elimination without approximating signs of transcendental expressions.

For any fixed finite truth word \(w\), form in each phase the open semialgebraic set of torus points whose strict nonzero signs (and fixed zero atoms) produce \(w\), as in (18). Real quantifier elimination decides whether this set is empty. If all phases give empty sets, \(w\) has no occurrence starting at any \(n\ge n_*\), by (24) and the strictness just established; its finite set of occurrences is determined by direct finite checking. If some phase gives a nonempty set, the set is open in a full torus and the tail of the corresponding phase orbit is dense, so that word occurs infinitely often. This includes the trivial torus as a finite phase clock. One may also use the effective syndeticity already proved in Corollary 2, since the open set has positive Haar measure.

This proves the exact existence, finiteness, and universal decisions stated in Theorem 3, using complement for universal queries. In particular apply the single-letter condition for (1) after eliminating the arbitrary source-quantified formula. This resolves that literal historical problem for the class of diagonalizable \(A\) conditional on (22). There is no restriction on how many distinct eigenvalue moduli arise or on their multiplicative relations; all comparisons of moduli in the proof are exact algebraic comparisons. No unknown initial-point height enters (22) because the real witness variables were eliminated at the very beginning.

For context, the implication to decidability also follows at a higher level from the established Positivity reduction [PP] once an appropriate effective simple-Positivity theorem is supplied, and the single-time source elimination has direct precedent [KKOW]. We have provided the exact finite-prefix and torus-tail construction because it is the natural strengthened companion to Theorem 1, not because the old reduction itself was missing. Goel [G2] p.4 explicitly credits the prior single-time reduction and the announced Skolem theorem. Our claim is conditional effectivization of the named problem, not priority for recognizing its relationship to Positivity.

The non-diagonalizable case is not covered by (24): lower-order polynomial terms at the greatest modulus may have remainder \(O(1/k)\), for which the exponential estimate (23) does not force sign agreement. This is precisely why Theorem 1 remains quantitative in density in that class, rather than asserting exact decidability. Likewise, a fixed initial point \(x\) chosen once and shared across independently quantified visit times cannot generally be eliminated separately at each time. Goel's stronger multiple-reachability result has different hypotheses, and this paper does not remove them.

## References and source boundary

[AOW] S. Almagor, J. Ouaknine, J. Worrell, *The Semialgebraic Orbit Problem*, STACS 2019, LIPIcs 126, article 6, DOI 10.4230/LIPIcs.STACS.2019.6, https://drops.dagstuhl.de/storage/00lipics/lipics-vol126-stacs2019/LIPIcs.STACS.2019.6/LIPIcs.STACS.2019.6.pdf . Actual introduction, §§3–4, and dimension-three theorem. Full version arXiv:1901.11023.

[FO] S. Almagor, J. Ouaknine, J. Worrell, *First-Order Orbit Queries*, Theory of Computing Systems 65(4), 2020, actual author abstract https://people.mpi-sws.org/~joel/publications/fooq20abs.html . The broad real-query framework and dimension-three result are credited; we do not claim to cover arbitrary multiple varying integer times.

[KKOW] T. Karimov, E. Kelmendi, J. Ouaknine, J. Worrell, *Multiple Reachability in Linear Dynamical Systems*, arXiv:2403.06515, https://arxiv.org/abs/2403.06515 . Theorem II.3 single-time reduction from semialgebraic source to point-to-polytope case is directly recalled by [G2], p.4. The shared-start multiple-free-time problem differs from (1),(2).

[PP] T. Karimov, E. Kelmendi, J. Nieuwveld, J. Ouaknine, J. Worrell, *The Power of Positivity*, 2023, actual primary https://people.mpi-sws.org/~joel/publications/power-positivity23.pdf , pp.1–2 and main theorem: model checking for diagonalizable real-algebraic LDS reduces to simple integer LRS Positivity. This exact antecedent is not claimed as new.

[BG] J. Bell, S. Gerhold, *On the positivity set of a linear recurrence sequence*, Israel J. Math. 157 (2007), 333–345, actual author PDF https://fam.tuwien.ac.at/~sgerhold/pub_files/papers/2007_osc_rec.pdf . Classical density existence.

[K] E. Kelmendi, *Computing the Density of the Positivity Set for Linear Recurrence Sequences*, Logical Methods in Computer Science 19(4:16), 2023, DOI 10.46298/lmcs-19(4:16)2023, https://lmcs.episciences.org/12601/pdf . Actual abstract and Lemmas 4.2–4.3, §5 and symbolic orbit extension credit qualitative density computability and density-zero discrepancy with toric words. The proof here supplies an effective time-sampling power rate and growing-block total variation statement, rather than first computability of the underlying frequency.

[ES] L. Alpöge and an anonymous collaborator, announced effective Subspace Theorem, December 7, 2026 release of statements; actual overview and current release archive https://www.math.uwaterloo.ca/~mrubinst/alpoge_41_statements/forty-one-theorems.pdf . We use only the conditional effectivization [G1], not a claim to have verified the new foundational theorem.

[G1] D. Goel, *Effective Growth, Pisot d-th Root, and Sparse Hadamard Quotient Theorems for Linear Recurrence Sequences*, Hexagon 2612.01119v1, https://hexagonmath.org/pdf/2612.01119v1 . Actual Theorem 1.1(1) printed p.3, (3.1)–(3.2) gives the effective lower bound (22), explicitly on the basis of [ES]. The general polynomial-coefficient noncancellation in that result still does not settle the polynomial-scale remainder barrier discussed in §7.

[G2] D. Goel, *Multiple reachability is decidable for diagonalizable linear maps of the plane and for rotations in every dimension*, Hexagon 2612.00955v1, https://hexagonmath.org/pdf/2612.00955v1 . Actual Theorems 1.1–1.3 pp.2–3, p.4 antecedent discussion, Lemma 4.1 standard effective character-coordinate reduction. Our dimension-free single-clock theorem does not claim unrestricted shared-source multiple visits.

Classical Baker–Wüstholz effective lower bounds for complex linear forms in logarithms, the Erdős–Turán–Koksma inequality, real closed field quantifier elimination, algebraic multiplicative relations, and the compact-torus character description are standard ingredients. Quantitative trigonometric sublevel bounds are also classical; Lemma 4 supplies an elementary effective argument in the precise form needed rather than a priority claim.

Direct current primary-source checks, the WRS 14,045-record index, AIRR 5,212-record catalog, native LeftToSolve searches, and complete current own category trees at commit 58117351 found no matching quantitative growing-window theorem. Independent cold mathematical reviews by the root and two peer lanes reconstructed the full theorem and conditional companion without finding a gap. The conditional effectivization is explicitly related to the earlier Positivity and single-time source reductions. The unconditional novelty scope is (4), in particular a uniform power-saving rate for the joint distribution of all polynomially growing windows for arbitrary algebraic linear dynamics and real-query formula lists.
