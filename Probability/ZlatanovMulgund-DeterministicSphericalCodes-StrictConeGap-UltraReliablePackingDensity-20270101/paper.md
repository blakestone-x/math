# The circular-cone converse is strictly unattainable at fixed-dimensional critical loading
## Exact ultra-reliable deterministic coding correction from Euclidean packing density

Blake Stone — January 1, 2027

### Abstract

For optimal deterministic equal-energy Gaussian coding in fixed real dimension, the classical circular-cone converse has a strictly positive limiting gap at every fixed positive critical loading in dimensions at least three. We give an explicit bound in terms of Euclidean packing density and one Gaussian cap integral, via a tangent-deficit identity and a bound on isolated centers. Together with the companion strict deterministic-versus-iid comparison, the result places the exact optimal fixed-error rate strictly between the iid achievable rate and the circular-cone converse, except in dimension two where the cone limit is attained. In the sequential ultra-reliable limit, the ratio of the optimal code-count constant to the cone-bound constant tends exactly to Euclidean sphere-packing density. The deterministic-to-iid advantage has an explicit leading equivalent. This addresses the distinction between a gap in known rate bounds and actual coding loss explicitly emphasized in Zlatanov's 2026 paper.

## 1. Results

Use the fixed-dimensional spherical AWGN model of the preceding companions on Mulgund's Gaussian maxima and exponential moments. The signal dimension is \(d=m+1\ge2\), the amplitude is \(\tau>0\), the \(n\) signals are equiprobable means \(\tau u_i\), \(u_i\in S^m\), and noise is standard \(d\)-dimensional Gaussian. Put \(A=|S^m|\), \(s_n=(n/A)^{1/m}\), and write \(p_n(\tau)\) for the best average maximum-likelihood correct probability.

The companions establish that if \(n\to\infty\) and \(\tau/s_n\to\lambda\in(0,\infty)\),
\[
 p_n(\tau)\longrightarrow S_m(\lambda),\qquad
 S_m(\lambda)= \frac{\lambda^m}{(2\pi)^{m/2}}
 \sup_{\substack{L>0,\;P\subset T_L^m\\1\le |P|\le L^m}}
      L^{-m}\int_{T_L^m}e^{-\lambda^2\operatorname{dist}(x,P)^2/2}\,dx ,
 \tag{1}
\]
where \(T_L^m=\mathbb R^m/L\mathbb Z^m\). The iid uniform direction ensemble has limiting success
\[
 T_m(\lambda)=\mathbb E\exp[-\omega_m(W/\lambda)^m],
 \tag{2}
\]
where \(\omega_m\) is unit-ball volume and \(W\) the norm of a standard \(m\)-dimensional Gaussian. The companion strict random-gap theorem establishes \(S_m>T_m\), and that both are continuous strictly increasing bijections from \((0,\infty)\) onto \((0,1)\). The iid formula and first-order fixed-error comparison with the cone converse are already in Nikola Zlatanov, arXiv:2607.14768v2 [1, Theorems 1–3 and §VI].

Put \(R=\omega_m^{-1/m}\) and
\[
 C_m(\lambda)=\Pr(W\le\lambda R).
 \tag{3}
\]
This is exactly the limiting success upper bound from the circular-cone converse of [1, Theorem 3, Eq. (50)]. The unit-sphere cap of solid angle fraction \(1/n\) has half-angle \(R/s_n+o(s_n^{-1})\); the transverse standard Gaussian determines cone exit at critical loading. Our noise normalization corresponds to amplitude \(\tau=\sqrt{d\gamma}\) if \(\gamma\) is the SNR per real coordinate in [1].

Let \(\Delta_m\) be the optimal packing density of equal Euclidean balls in \(\mathbb R^m\). Classical geometry gives \(\Delta_m<1\) for \(m\ge2\) and \(\Delta_1=1\).

**Theorem 1.** For every \(\lambda>0\) and \(R\Delta_m^{1/m}<r<R\),
\[
 C_m(\lambda)-S_m(\lambda)
 \ge \left(1-\frac{\Delta_m}{\omega_m r^m}\right)
 \int_{\{|x|<R,\ x_1>r\}}
 \left[
 \left(\frac{\lambda}{\sqrt{2\pi}}\right)^m e^{-\lambda^2|x|^2/2}
 -
 \left(\frac{\lambda}{\sqrt{2\pi}}\right)^m e^{-\lambda^2R^2/2}
 \right]dx>0.
 \tag{4}
\]
Consequently \(T_m(\lambda)<S_m(\lambda)<C_m(\lambda)\) for \(m\ge2\). For \(m=1\) the upper bound is attained: \(S_1=C_1>T_1\). The estimate is uniform over arbitrary period lengths and finite motifs, not merely strictness at each fixed configuration.

