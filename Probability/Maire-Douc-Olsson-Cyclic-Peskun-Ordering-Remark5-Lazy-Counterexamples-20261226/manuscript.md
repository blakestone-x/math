# Deterministic cyclic Markov sampling: failure of phasewise Peskun ordering at every period at least three, even for strictly positive lazy kernels

**Internally audited mathematical manuscript, 26 December 2026.** Primary problem: Florian Maire, Randal Douc, Jimmy Olsson, *Comparison of asymptotic variances of inhomogeneous Markov chains with application to Markov chain Monte Carlo methods*, Annals of Statistics 42(4) (2014), 1483–1510, DOI 10.1214/14-AOS1209, arXiv:1307.3719, printed p.6 Remark 5. The source asks whether its two-phase variance comparison extends to more than two cyclically applied reversible kernels. We give an exact two-state counterexample, a stronger three-state strictly positive lazy counterexample, and a mechanism that works at every period m≥3. We then characterize local comparison for a single improved conductance in terms of two Poisson gradients, explicitly building on Andrieu’s 2016 prior derivative formula. No claim of first priority or external verification.

## 1. Statements

Let \(\mathcal X\) be a finite state space and \(\pi\) a strictly positive probability distribution. For an integer \(m\ge1\), let \((P_0,\ldots,P_{m-1})\) be strictly positive, \(\pi\)-reversible Markov transition kernels, with all indices interpreted modulo \(m\). Start at \(X_0\sim\pi\), and use transition \(P_i\) at times \(t\equiv i \pmod m\) from \(X_t\) to \(X_{t+1}\). For real \(f\), define the per-transition asymptotic variance
\[
 v_P(f)=\lim_{n\to\infty}\frac{1}{n}\operatorname{Var}\!\left(\sum_{t=0}^{n-1} f(X_t)\right).
 \tag{1}
\]
The limit exists in this positive finite setting (proved below). We say a comparison schedule \(Q\) improves \(P\) phasewise in Peskun order if \(Q_i(x,y)\ge P_i(x,y)\) for every \(x\ne y\) and every phase \(i\), all kernels having the same invariant law \(\pi\). This implies covariance order \(\langle f,Q_i f\rangle_\pi\le\langle f,P_i f\rangle_\pi\). The source Theorem 4 states that for \(m=2\) the latter more general order guarantees \(v_Q(f)\le v_P(f)\), under appropriate summable covariances. Remark 5 explicitly asks for extension beyond two kernels. Our examples satisfy its strongest natural finite-state analogue, including absolute summability at **each** phase.

**Theorem 1.** For \(m=3\), there exist two-state strictly positive symmetric transition schedules (common uniform \(\pi\)) with only one phase improved in Peskun order, but \(v_Q(f)>v_P(f)\). In fact the variance ratio of the improved chain to the original can be arbitrarily large. For every \(m\ge3\) a two-state strictly positive counterexample exists.

