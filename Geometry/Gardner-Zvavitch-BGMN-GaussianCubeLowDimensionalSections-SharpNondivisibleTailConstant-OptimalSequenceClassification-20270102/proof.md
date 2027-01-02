# Large Gaussian cube sections in low dimension: the sharp nondivisible tail constant and every asymptotically optimal sequence

## 1. Statement and scope

Write \(B_\infty^n=[-1,1]^n\), and denote by \(\gamma_E\) the standard Gaussian probability on a Euclidean subspace \(E\) of dimension \(d\). We study
\[
U_r(E)=1-\gamma_E(rB_\infty^n\cap E),
\qquad q_r(a)=2\overline\Phi(r/\sqrt a)\quad(a>0),
\]
with \(q_r(0)=0\). The dimension \(n\) and section dimension \(d\), not codimension, are fixed while \(r\to\infty\).

**Theorem 1.** Suppose \(1\le d<n\). Set \(a_*=d/n\), \(m=\lfloor n/d\rfloor\), and write \(n=hm+t\), \(0\le t<m\). Let \(\mathcal P_*\) be the multiset of \(h\) copies of \(m\) and one copy of \(t\) if \(t>0\). Define
\[
\lambda_*=\exp\left(-\frac1n\sum_{s\in\mathcal P_*}s\log s\right),\qquad
C_{n,d}=n\lambda_*.
\tag{1}
\]
Then
\[
\boxed{\min_{\dim E=d}U_r(E)= C_{n,d}\,q_r(a_*)\,(1+o(1)).}
\tag{2}
\]
In particular, the genuinely nontrivial new constant occurs for \(2\le d<n/2\) with \(d\nmid n\). For example, \(n=5,d=2\) gives class sizes \(2,2,1\) and \(C_{5,2}=5\,2^{-4/5}\).

Here is a precise description of the optimizers and, more generally, every sequence asymptotically achieving (2). For a sequence \(r_j\to\infty\), choose orthonormal column frames \(V_j:\mathbb R^d\to\mathbb R^n\) spanning \(E_j\). Write \(w_{ij}\in\mathbb R^d\) for the rows, \(a_{ij}=|w_{ij}|^2\), and
\[
x_{ij}=\frac{r_j^2(a_{ij}-a_*)}{2a_*^2}.
\tag{3}
\]
Suppose a subsequence of frames converges to \(V_0\). The necessary and sufficient conditions for asymptotic optimality along the sequence are that along every such convergent subsequence:

* All limiting row norms squared equal \(a_*\).
* The parallel or antiparallel classes of the limiting rows have size multiset \(\mathcal P_*\).
* For each class \(G\), every \(i\in G\) satisfies \(x_{ij}\to\log(\lambda_* |G|)\).
* For every \(i,\ell\) in the same class,
\[
r_j^2\left(1-\frac{|w_{ij}\cdot w_{\ell j}|}{|w_{ij}|\,|w_{\ell j}|}\right)\longrightarrow0.
\tag{4}
\]

Asymptotic optimality here means \(U_{r_j}(E_j)/q_{r_j}(a_*)\to C_{n,d}\). In particular, all maximizing section sequences satisfy these conclusions. Section 8 also proves eventual exact clustering: every sufficiently-large-radius exact maximizer has parallel classes of exactly these packed sizes, with identical variances within each class. No assertion of a unique finite-radius maximizing section is made in the nondivisible case. For \(d>n/2\) the leading coefficient is simply \(n\) and no aligned classes can coexist with the limiting equal diagonal; second-order coefficients and exact finite-radius classification require different arguments. For divisible dimensions, the coefficient \(d\) is already an immediate consequence of the known exact BGMN theorem. We include those cases only to give one uniform asymptotic statement.

## 2. Context and earlier results

