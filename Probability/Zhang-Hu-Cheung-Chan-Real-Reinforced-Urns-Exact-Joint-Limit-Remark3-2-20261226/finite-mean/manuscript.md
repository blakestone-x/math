# Randomly reinforced urns beyond LlogL: exact deterministic normalizations, joint moving limits, and oscillatory equal means

Companion to the exact real-valued extension of Zhang–Hu–Cheung–Chan (2014), Adv. Appl. Probab.46, 585–602, DOI10.1239/aap/1401369708, Remark3.2. The main theorem retained the source's LlogL assumption. Here we remove that assumption, replacing pure-power scalings by explicit deterministic functions. The 2014 source Theorem2.3 establishes necessity of the usual exponents and rules out coexistence of finite and infinite reinforcement log moments for simultaneous nontrivial power limits. We recover that obstruction, give an exact criterion encompassing the all-infinite case, and construct an equal-mean two-color example with both proportions oscillating between 0 and1. This does not count as another separately resolved named conjecture. Standard Seneta–Heyde/Grey continuous-state branching normalization is prior; the discrete multi-color clock and exact oscillatory construction are the additional content. Independent internal mathematical audits passed; no external priority or review claim.

## 1. Setup and corrected normalization

Use exactly the homogeneous draw model and initial positive real masses y_i of the main manuscript. Assume only finite positive means m_i=E U_i, with U_i≥0. No log moment now required. As before define \(\phi_i(v)=1-E e^{-vU_i}\), positive for v>0, with \(\phi_i(v)/v\to m_i\) at zero. Introduce the alternative normalization
\[
B_i(v)=\exp\left(\int_1^v\frac{m_i}{\phi_i(w)}\,dw\right),\quad
\kappa_i=B_i^{-1},\quad
a_i(t)=\kappa_i(e^{-m_i t}),\quad h_i(t)=1/a_i(t).
\tag{1}
\]
B_i here is normalized at 1 rather than by slope at zero, the latter possibly impossible. Each B_i strictly increases from 0 to∞, since \(\phi_i(v)\le m_i v\) and \(\phi_i(v)\le1\). The inverse has the same endpoints and B_i(1)=1. For t≥0, a_i decreases from1 to0, h_i increases from1 to∞. Its derivative satisfies
\[
\frac{d}{dt}\log h_i(t)=\frac{\phi_i(a_i(t))}{a_i(t)}\longrightarrow m_i.
\tag{2}
\]
In particular log h_i(t)=m_i t+o(t), and \(h_i(t+u)/h_i(t)\to e^{m_i u}\), uniformly for u in bounded intervals as t→∞.

Write M=max_i m_i and J={i:m_i=M}. Set
\[
H(t)=\sum_{j\in J}\frac{h_j(t)}{M},\quad
q_j(t)=\frac{h_j(t)}{M H(t)}\ (j\in J),\qquad
t_n=H^{-1}(n)
\tag{3}
\]
for sufficiently large n so the inverse exists on t≥0. The finite-dimensional q vector belongs to the probability simplex on J.

**Theorem 1 (full finite-mean normalization).** There exist independent, finite, strictly positive absolutely continuous variables W_i with laws
\[
E e^{-s W_i}=\exp[-y_i\kappa_i(s)]\quad(s\ge0).
\tag{4}
\]
In a realization of the discrete urn with those auxiliary variables, almost surely, simultaneously for all i,
\[
\frac{Y_{n,i}}{h_i(t_n)}
= W_i \left(\sum_{j\in J}q_j(t_n)W_j\right)^{-m_i/M}+o(1),\quad
\frac{N_{n,i}}{h_i(t_n)}
= \frac{W_i}{m_i}\left(\sum_{j\in J}q_j(t_n)W_j\right)^{-m_i/M}+o(1).
\tag{5}
\]
Thus along any deterministic subsequence with q(t_n)→q*, the normalized vector converges a.s. to the quantities displayed with q*. If q converges along the full sequence, this is a full-sequence limit with law given by a product of known one-dimensional transforms. No full-sequence constant limiting law is claimed when q does not converge; (5) is a stronger moving almost-sure approximation valid for all n. Such oscillation genuinely occurs in §5.

