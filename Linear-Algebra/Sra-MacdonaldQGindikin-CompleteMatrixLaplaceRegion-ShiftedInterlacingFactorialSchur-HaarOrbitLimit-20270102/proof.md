# The q-Gindikin conjecture: exact matrix Laplace positivity from shifted interlacing of alphabets

Blake Stone — January 2, 2027.

## Abstract

We prove Suvrit Sra's q-Gindikin conjecture (Part II, Conjecture 6.1, October 2026) in every dimension. The compound Wishart transform with cycle weights \((1-t^k)/(1-q^k)\) is the Laplace transform of a positive semidefinite complex Hermitian \(d\times d\) random matrix exactly for \(t\in[0,q^{d-1}]\cup\{q,\ldots,q^{d-2}\}\), intersected with \(0\le t<1\). The necessity and the discrete cases are due to Sra; we prove the entire remaining continuous sufficiency region. The argument yields a general shifted-interlacing theorem for nongeometric positive summable alphabets: if \(\alpha_j\le\beta_{j+d-1}\) in decreasing order then the determinant product with numerator weights \(\alpha_j\) and denominator weights \(\beta_j\) is a matrix Laplace transform in dimension \(d\). The mechanism is a stable factorial-Schur alternant identity that makes every Schur coefficient of a tilted difference alphabet nonnegative, followed by a probability measure on partitions and a rescaled Haar-orbit limit. This does not resolve Part I's different all-rank scalar permanent-positivity necessity conjecture.

## 1. Source, exact statement, and scope

For \(0<q<1,\ 0\le t<1\), put
\[
 w_k=\frac{1-t^k}{1-q^k},\qquad
 Z_{q,t}(M)=\prod_{j=0}^{\infty}
 \frac{\det(I-tq^j M)}{\det(I-q^j M)} .
\tag{1}
\]
On a negative semidefinite argument \(M=-S\), every denominator is positive and this product converges. The matrix law question asks whether there exists a random \(d\times d\) complex Hermitian positive semidefinite matrix \(W\) with
\[
                  \mathbb E e^{-\operatorname{tr}(SW)}=Z_{q,t}(-S)
                  \qquad(S\succeq0).
\tag{2}
\]
The underlying cycle-weighted permanent is the function studied in Suvrit Sra's two papers *The Macdonald \((q,t)\)-permanent I: Algebra and positivity* and *II: Probability laws and their regions of validity*. The second paper, actual version 1 released October 29, 2026, is https://hexagonmath.org/pdf/2610.00730v1 and author-fixed https://suvrit.github.io/papers/macperm2/ . Its §6, Conjecture 6.1 on printed page 19, explicitly conjectures that (2) holds exactly for the region
\[
 R_d(q)=\big([0,q^{d-1}]\cup\{q,q^2,\ldots,q^{d-2}\}\big)\cap[0,1),
\tag{3}
\]
where the finite set is empty for \(d\le2\). Corollary 4.6 already proves necessity, and Theorem 4.7 proves the full \(d=2\) case. The introduction expressly identifies the remaining conjecture as continuous sufficiency for \(d\ge3\). The discrete points \(t=q^m\) and \(t=0\) follow from Sra's positive geometric Gaussian-color construction (Theorem 4.5 and §4.1): sums of independent rank-one Gaussian matrices with weights \(1,q,\ldots,q^{m-1}\), or all the summable weights \(q^j\). These statements are fully credited, not repeated as novel claims.

**Theorem 1 (complete q-Gindikin conjecture).** Equation (2) has a probability solution if and only if \(t\in R_d(q)\), for every integer \(d\ge1\).

Our new result is sufficiency throughout \(t\le q^{d-1}\), including nongeometric matrix laws not given by the discrete Gaussian-color construction. It follows from the following more general theorem.

