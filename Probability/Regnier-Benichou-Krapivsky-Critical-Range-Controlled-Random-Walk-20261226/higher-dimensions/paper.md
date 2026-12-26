# Rigorous range-controlled walk phase diagram in every fixed d≥2: means, moments, critical refinements and explosion tails

26 December 2026. Two independent internal cold mathematical and primary-source audits passed. Exact frozen audit source SHA256: c633d492fb5bec837b81a5850c71a69727b0f38707d102bc9e397118af5662fc. Priority remains provisional; no external peer review or complete Lean verification claimed. Companion to the exact critical 1d correction (21435B SHA3df9b53f8bd1bcdd848d77fff8268565ba79e95aa51d85ed4c9f1430bf6c814d). Primary Régnier–Bénichou–Krapivsky, *Range-Controlled Random Walks*, PRL130 (2023) 227101, DOI10.1103/PhysRevLett.130.227101, arXiv:2301.10760v2, Eqs(2)–(5), pp2–4 and Supplement §S4 (S27)–(S29). Source explicitly derives finite-d≥2 predictions from heuristic use of average range and a self-averaging assumption, including checking simulations. This theorem establishes the original subcritical prefactors in every fixed d≥2 and critical mean logarithmic growth rates rigorously (for d≥2 the critical parameter is a=1, as in the primary article; the supplement contains an inconsistent label), strengthens all subcritical to a.s./all finite Lp laws, all critical d≥3 to a nondegenerate positive random prefactor and all moments, and d=2 critical to a sharp typical deterministic prefactor including log correction. Supercritical explosion finite a.s. and finite mean, exact mean divergence constants as exponent approaches one, and sharp pathwise range growth before finite lifetime. Source phrase "entire lattice is covered" in supercritical regime holds literally only in recurrent dimensions: for d≥3 the underlying walk is transient and almost surely does not visit every lattice site, although infinitely many distinct sites are indeed visited in finite time. We explicitly preserve intended infinite-range/explosion content while distinguishing the literal covering claim. Same research program, no separate named-solve count. No claim that new refined planar prefactor holds in expectation (only original log-exponent proved for moments there), no two-forager results or varying-d limits.

Direct primary source checked Eqs2–5,7–10, pp2–4, §S4 (S27)–(S29). Baseline classical range estimates explicitly credited: Dvoretzky and Erdős, *Some problems on random walk in space*, Second Berkeley Symp. (1951), 353–367, https://www.renyi.hu/~p_erdos/1951-14.pdf, Theorems1,2,4 (a.s. LLN, d≥3 O(√n) mean error and sufficient variance O(n^{3/2})). Jain and Pruitt, *The range of random walk*, Sixth Berkeley Symp. (1972), 31–50, https://digicoll.lib.berkeley.edu/record/113250/files/math_s6_v3_article-04.pdf, direct primary indexed p32 and §4 gives planar variance O(n²/log⁴n). Planar mean expansion F. van Wijland, S. Caser, H. J. Hilhorst, J.Phys.A30 (1997)507, DOI10.1088/0305-4470/30/2/017, arXiv:cond-mat/9609018 direct Eqs4.22,4.24. Time change and Karamata/weighted LLN standard; original paper already uses a discovery-time representation (independent only in d=1) and source's leading heuristic results credited. This proof supplies the actual pathwise/expectation steps instead of inferring self-averaging of changed clock from ordinary range alone. Conventional exact source/critical correction/finite d range-controlled searches returned original and usual range results, no identical rigorous phase refinement. Indexed recent specialist searches no match; comprehensive archive priority not established, no denied route bypass. Live exact source ID 2301.10760 empty before work and latest pre-freeze check. No external acceptance or public edits.

## 1. Exact model and theorem

Let \(S_n\) be ordinary discrete-time symmetric nearest-neighbor SRW on \(\mathbb Z^d\), \(S_0=0\), and let \(r_n=|\{S_0,\dots,S_n\}|\) be its skeleton range. Let \((E_j)_{j\ge0}\) be independent unit-mean exponential variables also independent of the entire skeleton. For fixed \(a\in\mathbb R\), define the physical jump times
\[
 T_n(a)=\sum_{j=0}^{n-1}\frac{E_j}{r_j^a},\qquad
 T_\infty(a)=\lim_{n\to\infty}T_n(a).
\]
For \(t<T_\infty(a)\), let \(n(t)=\max\{n:T_n(a)\le t\}\); the actual random range is \(\mathcal R_t=r_{n(t)}\). This is exactly source model: total jump rate \(k^a\) when range k, all directions equally likely. The source \(N(t)\) denotes \(E\mathcal R_t\). For d≥3 put \(\gamma_d=\Pr(S_j\ne0\ \forall j\ge1)=1/W_d\), the reciprocal Watson Green integral in the source; write \(\gamma=\gamma_d\) there. For d=2 let \(c_0=\log8+\gamma_{\mathrm E}-1\), Euler constant \(\gamma_{\mathrm E}\).

