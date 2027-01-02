# Complete boundary asymptotics and exponentially moving priors in binary quantum Chernoff testing

## Abstract and exact source scope

Nuradha, Bhalerao, Hirche, Wilde and Xu [1], arXiv:2611.30038v1 (23 November 2026), established an exponentially accurate comparison of the binary quantum testing error with a harmonic overlap for noncommuting states at an interior Chernoff tilt. They obtained the precise nonlattice prefactor and higher-order expansions under quantitative nonlattice assumptions, and state the leading lattice term in Example 4.29. Section 5 of their manuscript explicitly leaves boundary-minimizer and further lattice asymptotics as directions for future work. We use their exact harmonic comparison as an antecedent, together with classical local limits and the quantum second-order Stein theorem, to give a complete leading asymptotic phase diagram for all finite-dimensional state pairs, including singular states, endpoint minimizers, constant log-likelihood laws and exponentially changing prior odds. At a nondegenerate endpoint the entire central-limit crossover is determined, including the half-prefactor at a fixed-prior critical endpoint. The proof works even when the endpoint commutator gap vanishes: a support reduction and a second-order quantum Stein test replace the unavailable interior estimate. We also derive the all-orders lattice expansion with explicitly computable periodic coefficients for bounded offsets at every interior tilt. The fixed-prior interior leading law, the pure-pair example, and the leading lattice formula of [1] are credited, not claimed as new. No multiple-hypothesis or general higher-order nonlattice theorem beyond [1] is asserted.

## 1. Definitions and the precise phase diagram

Let \(\rho,\sigma\) be two density matrices on an arbitrary finite-dimensional complex Hilbert space. For positive operators \(A,B\) put
\[
 m(A,B)=\frac{\operatorname{tr}A+\operatorname{tr}B-\|A-B\|_1}{2},\qquad
 M_n(t)=m(\rho^{\otimes n},t\,\sigma^{\otimes n}),\quad t>0.
\tag{1}
\]
The minimum probability of error for hypotheses \(\rho^{\otimes n}\), \(\sigma^{\otimes n}\) with priors \(p,1-p\) is \(P_{e,n}^*(p)=p M_n((1-p)/p)\), by the Helstrom formula. Thus it suffices to study \(M_n(t_n)\) for arbitrary positive prior odds \(t_n\); the physical probability is obtained with \(p_n=1/(1+t_n)\) exactly, even for exponentially changing odds.

Write the spectral decompositions in orthonormal eigenbases as \(\rho=\sum_i r_i|u_i\rangle\langle u_i|\), \(\sigma=\sum_j s_j|v_j\rangle\langle v_j|\), allowing zero eigenvalues. Let
\[
 {\cal J}=\{(i,j):r_i s_j|\langle u_i,v_j\rangle|^2>0\},\quad
 p_{ij}=r_i|\langle u_i,v_j\rangle|^2,\quad q_{ij}=s_j|\langle u_i,v_j\rangle|^2,\quad
 Z(i,j)=\ln(r_i/s_j).
\tag{2}
\]
These are the common-support part of the Nussbaum–Szkoła distributions. Their masses outside \({\cal J}\) do not contribute to the harmonic overlap or to the powers used below. The laws are independent of arbitrary choices of orthonormal basis inside repeated eigenspaces after grouping the identical pairs of eigenvalues.

If \({\cal J}\) is empty, then \(\operatorname{tr}\rho\sigma=0\), the positive supports are orthogonal, and \(M_n(t)=0\) identically. We thereafter assume \({\cal J}\ne\varnothing\). Define, with ordinary real natural logarithms throughout,
\[
 C(\alpha)=\sum_{{\cal J}}p_{ij}^{\alpha}q_{ij}^{1-\alpha},\qquad
 \Lambda(\alpha)=\ln C(\alpha),\qquad
 {\mathbb P}_{\alpha}(i,j)=p_{ij}^{\alpha}q_{ij}^{1-\alpha}/C(\alpha).
\tag{3}
\]
This definition is meaningful for every real \(\alpha\), using only the common-support indices. On \(0<\alpha<1\), \(C(\alpha)=\operatorname{tr}\rho^\alpha\sigma^{1-\alpha}\). The endpoints are interpreted by continuity, or by zeroth powers equal to support projectors:
\[
 C_0=C(0)=\operatorname{tr}(P_\rho\sigma),\qquad
 C_1=C(1)=\operatorname{tr}(\rho P_\sigma),
\tag{4}
\]
where \(P_\rho,P_\sigma\) are the orthogonal support projections. In particular \(0<C_0,C_1\leq1\).

Let
\[
 \mu_\alpha={\mathbb E}_{\alpha} Z=\Lambda'(\alpha),\qquad
 V_\alpha=\operatorname{Var}_{\alpha}(Z)=\Lambda''(\alpha).
\tag{5}
\]
Either \(Z\) is constant on \({\cal J}\), in which case all \(V_\alpha=0\), or it is nonconstant, in which case every \(V_\alpha>0\). This follows because all common-support probabilities in (3) are strictly positive for each finite \(\alpha\). In the nonconstant case \(\mu_\alpha\) is strictly increasing and we write \(\mu_0<\mu_1\) for the two endpoint slopes.

For \(0<\alpha<1\) let
\[
 g_\alpha(u)=\frac{e^{(1-\alpha)u}}{1+e^u},\qquad
 h_\alpha(u)=\min\{e^{(1-\alpha)u},e^{-\alpha u}\}.
\tag{6}
\]
The first is the harmonic kernel of [1, Eq. (4.105)], the second is the classical minimum kernel of [1, Example 4.27]. Put \(k_\alpha=g_\alpha\) if \([\rho,\sigma]\ne0\), and \(k_\alpha=h_\alpha\) if \([\rho,\sigma]=0\). Both are continuous, strictly positive, exponentially decaying at both ends, and
\[
 \int_{\mathbb R} g_\alpha(u)\,du=\frac{\pi}{\sin(\pi\alpha)},\qquad
 \int_{\mathbb R} h_\alpha(u)\,du=\frac{1}{\alpha(1-\alpha)} .
\tag{7}
\]
The first is the elementary beta integral under \(y=e^u\) and the second follows by integrating the two exponentials on their respective half-lines.

Write \(\mathcal N(a)=\frac1{\sqrt{2\pi}}\int_{-\infty}^a e^{-x^2/2}\,dx\).

**Theorem 1 (complete leading phase, including exponentially moving priors).** Assume first that the log-likelihood variable \(Z\) in (2) is nonconstant. Let \(x_n=\ln t_n\) be any deterministic sequence.

(i) If \(x_n/n\longrightarrow\beta<\mu_0\), then
\[
 M_n(t_n)\sim t_n C_0^n .
\tag{8}
\]
If \(x_n/n\longrightarrow\beta>\mu_1\), then \(M_n(t_n)\sim C_1^n\).

(ii) At the two endpoint transition scales, for any fixed real \(z\),
\[
\begin{split}
 x_n=n\mu_0+\sqrt n\,z+o(\sqrt n)&\quad\Longrightarrow\quad
 \frac{M_n(t_n)}{t_n C_0^n}\longrightarrow\mathcal N(-z/\sqrt{V_0}),\\
 x_n=n\mu_1+\sqrt n\,z+o(\sqrt n)&\quad\Longrightarrow\quad
 \frac{M_n(t_n)}{C_1^n}\longrightarrow\mathcal N(z/\sqrt{V_1}).
\end{split}
\tag{9}
\]
There is no commutation, invertibility, or nonlattice assumption in (8) or (9). More strongly, the two normalized errors in (9) obey a Gaussian-CDF comparison with uniform absolute error \(O((1+\ln n)/\sqrt n)\) for all \(x=\ln t\) at each \(n\); the explicit form and sharper gap case are in (9a) below.

