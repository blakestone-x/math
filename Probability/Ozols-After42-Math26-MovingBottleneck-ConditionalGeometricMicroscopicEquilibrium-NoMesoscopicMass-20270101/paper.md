---
title: "Microscopic equilibrium behind a moving bottleneck: conditional geometric queues and exclusion of mesoscopic mass"
author: "Blake Stone"
date: "January 1, 2027"
---

## Abstract

For the stationary complete-graph zero-range model with one slow server replaced uniformly at rate \(\mu_n\sim\lambda/n\), Ozols (December 31, 2026) established the limiting law of ranked macroscopic occupancies, answering After42 question math-26. His paper explicitly leaves the distribution of small queues and total mass not captured by coordinatewise convergence undetermined. Using his macroscopic theorem as an input, we determine the joint microscopic and macroscopic stationary limit. Conditional on the macroscopic state, the empirical distribution of finite occupancies converges to a geometric law with mean exactly the residual mass density. Thus no positive mass is lost at mesoscopic scales between the finite queues and the macroscopic atoms. Any fixed finite collection of tagged queues converges jointly with the macroscopic state to conditionally independent stationary \(M/M/1\) queue processes on the original time scale. The proof combines the classical mean-field nonlinear birth–death flow with a countable-state entropy argument and a stationary second-moment identity. A one-sided mass inequality and matching *mean* throughput identities suffice to exclude every possible mesoscopic deficiency almost surely.

## 1. Model and the macroscopic input

Fix \(0<r<1\), \(\rho>r/(1-r)\), \(\lambda>0\), and \(\mu_n>0\) with \(n\mu_n\to\lambda\). There are \(M_n=\lfloor\rho n\rfloor\) particles on \(n\) vertices of the complete graph. Every occupied ordinary site moves one particle at total rate one, and the distinguished bottleneck \(B\), when occupied, moves a particle at rate \(r\). The destination is uniformly chosen among the other \(n-1\) vertices. At independent Poisson rate \(\mu_n\), replace \(B\) by a uniformly chosen vertex. The process has unique stationary distribution \(\pi_n\) on configurations and the bottleneck label, by irreducibility of its finite state space. Unless otherwise stated, the process starts in this stationary law. Denote the occupancy at vertex \(i\) by \(\eta_i\).

This is the exact model of After42 question math-26 [1]. In a paper posted December 31, 2026, Chris Ozols [2, §5, Theorems 5.2–5.4] establishes the limiting ranked macroscopic stationary law. We do not re-claim this result. Rather let

\[
Z_n=(a_n;y_{n,1},y_{n,2},\ldots),\qquad
a_n=\eta_B/n,
\]

where the \(y_{n,j}\) are the ordinary (non-bottleneck) occupancies divided by \(n\), in decreasing order and followed by zeros. Ozols proves

\[
Z_n\Longrightarrow Z=(a;y_1,y_2,\ldots)\sim\nu
\tag{1}
\]

in the coordinatewise topology on the compact state space

\[
\mathcal S_\rho=\{(a;y_1,y_2,\ldots):
a\ge0,\ y_1\ge y_2\ge\cdots\ge0,\ a+\sum_jy_j\le\rho\}.
\]

His limiting \(\nu\) is invariant under an explicit random transformation \(\Psi_T(z)\) of \(z\in\mathcal S_\rho\), where \(T\) is independent exponential of rate \(\lambda\). We recall the precise map, both to specify the answer and for its moment identity. At time zero of this transformation, abandon the old active mass and insert it among the old ordinary masses, start a new active mass at zero, and evolve without resetting for time \(t\). With active mass \(a(t)\), old ordinary masses \(y_j(t)\), total macroscopic mass \(M(t)=a(t)+\sum_j y_j(t)\), and

\[
b(t)=\frac{\rho-M(t)}{1+\rho-M(t)},
\]

the ordinary masses decrease at speed \(1-b(t)\) when positive and are absorbed at zero. The active mass solves the reflected drift \(b(t)-r\) at zero. This is the map in [2, §5.2, Proposition 5.1], in ordinary time rather than the reduced-time coordinate used there. More explicitly, with initial ordinary list \((x_j)\) formed by sorting all coordinates of \(z\), the reduced time \(u\) and functions \(F,A,\tau\) there are

