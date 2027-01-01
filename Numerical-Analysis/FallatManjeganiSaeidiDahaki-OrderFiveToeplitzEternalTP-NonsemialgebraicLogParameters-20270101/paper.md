# No semialgebraic coefficient test for eternal total positivity of symmetric Toeplitz matrices of order five

Blake Stone — January 1, 2027

## Abstract

A positive symmetric Toeplitz matrix of order five is eternally totally positive if every minor of every positive entrywise power is strictly positive. Fallat–Manjegani–Saeidi Dahaki (2026) gave a finite exponential-polynomial critical-point test, and the numerical-linear-algebra problem catalogue MF-34 asks whether there is a finite Boolean combination of polynomial inequalities in the four logarithmic parameters. We prove the answer is negative. We first construct a verified open parameter patch in which all the principal and lower-order tests hold strictly, but the decisive four-by-four nonprincipal minor has an interior positive-time threshold: it fails for one parameter and is strictly positive for all positive times for another. An exact rational certificate controls the relevant determinant and the logarithmic Hessian on the compact time interval containing all threshold contacts. If the eternal-positivity set were semialgebraic, its boundary in this patch would be locally algebraic. Envelope differentiation and the nonsingular logarithmic-gradient map then force two functions \(a=e^{-t},b=e^{-\beta t}\) to be algebraic along a varying-\(\beta\) interval, which is impossible since \(b=a^\beta\) and \(0<a<1\). The proof uses only elementary algebraic-function theory (not an unproved transcendence conjecture). We explicitly retain the classical semialgebraic lower-order tests and the source's finite critical-point characterization; the obstruction is specific to an all-times test in the logarithmic parameters.

## 1. Problem and exact source reduction

For \(\alpha,\beta,\gamma,\eta\in\mathbb R\) put \(r=(0,\alpha,\beta,\gamma,\eta)\) and
\[
 T(t)=(e^{-t r_{|i-j|}})_{i,j=1}^5,\qquad t>0.
\]
Write \(\mathcal E\subset\mathbb R^4\) for the set where every minor of \(T(t)\) is positive for every \(t>0\). A set is called semialgebraic if it is a finite Boolean combination of polynomial equations and inequalities with real coefficients.

**Theorem.** \(\mathcal E\) is not semialgebraic. Indeed its section \(\alpha=1\) already is not semialgebraic.

This answers MF-34 of the *Open Problems in Numerical Linear Algebra* catalogue [2], whose status check is dated December 30, 2026. Its stated question is exactly whether \(\mathcal E\) has a finite Boolean polynomial description. The originating analysis is Fallat–Manjegani–Saeidi Dahaki [1], §11.3–11.4, in particular Proposition 11.8. Those authors prove a complete finite exponential-critical-point test, but that test is not an algebraic condition on the parameters. Their Example 11.7 gives a negative nonprincipal minor even though their principal tests and a leading coefficient are positive; their order-three translated block \(C_*\) fails eternal positivity in that example, as they explicitly note. We establish a different example with all the lower-order tests strict, which is essential for the nonsemialgebraicity argument.

We use the following exact notation from [1], Eq. (26), on the section \(\alpha=1\). Write
\[
 a=e^{-t},\quad b=e^{-\beta t},\quad c=e^{-\gamma t},\quad d=e^{-\eta t},
\]
\[
\begin{split}
 D(a,b)&=1-2a^2+2a^2b-b^2,\\
 P(a,b,c)&=a^4-3a^2b+2a^2b^2+b^2-b^4\\
 &\quad+2ac(1-b+b^2-a^2)+(a^2-b)c^2,\\
 f(t;\beta,\gamma,\eta)&=P(a,b,c)-dD(a,b).
\end{split}                                               \tag{1}
\]
This is the determinant of the translated order-four block
\[
 B_4(t)=
 \begin{pmatrix}a&b&c&d\\1&a&b&c\\a&1&a&b\\b&a&1&a\end{pmatrix}.
\]
Here \(D(a,b)\) is the determinant of the leading symmetric order-three block.