## 2. Single-color martingale without log moments

The nonexplosive Markov construction of rate-z events adding iid nonnegative marks, and the exact Laplace semigroup of §§2–4 of the main manuscript, depend only on a finite positive mean, not LlogL. Briefly, the mass after n events is z_n=x+Σ_{k≤n}U_k=O(n) almost surely by the strong law, and independent unit exponential clocks divided by z_n have divergent sum almost surely, proving nonexplosion. The generator gives the Laplace semigroup
\[
E_x[e^{-qZ_t}]=e^{-xv_t(q)},\qquad v_0(q)=q,\quad v'_t(q)=\phi(v_t(q)).
\tag{6}
\]
Indeed the time-dependent exponential \(e^{-zv_{T-t}(q)}\) solves the backward equation; its derivatives and jump term at fixed q>0 are uniformly bounded by constants times \(z e^{-qz}\). Stop at successive event times, use the compensated jump identity and pass by bounded convergence; the case q=0 follows by continuity. No integer state space is used.

Using the alternative B of (1), (6) has the exact solution \(v_t(q)=\kappa(e^{mt}B(q))\). For any c>0,
\[
\log\frac{B(cv)}{B(v)}=\int_v^{cv}\frac{m}{\phi(w)}\,dw\to\log c,\quad v\downarrow0,
\tag{7}
\]
because φ(w)/(mw)→1 uniformly on that multiplicative interval. Thus B is regularly varying at zero with exponent 1, even if its slope at zero is zero. Put \(a(t)=\kappa(e^{-mt})\). On the Markov filtration,
\[
E_x[e^{-a(t)Z_t}\mid\mathcal F_s]
=e^{-v_{t-s}(a(t))Z_s}=e^{-a(s)Z_s},\quad 0\le s\le t.
\]
The process on the left is a bounded martingale, with right-continuous paths; it converges a.s. to a variable in [0,1]. Define W_x as its negative logarithm, allowing ∞ provisionally. Then a(t)Z_t→W_x almost surely in the extended half-line. For each s>0, the semigroup gives
\[
E[e^{-s a(t)Z_t}]=\exp[-x\kappa(e^{mt}B(s a(t)))]
\longrightarrow \exp[-x\kappa(s)]
\]
by (7) and \(e^{mt}B(a(t))=1\). Bounded convergence identifies the limiting transform. Sending s↓0 proves P(W_x<∞)=1 and sending s↑∞ proves P(W_x=0)=0, using κ(0+)=0, κ(∞)=∞. This proves (4) for every starting mass x>0 and finite positive mean. In contrast to the LlogL result, its mean may be infinite; it is not the e^{-mt}Z_t martingale limit in general.

Absolute continuity still follows from the first positive jump. With r=P(U>0), T∼Exp(xr) and U^+∼U conditional U>0 independently, strong Markov restarts at x+U^+. Formula (2) implies \(h(t-T)/h(t)\to e^{-mT}\) for each finite T. Hence \(W_x=e^{-mT}W^*_{x+U^+}\) in law with T independent of the positive starred factor and mark. As before this has a density by conditioning on the factor. Independence across colors follows by making independent constructions.

For completeness, the exact criterion for a finite positive slope at zero is
\[
d:=\lim_{v\downarrow0}B(v)/v=
\exp\left[-\int_0^1\left(\frac{m}{\phi(w)}-\frac1w\right)dw\right]\in[0,1].
\tag{8}
\]
Since φ(v)∼mv, the integral at zero is finite iff E[U log_+U]<∞: by Tonelli, the integral of \(E[vU-1+e^{-vU}]/v^2\) over v near0 equals \(E[U\int_0^{\delta U}(t-1+e^{-t})t^{-2}dt]\); the integrand is bounded near0 and comparable to 1/t for t≥2. This proves the criterion with no extra moments. As \(e^{-mt}h(t)=B(a(t))/a(t)\), it converges to d, positive iff LlogL. In the finite case, multiplying W_x by d gives the unit-slope normalized variable in the main manuscript with mean x; in the infinite case differentiating the transform at zero by monotone limits gives EW_x=∞ (κ(s)/s→∞). This explicitly reconciles both normalizations.