\[
F(u)=\sum_j(x_j-u)_+,\quad q=\rho-r/(1-r),\quad
A'(u)=(1-r)[(q-F(u))_+-A(u)],\quad A(0)=0,
\]

\[
\tau(u)=\int_0^u (1+\rho-F(v)-A(v))\,dv.
\tag{2}
\]

At physical scaled time \(t=\tau(u)\) the new active mass is \(A(u)\), and ordinary masses are \((x_j-u)_+\). This indeed gives the drift just stated, including reflection: \(A\) is zero while \(F\ge q\); once \(F<q\) its derivative is \((1-r)(q-F-A)\); \(du/dt=1/(1+\rho-M)\). Also (2) gives \(A+F\le\rho\) as in [2, (5.1)].

In particular
\[
\Psi_T(Z)\stackrel d=Z.
\tag{3}
\]

Ozols's stationary limit has finitely many positive coordinates almost surely [2, Theorem 5.4] and can have arbitrarily many with positive probability. He explicitly does not determine the small-queue distribution, or total mass from coordinatewise convergence [2, §5.8, printed p.23].

## 2. Results

Let \(P_n\) be the empirical distribution of *unscaled* finite occupancies,
\[
P_n(k)=n^{-1}\#\{i:\eta_i=k\},\qquad k=0,1,\ldots.
\]

For \(d\ge0\) let \(\operatorname{Geom}(d)\) be the probability law on \(\mathbb N_0\) with mean \(d\):
\[
\operatorname{Geom}(d)(k)=\frac1{1+d}\left(\frac d{1+d}\right)^k,
\]
with the usual point mass at zero when \(d=0\).

**Theorem 1 (joint two-scale stationary law).** In exactly this model,
\[
(Z_n,P_n)\Longrightarrow
\left(Z,\operatorname{Geom}\!\left(\rho-a-\sum_j y_j\right)\right),
\qquad Z\sim\nu.
\tag{4}
\]
The empirical probability measure converges in the \(\ell^1\) topology, equivalently total variation, jointly with the coordinatewise macroscopic state.

In particular the limiting empirical mean plus the limiting total mass of positive macroscopic queues equals the full density almost surely. More precisely, for integer \(K\) and \(\delta>0\), put
\[
U_{n,K,\delta}=\frac1n\sum_{i=1}^n \eta_i\,1_{\{K<\eta_i\le\delta n\}}.
\]
Then
\[
\lim_{K\to\infty}\lim_{\delta\downarrow0}\limsup_{n\to\infty}
\mathbb E_{\pi_n} U_{n,K,\delta}=0.
\tag{5}
\]

Thus intermediate occupancies carry no hidden positive mass in this successive-limit sense. The same conclusion holds in probability by Markov. Note that (4) is total variation convergence of the empirical *probability distribution*, not convergence of its untruncated first moment to the residual mean: its untruncated first moment is always \(M_n/n\to\rho\), including macroscopic atoms. Equation (5) specifies the separation precisely.

**Theorem 2 (tagged queue paths on the original time scale).** For each fixed number \(\ell\) of distinct deterministic tagged vertices and horizon \(L>0\), jointly with \(Z_n(0)\) the \(\ell\) tagged occupancy paths on \([0,L]\) converge in distribution (Skorokhod topology on integer-valued càdlàg paths) to \(Z\sim\nu\) and, conditional on \(Z\), \(\ell\) independent stationary \(M/M/1\) queue processes with service rate one and arrival rate
\[
b_Z=\frac{d_Z}{1+d_Z},\qquad d_Z=\rho-a-\sum_j y_j.
\tag{6}
\]
Their common initial law is \(\operatorname{Geom}(d_Z)\). On this unaccelerated horizon \(Z\) is frozen. In particular the unconditional law is generally a mixture, not a claim of independence without conditioning on \(Z\).

## 3. A stationary throughput identity

Write
\[
c_i=1_{\{\eta_i>0\}}\begin{cases}r,&i=B,\\1,&i\ne B,\end{cases}
\qquad C_n=\sum_i c_i,\qquad \rho_n=M_n/n.
\]