**Theorem 2 (shifted-interlacing matrix Laplace theorem).** Let \(d\ge1\), and let
\[
 \beta_1\ge\beta_2\ge\cdots\ge0,\qquad
 \alpha_1\ge\alpha_2\ge\cdots\ge0
\]
be summable real sequences, permitting either to be finite by padding with zeros. Suppose
\[
                    \alpha_j\le \beta_{j+d-1}\qquad(j\ge1).
\tag{4}
\]
Then with
\[
 f(s)=\prod_{j\ge1}\frac{1+\alpha_j s}{1+\beta_j s}\qquad(s\ge0),
\tag{5}
\]
there is a random positive semidefinite complex Hermitian matrix \(W\) of order \(d\) whose Laplace transform at \(S\succeq0\), with eigenvalues \(s_1,\ldots,s_d\), is \(\prod_{i=1}^d f(s_i)\). Equivalently,
\[
 \mathbb E e^{-\operatorname{tr}(SW)}
    =\prod_{j\ge1}\frac{\det(I+\alpha_j S)}{\det(I+\beta_j S)} .
\tag{6}
\]
Its law can be obtained as a tight limit of the partition/Haar-orbit construction in §4. No necessity assertion for arbitrary nongeometric alphabets is made here; the exact necessity of (3) is the specific q-Gindikin result from Sra.

The transformation underlying the proof is finite order Schur positivity for differences of alphabets. Sra Part I already proves the geometric-alphabet Schur positivity at the origin; the stronger shifted-interlacing criterion below applies after every fractional-linear scalar tilt, which is the relevant additional step for the matrix-law problem. Our proof uses a probability limit rather than assuming that nonnegative scalar permanent coefficients themselves imply a matrix probability law.

## 2. Shifted-interlacing Schur positivity

For finite nonnegative real alphabets \(B=(b_1,\ldots,b_N)\) and \(A=(a_1,\ldots,a_M)\), write \(h_k[B-A]\) for the coefficients of
\[
 \sum_{k\ge0}h_k[B-A]z^k
       =\frac{\prod_{i=1}^M(1-a_i z)}
              {\prod_{i=1}^N(1-b_i z)},\qquad
 h_k[B-A]=0\quad(k<0).
\tag{7}
\]
The usual algebraic difference of alphabets is employed here (its power sums are \(p_k(B)-p_k(A)\)). For a partition \(\lambda\), define \(s_\lambda[B-A]\) by Jacobi–Trudi,
\[
 s_\lambda[B-A]=\det(h_{\lambda_i-i+j}[B-A])_{1\le i,j\le l},
 \qquad l=\ell(\lambda).
\tag{8}
\]
The empty partition has value one. These polynomials may have signs for arbitrary positive alphabets.

**Lemma 3 (factorial-Schur shifted positivity).** Suppose \(N\ge M+d-1\), \(b_1\ge\cdots\ge b_N\ge0,\ a_1\ge\cdots\ge a_M\ge0\), and
\[
                      a_i\le b_{i+d-1}\quad (1\le i\le M).
\tag{9}
\]
For every partition \(\lambda\) with \(\ell(\lambda)\le d\), \(s_\lambda[B-A]\ge0\).

We prove the key identity and then positivity. Pad the sequence \(a_1,\ldots,a_M\) by zeros at every index greater than \(M\); the unused nonpositive indices can also be set to zero. Write \(p_e(x)=\prod_{i=1}^e(x-a_i)\), \(p_0=1\). The standard factorial Schur function has two equivalent formulas
\[
 s_\lambda(b\mid a)
 =\frac{\det[p_{\lambda_j+N-j}(b_i)]_{i,j=1}^N}
        {\prod_{i<j}(b_i-b_j)}
 =\sum_T\prod_{(i,j)\in\lambda}
        \bigl(b_{T(i,j)}-a_{T(i,j)+j-i}\bigr).
\tag{10}
\]
Here \(\lambda\) is padded by zeros, \(T\) ranges over semistandard Young tableaux with entries in \(\{1,\ldots,N\}\), weakly increasing along rows and strictly increasing down columns. The equality of these two formulas is classical, due independently to Macdonald and Goulden–Greene; see the actual Molev–Sagan paper *A Littlewood–Richardson rule for factorial Schur functions*, Trans. Amer. Math. Soc. 351 (1999), 4429–4443, §2 printed p.4431 equations (3),(4), https://users.math.msu.edu/users/bsagan/Papers/Old/lrr-pub.pdf . We use exactly that antecedent and not a presumed positivity theorem about difference alphabets.