**Subcritical a<1:** Almost surely and in every finite \(L^p\), \(p\ge1\),
\[
 \frac{\mathcal R_t}{[\,\pi(1-a)^2t/\log t\,]^{1/(1-a)}}\to1\quad(d=2),
 \qquad
 \frac{\mathcal R_t}{[\,\gamma(1-a)t\,]^{1/(1-a)}}\to1\quad(d\ge3).
 \tag{1}
\]
In particular exact asymptotic expectation constants agree with source Eqs2,3b,c, all real a<1. Nonexplosion a≤1.

**Critical a=1:** For d=2, \(\log\mathcal R_t/\sqrt t\to\sqrt{2\pi}\) almost surely and
\[
 \boxed{\frac{\sqrt{2\pi t}}{\pi}\,e^{-\sqrt{2\pi t}}\mathcal R_t
             \longrightarrow e^{-c_0}\quad\text{in probability}.}\tag{2}
\]
For every \(p>0\),
\[
 \frac{\log E\mathcal R_t^p}{\sqrt t}\to p\sqrt{2\pi}.
 \tag{3}
\]
No expectation convergence at the refined prefactor (2) asserted.

For d≥3, a nondegenerate, strictly positive finite variable \(Z_d\) exists such that
\[
 \boxed{e^{-\gamma t}\mathcal R_t\to Z_d
        \quad\text{a.s. and in every finite }L^p.}\tag{4}
\]
It has all positive moments finite; \(E\mathcal R_t^p\sim e^{p\gamma t}E Z_d^p\) for every p>0. More explicitly
\[
 Z_d=\gamma\exp(-\gamma C_d),\qquad
 C_d=\lim_{n\to\infty}\big[T_n(1)-\gamma^{-1}\log n\big]
\]
exists finite a.s. This random prefactor is expressed by a convergent skeleton and holding-time series, not asserted closed form. Source critical logarithmic expectation exponent (4),(5) for d≥2 follows from (3),(4), contrasting with the false d=1 mean exponent in our parent theorem.

**Supercritical a>1:** \(T_\infty(a)<\infty\) almost surely and has finite mean. As \(a\downarrow1\),
\[
 E T_\infty(a)\sim
 \begin{cases} [\pi(a-1)^2]^{-1},&d=2,\\ [\gamma(a-1)]^{-1},&d\ge3.
 \end{cases}\tag{5}
\]
This supplies exact constants in the source proportionality (S29). For fixed a>1, with residual physical time \(u=T_\infty(a)-t\downarrow0\) on the sample path,
\[
 \boxed{\displaystyle
 \mathcal R_t\sim
 \begin{cases}
 \left[\dfrac{\log(1/u)}{\pi(a-1)^2 u}\right]^{1/(a-1)},&d=2,\\[2mm]
 [\,\gamma(a-1)u\,]^{-1/(a-1)},&d\ge3.
 \end{cases}\quad\text{a.s.}}\tag{6}
\]
In d=2 the ordinary skeleton visits every site a.s., each before T∞; in d≥3 its range infinitely large but not entire lattice a.s. Indeed probability of ever hitting a specified site x tends to zero as |x|→∞ for transient SRW (Green function tends to zero, e.g. by local CLT summable uniform bounds and fixed finite step support), so probability of visiting all sites is zero. Rate-change cannot alter which sites the infinite skeleton visits. This clarifies literal source phrase, not the physically intended explosion.

## 2. Ordinary range inputs