(iii) Let \(\mu_0<\beta<\mu_1\) and \(x_n=n\beta+\sqrt n\,z+o(\sqrt n)\), \(z\in\mathbb R\). There is a unique \(\alpha\in(0,1)\) with \(\mu_\alpha=\beta\). If \(Z\) is nonlattice, then
\[
 M_n(t_n)\sim
 \frac{t_n^{1-\alpha} C(\alpha)^n}{\sqrt{2\pi n V_\alpha}}
          e^{-z^2/(2V_\alpha)}
          \int_{\mathbb R} k_\alpha(u)\,du .
\tag{10}
\]
If \(Z\) has maximal lattice span \(d>0\), write its support in \(a+d\mathbb Z\), set
\[
 \theta_n=(na-x_n)\pmod d,\quad0\leq\theta_n<d,\qquad
 {\cal K}_{\alpha,d}(\theta)=d\sum_{k\in\mathbb Z} k_\alpha(\theta+kd).
\tag{11}
\]
Then
\[
 M_n(t_n)\sim
 \frac{t_n^{1-\alpha} C(\alpha)^n}{\sqrt{2\pi n V_\alpha}}
       e^{-z^2/(2V_\alpha)}{\cal K}_{\alpha,d}(\theta_n).
\tag{12}
\]
The symbol \(\sim\) in (12) is a relative asymptotic to the displayed, generally oscillatory, positive sequence. The sum in (11) converges uniformly in phase, is continuous and strictly positive, and is bounded above and bounded away from zero on one period.

(iv) If instead \(Z\) is constant, say \(Z\equiv c\), define
\[
 \delta_n=x_n-nc,\qquad C_1=e^c C_0.
\tag{13}
\]
For commuting states the exact formula for every \(n,t_n\) is
\[
 M_n(t_n)=C_1^n\min(1,e^{\delta_n}).
\tag{14}
\]
For noncommuting states there is a constant \(\eta\in[0,1)\) depending only on the pair such that
\[
 M_n(t_n)=C_1^n\frac{e^{\delta_n}}{1+e^{\delta_n}}
                       [1+O(\eta^n)],
\tag{15}
\]
with the relative bound uniform over all \(t_n>0\). The multiplicative error is nonnegative. Orthogonal-support states were already handled.

All quantities in these formulas are determined from the finite spectral data of the two states. The statements include fixed priors, constant proportions, moderate shifts of order \(\sqrt n\) about any fixed prior exponent \(\beta\), Gibbs/thermal lattice examples, pure-state examples, arbitrary spectral degeneracies and singular supports. We do not assert a uniform relative asymptotic for arbitrary intermediate scales \(x_n-n\beta\) larger than \(O(\sqrt n)\) at a transition or interior point.

**Corollary 2 (fixed-prior Chernoff phase classification).** For any fixed \(p\in(0,1)\), with \(t=(1-p)/p\), the asymptotic prefactor is completely specified by the following cases, where the usual quantum Chernoff exponent is \(\xi=-\ln\min_{0\leq\alpha\leq1}C(\alpha)\).

* For nonconstant \(Z\), if \(\mu_0>0\), then \(P_{e,n}^*(p)\sim(1-p)e^{-n\xi}\), with \(\xi=-\ln C_0\). If \(\mu_0=0\), then \(P_{e,n}^*(p)\sim\frac12(1-p)e^{-n\xi}\). Symmetrically if \(\mu_1<0\), the prefactor is \(p\), and if \(\mu_1=0\) it is \(p/2\), with \(\xi=-\ln C_1\).
* If \(\mu_0<0<\mu_1\), let \(\alpha_*\in(0,1)\) be the unique zero of \(\mu_\alpha\). Equations (10) and (12) with \(\beta=z=0\) give the familiar \(n^{-1/2}e^{-n\xi}\) form, with the classical or noncommuting kernel according to the pair. The fixed-prior noncommuting nonlattice formula and the leading lattice formula were explicitly given in [1, Theorem 4.11 and Example 4.29], and are retained here for completeness.
* For constant \(Z\), if \(c>0\) the prefactor is \(1-p\) at \(C_0^n\); if \(c<0\) it is \(p\) at \(C_1^n\). If \(c=0\), \(C_0=C_1=e^{-\xi}\); (14) gives the exact commuting prefactor \(\min(p,1-p)\), while in the noncommuting case (15) gives \(p(1-p)\) with uniform exponential relative accuracy. Orthogonal supports give exact zero error for every \(n\).

In particular the precise endpoint coefficient at zero tilted mean and positive tilted variance is one half of the support-projection Bayes risk, irrespective of the commutation properties of the support projectors.

**Theorem 3 (all-order lattice interior expansion).** Under the lattice assumptions of Theorem 1(iii), fix an interior prior exponent \(\beta\), with \(\mu_\alpha=\beta\), and instead let \(x_n=n\beta+b_n\) for an arbitrary bounded real sequence \(b_n\). For every integer \(J\geq0\) there are explicit polynomials \(P_0,\ldots,P_J\), \(P_0=1\), depending only on cumulants of \(Z-\beta\) under \(\mathbb P_\alpha\), such that
\[
\begin{split}
 M_n(t_n)
 &=\frac{t_n^{1-\alpha}C(\alpha)^n}{\sqrt{2\pi n V_\alpha}}
 \left[\sum_{j=0}^J\frac{{\cal K}_j(\theta_n,b_n)}{n^j}
                  +O(n^{-J-1})\right],\\
 {\cal K}_j(\theta,b)
 &=d\sum_{k\in\mathbb Z} k_\alpha(\theta+kd)\,P_j(b+\theta+kd),
 \qquad
 \theta_n=(na-x_n)\pmod d .
\end{split}
\tag{16}
\]
For any fixed bound on \(|b_n|\), the error is uniform over such offsets and all induced phases. The functions \({\cal K}_j\) are periodic and continuous in the phase, and given by absolutely convergent exponentially weighted polynomial sums. In the noncommuting case they are smooth in the phase, with termwise derivatives of every order; in the commuting case the minimum kernel has a kink at lattice phase zero and no smoothness claim is made there beyond continuity. The leading coefficient \({\cal K}_0={\cal K}_{\alpha,d}\) is bounded away from zero, so (16) also gives the expansion of \(-\ln P_{e,n}^*(p_n)\) to every fixed integer order by the ordinary logarithm power series, retaining its exact phase-dependent coefficients. This strengthens the leading lattice term stated in [1, Example 4.29] and does not invoke or require the quantitative nonlattice assumption of [1].

## 2. The precise imported harmonic inequality, including support endpoints