For clarity, we state precisely the prior criterion applied below. Assume \(T(1)\) is strictly totally positive. Theorem 11.4 and Proposition 11.6 of [1] show that the leading order-four block is eternally totally positive, and the logarithmic principal core of order five is positive semidefinite, when respectively
\[
 \beta\le4,\qquad(\beta-1)^2\le\gamma\le1+\beta^2/2,       \tag{2}
\]
and, for \(\beta<4\),
\[
 \frac{(\gamma-1)^2}{\beta}\le\eta
          \le4\beta-\frac{(1+2\beta-\gamma)^2}{4-\beta}.   \tag{3}
\]
The remaining order-three translated block \(C_*\) is eternally totally positive exactly when
\[
 (1+\gamma-2\beta)(\eta-2\beta)
       -(1+\eta-\beta-\gamma)(\gamma-1-\beta)\ge0.          \tag{4}
\]
This follows from [1], Proposition 11.8 and its proof. By Corollary 11.3 and Proposition 11.8 of [1], in the presence of (2), (3), (4) and \(T(1)\) strictly TP, the whole matrix family belongs to \(\mathcal E\) if and only if
\[
                     f(t;\beta,\gamma,\eta)>0
                     \quad\hbox{for every }t>0 .          \tag{5}
\]
The proof of Proposition 11.8 explicitly gives this equivalent all-times version before replacing it by finitely many critical-point tests. The leading symmetric order-three block is a submatrix of the eternally TP order-four block, so throughout this region \(D(a,b)>0\) for all \(t>0\).

## 2. A strictly feasible patch with interior-time boundary

Set
\[
 \beta_0=37/10,\qquad \gamma_0=773/100,\qquad
 \eta_- =20441/1600=12.775625,\qquad
 \eta_+=639/50=12.78 .                                    \tag{6}
\]
The accompanying exact-rational Python certificate [3] verifies the facts below; all calculations and mechanisms are also described here. No numerical optimizer or unverified float inequality enters the proof.

**Fact A.** Throughout the closed interval \(\eta\in[\eta_-,\eta_+]\) at \(\beta_0,\gamma_0\), the inequalities in (2), (3), (4) are strict, as are
\[
 \beta>2,\quad \gamma>2\beta-1,\quad\eta>2\gamma-\beta.
\]
Furthermore \(T(1)\) is strictly TP throughout this interval.

The parameter inequalities follow by rational comparison; (4) is affine in \(\eta\), so the two endpoints suffice. For \(T(1)\) check every contiguous square minor, which suffices by the standard contiguous-minor criterion used in [1]. To check the whole interval simultaneously, put exact rational Taylor enclosures of \(e^{-1},e^{-\beta_0},e^{-\gamma_0}\) into the matrices and enclose \(e^{-\eta}\) between the endpoint exponentials. The code sums the Leibniz determinant products by interval arithmetic, using the Lagrange bound
\[
 \left|e^{-x}-\sum_{k=0}^K (-x)^k/k!\right|
                 \le x^{K+1}/(K+1)!\quad(x\ge0).
\]
At order 1,2,3,4,5 the smallest lower bounds, shown here rounded down conservatively, exceed respectively \(2.81\cdot10^{-6}\), \(1.23\cdot10^{-7}\), \(7.62\cdot10^{-6}\), \(0.0093\), \(0.529\). Exact strict positivity is asserted in the code.

**Fact B.** Let \(f_-(t)=f(t;\beta_0,\gamma_0,\eta_-)\) and \(f_+(t)=f(t;\beta_0,\gamma_0,\eta_+)\). Then \(f_+(t)>0\) for every \(t>0\), and \(f_-(t)>0\) for every positive \(t\) outside \((7/1000,15/1000)\), including its endpoints. At \(t=21/2000=0.0105\), \(f_-(t)<0\).

To certify the three stated signs at \(7/1000,21/2000,15/1000\), the same determinant interval method with 40 Taylor terms suffices. The signed values are approximately \(9.79219548\cdot10^{-12},-4.44558889\cdot10^{-10},8.45379351\cdot10^{-10}\), respectively; interval comparisons are exact fractions.

For the all-time sign assertions, exploit rational parameters. At \(\eta_-\), write \(x=e^{-t/1600}\), so the determinant is an integer polynomial in \(x\); at \(\eta_+\), use \(x=e^{-t/100}\). In either case expand the determinant by its 24 permutations, combine coinciding powers, divide by the least monomial power \(x^{m_0}\), obtaining \(q(x)=\sum_{j=0}^D c_j x^j\). All-time positive \(t\) corresponds to \(0<x<1\), or \(0<y<\infty\) via \(x=y/(1+y)\). Then
\[
 Q(y)=(1+y)^D q(y/(1+y)),\qquad
 [y^i]Q=\sum_{j\le i}c_j\binom{D-j}{i-j}.                \tag{7}
\]
The certificate computes these coefficients exactly, using the integer binomial recurrence in \(i\). At \(\eta_-\), \(D=25881\) and after zero coefficients are omitted, the sequence \([y^i]Q\) has exactly two sign changes. Hence by Descartes' rule it has at most two positive zeros counted with multiplicity. The three strictly alternating signs at the three times above imply two distinct zeros strictly within the displayed time interval, so these are all the positive-time zeros and both are simple. This proves the outside positivity: there can be no further zeros, and both exterior signs are positive.