Use \(b_n=n+1\) for d≥3, \(b_n=(n+1)/\log(n+2)\) in d=2. Classical Dvoretzky–Erdős LLN gives, almost surely, \(r_n/b_n\to c_d\), \(c_2=\pi,c_d=\gamma_d\) for d≥3. Also convergence of mean to these constants. For d≥3 their Thm1 gives \(m_n:=E r_n=\gamma n+O(\sqrt n+1)\) (a coarser bound valid for all d≥3), Thm2 gives \(\operatorname{Var}r_n=O(n^{3/2}+1)\) (coarser again than known sharper). Difference in counting initial site vs their convention is bounded one. Thus
\[
 E|r_n-\gamma n|=O(n^{3/4}+1).\tag{7}
\]
For planar second-order critical proof additionally use
\[
 m_n=\frac{\pi n}{\log n+c_0+O(1/\log n)},\qquad
 \operatorname{Var} r_n=O(n^2/\log^4 n),\qquad n\to\infty .\tag{8}
\]
First expression is equivalent to direct van Wijland–Caser–Hilhorst Eq4.24 and coefficient Eq4.22 with \(\log(8n)\); second is Jain–Pruitt §4. These are ordinary baseline range results, not new claims here. In either dimension the range high moment bound \(E r_n^p\le p! m_n^p\) for integer p≥1 follows by expanding over p-tuples of sites and first-hit ordering, applying strong Markov at an earliest hit, dropping restrictions on previous hits, and summing recursively; ties overcount harmlessly. In particular \(\|r_n\|_2\le C b_n\), all n, as also follows from variance/mean.

## 3. Two basic uniform range bounds

(i) Uniform reciprocal moments: for sufficiently small \(v>0\),
\[
 \sup_{n\ge0}\Pr(r_n/b_n\le v)\le C e^{-c/\sqrt v}.\tag{9}
\]
To prove choose \(k=\lfloor v^{-1/2}\rfloor\), eventually k≥1, and \(m=\lfloor n/k\rfloor\). The range contains the range of each of k successive disjoint m-step blocks. Their counts relative to the starting point are independent with law r_m because increments in different blocks are independent (shared endpoints do not affect relative counts). By ordinary LLN there are constants \(c_*>0,m_0\) so \(\Pr(r_m\le c_* b_m)\le1/2\) for all m≥m_0. If \(m<m_0\), then \(n<k(m_0+1)\) and \(v b_n\le C v(n+1)\le C(m_0+1)\sqrt v<1\) for v sufficiently small, making \(r_n≤v b_n\) impossible. Otherwise note \(b_n/b_m≤k+1\) in both dimensions (for d=2 the logarithmic factor ratio \(\log(m+2)/\log(n+2)\le1\)). Hence \(v b_n≤(k+1)v b_m<c_* b_m\) for small v. All k block counts must fall below that threshold, probability ≤\(2^{-k}\). This proves (9), uniform for all n. In particular \(\sup_n E[(r_n/b_n)^{-p}]<\infty\) for each finite p>0, with all higher inverse-power tails uniformly integrable, by integrating (9). No lower-tail large-deviation theorem needed.