When particles move from \(i\) to \(j\ne i\), the sum of squares \(\sum_k\eta_k^2\) changes by \(2(\eta_j-\eta_i+1)\). Resets of the slow site do not change this sum. The generator therefore satisfies the exact identity
\[
\begin{split}
\mathcal L_n\sum_k\eta_k^2
&=2\sum_i c_i\left(\frac{M_n-\eta_i}{n-1}-\eta_i+1\right)\\
&=2\left[\left(1+\frac{M_n}{n-1}\right)C_n
-\frac n{n-1}\big(M_n-(1-r)\eta_B\big)\right].
\end{split}
\tag{7}
\]
Indeed \(\sum_i c_i\eta_i=M_n-(1-r)\eta_B\), including when the bottleneck is empty. Since this is a finite chain started in stationarity, its mean drift is zero. Dividing by \(2n\) and rearranging gives
\[
\left(1+\frac{M_n}{n-1}\right)\mathbb E_{\pi_n}(C_n/n)
=\frac{M_n-(1-r)\mathbb E_{\pi_n}\eta_B}{n-1}.
\tag{8}
\]
The quantity \(C_n/n\) differs from \(1-P_n(0)\) by at most \(1/n\).

Now use the known invariant law (3). Consider the bounded continuous function
\[
V(z)=a^2+\sum_j y_j^2,\qquad z\in\mathcal S_\rho.
\]
Continuity in the coordinatewise topology follows from \(\sum_{j>J}y_j^2\le \rho^2/(J+1)\), since the list decreases. At the instant of the reset in \(\Psi_t\), the total squared mass remains exactly \(V(z)\). Between resets, the individual drift equations in (2) imply, for almost every \(t\),
\[
\frac{d}{dt}V(\Psi_t(z))
=2[(b_{\Psi_t(z)}-1)M(\Psi_t(z))+(1-r)a(\Psi_t(z))]
=:D_V(\Psi_t(z)),
\tag{9}
\]
where \(M(z)=a+\sum_jy_j\) and \(b_z=(\rho-M(z))/(1+\rho-M(z))\). The reflection at zero contributes zero to the derivative of the square. The infinite ordinary list causes no difficulty: the derivatives of positive individual squares have absolute sum bounded by \(2\rho\) at almost every time, since each mass evolves at speed at most one. Integrating and using Tonelli on the absolute derivatives justifies the termwise chain rule for any initial list. Consequently (9) is an integrated identity for every initial state. The measurable derivative \(D_V\) is uniformly bounded.

Take \(Z\sim\nu\) and \(T\sim\operatorname{Exp}(\lambda)\) independent. By (3), the expected increment \(V(\Psi_T(Z))-V(Z)\) is zero. By (9), Fubini and exponential survival,
\[
0=\int_0^\infty e^{-\lambda s}\mathbb E D_V(\Psi_s(Z))\,ds
=\lambda^{-1}\mathbb E D_V(Z).
\tag{10}
\]
This argument needs only Ozols's exact invariant random map, not an independently established continuous-time stationarity assertion. Since
\[
(b_z-1)M(z)=(1+\rho)b_z-\rho,
\]
(9)–(10) give
\[
(1+\rho)\mathbb E_\nu b_Z
=\rho-(1-r)\mathbb E_\nu a.
\tag{11}
\]
Comparing (8) and (11), and using the known convergence (1) of the bounded coordinate \(a_n\), yields
\[
\lim_{n\to\infty}\mathbb E_{\pi_n}[1-P_n(0)]
=\mathbb E_\nu b_Z.
\tag{12}
\]
This exact expected throughput equality is the device that will force the absence of mesoscopic lost mass. It does not assume any distribution of small queues.

## 4. The unaccelerated empirical evolution

We next identify subsequential stationary empirical laws without assuming equilibration on the macroscopic time scale.