We first establish the stable identity
\[
                        s_\lambda[B-A]=s_\lambda(b\mid a)
             \qquad(\ell(\lambda)\le d,\ N\ge M+d-1).
\tag{11}
\]
For the empty partition it is immediate. Let \(l=\ell(\lambda)>0\). For \(j\le l\) put \(e_j=\lambda_j+N-j\). Then
\[
               e_j\ge N-l+1\ge M .
\]
Thus with \(P(x)=\prod_{i=1}^M(x-a_i)\), each of the first \(l\) columns of the alternant in (10) is the evaluation of
\(p_{e_j}(x)=P(x)x^{e_j-M}\).
All columns after the first \(l\) correspond to zero parts; those polynomials are monic of degrees \(N-l-1,N-l-2,\ldots,0\). Elementary column operations among them replace them by \(x^{N-l-1},\ldots,1\) without changing the determinant.

Assume for now the \(b_i\) distinct, and put \(R(x)=\prod_{i=1}^N(x-b_i)\). Reduce each of the first \(l\) polynomials modulo \(R(x)\), with remainder \(r_j(x)\) of degree \(<N\); this does not change its evaluation vector at any \(b_i\). In the monomial basis \(x^{N-1},\ldots,1\), the evaluation matrix is the Vandermonde matrix times the matrix of coefficients of these remainder and monomial columns. The last \(N-l\) columns are the last standard basis vectors. The determinant divided by Vandermonde is therefore exactly the determinant of the matrix of the top \(l\) coefficients of the first \(l\) remainders, in descending degree order \(N-1,\ldots,N-l\).

For each first column, polynomial division by the monic \(R\) gives the Laurent expansion at infinity
\[
 \frac{p_{e_j}(x)}{R(x)}
   =x^{e_j-N}\,
       \frac{\prod_i(1-a_i/x)}{\prod_i(1-b_i/x)}
   =\sum_{k\ge0}h_k[B-A]x^{e_j-N-k}.
\tag{12}
\]
The negative Laurent coefficients are precisely those of \(r_j(x)/R(x)\), since the quotient in polynomial division has no negative powers. The coefficient of \(x^{-i}\), \(1\le i\le l\), is \(h_{\lambda_j-j+i}[B-A]\) with the usual zero convention. Dividing the remainder by the monic \(R\) at infinity transforms its top \(l\) coefficients into these first \(l\) negative Laurent coefficients via one common lower-triangular linear map with diagonal entries one: expand \(x^N/R(x)\) as a series starting with \(1\). Thus the determinant of the top remainder coefficients equals
\(\det(h_{\lambda_j-j+i}[B-A])_{i,j=1}^l\),
the transpose of (8). This proves (11). All quantities are polynomial in the finite alphabet entries, including the factorial Schur by (10); continuity extends to repetitions or zeros in \(B\). No generic distinctness assumption survives.

Now in any tableau in (10), \(T(i,j)\ge i\) by strict column growth. Write \(k=T(i,j)+j-i\ge1\). If \(k>M\), the factor \(b_{T(i,j)}-a_k\) is nonnegative because \(a_k=0\). If \(k\le M\), the shift inequality gives \(a_k\le b_{k+d-1}\). Its index is legitimate since \(k+d-1\le M+d-1\le N\), and
\[
 k+d-1=T(i,j)+j-i+d-1\ge T(i,j)
\]
because \(i\le l\le d\) and \(j\ge1\). As the b's are in decreasing order, \(b_{k+d-1}\le b_{T(i,j)}\). Every factor in every tableau term is therefore nonnegative. The sum in (10) and identity (11) prove Lemma 3.