## 3. Random clock at deterministic number of draws

Construct independent Z_i(t) from §2 and let C_i(t) count every event, including zero marks. Exponential race and independent fresh marks identify the superposition at the nth event τ_n with the discrete urn, exactly as in the main proof. The mark strong law and C_i(t)→∞ give \(Z_i(t)/C_i(t)\to m_i\) a.s.; the normalized martingale above yields
\[
C_i(t)/h_i(t)\to W_i/m_i,\quad Z_i(t)/h_i(t)\to W_i.
\tag{9}
\]
Because log h_i(t)=m_i t+o(t), every subdominant m_i<M has h_i(t)/H(t)→0, while \(\sum_{j\in J}h_j(t)/(M H(t))=1\). Thus total event count divided by H(t) is \(\sum_{j\in J}q_j(t)W_j+o(1)\) almost surely.

For each finite L>0, uniformly in |u|≤L, (2) gives \(h_i(t_n+u)/h_i(t_n)=e^{m_i u}+o(1)\); (9) also holds uniformly in such a moving interval since it is an ordinary limit as t→∞. All normalized quantities for each fixed sample are bounded as needed, and K is finite. Using H(t_n)=n and q_j(t_n) summing to one, we conclude
\[
\sup_{|u|\le L}\left|\frac{\sum_i C_i(t_n+u)}{n}
-e^{M u} A_n\right|\longrightarrow0,\qquad
A_n=\sum_{j\in J}q_j(t_n)W_j.
\tag{10}
\]
On each sample in the full-probability event, A_n always lies between the positive finite min and max of those finitely many W_j. Therefore u_n:=−log(A_n)/M is bounded on that sample. Take an integer L exceeding that bound plus1 (all integer L statements hold simultaneously by countable intersection). For any fixed ε∈(0,1), (10) gives, eventually,
\[
\sum_i C_i(t_n+u_n-\varepsilon)<n<
\sum_i C_i(t_n+u_n+\varepsilon)
\]
since the two normalized limiting values are exactly \(e^{-M\varepsilon}\) and \(e^{M\varepsilon}\). Monotonicity of the total count forces the random nth event time between these two times. Taking ε→0 through positive rationals gives
\[
\tau_n-t_n+\frac1M\log A_n\to0\quad\text{a.s.}
\tag{11}
\]
Then the uniform ratio in (2), now with a random but sample-bounded shift τ_n−t_n, implies \(h_i(\tau_n)/h_i(t_n)=e^{m_i(\tau_n-t_n)}+o(1)=A_n^{-m_i/M}+o(1)\) a.s. Multiply by (9) evaluated along τ_n→∞ to prove (5).

In particular for j dominant,
\[
N_{n,j}/n=\frac{q_j(t_n)W_j}{A_n}+o(1),\quad
Y_{n,j}/(Mn)=\frac{q_j(t_n)W_j}{A_n}+o(1),
\tag{12}
\]
and subdominant colors contribute o(1) in either scaling. The total mass divided by Mn tends to 1. If the full vector q(t_n) oscillates, equations (5), (12) describe all its deterministic subsequential joint limits rather than unjustifiably assuming a single distribution.

## 4. Exact criterion for nontrivial pure-power limits

Define deterministic coefficients \(c_i(n)=h_i(t_n)/n^{m_i/M}\). Because log H(t)=M t+o(t), we have \(\log n=M t_n+o(t_n)\) and log h_i(t_n)=m_i t_n+o(t_n). Equation (5) has a multiplicative form: its leading random factor is bounded above and below by positive (sample-dependent) constants uniformly in n, so the additive o(1) is a relative o(1). Consequently \(\log Y_{n,i}/\log n\to m_i/M\) a.s., and similarly for N_{n,i}. Any scaling \(n^{\delta_i}\) with finite positive limiting mass in distribution must use δ_i=m_i/M: a strictly larger exponent gives almost sure limit0, a strictly smaller exponent gives almost sure divergence.

