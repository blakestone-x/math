# Aldous's 1991 conjecture on meeting times for arbitrary finite Markov chains

Blake Stone — January 1, 2027

## Abstract

We prove Conjecture 1 in David Aldous's *Meeting times for independent Markov chains* (1991), which asks whether the worst expected meeting time of two independent copies of any finite irreducible continuous-time Markov chain is universally bounded by the number of states times the largest single-chain expected hitting time. No reversibility, uniform stationary law, rate lower bound, laziness, or sector condition is required. In fact, writing \(N\) for the number of states, \(H\) for the largest expected hitting time, and \(R\) for the resistance diameter of the additive reversible symmetrization with stationary mass normalized to one, we show
\[
 \sup_{x,y}E_{x,y}T_M\le\left(\frac34+\frac{\log3}{2}\right)R
 \le\left(\frac32+\log3\right)(N-1)H.
\]
The proof first constructs a bounded-energy symmetric unit flow using expected directed passages between each pair of states. A resistance inequality then yields both uniform density smoothing for the original nonreversible semigroup and a Dirichlet gap for its independent product killed on the diagonal. These two estimates give an explicit exponential meeting tail. The order \(NH\) is necessary, as already suggested by Aldous's directed-cycle example.

## 1. The original question and the theorem

Let \(V\) be a finite set of \(N\ge2\) states, let \(Q=(q_{ij})\) be the generator of an irreducible continuous-time Markov chain, and let \(\pi=(\pi_i)_{i\in V}\) be its stationary probability distribution. Thus \(q_{ij}\ge0\) for \(i\ne j\), \(q_{ii}=-\sum_{j\ne i}q_{ij}\), and \(\pi_i>0\). The off-diagonal rates are arbitrary finite nonnegative real numbers. The chain and all its independent copies are considered in continuous time.

For a single chain \(X\), define its first hitting time of \(y\) by \(T_y=\inf\{t\ge0:X_t=y\}\), and let
\[
 h(x,y)=E_x T_y,\qquad H=\max_{x,y\in V}h(x,y).
\]
For two independent copies \(X,Y\), with respective initial states \(x,y\), let
\[
 T_M=\inf\{t\ge0:X_t=Y_t\},\qquad
 \tau_M=\max_{x,y\in V}E_{x,y}T_M.
\]
For \(N=1\), both quantities are zero; hence we assume \(N\ge2\). In this setting \(0<H<\infty\).

In D. J. Aldous [1], *Meeting times for independent Markov chains*, Stochastic Processes and their Applications **38** (1991), 185–193, Proposition 1 bounds \(\tau_M\) by a constant times \(H\) in the reversible case. On printed p. 187, immediately following Proposition 1 and the directed-cycle Example 2, Conjecture 1 asks for a universal constant \(K\) such that \(\tau_M\le K N H\) for all chains, without reversibility. The source records a weaker \(N^3\) bound. The formulation is repeated as still open in Billey–Burdzy–Pal–Sagan [2, Remark 3.5, p. 1737] (2015). The present theorem addresses that exact continuous-time conjecture, not the different harmonic-mean conjecture for reversible chains in [1, Conjecture 2] (also Aldous–Fill Open Problem 14.8).

Let \(Q^*\) denote the adjoint generator in \(L^2(\pi)\), with \(q^*_{ij}=\pi_j q_{ji}/\pi_i\) for \(i\ne j\), and set \(Q_s=(Q+Q^*)/2\). Write
\[
 c_{ij}=\frac{\pi_iq_{ij}+\pi_jq_{ji}}2=c_{ji}\qquad(i\ne j).
 \tag{1}
\]
These are the electrical conductances of \(Q_s\) with vertex mass \(\pi\). The graph of positive \(c_{ij}\) is connected by irreducibility. Its Dirichlet energy for a real function \(f:V\to\mathbb R\) is
\[
 \mathcal E(f)=\sum_{\{i,j\}:c_{ij}>0}c_{ij}(f_i-f_j)^2
 =-\langle f,Q_s f\rangle_\pi
 =-\langle f,Qf\rangle_\pi
 =-\langle f,Q^* f\rangle_\pi.
 \tag{2}
\]
An unordered edge is counted once. The final equalities follow from symmetry of the real inner product and the definition of \(Q_s\). Define the effective resistance by its Dirichlet variational formula
\[
 R_s(x,y)=\sup_{\mathcal E(f)>0}\frac{(f_x-f_y)^2}{\mathcal E(f)},\qquad
 R=\max_{x,y\in V}R_s(x,y).
 \tag{3}
\]
This convention is the usual network resistance, with no extra factor of two, because of the energy convention in (2). In particular \(0<R<\infty\).