The space
\[
\mathcal P_\rho=\{p=(p_k)_{k\ge0}:p_k\ge0,\ \sum_kp_k=1,\ \sum_k k p_k\le\rho\}
\]
is compact in \(\ell^1\), with the same topology as coordinatewise convergence. Indeed the tail probability is at most \(\rho/(K+1)\) uniformly, and Fatou preserves the mean bound in every coordinatewise limit. All \(P_n\) belong to this space since their mean is \(\rho_n\le\rho\). Thus \((Z_n,P_n)\) is jointly tight.

We show that for every subsequential empirical limit \(p\), its law is invariant under the deterministic nonlinear birth–death flow
\[
\begin{split}
\dot p_0&=p_1-\phi p_0,\\
\dot p_k&=\phi p_{k-1}+p_{k+1}-(\phi+1)p_k,\quad k\ge1,\\
\phi&=1-p_0 .
\end{split}
\tag{13}
\]
The homogeneous constant-rate zero-range flow (13) is classical (see Graham [3, (5.2)]); the point needed here is that slow relocation and the unknown macro/mesoscopic mass cause no extra term on this time scale.

For clarity, let \(P_n(t,k)=n^{-1}\sum_i1_{\{\eta_i(t)=k\}}\), and denote \(C_n(t)=\sum_i c_i(t)\). The exact generator for \(P_n(k)\) splits into the sum of its departure and arrival contributions:
\[
\frac1n\sum_i\left[
c_i(1_{\{\eta_i=k+1\}}-1_{\{\eta_i=k\}})
+\frac{C_n-c_i}{n-1}(1_{\{\eta_i=k-1\}}-1_{\{\eta_i=k\}})
\right].
\tag{14}
\]
The \(k-1=-1\) indicator is zero when \(k=0\); the departure rate \(c_i=0\) at empty sites. The formula holds even when a single transfer changes two indicators, because the empirical increment is their sum. No reset changes \(P_n\). For each destination, \((C_n-c_i)/(n-1)\) differs uniformly by \(O(1/n)\) from \(\phi_n=1-P_n(0)\), since \(|C_n/n-\phi_n|\le1/n\). Only the bottleneck has different service rate, affecting the departure drift by \(O(1/n)\). Hence (14) equals the right side of (13) with \(p=P_n\), up to \(O(1/n)\), uniformly in state and \(k\).

Each transfer changes a fixed coordinate of \(P_n\) by at most \(2/n\), and the total rate of transfers is at most \(n\). The martingale in the integral form of (14) consequently has quadratic variation expectation at most \(4L/n\) on every fixed unaccelerated interval \([0,L]\). By Doob's inequality it tends to zero in probability in the supremum norm. The coordinate drifts have a deterministic uniform bound. It follows that any finite collection of empirical coordinates is tight on \([0,L]\), with continuous limits (bounded drift integrals plus uniformly vanishing martingales). A diagonal tightness argument gives coordinatewise path limits, and the uniform tail-probability bound on \(\mathcal P_\rho\) upgrades them to \(\ell^1\)-valued continuous limits. For instance, truncate to the first \(K\) coordinates, use finite-coordinate compactness, and the sup-in-time tail bound \(2\rho/(K+1)\) on \(\ell^1\) differences. The càdlàg prelimit empirical paths can be treated in Skorokhod topology; all limits are continuous and convergence in a Skorokhod representation is uniform on bounded horizons.

The integral equations pass to every subsequential limit by uniform coordinate convergence and the uniform drift error. The right-hand side of (13) is Lipschitz as a map on the probability simplex in \(\ell^1\): both birth and death shift operators are bounded, and \(\phi\) is Lipschitz in \(p_0\) and bounded by one. Thus the flow is unique, with the initial empirical limit as starting distribution. Each limiting time marginal has the same law as the initial empirical limit since \(\pi_n\) is stationary. This proves invariance of that random initial law under (13).

The macro state is also frozen on every bounded unaccelerated interval. The reset probability there is \(O(\mu_n L)\to0\). The jump count changing a given queue is dominated by a Poisson random variable of mean \(2L\), since each arrival and departure rate is at most one. A union bound and the exponential Poisson tail show that the maximal change of any queue divided by \(n\) tends to zero in probability uniformly in time. This controls both the active coordinate and the sorted ordinary coordinates. Thus the above empirical-path extraction also holds jointly with a time-constant initial macro limit \(Z\).

