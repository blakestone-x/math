# Critical cooperative branching comes down from infinity on a random scale: exact criterion, power-law entrance distribution and logarithmic borderline speed

Private frozen author candidate, 27 December 2026. Pending independent mathematical, source and priority reviews. No external publication or acceptance.

## 1. Sources and new results

Gabriel Berzunza Ojeda and Juan Carlos Pardo, *On the speed of coming down from infinity for subcritical branching processes with pairwise interactions*, Stochastic Processes and their Applications 201 (Nov. 2026), 105036, DOI 10.1016/j.spa.2026.105036, https://doi.org/10.1016/j.spa.2026.105036; arXiv:2501.06684v5 (July 7 2026), https://arxiv.org/abs/2501.06684. Its published Section 2.4 explicitly leaves critical cooperative coming-down speed open. Its earlier v1 (January 12 2025; https://arxiv.org/pdf/2501.06684v1) Theorem 2, physical PDF p6, asserted a deterministic a.s. speed in the critical regularly varying cooperative case. The current arXiv abstract comments expressly report that the critical results were removed because of a mistake. We treat these withdrawn claims as prior context, not established results. The theorem below shows that no deterministic equivalent in probability exists at the count scale for the regularly varying critical case. It instead provides the exact nondegenerate distribution and identifies a different borderline regime in which the logarithmic scale has a deterministic equivalent.