**Theorem 1 (full positive answer to Aldous's Conjecture 1).** For every such generator,
\[
 \boxed{\quad \tau_M\le
       \left(\frac34+\frac{\log3}{2}\right)R
       \le\left(\frac32+\log3\right)(N-1)H.\quad}
 \tag{4}
\]
In addition, for every \(t\ge R/4\),
\[
 \boxed{\quad
 \sup_{x,y}P_{x,y}(T_M>t)
 \le\min\{1,\,3\exp[-2(t-R/4)/R]\}.\quad}
 \tag{5}
\]
The universal coefficient in (4) is not asserted optimal. The linear dependence on \(N\) in the bound by \(NH\) cannot be improved in order.

The proof is self-contained apart from elementary finite-state Markov chain and electrical network arguments, which are also derived in the needed normalizations below. In particular no comparison of nonreversible eigenvalues or pointwise transition probabilities to those of a reversible chain is assumed.

## 2. Directed occupation and a symmetric flow bound

The first ingredient is the following direct passage-to-resistance estimate.

**Lemma 2.** For any distinct \(x,y\in V\),
\[
 R_s(x,y)\le (N-1)\,[h(x,y)+h(y,x)].
 \tag{6}
\]

*Proof.* For any target \(i\) define \(u_i(a)=h(a,i)\). The usual first-jump equations give \((Q u_i)(a)=-1\) when \(a\ne i\), and \(u_i(i)=0\). Since \(\pi Q=0\) and \(\pi_i>0\), the equation at \(i\) is determined:
\[
 Q u_i=-\mathbf1+\pi_i^{-1}\mathbf1_{\{i\}} .
 \tag{7}
\]
For the walk started at \(x\), denote its expected occupation at \(i\) before hitting \(y\) by
\[
 G_y(x,i)=E_x\int_0^{T_y}\mathbf1_{\{X_t=i\}}\,dt.
\]
Apply the stopped finite-state Dynkin formula to \(u_i\) at \(T_y\). This is justified first at \(T_y\wedge L\) and then by boundedness of \(u_i,Q u_i\) and integrability of \(T_y\). Since \(X_{T_y}=y\), (7) gives the exact identity
\[
 G_y(x,i)=
 \pi_i\,[h(x,y)+h(y,i)-h(x,i)].
 \tag{8}
\]
The formula holds also for \(i=y\), when both sides vanish. Exchanging \(x,y\) makes the last two terms cancel on adding:
\[
 G_y(x,i)+G_x(y,i)=
 \pi_i\,[h(x,y)+h(y,x)] \qquad(i\in V).
 \tag{9}
\]
This is the familiar occupation formula for a commute, proved here in the original nonreversible chain.

Write \(F^{xy}_{ij}\) for the expected number of jumps \(i\to j\) before \(T_y\) for a walk started at \(x\), counting the terminal jump but no subsequent jumps. The usual intensity formula, or an application of the compensated jump-count martingale stopped at \(T_y\wedge L\) followed by monotone convergence, gives
\[
 F^{xy}_{ij}=q_{ij}G_y(x,i)\qquad(i\ne j).
 \tag{10}
\]
These finite nonnegative numbers obey expected flow conservation. For each sample path up to the hitting time, departures minus arrivals at state \(i\) equal \(\mathbf1_{\{i=x\}}-\mathbf1_{\{i=y\}}\); taking expectations gives
\[
 \sum_{j\ne i}(F^{xy}_{ij}-F^{xy}_{ji})
       =\mathbf1_{\{i=x\}}-\mathbf1_{\{i=y\}}.
 \tag{11}
\]
Equations (9),(10) also give
\[
 F^{xy}_{ij}+F^{yx}_{ij}
       =\pi_iq_{ij}\,[h(x,y)+h(y,x)].
 \tag{12}
\]
Here the two passages need not be on the same sample path; only their expectations are used.

On the undirected graph in (1) form the antisymmetric flow
\[
 J_{ij}=\frac12\{F^{xy}_{ij}-F^{xy}_{ji}
                   -F^{yx}_{ij}+F^{yx}_{ji}\},\qquad J_{ji}=-J_{ij}.
 \tag{13}
\]
This is the average of the net forward passage and the reversed net return. By (11) its divergence is \(+1\) at \(x\), \(-1\) at \(y\), and zero elsewhere. Write \(C_{xy}=h(x,y)+h(y,x)\). From nonnegativity of all \(F\)'s and (12),
\[
 |J_{ij}|\le\frac12(F^{xy}_{ij}+F^{xy}_{ji}
                     +F^{yx}_{ij}+F^{yx}_{ji})
             =C_{xy}c_{ij}.
 \tag{14}
\]
In particular \(J_{ij}=0\) whenever the symmetric edge is absent.

Orient each edge with nonzero \(J\) in its positive direction, so the directed edge loads are nonnegative. If there is a directed cycle of positive loads, subtract the smallest load on that cycle from every edge of the cycle. This preserves divergence, never increases any edge load, and removes at least one positive edge. Because the graph is finite, after finitely many such subtractions there are no directed cycles. Denote the resulting antisymmetric flow by \(J'\); it remains a unit \(x\)-to-\(y\) flow, and
\[
 |J'_{ij}|\le |J_{ij}|\le C_{xy}c_{ij}.
 \tag{15}
\]

For clarity, the resulting acyclic flow decomposes as a nonnegative combination of directed simple \(x\)-to-\(y\) paths with coefficients summing to one. To see this, any nonempty acyclic support has a source with no incoming edge and a sink with no outgoing edge. Flow conservation implies that every such nonisolated source is \(x\) and every such nonisolated sink is \(y\). Thus every positive edge belongs to a directed path from \(x\) to \(y\). Subtract the minimum load along one such path, record that path with the subtracted coefficient, and repeat until there is no support. At each subtraction divergence changes only at \(x,y\) by the recorded amount; the remaining divergence at \(x\) is its outgoing load since it has no incoming edges, and is nonnegative. Hence the procedure terminates and the coefficients sum to the original divergence one. Each path has at most \(N-1\) edges. Consequently
\[
 \sum_{\{i,j\}}|J'_{ij}|\le N-1 .
 \tag{16}
\]
Here and below sums of these absolute loads are over unordered edges.

The energy of this unit flow is bounded by
\[
 \sum_{\{i,j\}:c_{ij}>0}\frac{|J'_{ij}|^2}{c_{ij}}
 \le C_{xy}\sum_{\{i,j\}}|J'_{ij}|
 \le C_{xy}(N-1)
 \tag{17}
\]
by (15),(16). To check the associated resistance bound without invoking an additional variational theorem, fix \(f\), orient the edges in any chosen manner, and use divergence:
\[
 f_x-f_y=\sum_{\{i,j\}}J'_{ij}(f_i-f_j).
\]
Weighted Cauchy–Schwarz in this expression shows that \((f_x-f_y)^2\) is at most the product of the flow energy in (17) and \(\mathcal E(f)\). Taking the supremum in (3) proves (6). \(\square\)

By maximizing (6) we obtain
\[
 R\le 2(N-1)H.
 \tag{18}
\]
The averaging in (13) is useful: each directed passage separately could give a less precise uniform edge bound, whereas the sum of the two occupations is exactly stationary in (9). The removal of circulations in the averaged antisymmetric flow is equally essential to control the length-weighted energy by \(N-1\).

## 3. Uniform density smoothing with no stationary-mass penalty

A direct consequence of the resistance definition (3) is the oscillation inequality
\[
 (\max_i f_i-\min_i f_i)^2\le R\,\mathcal E(f).
 \tag{19}
\]
We apply this not to transition probabilities of the reversible chain, but to evolving densities of the original chain.

Fix any initial probability \(\nu\) on \(V\). For \(t\ge0\) let \(p_t\) be the law of \(X_t\) started from \(\nu\), and write its density with respect to \(\pi\) as \(g_t(i)=p_t(i)/\pi_i\). It is nonnegative, \(\langle g_t,\mathbf1\rangle_\pi=1\), and \(g_t\) solves the forward density equation \(\dot g_t=Q^*g_t\). Put \(v_t=g_t-\mathbf1\), and let
\[
 A(t)=\|v_t\|_{L^2(\pi)}^2.
\]
Since \(v_t\) has zero mean, if \(M_t=\max v_t\), \(m_t=\min v_t\), we have
\[
 A(t)=E_\pi v_t^2
 \le M_t E_\pi(v_t)_+-m_t E_\pi(v_t)_-
 =(M_t-m_t) E_\pi(v_t)_+
 \le M_t-m_t .
 \tag{20}
\]
The last inequality uses \(E_\pi(v_t)_+\le E_\pi g_t=1\), and the equality of the positive and negative part means. This is the step that uses probability densities rather than general mean-zero functions. Squaring (20) and applying (19) gives
\[
 A(t)^2\le R\mathcal E(v_t).
\]
Differentiation in the finite-dimensional space, using (2), yields
\[
 A'(t)=2\langle v_t,Q^* v_t\rangle_\pi
      =-2\mathcal E(v_t)\le-2A(t)^2/R.
 \tag{21}
\]
If \(A(t)\) ever vanishes, the density is already stationary and remains so. Otherwise integrate the inequality for its reciprocal. For every \(t>0\),
\[
 A(t)\le \frac{1}{A(0)^{-1}+2t/R}\le \frac R{2t}.
\]
In particular the following bound holds for all initial probabilities, including a point mass at a state with arbitrarily small stationary weight:
\[
 \boxed{\qquad \|g_t\|_{L^2(\pi)}^2=1+A(t)
                  \le 1+\frac R{2t}\qquad(t>0).\qquad}
 \tag{22}
\]
This avoids the factor \(\log(1/\pi_{\min})\) which a direct spectral-gap mixing estimate could introduce. For example it immediately gives the total variation estimate
\(\|p_t-\pi\|_{\rm TV}\le \frac12\sqrt{R/(2t)}\), although the stronger density estimate (22) is what we use next.

## 4. The independent product killed on the diagonal

Let \(\mu=\pi\otimes\pi\) and denote the independent product generator by
\[
 \mathcal Q=Q\otimes I+I\otimes Q.
\]
Its diagonal set is \(\mathcal D=\{(i,i):i\in V\}\). We regard a function on the off-diagonal set \(\mathcal D^c\) as a function on \(V\times V\) by extending it by zero on \(\mathcal D\). The killed semigroup on this subspace is
\[
 \mathcal K_t f(i,j)=
 E_{i,j}[f(X_t,Y_t)\mathbf1_{\{T_M>t\}}]\qquad(i\ne j),
\]
and its extension is zero at \(i=j\). Its generator is the principal submatrix of \(\mathcal Q\) restricted to \(\mathcal D^c\), with its original diagonals, since the rates entering \(\mathcal D\) kill the process. For any real function \(f\) on the full product, the symmetric quadratic energy is
\[
 -\langle f,\mathcal Q f\rangle_\mu
   =\sum_j\pi_j\,\mathcal E(f(\,\cdot\,,j))
     +\sum_i\pi_i\,\mathcal E(f(i,\,\cdot\,)).
 \tag{23}
\]
This follows simply from (2) applied to each coordinate with the other coordinate fixed. If \(f\) vanishes on \(\mathcal D\), (23) is also the quadratic form of the killed generator: the contributions of rows inside \(\mathcal D\) vanish after multiplication by \(f=0\). For every fixed \(j\), the slice \(f(\cdot,j)\) is zero at \(j\). Thus (3) gives
\[
 |f(i,j)|^2\le R\,\mathcal E(f(\,\cdot\,,j))
 \qquad(i,j\in V).
\]
Summing with \(\pi_i\pi_j\) gives
\[
 \|f\|_{L^2(\mu)}^2\le R\sum_j\pi_j\,\mathcal E(f(\,\cdot\,,j)).
\]
The same argument fixing the other coordinate gives
\[
 \|f\|_{L^2(\mu)}^2\le R\sum_i\pi_i\,\mathcal E(f(i,\,\cdot\,)).
\]
Adding the two inequalities and using (23) proves the Dirichlet coercivity bound on the killed subspace:
\[
 -\langle f,\mathcal Q f\rangle_\mu
       \ge \frac{2}{R}\|f\|_{L^2(\mu)}^2.
 \tag{24}
\]
Using both slices is necessary for the factor two.

For a real \(f\) on this subspace let \(f_t=\mathcal K_t f\). Differentiate the squared norm as in (21) and use (24):
\[
 \frac{d}{dt}\|f_t\|_{L^2(\mu)}^2
      \le-\frac4R\|f_t\|_{L^2(\mu)}^2.
\]
Integrating and taking square roots gives
\[
 \boxed{\qquad
       \|\mathcal K_t f\|_{L^2(\mu)}
                    \le e^{-2t/R}\|f\|_{L^2(\mu)}.\qquad}
 \tag{25}
\]
No self-adjointness of the killed generator is needed: the argument uses its symmetric part only, and (24) was proved for the actual nonreversible product energy. In particular, with \(\mathbf1_{\mathcal D^c}\) as the initial function, the survival function starting from \((i,j)\) is \((\mathcal K_t\mathbf1_{\mathcal D^c})(i,j)\); (25) bounds its \(L^2(\mu)\) norm by \(e^{-2t/R}\).

## 5. Combine smoothing with killing

Start the two independent chains at arbitrary \(x,y\). Fix a deterministic burn-in time \(b>0\). The law of \((X_b,Y_b)\) for the unconditional independent pair has density \(g_b^x\otimes g_b^y\) with respect to \(\mu\). Its \(L^2(\mu)\) norm is the product of the two individual norms, and (22) gives the uniform bound
\[
 \|g_b^x\otimes g_b^y\|_{L^2(\mu)}
                  \le 1+\frac R{2b}.
 \tag{26}
\]
If the first meeting time is larger than \(b+s\), there is no meeting on the subinterval \([b,b+s]\). We need not condition on avoiding a meeting before \(b\), which would distort the densities. Instead the ordinary Markov property at deterministic time \(b\) yields the unconditional upper bound
\[
 \begin{aligned}
 P_{x,y}(T_M>b+s)
 &\le\langle g_b^x\otimes g_b^y,\,
              \mathcal K_s\mathbf1_{\mathcal D^c}\rangle_\mu\\
 &\le \left(1+\frac R{2b}\right)e^{-2s/R}.
 \end{aligned}
 \tag{27}
\]
The first inequality also holds if the pair is on the diagonal at time \(b\), since the killed function is then zero. The second follows from Cauchy–Schwarz and (25),(26).

Taking \(b=R/4\) and bounding a probability by one proves (5). Integrating for the mean, for any \(b>0\) and \(C_b=1+R/(2b)\ge1\) we obtain
\[
 \begin{aligned}
 E_{x,y}T_M
 &\le b+\int_0^\infty\min\{1,C_b e^{-2s/R}\}\,ds\\
 &=b+\frac R2(1+\log C_b).
 \end{aligned}
 \tag{28}
\]
The equality follows by splitting the integral at \((R/2)\log C_b\). Taking \(b=R/4\) bounds the right side by \((3/4+\log3/2)R\), uniformly for every start. Together with (18), this proves (4) and the full conjectured order. We retain the simple rational burn-in choice rather than claiming optimality of the numerical coefficient. \(\square\)

## 6. Sharp order and an asynchronous discrete-time consequence

The directed cycle from [1, Example 2] proves the sharp order in \(N\). On the cycle \(V=\mathbb Z/N\mathbb Z\), let each state jump at rate one to its clockwise successor. Then \(h(x,y)\) is the clockwise cyclic distance, and \(H=N-1\). For two independent walks, their difference is the continuous-time symmetric walk whose two signs jump at rate one (for \(N=2\) both signs connect the same other state, at total rate two). The mean time of that difference to hit zero from \(k\in\{0,\ldots,N-1\}\) is
\[
 u(k)=\frac{k(N-k)}2.
\]
Indeed \(u(0)=u(N)=0\) and the difference equation \(u(k-1)+u(k+1)-2u(k)=-1\) holds at every interior index; uniqueness follows from the finite killed chain equations. Hence
\[
 \tau_M=\frac12\left\lfloor\frac{N^2}{4}\right\rfloor,\qquad
 \frac{\tau_M}{NH}\longrightarrow\frac18 .
 \tag{29}
\]
This verifies directly the scaling already identified in the source. It rules out a universal \(o(N)H\) bound, although no assertion is made that this cycle maximizes the ratio.

For an irreducible discrete-time Markov chain with transition matrix \(P\), without any aperiodicity assumption, run two copies using asynchronous fair updates: at each discrete step choose one of the two walkers with probability \(1/2\), independently of the past, and apply one \(P\)-transition to that walker only. Let \(M_{\rm async}\) be their discrete meeting step and let \(H_{\rm disc}\) denote the maximal ordinary single-chain expected hitting step count. Uniformization with independent rate-one clocks for the individual walkers makes the continuous process exactly two independently evolving copies of \(Q=P-I\), including possible self-loops at clock rings. The single-chain continuous-time hitting expectation equals the discrete expectation \(H_{\rm disc}\) since the intervening exponential mean-one waiting times are independent of transitions. The union clock has rate two, independent of its fair walker labels and all transition outcomes. The continuous meeting time is the sum of \(M_{\rm async}\) independent mean-\(1/2\) exponential waiting times, so \(E M_{\rm async}=2E T_M\). Thus (4) implies
\[
 \sup_{x,y}E_{x,y} M_{\rm async}
       \le (3+2\log3)(N-1)H_{\rm disc}.
 \tag{30}
\]
We do not assert the same for arbitrary synchronous discrete chains; indeed periodic deterministic cycling may prevent those walkers from ever meeting. The original conjecture in [1] was continuous time.

## 7. Prior scope and references

[1] David J. Aldous, *Meeting times for independent Markov chains*, Stochastic Processes and their Applications **38** (1991), 185–193, DOI [10.1016/0304-4149(91)90090-Y](https://doi.org/10.1016/0304-4149(91)90090-Y), accessible original manuscript [UC eScholarship](https://escholarship.org/uc/item/6cp6s1hc). The printed p. 187, Conjecture 1, is the exact question proved here. The source's Proposition 1 covers reversible chains without the \(N\)-factor and its Example 2 gives the directed-cycle scaling. These are explicitly prior results.

[2] Sara Billey, Krzysztof Burdzy, Soumik Pal and Bruce E. Sagan, *On meteors, earthworms and WIMPs*, Annals of Applied Probability **25** (2015), 1729–1779, DOI 10.1214/14-AAP1035, [arXiv:1308.2183](https://arxiv.org/abs/1308.2183), Remark 3.5 (printed p. 1737) restates Aldous's exact Conjecture 1 for arbitrary chains as unresolved. The arXiv version dates to 2013.

[3] D. A. Levin, Y. Peres, with contributions by E. L. Wilmer, *Markov Chains and Mixing Times*, 2nd ed., American Mathematical Society, 2017, Chapter 9 on reversible electrical networks and Chapter 10 on hitting times; the book's additive reversibilization is classical. Finite-state intensity, hitting-time, and resistance arguments used here are given their exact normalizations directly in §§2–4; no novelty for the individual classical identities or the electrical method independently of their combination is claimed.

Recent adjacent work explicitly distinguished from the present question includes the reversible harmonic-mean meeting conjecture (Aldous [1, Conjecture 2] and Aldous–Fill Open Problem 14.8), for which contemporary work includes Sen Cao (Zenodo 24821986, December 4, 2026) and Lluis Eriksson, *The sharp failure of Aldous's harmonic mean conjecture for meeting times*, AIRR ARR-2026-33EBB4FNNE8EN9Q0 v2 (December 27, 2026). The directly checked AIRR abstract treats reversible extremal ratios and says expressly that it concerns that harmonic-mean conjecture. The two conjectures differ in hypotheses, direction and quantities. No claim is made here for the harmonic-mean conjecture. A contemporary Berkeley 2026 dissertation on local time, *Aspects of Local Time Processes with Applications* ([EECS-2026-169](https://www2.eecs.berkeley.edu/Pubs/TechRpts/2026/EECS-2026-169.pdf), §2.5) proves a symmetrization upper bound for the different **cover** time, not the independent meeting-time bound. Huang–Mao's 2018 *Variational principles of hitting times for non-reversible Markov chains*, J. Math. Anal. Appl. **468**, 959–975, DOI 10.1016/j.jmaa.2018.08.036, develops general hitting-time/symmetrization comparison principles, rather than this product meeting-time assertion. Their work and earlier network symmetrization results are related classical and modern context.

Current targeted source searches including the original author, title, exact conjecture wording, nonreversible meeting times, and hitting-time/symmetrization comparisons identified [1], [2] and the above adjacent work. Broad own-repository author, theorem and terminology searches found nearby coalescence and antivoter work but no matching statement; raw WRS (14,045 entries) and AIRR (5,170 entries) exact title/author/conjecture/meeting-time semantic searches found only the distinct AIRR harmonic-mean result above. The priority search therefore found no exact antecedent to (4) for arbitrary continuous-time generators, but this is a scoped search assessment, not a claim of exhaustiveness.