## 5. An invariant random law of the flow must be geometric

We give the needed finite-mean justification of the entropy argument for (13), without assuming an exponential occupancy tail. This is a countable-state variant of the homogeneous mean-field entropy calculation in Graham [3, §§5 and 6].

For a deterministic solution \(p(t)\in\mathcal P_\rho\), fix its now deterministic function \(\phi(t)=1-p_0(t)\in[0,1]\). The forward equations (13) are those of a time-inhomogeneous birth–death chain with birth rate \(\phi(t)\) and death rate one when nonempty. For these bounded rates the forward equation is unique in \(\ell^1\), so \(p(t)\) is its law from \(p(0)\). Starting with finite mean \(d\), its mean remains finite (births are dominated by a Poisson process of rate one), and the usual bounded-rate jump expectation formula for the coordinate, justified by integrability of total jumps and the initial mean, gives
\[
d(t)-d(0)=\int_0^t[\phi(s)-(1-p_0(s))]ds=0.
\]
Thus the mean is conserved. If \(d=0\), then \(p\) is identically the unit mass at zero. Otherwise \(\phi(t)>0\) for all \(t\), since a zero \(\phi\) would imply zero mean; \(\phi\) is continuous. For \(t>0\) each \(p_k(t)\) is strictly positive: some finite state has positive initial mass, and for the time-inhomogeneous chain there is positive probability of making any prescribed finite sequence of births and deaths to reach \(k\) and no other jumps, since the birth rate is continuous and stays positive on compact subintervals, and the death rate is one at positive states. On a time interval \([s,t]\) with \(s>0\), therefore, the finitely many logarithms used below are well defined and \(\inf_{[s,t]}\phi>0\).

Let \(H(p)=-\sum_{k\ge0}p_k\log p_k\) be Shannon entropy, with \(0\log0=0\). For all \(p\in\mathcal P_\rho\) it is finite and bounded by the entropy of \(\operatorname{Geom}(\rho)\). This follows from the usual comparison with that geometric law when \(\rho>0\) (if \(\rho=0\) it is immediate): the cross-entropy is bounded by \(\log(1+\rho)+\rho\log((1+\rho)/\rho)\), and nonnegativity of relative entropy gives the bound. Equivalently use finite partitions and then monotone convergence of entropy. In particular the random entropies below are integrable.

Write the probability currents
\[
J_k=\phi p_k-p_{k+1}\qquad(k\ge0),\qquad J_{-1}=0.
\]
Then \(\dot p_k=J_{k-1}-J_k\). For \(K\ge1\) set \(R_K=\sum_{k\ge K}p_k\) and the finite coarse-grained entropy
\[
H_K=-\sum_{k=0}^{K-1}p_k\log p_k-R_K\log R_K.
\]
Here \(\dot R_K=J_{K-1}\) by conservation of total probability. Direct differentiation for \(t>0\) gives
\[
\begin{split}
\dot H_K={}&\sum_{k=0}^{K-2}J_k\log(p_k/p_{k+1})
+J_{K-1}\log(p_{K-1}/R_K)\\
={}&\sum_{k=0}^{K-2}J_k\log(\phi p_k/p_{k+1})
+J_{K-1}\log(\phi p_{K-1}/R_K)
-\log\phi\sum_{k=0}^{K-1}J_k .
\end{split}
\tag{15}
\]
The individual terms in the first sum in the second line are nonnegative, by \((x-y)\log(x/y)\ge0\). For the boundary term, put \(x=\phi p_{K-1}\), \(y=R_K\) and note \(p_K\le y\) and \(J_{K-1}=x-p_K\). If \(x\ge y\), the term is nonnegative. If \(0<x<y\), it is bounded below by \(x\log(x/y)\ge-y/e\), since \(J_{K-1}\le x\) and the log is negative. Consequently
\[
J_{K-1}\log(\phi p_{K-1}/R_K)\ge-R_K/e.
\tag{16}
\]
Also
\[
\sum_{k=0}^{K-1}J_k
=\phi(1-R_K)-[(1-p_0)-R_{K+1}]
=R_{K+1}-\phi R_K.
\]
Its magnitude is at most \(2R_K\le2\rho/K\). On every compact positive time interval, \(\log\phi\) is bounded and this last term in (15) vanishes uniformly as \(K\to\infty\).