**Theorem 2.** For every \(m\ge1\),
\[
 \lim_{\lambda\to\infty}\lambda^{-2}\log(1-S_m(\lambda))
 =-R^2\Delta_m^{2/m}/2.
 \tag{5}
\]
For fixed success \(p=1-\varepsilon\in(0,1)\), denote the inverse thresholds by
\(\lambda_*(p)=S_m^{-1}(p)\), \(\lambda_{\rm iid}(p)=T_m^{-1}(p)\), and \(\lambda_{\rm cone}(p)=C_m^{-1}(p)\). The optimal and iid high-amplitude code-count constants, and the inverse cone-bound constant, respectively are
\[
 D_*(p)=A\lambda_*(p)^{-m},\qquad
 D_{\rm iid}(p)=A\lambda_{\rm iid}(p)^{-m},\qquad
 D_{\rm cone}(p)=A\lambda_{\rm cone}(p)^{-m}.
 \tag{6}
\]
The corresponding counts are asymptotic to \(D(p)\tau^m\), where for the cone this is the bound's inverse count, not an attainable coding claim. In \(m\ge2\), \(D_{\rm iid}(p)<D_*(p)<D_{\rm cone}(p)\) at each fixed \(p\); the second inequality is equality for \(m=1\).

As \(\varepsilon\downarrow0\), after taking the fixed-error high-amplitude limits,
\[
 \frac{D_*(1-\varepsilon)}{D_{\rm cone}(1-\varepsilon)}
 \longrightarrow\Delta_m,\qquad
 \frac{D_*(1-\varepsilon)}{D_{\rm iid}(1-\varepsilon)}
 \sim \frac{\Delta_m\Gamma(m)}
      {\Gamma(m/2)\,\varepsilon[\log(1/\varepsilon)]^{m/2}} .
 \tag{7}
\]
Thus the actual optimal-versus-converse rate difference, in natural log units per real coordinate, tends to \(-d^{-1}\log\Delta_m\). No assertion is made for a simultaneously moving reliability target at finite amplitude.

## 2. A uniform packing deficit

Fix a finite motif \(P\subset T_L^m\) of \(k=|P|\le L^m\) points, and take its lift \(\widetilde P=P+L\mathbb Z^m\). Write \(V_a\) for the ordinary Euclidean Voronoi cell of a representative center \(a\in P\) relative to the whole lift. Cells are bounded, with disjoint interiors, and their union covers space. Boundaries are null because they lie on countably many bisecting hyperplanes. Translating the pieces of each cell in period cubes gives the exact identities
\[
 \sum_{a\in P}|V_a|=L^m,\qquad
 S_P(\lambda)=L^{-m}\sum_{a\in P}
      \int_{V_a-a}\phi_\lambda(x)\,dx,
 \quad
 \phi_\lambda(x)=\left(\frac{\lambda}{\sqrt{2\pi}}\right)^m
                 e^{-\lambda^2|x|^2/2},
 \tag{8}
\]
where \(S_P\) is the normalized objective in (1) and \(S_m=\sup_P S_P\).

Put \(\rho=k/L^m\le1\), \(B=B_R(0)\) and \(t=\phi_\lambda(R e_1)\). For any measurable finite-volume set \(V\), define
\[
 J(V)=\int_{B\setminus V}(\phi_\lambda-t)\,dx
          +\int_{V\setminus B}(t-\phi_\lambda)\,dx .
\]
Both integrands are nonnegative by radial monotonicity. Since \(|B|=1\) and \(\int_B\phi_\lambda=C_m(\lambda)\), the exact identity
\[
 J(V)=C_m(\lambda)+t(|V|-1)-\int_V\phi_\lambda
\]
gives
\[
 C_m(\lambda)-S_P(\lambda)
  =(1-\rho)(C_m(\lambda)-t)+L^{-m}\sum_{a\in P}J(V_a-a).
 \tag{9}
\]
In particular \(C_m(\lambda)-t>0\), and the unused center density is accounted for explicitly, without any equal-cell-volume assumption.