At \(\eta_+\), \(D=1618\) and the coefficient sequence in (7) has precisely one negative coefficient, at \(i=1614\). Its adjacent coefficients are \(252248390000\) and \(8330\), and the negative coefficient is \(-61509595\). The certificate checks the strict discriminant inequality
\[
                  Q_i^2<4Q_{i-1}Q_{i+1}.
\]
Thus the sum of these three monomials is strictly positive at all \(y>0\), as \(y^{i-1}\) times a quadratic with positive leading coefficient and negative discriminant. All other coefficients are nonnegative. This proves \(f_+(t)>0\) for every \(t>0\).

The leading near-zero coefficient of \(f(t)\) is the determinant of the logarithmic core \(L_B\) from [1], or can be obtained directly by subtracting the first row and column after row/column scaling. On \(\alpha=1\), its value is
\[
 \det L_B =\beta(4-\beta)\eta
       +4\beta^3-2\beta^2\gamma-6\beta^2
              +\beta\gamma^2-2\beta\gamma+\beta
              -2\gamma^2+4\gamma-2 .                     \tag{8}
\]
Indeed
\[
 L_B=\begin{pmatrix}
 \beta-2&\gamma-\beta-1&\eta-\gamma-1\\
 \beta&\gamma-1&\eta-\beta\\
 2\beta-2&\beta+\gamma-1&\beta+\eta-2
 \end{pmatrix}.
\]
For both \(\eta_\pm\), (8) is strictly positive; the root in \(\eta\) is approximately 12.7724954955. The certificate checks \(\eta_-\) exceeds that exact rational root. Explicitly \(f(t)=t^3\det L_B+O(t^4)\), uniformly for parameters in a compact neighborhood, by the analytic determinant expansion, as in [1], Eq. (26) and following discussion. At infinity the uniquely least decay exponent is \(4\alpha=4\), with coefficient \(+1\), whenever the strict convexity inequalities in Fact A hold; this also follows from expansion (1) and is noted in the proof of [1], Proposition 11.8. At our strict parameter values its gap from all other exponents is positive and persists uniformly on a sufficiently small compact neighborhood. Thus \(f(t)>0\) for all sufficiently small and sufficiently large positive \(t\), uniformly in a neighborhood of the parameter segment (6).

All the constraints and conclusions needed below persist on a small open disk \(U\) around \((\beta_0,\gamma_0)\), with all \(\eta\in[\eta_-,\eta_+]\). More precisely, Fact A persists uniformly by its strict inequalities and compactness of the parameter segment. The positive signs of \(f_-\) outside the time interval and \(f_+\) everywhere persist at the fixed endpoint values \(\eta_\pm\): for the near-zero and large-time tails use the preceding uniform analytic bounds, and on the remaining compact time sets use Facts A, B, continuity, and strict positive minima. The negative sign of \(f_-\) at \(t=21/2000\) also persists by continuity. Shrink \(U\) accordingly.

On this patch, \(D(a,b)>0\) for every \(t>0\) by Fact A and the source criterion. Since \(f_+(t)>0\), also \(P(a,b,c)>0\) for every \(t>0\), for all \((\beta,\gamma)\in U\). Hence the function
\[
 h(t;\beta,\gamma)= -\frac1t\log\frac{P(e^{-t},e^{-\beta t},e^{-\gamma t})}
                                          {D(e^{-t},e^{-\beta t})}       \tag{9}
\]
is defined and real analytic for positive \(t\) and these parameters. Equation (1) with \(D>0\) says \(f(t)>0\) exactly when \(\eta>h(t)\); equivalently, \(f(t)\) is strictly increasing in \(\eta\) since its derivative is \(t e^{-\eta t}D>0\). By the preserved signs, \(h(t)<\eta_-\) outside the fixed closed interval
\[
                         I=[7/1000,15/1000],
\]
and \(h(21/2000)>\eta_-\). Also \(h(t)<\eta_+\) for every \(t>0\). It follows that
\[
 g(\beta,\gamma)=\max_{t\in I} h(t;\beta,\gamma)
 \quad\hbox{lies in }(\eta_-,\eta_+),                     \tag{10}
\]
and every maximizing time is in the interior of \(I\). The maximum exists and is continuous in \((\beta,\gamma)\) by compactness of \(I\) and continuity of \(h\). On the open cylinder \(U\times(\eta_-,\eta_+)\) the section of the eternal-positivity set is **exactly**
\[
                         \eta>g(\beta,\gamma),            \tag{11}
\]
by (5). Equality is not included because the maximum in (10) is attained at a positive time.