Fix \(0<s<t\) and a finite \(J\ge0\). For \(K\ge J+2\), keep the first \(J+1\) nonnegative interior terms of (15), discard the others, and use (16). Integrate and let \(K\to\infty\). Because \(H_K\to H\) by increasingly refined partitions and finite entropy, and the tail errors vanish uniformly, we obtain
\[
H(p(t))-H(p(s))
\ge\int_s^t \sum_{k=0}^J
(\phi p_k-p_{k+1})\log(\phi p_k/p_{k+1})\,du\ge0 .
\tag{17}
\]

Now let \(p(0)\) have any invariant random law for (13) supported on \(\mathcal P_\rho\). For any fixed \(s,t\) as above the two random entropies have the same expectation, which is finite. Thus (17) forces each of its nonnegative integrals to vanish almost surely. Use countably many \(J,s,t\), with positive rational endpoints, and continuity of the terms for positive times on the event of positive mean. We get \(\phi(t)p_k(t)=p_{k+1}(t)\) for every \(k\) and every positive \(t\), almost surely. Hence each \(p(t)\) is geometric, and its parameter is determined by the conserved mean \(d\). On the event \(d=0\) the same conclusion is trivial. Continuity of the flow at zero then gives that the random initial \(p(0)\) itself is geometric almost surely. We have proved the invariant-law characterization without requiring a uniform exponential moment or a quantitative relaxation theorem.

## 6. No mesoscopic deficiency: proof of Theorem 1

Take any subsequence along which \((Z_n,P_n)\Longrightarrow (Z,p)\). Its macro law is \(\nu\) by (1). By §§4–5, there is a random \(d=\sum k p_k\in[0,\rho]\) such that \(p=\operatorname{Geom}(d)\) almost surely.

We relate this empirical mean to the macroscopic mass without any uniform integrability of the original empirical first moments. Let \(z_{n,1}\ge z_{n,2}\ge\cdots\) be the ranked coordinates of all normalized occupancies, obtained by inserting the bottleneck \(a_n\) into the ranked ordinary list, and let \(z_j\) be the corresponding list for \(Z\). Inserting one coordinate is continuous in coordinatewise topology on \(\mathcal S_\rho\) (for example each fixed ordered coordinate is obtained by a minimum/maximum of finitely many suitably ranked entries). For any finite nonnegative integer \(K\) and integer \(J\ge1\),
\[
\sum_{k=0}^K k P_n(k)+\sum_{j=1}^J z_{n,j}
\le \rho_n+\frac{JK}{n}.
\tag{18}
\]
Indeed the first sum counts occupancies at most \(K\) divided by \(n\), the second counts the largest \(J\), and their overlap contributes at most \(JK/n\). Passing to the joint limit gives the corresponding inequality almost surely for every integer \(K,J\). Taking increasing \(K,J\) yields
\[
d+\sum_j z_j\le\rho,\qquad\text{or}\qquad d\le d_Z=\rho-M(Z).
\tag{19}
\]
There could a priori be a positive deficiency in (19) from mass at intermediate occupancies.

But the geometric empirical law has occupied fraction \(1-p_0=d/(1+d)\). By (19), and strict monotonicity of \(x/(1+x)\),
\[
1-p_0=\frac d{1+d}\le\frac{d_Z}{1+d_Z}=b_Z
\quad\text{almost surely}.
\tag{20}
\]
Equation (12) makes the expectations of both sides **equal**, because \(P_n(0)\to p_0\) in distribution and is bounded. Therefore the nonnegative difference in (20) has expectation zero; it vanishes almost surely. Strict monotonicity implies
\[
d=d_Z\qquad\text{almost surely}.
\tag{21}
\]
This establishes the asserted joint law of every subsequence, hence the convergence (4) for the whole sequence.