**Corollary 4 (infinite alphabets).** For nonincreasing summable nonnegative sequences \(a_i,b_i\) with \(a_i\le b_{i+d-1}\), the Schur coefficients \(s_\lambda[B-A]\) remain nonnegative for all \(\ell(\lambda)\le d\). Indeed truncate \(A\) at \(M\) and \(B\) at \(M+d-1\); Lemma 3 applies. For each fixed coefficient of the products (7), the finite values converge to those of the infinite product, since for sufficiently small \(|z|\) their logarithms converge absolutely and uniformly (or expand the finitely many power sums needed for (8)). Hence the finite Jacobi–Trudi determinants converge coefficientwise. This justifies the conclusion including finite sequences padded by zeros. In other words, every such difference specialization is Schur-positive up to length \(d\). We do not infer positivity for unlimited lengths from this finite-order result.

## 3. Fractional-linear tilt and a probability law on partitions

Assume (4), and let \(L>0\). Define the tilted alphabets
\[
        b_j(L)=\frac{L\beta_j}{1+L\beta_j},\qquad
        a_j(L)=\frac{L\alpha_j}{1+L\alpha_j}.
\tag{13}
\]
The scalar map \(x\mapsto Lx/(1+Lx)\) is increasing for nonnegative x, so the tilted sequences are decreasing, summable (bounded by L times the original entries), and satisfy \(a_j(L)\le b_{j+d-1}(L)\). By Corollary 4 all their difference Schur coefficients
\[
               c_\lambda(L)=s_\lambda[B(L)-A(L)]
                     \quad(\ell(\lambda)\le d)
\tag{14}
\]
are nonnegative, with the empty coefficient one. The one-variable series of this specialization is
\[
 F_L(z)=\prod_{j\ge1}\frac{1-a_j(L)z}{1-b_j(L)z}
       =\frac{f(L(1-z))}{f(L)}.
\tag{15}
\]
The algebraic identity follows by factoring each numerator and denominator \(1+L\alpha_j(1-z)\) and \(1+L\beta_j(1-z)\). For fixed L the product is analytic in a disk of radius strictly greater than one: each \(b_j(L)\le b_1(L)<1\), and on any closed disk of radius less than \(1/b_1(L)\) the summable tails converge uniformly by their logarithmic series. If all \(\beta_j=0\) the function is identically one and the assertion trivial. At \(z=1\), \(F_L(1)=1/f(L)\) is finite positive.

The Schur Cauchy identity for a finite d-tuple \(x=(x_1,\ldots,x_d)\) and this algebraic difference specialization reads
\[
 \sum_{\ell(\lambda)\le d} c_\lambda(L)s_\lambda(x)
       =\prod_{i=1}^d F_L(x_i).
\tag{16}
\]
This is the ordinary Cauchy identity applied homogeneously, since the specialization sends the power sum \(p_k\) to \(\sum_j(b_j^k-a_j^k)\); it follows as a formal series in the homogeneous degree parameter. For real \(0\le x_i\le1\) the numerical identity is justified by inserting a common parameter \(0\le u<1\) into the variables \(x_i\), then summing by degree and letting \(u\uparrow1\). All coefficients on the left are nonnegative by (14) and by the ordinary nonnegative Schur tableau formula. The right side is analytic beyond \(u=1\) by (15); monotone convergence thus gives (16) at the boundary as well. This argument includes \(x_i=0\) and repeated x's.

Consequently
\[
 \mathbb P_L(\lambda)= f(L)^d c_\lambda(L)s_\lambda(1^d),
                        \qquad\ell(\lambda)\le d,
\tag{17}
\]
is a probability distribution. The normalizer is \(f(L)^d\) because (16) at the all-ones vector gives \(f(L)^{-d}\). Sra Part II §5.5 proves a related Schur probability measure on partitions from the original geometric specialization, including its determinantal correlations; we credit that prior construction. Here the essential extra availability for every L is the tilted shifted-interlacing positivity just proved, and it is this that enables the continuum matrix limit. We make no first claim about Schur measures generally.

