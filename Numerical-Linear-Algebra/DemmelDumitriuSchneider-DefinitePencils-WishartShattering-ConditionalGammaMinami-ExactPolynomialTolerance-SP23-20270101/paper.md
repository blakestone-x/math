# Wishart perturbations shatter definite generalized eigenvalue problems: a conditional Gamma spectral-averaging method

Blake Stone — January 1, 2027

## Abstract

Demmel, Dumitriu and Schneider asked whether the symmetric pseudospectral shattering theorem for randomly perturbed definite Hermitian pencils extends to positive-definite Wishart perturbations in the quadrant where the Crawford number cannot decrease. We prove this with independent normalized square complex Wishart perturbations, uniformly for all deterministic definite Hermitian input pencils of bounded norm. The perturbation scale need not be smaller than the initial Crawford number. Our proof uses a conditional spectral averaging observation: in an arbitrary fixed translated Wishart matrix, after conditioning on the other Gaussian rows and the row's cross inner products, a diagonal coordinate is a fixed shift plus an independent Gamma variable of bounded density. The same assertion holds for every principal minor. Rank-one spectral averaging and minor interlacing therefore give Wegner and Minami bounds even though the Wishart entries are dependent. Rotating the pencil to a positive definite coefficient yields a polynomial generalized eigenvalue gap; rotating back and controlling the smallest singular value of the original second coefficient gives disjoint pseudospectral components and an independent shifted shattering grid at polynomial tolerance. In fact the disjoint component guarantee holds for arbitrary complex coefficient perturbations, not only symmetric ones. A mixed square-root/linear spectral averaging estimate handles real square Wishart perturbations too, despite their singular conditional density; this gives another polynomial tolerance in the real case. The existing Gaussian and independent diagonal shattering theorems are credited; the conditional-Gamma extension is our contribution.

## 1. Problem, definitions and statements

For Hermitian \(n\times n\) matrices \(A,B\), write
\[
 \gamma=\gamma(A,B)=\min_{\|x\|_2=1}|x^*(A+iB)x|.
\]
The pencil is *definite* if \(\gamma>0\). Assume \(\|A\|_2,\|B\|_2\le1\), and that the point of the numerical range of \(A+iB\) nearest zero lies in the closed first quadrant. This is the precise condition in Demmel–Dumitriu–Schneider [1, §3.3], under which positive perturbations to both Hermitian coefficients preserve the Crawford margin.

Let \(G_1,G_2\) be independent \(n\times n\) matrices with independent standard circular complex Gaussian entries (\(\mathbb E|G_{ij}|^2=1\)). Set
\[
 W_j=\frac1n G_jG_j^*,\qquad
 \widetilde A=A+\delta W_1,\qquad \widetilde B=B+\delta W_2,
 \qquad 0<\delta<1.
 \tag{1}
\]
These are exactly the square normalized complex Wishart perturbations allowed in the canonical NLA problem SP-23 [2]. We will work with the full, unstructured coefficient-pair pseudospectrum
\[
 \Lambda_{\epsilon}(\widetilde A,\widetilde B)=
 \bigcup_{\max(\|E\|_2,\|F\|_2)\le\epsilon}
           \sigma(\widetilde A+E,\widetilde B+F),
 \tag{2}
\]
where \(E,F\) may be arbitrary complex matrices, with the maximum norm convention of [1, Eq. (1.3)]. The symmetric version \(\Lambda_\epsilon^{\mathrm{sym}}\) in [1] restricts \(E,F\) to Hermitian matrices and uses the root-sum-square perturbation budget \(\|E\|_2^2+\|F\|_2^2\le \epsilon^2\), a subclass of (2). Here generalized eigenvalues are the roots of the determinant of the first coefficient minus \(z\) times the second; the estimates below make the second coefficient and all sufficiently small perturbations to it invertible, so there are exactly \(n\) finite eigenvalues counting algebraic multiplicity, no eigenvalue at infinity. We also consider the projective, or chordal, distance
\[
       \chi(z,w)=\frac{|z-w|}
                        {\sqrt{1+|z|^2}\sqrt{1+|w|^2}}
\]
for two real finite generalized eigenvalues.

**Theorem 1 (Wishart shattering and disjoint components).** There are absolute positive constants \(c,C,c'\) such that for \(n\ge2\) and any \((A,B)\) satisfying the above hypotheses, with probability at least \(1-C/n-Ce^{-c'n}\) over (1), the following hold simultaneously:

1. \(\gamma(\widetilde A,\widetilde B)\ge\gamma\); \(\|\widetilde A\|_2,\|\widetilde B\|_2\le C\); and \(\sigma_{\min}(\widetilde B)\ge c\delta/n^3\).
2. The pencil has real simple finite generalized eigenvalues \(\lambda_1,\ldots,\lambda_n\), with minimum chordal gap at least \(c\delta^2\gamma^3/n^5\). Consequently the minimum ordinary gap is at least the same amount.
3. At
\[
                        \epsilon=c\,\frac{\delta^4\gamma^4}{n^{11}},
 \tag{3}
\]
the full complex pair pseudospectrum (2) has \(n\) pairwise disjoint connected components, each contained in a disk around one distinct original eigenvalue, of radius less than one quarter the minimum spectral gap. The symmetric pseudospectrum likewise has exactly \(n\) components, now on the real axis, each containing its own eigenvalue. The same assertions hold for every smaller positive tolerance.