**Theorem 2.** For every \(m\ge3\), the same failure is possible on just three states even with every kernel strictly positive and strictly lazy (every diagonal entry \(>1/2\)). In particular every individual kernel then has nonnegative spectrum. At \(m=3\) an explicit rational example is
\[
\begin{split}
 A&=\begin{pmatrix}4/5&1/10&1/10\\1/10&4/5&1/10\\1/10&1/10&4/5\end{pmatrix},\\
 B&=\begin{pmatrix}3/4&1/20&1/5\\1/20&9/10&1/20\\1/5&1/20&3/4\end{pmatrix},\\
 C&=\begin{pmatrix}11/15&2/15&2/15\\2/15&11/15&2/15\\2/15&2/15&11/15\end{pmatrix},\\
 A'&=A-\tfrac1{20} ee^\top,\qquad e=(1,-1,0)^\top .
\end{split}
 \tag{2}
\]
With \(P=(A,B,C)\), \(Q=(A',B,C)\), \(\pi=(1/3,1/3,1/3)\) and \(f=(19,12,-31)^\top\), one has \(v_Q(f)>v_P(f)\). Both schedules have three distinct kernels and the only improvement is the strictly increased conductance between states 1 and 2 at the first phase. For all \(m>3\) the example may be chosen with all \(m\) kernels pairwise distinct in each schedule.

**Theorem 3 (exact local criterion).** Write \(H=\{g:\sum_x\pi(x)g(x)=0\}\). On \(H^m\) define the cyclic operator \(T\) by
\[
 (Tg)_i=P_i g_{i+1}.
\]
Let \(F=(f,\ldots,f)\) for any \(f\in H\), \(G=(I-T)^{-1}\), and \(g=GF,\ h=G^*F\) (adjoint for the stationary inner product defined below). If one increases the reversible conductance on any fixed distinct states \(x,y\) at phase \(j\) by \(\delta\), without changing other off-diagonal conductances, the exact derivative at \(\delta=0\) is
\[
 \left.\frac{d}{d\delta}v_{P(\delta)}(f)\right|_{\delta=0}
 =-\frac{2}{m}(h_j(x)-h_j(y))(g_{j+1}(x)-g_{j+1}(y)).
 \tag{3}
\]
Thus local improvement never increases variance for any real observable iff the two linear forms in \(f\in H\) occurring in (3) are positive scalar multiples of each other or one is identically zero. The sign of the variance change for a **finite** increase of this one conductance, along any connected interval retaining strictly positive reversible kernels, equals the sign of the derivative (or is zero throughout). This explains why requiring every phase kernel to be reversible or lazy does not by itself impose the relevant alignment. Equations (3) and its exact finite update do not require kernels at different phases to commute.

## 2. General variance and exact conductance update

Center \(f\) without changing (1). On \(H\) each \(P_i\) has operator norm strictly less than one: reversibility is self-adjointness in \(L^2(\pi)\), eigenvalues are real, and positivity implies eigenvalue 1 simple and all other eigenvalues have absolute value strictly below 1. (Equivalently apply the strict finite Perron–Frobenius theorem.) With finitely many kernels, set \(\rho=\max_i\|P_i|_H\|<1\). Since the starting law is \(\pi\), every \(X_t\) is \(\pi\)-distributed and conditional transitions give
\[
 \operatorname{Cov}(f(X_t),f(X_{t+k}))=
 \langle f,P_{t\bmod m}P_{(t+1)\bmod m}\cdots P_{(t+k-1)\bmod m} f\rangle_\pi.
 \tag{4}
\]
In particular absolute values are ≤\(\|f\|_\pi^2\rho^k\) uniformly in the starting phase. This directly proves all phase summability assumptions of the source generalization. Expanding the finite variance in (1), grouping by lag, dividing by \(n\), using equal limiting frequency \(1/m\) of every phase at each fixed lag and dominated convergence from the geometric bound, proves
\[
 v_P(f)=\|f\|_\pi^2+\frac2m\sum_{i=0}^{m-1}\sum_{k=1}^\infty
 \langle f,P_i\cdots P_{i+k-1} f\rangle_\pi.
 \tag{5}
\]
In particular (1) is independent of initial phase (with \(X_0\sim\pi\)). There is no need to assume the phase-augmented chain aperiodic on its whole space.

Give \(H^m\) the inner product \(\langle u,v\rangle_\mu=m^{-1}\sum_i\langle u_i,v_i\rangle_\pi\), where \(\mu\) is the product of uniform phase and target law. The phase-shift operator \(T\) above maps \(H^m\) to itself and has norm at most \(\rho<1\). Its adjoint satisfies \((T^*h)_i=P_{i-1}h_{i-1}\) because each kernel is self-adjoint. The inverse \(G=\sum_{k\ge0}T^k\) exists, and (5) becomes
\[
 v_P(f)=2\langle F,GF\rangle_\mu-\|F\|_\mu^2,
 \quad g_i=f+P_i g_{i+1},\quad h_i=f+P_{i-1}h_{i-1}.
 \tag{6}
\]
Here \(g,h\) are uniquely defined vector functions centered at each phase. This is the cyclic Poisson representation and also follows by augmenting the chain with phase; we use precisely its centered subspace to avoid eigenvalues corresponding to deterministic phase motion.

Let \(d\in H\) be the function \(d(x)=1/\pi(x)\), \(d(y)=-1/\pi(y)\), \(d(z)=0\) otherwise. Then \(\langle d,u\rangle_\pi=u(x)-u(y)\). Increasing reversible conductance \(\pi(x)P_j(x,y)=\pi(y)P_j(y,x)\) by \(\delta\) replaces \(P_j\) by
\[
 P_j(\delta)=P_j-\delta\, d\langle d,\cdot\rangle_\pi.
 \tag{7}
\]
Indeed this adds \(\delta/\pi(x)\) and \(\delta/\pi(y)\) to the reciprocal off-diagonal entries and subtracts those amounts from corresponding diagonals; row sums and reversibility are preserved. It is a strict Peskun improvement for \(\delta>0\). For sufficiently small \(|\delta|\) all entries stay positive; a larger admissible \(\delta\) below will be explicitly checked.

Define \(U\in H^m\) supported at phase \(j\) with value \(d\), and linear functional \(V\) on \(H^m\) by \(Vw=\langle d,w_{j+1}\rangle_\pi\). Then \(T(\delta)=T-\delta U V\). Let \(D=VGU\). One has exactly
\[
 G(\delta)=G-\frac{\delta GU V G}{1+\delta D}.
 \tag{8}
\]
To verify this, multiply the right side by \(I-T+\delta UV\), canceling the two terms proportional to \(UVG\); the remaining term is the identity. The scalar denominator cannot vanish at a parameter where \(I-T(\delta)\) is invertible: if \(1+\delta D=0\), then \((I-T+\delta UV)GU=(1+\delta D)U=0\) with \(GU\ne0\). It starts at 1 and remains positive on any connected interval of admissible strictly positive kernels, by continuity and invertibility established above.

Using \(h=G^*F\), the inner product \(\langle F,GU\rangle_\mu=\langle h,U\rangle_\mu=m^{-1}\langle h_j,d\rangle_\pi\) and \(VGF=\langle d,g_{j+1}\rangle_\pi\), (6) and (8) yield
\[
 v_{P(\delta)}(f)-v_P(f)
 =-\frac{2\delta}{m(1+\delta D)}
   \langle d,h_j\rangle_\pi\langle d,g_{j+1}\rangle_\pi .
 \tag{9}
\]
This proves (3), as well as the finite sign assertion for every \(\delta>0\) in the admissible interval. If one of the two forms in (3) is zero the conclusion is invariant. Otherwise two real linear forms \(L_1,L_2\) satisfy \(L_1(f)L_2(f)\ge0\) for all \(f\) exactly if \(L_2=cL_1\) for some \(c>0\): if independent, the linear map \(f\mapsto(L_1,L_2)\) is surjective onto \(\mathbb R^2\), yielding (1,−1); if dependent, the sign forces the stated scalar. This proves the exact local criterion. For the case of uniform \(\pi\) on \(N\) states, it is sometimes convenient to use the Euclidean vector \(e=e_x-e_y\) and the update \(P_j'=P_j-\eta ee^\top\) for an off-diagonal increment \(\eta\). This corresponds to \(\delta=\eta/N\) in (7); equivalently (9) becomes
\[
 v_{P'}(f)-v_P(f)=
 -\frac{2\eta (e^\top h_j)(e^\top g_{j+1})}
 {mN(1+\eta D_e)},\quad D_e=e^\top G_{j+1,j}e,
 \tag{10}
\]
where \(G_{j+1,j}\) is the indicated block of \(G\). The update can be derived directly by (8) using unweighted \(U,V\) and inner product \(1/(mN)\) times the full Euclidean dot product.

## 3. Minimal-state counterexample and arbitrary periods

On \(\{-1,1\}\) with uniform \(\pi\), put
\[
 K(a)=\frac12\begin{pmatrix}1+a&1-a\\1-a&1+a\end{pmatrix},
 \qquad -1<a<1.
\]
Its nonconstant eigenvector \(f=(-1,1)\) has eigenvalue \(a\) and variance one. Decreasing \(a\) strictly improves its off-diagonals. For three-phase eigenvalue schedule \((a,b,c)\), formula (5) is scalar. For lags \(3k+1,3k+2,3k+3\) the phase-average product of eigenvalues is respectively \((abc)^k(a+b+c)/3\), \((abc)^k(ab+bc+ca)/3\), and \((abc)^{k+1}\). Thus
\[
 v(a,b,c)=1+\frac{2(a+b+c+ab+bc+ca+3abc)}{3(1-abc)}.
 \tag{11}
\]
Differentiating in \(a\) gives
\[
 \frac{\partial v}{\partial a}
 =\frac{2(1+b+bc)(1+c+bc)}{3(1-abc)^2}.
 \tag{12}
\]
For \(b=-3/4,\ c=3/4\), the product in the numerator is strictly negative. Take original \(a=1/2\), improved \(a'=0\). Exact values are
\[
 v(1/2,-3/4,3/4)=65/123,\qquad v(0,-3/4,3/4)=5/8,
\]
and \(5/8>65/123\). Both schedules consist of three distinct strictly positive reversible kernels and replace only one by the better Peskun kernel. This is already a complete affirmative counterexample to the possibility of extending the source comparison; negative eigenvalues are not forbidden by its assumptions.

The ratio is unbounded, even maintaining positivity: take \(a=c=1-t,\ b=-1+t\), \(t\downarrow0\), improve \(a\) to zero. Formula (11) is continuous at the limiting \((1,-1,1)\), where \(abc=-1\), and gives \(v\to0\) (the original numerator tends to \(-3\), denominator \(1-abc\to2\)). The improved variance at \((0,-1,1)\) tends to \(1/3\). For each positive \(t\) the original variance is strictly positive: in (6), put \(F=(I-T)g\) to obtain \(v=\|g\|_\mu^2-\|Tg\|_\mu^2>0\) since \(\|T\|<1\), \(g\ne0\). Hence ratio tends to infinity. If pairwise distinct phase kernels are desired also in this family, replace the last eigenvalue by \(c=1-2t\), for small \(t>0\): limits unchanged, all three different.

For any \(m\ge4\), use scalar schedule \((a,b,c,0,\ldots,0)\) with \(a=1/2,b=-3/4,c=3/4\), and perturb \(a\) downwards slightly. Because the product of all eigenvalues is zero, the two scalar cyclic Poisson factors in (6) at phases next to \(a\) reduce to \(1+b+bc<0\) (forward, since later factors contain zero) and 1 (backward, since the previous phase is zero). With \(f=(-1,1)\) they multiply the same nonzero \(f\); the edge differences in (3) therefore have opposite signs, so the strict Peskun improvement increases variance. In fact (9) proves the same sign for any admissible finite positive conductance change. This proves the two-state statement for every period. Repeated zero eigenvalues may be perturbed to distinct sufficiently small rationals by continuity, preserving strict sign.

## 4. Exact strictly lazy three-state example

Use matrices (2). Each is symmetric stochastic with all entries positive. The diagonals of \(A,B,C\) are all >1/2, and \(A'\) only lowers the first two diagonals of \(A\) by \(1/20\) (to \(3/4\)) while raising the off-diagonal pair by the same increment. Thus every kernel is strictly lazy in both schedules and \(Q\) is strictly better at one conductance, identical elsewhere. A lazy stochastic matrix of the form \((I+R)/2\) with \(R=2P-I\) stochastic reversible has spectrum in [0,1]; here \(R\) is also strictly positive and spectra on \(H\) lie strictly in (0,1). The source summability conditions hold by (4).

For the **unperturbed** schedule \(P=(A,B,C)\), let \(J\) be the \(3\times3\) matrix with every entry \(1/3\). On the centered subspace, \(A=7I/10\), \(C=3I/5\), because the full matrices are \(0.7I+0.3J\) and \(0.6I+0.4J\). The remaining matrix \(B\) has independent orthogonal eigenvectors
\[
 u=(1,0,-1)^\top,\quad v=(1,-2,1)^\top,\quad
 Bu=(11/20)u,\quad Bv=(17/20)v.
\]
All three baseline matrices commute. Their restrictions to each eigenmode are scalar schedules \((a,b,c)\), with \(a=7/10,\ c=3/5,\ b=11/20\) or \(17/20\). Solve the cyclic Poisson equations (6) on that mode:
\[
 g_1=\frac{1+b+bc}{1-abc} f,\qquad
 h_0=\frac{1+c+cb}{1-abc} f.
 \tag{13}
\]
Here the factors multiply only the corresponding component of \(f\). Formula follows directly by substituting two neighboring equations into the third. For \(b=11/20\) the forward/backward factors are \(1880/769,1930/769\); for \(b=17/20\) they are \(2360/643,2110/643\).

Take \(f=25u-6v=(19,12,-31)^\top\) and \(e=(1,-1,0)^\top\), so \(e^\top u=1,\ e^\top v=3\). Hence the forward and backward edge gradients (Euclidean) in (10), for the improved phase \(j=0\), are
\[
 e^\top g_1=47000/769-42480/643=-2446120/494467<0,
\]
\[
 e^\top h_0=48250/769-37980/643=1818130/494467>0.
\]
The necessary denominator in (10) is positive by the general argument, since all matrices between \(A\) and \(A'\) retain strict positive entries. It can also be checked explicitly: in the baseline the block \(G_{1,0}\) is \(BC(I-BCA)^{-1}\), from paths of lengths 2 modulo 3. Orthogonal projection weights \((e^\top u)^2/\|u\|^2=1/2\), \((e^\top v)^2/\|v\|^2=3/2\) give
\[
 D_e=\tfrac12\,\frac{330}{769}+\tfrac32\,\frac{510}{643}>0.
\]
With \(\eta=1/20,\ m=N=3\), (10) is an explicit positive rational variance difference
\[
 \frac{2(1/20)(2446120)(1818130)}
 {9(494467)^2\{1+(1/20)[165/769+765/643]\}}>0.
\]
This is a certified finite counterexample, not just a derivative or numerical search. No individual negative eigenvalue or weak mixing is necessary to violate the conjectured comparison.

## 5. Strictly lazy failure at every cycle length

Fix \(m\ge3\). On the same three states use baseline schedule \((A,B,C,\ldots,C)\) with \(m-2\) occurrences of \(C\), where \(A,B,C\) are exactly the previous matrices. Write \(a=7/10,\ q=3/5\), retain the two eigenvalues \(b_1=11/20,\ b_2=17/20\) of \(B\) on \(H\). On each centered eigenmode, the forward solution at phase 1 and backward solution at phase 0 from (6) are scalar factors
\[
 F(b)=\frac{1+b S}{1-a b q^{m-2}},\qquad
 H(b)=\frac{S+bq^{m-2}}{1-a b q^{m-2}},\qquad
 S=1+q+\cdots+q^{m-2}.
 \tag{14}
\]
Indeed, iterating a full cycle of the first recurrence from phase 1 encounters \(B\) then \(m-2\) occurrences of \(C\) before \(A\), producing forward numerator \(1+b+bq+\cdots+bq^{m-2}\). Iterating the second recurrence from phase 0 first encounters \(m-2\) occurrences of \(C\) then \(B\) before \(A\), producing backward numerator \(1+q+\cdots+q^{m-2}+bq^{m-2}\).

All factors in (14) are positive. Their ratio is
\[
 R(b)=\frac{1+bS}{S+bq^{m-2}},\qquad
 R'(b)=\frac{S^2-q^{m-2}}{(S+bq^{m-2})^2}>0,
\]
as \(S>1\) and \(q^{m-2}<1\). Consequently
\[
 \frac{F(b_1)}{F(b_2)}< \frac{H(b_1)}{H(b_2)}
\]
by cross multiplication of positive numbers. Choose any rational \(t\) strictly between these ratios, for example their arithmetic mean (all rational). Using the same \(e,u,v\) as before, let \(f=u-(t/3)v\); then
\[
 e^\top g_1=F(b_1)-tF(b_2)<0,\qquad
 e^\top h_0=H(b_1)-tH(b_2)>0.
\]
The exact same finite edge improvement \(A'=A-\tfrac1{20}ee^\top\) yields positive variance difference by (10), retaining strict laziness and positivity. Multiplicity of repeated C kernels is not needed: since there is a strict inequality and the centered inverses depend continuously on matrix entries, choose pairwise distinct rational \(q_i\in(0,1)\) sufficiently close to \(q\), replacing each repeated \(C\) by \(q_i I+(1-q_i)J\) in both schedules. The matrices remain strictly positive and strictly lazy for \(q_i\) close enough to 3/5, and all are distinct from \(A,B,A'\) and one another after avoiding finitely many choices. Strict variance inequality persists. This completes the entire-period assertion of Theorem 2.

## 6. Positive comparison regime and interpretation

For a positive comparison result, suppose all \(2m\) kernels in a pair of schedules commute jointly on the centered subspace and all have nonnegative spectra there. Since they are self-adjoint finite-dimensional operators they have a common orthonormal eigenbasis. Phasewise covariance order says that the corresponding scalar eigenvalue is not increased on any mode at any phase. On each mode, fixed-lag covariance in (4) is its squared observable coefficient times a product of nonnegative scalar eigenvalues. That product cannot increase under coordinatewise decreases. Summing lags and averaging phases in (5), permitted by the common geometric contraction bound, proves \(v_Q(f)\le v_P(f)\) for all \(f\). Thus joint commuting and nonnegative spectra suffice in all periods. Our strictly lazy example starts from a commuting baseline but its improved first kernel does not generally commute with \(B\); commutation of baseline alone is not enough. The two-state example has joint commutation but a negative eigenvalue, so nonnegative spectra alone also cannot simply be dropped from this sufficient combination. These are sufficient conditions, not a global classification of all possible variance-order pairs.

The actual local obstruction (3) is a mismatch between gradients of future and reversed-time Poisson solutions. A conductance increase improves the individual reversible kernel, but can make the two phase-specific gradients opposite, increasing the time-average variance. With a single homogeneous kernel they are the same gradient; for exactly two phases the reversed cycle agrees with the forward cycle under swapping phases, restoring their alignment. The source's two-phase comparison is not contradicted.

## 7. Primary and prior-art placement

- Christophe Andrieu, *On random- and systematic-scan samplers*, Biometrika 103(3) (2016), [author manuscript](https://research-information.bris.ac.uk/ws/portalfiles/portal/72476341/novice_final.pdf), Lemma 3 and Remark 1 (printed pp.7–8), already derive the arbitrary-cycle resolvent derivative and its single-phase forward/backward product, and identify the positive palindromic case. Thus equation (3) is a direct finite-state rank-one specialization of this prior derivative, not a new derivative mechanism. The distinct contributions proposed here are the explicit counterexamples for every period (including lazy kernels), finite rank-one update with sign persistence, and the exact local all-observable alignment criterion. The 2016 Remark 1 leaves the general comparison issue difficult, rather than giving our counterexample.

- Maire–Douc–Olsson, arXiv:1307.3719, direct PDF printed pp4–6 Definition3 covariance order, A1 phasewise reversibility and covariance ordering, Theorem4 summability condition and inequality, Remark5 explicitly leaves m>2 unresolved. Source equation (7) uses exactly per-transition variance (1). Every example above satisfies all natural extensions of its hypotheses, with stronger off-diagonal order and absolute lag summability. Source Remark6 and Remark19 already give different counterexamples (failure of a sufficient covariance-summability criterion to be necessary, and block/subsampled ordering respectively); they do not give cyclic m>2 counterexamples to the full average.
- Christophe Andrieu and Samuel Livingstone, *Peskun–Tierney ordering for Markovian Monte Carlo: beyond the reversible scenario*, Annals of Statistics (2021), direct manuscript https://research-information.bris.ac.uk/ws/portalfiles/portal/248633585/AOS1907_040R2A0.pdf, §3.1 Thm3 recovers/generalizes the two-cycle theorem using a modified reversibility and augmented time phase; its discussion printed p9–10 explicitly mentions difficulty in extending to m≥3. We credit phase augmentation and resolvent framework as prior, and do not claim these methods independently new. Standard homogeneous Peskun–Tierney ordering and resolvent differentiation likewise predate this work.
- Conventional indexed searches 26 December 2026 for Maire–Douc–Olsson Remark5, more than two cyclic Markov kernels, three-kernel Peskun counterexamples, m-cycles asymptotic variance ordering, and exact names in indexed WRS/AI Proof Watch results returned the primary source and adjacent works, but no matching two-state or lazy counterexample to the full-time deterministic-cycle question. Exact internal repository search 1307.3719 returned no result. Direct archive-level priority gate not performed by this worker, remains pending separate permitted review. There is no claim of settled originality or priority.
- This note concerns finite, strictly positive reversible kernels and deterministic cyclic phase schedules, with full-time averages started in common stationary marginal law. It is not a statement against random-scan mixtures, not a comparison of block-only samples, and not a claim that speeding every application of one kernel harms all observables. It establishes counterexamples under stronger assumptions than the source requires and an exact local conductance update in the finite setting. No empirical MCMC speedup or external submission claimed.