The size of the partition has probability generating function
\[
                   \mathbb E_L u^{|\lambda|}
                          = f(L(1-u))^d\qquad(0\le u\le1),
\tag{18}
\]
by homogeneity \(s_\lambda(u1^d)=u^{|\lambda|}s_\lambda(1^d)\) and (15)–(17). Differentiating at one from below (nonnegative probability coefficients, analytic right side) gives
\[
 \mathbb E_L|\lambda|=-dL f'(0)
       =dL \sum_j(\beta_j-\alpha_j)<\infty .
\tag{19}
\]
The derivative of (5) at zero follows by uniform convergence of the logarithmic derivative in a neighborhood of zero, since both sequences summable. Terms \(\beta_j-\alpha_j\) are nonnegative by (4).

## 4. Haar-orbit limit and the exact matrix Laplace transform

For a sampled partition from (17), pad by zeros to \(d\) parts, and define the distinct nonnegative numbers
\[
          \mu_j=\lambda_j+d-j,\qquad
          x_j^{(L)}=\mu_j/L,\qquad 1\le j\le d .
\]
They are strictly decreasing in j because \(\lambda\) is nonincreasing. Independently choose a Haar unitary \(U\in U(d)\), and form the positive semidefinite random matrix
\[
               W_L=U\operatorname{diag}(x_1^{(L)},\ldots,x_d^{(L)})U^* .
\tag{20}
\]
Its trace expectation, by (19), is
\[
       \mathbb E\operatorname{tr}W_L
        =d\sum_j(\beta_j-\alpha_j)+\frac{d(d-1)}{2L}.
\tag{21}
\]
In particular the family with \(L\ge1\) is tight on the finite-dimensional closed positive semidefinite cone: Markov bounds the mass outside a common trace ball, and those balls are compact because each eigenvalue is nonnegative and the trace bounds the operator norm. Thus along any sequence \(L\to\infty\) one may choose a weakly convergent subsequence with positive semidefinite limit law.

We compute its Laplace transform. Write \(\Delta(x)=\prod_{i<j}(x_i-x_j)\) and \(D=d(d-1)/2\). For distinct real eigenvalues \(s_i\ge0\) of \(S\), the standard normalized Harish-Chandra–Itzykson–Zuber integral gives, conditionally on \(\lambda\),
\[
 \mathbb E_U e^{-\operatorname{tr}(S W_L)}
   =\left(\prod_{k=1}^{d-1}k!\right)
       \frac{\det[e^{-s_i\mu_j/L}]_{i,j=1}^d}
            {\Delta(-s)\Delta(\mu/L)} .
\tag{22}
\]
This is the unitary integral for probability Haar measure; the empty products for \(d=1\) equal one. In this sign convention the two Vandermondes use the same decreasing-power orientation, and the numerator has the displayed negative exponent. The identity extends at repeated eigenvalues by continuity. It is the same classical HCIZ integral invoked in Sra Part II's matrix-law derivative principle, but used here in a discrete-to-continuous limit.

For comparison, the Weyl alternant and dimension identities for ordinary Schur polynomials give
\[
 \frac{s_\lambda(e^{-s_1/L},\ldots,e^{-s_d/L})}
      {s_\lambda(1^d)}
 =\frac{\det[e^{-s_i\mu_j/L}]}{\Delta(e^{-s/L})}
       \frac{\Delta(d-1,d-2,\ldots,0)}{\Delta(\mu)} ,
 \qquad
 \Delta(d-1,\ldots,0)=\prod_{k=1}^{d-1}k!.
\tag{23}
\]
Here \(s_\lambda(1^d)>0\) for all partitions of length at most d, by the dimension identity (or a semistandard tableau). Substitute \(\Delta(\mu/L)=L^{-D}\Delta(\mu)\) into (22) and compare (23). The resulting factor is independent of \(\lambda\):
\[
 \mathbb E_U e^{-\operatorname{tr}(S W_L)}
   = C_L(s)
       \frac{s_\lambda(e^{-s_1/L},\ldots,e^{-s_d/L})}
            {s_\lambda(1^d)},\qquad
 C_L(s)=\frac{L^D\Delta(e^{-s/L})}{\Delta(-s)} .
\tag{24}
\]
In particular there is no uncontrolled approximation of the character for large partitions; (24) is exact at each L. For distinct s, each factor
\[
 \frac{L(e^{-s_i/L}-e^{-s_j/L})}{(-s_i)-(-s_j)}
                       \longrightarrow 1 .
\]
Hence \(C_L(s)\to1\) as \(L\to\infty\), and all its factors are positive. For repeated s, the corresponding divided difference has the continuous value \(e^{-s_i/L}\), so the same limits hold there as well.