**Theorem 2 (independent shattering grid).** Under the same input hypotheses, one can take a grid of real points with fixed spacing
\[
                            h_g=c\,\frac{\delta^2\gamma^3}{n^5}
\]
and an independent uniformly random translation over one grid spacing. Truncate it outside a deterministic interval \([-C n^3/\delta,C n^3/\delta]\) while retaining the two surrounding grid endpoints. At
\[
                      \epsilon_g=c\,\frac{\delta^4\gamma^4}{n^{13}},
 \tag{4}
\]
with probability at least \(1-C/n-Ce^{-c'n}\) over both perturbations and the grid, each eigenvalue lies in a unique grid interval with at most one eigenvalue per interval, and no grid point meets \(\Lambda_{\epsilon_g}^{\mathrm{sym}}(\widetilde A,\widetilde B)\). In particular the symmetric pseudospectrum is shattered with respect to the grid in the sense required for divide-and-conquer in [1]. The constants in (3)–(4) may be chosen universally small.

The proof actually allows an arbitrary fixed failure parameter \(\eta\in(0,1)\), replacing the first probability bound by \(1-2\eta-Ce^{-c'n}\), the minimum singular lower bound by \(c\eta\delta/n^2\), the chordal gap by \(c\eta\delta^2\gamma^3/n^4\), and (3) by \(c\eta^3\delta^4\gamma^4/n^8\). The displayed theorem is the case \(\eta=1/n\), and the separate grid imposes one additional \(n^{-2}\) tolerance loss for failure probability \(O(1/n)\). No claim of optimal exponents is made.

Demmel–Dumitriu–Schneider [1, Theorems 3.8–3.9] already prove polynomial shattering for GUE and bounded-density independent diagonal perturbations, with their stated restrictions on scale, and explicitly leave Wishart shattering open in §3.3. Their observation that first-quadrant definiteness is preserved under Wishart perturbations is explicitly prior. Our contribution is a conditional-Gamma averaging mechanism that overcomes the correlated entries, plus its eigenvalue separation consequences. We do not analyze a new full numerical algorithm or claim a new arithmetic complexity for the source algorithm.

## 2. Conditional Gamma diagonal densities

We first establish spectral counting bounds for any translated (possibly scaled by a negative scalar) Wishart matrix, including every principal minor. This proposition gives the exact dependence needed for the pencil.

Let \(m\le p\) be positive integers, \(L>0\) a normalization constant, and \(G\) an \(m\times p\) standard circular complex Gaussian matrix. Put
\[
                  W=GG^*/L,\qquad H=H_0+\tau W ,
                  \quad \tau\in\mathbb R\setminus\{0\},
 \tag{5}
\]
where \(H_0\) is a deterministic Hermitian \(m\times m\) matrix, or is independent of \(G\) and then conditioned upon. The case used later is \(p=L=n\), with \(m=n,n-1\) and their principal minors; it is helpful to keep the rectangular dimensions in the argument.

Fix a row \(i\) and condition first on all the other Gaussian rows \(g_j\), \(j\ne i\), and then on all cross inner products \(\langle g_i,g_j\rangle\) with those rows. With probability one, the other \(m-1\) rows are linearly independent (their joint density is absolutely continuous, and the rank-deficient polynomial minors define a null set). They span a complex subspace \(S\) of dimension \(m-1\) in \(\mathbb C^p\). The cross inner products determine the orthogonal projection of \(g_i\) onto \(S\) uniquely: the Gram matrix of the other rows is invertible. Conditional on the other rows, circular Gaussian unitary invariance yields independent standard complex Gaussian coordinates in \(S\) and \(S^\perp\). Thus after specifying the cross inner products, the remaining projection onto \(S^\perp\) is still an independent standard complex Gaussian in dimension \(p-m+1\).

It follows that \(W_{ii}\) is, conditional on these data, a deterministic shift plus a Gamma variable with shape \(k=p-m+1\) and scale \(1/L\), since the squared modulus of one standard complex Gaussian has the rate-one exponential law. The other matrix entries are already fixed by the data. The Gamma variable has density bounded by \(L\): its rate-one shape-one density is bounded by one, and its shape-\(k\) density is the \(k\)-fold convolution of this density, so the \(L^\infty\) norm cannot increase under convolution with a probability density, then scaling gives the bound. Consequently \(H_{ii}\), conditional on these data, has a density on the real line with essential supremum at most
\[
                             \rho_*=\frac{L}{|\tau|}.                \tag{6}
\]
This statement handles either sign of \(\tau\). We do not assert that two diagonal coordinates are conditionally independent. The key point is that for spectral averaging in a single coordinate all other matrix entries are fixed, and every principal minor is itself a translated scaled \(m'\times p\) Wishart with the same \(L,\tau\), \(m'\le m\). In the square case the last residual dimension can be one, whose complex squared-modulus law still has a bounded density. Real square Wishart requires the separate mixed-exponent argument in §7.

### 2.1. Rank-one spectral averaging

For completeness, let \(K(t)=K_0+t ee^*\), \(K_0\) Hermitian, \(e\) a unit vector, \(I\) a bounded interval of the real line, and \(P_I\) the spectral projection. We use the exact inequality
\[
              \int_{\mathbb R}\langle e,P_I(K(t))e\rangle\,dt
                                     \le |I|.
 \tag{7}
\]
Indeed for \(z=x+i\upsilon\), \(\upsilon>0\), the scalar resolvent for \(K(t)-zI\) has the Schur complement form
\[
                    \langle e,(K(t)-zI)^{-1}e\rangle
                              =(t-b(z))^{-1},\qquad
                        \operatorname{Im}b(z)>0 .
\]
In a basis with \(e\) first, the imaginary part of \(b\) is \(\operatorname{Im}z\) plus the nonnegative imaginary part of the complementary Hermitian resolvent quadratic form. Hence the imaginary part of \((t-b(z))^{-1}\) is positive and integrates in \(t\) to \(\pi\). Integrate also over \(x\) in an interval slightly larger than \(I\), apply Tonelli, and take \(\upsilon\downarrow0\) using the scalar spectral representation and Fatou. The result bounds the integral in (7) by the length of the enlarged interval. Let the enlargement shrink to \(I\), including endpoints if desired. This proves (7) without simplicity or regularity of the eigenvalues of \(K_0\).

Applying (7) with the conditional density bound (6), and then removing conditioning, gives for each standard coordinate \(i\)
\[
            \mathbb E\langle e_i,P_I(H)e_i\rangle
                                  \le \rho_* |I|.                   \tag{8}
\]
More precisely the same inequality holds conditionally on the other Gaussian rows and cross inner products fixed above; this will let us multiply by a quantity depending on the principal minor \(H^{(i)}\).

### 2.2. Wegner and Minami bounds without independent entries

Let \(N_I(H)=\operatorname{Tr}P_I(H)\) be the number of eigenvalues in \(I\), counted with multiplicity. Summing (8) gives the translated Wishart Wegner bound
\[
                             \mathbb E N_I(H)\le m\rho_* |I|.        \tag{9}
\]
For the second-moment improvement, Cauchy interlacing for deletion of the \(i\)-th row and column gives
\[
                       N_I(H)-1\le N_I(H^{(i)}).
\]
For example between any two successive eigenvalues in \(I\) there is a principal-minor eigenvalue in the same interval. This also holds with multiplicities and closed endpoints. Since \(\sum_i\langle e_i,P_I(H)e_i\rangle=N_I(H)\), multiplying this inequality by each nonnegative diagonal spectral projection entry and summing gives the deterministic estimate
\[
         N_I(H)(N_I(H)-1)\le
            \sum_{i=1}^m
              \langle e_i,P_I(H)e_i\rangle\,
                               N_I(H^{(i)}).                        \tag{10}
\]
The minor depends only on the other Gaussian rows and \(H_0\); it is fixed under the conditioning in (8). Conditional averaging gives at most \(\rho_*|I|\mathbb E N_I(H^{(i)})\) for the expectation of its summand. This minor is translated scaled Wishart with \(m-1\) rows and \(p\) columns, so (9) gives the further bound \((m-1)\rho_*^2|I|^2\). Summing proves the Wishart Minami estimate
\[
 \boxed{\quad
       \mathbb E[N_I(H)(N_I(H)-1)]
                       \le m(m-1)\rho_*^2 |I|^2,
       \qquad
       \Pr\{N_I(H)\ge2\}\le\frac{m(m-1)}{2}\rho_*^2 |I|^2.
       \quad}                                                       \tag{11}
\]
No independence of the Wishart diagonal entries has been invoked. The ability to reapply spectral averaging to a principal minor is exactly what is needed here. These are analogues of the standard Wegner and Minami estimates used for independent diagonal disorder and of the GUE counting estimates in [1, §3.1]; the dependent Wishart conditional density is the new ingredient.

With \(p=L=n\), \(m\le n\), (9) gives a bound \(n^2|I|/|\tau|\), and (11) gives \(n^4|I|^2/(2|\tau|^2)\) for the probability of two eigenvalues. The estimates are completely uniform over the translation \(H_0\), so they may be applied after conditioning on an independent random matrix in the translation.

## 3. Deterministic definiteness and a finite-radius positive pencil

The numerical range of \(A+iB\) is a compact convex subset of \(\mathbb C\) (Toeplitz–Hausdorff). Let its nearest point to zero be \(\gamma(a+i b)\), with \(a,b\ge0,\ a^2+b^2=1\) by hypothesis. The nearest-point supporting-line property of a convex set gives
\[
     \operatorname{Re}\big((a-ib) x^*(A+iB)x\big)\ge\gamma
                       \quad\text{for every unit }x,
\]
because the scalar product of each point minus the nearest point against the nearest point is nonnegative. Therefore \(aA+bB\succeq\gamma I\). Define
\[
                  C_0=a\widetilde A+b\widetilde B,\qquad
                  D_0=-b\widetilde A+a\widetilde B.                  \tag{12}
\]
Since the Wishart matrices are positive semidefinite and \(a,b\ge0\), we have the **deterministic** inequality
\[
                         C_0\succeq\gamma I                         \tag{13}
\]
and hence \(\gamma(\widetilde A,\widetilde B)\ge\gamma\). No smallness relationship between \(\delta\) and \(\gamma\) is required. This is the Crawford monotonicity highlighted in the source.

There is an absolute \(M\ge2\) such that, with probability at least \(1-Ce^{-c'n}\),
\[
          \|\widetilde A\|_2,\ \|\widetilde B\|_2,\
          \|C_0\|_2,\ \|D_0\|_2\le M .
 \tag{14}
\]
For a short proof of the needed Gaussian norm bound, take a \(1/4\)-net of the complex unit sphere, considered as a real sphere of dimension \(2n\), of cardinality at most \(9^{2n}\) by volume packing. For each fixed unit vector \(x\), \(\|G_j x\|_2^2\) is Gamma with shape \(n\) and rate one. Exponential Markov at exponent \(1/2\) gives
\(\Pr(\|G_j x\|_2>4\sqrt n)\le2^n e^{-8n}\).
The union bound over the net tends to zero exponentially, and \(\|G_j\|_2\le(1-1/4)^{-1}\max_{\mathrm{net}}\|G_jx\|_2\) gives \(\|W_j\|_2\le32\) on this event. Taking \(M\) larger than \(2(1+32)\) then proves (14). All constants are absolute; \(\gamma\le\sqrt2\) follows from the input norms.

By (13), \(C_0^{-1/2}D_0 C_0^{-1/2}\) is Hermitian, and its eigenvalues \(t_1,\ldots,t_n\) are precisely the real (finite) generalized eigenvalues of \((D_0,C_0)\). On the norm event (14) they satisfy
\[
                           |t_j|\le R:=M/\gamma .                  \tag{15}
\]
The real parameter \(t\) is a convenient positive-denominator coordinate on the projective generalized spectrum. It avoids any possible large absolute eigenvalues of the original pencil until the last step.

## 4. Uniform spectral separation

Fix a real number \(y\). The Hermitian matrix
\[
             D_0-yC_0=(-b-ya)\widetilde A+(a-yb)\widetilde B
\]
is a translated linear combination of the two independent Wisharts with coefficients \(\tau_1=\delta(-b-ya)\), \(\tau_2=\delta(a-yb)\). Since
\[
                         \tau_1^2+\tau_2^2=\delta^2(1+y^2),
\]
at least one of these two coefficients has absolute value at least \(\delta/\sqrt2\). Condition on the other Wishart and apply the bounds of §2 to the selected scaled Wishart. Uniformly in the real \(y\), for any interval \(I\),
\[
               \Pr\{N_I(D_0-yC_0)\ge2\}
                                  \le C n^4|I|^2/\delta^2 .         \tag{16}
\]
The constants do not depend on the deterministic shift or on \(y\), and we have not conditioned on the full norm event or on an event involving the selected Wishart; this avoids any change in the diagonal-density estimate.

Diagonalize \(C_0^{-1/2}D_0C_0^{-1/2}=U\operatorname{diag}(t_j)U^*\) with \(U\) unitary. Then
\[
                      D_0-y C_0
                       = C_0^{1/2}U\operatorname{diag}(t_j-y)
                                           U^* C_0^{1/2}.           \tag{17}
\]
If two \(t_j\)'s lie in \([y-\ell,y+\ell]\), the second-smallest singular value of \(\operatorname{diag}(t_j-y)\) is \(\le\ell\). Singular-value inequalities for multiplication give the second-smallest singular value of (17) at most \(\|C_0\|_2\ell\). One can also see it via the min–max singular-value characterization on the preimage of the two-dimensional eigenspace. On (14) this is at most \(M\ell\). Because (17) is Hermitian, it then has at least two eigenvalues in \([-M\ell,M\ell]\).

For \(0<h<1\), take a deterministic real grid of spacing \(h\) covering \([-R,R]\) plus adjacent endpoints. If any pair of \(t_j\)'s has gap at most \(h\) and (14) holds, then some grid point \(y\) has both within distance at most \(2h\): choose a nearest grid point to one of them. The number of grid points is at most \(C/(\gamma h)\) since \(R=M/\gamma\). Applying (16) with \(I=[-2Mh,2Mh]\) and a union bound gives
\[
 \Pr\{\text{event (14) and minimum }t\text{-gap}\le h\}
                  \le C\frac{n^4 h}{\gamma\delta^2}.                 \tag{18}
\]
This bound is an **unconditional probability of the intersection event**; in particular no conditional independence on the norm event is needed.

Choose
\[
                           h=c\eta\,\frac{\gamma\delta^2}{n^4},
                           \qquad 0<\eta<1,
\]
with \(c\) sufficiently small. The right side of (18) is then at most \(\eta\). Next, apply the Wegner estimate (9) directly to \(\widetilde B=B+\delta W_2\), interval \([-b_*,b_*]\). Since it is Hermitian, its smallest singular value is its minimum absolute eigenvalue. Consequently
\[
   \Pr\{\sigma_{\min}(\widetilde B)\le b_*\}
           \le 2n^2 b_*/\delta,\qquad
                     b_*=c\eta\,\delta/n^2                         \tag{19}
\]
has probability at most \(\eta\) for suitably small \(c\). Combining (14),(18),(19) gives a good event of probability at least \(1-2\eta-Ce^{-c'n}\), on which the \(t_j\)'s are distinct, have separation \(h\), and the second original coefficient is invertible with the indicated bound.

On this event invert (12) using the orthogonal coefficient rotation. Equations (17) at zero and (12) give
\[
 \begin{split}
 \widetilde A &= C_0^{1/2}U\operatorname{diag}(a-bt_j)U^*C_0^{1/2},\\
 \widetilde B &= C_0^{1/2}U\operatorname{diag}(b+at_j)U^*C_0^{1/2}.
 \end{split}                                                       \tag{20}
\]
Every denominator \(b+at_j\) is nonzero by (19). The original generalized eigenvalues are thus real and simple, and are exactly
\[
                          \lambda_j=\frac{a-bt_j}{b+at_j}.          \tag{21}
\]
The map is injective as a real projective transformation. Orthogonality of the two-by-two rotation implies the exact chordal identity
\[
          \chi(\lambda_i,\lambda_j)=
              \frac{|t_i-t_j|}{\sqrt{1+t_i^2}\sqrt{1+t_j^2}} .
 \tag{22}
\]
Indeed the two-component vectors \((a-bt_j,b+at_j)\) are the image of \((1,t_j)\) under an orthogonal real matrix, so their lengths and the absolute determinant of every pair are preserved. Normalizing by their second coordinate gives (22). By (15),(18),
\[
                 \chi(\lambda_i,\lambda_j)
                      \ge \frac{h}{1+R^2}
                      \ge c_1\eta\frac{\gamma^3\delta^2}{n^4},
                    \quad i\ne j.                                 \tag{23}
\]
The last inequality uses \(R=M/\gamma\), \(\gamma\le\sqrt2\), and absolute \(M\). Ordinary gaps are at least chordal gaps. Put \(g=c_1\eta\gamma^3\delta^2/n^4\) for this deterministic lower bound. This proves the spectral claims, with explicit polynomial scales even for an indefinite original \(B\).

## 5. Full complex and symmetric pseudospectral shattering

We work on the good event of §4. Let \(z\) be any generalized eigenvalue of \((\widetilde A+E,\widetilde B+F)\) with \(\max(\|E\|_2,\|F\|_2)\le\epsilon\). Assume \(\epsilon\le b_*/2\). Then \(\widetilde B+F\) is still invertible by singular-value perturbation, regardless of whether \(E,F\) are Hermitian, and
\[
             |z|\le\frac{\|\widetilde A\|_2+\epsilon}{b_*-\epsilon}
                          \le \frac{C}{b_*}.                        \tag{24}
\]
The eigenvalue equation for a normalized eigenvector yields
\[
             \sigma_{\min}(\widetilde A-z\widetilde B)
                                 \le\|E-zF\|_2
                                 \le\epsilon(1+|z|).               \tag{25}
\]
On the other hand the congruence (20) and (13) give
\[
 \begin{split}
 \sigma_{\min}(\widetilde A-z\widetilde B)
 &\ge \gamma\min_j|(a-bt_j)-z(b+at_j)|\\
 &\ge \gamma\min_j|b+at_j|\,
                         \operatorname{dist}(z,\{\lambda_j\}).
 \end{split}                                                       \tag{26}
\]
For the remaining diagonal factors, (20) applied to \(\widetilde B^{-1}\) gives
\[
          \|\widetilde B^{-1}\|_2
                    \ge \|C_0\|_2^{-1}\max_j |b+at_j|^{-1}.
\]
Equivalently
\[
                            \min_j|b+at_j|
                           \ge b_* / \|C_0\|_2
                           \ge b_* /M .                            \tag{27}
\]
Combining (24)–(27) shows the full complex pseudospectrum (2) is contained in the union of closed disks centered at the \(\lambda_j\) of common radius
\[
                          r_\epsilon=\frac{C\epsilon}{\gamma b_*^2}.
 \tag{28}
\]
This is a direct simultaneous-congruence bound. It does not assume a priori that arbitrary complex perturbations have real eigenvalues.

Choose
\[
                          \epsilon=c_2\eta^3
                                 \frac{\gamma^4\delta^4}{n^8}
 \tag{29}
\]
sufficiently small; using \(g=c_1\eta\gamma^3\delta^2/n^4\) and \(b_*=c\eta\delta/n^2\), (28) gives \(r_\epsilon<g/4\). We also have \(\epsilon<b_*/2\), since \(n\ge2,\ \eta,\delta<1,\ \gamma\le\sqrt2\), by reducing the universal constant. Thus the disks containing the pseudospectrum are disjoint and each contains its corresponding eigenvalue.

We justify that the pseudospectrum has exactly one component in each disk, not just that the disks are disjoint. Fix any admissible pair \(E,F\) and consider the path \((\widetilde A+sE,\widetilde B+sF)\), \(0\le s\le1\). It always has invertible second coefficient, and every eigenvalue remains in the union of the same disjoint disks by (24)–(28). The characteristic polynomial of the ordinary matrix \((\widetilde B+sF)^{-1}(\widetilde A+sE)\) has coefficients continuous in \(s\); the number of roots (counted with multiplicity) in slightly enlarged, still disjoint circles centered at the \(\lambda_j\) is locally constant because no root meets those circles. This is the continuity of polynomial roots or the argument principle. At \(s=0\) there is exactly one root in each, so throughout the path every disk contains exactly one root. Its unique root is continuous in \(s\). It follows that every point of the pseudospectrum in a given disk is connected within the pseudospectrum by this path to its center. Since the disks are mutually separated, each disk's intersection is exactly one connected component.

For the symmetric pseudospectrum, take \(E,F\) Hermitian with the stated root-sum-square budget. Along the same path the rotated coefficient \(C_0+s(aE+bF)\) is positive definite, since \(\|aE+bF\|_2\le(\|E\|_2^2+\|F\|_2^2)^{1/2}\le\epsilon<\gamma\). Its companion coefficient is Hermitian; the perturbed pencil therefore still has real projective generalized eigenvalues, and they are finite by the original second-coefficient bound. The same continuous-path argument works using the symmetric perturbation class. Hence \(\Lambda_\epsilon^{\mathrm{sym}}\) also has exactly \(n\) components, confined now to real intervals centered at the original eigenvalues and of half-length \(r_\epsilon<g/4\). All conclusions apply at every smaller tolerance.

Taking \(\eta=1/n\) in (23),(29) yields exactly the powers in Theorem 1, proving the asserted component shattering even for the larger perturbation class.

## 6. An independent real shattering grid

For the divide-and-conquer preprocessing in [1], we further supply a grid independent of the random pencil. Take \(\eta=1/n\) as above and fix a spacing \(h_g=g/2\), where \(g=c_1\gamma^3\delta^2/n^5\) is the deterministic spectral gap lower bound. Let the infinite grid be \(V+h_g\mathbb Z\), with \(V\) uniform in \([0,h_g)\) and independent of the input noises. On the good event, no grid interval of length \(h_g\) contains two original eigenvalues. The deterministic eigenvalue magnitude bound \(|\lambda_j|\le C n^3/\delta\) follows from (19) and \(\|\widetilde A\|_2\le M\), so a finite grid retaining both surrounding endpoints is obtained by the stated truncation, enlarged by an absolute constant if needed.

For any fixed eigenvalue, the probability (over \(V\)) of being within distance \(r\le h_g/2\) of some point of the infinite shifted grid is at most \(2r/h_g\). This is just uniform distribution of its distance modulo the spacing. Thus for the \(n\) eigenvalues, conditional on the realized good pencil, the probability that any is within \(r=h_g/(8n^2)\) of the grid is at most \(1/(4n)\). Reduce the tolerance (3) by an additional universal constant times \(n^{-2}\). With (28) this yields \(r_{\epsilon_g}<r\) and exactly (4). On the simultaneous good events, no grid point meets the symmetric pseudospectrum, and every eigenvalue belongs to an interval containing no other one. The intervals of radius \(r_{\epsilon_g}\) are entirely inside those grid cells. This proves Theorem 2. The same grid also keeps its real points outside the full complex pseudospectrum because it is confined to the same disjoint disks.

In particular the requirement in [1, §3.3] of polynomial-tolerance shattering that preserves the positive Crawford margin is now met for square normalized complex Wishart perturbations at all \(0<\delta<1\) in the stated quadrant. We do not claim an optimal tolerance exponent, the same tolerance powers for real square Wishart, or an extension to arbitrary nonnormal pencils without a definite coefficient direction.

## 7. Real square Wishart perturbations: the singular conditional density still suffices

The complex proof above answers exactly SP-23, whose canonical formulation permits square complex Gaussian matrices. There is a useful further result for real square Wisharts, where the conditional density of a diagonal entry is singular at its lower endpoint. The preceding averaging argument can still be made to work by keeping its square-root small-interval estimate and using the better density of each principal minor. This proves shattering for real perturbations of real symmetric or even arbitrary Hermitian definite input pencils.

**Theorem 3 (real square extension).** In (1), instead let \(G_1,G_2\) be independent real \(n\times n\) matrices with independent standard real normal entries. Keep the same Hermitian input, norm, first-quadrant and scale hypotheses. There are absolute constants such that for every \(\eta\in(0,1)\), with probability at least \(1-2\eta-Ce^{-c'n}\),
\[
 \begin{gathered}
 \gamma(\widetilde A,\widetilde B)\ge\gamma,\qquad
 \|\widetilde A\|_2,\|\widetilde B\|_2\le C,\qquad
 \sigma_{\min}(\widetilde B)\ge c\eta^2\delta/n^3,\\
 \min_{i\ne j}\chi(\lambda_i,\lambda_j)
                         \ge c\eta^2\gamma^4\delta^3/n^7 .
 \end{gathered}                                                       \tag{30}
\]
In particular the eigenvalues are simple, finite and real. At tolerance
\[
                   \epsilon_{\mathbb R}
                    =c\eta^6\,\frac{\gamma^5\delta^5}{n^{13}},       \tag{31}
\]
both the full complex and symmetric pseudospectra split into exactly \(n\) separated connected components as in Theorem 1. For \(\eta=1/n\), an independent shifted real grid of spacing \(c\gamma^4\delta^3/n^9\), truncated outside \([-C n^5/\delta,C n^5/\delta]\) with surrounding endpoints, likewise shatters the symmetric pseudospectrum at tolerance \(c\gamma^5\delta^5/n^{21}\), with probability \(1-O(1/n)-Ce^{-c'n}\). No optimization of these powers is claimed.

**Proof.** Let \(H=H_0+\tau GG^T/L\) as in (5), but with real \(G\) and with \(H_0\) allowed Hermitian complex. Condition on the other Gaussian rows and the cross products as in §2. The residual now has \(k=p-m+1\) independent real normals, and its squared norm is \(\chi^2_k\); its contribution to the diagonal entry of \(H\) is the signed variable \((\tau/L)\chi^2_k\) plus a fixed shift. For \(k\ge2\), the \(\chi^2_k\) density is bounded by \(1/2\), because the independent sum of the squares of two real normals is an exponential with rate \(1/2\), and the remaining squares have a probability law. Thus (6) is valid with a universal constant for every principal minor of a real square Wishart, including when \(m=p-1\).

In the full square matrix \(m=p\) we have \(k=1\). The density in the shifted coordinate of \(H_{ii}\) is supported on one half-line, and at distance \(u>0\) from its finite endpoint it is bounded by
\[
                           C\sqrt{L/|\tau|}\,u^{-1/2}.              \tag{32}
\]
In rank-one spectral averaging (7) the function \(f(t)=\langle e,P_I(K(t))e\rangle\) satisfies \(0\le f(t)\le1\) and \(\int_{\mathbb R}f(t)dt\le |I|\). Integrate against (32) by splitting its half-line at distance \(|I|\) from the endpoint. On the first piece use \(f\le1\) and integrate \(u^{-1/2}\); on the remaining piece use the supremum \(|I|^{-1/2}\) and \(\int f\le |I|\). This proves, uniformly in the fixed conditioning data,
\[
          \mathbb E\langle e_i,P_I(H)e_i\rangle
            \le C\sqrt{(L/|\tau|)|I|}                              \tag{33}
\]
in the square real case. The zero-length case follows by monotone convergence of intervals. The conditioning and proof do not require \(H_0\) to be real, since the fixed cross entries are Hermitian and the changing diagonal is real, exactly the setting of (7).

Consequently the real square case has
\[
                    \mathbb E N_I(H)\le
                        C m\sqrt{(L/|\tau|)|I|}.                   \tag{34}
\]
More importantly, for the Minami bound use (10). The principal minor is fixed in the conditioning that gives (33), and each principal minor with \(m-1\) rows and \(p=m\) columns has residual dimension at least two. Thus (9) with the bounded density for that rectangular minor gives
\[
 \begin{split}
 \mathbb E[N_I(H)(N_I(H)-1)]
    &\le \sum_{i=1}^m C\sqrt{(L/|\tau|)|I|}\,
                            \mathbb E N_I(H^{(i)})\\
    &\le C m(m-1) ((L/|\tau|)|I|)^{3/2}.
 \end{split}                                                       \tag{35}
\]
For \(m=L=p=n\), the bound for two eigenvalues is therefore \(C n^{7/2}(|I|/|\tau|)^{3/2}\). The exponent \(3/2>1\) is crucial; using just the singular square-root estimate twice would not suffice for the grid union.

The deterministic definiteness, rotation (12)–(13), and congruences are unchanged. The norm event (14) also holds with exponential failure for real square Wishart: use the real \(1/4\)-net of size \(9^n\) and for each fixed real unit vector apply exponential Markov at exponent \(1/4\) to the \(\chi^2_n\) squared norm, giving \(\Pr\{\|Gx\|>4\sqrt n\}\le 2^{n/2}e^{-4n}\). The real operator norm equals the complex operator norm of a real matrix, so the same absolute \(M\) suffices for the complex Hermitian translations.

For fixed \(y\) in §4, choose one of the two independent Wishart terms with absolute coefficient \(\ge\delta/\sqrt2\), and condition on the other as before. The real Minami bound (35) yields
\[
             \Pr\{N_I(D_0-yC_0)\ge2\}
                   \le C n^{7/2}(|I|/\delta)^{3/2}.
\]
If the \(t\)-gap is at most \(h\) on (14), one of \(O(1/(\gamma h))\) deterministic centers has two ordinary eigenvalues in an interval of length \(O(h)\), exactly as in (17)–(18). Thus the probability of the small-gap event intersected with the norm event is at most
\[
                    C n^{7/2} h^{1/2}/(\gamma\delta^{3/2}).
\]
Taking \(h=c\eta^2\gamma^2\delta^3/n^7\) makes this at most \(\eta\). Applying (34) to \(\widetilde B\) with interval \([-b_*,b_*]\) gives
\[
  \Pr\{\sigma_{\min}(\widetilde B)\le b_*\}
                      \le C n^{3/2}\sqrt{b_*/\delta}.
\]
Choose \(b_*=c\eta^2\delta/n^3\) to make this at most \(\eta\). Substitution in the chordal identity (22) and radius (28) gives a gap of \(c\eta^2\gamma^4\delta^3/n^7\) and tolerance \(c\,g\gamma b_*^2=c\eta^6\gamma^5\delta^5/n^{13}\), respectively. All inequalities ensuring \(\epsilon<b_*/2,\gamma\) hold by a universal small choice of \(c\), as before. The connected-component continuation proof of §5 is entirely deterministic and applies unchanged. With \(\eta=1/n\), the magnitude bound (24) is \(C n^5/\delta\), and the grid argument of §6 imposes the additional factor \(n^{-2}\) on (31), giving exactly the spacing and tolerance stated in Theorem 3. This completes the proof.

Both the real and complex results use the same fixed-direction Crawford monotonicity from the source. The difference in their displayed exponents comes only from using the elementary conditional averaging bound for the square real matrix, not a claim that the real problem intrinsically has a worse sharp order.

## 8. Source scope

[1] J. Demmel, I. Dumitriu, R. Schneider, *Structured Divide-and-Conquer for the Definite Generalized Eigenvalue Problem*, arXiv:2505.21917v2, https://arxiv.org/html/2505.21917v2 . Actual §3.3 immediately before Remark 3.14 states the first-quadrant Crawford monotonicity for Wishart perturbations, and expressly says that a proof of shattering for the Wishart case remains open. Their §§3.1–3.2 and Theorems 3.8–3.9 establish the GUE and independent diagonal cases, including the min-gap grid mechanism. Their definiteness and symmetric-pseudospectrum framework is credited. Our proof supplies the missing Wishart spectral averaging, covers a polynomial (not necessarily optimal) tolerance, and also treats the full unstructured perturbation-pair pseudospectrum via explicit congruence.

[2] A. Townsend, *Open Problems in Numerical Linear Algebra*, SP-23, canonical statement and literature date December 30, 2026, https://github.com/ajt60gaibb/OpenProblemsInNLA/blob/main/eigenvalues-and-inverse-problems/SP-23/README.md . It explicitly permits \(GG^*/n\) for square standard complex Gaussian \(G\), assumes the nearest numerical-range point is in the first quadrant, and asks high-probability shattering at tolerance polynomial in \(\delta\gamma/n\). The present theorem gives that polynomial guarantee under precisely those conditions.

Wegner/Minami spectral counting, rank-one spectral averaging and Hermitian interlacing are standard ingredients in the independent-perturbation literature; we provided the short resolvent proof and all the steps needed to apply them to Wishart matrices, not a first claim for these classical tools. The new observation is the conditional Gamma description for the correlated diagonal entries, stable under principal deletion, permitting the two-stage averaging. The complex case has uniformly bounded densities at both stages; the real square case has a singular first-stage density but bounded minor densities, which still gives a superlinear Minami exponent of three halves. The actual primary paper arXiv:2505.21917v2 dated August 17, 2026, §§2.1, 3.1–3.3, including the explicit open statement immediately before Remark 3.14, and the canonical SP-23 statement were inspected directly. Targeted current searches and whole-record WRS (14,045 entries) and AIRR (5,212 entries) searches found no matching Wishart-shattering result; GUE and independent diagonal perturbations and the earlier general non-definite algorithm are distinct, credited antecedents. A fresh full own-repository tree at 694616f (87,273 paths), with broad author and Wishart/definite-pencil shattering aliases, found no matching manuscript. Three independent internal cold mathematical audits reconstructed the complex proof and its real-square extension, including the conditional-measure averaging, dependent Minami inequality, probability estimates, rotation and connected components. These checks are scoped and are not a claim of external peer review or absolute priority.