We specify exactly which nontrivial quantum estimate is used. Define the harmonic overlap for positive \(A,B\) with spectral bases by
\[
 {\mathsf H}(A,B)
 =\sum_{i,j}\frac{a_i b_j}{a_i+b_j}|\langle e_i,f_j\rangle|^2 ,
\tag{17}
\]
where terms with a zero eigenvalue in either factor are zero. For \(0<\alpha<1\) put
\[
 C_2(\alpha)=\operatorname{tr}\big(\rho^{\alpha/2}\sigma^{(1-\alpha)/2}\big)^2 .
\tag{18}
\]
In (18) the square is the matrix square inside the trace, not the square of the trace. It is real and nonnegative because the trace of the square of the product of two positive operators \(X,Y\) is \(\operatorname{tr}(Y^{1/2}XY^{1/2})^2\geq0\).

We use [1, Theorem 4.18 Eq. (4.89), Corollary 4.19 Eq. (4.99), and Proposition 4.20 Eq. (4.103)]. These precisely give for all density matrices, including singular states, and every \(n,t>0\),
\[
\begin{split}
 0&\leq M_n(t)-{\mathsf H}(\rho^{\otimes n},t\sigma^{\otimes n})
 \leq \tfrac12\, t^{1-\alpha} C_2(\alpha)^n,\\
 C(\alpha)-C_2(\alpha)
 &=\tfrac12\|[\rho^{\alpha/2},\sigma^{(1-\alpha)/2}]\|_{\rm HS}^2.
\end{split}
\tag{19}
\]
These statements are imported results, not reproved here. In the first inequality the lower bound \({\mathsf H}\leq m\) also appears in Cheng–Liu's earlier comparison credited by [1, Theorem 4.18].

For fixed finite \(n\), fixed \(t>0\), let \(\alpha\) approach an endpoint. Matrix powers converge in operator norm on their support, with zero powers at singular eigenvalues converging to the respective support projectors. Thus (19) holds at \(\alpha=0,1\) with
\[
\begin{split}
 C_{2,0}&=\operatorname{tr}(P_\rho\sigma^{1/2})^2,\qquad
 C_{2,1}=\operatorname{tr}(\rho^{1/2}P_\sigma)^2,\\
 C_0-C_{2,0}&=\tfrac12\|[P_\rho,\sigma^{1/2}]\|_{\rm HS}^2,\qquad
 C_1-C_{2,1}=\tfrac12\|[\rho^{1/2},P_\sigma]\|_{\rm HS}^2,\\
 0&\leq M_n(t)-{\mathsf H}(\rho^{\otimes n},t\sigma^{\otimes n})\\
 &\leq \min\{\tfrac12 t C_{2,0}^n,\ \tfrac12 C_{2,1}^n\}.
\end{split}
\tag{20}
\]
Here no interchange between the limits \(n\to\infty\) and \(\alpha\to0,1\) has been made: the endpoint inequalities follow separately for each \(n,t\), and hold thereafter for all such parameters. In particular if \([P_\rho,\sigma]\ne0\), then \([P_\rho,\sigma^{1/2}]\ne0\) and \(C_{2,0}<C_0\). Conversely the gap vanishes precisely when \(P_\rho\) commutes with \(\sigma\), by the elementary equivalence of commuting with a positive matrix or its positive square root. The analogous statement is valid at the other endpoint.

By (17) and tensoring eigenbases, for every \(0\leq\alpha\leq1\) and real \(x=\ln t\), with \(S_n=Z_1+\cdots+Z_n\) for independent variables of law \(\mathbb P_\alpha\),
\[
 {\mathsf H}(\rho^{\otimes n},t\sigma^{\otimes n})
       =t^{1-\alpha} C(\alpha)^n {\mathbb E}_\alpha[g_\alpha(S_n-x)] ,
\tag{21}
\]
where (6) extends continuously at each endpoint:
\[
 g_0(u)=(1+e^{-u})^{-1},\qquad g_1(u)=(1+e^u)^{-1}.
\tag{22}
\]
For completeness (21) follows termwise from
\[
 \frac{P t Q}{P+tQ}
    =t^{1-\alpha}P^\alpha Q^{1-\alpha}
                    \frac{e^{(1-\alpha)(\ln(P/Q)-x)}}{1+e^{\ln(P/Q)-x}}
\]
for each positive pair of product probabilities \(P,Q\) on the common support, while pairs outside the common support contribute zero. This algebra remains valid at the endpoints because the sum uses only the common support, and agrees with [1, Proposition 4.21, Eq. (4.106)] for interior \(\alpha\).

When \(\rho,\sigma\) commute, choose a common eigenbasis. Formula (1) then gives the exact classical expression
\[
 M_n(t)=t^{1-\alpha}C(\alpha)^n{\mathbb E}_\alpha[h_\alpha(S_n-x)]
\tag{23}
\]
for \(0<\alpha<1\), and its continuous endpoint version on the common support, since \(\min(P,tQ)=t^{1-\alpha}P^\alpha Q^{1-\alpha}h_\alpha(\ln(P/Q)-x)\). For noncommuting states at any fixed interior \(\alpha\), (19) has a strict exponential gap \(C_2(\alpha)<C(\alpha)\): commuting of the positive powers \(\rho^{\alpha/2},\sigma^{(1-\alpha)/2}\) is equivalent to commuting of the matrices themselves by spectral functional calculus. This works equally for singular states, without a faithfulness assumption.

## 3. Strict endpoint phases

For all \(t>0\), the support-projection tests give
\[
 M_n(t)\leq t C_0^n,\qquad M_n(t)\leq C_1^n .
\tag{24}
\]
For the first estimate use the test that assigns the outcome \(\rho\) to its entire support \(P_\rho^{\otimes n}\), so that its only cost is \(t\operatorname{tr}(P_\rho^{\otimes n}\sigma^{\otimes n})\); for the other estimate reverse the roles. This proves (24) for arbitrary spectra and commutation.

Suppose \(x_n/n\to\beta<\mu_0\). Under \(\mathbb P_0\), the law of large numbers gives \(S_n/n\to\mu_0\) in probability, so \(S_n-x_n\to+\infty\) in probability. Since the bounded kernel \(g_0\) tends to 1 at \(+\infty\), (21) at zero implies
\[
 {\mathsf H}(\rho^{\otimes n},t_n\sigma^{\otimes n})/(t_n C_0^n)\to1.
\]
The lower bound in (19) and the first estimate of (24) squeeze \(M_n(t_n)/(t_nC_0^n)\) to one. No commutator gap is needed here. By (22) the same argument at \(\alpha=1\) when \(\beta>\mu_1\) gives the other ratio in (8). This proves Theorem 1(i).

## 4. Critical endpoint with positive covariance: exact Gaussian crossover

We concentrate on \(\alpha=0\); the other endpoint follows by swapping the hypotheses and replacing \(t\) by \(1/t\).

Assume \(Z\) is nonconstant and
\[
 x_n=n\mu_0+\sqrt n\, z+o(\sqrt n)
\tag{25}
\]
for fixed real \(z\). Under the tilted probability \(\mathbb P_0\), the ordinary central limit theorem implies \((S_n-n\mu_0)/\sqrt n\Rightarrow N(0,V_0)\). Because the limiting Gaussian is continuous at \(z\), the logistic smoothing in (22) becomes the corresponding tail at this scale:
\[
 \lim_{n\to\infty}{\mathbb E}_0 g_0(S_n-x_n)=\mathcal N(-z/\sqrt{V_0}).
\tag{26}
\]
One detailed justification is to fix \(\epsilon>0\). On events where \((S_n-x_n)/\sqrt n>\epsilon\) or \(<-\epsilon\) the logistic tends uniformly to 1 or 0, respectively; on the remaining event it lies between 0 and 1. The CLT yields limiting bounds whose difference is the probability of a Gaussian interval of length \(2\epsilon\), tending to zero as \(\epsilon\downarrow0\). The \(o(\sqrt n)\) term in (25) is absorbed in these bounds. By (21) and (19), (26) gives the lower bound for the first ratio in (9).