To prove (5) explicitly, the mass outside the union of sites of occupancy at most \(K\) and the top \(J\) sites is
\[
W_{n,K,J}=\rho_n-\sum_{k=0}^K kP_n(k)-\sum_{j=1}^J z_{n,j}
+O_{n,K,J},
\]
where the overlap satisfies \(0\le O_{n,K,J}\le JK/n\). Every intermediate site counted by \(U_{n,K,\delta}\) that is in the top \(J\) carries mass at most \(\delta\), and all other such sites belong to the complement of that union. Thus
\[
U_{n,K,\delta}\le W_{n,K,J}+J\delta.
\]
Using the joint convergence and boundedness of all these finite sums, for fixed \(K,J,\delta\),
\[
\limsup_n\mathbb E U_{n,K,\delta}\le
\mathbb E\left[\rho-\sum_{k=0}^K kp(k)-\sum_{j=1}^Jz_j\right]+J\delta.
\]
By (21), the expected bracket tends to zero as \(K,J\to\infty\) by monotone convergence of the sums (or bounded convergence of the remaining positive mass). First take \(\delta\downarrow0\) at fixed \(K,J\), then \(J\to\infty\), and then \(K\to\infty\), to prove (5). This completes Theorem 1.

The proof explains why mere weak convergence of the empirical law, together with coordinatewise convergence of the macroscopic law, would not establish the claim. The inequality (19) is one-sided. It becomes an equality because the exact mean throughput in (12) is the same as the mean fluid throughput built into Ozols's macroscopic map.

## 7. Tagged queue paths: proof of Theorem 2

The joint stationary law is invariant under every permutation of vertex labels, since the generator is permutation-equivariant and its stationary law unique. Conditionally on the symmetric state consisting of the active mass and the multiset of ordinary occupancies, the assignment of labels is uniform among its permutations. Equivalently, the law of occupancies of a fixed \(\ell\) distinct named vertices is sampling without replacement from the multiset of all occupancies, jointly with any symmetric state observable. Coupling to sampling with replacement from \(P_n\) costs total variation at most \(\ell(\ell-1)/(2n)\), the chance of drawing a repeated label. Therefore (4) gives the joint initial limit of macro state and tagged occupancies: conditional on \(Z\) the \(\ell\) occupancies are iid \(\operatorname{Geom}(d_Z)\). This is a conditional distribution statement, not unconditional independence.

On any fixed unaccelerated horizon \([0,L]\), as proved in §4 the macroscopic state is frozen in the limit, and the empirical path converges uniformly in \(\ell^1\) in distribution to the unique solution of (13) with initial law \(p=\operatorname{Geom}(d_Z)\). This solution is constant because the geometric law is a fixed point of the birth–death equation with \(\phi=b_Z=d_Z/(1+d_Z)\). Every subsequence thus gives the same joint limit of the empirical path, macro state and initial tagged occupancies. In particular the limiting arrival parameter on that horizon is the random time-constant \(b_Z\).

Here is a direct martingale-problem proof of the dynamic tagged limit. For finite \(n\), each tagged queue has total rate of change at most two. Its initial distribution is tight, since by exchangeability \(\mathbb E\eta_i(0)=\rho_n\le\rho\). The tagged paths are therefore tight in the Skorokhod space: a Poisson bound controls the total number of changes in a finite interval, and bounded rates give a uniform conditional bound on the probability of a change in a short time interval, which is also the usual stopping-time tightness criterion. The chance that any tag is the initial bottleneck is at most \(\ell/n\), and the chance of any reset on \([0,L]\) is at most \(\mu_n L\); both vanish. On the complementary event the service rate of every occupied tagged queue is one. Transfers between two tagged vertices occur at total rate at most \(\ell(\ell-1)/(n-1)\), so their probability on this horizon tends to zero.

For a bounded finitely supported function \(f\) of the tagged occupancy vector \(\mathbf k=(k_1,\ldots,k_\ell)\), the remaining exact generator terms consist of arrivals from non-tagged sites into tag \(i\), with rate
\[
\frac{C_n-\sum_{j\text{ tagged}}c_j}{n-1}
=b_n+O(\ell/n),\qquad b_n=1-P_n(0),
\]
and departures from tag \(i\) to non-tagged sites, with rate
\(1_{\{k_i>0\}}(n-\ell)/(n-1)\). The errors are uniform in the state. Thus their limit generator, for fixed \(Z\), is the product queue generator
\[
L_Z f(\mathbf k)=
\sum_{i=1}^\ell
\left[b_Z(f(\mathbf k+e_i)-f(\mathbf k))
+1_{\{k_i>0\}}(f(\mathbf k-e_i)-f(\mathbf k))\right].
\tag{22}
\]