## 3. Nonsingularity of the logarithmic-gradient map

Define the logarithmic-coordinate function
\[
 F(x,y,z)=\log\frac{P(e^x,e^y,e^z)}{D(e^x,e^y)}
\]
where \(P,D>0\). We now verify that \(D^2F(-t,-\beta_0 t,-\gamma_0 t)\), the ordinary three-by-three Hessian in the logarithmic coordinates, is nonsingular for every \(t\in I\). Here \(D^2F\) denotes the Hessian; it is distinct from the square of the polynomial \(D\).

For a polynomial \(A(a,b,c)\) let \(A_i=a_i\partial_{a_i}A\), \(A_{ij}=a_j\partial_{a_j}A_i\), for \(a_1=a,a_2=b,a_3=c\). These are polynomials and represent logarithmic differentiation. The Hessian entries have the common positive denominator \(P^2D^2\) and numerator
\[
 M_{ij}
    =D^2(PP_{ij}-P_iP_j)-P^2(DD_{ij}-D_iD_j).            \tag{12}
\]
Thus its determinant has the sign of the polynomial numerator \(N=\det M\). Substituting \(a=x^{100},b=x^{370},c=x^{773}\), where \(x=e^{-t/100}\), makes \(N\) an integer polynomial in the single variable \(x\). The code derives it by sparse polynomial arithmetic using precisely (12) and the six determinant permutations. After cancellation it has 2420 nonzero monomials, degree 14923, and absolute coefficient sum 19734586720. These statistics are not assumptions; they are reported by the exact computation.

Write
\[
 N(e^{-t/100})=\sum_j n_j e^{-jt/100}.
\]
Its Taylor coefficients through order 80 are exact fractions \(C_k=\sum_j n_j(-j/100)^k/k!\). The first nonzero coefficient is \(C_{22}\). For \(t\in I\), after dividing by \(t^{22}\), the degree-58 Taylor polynomial approximates the normalized numerator with absolute error bounded by
\[
 E=\left(\sum_j|n_j|\right)
       (14923/100)^{81}(15/1000)^{59}/81!.
\]
This follows from the same Lagrange bound on each decaying exponential. The code encloses the normalized polynomial by interval Horner evaluation over each of the 800 intervals \([i/100000,(i+1)/100000]\) for \(700\le i<1500\), adds \(E\), and checks every upper bound is strictly negative. The largest upper bound has approximate display \(-0.35961222\), while \(E\) displays \(1.0086647\cdot10^{-42}\); the comparisons themselves are exact. Thus \(N<0\) throughout \(I\) for the asserted parameter pair, proving nonsingularity. By continuity and compactness of \(I\), shrink \(U\) further so that the same nonsingularity holds for **all** \((\beta,\gamma)\in U\), all \(t\in I\).

Equivalently, the rational map in the ordinary positive variables
\[
 \mathcal R(a,b,c)=
  \left(\frac{aP_a}{P}-\frac{aD_a}{D},
        \frac{bP_b}{P}-\frac{bD_b}{D},
        \frac{cP_c}{P}\right)                           \tag{13}
\]
has invertible differential at every triple
\((a,b,c)=(e^{-t},e^{-\beta t},e^{-\gamma t})\) for these parameters and times. Indeed (13) is the gradient of \(F\) in logarithmic coordinates, and ordinary-coordinate differentiation multiplies its Hessian on the right by a positive invertible diagonal matrix. No global invertibility, convexity, or uniqueness of the maximizing time is required or asserted.

## 4. Algebraic obstruction