### 4.1 Endpoint commutator gap present

If \([P_\rho,\sigma]\ne0\), equation (20), divided by \(t_n C_0^n\), bounds the difference between the optimal error and the harmonic ratio by \(\frac12(C_{2,0}/C_0)^n\), which tends to zero exponentially, uniformly in \(t_n\). Equation (26) therefore immediately gives the desired limit in this case.

### 4.2 Vanishing endpoint gap: quantum Stein on the common support

The remaining case \([P_\rho,\sigma]=0\) is essential: merely applying the strictly interior estimate with a tilt tending to zero need not give a negligible remainder. We instead use an exact support reduction and the quantum second-order theorem.

Because \(P_\rho\) commutes with \(\sigma\), decompose \(\sigma\) into the two orthogonal blocks on \(P_\rho\) and \(I-P_\rho\), and put
\[
 \tau=\frac{P_\rho\sigma P_\rho}{C_0}
\tag{27}
\]
as a normalized state on \(P_\rho{\cal H}\). The state \(\rho\) is faithful on this latter finite-dimensional Hilbert space, and \(\tau\) is supported there but need not be faithful. The projection \(P_\rho^{\otimes n}\) commutes with \(\sigma^{\otimes n}\). All blocks of \(\sigma^{\otimes n}\) outside this projection lie on subspaces where \(\rho^{\otimes n}\) vanishes. The noncommutative minimum of a zero operator and a positive operator is zero, and trace norm is additive across orthogonal direct sums. Hence we have the exact identity
\[
 M_n(t_n)=m(\rho^{\otimes n},\, t_n C_0^n\,\tau^{\otimes n}).
\tag{28}
\]

We identify the relative entropy and variance for the reversed quantum testing pair \((\tau,\rho)\) in nats:
\[
 D=D(\tau\|\rho)=\operatorname{tr}\tau(\ln\tau-\ln\rho),\qquad
 V=\operatorname{tr}\tau(\ln\tau-\ln\rho-DI)^2.
\tag{29}
\]
For a singular \(\tau\), define its logarithm arbitrarily off its support (say zero); the expressions in (29) with \(\tau\) on the left are well-defined and independent of this convention. Indeed \(\rho\) is faithful, and multiplying by \(\tau\) removes two cross terms involving an off-support logarithm; the cross traces with \(\ln\rho\) use only the on-support values of \(\ln\tau\). 

Choose an eigenbasis of \(\sigma\) that respects \(P_\rho\) (possible from the commutation). On \(P_\rho\) the positive eigenvalues of \(\tau\) are \(s_j/C_0\); common-support Nussbaum–Szkoła weights under \(\mathbb P_0\) are \((s_j/C_0)|\langle u_i,v_j\rangle|^2\). Therefore the scalar relative-entropy log ratio \(\ln(s_j/C_0)-\ln r_i\) for these weights equals \(-Z-\ln C_0\). Its expectation and variance agree with the quantum expressions (29), by expanding \((\ln\tau-\ln\rho)^2\) under \(\tau\): the terms involving only one logarithm are spectral traces, and the two mixed terms both equal \(\operatorname{tr}(\tau\ln\tau\ln\rho)\) by cyclicity and the commutation of \(\tau\) with \(\ln\tau\). Summing their eigenbasis matrix elements yields exactly the cross scalar moment. Consequently
\[
 D=-\mu_0-\ln C_0,\qquad V=V_0>0 .
\tag{30}
\]
All relative entropies are finite since \(\rho\) is faithful on \(P_\rho\). In particular
\[
 y_n:=t_n C_0^n=\exp[-nD+\sqrt n\,z+o(\sqrt n)]
\tag{31}
\]
by (25).

We invoke the standard finite-dimensional quantum second-order Stein theorem [2,3] in its usual singular-null-state, faithful-alternative scope: for normalized states \(\tau,\rho\) with \(\operatorname{supp}\tau\subseteq\operatorname{supp}\rho\), finite relative entropy and positive relative entropy variance \(V\), and any fixed type-I error tolerance \(0<\varepsilon<1\), the optimal type-II error when testing \(\tau^{\otimes n}\) against \(\rho^{\otimes n}\) obeys
\[
 -\ln\beta_{n,\varepsilon}=nD+\sqrt{nV}\,\mathcal N^{-1}(\varepsilon)+O(\ln n).
\tag{32}
\]
Only the achievability direction and an \(o(\sqrt n)\) remainder are required here. In particular there exists an effect \(E_n\), interpreted as accepting \(\tau^{\otimes n}\), with
\[
 \operatorname{tr}\tau^{\otimes n}(I-E_n)\leq\varepsilon,\qquad
 \operatorname{tr}\rho^{\otimes n}E_n
       \leq \exp[-nD-\sqrt{nV}\mathcal N^{-1}(\varepsilon)+o(\sqrt n)] .
\tag{33}
\]
One may use an optimal effect in finite dimension. Equations (33) have the correct orientation for the weighted testing risk in (28): if \(E_n\) chooses the second hypothesis \(\tau\), the error cost is precisely
\(\operatorname{tr}\rho^{\otimes n}E_n+y_n\operatorname{tr}\tau^{\otimes n}(I-E_n)\).
This identifies the first term as the type-II error of the reversed Stein test (null \(\tau\)), rather than the type-I error.

Take any \(\varepsilon>\mathcal N(-z/\sqrt V)\), with \(\varepsilon<1\). Then \(\sqrt V\,\mathcal N^{-1}(\varepsilon)+z>0\). Equations (31) and (33) show that \(\operatorname{tr}\rho^{\otimes n}E_n/y_n\to0\). Therefore (28) implies
\[
 \limsup_n\frac{M_n(t_n)}{y_n}
 \leq \limsup_n\left(\frac{\operatorname{tr}\rho^{\otimes n}E_n}{y_n}
                     +\operatorname{tr}\tau^{\otimes n}(I-E_n)\right)
 \leq\varepsilon .
\tag{34}
\]
Let \(\varepsilon\downarrow\mathcal N(-z/\sqrt V)\). With \(V=V_0\) the upper bound (34) equals the lower bound from (26). This proves the first statement of (9) without any strict endpoint commutator gap, nor any commuting assumption on \(\rho,\tau\) inside their support.

For the other endpoint apply the first statement to the swapped pair and odds \(1/t_n\). The new lower-end mass is \(C_1\), its lower-end mean is \(-\mu_1\), variance is \(V_1\), and offset is \(-z\), by interchanging the two distributions in (2)–(5). Since \(M_n(t_n;\rho,\sigma)=t_n M_n(1/t_n;\sigma,\rho)\), the ratio is precisely \(M_n(t_n;\rho,\sigma)/C_1^n\). This proves the second statement of (9) and completes Theorem 1(ii).

At a fixed prior critical boundary \(\mu_0=0\) and \(V_0>0\), take \(x_n=\ln t=O(1)\), hence \(z=0\). The limit is \(\mathcal N(0)=1/2\). The half-prefactor on the other endpoint is obtained in the same way. The endpoint half is thus a consequence of the reversed Stein geometry, not an assumption that the states or their optimal collective tests are classical.