Call a center in the lift isolated at scale \(r\) if all other lifted centers have distance at least \(2r\). This status is period invariant; let \(k_0\) be the number of isolated types. Radius-\(r\) balls around the isolated centers form a genuine periodic packing, including distinct copies of the same periodic type. Integration over a period gives
\[
 \frac{k_0}{L^m}\le\frac{\Delta_m}{\omega_m r^m}.
 \tag{10}
\]
For each nonisolated center \(a\), choose another lifted center \(b\) of distance \(<2r\), and put \(e=(b-a)/|b-a|\). Its Voronoi cell excludes all \(x+a\) with \(x\cdot e>|b-a|/2\). Thus for \(r<R\) it misses the cap \(\{|x|<R,x\cdot e>r\}\). By rotation invariance and positivity in the definition of \(J\),
\[
 J(V_a-a)\ge j_r(\lambda):=
   \int_{\{|x|<R,\ x_1>r\}}(\phi_\lambda-t)\,dx>0.
 \tag{11}
\]
Also \(j_r(\lambda)\le C_m(\lambda)-t\). Combining (9)–(11) gives
\[
 \begin{split}
 C_m(\lambda)-S_P(\lambda)
 &\ge (1-\rho)(C_m(\lambda)-t)
     +j_r(\lambda)(\rho-k_0/L^m)\\
 &\ge j_r(\lambda)(1-k_0/L^m)
 \ge j_r(\lambda)\left(1-\frac{\Delta_m}{\omega_m r^m}\right).
 \end{split}
\]
If \(r>R\Delta_m^{1/m}\) the right side is positive, independent of the motif. This proves (4); for \(m=1\), the unit spacing lattice has all cells equal translates of \(B=[-1/2,1/2]\) and attains the weak bound from (9).

For completeness, \(\Delta_2=\pi/\sqrt{12}<1\) is the classical Thue–Fejes Tóth theorem. In \(m\ge3\), the elementary Blichfeldt (1929) bound already suffices: for unit-ball packing centers define \(\psi(x)=(1-|x|^2/2)_+\). At any point translated to zero, let \(x_1,\ldots,x_h\) be its centers with positive \(\psi\). Pairwise distance at least 2 implies
\[
 h\sum_i|x_i|^2\ge\sum_{i<j}|x_i-x_j|^2\ge2h(h-1).
\]
Thus \(\sum_i\psi(x_i)\le1\) for \(h>0\), trivially also for \(h=0\). Integrating over a period proves density at most \(\omega_m/\int\psi=(m+2)/2^{m/2+1}<1\). The periodic supremum equals the Euclidean packing supremum by the large-cube padding argument below. One may use this explicit upper bound instead of the exact \(\Delta_m\) in (4).

## 3. Exact error exponent within the periodic curve

Put \(b=2R\Delta_m^{1/m}\). The supremal number density of \(a\)-separated centers is \((b/a)^m\) since radius-\(a/2\) balls around them form a packing. This supremum can be approached by cubically periodic patterns: take large cubes from packings approaching the Euclidean density supremum, pad each by a fixed-width empty boundary to avoid conflicts across copies, and periodically repeat. The padding has vanishing relative volume as cube size grows. This is the same standard packing-density fact used in the preceding joint high-SNR theorem.

Fix \(0<a<b\). A cubically periodic \(a\)-separated pattern of density \(>1\) exists since the supremal density exceeds one. Dilate all its coordinates and period by the \(m\)th root of its number density, obtaining density exactly one and retaining separation at least \(a\). Each cell now contains the centered ball of radius \(a/2\). By (8),
\[
 1-S_m(\lambda)\le\Pr(W>\lambda a/2).
\]
The logarithm of a fixed-dimensional chi tail is \(-x^2/2+o(x^2)\) as threshold \(x\to\infty\), by its elementary density proportional to \(x^{m-1}e^{-x^2/2}\). Hence the limsup in (5) is at most \(-a^2/8\); let \(a\uparrow b\).