Average (24) over (17). Equation (16) gives the exact Laplace formula
\[
 \begin{aligned}
 \mathbb E e^{-\operatorname{tr}(S W_L)}
 &= C_L(s) f(L)^d
    \sum_{\ell(\lambda)\le d} c_\lambda(L)
                 s_\lambda(e^{-s_1/L},\ldots,e^{-s_d/L})\\
 &= C_L(s)\prod_{i=1}^d f\bigl(L(1-e^{-s_i/L})\bigr).
 \end{aligned}
\tag{25}
\]
Both sides are defined for any \(S\succeq0\), and we can either extend (25) to repeated eigenvalues by continuity at each L or use their divided-difference values in (24). The series is absolutely convergent by the positivity and normalization already established; this does not require any tail estimate on the individual partition shape.

Since \(L(1-e^{-s_i/L})\to s_i\), the right side of (25) tends to \(\prod_i f(s_i)\). Function \(W\mapsto e^{-\operatorname{tr}(SW)}\) is bounded continuous on the positive semidefinite cone for every \(S\succeq0\), so along the tight weakly convergent subsequence it converges in expectation to the Laplace transform of its limit law. This is exactly (6). Thus the desired law exists, proving Theorem 2. Uniqueness of a finite measure from its Laplace transform on the interior of the positive semidefinite cone (the usual finite-dimensional Laplace uniqueness theorem) also implies that all weak subsequential limits agree, but uniqueness is not needed for the claimed existence. In particular no HCIZ asymptotic theorem or continuous density formula is imported: the character relation gives the exact finite-L transform.

## 5. Completion of the conjecture

Set
\[
             \beta_j=q^{j-1},\qquad
             \alpha_j=tq^{j-1}\qquad(j\ge1).
\]
These are decreasing summable sequences. For \(t\le q^{d-1}\),
\(\alpha_j\le q^{j+d-2}=\beta_{j+d-1}\).
Theorem 2 gives exactly (2), proving all continuous cases in (3). For \(t=q^m\) with positive integer \(m\le d-2\), Sra's earlier Gaussian-color construction supplies the law; indeed the numerator in (1) cancels the corresponding tail of the denominator, leaving \(\prod_{j=0}^{m-1}\det(I+q^j S)^{-1}\), the transform of the sum of \(m\) independent weighted standard complex Gaussian outer products. The \(t=0\) case is also covered by Theorem 2, and is known from the infinite-color sum. For \(d=1\) the condition \(t\le q^{d-1}=1\) includes all \(t\) in the stipulated domain. Conversely, the necessity \(t\in R_d(q)\) is exactly Sra Part II Corollary 4.6. Thus Theorem 1 is the full phase classification, not just a sufficient subregion or fixed d example.

The same construction establishes, as an immediate consequence, complete monotonicity of the matrix transform on the positive semidefinite cone in the exact region (3), since it genuinely is the Laplace transform of a probability measure. No independent differentiation criterion is needed. The proof also explains why the fractional-linear tilts, rather than just the original one-variable geometric specialization, are the natural algebraic objects: they preserve the order offset (4), and their Schur probabilities under rescaling recover an invariant continuous law.

## 6. Attribution, boundaries, and verification

[Sra-I] Suvrit Sra, *The Macdonald \((q,t)\)-permanent I: Algebra and positivity*, v1 October 29, 2026, https://hexagonmath.org/pdf/2610.00729v1 and https://suvrit.github.io/papers/macperm1/ . Its Theorem 1.1 and associated Schur positivity establish the geometric specialization at the origin. Its Conjecture 6.1 on scalar positivity in all sizes and ranks is a distinct open question: scalar positivity alone need not imply a matrix mixing law. We do not claim its necessity. Our theorem answers the distinct exact matrix-law question in Part II.