### 4.3 Uniform finite-\(n\) endpoint accuracy

The same method gives the following stronger quantitative form of (9), uniform over **all** real logarithmic odds \(x\) at each \(n\), as an absolute error after support-factor normalization:
\[
 \sup_{x\in\mathbb R}
 \left|\frac{M_n(e^x)}{e^x C_0^n}
       -\mathcal N\left(\frac{n\mu_0-x}{\sqrt{nV_0}}\right)\right|
 \leq K\frac{1+\ln n}{\sqrt n},\quad n\geq2.
\tag{9a}
\]
If \([P_\rho,\sigma]\ne0\), the right side can instead be replaced by \(K/\sqrt n+\frac12(C_{2,0}/C_0)^n\). There are symmetric estimates for \(M_n(e^x)/C_1^n\) with \(\mathcal N((x-n\mu_1)/\sqrt{nV_1})\). The constants depend on the fixed state pair, not on \(x,n\). These are absolute, not uniform relative, bounds in extreme Gaussian tails.

First the Berry–Esseen theorem for the finite-support, nondegenerate law \(\mathbb P_0\) gives a uniform \(O(n^{-1/2})\) error between the CDF of \(S_n\) and its corresponding normal CDF. In particular the probability of \(S_n\) falling in any interval of length at most one, with any endpoint conventions, is \(O(n^{-1/2})\) uniformly in the interval: use the bounded Gaussian density scaled by \(1/\sqrt{nV_0}\) and the two Berry–Esseen errors at the endpoints, taking one-sided limits if needed. Furthermore \(|g_0(u)-1_{\{u>0\}}|\leq e^{-|u|}\), including zero. Partitioning the line into unit intervals around \(x\) and using their uniformly small probabilities gives
\[
 \sup_x\left|{\mathbb E}_0 g_0(S_n-x)
       -\mathcal N\left(\frac{n\mu_0-x}{\sqrt{nV_0}}\right)\right|
       = O(n^{-1/2}) .
\tag{9b}
\]
Combining (21), (20) and (9b) proves the stated sharper estimate if the endpoint commutator gap is positive.

In the vanishing-gap case, use the exact reduction (27)–(30). We use the finite-threshold form of Li's achievability proof [2, Eqs. (25) and (27) in the actual 2014 paper]: for every finite real threshold \(a\), there is an effect \(E\) accepting the null \(\tau^{\otimes n}\), such that
\[
  \operatorname{tr}\rho^{\otimes n} E\leq e^{-a},\qquad
  \operatorname{tr}\tau^{\otimes n}(I-E)
        \leq\Pr\{T_n<a\},
\tag{9c}
\]
where \(T_n\) is a sum of \(n\) independent common-support scalar Nussbaum–Szkoła log ratios for \((\tau,\rho)\), using the null distribution. These are exactly the arbitrary finite cutoff inequalities before the CLT in Li's proof; no fixed-\(\varepsilon\) inversion near the ends of the unit interval is needed. The law of \(T_n\) has mean \(nD\), variance \(nV_0\), and finite third absolute centered moment per factor, by the spectral computation (30).

For arbitrary \(x\), put \(y=e^x C_0^n>0\). In (9c) choose
\[
 a=-\ln y+\tfrac12\ln n
  = nD-(x-n\mu_0)+\tfrac12\ln n .
\]
The first error term divided by \(y\) is at most \(n^{-1/2}\). The second error term, by the uniformly valid Berry–Esseen theorem and globally Lipschitz normal CDF, is at most
\[
 \mathcal N\left(\frac{n\mu_0-x+\tfrac12\ln n}{\sqrt{nV_0}}\right)
    + K_0/\sqrt n
 \leq\mathcal N\left(\frac{n\mu_0-x}{\sqrt{nV_0}}\right)
    +K_1(1+\ln n)/\sqrt n .
\]
The risk of this test therefore proves the uniform upper bound of (9a) after (28). The lower bound comes from (19), (21) and (9b), as before. Swapping the states proves the asserted estimate at the other endpoint. This quantitative refinement follows from the same finite-dimensional source hypotheses, including when the conditioned null is singular, because the alternative \(\rho\) is faithful on the reduced support. It retains a uniform absolute comparison only; it does not purport to approximate exponentially small Gaussian tails relatively.

## 5. Zero variance and constant common-support likelihood ratio

Suppose \(Z\equiv c\) on the nonempty \({\cal J}\). Then \(C(\alpha)=e^{\alpha c}C_0\) and \(C_1=e^c C_0\). If the states commute, the tuple basis likelihood ratios on the common support are exactly \(e^{nc}\). Hence the classical Bayes minimum (23) reduces termwise to
\[
 M_n(t_n)=\sum_{\rm common}\min(P,t_n Q)
         =C_0^n\min(e^{nc},t_n)=C_1^n\min(1,e^{\delta_n}).
\]
This proves (14) exactly, including the case \(\rho=\sigma\), where \(C_0=C_1=1,c=0\).

For noncommuting states we need the following simple algebraic observation.

**Lemma 4.** If \(Z\) is constant and \([P_\rho,\sigma]=0\) (or \([P_\sigma,\rho]=0\)), then \([\rho,\sigma]=0\).

*Proof.* Group the positive eigenvalues into spectral projections \(P_r\) of \(\rho\) and \(Q_s\) of \(\sigma\). Constant \(Z=c\) means \(P_r Q_s=0\) whenever \(r,s>0\) and \(r\ne e^c s\): every matrix element between their eigenbases vanishes by the definition of \({\cal J}\). If \(P_\rho\) commutes with \(\sigma\), it commutes with each \(Q_s\); \(P_\rho Q_s\) is an orthogonal projection onto their range intersection, and its range is contained in \(P_{e^c s}{\cal H}\) (taken to be zero if that eigenvalue is absent). Also \(P_r\) vanishes on the orthogonal complement of \(P_\rho\). For every vector \(v\in Q_s{\cal H}\), \(s>0\),
\[
 \rho v=e^c s P_\rho v\in Q_s{\cal H}.
\]
The image inclusion holds because \(P_\rho\) commutes with \(Q_s\). Thus every positive eigenspace of \(\sigma\) is invariant under the self-adjoint matrix \(\rho\), as is their orthogonal complement, the kernel. This proves commutation. The other assumption follows by swapping. \(\square\)

In the noncommuting case, Lemma 4 and (20) therefore give two strict endpoint gaps \(C_{2,0}<C_0\) and \(C_{2,1}<C_1\). On the other hand \(S_n=nc\) deterministically under every tilted law. The harmonic minimum (21) at zero is consequently
\[
 {\mathsf H}(\rho^{\otimes n},t_n\sigma^{\otimes n})
  =\frac{t_n C_0^n}{1+e^{\delta_n}}
  =C_1^n\frac{e^{\delta_n}}{1+e^{\delta_n}}.
\tag{35}
\]
It is strictly positive. If \(\delta_n\leq0\), the first bound in (20) divided by (35) gives
\[
 0\leq \frac{M_n-{\mathsf H}}{{\mathsf H}}
 \leq\tfrac12(1+e^{\delta_n})(C_{2,0}/C_0)^n
 \leq (C_{2,0}/C_0)^n .
\tag{36}
\]
If \(\delta_n\geq0\), the second bound in (20) gives similarly
\[
 0\leq \frac{M_n-{\mathsf H}}{{\mathsf H}}
 \leq \tfrac12(1+e^{-\delta_n})(C_{2,1}/C_1)^n
 \leq(C_{2,1}/C_1)^n .
\tag{37}
\]
Taking \(\eta=\max\{C_{2,0}/C_0,C_{2,1}/C_1\}<1\) proves (15), uniformly over **all** odds \(t_n>0\) and with the relative error bounded explicitly by \(\eta^n\). This is an all-dimensional zero-variance extension of the pure-pair example discussed in [1, Example 4.30], including arbitrary mixtures of common positive spectral subspaces and nontrivial principal-angle overlaps. No classification of the higher exponential corrections is claimed. Theorem 1(iv) is proved.