For the lower bound fix \(a>b\). The isolation test at separation \(a\) gives \(k_0/L^m\le(b/a)^m<1\) by (10) with \(r=a/2\), without requiring \(r<R\). Each nonisolated cell is missing the halfspace \(\{x:x\cdot e>|c'-c|/2\}\) for some neighboring lifted center \(c'\) of distance \(<a\). Its Gaussian error is at least \(\bar\Phi(\lambda a/2)\), where \(\bar\Phi\) is the standard normal upper tail. Since the unused density contributes \(1-\rho\), (8) gives
\[
 \begin{split}
 1-S_P(\lambda)
 &=(1-\rho)+L^{-m}\sum_{c\in P}(1-\int_{V_c-c}\phi_\lambda)\\
 &\ge[1-k_0/L^m]\bar\Phi(\lambda a/2)
 \ge[1-(b/a)^m]\bar\Phi(\lambda a/2).
 \end{split}
\]
The lower bound is independent of the motif; infimize the errors and use the Gaussian tail exponent. Lim inf is at least \(-a^2/8\); let \(a\downarrow b\). This proves (5) directly, not by interchanging limits.

## 4. Fixed-error constants and actual coding loss

The companion proves the exact deterministic and iid fixed-error inversions in (6), by monotonicity of average success with code count and the continuous strictly increasing critical curves. The cone-bound inverse follows similarly from [1, Theorem 3] or from the small-cap asymptotic. Inverting the strict inequalities of Theorem 1 gives the asserted strict orders of the constants.

The chi tail and (5), evaluated at the inverse thresholds, give
\[
 \lambda_{\rm cone}(1-\varepsilon)^2
 \sim 2R^{-2}\log(1/\varepsilon),\qquad
 \lambda_*(1-\varepsilon)^2
 \sim 2R^{-2}\Delta_m^{-2/m}\log(1/\varepsilon).
 \tag{12}
\]
No derivative of an inverse curve is needed. Equation (2), dominated convergence with \(1-e^{-z}\le z\) for \(z\ge0\), and the elementary chi moment
\(\mathbb E W^m=2^{m/2}\Gamma(m)/\Gamma(m/2)\) yield
\[
 \lambda_{\rm iid}(1-\varepsilon)^m
    \sim\omega_m\,2^{m/2}
          \frac{\Gamma(m)}{\Gamma(m/2)}\varepsilon^{-1}.
 \tag{13}
\]
Combining (12)–(13) with (6) and \(\omega_m R^m=1\) proves (7). In rate units of natural log messages per real coordinate, the actual deterministic-to-iid gain after the fixed-error high-amplitude limit is consequently
\[
 \frac1d\left[
 \log(1/\varepsilon)-\frac m2\log\log(1/\varepsilon)
 +\log\frac{\Delta_m\Gamma(m)}{\Gamma(m/2)}
 \right]+o(1)
 \quad(\varepsilon\downarrow0),
\]
and the actual cone-minus-deterministic offset tends to \(-d^{-1}\log\Delta_m\). In bits divide by \(\log 2\). In contrast, the prior cone-versus-iid comparison has the same leading expression with the packing factor omitted.

For example, the limiting code-count ratio of optimum to cone bound is \(\pi/\sqrt{12}\) in real ambient dimension three, and \(\pi/\sqrt{18}\) in real ambient dimension four by the classical Kepler theorem. In dimension two it is identically one. These are direct substitutions of known packing densities.

## 5. Sources and exact priority scope

[1] N. Zlatanov, *Random Spherical Codes at High SNR: Error Transitions, Fixed-Error Data Rates, and Converse Gaps*, arXiv:2607.14768v2, https://arxiv.org/html/2607.14768v2 . Theorem 3 (50)–(52) gives the cone versus iid error curves and their strict order. Proposition 3 gives the exact rate-bound gap; the paragraph immediately following its proof (actual v2 HTML line 404) explicitly warns that the gap between the ensemble-achievable rate and the cone-bound rate is not a proven coding loss, because the converse may not be attainable. Section VI and Theorem 4 give their asymptotic gap as reliability changes, with that warning repeated at line 450. These are direct antecedents. The present contribution concerns the actual deterministic optimum and its strictly positive cone-bound deficit, and the exact packing correction (7). No first claim for the iid transition or the rate-bound gap is made.

[2] A. Ingber, R. Zamir, M. Feder, *Finite Dimensional Infinite Constellations*, IEEE Trans. Information Theory 59 (2013), 1630–1656, DOI 10.1109/TIT.2012.2224145, arXiv:1103.0171v3, https://arxiv.org/pdf/1103.0171v3 . Equation (25) and Section IV-D already give the unconstrained Euclidean AWGN sphere converse, including general average error and unequal Voronoi-cell volumes. We do not claim a new ordinary sphere bound, classical rearrangement, or fixed-cardinality minimum-distance principle. Equation (9) is a tangent form of classical rearrangement; the isolated-center count gives a uniform positive explicit gap over arbitrary periodic motifs and the compact sphere fixed-error consequences.

[3] A. Mulgund, *Stochastic Domination of Gaussian Maxima: A Resolution of the Weak Simplex Conjecture*, arXiv:2607.14087v4 Open Problem 8.2, and *Stochastic Domination of Gaussian Maxima by the Regular Simplex*, arXiv:2609.28452v2 Problem 7.2. The preceding fixed-dimensional phase theorems supply (1), not finite-\(n\) optimizer classifications. The strict-random-gap companion supplies (2), continuous strict monotonicity and fixed-error inversions.

[4] Classical Thue–Fejes Tóth planar packing, Blichfeldt's 1929 density bound, and the Kepler theorem are credited geometric inputs. The elementary Blichfeldt proof is supplied only for convenient self-contained dimensionwise strictness above dimension two.

Targeted current/historical searches for actual deterministic fixed-dimensional cone-bound nonattainment and the exact packing-density correction found [1] and [2] as direct antecedents, not an identical quantitative isolated-center deficit or deterministic fixed-error asymptotic ratio. Raw WRS (14,045 entries) and AIRR (5,021 entries) semantic screens returned no matching source or scope. We retain the precise distinction from general infinite-constellation, high-dimensional, fixed-cardinality and converse-only results.