(ii) Upper deviations: for every fixed ε>0 and d≥2 there exist c,C,\(\eta>0\) with
\[
 \Pr(r_n>(c_d+\epsilon)b_n)\le C e^{-c n^\eta},\qquad n\ge1.\tag{10}
\]
For d≥3, use independent successive fixed-size block ranges \(r_m\), plus final partial block. Their sum bounds full range above; choose m large fixed with \(E r_m/m<\gamma+\epsilon/2\). Hoeffding inequality gives exponential upper deviation for sum, since each block bounded by m+1; the finite residual does not affect asymptotic deviation. For d=2 take \(m=\lfloor n^\alpha\rfloor\), \(\alpha<1\) sufficiently close to one that \(\pi/\alpha<\pi+\epsilon/2\). The full block mean sum is \((\pi/\alpha+o(1)) n/\log n\), and remainder bounded by m+1=o(n/log n). Hoeffding exponent for sum independent block counts of range≤m+1 is at least \(c(n/\log n)^2/[(n/m)(m+1)^2]\ge c' n^{1-\alpha}/\log^2 n\), giving (10) with some positive η. The k blocks share endpoints but use disjoint increments, independent counts. 
For d≥3 we also need the shrinking-error envelope
\[
 \Pr(r_n>\gamma n+n^{9/10})\le C e^{-c n^{1/4}} \quad(n\ge1). \tag{11}
\]
Use m=⌊√n⌋ blocks, with \(E r_m=\gamma m+O(\sqrt m+1)\), so sum expectation \(\gamma n+O(n^{3/4}+1)\) including final remainder (at most m+1). Each bounded by m+1. Hoeffding exponent for deviation \(\ge \tfrac12 n^{9/10}\) is ≥c n^{9/5}/[O(\sqrt n)n] = c n^{3/10}, implying (11) after relaxing. All such upper-tail bounds compare counts to independent block sums, never assume independent ordinary inter-discovery times in d≥2.

## 4. Exact clock asymptotics and inversion

Condition on an ordinary infinite skeleton with the LLN in Section2. Its weights \(w_j=r_j^{-a}\) satisfy, as j→∞,
\[
 w_j\sim
 \begin{cases}\pi^{-a} j^{-a}(\log j)^a,& d=2,\\
 \gamma^{-a} j^{-a},&d\ge3.
 \end{cases}
\]
For a≤1 the deterministic sum \(W_n=\sum_{j<n}w_j\) diverges. Karamata or integral comparison yields for a<1
\[
 W_n\sim
 \begin{cases}
 \dfrac{\pi^{-a}}{1-a} n^{1-a}(\log n)^a,&d=2,\\
 \dfrac{\gamma^{-a}}{1-a} n^{1-a},&d\ge3.
 \end{cases}\tag{12}
\]
For a=1 it gives \(W_n\sim(\log n)^2/(2\pi)\) or \(W_n\sim(\log n)/\gamma\). In either case \(w_j/W_{j+1}=O(1/j)\) eventually, with constants possibly depending on skeleton. The conditional centered independent variables \(w_j(E_j-1)/W_{j+1}\) have summable variances; their sum converges a.s., and Kronecker's lemma gives \((T_n-W_n)/W_n\to0\) a.s. conditionally. Integrating over skeleton, all pathwise results hold unconditionally. Thus nonexplosion at a≤1 and inversion of (12) prove almost-sure versions of (1) and critical log laws. To see d=2 subcritical constant especially, express ordinary \(r_n\sim\pi n/\log n\), hence \(n\sim r_n\log r_n/\pi\) and \(\log n\sim\log r_n\). Then (12) says \(T_n\sim r_n^{1-a}\log r_n/[\pi(1-a)]\), so \(\log r_n\sim \log T_n/(1-a)\) and \(r_n\sim[\pi(1-a)^2 T_n/\log T_n]^{1/(1-a)}\). For d≥3 (12) says \(T_n\sim r_n^{1-a}/[\gamma(1-a)]\). Successive times have ratio→1, so monotone inversion \(T_{n(t)}≤t<T_{n(t)+1}\) gives exact pathwise (1); the same reasoning yields critical log laws using \(\log r_n/\log n\to1\).

For a>1, \(\sum_j w_j<\infty\) conditionally by LLN, and \(E[T_\infty\mid S]=\sum_jw_j\) finite, hence T∞ finite a.s. The conditional deterministic tail \(B_n=\sum_{j\ge n}w_j\) has asymptotic
\[
 B_n\sim
 \begin{cases}
 \frac{\pi^{-a}}{a-1} n^{1-a}(\log n)^a,&d=2,\\
 \frac{\gamma^{-a}}{a-1} n^{1-a},&d\ge3 .
 \end{cases}
\]
Moreover conditional variance of \(\sum_{j\ge n}w_j(E_j-1)\), divided by \(B_n^2\), is \(O(1/n)\) by same regular-variation tail estimates for weights squared. Along \(n_k=\lfloor\rho^k\rfloor\), any \(\rho>1\), Chebyshev probabilities summable; ratio of actual remaining clock to B tends one a.s. along subsequence. Both actual remaining time and B monotone decreasing; between successive n_k ratio squeezes within \(\rho^{\pm(a-1)}(1+o(1))\), let countable \(\rho\downarrow1\), giving a.s. ratio one for all n. Consequently \(T_\infty-T_n\sim B_n\), and neighboring residuals ratio→1. Express B in terms of \(r_n\): planar \(r_n^{1-a}\log r_n/[\pi(a-1)]\), higher d \(r_n^{1-a}/[\gamma(a-1)]\). Inverting as \(u=T_\infty-t\to0\) proves (6), including the planar logarithm since \(\log r_n\sim\log(1/u)/(a-1)\). All inversion uses actual monotone times, not independent inter-discovery approximations.

## 5. Subcritical expectation and all Lp laws

Fix real a<1, d≥2. There are positive constants such that for every sufficiently large integer m and all \(t\le c\,m^{1-a}(\log m)^{{\bf1}_{d=2}}\),
\[
 \Pr(\mathcal R_t\ge m)\le C e^{-c' m^\eta}. \tag{13}
\]
Here and below constants can depend on (d,a). To prove, let \(\ell=\lfloor m/2\rfloor\) and start at the skeleton first discovery of site number \(\ell\). Conditional on this stopping state, future ordinary increments and holding exponentials are independent with original law; the skeleton discovery index is a stopping time for increments and independent of the holding sequence. To reach m requires at least m−ℓ new sites relative to this starting set. Choose \(j_m=\lfloor \kappa m\log m\rfloor\) for d=2 and \(\lfloor\kappa m\rfloor\) for d≥3, with fixed sufficiently small \(\kappa>0\). Probability that ordinary relative range in first \(j_m\) steps after that stopping index has size ≥m−ℓ tends stretched-exponentially to zero by (10) if d=2 (its expected scale is asymptotic \(\pi\kappa m\), choose \(\pi\kappa<1/4\)); if d≥3 choose \(\kappa<1/4\) and the event is actually impossible for large m because at most j_m+1 sites. Relative range bounds new discoveries even with arbitrary existing set. On the complement the process must spend at least \(j_m\) further jumps with current range between \(\ell\) and m−1. Its total rates are at most \(C_a m^a\) throughout, even if a<0 because \(\ell\ge m/3\); hence these physical waiting times are at least \((C_a m^a)^{-1}\sum_{j=1}^{j_m} E'_j\) in the exact clock, with E'_j i.i.d. unit exponentials beyond the discovery index. If m attained by physical time t and t≤\(j_m/(2C_a m^a)\), that sum is ≤j_m/2, probability exp(−c j_m) by a Chernoff bound. No independence between range event and clock event needed beyond valid fresh increment/holding laws; union bound gives (13). The condition on t holds with chosen c because floors harmless.

Let \(f(t)=t^{1/(1-a)}\) for d≥3, \(f(t)=(t/\log t)^{1/(1-a)}\) for d=2. For sufficiently large fixed K, uniformly for all integers m≥K f(t), t large, the condition of (13) holds: \(m^{1-a}\) or \(m^{1-a}\log m\) increasing eventually; at minimal m its ratio to t grows with K^{1-a}, and in planar case \(\log(K f(t))/\log t\to 1/(1-a)>0\). Summing (13) over tails gives for each fixed p>0
\[
 \lim_{t\to\infty}E[(\mathcal R_t/f(t))^p{\bf1}_{\mathcal R_t>K f(t)}]=0
\]
for any such K (bound via discrete tail-sum differences or layer cake, including boundary term). Thus every fixed power uniformly integrable at infinity; combine almost-sure (1) with higher-moment bounds to get all finite Lp convergence and source expectation constants. This rigorously fills self-averaging gap in primary Eqs13–16.

## 6. Critical planar logarithmic moment exponents

We show for d=2,a=1 and each \(\Lambda>\sqrt{2\pi}\), there exist c,C,η>0 such that uniformly for \(m\ge e^{\Lambda\sqrt t}\), t large,
\[
 \Pr(\mathcal R_t\ge m)\le C e^{-c m^\eta}. \tag{14}
\]
Choose \(n=\lfloor (1-\epsilon)m\log m/\pi\rfloor\) with small fixed ε>0. By (10), \(\Pr(r_n\ge m)\le C e^{-c n^\eta}\), since \(\pi n/\log n\sim(1-\epsilon)m\); if \(\mathcal R_t\ge m\) and \(r_n<m\), must have \(T_n(1)\le t\). Choose \(J=\lfloor n^\delta\rfloor\) with fixed \(\delta\in(0,1)\) small; by (10), except probability at most \(\sum_{j\ge J} C e^{-c j^\eta}\le C' e^{-c' J^\eta}\), for every j≥J we have \(r_j\le(\pi+\epsilon')j/\log j\), where ε'>0 is arbitrary (use a slightly smaller parameter of (10) to absorb \(b_j/(j/\log j)\to1\)). On this envelope event,
\[
 T_n(1)\ge\sum_{j=J}^{n-1}\frac{\log j}{(\pi+\epsilon')j} E_j.
\]
The latter deterministic-weight exponential sum has mean
\(\mu_n\sim(1-\delta^2)(\log n)^2/[2(\pi+\epsilon')]\) and max weight \(w_{\max}\le C\log J/J\) for large n. Since \(m\ge e^{\Lambda\sqrt t}\) and \(\log n/\log m\to1\), choose δ and ε' sufficiently small that \((1-\delta^2)\Lambda^2/[2(\pi+\epsilon')]>1\); for all such m large, \(\mu_n\ge(1+\rho)t\) with fixed ρ>0. A weighted exponential lower-tail Chernoff bound gives
\[
 \Pr\Big(\sum w_jE_j\le (1-\rho')\mu_n\Big)
   \le e^{-c_{\rho'}\mu_n/w_{\max}}\le e^{-c' J},
\]
for fixed \(\rho'>0\) with t≤(1−ρ')µ_n. Indeed choose Laplace parameter \(\rho'/w_{\max}\), use \(\log(1+z)\ge z-z^2/2\), and \(\sum w_j^2\le w_{\max}\mu_n\). This proof uses only independence of the E's; union bound with envelope failure suffices, no false conditioning of path. Combining gives (14), relaxing exponent because \(n\asymp m\log m\) and \(J\asymp n^\delta\).

For p>0, (14) bounds tail sum for \(m\ge e^{\Lambda\sqrt t}\) by negligible stretched exponential, so \(\limsup(\log E\mathcal R_t^p)/\sqrt t≤p\Lambda\), then \(\Lambda\downarrow\sqrt{2\pi}\). The a.s. typical logarithmic limit from Section4 gives by any lower threshold \(\mathcal R_t\ge e^{(\sqrt{2\pi}-\epsilon)\sqrt t}\) with probability→1, matching lower bound. This proves (3); no assumption \(ER^p\sim(ER)^p\) at refined scale. The source's mean stretched-exponential exponent is recovered exactly.

## 7. Critical d≥3 almost-sure random prefactor with all moments

Let a=1, d≥3. By (7), \(\sum_{j\ge1}|r_j-\gamma j|/j^2<\infty\) a.s. (expectation finite, Tonelli). Since \(r_j\sim\gamma j\) a.s., eventually \(r_j\ge\gamma j/2\), whence
\[
 \sum_{j\ge1}|1/r_j-1/(\gamma j)|<\infty\quad\text{a.s.}
\]
Conditionally on skeleton, \(\sum_j1/r_j^2<\infty\), so \(\sum_j(E_j-1)/r_j\) converges a.s. by independent variance summability. Combining with harmonic sum yields finite
\[
 C_d=\lim_n[T_n(1)-\gamma^{-1}\log n]
     = E_0+\frac{\gamma_{\mathrm E}}{\gamma}
       +\sum_{j\ge1}\big(1/r_j-1/(\gamma j)\big)
       +\sum_{j\ge1}(E_j-1)/r_j .
\]
(The first term \(E_0/r_0=E_0\).) Therefore \(T_{n+1}-T_n\to0\) by convergence to log+constant, and monotone inversion gives \(\log n(t)-\gamma t\to-\gamma C_d\). With ordinary LLN \(r_{n(t)}/n(t)\to\gamma\), obtain (4) a.s. Limit is strictly positive finite and nondegenerate: \(C_d=E_0+C'_d\) where \(C'_d\) depends only on skeleton and E_j,j≥1, independent of continuous nonconstant \(E_0\). Thus \(Z_d=\gamma e^{-\gamma E_0}e^{-\gamma C'_d}\) nondegenerate.

We now prove all positive moment convergence, not just a.s. Use (11) and union bound to define a positive integer \(N_0\) depending only on skeleton, with stretched-exponential tail and \(r_j\le u_j:=\gamma j+j^{9/10}\) for every \(j>N_0\). E.g. \(N_0=1+\sup\{j\ge1:r_j>u_j\}\), empty sup zero. Tail bound for sup follows \(\Pr(N_0>m)\le\sum_{j\ge m-1} C e^{-c j^{1/4}}\le C'e^{-c' m^{1/4}}\) at large m. This gives all polynomial moments of N0. For n>N0+1,
\[
 T_n\ge\sum_{j=N_0+1}^{n-1}E_j/u_j
 \ge \sum_{j=N_0+1}^{n-1}1/u_j -V, \quad
 V:=\sup_{n>N_0}\sum_{j=N_0+1}^{n-1}(1-E_j)/u_j \ge0 .
\]
Conditional on skeleton (thus fixed N0), the negative-centered increments have mgf for every θ>0 equal to \(e^{\theta/u_j}/(1+\theta/u_j)\le e^{\theta^2/(2u_j^2)}\). Since \(\sum_{j\ge1}1/u_j^2<\infty\) deterministically, the exponential of partial sums divided by their exact product mgfs is a positive martingale; maximal inequality (then growing finite horizon) gives
\[
 \Pr(V>x\mid S)\le \exp(-\theta x+C\theta^2)\qquad(\theta>0)
\]
with C independent of N0. Taking θ larger than any desired tail rate yields conditional uniform finite \(E[e^{pV}\mid S]\) for all p>0. Meanwhile \(1/u_j=\gamma^{-1}/j+O(j^{-11/10})\), so for all n>N0+1
\[
 \sum_{j=N_0+1}^{n-1}1/u_j\ge\gamma^{-1}\log\frac{n}{N_0+1}-C' .
\]
It follows \(\sup_n n e^{-\gamma T_n}\le C''(N_0+1)e^{\gamma V}\), using the trivial \(n\le N_0+1\) bound for early n. Right side has all positive moments by uniform conditional V bounds and all N0 moments. At physical time t, \(\mathcal R_t=r_{n(t)}\le n(t)+1\), and \(t\ge T_{n(t)}\); this yields a single a.s. integrable dominator for \(\sup_t e^{-\gamma t}\mathcal R_t\) with all finite powers (include n=0 separately). Thus dominated convergence gives (4) in every finite Lp and all moment equivalents, including mean. The crucial negative-clock maximal inequality excludes a rare-fast-path violation; pathwise convergence alone would not prove these expectation laws.

## 8. Sharp planar critical typical prefactor

Now d=2,a=1. Conditional on skeleton, \(\sum_j r_j^{-2}<\infty\) by ordinary LLN \(r_j\sim\pi j/\log j\); hence \(\sum_j (E_j-1)/r_j\) converges a.s. It suffices to analyze \(\sum_{j<n}1/r_j\) up to error \(o_P(\log n)\).

Set \(m_j=E r_j\) and \(D_j=r_j-m_j\). Exact algebra:
\[
 \frac1{r_j}=\frac1{m_j}-\frac{D_j}{m_j^2}
                  +\frac{D_j^2}{m_j^2 r_j}. \tag{15}
\]
Deterministic mean expansion (8) gives
\[
 \sum_{j<n}\frac1{m_j}
 =\frac{(\log n)^2}{2\pi}+\frac{c_0}{\pi}\log n+O(\log\log n+1).\tag{16}
\]
Indeed \(1/m_j=(\log j+c_0+O(1/\log j))/(\pi j)\) for j large; summation of log j/j, 1/j, and 1/(j log j) gives stated terms. Ignore finitely many early j in all asymptotic sums.

Bound the nonnegative quadratic remainder. Let \(U_j=r_j/m_j\); by (8), \(E(U_j-1)^2=O((\log j)^{-2})\). On \(U_j\ge v_j=(\log j)^{-1/2}\),
\(E[(U_j-1)^2/U_j;\,U_j\ge v_j]\le v_j^{-1}O((\log j)^{-2})=O((\log j)^{-3/2})\). On \(U_j<v_j<1\), numerator bounded by one. Since \(m_j/b_j\) is bounded above and below, (9) yields \(\Pr(U_j<v_j)\le C e^{-c(\log j)^{1/4}}\) and uniform inverse second moments. Cauchy–Schwarz shows \(E[U_j^{-1};U_j<v_j]\) decays faster than any inverse power of log j. Therefore
\[
 E[D_j^2/(m_j^2 r_j)]
   =m_j^{-1}E[(U_j-1)^2/U_j]
   =O(1/(j\sqrt{\log j})).
\]
Summing gives \(O(\sqrt{\log n})=o(\log n)\), so nonnegative remainder sum \(o_P(\log n)\) by Markov.

Next \(L_n=\sum_{j<n}D_j/m_j^2\) has mean zero. We prove \(\operatorname{Var}L_n=O(\log n\log\log n+1)=o((\log n)^2)\). By (8), \(\|D_j\|_2/m_j^2\le C/j\), so all weighted covariances bounded by \(C/(jk)\) for j,k sufficiently large. For \(j\le k\), let \(r'_{k-j}\) count the range of suffix from step j through k, translated to its starting point. It is independent of the path up to step j and hence independent of \(D_j\). The full range satisfies pointwise \(0\le r_k-r'_{k-j}\le r_j\), by taking union of prefix and suffix. Thus
\[
 |\operatorname{Cov}(D_j,D_k)|
  =|E[D_j(r_k-r'_{k-j})]|
  \le\|D_j\|_2\|r_j\|_2
  \le C j^2/(\log j)^3 .
\]
Dividing by \(m_j^2m_k^2\) gives improved weighted bound \(C(\log k)^2/[k^2\log j]\) for j,k≥3. Fix A>3. For near pairs \(j\ge k/(\log k)^A\), sum \(C/(jk)\) over j≤k, giving \(O((1+\log\log k)/k)\) per k; sum over k up to n gives \(O(\log n\log\log n)\). Far pairs \(3\le j<k/(\log k)^A\): use improved bound and \(\sum_{j≤x,j≥3}1/\log j=O(x/\log x)\), to get \(O(1/[k(\log k)^{A-1}])\) per k as \(\log(k/\log^A k)\sim\log k\). This is summable. The finitely many j<3 terms have covariance bounded using the same suffix independence and fixed finite \(\|D_j\|_2,\|r_j\|_2\), hence weighted bound \(O((\log k)^2/k^2)\), summable. The symmetric other half and diagonal are harmless. Thus variance bound proved without assuming independence of inter-discovery times. Chebyshev gives \(L_n=o_P(\log n)\).

By (15),(16) and a.s. finite holding martingale remainder,
\[
 T_n=\frac{(\log n)^2}{2\pi}+\frac{c_0}{\pi}\log n+o_P(\log n).
 \tag{17}
\]
For fixed ε>0 define integer thresholds \(n_\pm=\lfloor \exp(\sqrt{2\pi t}-c_0\pm\epsilon)\rfloor\) (ceil for upper if desired). Plugging these deterministic sequences into (17) gives \(T_{n_\pm}-t=(\pm\epsilon/\pi)\sqrt{2\pi t}+o_P(\sqrt t)\). With probability tending one, \(T_{n_-}\le t<T_{n_+}\), and hence \(\log n(t)-\sqrt{2\pi t}+c_0\to0\) in probability by sending ε↓0. Along random \(n(t)\to\infty\) a.s., ordinary a.s. LLN \(r_{n(t)}\sim\pi n(t)/\log n(t)\) holds. Substitute threshold inversion to obtain (2). This is a sharp typical planar scaling, including the \(t^{-1/2}\) prefactor and explicit constant, not just the leading log law. We do not assert that \(\mathcal R_t\) at this refined scale is uniformly integrable; (3) separately provides correct logarithmic moment growth.

## 9. Explosion mean and exact near-critical constants

For fixed \(a>1\), positivity and (9) give
\[
 E T_\infty(a)=\sum_{j\ge0}E r_j^{-a}
    \le C_a\sum_{j\ge0} b_j^{-a}<\infty.
\]
For \(a\in[1,1+\eta]\) with fixed finite \(\eta>0\), ordinary range LLN and (9) imply
\[
 \sup_{a\in[1,1+\eta]}
   \big|E[(r_j/b_j)^{-a}]-c_d^{-a}\big|\to0\quad(j\to\infty). \tag{18}
\]
For rigorous uniformity, the inverse powers on a compact interval of normalized range bounded away from zero and infinity form an equicontinuous bounded family in the range variable and parameter a; use convergence in probability to c_d. The lower tail of normalized range contributes uniformly vanishing by higher inverse moments (9); upper tail of inverse power is bounded and tends zero in probability as normalized range→c_d. Thus (18). Since \(c_d^{-a}\) uniformly bounded away from zero on this compact a interval, (18) and divergence of \(\sum b_j^{-a}\) as \(a\downarrow1\) yield
\(ET_\infty(a)\sim c_d^{-a}\sum_j b_j^{-a}\): choose tail starting index sufficiently large with uniform relative error ε by (18), finite initial expectations \(r_j^{-a}\le1\) negligible versus diverging tail, then ε↓0. In d≥3 the sum is \(\zeta(a)\sim1/(a-1)\). In d=2, it is asymptotic as a↓1 to \(\sum_{j\ge2} j^{-a}(\log j)^a\sim\Gamma(a+1)/(a-1)^{a+1}\sim1/(a-1)^2\). For the first equivalence, \(b_j^{-a}/[j^{-a}(\log j)^a]\to1\) uniformly on compact a, use diverging sum. For the second, on x≥e the function \(x^{-a}(\log x)^a\) decreases, so sum differs from integral by O(1) uniformly near a=1; substitution y=log x gives gamma integral, omitted bounded endpoints negligible. Final asymptotic follows \((a-1)^{-(a-1)}\to1\) and Γ(a+1)→1. Using \(c_2=\pi,c_d=\gamma\) proves all constants (5).

The theory therefore verifies source finite-d heuristic results (1), original logarithmic mean critical exponents, and explosion threshold, while adding robust all-moment/typical refinements and exact near-critical constants and residual laws. The one-dimensional critical source's distinct erroneous mean/determinism is addressed in our separate main proof. No claims beyond these precisely stated scopes.
