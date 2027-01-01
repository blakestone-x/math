# Absolute continuity of the explosion lifetime of non-local superprocesses under smoothing spatial motion

Blake Stone — January 1, 2027

## Abstract

Zhang and Zhou's December 30, 2026 construction of explosive non-local superprocesses allows infinite first moments of large offspring, and their continuous deterministic Feller-motion example has a finite-time lifetime atom. We prove that under their full branching hypotheses the lifetime has an absolutely continuous law on finite times whenever the spatial transition kernels admit a common dominating measure for each starting point. In particular this holds for any strong Feller motion, any countable-state motion, and arbitrary nonexplosive ordinary pure-jump motions with an embedded jump chain. The mechanism is an exact signed Stieltjes measure identity for the explosion cumulant, valid even without domination, combined with a uniform-in-space bound on the total time variation of the entire branching term. We give an explicit density formula and distinguish strong Feller from ordinary Feller spatial dynamics. No finite first moment of the large-birth kernel is imposed.

## 1. Source, hypotheses and statements

The setting is exactly W. Zhang and X. Zhou, *Right realizations of non-local superprocesses with possible explosion*, December 30, 2026, [actual primary arXiv:2612.48443v1](https://arxiv.org/html/2612.48443v1), §2, Eqs. (2.1)–(2.3), Theorems 2.1–2.2. Let \(E\) be a Lusin metrizable state space, \(P_t\) the transition semigroup of a conservative Borel right spatial motion, and \(M(E)\) the finite nonnegative Borel measures. A positive kernel \(\eta(x,dy)\) has bounded total mass; \(b\) is bounded real Borel and \(c\) bounded nonnegative Borel. Let \(H(x,d\nu)\) be a Borel kernel on the nonzero finite measures. Write \(\nu_x=\nu|_{E\setminus\{x\}}\), and assume precisely
\[
 A=\sup_x\int_{\nu(1)\le1}
 [\nu(\{x\})^2+\nu_x(1)]H(x,d\nu)<\infty,
 \qquad
 L=\sup_x H(x,\{\nu:\nu(1)>1\})<\infty.
\tag{1}
\]
There is no first-moment requirement on \(\nu(1)>1\). Define the source's mechanism
\[
 \phi(x,f)=b(x)f(x)+c(x)f(x)^2-\eta(x,f)
 +\int\big[e^{-\nu(f)}-1+
 {\bf1}_{\nu(1)\le1}\nu(\{x\})f(x)\big]H(x,d\nu).
\tag{2}
\]
Let \(X\) be the source's Borel right process absorbed at explosion, with lifetime \(\zeta\). By its Theorem 2.1, \(\zeta>0\) almost surely from every finite initial measure. By Theorem 2.2 and Eq. (2.10), its maximal cumulant \(e_t(x):=V_t0(x)\) is nonnegative, jointly Borel, bounded on each \([0,T]\times E\), and satisfies
\[
 \mathbb P_\mu(\zeta>t)=\exp[-\mu(e_t)],
 \qquad
 e_t(x)=-\int_0^t P_{t-s}[\phi(\cdot,e_s)](x)\,ds .
\tag{3}
\]
In particular \(e_0=0\), and \(e_t(x)\) is nondecreasing and right-continuous in \(t\) for every \(x\), by the tail representation at \(\delta_x\). The source's Theorem 5.5 obtains a continuous lifetime density for no spatial motion; Example 5.9, Eqs. (5.19)–(5.20), constructs a continuous deterministic **Feller** spatial motion for which \(\mathbb P_{\delta_{(0,0)}}(\zeta=1)>0\). In the latter example the branching mechanism on continuous functions is also continuous in space. Thus path continuity and ordinary Feller regularity alone cannot imply a lifetime density. Our theorem introduces a different sufficient condition directly on the transition kernels.

**Theorem 1 (general lifetime measure identity).** Fix \(T<\infty\) and write \(g_s(y)=-\phi(y,e_s)\). For every \(y\), \(s\mapsto g_s(y)\) is right-continuous of bounded variation on \([0,T]\), with \(g_0(y)=0\) and total variations bounded uniformly over \(y\). Let \(K_y(dr)=d_rg_r(y)\) be its signed Stieltjes kernel on \((0,T]\). For every \(x\in E\), the nonnegative Stieltjes measure of \(e_t(x)\) on \((0,T]\) is exactly the restriction to that interval of the pushforward by \((u,y,r)\mapsto u+r\) of the finite signed measure
\[
 {\bf1}_{0<u\le T}\,du\,P_u(x,dy)\,K_y(dr).
\tag{4}
\]
In particular its atom at \(t>0\) is
\[
 e_t(x)-e_{t-}(x)
 =\int_0^t P_u(x,dy)\,[g_{t-u}(y)-g_{(t-u)-}(y)]\,du ,
\tag{5}
\]
where the inner expression is integrated in \(y\). The quantity in (5) is nonnegative, although \(K_y\) can be signed.

**Theorem 2 (lifetime absolute continuity).** Suppose for every \(x\) there is a sigma-finite Borel measure \(m_x\) on \(E\) such that \(P_u(x,\cdot)\ll m_x\) for Lebesgue-almost every \(u>0\). Then for every finite initial measure \(\mu\), the restriction of the law of \(\zeta\) to \((0,\infty)\) is absolutely continuous. It can still have mass at infinity. In particular this conclusion holds if \(P_t\) is strong Feller for every \(t>0\), or if \(E\) is countable, or for a nonexplosive pure-jump Markov spatial motion with an embedded jump chain (possibly on uncountable \(E\)). No restriction on the branching kernel beyond (1)–(2) is needed.

For a starting point \(x\), choose a jointly measurable transition density \(p_u(x,y)\) relative to the \(m_x\) in this hypothesis, on the set of \(u\)'s where domination holds. For almost every \(v\in(0,T)\) we have the density of \(d e_v(x)\)
\[
 \dot e_v(x)=\int_E m_x(dy)\int_{(0,v)} p_{v-r}(x,y)\,K_y(dr).
\tag{6}
\]
The formula is understood as a signed integral, finite for almost every \(v\); its value is nonnegative almost everywhere. If one common dominating measure works for all \(x\), the densities can be chosen jointly measurable in the additional \(x\)-variable. More generally, for any finite \(\mu\), the finite nonnegative measure \(d(\mu e_v)\) on compact time intervals is obtained by integrating (4) in \(x\) against \(\mu\). Under the domination hypothesis it has a Lebesgue density \(j_\mu(v)\), and the actual finite lifetime law has density
\[
 f_\mu(v)=e^{-\mu(e_v)}j_\mu(v).
\tag{7}
\]
With a common jointly measurable transition density one can take \(j_\mu(v)=\int\dot e_v(x)\,\mu(dx)\) almost everywhere. We do not claim a bounded or continuous density in the full strong Feller class.

## 2. Uniform time variation of the branching term

Fix \(T>0\) and let \(M=\sup_{0\le s\le T,x}e_s(x)<\infty\), supplied by the actual solution class in the source Eq. (2.7) and Theorem 2.2. We use that \(e_s(x)\) is increasing in \(s\), with no assertion of time continuity from the left at this stage.

For the linear drift, quadratic drift, and linear redistribution in \(g_s(y)\), the respective total variations are at most \(\|b\|_\infty M\), \(\|c\|_\infty M^2\), and \((\sup_y\eta(y,E))M\); the sign of the real \(b\) does not matter. The large-birth contribution to \(g_s\) is
\(\int_{\nu(1)>1}(1-e^{-\nu(e_s)})H(y,d\nu)\).
This is increasing in \(s\), from zero, and bounded by \(L\). It is precisely here that no expectation of the magnitude of a large birth is used.

For one small offspring measure \(\nu(1)\le1\) put \(a=\nu(\{y\})\) and \(w_s=\nu_y(e_s)\). The compensated contribution to \(g_s(y)\) decomposes exactly as
\[
 1-e^{-a e_s(y)-w_s}-a e_s(y)
 =[1-e^{-a e_s(y)}-a e_s(y)]
  + e^{-a e_s(y)}(1-e^{-w_s}).
\tag{8}
\]
The first summand is nonincreasing in \(s\), starts at zero, and has total variation at most \(a^2 M^2/2\) by \(0\le z-1+e^{-z}\le z^2/2\). The second is a product of a nonincreasing factor between zero and one and a nondecreasing nonnegative factor bounded by \(M\nu_y(1)\). For a bounded-variation product \(PQ\), the elementary partition estimate
\(\operatorname{Var}(PQ)\le\|P\|_\infty\operatorname{Var}(Q)+\|Q\|_\infty\operatorname{Var}(P)\)
requires no smoothness and includes jumps. It gives variation at most \(2M\nu_y(1)\) in the second term. Hence the variation of the integral over the small measures is bounded by
\(\max(M^2/2,2M)A\), using the triangle inequality on every finite partition and then its supremum.

Combining the bounds,
\[
 \sup_y\operatorname{Var}_{[0,T]}g_\cdot(y)\le
 C_T:=\|b\|_\infty M+\|c\|_\infty M^2+
 M\sup_y\eta(y,E)+L+\max(M^2/2,2M)A<\infty .
\tag{9}
\]
Also \(g_0=0\) by (2). Joint Borel measurability follows from that of \(e_s\), the source Borel kernels and the integrable decomposition (8). To see right continuity, as \(s_j\downarrow s\), the values of \(e_{s_j}(x)\) converge to \(e_s(x)\) at every \(x\), with uniform bound \(M\). Finite \(\nu\) and bounded convergence give \(\nu(e_{s_j})\to\nu(e_s)\). The same bounds \((aM)^2/2+M\nu_y(1)\) for (8) and one for large births permit dominated convergence of their integrals by (1). This proves the stated right continuity (and the ordinary definition gives the limit along arbitrary sequences from the right).

For clarity the signed Stieltjes measures constitute a Borel **kernel**. Indeed let \(V_s(y)\) denote the variation over \([0,s]\), computed using partitions of rational internal times plus \(0,s\). Right continuity approximates each finite partition by such partitions, so the supremum over a countable collection gives a jointly Borel \(V_s(y)\) (include only rational internal times below \(s\)). The variation function of a right-continuous BV function is itself right-continuous, as follows from the associated finite absolute-variation measure or its Jordan decomposition. The nondecreasing right-continuous functions \((V_s(y)\pm g_s(y))/2\), zero at zero, therefore yield positive finite Stieltjes kernels \(K_y^\pm\): their interval masses are Borel functions of \(y\), and a monotone class extends this to all Borel subsets of \((0,T]\). Their difference \(K_y=K_y^+-K_y^-\) has
\[
 g_s(y)=K_y((0,s]),\qquad |K_y|((0,T])\le C_T .
\tag{10}
\]
Thus all signed-kernel integrations below can be defined as differences of finite positive integrals with a uniform total-variation domination.

## 3. The exact Stieltjes pushforward

For any fixed \(x\) and \(0\le t\le T\), substitute \(u=t-s\) in the second equation of (3):
\[
 e_t(x)=\int_0^t\int_E g_{t-u}(y)P_u(x,dy)\,du .
\tag{11}
\]
For \(t=0\) it is zero. The jointly Borel transition kernel in \((u,x)\) is part of the Borel right motion; changes at the single endpoint \(u=0\) do not matter. Use (10) in (11), as an integration over \(r\in(0,T]\) with indicator \(u+r\le t\):
\[
 e_t(x)=\int_{0<u\le T}du\int_E P_u(x,dy)
       \int_{(0,T]}{\bf1}_{u+r\le t}\,K_y(dr).
\tag{12}
\]
All transformations are legitimate with absolute total variation at most \(TC_T\), because \(P_u(x,\cdot)\) is a probability. Thus (12) equals the mass assigned to \((0,t]\) by the signed pushforward (4); both variables \(u,r\) are positive. Since \(e_\cdot(x)\) is nondecreasing and right-continuous, its unique Stieltjes measure on \((0,T]\) has these same cumulative values. A finite signed measure agreeing on all such intervals agrees on all Borel sets there. This proves (4), including positivity of the restriction.

At \(t>0\) its single-atom mass comes from \(u+r=t\). For fixed \(u,y\), this is \(K_y(\{t-u\})\), which for \(0<t-u\le T\) equals \(g_{t-u}(y)-g_{(t-u)-}(y)\). Integrating gives (5). There is no contribution of the endpoints in \(u\). The same uniform total variation makes (5) finite. Thus the mechanism covers even a deterministic continuous motion, where the time and endpoint may be coupled singularly. For \(\mu\) finite, the signed product measure can also be integrated in \(x\), since the above bound multiplies by at most \(\mu(E)\).

## 4. Domination implies a time density

Fix \(x\), and assume \(P_u(x,\cdot)\ll m_x\) for Lebesgue-almost all \(u>0\). For \((0,T]\) we have a jointly measurable density \(p_u(x,y)\) for those \(u\), with respect to \(m_x\). One standard direct construction replaces the sigma-finite reference by an equivalent finite measure, takes ratios of the masses of atoms in refining finite Borel partitions generating the standard Borel space \(E\), and passes to the limit along the partitions via the conditional-expectation martingale theorem for the Radon–Nikodym derivative. On parameter values where domination holds this limit equals the derivative almost everywhere; arbitrary zero versions on the exceptional set of Lebesgue times suffice. This also gives joint measurability in \(x\) if the same reference works for all \(x\).

With \(p_u\) set to zero at \(u=0\), the absolute variation in the rearrangement of (12) is bounded by
\[
 \int_E m_x(dy)\int_{(0,T]}|K_y|(dr)
        \int_0^T p_u(x,y)\,du
 \le C_T\int_0^T \int_E p_u(x,y)m_x(dy)\,du
 \le C_TT.
\tag{13}
\]
Thus we may freely use Fubini for the positive and negative terms. If \(B\subset(0,T]\) has Lebesgue measure zero, then for every \(r\) and almost every relevant \(y\),
\(\int_0^T{\bf1}_{u+r\in B}p_u(x,y)\,du=0\).
Equation (4), reordering by (13), therefore assigns \(B\) zero mass. This proves the absolute continuity of \(d e_\cdot(x)\) on each compact interval. Equivalently use \(v=u+r\) in the inside integral to obtain precisely (6); its integral over \(v\in(0,T]\) is absolutely bounded by (13). The density is nonnegative by the measure identity of §3, and only needs to be defined for almost every \(v\).

For any finite \(\mu\), the time measure \(d(\mu e_t)\) is the integral in \(x\) of the Stieltjes measures \(d e_t(x)\): this is true first on intervals by their cumulative values and then on all Borel sets by a monotone class. This measurable kernel is finite on compact time intervals by the uniform original bound, and vanishes on Lebesgue-null sets for every \(x\) under the per-start assumption. Hence \(d(\mu e_t)\ll dt\) without requiring a common measurable choice of the individual \(m_x\)'s. With a common density, (13) times \(\mu(E)\) justifies (6) under the \(\mu\)-integral. The cumulative map \(m_\mu(t)=\mu e_t\) is absolutely continuous on compact intervals, starts at zero, and has derivative \(j_\mu\) almost everywhere. By (3) and the ordinary chain rule for absolutely continuous functions,
\[
 \mathbb P_\mu(\zeta\le t)=1-e^{-m_\mu(t)}
   =\int_0^t e^{-m_\mu(v)}j_\mu(v)\,dv.
\]
This proves (7) and the theorem. The survival can have a positive limiting value at infinity; no claim of eventual explosion is asserted.

## 5. Which spatial motions satisfy domination?

If the motion is strong Feller, meaning \(P_q\) maps bounded Borel functions to bounded continuous functions for every \(q>0\), the separability of \(E\) supplies a countable dense sequence \((x_i)\). Enumerate the positive rational numbers \(q_j\), and form the finite measure
\[
 m=\sum_{i,j\ge1}2^{-i-j}P_{q_j}(x_i,\cdot).
\]
For any Borel \(B\) with \(m(B)=0\), each \(P_{q_j}{\bf1}_B(x_i)=0\). By continuity and density, \(P_{q_j}{\bf1}_B\equiv0\) for every rational \(q_j>0\). For an arbitrary \(u>0\), choose \(q_j\in(0,u)\); the semigroup property gives \(P_u{\bf1}_B=P_{u-q_j}P_{q_j}{\bf1}_B=0\). Thus \(P_u(x,\cdot)\ll m\) for every \(x,u>0\). In particular all the conclusions apply to a strong Feller conservative diffusion (including ordinary Brownian motion) and further strong Feller right motions without requiring a quantitative heat kernel regularity estimate.

For countable \(E\) take counting measure. For a conservative nonexplosive pure-jump motion with time-homogeneous embedded Markov jump chain of transition kernel \(J\), at any fixed time \(u\) the process is at the location of its \(k\)-th chain state for some finite \(k\). For each starting point the law of this state is \(J^k(x,\cdot)\), including \(J^0(x,\cdot)=\delta_x\). If \(m_x:=\sum_{k\ge0}2^{-k-1}J^k(x,\cdot)\), then every \(m_x\)-null set has zero probability for every chain location and hence for the process location at every finite time. Consequently \(P_u(x,\cdot)\ll m_x\); no continuity of the embedded jump kernel or spatial drift is needed. This statement refers to the conventional motion that remains at the current chain state between jumps; it does not include general piecewise-deterministic flows moving continuously between jumps.

The trivial motion corresponds to \(m_x=\delta_x\); the source's stronger continuous density in that case is not claimed as new. Conversely the actual deterministic continuous Feller motion in source Example 5.9 moves spatial coordinate from \(x\) to \((x+u)\wedge1\) with unchanged type; from \(x=0\), its transition \(\delta_{(u,i)}\) for \(0<u<1\) cannot be dominated for Lebesgue-almost every \(u\) by any one sigma-finite measure, since a sigma-finite measure has at most countably many individual points of positive mass. That example is therefore outside Theorem 2, and its lifetime atom is compatible with the exact signed identity (4). It gives a direct reason not to replace strong Feller by ordinary Feller in the conclusion.

## 6. Scope and attribution

The transition realization, explosion interpretation and greatest cumulant are the exact results of Zhang and Zhou [primary source above, Theorem 2.1, Theorem 2.2, Eq. (2.7), Eq. (2.10)]. Their Theorem 5.5 and Example 5.9 respectively prove a continuous density without motion and a finite atom with continuous deterministic Feller motion. We explicitly credit those results and do not reprove existence or the right-process realization. Their local constant-mechanism total mass cases reduce to classical scalar continuous-state branching explosion criteria; no novelty is claimed to those scalar formulas. The new result is the spatially smoothing/per-start domination criterion at their full nonlocal heavy-tail generality and the exact general Stieltjes representation for the lifetime cumulant, derived from the uniform branching-term BV identity.

Classical Stieltjes measure calculus, measurable kernel Radon–Nikodym derivatives and the chain rule are standard. Current exact source/historical searches on strong Feller lifetime distribution, explosive nonlocal superprocess lifetime density, and spatial transition domination found the source and unrelated results on absolute continuity of random spatial **states**, not an exact prior of the finite lifetime measure criterion. Spatial-state absolute continuity and absolute continuity of explosion times are distinct properties. No claim of universal lifetime continuity for all continuous-path or Feller motions, no claim of a bounded/continuous density in the strong-Feller generality, and no finite first-moment, conservative-all-models, or experimental assertion is made.