**Theorem 2.** Every coordinate \(Y_{n,i}/n^{m_i/M}\) has a finite limiting distribution with positive probability of a positive value (equivalently every allocation coordinate with the same scaling has such a limit) iff all deterministic \(c_i(n)\) converge to finite strictly positive constants. In that case the convergence is in fact jointly a.s., with complete law furnished by (5).

Sufficiency: since q_j(t_n)=c_j(n)/M for j∈J, convergence of all c_i gives convergence of q, and multiplying (5) gives the asserted joint a.s. limit.

Necessity holds even with only individual marginal distribution convergence. If any deterministic c_i(n) has a subsequence tending to0, the product with the sample-bounded factors in (5) tends a.s. to0 on that subsequence; if c_i(n) has a subsequence tending to∞, the positive sample lower bound gives a.s. divergence there. Both contradict the assumed limiting distribution (in the first case nonzero probability of positivity, in the second finiteness). Thus all c_i eventually range in a compact subinterval of (0,∞). In particular any cluster point q of the dominant weights has every coordinate strictly positive, since c_j(n)=Mq_j(t_n).

To show that q has a unique cluster point even under marginal convergence only, note from (12) that the means of the limiting *draw proportions* along q are
\[
p_j(q)=E\frac{q_jW_j}{\sum_{\ell\in J}q_\ell W_\ell}.
\tag{13}
\]
The assumed limiting laws of masses give the same information: since \(Y_{n,j}/(Mn)\to\) these proportions along each such subsequence, two q cluster points must give the same marginal laws and hence the same bounded limit expectations p_j (the limiting variables themselves lie in [0,1]). If convergence assumptions instead concern allocation counts, (12) directly gives the same conclusion. The map q↦p(q) is injective on the relative interior of the simplex. Proof: let x_j=log q_j, and define the finite convex function
\[
F(x)=E\left[\log\left(\sum_j W_j e^{x_j}\right)-\log\left(\sum_j W_j\right)\right].
\]
The difference is bounded between min x_j and max x_j on every sample, avoiding integrability assumptions on log W. The gradient is p_j evaluated at q proportional to e^x, since the derivative is bounded by1 and dominated convergence applies. The Hessian quadratic form at any real direction v is the expectation of the variance of v_j under the positive probability weights \(W_j e^{x_j}/\sum_\ell W_\ell e^{x_\ell}\), differentiation justified since the second derivatives are uniformly bounded. This is strictly positive for any nonconstant v. Thus two non-equivalent x (not differing by a constant vector) have distinct gradients by integrating that positive quadratic form along their connecting segment. For |J|=1 injection is immediate. Distinct simplex q cannot differ by a common rescaling, proving injection. Hence all q cluster points coincide and q(t_n) converges, with every dominant c_j along with it.

For any subdominant color i, (5) with q convergence gives \(Y_{n,i}/h_i(t_n)\to V_i\) a.s. for a finite positive V_i. If two cluster-point constants b,b' of c_i yielded the same marginal limit, then bV_i and b'V_i would have identical laws. This forces b=b': a finite positive random variable has a unique scale, since the contrary would imply a probability law of log V_i invariant under a nonzero additive translation (impossible for a finite probability measure), or by comparing a positive finite quantile. Thus every subdominant c_i converges too. Counts differ asymptotically by factor m_i via (9), completing necessity for either family.