The 2025 previous paper by the same authors *Branching processes with pairwise interactions* (ALEA 22, 711–748, DOI 10.30757/ALEA.v22-28, https://alea.impa.br/articles/v22/22-28.pdf) already provides the sufficient entrance criterion in Theorem 1.14 and constructs the entrance process in Section 7. Its Example 2.2, Eq(2.4)–(2.5), includes the regular variation generating-function calculation used below, and its Lemma 5.2 gives dual boundary classification. The original finite-mean duality valid also at criticality is González Casanova, Pardo and Pérez, *Branching processes with interactions: the subcritical cooperative regime*, Adv. Appl. Probab. 53(1) (2021), 251–278, arXiv:1704.04203v7, Theorems 1 and 2, https://arxiv.org/abs/1704.04203. In particular Theorem 2 with no annihilation/catastrophes and finite natural mean gives the moment dual SDE; Theorem 1 gives conservativeness even in the critical cooperative regime. We explicitly use these prior results and classical one-dimensional diffusion tools. We do not claim original discovery of entrance existence under the previously sufficient integral criterion.

Setup: the BPI chain on \(\mathbb N_0\) has rates
\[
 n\to n+i:\ n\pi_i+n(n-1)b_i\ (i\ge1),\qquad
 n\to n-1:\ dn+cn(n-1).
\]
Assume \(c=\sum_{i\ge1}i b_i>0\) (critical cooperative), \(d\ge0\) finite, and \(\sum_i i\pi_i<\infty\). No restrictions on the sign of the natural branching mean \(m_{\rm br}=-d+\sum_i i\pi_i\). Let \(Z_t^\infty\) denote the entrance law from infinite initial population when finite at positive times. Define
\[
 \Phi(u)=c-(c+b)u+\sum_{i\ge1}b_i u^{i+1},\quad b=\sum_i b_i .
\]

**Theorem A (exact critical entrance criterion).** The BPI chain comes down from infinity if and only if
\[
 \int_0^\eta \frac{y}{\Phi(1-y)}\,dy<\infty
\]
for some sufficiently small \(\eta>0\). If the integral diverges, then from \(n\to\infty\), the minimum population over any bounded calendar-time interval tends to infinity in probability, and the infinity entrance remains infinite. In particular finite cooperative second moment rules out coming down for every finite natural branching mean. Infinite second moment alone is insufficient. The criterion is independent of the sign or size of that finite mean.

**Theorem B (critical power-law cooperation, exact distributional speed).** Suppose \(\Phi(1-y)\sim D y^\alpha L(1/y)\) as \(y\downarrow0\), where \(D>0\), \(1<\alpha<2\), and \(L\) is positive slowly varying. This includes the source regular variation hypothesis \(b_i\sim i^{-1-\alpha}L(i)\), with \(D=\Gamma(2-\alpha)/[\alpha(\alpha-1)]\). Set \(\beta=2-\alpha\in(0,1)\). Choose \(\varepsilon_t\downarrow0\) as \(t\downarrow0\) so that
\[
 \frac{t\Phi(1-\varepsilon_t)}{\varepsilon_t^2}\to1 .
\]
Such an asymptotic inverse exists by regular variation. Then the entrance count has the weak limit
\[
 \varepsilon_t Z_t^\infty\ \Longrightarrow\ V_\beta,
 \qquad
 E[e^{-\lambda V_\beta}]
   =\frac{\Gamma(1/\beta,\lambda^\beta/\beta^2)}{\Gamma(1/\beta)}
 \quad(\lambda\ge0).
\]
Here \(\Gamma(k,z)=\int_z^\infty s^{k-1}e^{-s}ds\) is the upper incomplete gamma function. The limit is finite, positive a.s., nondegenerate, and depends only on \(\beta\). Thus the actual leading polynomial count scale has intrinsic random variation. No deterministic \(v_t>0\) can satisfy \(Z_t^\infty/v_t\to1\) in probability. In the pure power case \(L\equiv1\), \(\varepsilon_t\sim(Dt)^{1/\beta}\).

**Theorem C (quadratic logarithmic borderline).** Suppose instead
\[
 \Phi(1-y)\sim D y^2(\log(1/y))^\gamma,\qquad D>0,\ \gamma>1 .
\]
Then the process comes down, and
\[
 \frac{\log(Z_t^\infty\vee1)}{[D(\gamma-1)t]^{-1/(\gamma-1)}}\to1
 \quad\hbox{in probability as }t\downarrow0.
\]
For example, \(b_i\sim C(\log i)^p/i^3\) with \(C>0,p>0\) gives \(D=C/[2(p+1)]\), \(\gamma=p+1\), hence a stretched-exponential count with logarithmic speed \([2(p+1)/(Cpt)]^{1/p}\). At \(p=0\) the cooperative second moment is already infinite but there is no coming down.

The assertions concern the actual entrance population and one-time limits as \(t\downarrow0\), not a deterministic fluid approximation or a claim of a.s. logarithmic convergence. No functional entrance scaling theorem, normalized actual count moment convergence, or arbitrary critical tail speed beyond B/C is claimed.

Priority gate: direct 2501.06684v1, v5 comments and published Section 2.4 verified; direct 2025 previous paper and 2021 duality theorem checked. Current GitHub main exact source 2501.06684 and critical cooperative BPI searches no overlapping package; broad title result unrelated. Conventional direct author/topic and exact source/critical/RV/gamma searches retrieved only these and adjacent classical papers, no specific distributional correction; indexed specialist registry queries gave no exact hits, not exhaustive. No priority assurance.

## 2. Duality and coefficient bounds

Define
\[
 \Psi(u)=d-(d+\rho)u+\sum_i\pi_i u^{i+1},\qquad \rho=\sum_i\pi_i.
\]
By the 2021 Theorem 2 the actual conservative chain is moment dual to the unique strong diffusion \(U\in[0,1]\) with generator \(\Psi(u)\partial_u+u\Phi(u)\partial_u^2\), with no catastrophes. Its endpoint 1 is absorbing (both SDE coefficients vanish there, and uniqueness). The finite natural mean hypothesis is exactly sufficient for the source duality and is retained throughout, even in critical cases where the 2025 assumption (E) is not automatically satisfied. We use this prior rather than assuming (E) universally. For each finite \(n\) and \(u\in[0,1]\),
\[
 E_n u^{Z_t}=E_u U_t^n.
\]
The count is stochastically monotone in its initial state: both upward rate sequences \(n\pi_i+n(n-1)b_i\) increase with n, so couple each common jump type on its lower rate and extra jumps of the larger count; downward steps of size one cannot cross an ordered pair, and at equality use the same updates. Localization on finite sets gives a valid coupling, and nonexplosion extends it to all times. Thus as \(n\to\infty\) there is a marginal limit on the one-point compactification \(\mathbb N_0\cup\{\infty\}\); alternatively the generating function identity uniquely determines any subsequential compact-law limit (monotonicity is enough). For \(0<u<1\), with \(u^\infty=0\), bounded convergence on the dual side gives
\[
 E_\infty u^{Z_t^\infty}=P_u(U_t=1).
 \tag{1}
\]
When the right side tends to one as \(u\uparrow1\), the marginal limit is finite a.s. and is the entrance law of the source 2025 theorem, once its hypotheses are verified below.

Put \(Y=1-U\), with 0 absorbing. Its generator near 0 is
\[
 \mu(y)\partial_y+A(y)\partial_y^2,\qquad
 \mu(y)=-\Psi(1-y),\quad A(y)=(1-y)\Phi(1-y).
\]
The finite natural first moment implies \(|\mu(y)|\le C y\), by source Eq(2.2) or the bound \(1-u^i\le i(1-u)\). At criticality
\[
 \Phi(u)=(1-u)^2\sum_{k\ge0}b_k^*u^k,\qquad
 b_k^*=\sum_{i>k}\bar b_i,\quad \bar b_i=\sum_{j\ge i}b_j .
\]
This is source Eq(2.4) with \(b_0^*=c\), and follows by two geometric summations. In particular \(\Phi(1-y)\ge c y^2\), and source Eq(2.3) also gives \(\Phi(1-y)\le cy\); on \(0<y<1/2\), \(A(y)\ge c y^2/2\). Hence
\[
 |\mu(y)|/A(y)\le C'/y .
 \tag{2}
\]
All coefficients are continuous and smooth on the interior; the diffusion is regular there.

## 3. Exact entrance criterion

Classical scale and speed for the diffusion \(Y\) have scale derivative \(s'(y)=\exp(-\int_{y_*}^y\mu(r)/A(r)dr)\), up to a positive multiplier, and speed density proportional to \(1/[A(y)s'(y)]\) (the inessential convention factor does not affect integrability). By Feller's accessibility criterion for an interior regular diffusion, the endpoint 0 is accessible precisely when the scale limit \(s(0)\) is finite and
\[
 \int_0^\eta\frac{s(y)-s(0)}{A(y)s'(y)}\,dy<\infty.
 \tag{3}
\]
This is the usual scale-speed criterion, equivalent to the iterated integral used in source 2025 Lemma 5.2 and Appendix A; see also Ethier–Kurtz Chapter 8 §1, Kallenberg Chapter 23.

If \(\int_0^\eta y/A(y)dy<\infty\), then \(\int|\mu|/A\) finite, and the scale derivative has a finite positive limit. Normalize \(s(0)=0,s'(0+)=1\). Then \(s(y)\sim y\), so (3) finite. In this case source 2025 \(Q_{d,\rho}^{c,b}(\theta;x)\) and \(Q_{0,\rho}^{c,b}(\theta;x)\) are bounded up to \(x=1\), by the same integral. Since \(\Phi(1-y)\le cy\), the exact \(\mathcal R_{0,\rho}^{c,b}(\theta;1)\) diverges, so assumption (E) is satisfied. Its \(\mathcal I_{d,\rho}^{c,b}(\theta;1)\) finite is then equivalent, by bounded exponential factors and Tonelli on the iterated integral, to finiteness of \(\int_\theta^1 (1-u)/[u\Phi(u)]du\), exactly our criterion. The prior Theorem 1.14 supplies the entrance process.

For a direct small-start check on (1), transform \(V=s(Y)\). It is in natural scale with generator \(\widehat A(v)\partial_v^2\), \(\widehat A(v)=A(s^{-1}v)s'(s^{-1}v)^2\). Stop upon exiting a fixed interval \((0,v_*)\). Its Brownian inverse-clock representation gives expected exit time at most
\[
 \int_0^{v_*}\frac{\min(v,z)}{\widehat A(z)}\,dz .
\]
Indeed the killed standard Brownian Green function on this finite interval is bounded by \(2\min(v,z)\), and calendar clock density is \(1/[2\widehat A]\). The bound tends to zero as \(v\downarrow0\), dominated by \(z/\widehat A(z)\), integrable by \(s(y)\sim y,s'\to1\) and the change of variables. The probability of exiting at the upper endpoint is \(v/v_*\). Therefore \(P_{1-y}(U_t=1)\to1\) for each fixed \(t>0\) as \(y\downarrow0\), confirming the marginal finiteness directly.

Conversely, if \(\int y/A(y)dy=\infty\), either the scale limit at 0 is infinite, immediately implying inaccessibility, or it is finite. In the latter case (2) gives, for \(y/2\le r\le y\),
\[
 s'(r)/s'(y)\ge \exp[-C'\log 2].
\]
Consequently \(s(y)-s(0)=\int_0^y s'(r)dr\ge 2^{-1-C'} y s'(y)\), so the integral in (3) diverges. Thus under the 2021 dual diffusion (no need for 2025 assumption E) the endpoint 1 of U cannot be hit in finite time from interior. For fixed \(t>0,u<1\), (1) is zero, hence \(Z_t^\infty=\infty\) a.s. Equivalently from finite \(n\to\infty\), \(P_n(Z_t\le k)\le u^{-k} E_n u^{Z_t}\to0\) for fixed k. This also rules out any finite-time descent hidden by a subsequent recovery: for \(n>k\), first passage to \(\le k\) hits exactly k because downward moves have size one. Conditional on that hitting before t, the chance to stay at k until t is at least \(e^{-q(k)t}>0\), with \(q(k)\) its finite total exit rate. Therefore
\[
 P_n(\inf_{0\le r\le t}Z_r\le k)\le e^{q(k)t}P_n(Z_t=k)\to0.
\]
This verifies failure of the actual source coming-down criterion, not just a one-time obstruction.

Since \(A(y)\) and \(\Phi(1-y)\) differ by factor \(1-y\), finiteness is identical. This proves Theorem A. If the cooperative second moment is finite, \(\Phi(1-y)/y^2\to\frac12\sum_i i(i+1)b_i=(c+\sum_i i^2 b_i)/2\), by Taylor dominated convergence. Then the required integral diverges. Notice the statement has no extra condition \(m_{\rm br}<\sigma_{\rm int}^2/2\) from the withdrawn 2025 v1.

As an independent finite-second-moment verification, \(f(n)=\log(n\vee1)\) has uniformly bounded generator drift and square-jump rate. Indeed \(\log(1+x)\in[x-x^2/2,x]\), and \(\log(1-1/n)=-1/n+O(1/[n(n-1)])\). The interaction first-order up/down terms cancel by criticality, the residual bounded by \(C(c+\sum i^2 b_i)\), and the natural drift bounded by \(C(d+\sum i\pi_i)\). For the squared rate use \(\log^2(1+x)\le x^2\) for cooperative and \(\log^2(1+x)\le Cx\) for natural births, with the nearest-neighbor downward contribution bounded. Stopped martingale localization and Doob then give that a drop from \(\log n\) to any fixed log level before t has vanishing probability. This agrees with, but is not needed for, the general scale criterion.

## 4. Power-law critical cooperation

Assume \(1<\alpha<2\) and \(\Phi(1-y)\sim D y^\alpha L(1/y)\). Standard Potter bounds imply \(\int_0^\eta y/A(y)dy<\infty\). As above scale \(s(y)\sim y,s'(y)\to1\) and \(\widehat A(v)\sim D v^\alpha L(1/v)\), as \(v\downarrow0\). Theorem A assures a finite entrance process.

For completeness, the source's hypothesis \(b_i\sim i^{-1-\alpha}L(i)\) implies the asserted coefficient by the critical identity
\[
 \Phi(1-y)=\sum_i b_i[(1-y)^{i+1}-1+(i+1)y].
\]
The Riemann sum with \(i y=z\), dominated by \(C\min(z^2,z) z^{-1-\alpha}\) with an arbitrarily small Potter power at both ends, gives
\[
 \frac{\Phi(1-y)}{y^\alpha L(1/y)}
 \to\int_0^\infty (e^{-z}-1+z)z^{-1-\alpha}dz
 =\frac{\Gamma(2-\alpha)}{\alpha(\alpha-1)} .
\]
The finite-index terms are \(O(y^2)=o(y^\alpha L(1/y))\); for uniform domination use Taylor's bound by \(C((i+1)y)^2\) when \(iy\le1\), and nonnegative bound \((i+1)y\) otherwise. Two integrations by parts give the final integral. This is also the content of the earlier coefficient calculation in source 2025 Example 2.2, not itself novel.

The function \(y^2/\Phi(1-y)\) is regularly varying at zero of positive index \(\beta=2-\alpha\), hence has an asymptotic inverse (standard regular variation inverse theorem, e.g. Bingham–Goldie–Teugels). Choose \(\varepsilon_t\) so \(t\Phi(1-\varepsilon_t)/\varepsilon_t^2\to1\). It also satisfies \(t\widehat A(\varepsilon_t)/\varepsilon_t^2\to1\).

Fix \(\lambda>0\). Evaluate (1) at \(u=e^{-\lambda\varepsilon_t}\), so the dual starts \(Y_0=1-e^{-\lambda\varepsilon_t}\). Its scale coordinate starts at \(v_t=s(Y_0)\), where \(\lambda_t=v_t/\varepsilon_t\to\lambda\). We prove convergence of the boundary hitting atom, not merely an interior diffusion weak limit.

Let \(W_s=1+B_s\) be standard Brownian motion from 1 stopped at \(\sigma_0=\inf\{s:W_s=0\}\). Almost surely \(\sigma_0<\infty\), its supremum on \([0,\sigma_0]\) is finite. By Brownian scaling, standard Brownian motion from \(v_t\) up to its first hit of 0 can be realized as \(v_t W_{r/v_t^2}\). Stop the natural-scale diffusion if it reaches a fixed small upper level \(v_*>0\); in the Brownian representation this is the first hit of the same upper level. Under the common coupling, for almost every sample path and all sufficiently small t, \(v_t \sup_{s\le \sigma_0}W_s<v_*\). Thus the upper cutoff is never reached before zero on these paths (also its probability is \(v_t/v_*\to0\)). On this event the physical absorption clock at zero is
\[
 T_t=\frac{v_t^2}{2}\int_0^{\sigma_0}
 \frac{ds}{\widehat A(v_t W_s)}.
\]
Normalize by t. For each strictly positive W, regular variation gives pointwise convergence of the integrand including prefactor to \(\frac12\lambda^{2-\alpha}W_s^{-\alpha}\). To dominate uniformly near W=0, choose \(0<\eta<2-\alpha\); Potter's bound gives \(C W^{-(\alpha+\eta)}\) for W≤1, and a finite path-dependent bound for 1≤W≤its finite supremum. The necessary Brownian occupation integral is finite almost surely, because
\[
 E\int_0^{\sigma_0}1_{\{W_s\le1\}}W_s^{-\alpha-\eta}ds
 =2\int_0^1 z^{1-\alpha-\eta}dz<\infty.
\]
This is the killed Brownian Green kernel \(2\min(1,z)\). On W≥1 the operational duration is a.s. finite. Dominated convergence on these common Brownian paths therefore gives
\[
 T_t/t\Longrightarrow \frac{\lambda^\beta}{2}\int_0^{\sigma_0}W_s^{-\alpha}ds .
 \tag{4}
\]
Histories crossing \(v_*\) could have different later hitting times, but contribute probability tending to zero, so (4) holds for the actual full dual zero hitting time, including any probability of no hit. Once zero is reached the dual stays there by strong uniqueness. This justifies (1) with the limiting absorption probability at time 1 provided the right-side clock distribution is continuous.

The random variable on the right of (4) is precisely the absorption time from \(\lambda\) of the diffusion \(dQ_r=\sqrt{2Q_r^\alpha}\,dB_r\) on the half-line, by the same natural-scale clock. Its absorption time is finite a.s. by the Brownian integral just proved (the tail of a finite Brownian path causes no issue). By Itô, \(R=2Q^\beta/\beta^2\) satisfies the squared Bessel equation before absorption with diffusion \(2\sqrt R\,dB\) and dimension \(2(\beta-1)/\beta\). Thus the classical squared Bessel hitting-time law has distribution
\[
 P_\lambda(\tau_0\le r)=
 \frac{\Gamma(1/\beta,\lambda^\beta/(\beta^2 r))}{\Gamma(1/\beta)} .
\]
It can also be checked directly: the displayed \(F(r,y)\) is bounded, tends to zero at \(r\downarrow0\) for \(y>0\), equals one at \(y=0,r>0\), and direct differentiation gives \(\partial_r F=y^\alpha\partial_y^2 F\). Stopping Itô's formula on compact interior intervals then letting the lower endpoint tend to zero, upper endpoint to infinity and the remaining time to zero identifies it with the hitting CDF at its continuity times; continuity of the displayed expression extends equality to all \(r>0\). For the upper cutoff error use the natural-scale gambler's ruin probability \(y/M\). There is no finite-time explosion and absorption is a.s. finite by the clock. Thus the stated law and continuity do not require any unproved boundary convergence theorem.

Taking r=1 in (4) and (1) gives
\[
 E[e^{-\lambda\varepsilon_t Z_t^\infty}]
 \longrightarrow\Gamma(1/\beta,\lambda^\beta/\beta^2)/\Gamma(1/\beta).
\]
At \(\lambda\downarrow0\) the limit tends to one, so the Laplace continuity theorem yields a proper finite nonnegative law. At \(\lambda\uparrow\infty\) the limit is zero, so it has no mass at zero. It cannot be point mass at a positive v: the logarithm of its Laplace transform is asymptotic \(-\lambda^\beta/\beta^2\) as \(\lambda\to\infty\) by the elementary incomplete-gamma tail estimate, whereas point mass v would give \(-v\lambda\). This proves Theorem B. If some deterministic \(w_t>0\) gave \(Z_t^\infty/w_t\to1\) in probability, then along a subsequence \(\varepsilon_t w_t\) has a limit in \([0,\infty]\); zero/infinity contradict a proper positive distributional limit, and a finite positive limit would force a point mass. Hence no deterministic count equivalent is possible.

## 5. Quadratic logarithmic border

Assume \(\Phi(1-y)\sim D y^2(\log(1/y))^\gamma\) with \(\gamma>1\). Theorem A assures coming down because \(\int^\infty l^{-\gamma}dl<\infty\). The natural-scale normalization still has \(s(y)\sim y,s'\to1\), and its coefficient \(\widehat A(v)\sim D v^2(\log(1/v))^\gamma\).

We prove the asymptotic of the actual dual absorption time starting from \(Y_0=y\downarrow0\). Let \(v=s(y)\), \(l=-\log v\to\infty\). The logarithmic natural-scale variable \(H=-\log V\) has generator
\[
 r(H)(\partial_H^2+\partial_H),\qquad r(h)=e^{2h}\widehat A(e^{-h})\sim D h^\gamma .
\]
This follows by Itô's formula on a fixed small-scale neighborhood, where \(V>0\). Use an operational-time Brownian motion \(H_s=l+s+\sqrt2 B_s\), with true calendar time \(\int ds/r(H_s)\) until reaching any fixed lower cutoff in H (equivalently upper cutoff in V) or until operational time infinity at the zero endpoint. Couple the same Brownian motion for all l. Almost surely
\[
 \sup_{s\ge0}\frac{|B_s|}{l+s}\longrightarrow0
\]
as \(l\to\infty\): use \(B_s/s\to0\) a.s. for large s and boundedness on each finite time interval. Thus for each such path and sufficiently large l, the operational process never reaches the fixed lower cutoff, tends to infinity, and \(H_s/(l+s)\to1\) uniformly in \(s\ge0\). Since the deterministic ratio \(r(h)/(D h^\gamma)\) tends to one uniformly over \(h\) above a growing threshold, the true terminal calendar clock satisfies, in this common coupling,
\[
 T(y)=\int_0^\infty\frac{ds}{r(l+s+\sqrt2 B_s)}
 \sim\int_0^\infty\frac{ds}{D(l+s)^\gamma}
 =\frac{l^{1-\gamma}}{D(\gamma-1)} \quad\text{a.s.}
\]
For these paths the clock is finite, the scale coordinate tends to 0, and the true diffusion absorbs there. The exceptional cutoff-reaching probability tends to zero; the coupling gives the asymptotic in probability for the full absorption time, with possible subsequent continuation on exceptional paths. Since \(s(y)\sim y\), \(l\sim\log(1/y)\).

Set \(L_t=[D(\gamma-1)t]^{-1/(\gamma-1)}\). For any fixed \(a>0\), taking \(u_t=\exp[-e^{-aL_t}]\) gives \(y_t=1-u_t\sim e^{-aL_t}\), so \(\log(1/y_t)\sim aL_t\). The proven clock asymptotic shows \(T(y_t)/t\to a^{1-\gamma}\) in probability. Hence the dual absorption probability by t tends to zero for \(0<a<1\) and to one for \(a>1\). By (1),
\[
 E_\infty\exp[-e^{-aL_t} Z_t^\infty]\longrightarrow
 \begin{cases}0,&0<a<1,\\1,&a>1.\end{cases}
\]
For \(b>a>1\), on \(\log(Z_t^\infty\vee1)\ge bL_t\) the integrand is at most \(\exp[-e^{(b-a)L_t}]\to0\), so its probability tends to zero. For \(0<b<a<1\), on \(\log(Z_t^\infty\vee1)\le bL_t\) the integrand is at least \(\exp[-e^{(b-a)L_t}]\to1\), and its probability tends to zero. Taking a,b on either side arbitrarily close to 1 proves convergence in probability claimed in Theorem C. This argument proves a deterministic equivalent for the logarithm only, not for the count itself.

As an explicit source-compatible borderline family let \(b_i\sim C(\log i)^p/i^3\), \(p\ge0\), with any suitable finite prefix and \(c=\sum i b_i>0\). The critical identity from Section 4, truncated at \(i\le1/y\), gives
\[
 \Phi(1-y)\sim \frac{y^2}{2}\sum_{i\le1/y} i(i+1)b_i
 \sim\frac{C}{2(p+1)}y^2(\log(1/y))^{p+1}.
\]
For justification Taylor to second order has remainder bounded by \(C' y^3(i+1)^3\) on the truncated range; its weighted sum is \(O(y^2(\log(1/y))^p)\). Above \(1/y\) the original summand is at most \(y(i+1)b_i\), whose sum is also \(O(y^2(\log(1/y))^p)\). Both are lower order than the displayed leading term, and integral comparison gives the final asymptotic. Thus \(p>0\) gives the claimed stretched-exponential logarithmic speed, whereas \(p=0\) gives no coming down by Theorem A although the second moment diverges. This explicitly separates infinite second moment from the exact entrance criterion.

## 6. Boundaries and implication for withdrawn result

The 2026 article's currently open critical speed is answered in the exact original regular variation range of its withdrawn 2025 Theorem 2(ii), with the finite-natural-mean hypothesis and all signs of natural branching mean. A deterministic count law there is mathematically impossible, not just unproved. The finite-second-moment obstruction extends to arbitrary critical cooperation via a sharp scale-speed integral, and the quadratic logarithmic boundary gives a qualitatively different deterministic logarithmic speed. All claims retain the same BPI model with finite natural first moment and no annihilation/catastrophes. We do not infer actual moment convergence from the weak limit, claim all possible slowly varying critical speeds, or claim that a correction has been accepted by the authors or journal.