## 6. Interior phases at moving odds

Let \(Z\) be nonconstant, \(\mu_0<\beta<\mu_1\), and \(x_n=n\beta+\sqrt n\,z+o(\sqrt n)\). Strict monotonicity of \(\mu_\alpha\) gives the unique \(\alpha\in(0,1)\) with \(\mu_\alpha=\beta\). Use the tilted law \(\mathbb P_\alpha\), and abbreviate its positive variance by \(V\). By (21) and (19), for noncommuting states it is enough to estimate
\[
 {\mathbb E}_\alpha k_\alpha(S_n-x_n).
\tag{38}
\]
Indeed after dividing by \(t_n^{1-\alpha}C(\alpha)^n\), the difference between the actual error and (38) is bounded by \(\frac12(C_2(\alpha)/C(\alpha))^n\), uniformly over all \(x_n\). In the commuting case (23) identifies the estimate of (38) with the actual scaled error exactly.

### 6.1 Nonlattice law

The ordinary nonlattice local limit theorem applied to an integrable directly Riemann integrable test function \(k_\alpha\) yields
\[
 {\mathbb E}_\alpha k_\alpha(S_n-x)
 =\frac{1}{\sqrt{2\pi n V}}
  e^{-(x-n\beta)^2/(2nV)}\int_{\mathbb R} k_\alpha(u)\,du +o(n^{-1/2}),
\tag{39}
\]
uniformly for real \(x\). This is the standard uniform directly-Riemann-integrable version of the nonlattice theorem; it is exactly the input [1, Lemma D.2] uses. It applies here because the tilted law has finite support, is nonlattice by assumption (all common-support weights stay positive), has positive variance, and the two explicit kernels in (6) are continuous with exponential tails, hence directly Riemann integrable. In the case \(g_\alpha\) the relation is already [1, Lemma 4.22]. For \(h_\alpha\) it follows by the identical classical local limit theorem, including the harmless kink at zero. At \(x=x_n\) the Gaussian factor tends to \(e^{-z^2/(2V)}>0\), so the remainder in (39) is relatively negligible. Together with (19), (21) and (23) this proves (10). No Diophantine nonlattice condition is necessary at the leading order; stronger regularity is relevant to higher-order nonlattice expansions in [1].

### 6.2 Lattice law at central-limit offsets

Suppose the support is lattice with maximal span \(d\). The lattice local limit theorem for sums of finite-support independent variables of maximal span gives uniformly for \(s\in na+d\mathbb Z\),
\[
 \Pr_\alpha(S_n=s)=
 \frac{d}{\sqrt{2\pi nV}}e^{-(s-n\beta)^2/(2nV)}+o(n^{-1/2}).
\tag{40}
\]
For fixed \(n\), \(s-x_n\) ranges precisely over \(\theta_n+d\mathbb Z\) with phase (11). The nonnegative kernel has a uniformly summable exponential envelope on these grids as the phase varies; hence summing the error term of (40) against the kernel gives \(o(n^{-1/2})\) uniformly in phase. For any bounded-offset subset \(|s-x_n|\leq R\), the Gaussian factor in (40) tends uniformly to \(e^{-z^2/(2V)}\). The tails of the kernel sums beyond \(R\) are uniformly small regardless of the Gaussian factor, which is at most one. First sending \(n\to\infty\), then \(R\to\infty\), gives
\[
 {\mathbb E}_\alpha k_\alpha(S_n-x_n)
 =\frac{e^{-z^2/(2V)}}{\sqrt{2\pi nV}}\,
       d\sum_{k\in\mathbb Z}k_\alpha(\theta_n+kd) +o(n^{-1/2}).
\tag{41}
\]
The sum is positive continuous periodic and bounded away from zero, as asserted after (11). This justifies the relative asymptotic in (12). For fixed \(x_n=O(1)\) and \(\beta=0\) the noncommuting leading expression is exactly [1, Eq. (4.156)]; here the proof explicitly handles arbitrary fixed interior prior exponents and central-limit offsets, and both commuting and noncommuting singular pairs. Theorem 1(iii) is proved.

The fixed-prior Corollary 2 follows from (8)–(15) upon setting \(x_n=\ln t=O(1)\) and multiplying by \(p\). For nonconstant \(Z\), \(\Lambda\) is strictly convex, so its minimizer on \([0,1]\) is the lower endpoint when \(\mu_0\geq0\), the upper endpoint when \(\mu_1\leq0\), or its unique interior critical point otherwise. The Chernoff exponents and all prefactors in the corollary follow, including the one-half coefficient in the derivative-zero boundary cases. In the constant case \(\Lambda\) is affine and the sign of \(c\) selects the endpoint, or both if \(c=0\). This completes the claimed all-state fixed-prior leading classification.

## 7. All-order lattice expansion with explicit phase-dependent coefficients

We now prove Theorem 3. The result below uses only the finite-support tilted law on the real line and the exponentially decaying kernel; the source's noncommuting estimate supplies the quantum approximation with exponentially small relative error.