Using (8), a color with finite E[U_i log_+U_i] has \(h_i(t)e^{-m_i t}\to d_i>0\), whereas an infinite-log color has that limit0. If both types occur the ratio \(h_i(t)^{1/m_i}/h_j(t)^{1/m_j}\) tends to0 or∞, while convergence of all c_i to positive finite would force this ratio at t_n to a finite positive constant (because the common nth power factors cancel). This recovers the source Theorem2.3's mixed-moment impossibility. All-finite gives the main theorem, all-infinite can either allow pure-power limits or preclude them, according to the criterion. Example: all reinforcement laws identical with finite positive mean but infinite log moment, all m_i equal, all h_i identical, so q_j=1/K and all c_i=M/K, giving pure-power proportions with independent mixing laws (4). The next construction shows an opposite possibility with two equal means, rather than assuming that no all-infinite result can exist.

## 5. Two equal-mean integer reinforcement laws with a.s. oscillatory proportions

We exhibit an urn with K=2, m_1=m_2=1 in which almost surely liminf N_{n,1}/n=0 and limsup N_{n,1}/n=1, and the same for Y_{n,1}/(Y_{n,1}+Y_{n,2}). The positive initial masses may be arbitrary; no additional drift or dependence is involved. These are homogeneous iid reinforcement laws, both with infinite log moment, and indeed integer-valued marks are possible.

Let b_j=10^{-j}, j≥1. Choose integer L_j>1 strictly increasing, with ℓ_j=log L_j to be specified inductively, write ℓ_0=0. To color1 assign all odd j, to color2 all even j. For color i give atom L_j probability b_j/L_j for its assigned j, atom1 probability \(1-\sum_{j\text{ assigned }i}b_j\), and atom0 remaining probability. This is a probability law since \(\sum b_j/L_j\le\sum b_j\); its mean exactly1. The base atom at1 has probability at least 8/9 for each color.