More explicitly, the finite-chain tagged martingale for \(f\) remains a martingale in the filtration containing the full original state and the empirical path up to that time. Along a convergent subsequence the empirical arrival parameter converges to \(b_Z\) uniformly on the horizon, the generator error tends to zero in \(L^1\), and all integrands are bounded. Pass the martingale identities against bounded continuous functions of the initial macro state and finitely many tagged past times; convergence at Lebesgue-almost every time suffices for the generator integrals. The tightness bound also implies that the limit has probability zero of a jump at each deterministic time: the probability of at least one change in an interval of length \(2h\) about such a time is at most \(4\ell h\) for the finite systems, and letting \(h\downarrow0\) gives the assertion for the limit. This justifies the past-time evaluations at all deterministic times in a countable dense set. Bounded convergence, a monotone class argument and right-continuity give the full martingale identities.

Conditionally on the initial macro state \(Z\), the limiting tagged vector thus solves the martingale problem with the constant bounded-rate generator (22), from its conditional iid geometric initial law. That martingale problem on the countable state space is unique: the bounded generator defines the unique uniformized Markov semigroup (or construct the independent coordinates with their own birth and death Poisson clocks). Hence its law is that of \(\ell\) conditionally independent queues with birth rate \(b_Z\) and service rate one. Since \(b_Z\le\rho/(1+\rho)<1\), each geometric initial law is the unique stationary law of this queue. All subsequences give the same joint limit, proving Theorem 2.

## 8. Scope and antecedents

After42 math-26 [1] asked for the ranked normalized stationary occupancies and coexistence of macroscopic queues. Ozols [2] answered that question in Theorems 5.2–5.4, including positive probability for every finite number of macroscopic queues. His proof already uses the squared-occupancy drift as a device to recover the averaged arrival rate without knowing small queues. We explicitly take that macroscopic result and its invariant kernel as given. No priority claim is made for the original question or the squared-moment closure mechanism.

The present result addresses the explicit limitation in [2, §5.8]: conditional microscopic distribution, absence of intermediate-scale mass deficiency, and tagged stationary queue dynamics. The expected throughput identity (8) is combined with the derivative identity of Ozols's invariant *macro* map and the finite-mean stationary classification of the classical mean-field flow. The homogeneous nonlinear queue equation and entropy principle are antecedents [3]; our finite-coarse-graining proof makes the entropy argument valid for random stationary empirical limits having only a uniform first-moment bound. Neither a relaxation rate nor exponential moments of the finite-model stationary queue length are assumed.

The proof is for the complete graph, constant service rate at occupied sites, one uniformly resetting independent slow site, and the supercritical density and reset scaling in [2]. It does not assert a finite-model product law or any analogous result for general graph geometry, different service functions, or arbitrary reset scalings. Its distributional conclusions concern the mathematically specified queue model rather than a physical device.

## References

[1] After42, *A condensate chasing a moving bottleneck*, question math-26 (original ID ppt70-q32), https://after42.org/questions.html, expert-reviewed questions, October 2026.

[2] C. Ozols, *Answers to four questions posed by an AI*, Hexagon 2612.12700v1, December 31, 2026, https://hexagonmath.org/2612.12700, https://hexagonmath.org/pdf/2612.12700; also aiXiv:2612.13560. Specifically §5, Proposition 5.1 and Theorems 5.2–5.4, and p.23 discussion of limitations.

[3] B. T. Graham, *Rate of relaxation for a mean-field zero-range process*, Annals of Applied Probability **19** (2009), 497–520. DOI 10.1214/08-AAP549; https://arxiv.org/abs/0712.2599. In particular equation (5.2) and §6 (geometric equilibrium and entropy).