Let \(Y=Z-\beta\) under \(\mathbb P_\alpha\), with mean zero, variance \(V>0\), and cumulants \(\kappa_r\), defined for all \(r\geq1\) by the Taylor series
\[
 \ln {\mathbb E}_\alpha e^{vY}=\sum_{r\geq2}\frac{\kappa_r v^r}{r!},
 \qquad \kappa_2=V.
\tag{42}
\]
The cumulant generating function is analytic in a complex neighborhood of zero because the distribution has finite support and its moment generating function equals one at zero, so it has a nonvanishing neighborhood and a unique logarithm with that value. Put \(a'=a-\beta\), so \(Y\in a'+d\mathbb Z\) with maximal span \(d\). Write \(L_n=S_n-n\beta\), taking its values in \(na'+d\mathbb Z\).

For a real variable \(s\), define the explicit polynomials
\[
 P_j(s)=\sqrt{\frac{V}{2\pi}}
  \int_{\mathbb R} e^{-V u^2/2}
  [w^{2j}]\exp\left(-i s u w+
        \sum_{r\geq3}\frac{\kappa_r(iu)^r}{r!} w^{r-2}\right)\,du ,
 \qquad j\geq0 .
\tag{43}
\]
The square brackets extract the indicated formal Taylor coefficient in \(w\). Only finitely many cumulants of orders at most \(2j+2\) and finitely many terms in the exponential contribute. The coefficients in (43) are elementary Gaussian integrals of polynomials and are real, since the odd powers of \(u\) integrate to zero and the other powers of \(i u\) are real. It follows immediately that \(P_j\) is a real polynomial in \(s\) of degree at most \(2j\). In particular
\[
 P_0(s)=1,\qquad
 P_1(s)=-\frac{s^2}{2V}-\frac{\kappa_3 s}{2V^2}
                  +\frac{\kappa_4}{8 V^2}
                  -\frac{5\kappa_3^2}{24V^3}.
\tag{44}
\]
To check (44), the coefficient of \(w^2\) in (43) is \(\kappa_4 (iu)^4/24+\frac12[-s i u+\kappa_3(iu)^3/6]^2\); the normalized Gaussian moments of \(u^2,u^4,u^6\) are \(1/V,3/V^2,15/V^3\), respectively.

We need a local uniform absolute expansion strong enough to sum over a moving lattice. For any fixed \(J\geq0\) and fixed \(A>0\) we claim, uniformly for \(s\in na'+d\mathbb Z\), \(|s|\leq A\ln n\),
\[
 \Pr_\alpha(L_n=s)=\frac{d}{\sqrt{2\pi n V}}
 \left[\sum_{j=0}^J n^{-j}P_j(s)
            +O\big(n^{-J-1}(1+|s|)^{2J+2}\big)\right].
\tag{45}
\]
Our proof gives the error in the form needed for integration against any fixed exponentially decaying kernel.

Let \(\varphi(v)={\mathbb E}_\alpha e^{ivY}\). Lattice Fourier inversion gives
\[
 \Pr_\alpha(L_n=s)=\frac{d}{2\pi}
 \int_{-\pi/d}^{\pi/d}\varphi(v)^n e^{-ivs}\,dv
 =\frac{d}{2\pi\sqrt n}\int_{-\pi\sqrt n/d}^{\pi\sqrt n/d}
                \varphi(u/\sqrt n)^n e^{-ius/\sqrt n}\,du
\tag{46}
\]
for every \(s\in na'+d\mathbb Z\). This follows by integrating each exponential of the integer difference \((L_n-s)/d\) over one period; no assumption that \(Y/d\) itself is an integer is required. Maximality of span implies \(|\varphi(v)|<1\) for \(0<|v|\leq\pi/d\); otherwise all support phases \(e^{ivY}\) would agree and support differences would lie in \((2\pi/|v|)\mathbb Z\), contradicting maximality of \(d\). Since the group of differences of the finite support divided by the maximal span has gcd one, the equality frequencies are exactly the integer multiples of \(2\pi/d\). In a neighborhood of zero, the normalized cumulant expansion (42) and \(V>0\) give \(|\varphi(v)|\leq e^{-c v^2}\) for some \(c>0\). On the rest of the compact integration interval it is bounded by some \(q<1\).

Fix any small \(\gamma\in(0,1/6)\). The portion of the scaled integral in (46) with \(|u|>n^\gamma\) is \(O(e^{-c' n^{2\gamma}})\) for a constant \(c'>0\), possibly decreasing the constant to absorb polynomial factors: near zero use the Gaussian bound, elsewhere use \(q^n\) times the length \(O(\sqrt n)\). This tail bound is independent of \(s\) because the phase has modulus one.

On \(|u|\leq n^\gamma\), write \(w=n^{-1/2}\) and
\[
 \varphi(uw)^n e^{-iusw}
 =e^{-V u^2/2}\,
   \exp\left(-i s u w+
            \sum_{r\geq3}\frac{\kappa_r(iu)^r}{r!}w^{r-2}\right).
\tag{47}
\]
The exponent identity follows from the unique analytic logarithm of \(\varphi\) near zero and \(n=w^{-2}\). For fixed \(u,s\) the second factor in (47) is an analytic function of the complex variable \(w\) on \(|wu|\) sufficiently small, with a removable value 1 at \(w=0\). There are constants \(b,C>0\) independent of \(u,s\) such that it is bounded by \(C\) on
\[
 |w|\leq r(u,s):=\frac{b}{(1+|u|)^3(1+|s|)} .
\tag{48}
\]
To verify (48), choose \(b\) small enough to remain in a disk of convergence for the cumulant expansion. The exponent apart from the linear factor is
\(w^{-2}(\ln\varphi(uw)+V u^2 w^2/2)\), whose modulus is at most \(C_0 |u|^3|w|\) by Taylor's analytic remainder inside that disk, with the removable extension at zero. The linear factor contributes at most \(|s||u||w|\). Both are bounded uniformly under (48). The exponential is therefore bounded. For \(|u|\leq n^\gamma,\ |s|\leq A\ln n\), we have \(w/r(u,s)\leq C n^{3\gamma-1/2}(1+A\ln n)\to0\), hence at most \(1/2\) uniformly for all sufficiently large \(n\).

Cauchy's coefficient estimate and the geometric tail of a power series now bound the remainder after its term of degree \(2J+1\) in (47) by
\[
 C_J |w|^{2J+2}(1+|u|)^{6J+6}(1+|s|)^{2J+2}
\tag{49}
\]
before multiplication by \(e^{-V u^2/2}\). Integrating this envelope over the line gives the claimed order \(n^{-J-1}(1+|s|)^{2J+2}\). The coefficients of \(w^\ell\) for odd \(\ell\) in the second factor are odd polynomials in \(u\), because replacing \(u\) by \(-u\) is the same as replacing \(w\) by \(-w\) in the exponent. They integrate to zero on the symmetric truncated interval. At every even degree \(2j\) the integral equals that in (43) plus an exponentially small Gaussian tail on \(|u|>n^\gamma\); these errors are uniform up to fixed powers of \(s\), hence negligible for \(|s|\leq A\ln n\). Normalizing (46) by the Gaussian integral \(\sqrt{2\pi/V}\) proves (45). This argument supplies a finite-accuracy lattice expansion without any arithmetic assumptions beyond maximal lattice span.

We now apply (45) to (38), with \(x_n=n\beta+b_n\), \(|b_n|\leq B\). The values of \(L_n-b_n\) are precisely \(\theta_n+dk\), where \(\theta_n\) is (11), and the corresponding values of \(L_n\) are \(s=b_n+\theta_n+dk\). Let \(A\ln n\) be a cutoff in \(|s|\), with \(A\) a sufficiently large constant depending on \(J,\alpha,B,d\). Since the kernel \(k_\alpha(s-b_n)\) is bounded by \(e^{-\lambda |s-b_n|}\), \(\lambda=\min(\alpha,1-\alpha)>0\), the contribution of \(|s|>A\ln n\) to the original expectation is at most \(e^{\lambda B} n^{-\lambda A}\), because the probabilities sum to one. Choose \(A>(J+3)/\lambda\), ensuring this is \(O(n^{-J-3/2})\), which is below the required scale.

On the remaining range apply (45). The error term summed against the kernel is bounded by a constant times \(n^{-J-3/2}\), uniformly in \(\theta_n,b_n\), because
\[
 \sup_{0\leq\theta<d,\ |b|\leq B}
 \sum_{k\in\mathbb Z} k_\alpha(\theta+kd)
                      (1+|b+\theta+kd|)^{2J+2}<\infty
\tag{50}
\]
by exponential decay. The finite sums of the leading polynomials may be extended over the full lattice with another \(O(n^{-J-3/2})\) absolute error for the original expectation: exponential tails times fixed polynomial degrees are smaller than any prescribed inverse power when \(A\) is increased if necessary. Thus
\[
 {\mathbb E}_\alpha k_\alpha(S_n-x_n)
 =\frac{1}{\sqrt{2\pi nV}}\left[
     \sum_{j=0}^J\frac{d\sum_k k_\alpha(\theta_n+kd)
                   P_j(b_n+\theta_n+kd)}{n^j}
              +O(n^{-J-1})\right].
\tag{51}
\]
Exponential decay and the uniform polynomial bounds also prove the asserted continuity and periodicity of every coefficient sum. The harmonic kernel and all its derivatives have exponential envelopes on the real line (differentiate the explicit logistic-exponential formula), so termwise differentiation in the phase is allowed there to every order. The classical minimum kernel is continuous but has a kink at zero, hence we assert only continuity in that case. The leading sum is (11).

For noncommuting states the remainder estimate (19), divided by \(t_n^{1-\alpha}C(\alpha)^n\), is exponentially small for every \(n\), uniformly in the offsets, because \(\alpha\in(0,1)\) is fixed and \(C_2(\alpha)<C(\alpha)\). It is therefore \(O(n^{-J-3/2})\) and does not change any coefficient in (51). In the commuting case (23) is exact. Multiplying (51) by its common factor \(t_n^{1-\alpha}C(\alpha)^n\) proves (16). Since the leading periodic coefficient is uniformly positive, the Taylor expansion of the scalar logarithm about one yields an expansion of the logarithm of the bracket to all fixed integer orders, with bounded coefficient functions and a uniform remainder of order \(n^{-J-1}\). The factor \(p_n=1/(1+t_n)\) is exact and can be left outside this logarithm. This proves Theorem 3.

## 8. Two examples of the genuinely new boundary phase distinction

The following examples exhibit the two kinds of critical endpoint for which §4 gives the same coefficient by different mechanisms.

**Example A (support gap present).** Let \(u_1,u_2,u_3\) be the standard basis and choose \(v_1=(u_1+u_3)/\sqrt2,\ v_2=u_2,\ v_3=(u_1-u_3)/\sqrt2\). Let \(\sigma\) have eigenvalues \(1/10,1/5,7/10\) in this basis and \(\rho=\operatorname{diag}(r,1-r,0)\). Then \([P_\rho,\sigma]\ne0\) because the \((1,3)\) entry of \(\sigma\) is \((1/10-7/10)/2=-3/10\). We have \(C_0=(1/10+7/10)/2+1/5=3/5\). The weighted log sum \(C_0\mu_0\) is
\[
 \frac1{20}\ln\frac{r}{1/10}
 +\frac7{20}\ln\frac{r}{7/10}
 +\frac15\ln\frac{1-r}{1/5}.
\]
At \(r=2/3\) this is strictly positive: the ratio in the first logarithm is \(20/3>6\), in the second is \(20/21\), and in the third is \(5/3>1\); already \(\ln6>7\ln(21/20)\) by \(6>(21/20)^7\), e.g. \((21/20)^7<(11/10)^7<2<6\). As \(r\downarrow0\) this log sum tends to \(-\infty\). By the intermediate value theorem some \(r\in(0,2/3)\) has \(\mu_0=0\). The first two overlapping ratios \(10r\) and \((10/7)r\) are distinct for every such \(r>0\), so \(V_0>0\), making this a bona fide critical endpoint. The strictly positive endpoint commutator gap then gives (9) directly from (20).

**Example B (vanishing support gap but interior noncommutation).** Choose any two distinct noncommuting faithful qubit states \(\tau,\rho_0\) on a fixed two-dimensional space, and let \(D=D(\tau\|\rho_0)>0\). Its variance \(V>0\): for faithful states, \(V=0\) implies \((\ln\tau-\ln\rho_0-DI)\tau^{1/2}=0\) and hence equality of the two normalized states. On a three-dimensional extension set \(\rho=\rho_0\oplus0\) and
\[
 \sigma=e^{-D}\tau\oplus(1-e^{-D}).
\]
The support projection \(P_\rho\) commutes with \(\sigma\) but the two states do not commute. \(C_0=e^{-D}\), so (30) gives \(\mu_0=0\), \(V_0=V>0\). The source's harmonic comparison has no strictly improving commutator gap at \(\alpha=0\) for this example. Nevertheless the second-order support-reduced test in §4.2 proves the same half-prefactor and boundary crossover (9) exactly. This example also shows why simply assuming a positive endpoint commutator gap would leave out genuine quantum critical boundary pairs.

## 9. Prior scope and references

[1] explicitly states in §5 that extensions to endpoint-minimizer and lattice cases in §4.3.7 are future directions. Its Example 4.29 gives the leading lattice prefactor (credited here); Example 4.30 exhibits pure and one commuting boundary case without a logarithmic correction. The strict endpoint squeeze, the critical half-prefactor when the endpoint covariance is positive, the support-commuting but noncommuting-state reduction using [2,3], the full moving-prior phase and the uniform zero-variance noncommuting estimate are the boundary conclusions established here. The all-order lattice expansion goes beyond its leading lattice formula. The proofs use the source's exact quantum harmonic comparison as an explicit imported antecedent. They do not assert new sharp finite-\(n\) sample complexity, full higher-order critical endpoint corrections, or an unconditional high-order nonlattice expansion.

[1] T. Nuradha, S. Bhalerao, C. Hirche, M. M. Wilde and M. Xu, *Super-Multiplicativity of the Noncommutative Minimum and Applications to Quantum Privacy and Hypothesis Testing*, arXiv:2611.30038v1, especially Theorem 4.18, Corollary 4.19, Proposition 4.20–4.21, Lemma 4.22, Examples 4.27–4.30, and §5. https://arxiv.org/html/2611.30038v1

[2] K. Li, *Second-order asymptotics for quantum hypothesis testing*, Annals of Statistics **42** (2014), 171–189; arXiv:1208.1400. https://arxiv.org/abs/1208.1400

[3] M. Tomamichel and M. Hayashi, *A hierarchy of information quantities for finite block length analysis of quantum tasks*, IEEE Transactions on Information Theory **59** (2013), 7693–7710; arXiv:1208.1478. https://arxiv.org/abs/1208.1478

[4] M. Nussbaum and A. Szkoła, *The Chernoff lower bound for symmetric quantum hypothesis testing*, Annals of Statistics **37** (2009), 1040–1057; arXiv:quant-ph/0607216. https://arxiv.org/abs/quant-ph/0607216

[5] R. R. Bahadur and R. Ranga Rao, *On deviations of the sample mean*, Annals of Mathematical Statistics **31** (1960), 1015–1027. Classical precise large-deviation antecedent, not used for anything beyond its known source context.


## Validation and exact prior scope

Independent full mathematical reconstructions by three reviewers (director, prior and discovery lanes) all passed the 48,184-byte mathematical manuscript. The exact source [1] §5 explicitly leaves further endpoint and lattice asymptotics open; its harmonic-risk comparison and leading lattice term are credited, not claimed as new. Current targeted literature screening and raw full title/abstract search on January 2, 2027, over WRS 14,045 and AIRR 5,337 records surfaced no exact endpoint/moving-prior/all-order lattice theorem; neighboring state exclusion, one-sample precision, private-capacity and discrimination records do not give this result. The repository's current direct alias gate found no exact earlier packet. This is a scoped prior screen, not external peer review or a claim of exhaustive historical priority.