For these laws write \(\phi_i(v)=1-E e^{-vU_i}\) and
\[
D_i(T)=\int_{e^{-T}}^1\left(\frac1{\phi_i(v)}-\frac1v\right)dv,\quad T\ge0.
\]
The inverse growth times in (1) satisfy
\[
t_i(e^T):=h_i^{-1}(e^T)=T+D_i(T).
\tag{14}
\]
Also let \(r_i(T)=1-\phi_i(e^{-T})/e^{-T}\in[0,1)\). Under mean1, for a positive atom at L with mean contribution b, its contribution to r_i equals
\[
b\left[1-\frac{1-e^{-z}}z\right],\quad z=L e^{-T},
\]
and zero atom contribution vanishes. The bracket lies in [0,1] and is at most z/2 (by \(1-e^{-z}\ge z-z^2/2\)), and is at least \(1-e^{-2}\) when z≥e². Hence for all T≥0, from the base atom at1 alone,
\[
\phi_i(e^{-T})/e^{-T}\ge(8/9)(1-e^{-1})>1/2.
\]
It follows that \(D_i'(T)=r_i(T)/(1-r_i(T))\in[0,1)\), so |D_1(T)−D_2(T)|≤T. We may use the looser bound 2T below. This upper bound is independent of the still unchosen later L_j.

At step j, set \(T_j^0=\ell_{j-1}+\log(100/b_j)\). Choose L_j so large that \(\ell_j-2>T_j^0\) and
\[
0.7\, b_j(\ell_j-2-T_j^0)>2T_j^0+j,\qquad b_j\ell_j\ge j.
\tag{15}
\]
Integers satisfying both inequalities exist. Consider T throughout [T_j^0,ℓ_j−2] in final distributions, and let i be the color assigned j. The j-th atom has z=L_j e^{-T}≥e² and contributes at least \((1-e^{-2})b_j\) to r_i(T). Every earlier atom, including atom1, has z≤L_{j-1} e^{-T}≤b_j/100 (use L_0=1 for j=1), so the total earlier contribution to either r, bounded using total mean at most1, is at most b_j/200. The total mean of all later atoms in either color is at most \(\sum_{k>j}b_k=b_j/9\), hence their contribution to the other color's residual is at most b_j/9. Therefore
\[
r_i(T)-r_{3-i}(T)\ge b_j(1-e^{-2}-1/200-1/9)>0.7 b_j.
\]
For the final inequality use, e.g., \(e^2>7\) from its positive power series, giving \(1-1/7-1/200-1/9>0.7\). Since \(D_i'-D_{3-i}'=(r_i-r_{3-i})/[(1-r_i)(1-r_{3-i})]\ge r_i-r_{3-i}\), integrate over this interval and use the prior uniform bound to get
\[
D_i(\ell_j-2)-D_{3-i}(\ell_j-2)>j.
\tag{16}
\]
This estimate is robust to all future atom choices, whose total mean was already counted. Both colors have \(E[U\log_+U]=\infty\) by \(b_j\ell_j\ge j\) on their infinitely many assigned indices.

Set \(R_j=e^{\ell_j-2}\), \(s_j=t_i(R_j)\) for the assigned color i. Relation (14) and (16) give \(t_{3-i}(R_j)<s_j-j\). At the earlier time \(t_{3-i}(R_j)\), h_{3-i}=R_j; at s_j, h_i=R_j. From the derivative bound (2) together with the displayed uniform φ(v)/v>1/2 for v≤1, growth satisfies \(d\log h_{3-i}/dt>1/2\) for t≥0. Consequently
\[
\frac{h_{3-i}(s_j)}{h_i(s_j)}>e^{j/2}.
\]
The deterministic dominant fraction \(q_i(s_j)=h_i(s_j)/(h_i(s_j)+h_{3-i}(s_j))\) thus tends to zero along its assigned j, and the other fraction tends to1. The j index alternates, and s_j tends to∞ since R_j grows without bound. 

To transfer this to integer sample sizes, choose \(n_j=\lfloor H(s_j)\rfloor\) for large j, where H=h_1+h_2. Since H→∞ and \(H'(t)/H(t)>1/2\), equation (3) implies \(t_{n_j}-s_j\to0\): integrate the logarithmic derivative between them, using \(H(t_{n_j})/H(s_j)\to1\). Each log h_i derivative is bounded above by1, so replacing s_j by t_{n_j} preserves the vanishing/dominating q fractions. If needed choose increasing subsequences of n_j, which diverge; no monotonicity of all s_j is required. By (12), along each subsequence q_i(t_n)→0 the actual allocation fraction tends a.s. to0, while along q_i→1 it tends a.s. to1 (the W factors are fixed strictly positive). The same conclusion holds for mass fractions by (12) and total mass/n→1. This proves the claimed liminf and limsup. In particular equal expected reinforcement alone, with only integrability and both log moments infinite, does not ensure a limiting urn proportion, even though finite log moments do give convergence. This is not a contradiction to classical bounded or LlogL models.

## 6. Prior and exact scope

Classical single-color Seneta–Heyde normalizations, including the inverse Laplace exponent construction, fall under general continuous-state branching theory: Grey 1974, *Asymptotic behaviour of continuous time, continuous state-space branching processes*, J. Appl. Probab.11, and later CSBP work. We give a direct proof for this simple rate-mass pure upward jump model rather than rebrand those results. The discrete-time urn source Zhang–Hu–Cheung–Chan (2014) Theorem2.3 explicitly addresses necessity of powers and mixed-log-moment obstruction, hence those particular conclusions are not new. Its integer law and Remark3.2 full LlogL extension are addressed by the prior companion. The current additional claim is explicit finite-mean discrete normalizations with moving multi-dominant weights, exact criterion for nontrivial pure-power convergence, and the exhibited homogeneous equal-mean oscillatory urn under both infinite log moments.

Conventional prior searches 26 Dec 2026 for the source title and DOI, randomly reinforced urn Seneta normalization, infinite log moments, and fractional-mass limit distributions identified the source and general CSBP/urn literature, no matching full discrete clock theorem or explicit alternating-atom construction. Exact DOI and May–Flournoy ID repository checks were previously clear. This screening is limited, particularly older CSBP and urn literature; no priority claim. The result does not cover infinite mean, nonhomogeneous mark laws, sign-changing reinforcement, unbounded number of colors, or second-order fluctuations. No external review or formal verification.