The historical question of the Gaussian measure of cube sections under large dilations occurs in A. Zvavitch, *Gaussian measure of sections of dilates and translations of convex bodies*, Advances in Applied Mathematics 41 (2008), 247–254, §3 (author's preprint: https://www.math.kent.edu/~zvavitch/zvavitch_sections_translations_dilates.pdf). The hyperplane large-deviation argument there identifies the exponential scale and the diagonal direction as superior to the classical small-radius candidate.

F. Barthe, O. Guédon, S. Mendelson and A. Naor, *A probabilistic approach to the geometry of the \(\ell_p^n\)-ball*, Ann. Probab. 33 (2005), 480–513, §3.3, Theorem 10 (p. 508–509, author's PDF https://maths-people.anu.edu.au/~mendelso/papers/published/journal/bgmn.pdf), establish
\[
\gamma_E(rB_\infty^n\cap E)\le
\gamma_d(r\sqrt{n/d}B_\infty^d).
\]
Equality is attained for \(d\mid n\) by a product of equal diagonal lines in disjoint coordinate blocks. Thus for these dimensions the exact optimal missing mass is \(1-(1-q_r(a_*))^d\); equation (2) is not a new optimal value in that case.

The fixed-dimensional eventual hyperplane optimum was proved by L. Eriksson, *Sharp Dimension-Free Upper Bounds and Phase-Transition Geometry for Gaussian Hyperplane Sections of the Cube*, AIRR working deposit ARR-2026-3TSPHGNZ1V8Y7T9E, v1 (December 14, 2026), Theorem 1.5(iii), §7.3, https://airr.science/papers/ARR-2026-3TSPHGNZ1V8Y7T9E/ARR-2026-3TSPHGNZ1V8Y7T9E-v1.pdf. Our other Gaussian cube notes concern quantitative hyperplane thresholds and the complementary higher-dimensional section regime. Eriksson's subsequent *Optimal antipodal coverings and Euclidean cube sections in growing codimension*, ARR-2026-6DXJ8A99CN87VVW9, v1 (December 30, 2026), Theorem 1, addresses a different, Euclidean distortion objective (rather than Gaussian measure). Unweighted cube section volume also constitutes a different optimization problem, including the recent arXiv:2611.30144, *Maximal sections of the cube*.

The new issue here is the leading prefactor when the section dimension does not divide the ambient dimension. It is sharper than the large-deviation exponent and involves optimizing row variances at scale \(r^{-2}\), rather than choosing a single equal-variance plane. Equally normed frames alone do not generally attain its best leading constant.

## 3. Frame representation and normal-tail estimates

Every subspace \(E\) admits an orthonormal column frame \(V\). If \(Z\sim N(0,I_d)\), then \(VZ\) is the standard Gaussian on \(E\). Its \(i\)-th coordinate is \(w_i\cdot Z\). Thus
\[
\sum_{i=1}^n w_iw_i^T=I_d,\qquad
\sum_{i=1}^n a_i=d,\qquad
U_r(E)=\Pr\{\exists i:|w_i\cdot Z|>r\}.
\tag{5}
\]
The frame space is compact. Because each linear coordinate of a fixed frame either has positive variance or is identically zero, the event boundary \(\{\max_i|w_i\cdot Z|=r\}\) has probability zero for \(r>0\). Dominated convergence implies continuity of \(U_r\) on frames, hence existence of the minimum.

We use the standard real Schur–Horn theorem in the following elementary form: if \(c_1,\ldots,c_N\in[0,1]\) with sum \(d\in\mathbb N\), there is a rank-\(d\) real orthogonal projection on \(\mathbb R^N\) with diagonal \(c_i\). Indeed this diagonal is majorized by the vector of \(d\) ones followed by \(N-d\) zeros. Factoring the projection as \(VV^T\) gives a column-orthonormal frame with row norm squares \(c_i\). See A. Horn, *Doubly stochastic matrices and the diagonal of a rotation matrix*, Amer. J. Math. 76 (1954), 620–630, Theorem 4, https://www.convexoptimization.com/TOOLS/AHorn.pdf. In particular a frame with every \(a_i=a_*\) exists, so the union bound gives
\[
\min_E U_r(E)\le n q_r(a_*).
\tag{6}
\]

We record two tail estimates. By elementary integration by parts of the normal density (the usual two-sided Mills bounds), uniformly for \(a\) in a compact subset of \((0,\infty)\),
\[
q_r(a)=\sqrt{2/\pi}\,\frac{\sqrt a}{r}\exp(-r^2/(2a))(1+O(r^{-2})).
\tag{7}
\]
Therefore if \(a_j=a_*+2a_*^2 x_j/r_j^2\), \(x_j\to x\), then \(q_{r_j}(a_j)/q_{r_j}(a_*)\to e^x\).

Secondly, for two rows with variances \(a,b\) and covariance \(c\), simultaneous absolute exceedance implies at least one of four signed sums exceeds \(2r\). Since their variances are at most \(a+b+2|c|\), the Gaussian Chernoff estimate gives
\[
\Pr\{|w_i\cdot Z|>r,\ |w_\ell\cdot Z|>r\}
\le4\exp\left(-\frac{2r^2}{a+b+2|c|}\right).
\tag{8}
\]
If the denominator vanishes, the event is empty. In particular, when both limiting variances equal \(a_*\) but the limiting rows are not parallel, this bound is \(o(q_r(a_*))\), by Cauchy–Schwarz strictness and (7).

## 4. Lower bound and the unique optimal variance shifts

Take any sequence \(r_j\to\infty\) and frames for which \(U_{r_j}(E_j)/q_{r_j}(a_*)\) is bounded above. This includes exact and asymptotically optimal frames by (6).

Every subsequential frame limit has \(a_i=a_*\). Otherwise some limiting variance is strictly larger than \(a_*\) by the fixed sum in (5), and its single marginal tail contradicts boundedness using (7). Moreover \(a_{ij}-a_*=O(r_j^{-2})\) for every \(i\): for \(a_{ij}\ge a_*\), the ratio in (7) has lower bound \(c\exp(c' r_j^2(a_{ij}-a_*))\), with fixed positive constants on a compact neighborhood of \(a_*\), and this ratio is at most the bounded normalized union. Negative deviations are then bounded using their zero sum. Thus (3) is bounded and \(\sum_i x_{ij}=0\).

After further subsequences let all \(x_{ij}\to x_i\) and frames converge. In the limit group the nonzero rows into parallel or antiparallel classes \(G\). Their sizes \(s_G\) are at most \(m\), because (5) along the unit direction \(u_G\) gives \(1\ge s_G a_*\). Let \(y_G=\max_{i\in G}x_i\), and choose one index per class realizing it. Apply the union lower bound from the first two Bonferroni terms to these chosen indices. Distinct-class pair overlaps are negligible by (8), so
\[
\liminf_j \frac{U_{r_j}(E_j)}{q_{r_j}(a_*)}\ge \sum_G e^{y_G}.
\tag{9}
\]
The weighted sum obeys \(\sum_G s_G y_G\ge \sum_i x_i=0\). Weighted arithmetic–geometric mean now gives
\[
\frac1n\sum_G e^{y_G}
=\sum_G \frac{s_G}{n}\frac{e^{y_G}}{s_G}
\ \ge\
\exp\left(\frac1n\sum_G s_G y_G-\frac1n\sum_G s_G\log s_G\right)
\ \ge\
\exp\left(-\frac1n\sum_G s_G\log s_G\right).
\tag{10}
\]

Among positive integer sizes bounded by \(m\) and summing to \(n\), the maximum of \(\sum s\log s\) occurs uniquely, up to ordering, at \(\mathcal P_*\). To see this, if two sizes \(a\le b<m\) exist, transfer one from \(a\) to \(b\), discarding a resulting zero. Because \(u\log u\) (with value zero at zero) is strictly convex on \([0,\infty)\), its integer increments increase strictly. Hence the objective increases strictly. Repetition terminates with at most one nonfull positive size, which must be \(t\) when \(t>0\). If \(m=1\), the partition is forced from the outset.

Combining (9)–(10) proves the lower coefficient \(n\lambda_*\). Equality is possible only if the class sizes are packed, \(\sum_G s_G y_G=0\), and \(e^{y_G}/s_G\) is constant on all classes. The sum of all \(x_i\) is zero, so the first equality also forces every \(x_i=y_G\) within its class. The second equality and the first then give
\[
x_i=y_G=\log(\lambda_* s_G).
\tag{11}
\]
In particular, every bounded optimizing sequence attaining the lower coefficient has exactly these limiting variance shifts on **every** convergent subsequence of frames: otherwise select a further convergent subsequence of the bounded shifts and contradict equality. A fixed uniform-diagonal frame with packed classes instead gives leading coefficient equal to the number of classes, strictly greater than \(n\lambda_*\) when the sizes are unequal, by the same strict weighted arithmetic–geometric mean.

## 5. Construction attaining the lower bound

Use the packed sizes \(s_G\in\mathcal P_*\), and let
\[
a_G(r)=a_*+\frac{2a_*^2}{r^2}\log(\lambda_* s_G).
\tag{12}
\]
They are positive for large \(r\), and \(\sum_G s_G a_G(r)=d\) exactly by the definition of \(\lambda_*\). If \(d\nmid n\), then \(m a_*<1\), giving uniform positive slack, and \(s_G a_G(r)<1\) for large \(r\). If \(d\mid n\), all sizes equal \(m=n/d\), \(\lambda_*=1/m\), all shifts vanish, and \(s_G a_G(r)=1\).

Apply real Schur–Horn to the weights \(c_G(r)=s_G a_G(r)\) to obtain a tight frame of rows \(z_G(r)\) in \(\mathbb R^d\) with \(|z_G(r)|^2=c_G(r)\). For each \(G\) put \(u_G=z_G/\sqrt{c_G(r)}\), and repeat the row \(\sqrt{a_G(r)}u_G\) exactly \(s_G\) times. The resulting \(n\) rows satisfy
\[
\sum_G s_G a_G(r)u_Gu_G^T=I_d.
\]
They therefore determine a valid \(d\)-section.

For any two different packed classes, their sizes sum to more than \(n/d\): two full classes have sum \(2m>n/d\) (since \(n/d<m+1\le2m\)), and a full plus a partial has sum at least \(m+1>n/d\). There are no two partial classes. Hence the directions \(u_G(r),u_H(r)\) cannot approach parallel or antiparallel as \(r\to\infty\), since in that limit the mass in their common direction would exceed one. Formally, take a convergent subsequence of all unit directions if this fails, and take the quadratic form of the displayed tight frame identity in the common limiting direction. This gives a contradiction. If there is only one class the assertion is vacuous.

Within each repeated class, the absolute exceedance events are exactly identical. Across distinct classes, (8) makes all pair overlaps negligible relative to \(q_r(a_*)\), uniformly for large \(r\). By the union bound and Bonferroni, (7), and (12), the missing mass of this frame is
\[
\sum_G q_r(a_G(r))+o(q_r(a_*))
=q_r(a_*)\left(\sum_G\lambda_* s_G+o(1)\right)
=q_r(a_*)\bigl(n\lambda_*+o(1)\bigr).
\]
Combined with the lower bound this proves (2).

## 6. Full sequence classification: the angular scale

It remains to prove (4) and sufficiency of the stated conditions. We give the needed elementary two-normal estimate, including the potentially singular case.

Let \(A_j,B_j\) be standardized real normal variables, each variance one, with correlation \(\rho_j\to1\) in \([0,1]\). Set thresholds \(u_j=r_j/\sqrt{a_{ij}}\) and \(v_j=r_j/\sqrt{a_{\ell j}}\); suppose both variances tend to \(a_*\) and their scaled shifts have the same limit. Then \(u_j,v_j\sim r_j/\sqrt{a_*}\) and \(u_j-v_j=o(1/r_j)\). Denote the standardized absolute exceedance events by \(\mathcal A_j,\mathcal B_j\). We claim
\[
\Pr(\mathcal A_j\triangle \mathcal B_j)=o(q_{r_j}(a_*))
\quad\Longleftrightarrow\quad r_j^2(1-\rho_j)\to0.
\tag{13}
\]
For necessity, pass to a subsequence where \(r_j\sqrt{1-\rho_j}\ge c>0\). Then \(\rho_j<1\) and the conditional law of \(B_j\) given \(A_j=z\) is \(N(\rho_j z,1-\rho_j^2)\). On \(u_j< z< u_j+1/r_j\), the difference \(v_j-\rho_j z\ge -(1+o(1))/r_j\), since \(\rho_j z\le z\). Dividing by the conditional standard deviation \(\sqrt{1-\rho_j^2}\ge c/r_j\) gives a uniform lower bound on the probability that \(B_j\le v_j\). Simultaneously the probability that \(B_j<-v_j\) tends uniformly to zero, since both \(\rho_j z\) and \(v_j\) grow like \(r_j/\sqrt{a_*}\), while the standard deviation tends to zero. The probability of \(u_j<A_j<u_j+1/r_j\) is bounded below by a positive constant times \(q_{r_j}(a_*)\), from (7) or direct density integration on this interval and bounded shifts. Consequently \(\Pr(\mathcal A_j\setminus\mathcal B_j)\ge c_0 q_{r_j}(a_*)\) for some \(c_0>0\). In fact the reverse directional difference has the same lower bound by interchanging the variables.

For sufficiency, fix \(\varepsilon>0\). In the strip \(u_j<A_j<u_j+\varepsilon/r_j\), the probability is at most \(C\varepsilon q_{r_j}(a_*)\) by the decreasing normal density and bounded shifts. On \(A_j\ge u_j+\varepsilon/r_j\), we have
\[
\rho_j A_j-v_j\ge \frac{\varepsilon}{2r_j}
\]
eventually: indeed \(u_j-v_j=o(1/r_j)\), \((1-\rho_j)u_j=o(1/r_j)\), and \(\rho_j\to1\). The conditional probability of \(B_j\le v_j\) is then bounded above by \(\Phi(-\varepsilon/[2r_j\sqrt{1-\rho_j^2}])\to0\) uniformly. If \(\rho_j=1\) use the deterministic conditional law instead. The negative exceedance is symmetric. This gives \(\limsup \Pr(\mathcal A_j\setminus\mathcal B_j)/q_{r_j}(a_*)\le C'\varepsilon\). Let \(\varepsilon\downarrow0\) and interchange variables to obtain (13).

For a sequence achieving the lower bound, the previous sections force the packed class sizes and shifts. Orient each limiting-class row by a fixed sign so all its limiting rows point in the same direction; this leaves all exceedance events unchanged. If (4) failed for a pair in a class along a further subsequence, (13) and its directional lower bound show that the union of the two exceedance events has missing mass at least \(q_{r_j}(a_*) (e^{y_G}+c_0+o(1))\). Include these two representatives in this class and a single representative in every other class. All cross-class intersections remain negligible by (8), including intersections with either of the two special representatives. The union therefore exceeds the proven leading optimum by a fixed positive amount, contradiction.

Conversely suppose all four stated conditions hold along every convergent subsequence of frames. Fix such a subsequence. Within each limiting class, (13) says that the union of that class equals any representative event up to \(o(q_{r_j}(a_*))\), by a finite union bound for differences. The representative probabilities have the exact ratio \(\lambda_* s_G\) by (7). Distinct-class pair overlaps are negligible by (8). Thus the normalized union along this subsequence converges to \(n\lambda_*\). Compactness of the frames implies convergence of the entire sequence: if it did not converge, select a violating subsequence and then a frame-convergent subsubsequence. This proves necessity and sufficiency as claimed.

## 7. Interpretation and boundary cases

For \(d\mid n\) the known exact BGMN upper bound on section measure gives \(C_{n,d}=d\), since all classes have size \(m=n/d\). For nondivisible \(d<n/2\), one needs unequal limiting class sizes. In particular the optimal variance at the larger classes is a little larger than \(a_*\), and at the smaller class a little smaller; equal diagonal alone does not minimize the tail prefactor. This variance imbalance is precisely of order \(r^{-2}\), and the weighted geometric mean in (1) is its exact cost. Condition (4) identifies a second, angular scale: rows within an optimal limiting group must approach alignment faster than \(1/r\) in angle. The conclusion does not say which among distinct admissible packed tight frames optimizes the smaller exponential terms.

When \(d>n/2\), every class size is one, \(C_{n,d}=n\), and (11) demands all variance shifts vanish. Thus the leading coefficient becomes trivial in that range, and a second-order analysis of pair overlaps is needed for the sharper extremal structure. The special case \(d=n/2\) is divisible and already covered by the exact BGMN theorem; no singular two-tail asymptotic with a fixed invertible pair covariance has been claimed there. Neither the constants implicit in this manuscript nor the limits are claimed uniformly for dimensions increasing with the radius.


## 8. Exact eventual clustering, beyond the leading asymptotic

**Theorem 2.** For every fixed \(1\le d<n\), there is a finite threshold \(R(n,d)\) such that every exact minimizer of \(U_r\), \(r\ge R(n,d)\), has precisely the following structure: partition the \(n\) coordinates into groups with size multiset \(\mathcal P_*\); within each group the projection-frame rows coincide up to signs, and between different groups they are nonparallel. In particular, the variances of all rows belonging to the same group are exactly equal, not merely equal asymptotically. The resulting reduced frame is a weighted tight frame on the number of groups. This theorem is not a classification of the remaining group directions or exact group variance values at finite radius.

In the divisible case the value itself was already known exactly by BGMN. For \(d>n/2\) the class sizes are all one and the statement becomes simply eventual absence of parallel rows (already following from Theorem 1). We concentrate on the nondivisible case \(2\le d<n/2\) where exact clustering is substantive.

The proof is a local collapse of each limiting class. Two features make the comparison effective: the union of the events of a class contains the exceedance event of its mean row exactly, and any spread gives a **linear** gain in union probability near an exposed portion of the mean-row event. The change in Gaussian probability needed to normalize the collapsed frame is only **quadratic** in that spread. Unlike a pair-intersection expansion, the proof does not differentiate the full union probability.

### 8.1. Setup and small parameters

If the theorem fails, let \(r_j\to\infty\) be radii with exact optimizing frames violating it. Pass to a convergent frame subsequence and use Theorem 1: limiting parallel classes \(G\) have their packed sizes \(s_G\), limiting row norm \(\sqrt{a_*}\), fixed distinct nonparallel directions between classes, equal scaled variance shifts within a class, and angular differences \(o(1/r_j)\) within classes. By flipping individual coordinate signs, we can choose the limiting rows in each class all pointing in the same direction. This preserves the objective and permits fixed such signs along the subsequence. Suppress \(j\) in the notation below.

Write \(\mu_G=s_G^{-1}\sum_{i\in G}w_i\) for the class mean, \(b_G=|\mu_G|\), \(u_G=\mu_G/b_G\), and \(e_i=w_i-\mu_G\). Let \(e_i^{\parallel}=\langle e_i,u_G\rangle\) denote its scalar component and \(e_i^\perp=e_i-e_i^\parallel u_G\). Define
\[
\delta=\max_i \bigl(r^2|e_i^\parallel|+r|e_i^\perp|\bigr),\qquad
D=\sum_i |e_i|^2.
\tag{14}
\]
Then \(\delta\to0\), and \(r^2 D\le n\delta^2\) for \(r\ge1\). Here are the component details. Within each class, after sign orientation, the pairwise row angle is \(o(1/r)\) by (4) and the elementary identity \(1-\cos\theta=2\sin^2(\theta/2)\). The row norm differences are \(o(1/r^2)\) by (3) and (11). Their vector differences are therefore \(o(1/r)\). Averaging gives all \(|e_i|=o(1/r)\) and \(b_G\to\sqrt{a_*}\). Moreover
\[
b_G^2=\frac1{s_G}\sum_{i\in G}|w_i|^2-\frac1{s_G}\sum_{i\in G}|e_i|^2
\]
and hence \(b_G^2-|w_i|^2=o(1/r^2)\). The identity \(2b_G e_i^\parallel=|w_i|^2-b_G^2-|e_i|^2\) now gives \(e_i^\parallel=o(1/r^2)\). This proves the assertion about \(\delta\). It also shows that each mean row has the same limiting variance shift (11) as its class members; in particular all \(q_r(b_G^2)/q_r(a_*)\) stay bounded above and below by fixed positive constants.

The unit directions \(u_G\) remain uniformly separated from parallel and antiparallel between distinct classes. More precisely, since the limiting \(b_G\)'s all equal \(\sqrt{a_*}\), there is \(\eta>0\) such that eventually
\[
|\mu_H\cdot u_G|/b_G\le 1-\eta\qquad(H\ne G).
\tag{15}
\]
All constants below may depend on this fixed subsequence's limiting frame and on \(n,d\); no uniformity as the dimensions grow or the limiting frame varies is needed.

Let \(U\subset\mathbb R^d\) be the union of the mean-row events \(\{|\mu_G\cdot z|>r\}\). Let \(W\) be the analogous union of all actual row events. Convexity of absolute value gives \(U\subset W\) exactly: if \(|\mu_G\cdot z|>r\), some member has \(|w_i\cdot z|>r\). Suppose \(\delta>0\) and choose \(i_0\) attaining it, in class \(G\). We show
\[
\Pr\{Z\in W\}\ \ge\ \Pr\{Z\in U\}+c\,q_r(a_*)\,\delta
\tag{16}
\]
for some fixed \(c>0\), eventually along our subsequence.

### 8.2. Linear gain from a split class on an isolated event patch

Abbreviate \(u=u_G,b=b_G\), and decompose the standard Gaussian vector as \(Z=Yu+T\), where \(Y\) is standard normal independent of the standard Gaussian \(T\) on \(u^\perp\). In dimension \(d=1\) interpret \(T=0\), though the only such case is divisible and no perpendicular variation is present.

The mean positive threshold is \(y_0=r/b\). At this threshold, the excess of row \(i\) over \(r\) is
\[
\ell_i(T)=\frac{r}{b}e_i^\parallel+\langle e_i^\perp,T\rangle,\qquad
L(T)=\max_{i\in G}\ell_i(T).
\]
Because the \(e_i\)'s sum to zero in the class, \(L(T)\ge0\). The coefficient \(b+e_i^\parallel\) is positive, bounded above by \(2b\), eventually. For every fixed \(T\), if \(L(T)>0\), every \(Y\) with
\[
y_0-\frac{L(T)}{2b}<Y<y_0
\tag{17}
\]
lies above the positive threshold of a row attaining the maximum \(\ell_i(T)\): its evaluation is \(r+\ell_i(T)+(b+e_i^\parallel)(Y-y_0)>r\). For \(L(T)=0\) take the interval empty.

Restrict \(T\) to \(|T|\le1\). Then \(0\le L(T)\le C\delta/r=o(1/r)\), uniformly. Thus the interval (17) consists of positive \(Y\) for large \(r\), and its points satisfy \(|\mu_G\cdot Z|<r\). For every other mean row,
\[
|\mu_H\cdot Z|
\le |\mu_H\cdot u|\,y_0+|\mu_H|\,|T|
\le (1-\eta)r+C<r,
\]
by (15). Hence all these points lie in \(W\setminus U\), not merely in the discrepancy of one class. On the interval, the standard normal density is at least \(\phi(y_0)\) because it is decreasing for positive arguments. Consequently
\[
\Pr\{Z\in W\setminus U\}\ge
\frac{\phi(y_0)}{2b}\mathbb E[L(T)\mathbf 1_{\{|T|\le1\}}].
\tag{18}
\]

For a finite list of real numbers summing to zero, its maximum is at least the absolute value of any listed number divided by the list length, since the negative of a chosen number is the sum of all the others. It follows that \(L(T)\ge |\ell_{i_0}(T)|/s_G\). On the bounded ball of \(T\), the expectation of the absolute value of a scalar affine functional \(\alpha+\beta\cdot T\), multiplied by the ball indicator, is bounded below by a positive constant times \(|\alpha|+|\beta|\). To verify this precisely, the expectation defines a norm on the finite-dimensional coefficient space: an affine function vanishing almost everywhere on the ball is identically zero, and the triangle inequality and homogeneity are immediate. Norm equivalence on a finite-dimensional Euclidean space gives the bound. For \(d=1\) this simply reads \(\mathbb E|\alpha|=|\alpha|\) with no \(\beta\) coordinate.

Therefore the expectation in (18) is at least
\[
c_1\bigl(r|e_{i_0}^\parallel|+|e_{i_0}^\perp|\bigr)=c_1\delta/r,
\]
since \(b\) is bounded away from zero and infinity. Finally (7), with the bounded mean-row variance shift, gives \(\phi(y_0)/r\ge c_2 q_r(a_*)\). This proves (16).

### 8.3. Collapse and Gaussian density perturbation: only a quadratic cost

Let \(A=\sum_G s_G\mu_G\mu_G^T\). The tight-frame identity and the classwise zero deviations give
\[
A=I_d-F,\qquad F=\sum_i e_i e_i^T\ge0,\qquad
0\le F\le D I_d.
\tag{19}
\]
For large \(r\), \(D<1/2\), so \(A\) is positive definite. Collapse each class to the repeated row \(\widetilde w_i=A^{-1/2}\mu_G\) (using column notation for the row vectors). Then \(\sum_i\widetilde w_i\widetilde w_i^T=I_d\) exactly, so this is a valid competing section. Its missing mass is
\[
\Pr\{ A^{-1/2}Z\in U\}.
\]
The random vector \(A^{-1/2}Z\) has density relative to the standard Gaussian density \(\phi_d(z)\) equal to
\[
(\det A)^{1/2}\exp\left(\tfrac12 z^TF z\right)\le e^{D |z|^2/2}.
\]
Since \(e^x-1\le xe^x\) for \(x\ge0\), the increase over the unnormalized mean-union probability is at most
\[
\Pr\{ A^{-1/2}Z\in U\}-\Pr\{Z\in U\}
\le \tfrac12D\int_U |z|^2 e^{D|z|^2/2}\phi_d(z)\,dz.
\tag{20}
\]

The integral is \(\le C r^2 q_r(a_*)\), uniformly along the subsequence. Here is a direct verification that also handles the unbounded tail of \(U\). By the union bound for the nonnegative integrand, sum over the finite set of mean rows. With \(Z=Yu_G+T\), the event is \(|Y|>r/b_G=:s\). Multiplying the Gaussian density by \(e^{D |Z|^2/2}\) gives \((1-D)^{-d/2}\) times the density of \(N(0,(1-D)^{-1}I_d)\). After rescaling to a standard Gaussian, the integral for this row is
\[
(1-D)^{-d/2-1}\mathbb E\left[(Y^2+|T|^2)\mathbf 1_{\{|Y|>\sqrt{1-D}\,s\}}\right].
\]
Independence gives \(\mathbb E|T|^2=d-1\). Direct integration by parts gives \(\mathbb E[Y^2\mathbf 1_{|Y|>v}]=2(v\phi(v)+\overline\Phi(v))\), which by Mills bounds is at most \(C(v^2+1) 2\overline\Phi(v)\) for \(v\ge1\). Our threshold \(v=\sqrt{1-D}\,r/b_G\) has \(v\asymp r\); moreover \(D r^2\le n\delta^2\to0\) and the variance of the mean row has bounded shift at scale \(r^{-2}\). By (7), \(2\overline\Phi(v)\le C q_r(a_*)\). The prefactor \((1-D)^{-d/2-1}\) is bounded. Summing proves the claimed integral bound.

Combining this with (20) and (14), our competing collapsed section has missing mass at most
\[
\Pr\{Z\in U\}+ C q_r(a_*)\,\delta^2.
\tag{21}
\]
By (16), for all sufficiently large indices with \(\delta>0\) this is strictly smaller than the exact optimizing missing mass, contradiction.

Thus eventually along the assumed counterexample sequence \(\delta=0\): every actual row equals its mean in its limiting class. Distinct means are still nonparallel by (15), and the class sizes are exactly packed. Undo the fixed coordinate signs. This contradicts the choice of the sequence and completes the proof of Theorem 2.

The proof identifies a strict event-probability improvement for every sufficiently small but nonzero within-class spread along any potentially optimizing sequence. It does not require regularity of the union boundary, differentiability of Gaussian probability as a function of the frame, or invertibility of all pair or triple marginals. The threshold is finite for each fixed \((n,d)\), by the compactness contradiction, but no explicit value or dimension-free threshold is obtained.


## 9. Verification and exact prior scope (January 2, 2027)

Independent cold mathematical reconstruction: discovery, comb and prior each checked both the original 17,902-byte leading asymptotic/sequence proof and the 28,494-byte exact clustering extension (HARD). The root independently reconstructed the integrated proof, including the conditional two-normal criterion, exact tight-frame construction, linear isolated event gain and the unbounded Gaussian tail density comparison (HARD). Source checks: actual BGMN author PDF, printed p. 508, Theorem 10, verified the bound and the express optimality for dimensions dividing n; Zvavitch actual author preprint and publication record verified the historical hyperplane discussion. Actual Eriksson December 14 and December 30 PDFs distinguish eventual hyperplane Gaussian optimum and Euclidean distortion respectively. The exact direct and two independent title/abstract statement-only catalog searches at 18:31 UTC covered WRS 14,045 and AIRR 5,413 records and found no matching weighted leading prefactor or eventual exact clustering; nearest unweighted large-p section and hyperplane papers differ. The own canonical repository tree at 665df2c6 was read completely for the relevant broad aliases: Geometry 7,911, Convex-Geometry 192, Analysis 4,285, Functional-Analysis 352, Harmonic 36, Mathematical-Physics 3,790, Statistics 120 and Probability 14,454 entries; the only adjacent Gaussian results are the two hyperplane parents and unrelated hypercube diagnostics. These are independent proof checks and scoped searches, not external refereeing. The final new scope is the nondivisible low-dimensional asymptotic prefactor, complete asymptotically optimal sequence criterion and exact eventual packed repeated-row clustering; no full finite-size weighted-frame optimization or uniform growing-dimension threshold is asserted.