Suppose the section \(\mathcal E\cap\{\alpha=1\}\) were semialgebraic. We may use for \(U\) a smaller ordinary open disk (hence semialgebraic). By (11), the graph of \(g\) is semialgebraic: it is the relative boundary inside this cylinder, and closures and relative boundaries of semialgebraic sets are semialgebraic by real quantifier elimination. It follows that there is a nonempty open disk \(U_0\subset U\) on which \(g\) is real analytic and algebraic as a function of \(\beta,\gamma\). Here is a direct argument for this familiar fact. Its graph has empty interior, so any finite Boolean polynomial description of the graph implies that at each graph point at least one nonzero defining polynomial vanishes, since otherwise all signs would be stable on a full open neighborhood and give interior. The continuous graph is covered by these finitely many polynomial zero loci; the inverse images under its graph map are closed in \(U\), so by the finite Baire argument one polynomial vanishes on a nonempty open patch of the graph. Factor this polynomial and repeat once to obtain an irreducible real polynomial vanishing there. It must depend on the last variable \(\eta\); otherwise its zero set in the two base coordinates has empty interior. Over \(\mathbb R(\beta,\gamma)\) the corresponding primitive polynomial in \(\eta\) is irreducible (Gauss' lemma) and separable in characteristic zero. Its leading coefficient and discriminant are nonzero elements of the field. Avoid their zero/pole loci, which have empty interior, and use the ordinary real analytic implicit function theorem and continuity of \(g\). This yields the disk \(U_0\) and a simple algebraic branch. In particular the partial derivatives \(g_\beta,g_\gamma\) are analytic semialgebraic there, by implicit differentiation (a rational expression in \(\beta,\gamma,g\) with nonzero denominator). We do not assume that the full boundary is smooth or that the maximizing time is unique.

At any \((\beta,\gamma)\in U_0\) and any maximizing time \(t\) in (10), the smooth function of the base parameters \(h(t;\cdot,\cdot)\) is bounded above by the differentiable function \(g\), with equality at those parameters. Thus their first derivatives agree there. Also the time maximum is interior, hence \(\partial_t h=0\). By (9),
\[
 h(t;\beta,\gamma)=-\frac1t F(-t,-\beta t,-\gamma t).
\]
Differentiation in the two base parameters gives \(g_\beta=F_y\), \(g_\gamma=F_z\) at the maximizing triple. Time stationarity gives \(g=F_x+\beta F_y+\gamma F_z\). Therefore all maximizing triples satisfy the same rational-gradient identity
\[
 \mathcal R(a,b,c)
 =\big(g-\beta g_\beta-\gamma g_\gamma,\,
               g_\beta,\,g_\gamma\big)
 =:v(\beta,\gamma).                                     \tag{14}
\]
The right-hand side is an analytic semialgebraic map on \(U_0\).

We next make explicit how to pass to an algebraic branch of the maximizing triples despite possible nonuniqueness of times. Fix any point of \(U_0\). There are finitely many maximizing times at that point: the zeros of the real analytic function \(h(t)-g\) on the compact interval \(I\) are isolated unless it is identically zero on a neighborhood of \(I\); the latter is impossible since \(h\) at the endpoints is strictly smaller. There can be no accumulation at the endpoints either. At each of these finitely many maximizing triples, (13) is a rational map with nonsingular differential by §3; hence it has a local real analytic inverse on an open neighborhood of its three-coordinate output. Its inverse on a sufficiently small semialgebraic ball in the domain is also semialgebraic: the inverse graph is just the graph of the rational identity, with the coordinates interchanged and the domain restricted to that ball where the map is injective. The image contains an open neighborhood of the output, by the inverse function theorem. Restrict further to a small open output ball there. Thus for each maximizing triple we have a local analytic semialgebraic inverse branch, defined on a common sufficiently small output neighborhood of \(v\) at the chosen point.

By compactness of \(I\) and continuity of \(h,g\), after shrinking the parameter disk around the chosen point, every maximizing triple is in one of these finitely many inverse domains. Indeed otherwise a convergent subsequence of times as parameters tend to the base point would give a maximizing triple there outside their open union. The continuous map \(v\) also remains in the common inverse output neighborhood. Choose each domain small so \(0<a<1\) and \(b,c>0\) throughout. For each inverse branch \(\mathcal R_j^{-1}\), its composition with \(v\) yields analytic semialgebraic functions \(a_j,b_j,c_j\) on the reduced open disk. At every parameter, at least one of these finitely many branches is an actual maximizing triple, so it satisfies the two analytic identities
\[
             \log b_j=\beta\log a_j,\qquad
             \log c_j=\gamma\log a_j.                    \tag{15}
\]
For each branch their simultaneous zero set is relatively closed; the finitely many such sets cover this open disk. By the finite Baire argument at least one has nonempty interior. On an open subdisk, that branch thus satisfies (15) identically. Fix any \(\gamma\) in this subdisk and vary \(\beta\) on an open interval lying inside it.

Consequently there would exist positive real analytic algebraic functions \(a(\beta),b(\beta)\) on an interval, with \(0<a(\beta)<1\), satisfying
\[
                         \log b(\beta)=\beta\log a(\beta).              \tag{16}
\]
Algebraicity here follows from semialgebraicity and analyticity of the restricted one-variable functions, for example by the same empty-interior graph argument used above. We show directly that (16) is impossible.

**Elementary algebraic logarithm lemma.** If \(u>0\) is a real analytic germ and both \(u\) and \(\log u\) are algebraic over \(\mathbb R(s)\), then \(u\) is constant. To see this, complexify the algebraic germs and take the finite field extension of \(\mathbb C(s)\) generated by them. It is the meromorphic function field of a compact connected Riemann surface (the normalization of the algebraic curve). The corresponding meromorphic functions \(U,V\), which extend \(u,\log u\), satisfy \(dV=dU/U\) on the whole surface by analytic continuation of the equality near the germ. If \(U\) is nonconstant, it has a pole (or zero) somewhere, since a nonconstant meromorphic function on a compact connected surface maps onto the sphere. At a zero or pole of nonzero order \(m\), \(dU/U\) has residue \(m\ne0\), whereas a derivative of a meromorphic function has zero residue by its Laurent expansion. This is a contradiction. The standard algebraic function compactification and the elementary residue identity suffice; no arithmetic or functional transcendence theorem is needed.

Differentiate (16) in the varying parameter \(\beta\):
\[
 \log a = b'/b-\beta a'/a.
\]
Derivatives and rational combinations of algebraic analytic germs are algebraic: this follows by differentiating the minimal polynomial at points with nonvanishing \(\partial P/\partial u\), then by equality of germs (shrinking the interval if necessary). Thus both \(a\) and \(\log a\) are algebraic. By the lemma \(a\equiv a_0\) is constant, and \(0<a_0<1\). Then \(b=e^{\beta\log a_0}\) is nonconstant, but \(\log b=\beta\log a_0\) is algebraic. Applying the same lemma to \(b\) gives the contradiction. This proves the theorem.

## 5. What is and is not ruled out

The obstruction concerns a finite Boolean combination of polynomial relations in the logarithmic parameters. It does not rule out the finite exponential-polynomial test of [1], a definition in the real exponential field, analytic criteria, or specialized algebraic tests at fixed rational ratios of logarithmic parameters. In particular the proof is compatible with the exact semialgebraic lower-order classifications and principal-core conditions already established in [1]. It is not a statement about semialgebraic descriptions in unrelated parameterizations. The proof deliberately exploits a patch with a genuine positive-time threshold and strict lower-order inequalities; the main new connection is the logarithmic-gradient envelope and elementary algebraic-function obstruction.

The primary source [1], §11.4, explicitly gives a critical-point test and explains that it is not a polynomial parameter test; the catalogue [2] asks the semialgebraicity question as its editorial precise formulation. Targeted current source/title searches for this exact order-five question and eternal TP Toeplitz semialgebraicity found [1] and the general classical total positivity literature, but no matching nonsemialgebraicity proof. The source [1] and the algebraic-function and polynomial tools used here are credited rather than claimed new.

## References

[1] S. M. Fallat, S. M. Manjegani and M. Saeidi Dahaki, *Eternal Total Positivity and Matrix-Dependent Hadamard Thresholds*, arXiv:2610.38757 (2026), §§11.3–11.4, Theorem 11.4, Proposition 11.6, Example 11.7 and Proposition 11.8. https://arxiv.org/abs/2610.38757

[2] *Open Problems in Numerical Linear Algebra*, MF-34, “A coefficient test for all powers of a Toeplitz matrix,” status checked December 30, 2026. https://github.com/ajt60gaibb/OpenProblemsInNLA/blob/main/matrix-functions-and-stability/MF-34/README.md

[3] Companion exact-rational verifier, \`ToeplitzEternalTPNonsemialgebraicCertificate.py\`. The proof uses its exact sign comparisons and symbolic coefficient counts, not the rounded display values.