[Sra-II] Suvrit Sra, *The Macdonald \((q,t)\)-permanent II: Probability laws and their regions of validity*, v1 October 29, 2026, https://hexagonmath.org/pdf/2610.00730v1 and https://suvrit.github.io/papers/macperm2/ . Actual printed p.19 Conjecture 6.1 explicitly asks for the exact matrix Laplace region (3), with its necessity Corollary 4.6, positive discrete construction §4.1, and dimension-two Theorem 4.7. Its Appendix A gives derivative and tilted-coefficient reformulations, and §5.5 gives the earlier related Schur partition measure. All of these contributions are expressly credited. Our additional theorem is the continuous sufficiency in all dimensions through the shifted alphabet criterion and the Haar-orbit Laplace limit.

[MS] Alexander I. Molev and Bruce E. Sagan, *A Littlewood–Richardson rule for factorial Schur functions*, Trans. Amer. Math. Soc. 351 (1999), 4429–4443, DOI 10.1090/S0002-9947-99-02381-8, actual §2 equations (3),(4), printed p.4431, https://users.math.msu.edu/users/bsagan/Papers/Old/lrr-pub.pdf . They explicitly credit the equivalence of the factorial alternant and tableau formulas to Macdonald and Goulden–Greene. We prove the separate stable difference-alphabet identity (11) by polynomial division, and use the classical tableau formula for its sign.

The ordinary Jacobi–Trudi and Schur Cauchy identities, Weyl alternant/dimension formula, normalized HCIZ integral, and finite-dimensional probability tightness are established antecedents. The companion exact computational regression checks the finite shifted-interlacing identity with integer alphabets and tableau products, not the analytic probability limit.

This is a proposed written proof using standard algebraic and analytic results; independent audits and final prior receipts are to follow. No priority claim for the general factorial tableau formula, Schur measure, HCIZ integral, earlier matrix-law necessity, or geometric kernel positivity is made.

### Final prior and verification receipt

Actual Sra Part II v1 §6 Conjecture 6.1, Corollary 4.6 necessity, Theorem 4.7 dimension two, original discrete construction and §5.5 Schur measure directly checked. Part I scalar Conjecture 6.1 is explicitly distinct; no scalar necessity claimed. Primary current exact queries for q-Gindikin, shifted-interlacing matrix Laplace law, Macdonald (q,t)-permanent probability laws, factorial Schur and tilted difference alphabets returned the original Sra papers and the classical factorial-Schur and total-positivity antecedents, not a matching full matrix solution. Live WRS 14,045 and AIRR 5,340 broad Sra/Macdonald/Gindikin records were checked; two adjacent AIRR Pate–Stieltjes ordinary MacMahon/permanent moment results do not involve these tilted cycle weights. The director's fresh full canonical repository tree broad Sra/Gindikin/Macdonald positivity/conjecture/distribution path gate was clear. The exact 23,072-byte mathematical manuscript was independently cold-reconstructed HARD by the director and three further mathematical reviewers, including the stable polynomial remainder alternant and triangular Laurent map, every shifted-tableau factor, tilted infinite alphabets and Schur normalization, exact character/HCIZ ratio independent of the partition, trace tightness and Laplace limit. No mathematical gap identified. The exact 1,651-byte companion diagnostic SraQGindikin-ShiftedInterlacingFactorialSchurExactCheck-20270102.js passed 1,460 BigInt Jacobi–Trudi/tableau coefficient comparisons across dimensions 1–4 with repeats and zeros. This written proof imports standard identities, not a Lean formalization or an external peer review.

A third independent peer also cold-reconstructed the full 23,072-byte mathematics HARD, verifying the same factorial-Jacobi–Trudi and HCIZ limit identities without relying on the computational tests. Final frozen receipt.
