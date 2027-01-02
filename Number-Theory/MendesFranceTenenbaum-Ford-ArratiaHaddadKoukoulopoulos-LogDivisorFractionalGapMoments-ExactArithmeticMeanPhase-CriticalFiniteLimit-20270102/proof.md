# Exact arithmetic mean phase of fractional logarithmic divisor gaps

January 2, 2027.

Mendès France and Tenenbaum (1993, §§3,6) introduced the normalized fractional gap sums for a positive integer's ordered divisors and distinguished the normal-order exponent \(\log2\) from the arithmetic mean threshold \(1-D\), where \(D=1-(1+\log\log2)/\log2\). Their final remark establishes mean unboundedness below \(1-D\) and boundedness strictly above it, but does not give the stated endpoint's finite limiting mean. We combine the preceding Poisson–Dirichlet full ranked gap law and exact critical energy theorem with Ford's sharp uniform divisor-in-interval estimate (2008). This proves an exact finite limiting arithmetic mean at and above the critical threshold, including its explicit critical convergence rate, and the sharp growth order in every divergent fractional range. The three divergent mean regimes are separated at \(1-\log(1/\log2)/\log2\); their two logarithmic factors arise from the edge and interior saddle in Ford's short multiplicative-interval estimate. No new estimate of Ford's counting function itself, no first definition of the statistic, and no first normal-order result are asserted.

## 1. Statement

For \(n\ge2\) order its divisors \(1=d_1<\cdots<d_{\tau(n)}=n\), set
\[
 F_\alpha(n)=\sum_{i<\tau(n)}
               \left(\frac{\log(d_{i+1}/d_i)}{\log n}\right)^\alpha\quad(\alpha>0),
 \qquad F_\alpha(1)=0.
\]
This is exactly the family \(F_\alpha\) introduced by Mendès France and Tenenbaum [MFT, (3.6),(6.1)]. Let \(b=\log2\), and define
\[
 D=1-(1+\log b)/b,\qquad
 \kappa=\log(1/b)/b,\quad
 \alpha_0=1-D,\quad \alpha_b=1-\kappa.
\]
Thus \(D=0.08607133\ldots\), \(0<\alpha_b<\alpha_0<1\). Let \(K\) be the binary subsum compact set of a \(\operatorname{PD}(1)\) partition of one, and \(G_i\) its ranked complementary gap lengths inside \([0,1]\). By the preceding results [R],[E],[S], \(K\) is null almost surely, \(\sum_iG_i=1\), and the energy \(c_\alpha=\mathbb E\sum_i G_i^\alpha\) is finite exactly for \(\alpha\ge\alpha_0\).

**Theorem 1 (finite mean, including the critical endpoint).** For \(\alpha_0<\alpha<1\),
\[
 \frac1X\sum_{n\le X}F_\alpha(n)
 =c_\alpha+O_\alpha\big((\log X)^{-(\alpha-\alpha_0)/(1+D)}\big). \tag{1}
\]
At the endpoint,
\[
 \frac1X\sum_{n\le X}F_{\alpha_0}(n)
 =c_{\alpha_0}+O\big((\log\log X)^{-1/2}\big)<\infty
 \quad\text{in the limit}. \tag{2}
\]
For \(\alpha=1\), the normalized sum equals one apart from \(n=1\). For \(\alpha>1\), the preceding ranked gap law [R] already gives convergence to \(c_\alpha\), with its stronger power-statistic error; no first result for that range is claimed. Thus the critical fractional moment for a finite limiting arithmetic mean is exactly \(\alpha_0\).

**Theorem 2 (complete divergent fractional range).** Write \(L=\log X\). For every fixed \(0<\alpha<\alpha_0\) the sharp orders are
\[
 \frac1X\sum_{n\le X}F_\alpha(n)\asymp_\alpha
 \begin{cases}
 L^{2^{1-\alpha}-1},&0<\alpha<\alpha_b,\\
 L^{1-\alpha-D}(\log L)^{-1/2},&\alpha=\alpha_b,\\
 L^{1-\alpha-D}(\log L)^{-3/2},&\alpha_b<\alpha<\alpha_0.
 \end{cases} \tag{3}
\]
All means are over positive integers. The symbol \(\asymp\) means two-sided finite positive bounds for large \(X\); no exact leading constants in the divergent ranges are asserted.

The source [MFT, printed p.224, final Remark following (6.25)] explicitly obtains a lower bound demonstrating mean divergence for \(\log2<\alpha<1-D\), and mean boundedness for \(1-D<\alpha<1\) from the then-available divisor-in-interval estimates. We fully credit those strict threshold statements. In particular (1) strengthens boundedness to a limiting constant; (2) resolves the equality case not included in that remark; and (3) gives sharp orders including both logarithmic transitions using the later Ford theorem. The normal-order assertions of [MFT] and the earlier quadratic mean of Matsunami are distinct and credited.

## 2. Exact neighborhood energy and fixed normalization

It is convenient to take \(X\) a positive integer first, \(L=\log X\), and \(N\) uniform on \(\{1,\dots,X\}\). Put
\[
 K_n^{(X)}=\{\log d/L:d\mid n\}\subset[0,s_n],\qquad
 s_n=\log n/L,\quad
 V_n(r)=|(K_n^{(X)})_r|,\quad \overline V_X(r)=\mathbb E V_N(r).
\]
The compact set is finite, contains its endpoints \(0,s_n\), and is symmetric with respect to \(s_n/2\) because \(d\mid n\) if and only if \(n/d\mid n\). It is a singleton when \(n=1\). Its internal gap lengths \(g_i=\log(d_{i+1}/d_i)/L\) sum exactly to \(s_n\).

For any such compact null set (also the random PD limit), \(V(r)=2r+\sum_i\min(2r,g_i)\); the exterior contributes \(2r\) and an interior open interval contributes the minimum. Thus for \(0<\alpha<1\), by direct integration on \(0<s<g_i\) and \(g_i<s<1\), followed by Tonelli,
\[
 \int_0^{1/2} r^{\alpha-2}(V_n(r)-2r)\,dr
   =2^{1-\alpha}\left(\frac{\sum_i g_i^\alpha}{\alpha(1-\alpha)}
                   -\frac{s_n}{1-\alpha}\right). \tag{4}
\]
For \(n=1\) both sides vanish. The same identity holds for the PD limit with \(s_n\) replaced by 1, with infinite values allowed. We may instead integrate \(V_n(r)\) itself at cost of the finite fixed exterior integral.

The desired mean is initially computed with denominator \(L^\alpha\). This differs negligibly from the normalization in the theorem: choose \(n\ge X e^{-\sqrt L}\), where \(s_n^\alpha=1+O_\alpha(L^{-1/2})\) uniformly; fixed-\(L\) gap energy equals \(s_n^\alpha F_\alpha(n)\). On smaller integers, \(F_\alpha(n)\le \tau(n)\) for every \(\alpha>0\), since each gap is at most one. The average omitted contribution is at most \(X^{-1}\sum_{n\le X e^{-\sqrt L}}\tau(n)\ll L e^{-\sqrt L}\), by summing divisors. This proves the equivalence of mean orders, and at bounded means changes error by at most \(O_\alpha(L^{-1/2})\), smaller than every error in (1),(2). Also \(\mathbb E s_N=1+O(1/L)\), by the elementary sum/integral of \(\log n\).

For later use the preceding HK-based ranked gap/compact set theorem [R] gives an exact coupling of \(K_N^{(X)}\) and \(K\) such that
\[
 \mathbb E d_H(K_N^{(X)},K)\ll 1/L. \tag{5}
\]
Indeed Haddad–Koukoulopoulos [HK, Theorem 1] give \(\mathbb E\sum|\log P_j(N)-L a_j|\ll1\) for the ordered prime-factor multiset and a PD partition \((a_j)\). Binary subsums of that multiset include all divisors exactly, and the Hausdorff distance of two subsum sets is at most the \(\ell^1\)-difference of their atom sequences. This is the fixed-\(L\) normalization of the cited result, so no extra random normalization is needed in (5).

## 3. Uniform Ford estimates for expected neighborhood volumes

Let \(H(X,y,z)\) count integers \(n\le X\) with a divisor in \((y,z]\), exactly as in Ford [F]. We will use his actual Theorem 1(v), printed p.371, with \(100\le y\le\sqrt X,\ z-y\ge1,\ z\le X\). Write
\[
 \eta=\log(z/y),\quad u=\eta/\log y,\quad
 \beta=-\frac{\log\eta}{\log\log y},\quad
 B=\log4-1=2b-1,\quad
 \xi=(\beta-B)\sqrt{\log\log y}.
\]
For \(\eta\le\log2\), \(\beta\ge0\); his function is
\[
 G(\beta)=
 \begin{cases}
 \dfrac{1+\beta}{b}\log\!\dfrac{1+\beta}{e b}+1,&0\le\beta\le B,\\
 \beta,&\beta\ge B .
 \end{cases} \tag{6}
\]
Ford's sharp estimate in these ranges is
\[
 \frac{H(X,y,z)}{X}\asymp
 \begin{cases}
 \eta,&0<\eta\le(\log y)^{-B},\\
 \dfrac{\beta}{\max(1,-\xi)(\log y)^{G(\beta)}},
          &(\log y)^{-B}\le\eta\le\log2,\\
 u^D(\log(2/u))^{-3/2},&\log2\le\eta\le\log y,\\
 1,&\eta\ge\log y .
 \end{cases} \tag{7}
\]
This formula includes the factor \(\beta\) in the numerator of the short middle interval. In the first branch the stated restriction \(z-y\ge1\) is essential; we handle its failure directly. The comparison constants in that theorem are absolute in the stated domain. In particular \(G(0)=D,\ G'(0)=\kappa,\ G'(B)=1,\ G(B)=B\).

By symmetry of each divisor log set, with \(\rho=rL\) we have
\[
 \overline V_X(r)
 \le 2r+\frac2L\int_0^{L/2}\frac{H(X,e^{s-\rho},e^{s+\rho})}{X}\,ds, \tag{8}
\]
where at endpoints outside \(y\ge1\) use the trivial probability bound one. This follows by writing the interior neighborhood length as twice its integral over \([0,s_n/2]\), changing to the unnormalized log-divisor variable \(s\), then enlarging \(s_n L/2\le L/2\). A closed versus half-open interval changes at most finitely many \(s\) for each \(n\) and does not affect the integral. Conversely, for any interval of log positions \(s\in[0,L]\) the same integrand, with factor \(1/L\), gives a **lower bound** for \(\overline V_X(r)\), because occurrence means that log position is within \(\rho\) of some actual log divisor, whether or not it is below its midpoint. This lower bound does not need divisor symmetry. The actual neighborhood may extend slightly outside \([0,1]\); integrating inside is always valid.

### 3.1. The macroscopically thick range

For \(1/L\le r\le r_*\), where \(r_*>0\) is any sufficiently small fixed constant (e.g. \(1/16\)), \(\eta=2rL\ge2\). In (8) set \(\ell=s-\rho=\log y\). The part where \(\ell<\max(\log100,\eta)\) has length \(O(\eta+1)\), hence contributes \(O(r)\). On the rest \(y\ge100,\ z=e^\eta y\) satisfies \(z-y\ge1,\ y\le\sqrt X,\ z\le X\), and \(0<u=\eta/\ell\le1\). Thus (7) and (8) bound
\[
 \overline V_X(r)\ll r+\int_{2r}^{1}
       (2r/w)^D\,[\log(w/r)]^{-3/2}\,dw
 \ll r^D[\log(1/r)]^{-3/2}. \tag{9}
\]
For the last inequality split the integral at \(w=\sqrt r\). Before that point use \(\log(w/r)\ge\log2\) and integrate \(w^{-D}\) to bound by \(O(r^{D+(1-D)/2})\). After it use \(\log(w/r)\ge(\log(1/r))/2\) and the bounded integral of \(w^{-D}\), as \(0<D<1\). The \(O(r)\) term is smaller than the claimed bound as \(r\downarrow0\), and fixed larger radii are harmless.

The PD neighborhood itself satisfies \(\mathbb E V_K(r)\ll r^D[\log(1/r)]^{-3/2}\) by [S, strict saturation at \(\theta=q=1\)], since \(\kappa<1\).

### 3.2. The microscopic range and its integer seam

Take \(0<r\le1/L\), so \(\eta=2rL\in(0,2]\). In (8) use \(\ell=s-\rho\) as above. Write \(y=e^\ell,\ z=e^\eta y\). The parts with \(y<100\), or \(z-y<1\), must **not** be estimated by formally extending (7) beyond its hypotheses. Instead any actual divisor there is an integer \(d\le C(1+1/\eta)\): if \(y<100\), then \(z<100e^2\); if \(z-y<1\), then \(y<1/(e^\eta-1)\le1/\eta\) and \(z<y+1\). This also covers \(y<1\). For each integer \(d\) in this range the log-position condition \(y<d\le e^\eta y\) confines \(\ell\) to an interval of length \(\eta\), and \(\mathbb P(d\mid N)\le1/d\). A union bound integrated over all such \(\ell\) gives
\[
 \text{seam contribution to }\overline V_X(r)
 \ll \frac{\eta}{L}\big(1+\log^+(1/\eta)\big).
 \tag{10}
\]
The same bound works if one enlarges the small fixed cutoff \(\ell=\log100\) to any absolute \(\ell_0\), with changed constants. Crucially the bound is not a pointwise probability estimate at extremely narrow intervals near a specific integer; it is an integrated estimate, which is what (8) needs.

For the remaining positions \(\ell\ge\ell_0\) and \(z-y\ge1\), \(y\le\sqrt X,\ z\le X\) for all large \(X\), so (7) applies uniformly. Define \(Q_\ell(\eta)\) for \(0<\eta\le2\) by the right-hand comparison functions in (7), writing \(\log y=\ell\). For \(\log2\le\eta\le2\) and sufficiently large fixed \(\ell_0\), this is
\(\asymp\ell^{-D}(\log\ell)^{-3/2}\).
In the other two branches set \(\eta=\ell^{-\beta}\) and use the exact \(\beta,B,\xi\) formula. Since all integrands are nonnegative, after taking the uniform upper bound by \(Q_\ell\) we may enlarge the domain to all \(\ell\in[\ell_0,L/2]\), and all \(0<\eta\le2\), regardless of the integer seam already treated. From (8),(10) we obtain, for \(0<\alpha<1\),
\[
 \int_0^{1/L} r^{\alpha-2}(\overline V_X(r)-2r)\,dr
 \ll_\alpha L^{-\alpha}
  +L^{1-\alpha}\frac1L\int_{\ell_0}^{L/2} J_\alpha(\ell)\,d\ell,
 \qquad
 J_\alpha(\ell)=\int_0^2\eta^{\alpha-2}Q_\ell(\eta)\,d\eta .
 \tag{11}
\]
Here the seam contribution arises from substituting \(r=\eta/(2L)\) into (10); \(\int_0^2\eta^{\alpha-1}(1+\log^+(1/\eta))d\eta<\infty\). Constants absorb the factor \(2^{1-\alpha}\).

There is also a corresponding lower bound, sufficient to identify (3), given by the principal saddle intervals in \(J_\alpha\) over \(\ell\in[L/5,L/4]\). Indeed choose within the middle branch \(\eta=\ell^{-\beta}\) with the \(\beta\) windows specified in §4. They are all bounded between 0 and \(B\), and give \(\eta\ge\ell^{-B}\). Thus \(z-y\ge y\eta\gg1\), \(y=e^\ell\) lies between \(X^{1/5}\) and \(X^{1/4}\), and \(z\le X\) for large \(X\). The log position \(s=\ell+\eta/2\) lies inside \([0,L]\). Ford's lower comparison applies throughout, and the lower integration described after (8) yields
\[
 \int_0^{1/L}r^{\alpha-2}\overline V_X(r)\,dr
 \gg_\alpha L^{1-\alpha}\frac1L\int_{L/5}^{L/4} 
             J_\alpha^{\,\mathrm{main}}(\ell)\,d\ell, \tag{12}
\]
where \(J_\alpha^{\,\mathrm{main}}\) denotes exactly the integral over those windows. Subtracting the exterior contribution \(2r\) in (12) costs only \(O_\alpha(L^{-\alpha})\). No statement for \(z-y<1\) has been presumed in either direction.

## 4. Exact one-dimensional saddle analysis

Put \(w=\log\ell,\ \lambda=1-\alpha\in(0,1)\). The middle branch of \(J_\alpha(\ell)\), using \(\eta=\ell^{-\beta}\), \(d\eta=-w\eta\,d\beta\), is exactly, up to the defining comparison constants,
\[
 w\int_{\log(1/b)/w}^{B}
          \frac{\beta e^{w(\lambda\beta-G(\beta))}}
               {\max(1,(B-\beta)\sqrt w)}\,d\beta. \tag{13}
\]
The smallest \(\beta\) corresponds to \(\eta=b=\log2\). The first branch \(0<\eta\le\ell^{-B}\) contributes exactly \(\ell^{-\alpha B}/\alpha\) up to its comparison constant, and the third constant-\(\eta\) branch contributes \(O_\alpha(\ell^{-D}w^{-3/2})\). We calculate the main order of (13), including lower windows for (12).

Define \(\Phi(\beta)=\lambda\beta-G(\beta)\) on \([0,B]\). Its second derivative equals \(-1/[b(1+\beta)]\), negative and bounded away from zero and infinity in absolute value. Its derivative at0 is \(\lambda-\kappa\), and at \(B\) is \(-\alpha<0\). Thus the maximizer never equals \(B\) for any fixed \(\alpha>0\). Choose a fixed \(\varepsilon_\alpha>0\) so that on the last interval \([B-\varepsilon_\alpha,B]\), the value is uniformly strictly below the maximum. The contribution of that interval to (13) is at most \(Cw e^{w(\Phi_{\max}-c_\alpha)}\), using denominator at least 1; the separate first branch exponent \(-\alpha B=\Phi(B)\) is also strictly lower. These contributions are negligible for the orders below. On \([0,B-\varepsilon_\alpha]\) the denominator is comparable to \(\sqrt w\) for large \(w\); the prefactor in (13) is then comparable to \(\sqrt w\).

* If \(\lambda<\kappa\), equivalently \(\alpha>\alpha_b\), the maximum is \(\Phi(0)=-D\), with negative derivative. By concavity \(\Phi(\beta)\le-D-c_\alpha\beta\) for \(\beta\ge0\). Enlarging integration to \(\beta\ge0\) gives upper \(\sqrt w\,e^{-Dw}\int_0^\infty\beta e^{-c_\alpha w\beta}d\beta\ll_\alpha\ell^{-D}w^{-3/2}\). For the matching lower choose \(\beta\in[1/w,2/w]\), which lies within the actual interval (13) for large \(w\) since \(\log(1/b)<1\). The derivative is bounded near 0, so \(\Phi(\beta)\ge-D-C_\alpha/w\), and the numerator \(\beta\) is comparable to \(1/w\). This interval gives the matching order and is the lower window in (12).
* If \(\lambda=\kappa\), equivalently \(\alpha=\alpha_b\), the same maximum is at 0 but has zero derivative, so \(\Phi(\beta)\le-D-c\beta^2\). The upper bound is now \(\sqrt w\,e^{-Dw}\int_0^\infty\beta e^{-cw\beta^2}d\beta\ll\ell^{-D}w^{-1/2}\). The lower window \([1/\sqrt w,2/\sqrt w]\) has \(\Phi(\beta)\ge-D-C/w\) by the bounded second derivative, with numerator of size \(w^{-1/2}\), giving the matching order.
* If \(\lambda>\kappa\), equivalently \(0<\alpha<\alpha_b\), the unique maximizer is the interior point \(\beta_*=b2^\lambda-1\in(0,B)\). Since \(1+\beta_*=b e^{b\lambda}\), its value is
\[
 \Phi(\beta_*)=2^\lambda-1-\lambda=2^{1-\alpha}-2+\alpha.
 \tag{14}
\]
The upper bound of (13) is \(O_\alpha(\sqrt w e^{w\Phi(\beta_*)}\int_\mathbb R e^{-c w(\beta-\beta_*)^2}d\beta)\ll_\alpha\ell^{\Phi(\beta_*)}\), using bounded \(\beta\). For the lower take \(|\beta-\beta_*|\le1/\sqrt w\), within the allowed interval away from both ends for all sufficiently large \(w\); then \(\beta\) is bounded below and \(\Phi(\beta)\ge\Phi(\beta_*)-C/w\), giving the same order.

In each case the \(\eta\in[b,2]\) contribution is at most the claimed main order (the last case has \(\Phi(\beta_*)>-D\)). Thus, denoting the corresponding lower-window integral by \(J_\alpha^{\mathrm{main}}\), we have both
\[
 J_\alpha(\ell)\asymp_\alpha J_\alpha^{\mathrm{main}}(\ell)\asymp_\alpha
 \begin{cases}
 \ell^{-D}(\log\ell)^{-3/2},&\alpha>\alpha_b,\\
 \ell^{-D}(\log\ell)^{-1/2},&\alpha=\alpha_b,\\
 \ell^{\,2^{1-\alpha}-2+\alpha},&0<\alpha<\alpha_b .
 \end{cases} \tag{15}
\]
All implied constants can depend on fixed \(\alpha\) and not on \(\ell,X\). Even for \(\alpha\) very close to 0 the maximizer is a fixed positive distance from \(B\), so the preceding exponentially small endpoint argument applies. We do not claim uniformity in \(\alpha\) approaching a transition.

Each power exponent on the right is at least \(-D>-1\). For a fixed exponent \(p>-1\) and real \(h\), the normalized integral of \(\ell^p(\log\ell)^h\) from any fixed sufficiently large \(\ell_0\) up to \(L/2\) is \(O_{p,h}(L^p(\log L)^h)\), and its integral on \([L/5,L/4]\) divided by \(L\) is comparable to that same expression. One proof splits the upper integral at \(\sqrt L\): below it the polynomial decay relative to \(L^{p+1}\) dominates every fixed logarithm, and above it \(\log\ell\asymp\log L\) and the integral of \(\ell^p\) is \(O(L^{p+1})\). The lower comparison is immediate on the fixed-ratio interval. Combining (11),(12),(15), in the notation of (3), proves the following exact scale order for the microscopic portion of the energy:
\[
 \int_0^{1/L}r^{\alpha-2}(\overline V_X(r)-2r)\,dr
 \asymp_\alpha
 \begin{cases}
 L^{1-\alpha-D}(\log L)^{-3/2},&\alpha>\alpha_b,\\
 L^{1-\alpha-D}(\log L)^{-1/2},&\alpha=\alpha_b,\\
 L^{2^{1-\alpha}-1},&0<\alpha<\alpha_b .
 \end{cases} \tag{16}
\]
The exterior/seam error \(O_\alpha(L^{-\alpha})\) is negligible even when the first expression tends to zero, since the ratio of that first expression to \(L^{-\alpha}\) is \(L^{1-D}(\log L)^{-3/2}\to\infty\). Thus the lower subtraction in (12) does not affect any order. This scale analysis is the exact mechanism for the new arithmetic regimes.

## 5. Divergent mean orders

Suppose \(0<\alpha<\alpha_0\). By (9), the remaining radius integral from \(1/L\) to \(r_*\) is at most
\[
 C_\alpha\int_{1/L}^{r_*}r^{\alpha-2+D}[\log(1/r)]^{-3/2}dr
 \ll_\alpha L^{1-\alpha-D}(\log L)^{-3/2}.
 \tag{17}
\]
Indeed after \(z=\log(1/r)\) the integral is of \(e^{(\alpha_0-\alpha)z}z^{-3/2}\) up to \(z=\log L\), dominated by its upper end; splitting at \((\log L)/2\) proves the displayed bound. Fixed larger radii contribute \(O_\alpha(1)\). In the regime \(\alpha>\alpha_b\), (16) already has the same order as (17); at \(\alpha=\alpha_b\) (16) has the extra logarithmic factor of order \(\log L\); for \(\alpha<\alpha_b\) the exponent in (16) is strictly larger because the maximum \(\Phi(\beta_*)\) is strictly bigger than \(-D\). Hence the total integral in (4) has exactly the order of (16) for each of these regimes. All diverge polynomially in \(L\) as \(\alpha<\alpha_0\); the bounded additive \(s_n\) term in (4) cannot affect the order. The denominator transfer in §2 gives (3).

## 6. Finite limiting constants and quantified convergence

Suppose \(\alpha_0\le\alpha<1\). Formula (16) gives a microscopic contribution
\[
 O_\alpha(L^{-(\alpha-\alpha_0)}(\log L)^{-3/2}),
 \tag{18}
\]
which tends to zero even at equality. The exterior term has negligible order \(O_\alpha(L^{-\alpha})\). This uniform microscopic control is the essential input missing from the mere ranked \(\ell^1\)-convergence in this fractional range, because a sum of powers \(\alpha<1\) need not be continuous in \(\ell^1\).

We give a quantitative comparison using (5). For any two compact subsets \(A,B\subset[0,1]\) with Hausdorff distance \(h\), and \(0<r\le1/2\),
\[
 \big||A_r|-|B_r|\big|\le C h/r. \tag{19}
\]
If \(h>r/2\), both volumes are bounded by 2, and the bound follows. Otherwise \(A_{r-h}\subset B_r\subset A_{r+h}\), and the volume difference is bounded by \(|A_{r+h}|-|A_{r-h}|\). For any compact \(A\), whether null or not, write its neighborhood volume inside its endpoint hull as its own length plus \(\sum\min(2r,g)\) over complementary gaps; exterior lengths give \(2r\). A radius increase from \(r-h\) to \(r+h\) affects at most the gaps of size \(>2(r-h)\ge r\), of which there are at most \(1/r\), and changes each by at most \(4h\), plus \(4h\) exterior. This proves (19); exchanging the sets gives the same comparison if desired. With (5), it follows
\[
 |\overline V_X(r)-\mathbb E V_K(r)|\ll (Lr)^{-1}. \tag{20}
\]

Choose \(r_0=L^{-1/(1+D)}\), lying between \(1/L\) and \(r_*\) for large \(L\). Integrating (20) above \(r_0\) with weight \(r^{\alpha-2}\) gives
\[
 O_\alpha(L^{-1}r_0^{\alpha-2})
 =O_\alpha(L^{-(\alpha-\alpha_0)/(1+D)}). \tag{21}
\]
Below \(r_0\), apply (18) in the microscopic arithmetic range and (9) in the remaining arithmetic range, while the PD neighborhood obeys the same macroscopic bound all the way to zero by [S]. If \(\alpha>\alpha_0\), the integral of this bound up to \(r_0\) is
\(O_\alpha(r_0^{\alpha-\alpha_0}[\log(1/r_0)]^{-3/2})\);
if \(\alpha=\alpha_0\), it is
\(O([\log(1/r_0)]^{-1/2})\).
These follow by comparison of \(r^{\alpha-2+D}\) and its antiderivative when \(\alpha>\alpha_0\), or the exact substitution \(z=\log(1/r)\) when equal. Combined with (18), (21), this gives the claimed order for the difference of the **full** energy integrals in (4), except that at \(\alpha=\alpha_0\) (21) as stated is merely \(O(1)\). For that single value instead choose \(r_0=L^{-c}\) with any fixed \(0<c<1/(1+D)\), for example \(c=1/[2(1+D)]\). Then (21) is \(O(L^{-1/2})\), whereas the small-radius integrals still have \(O((\log L)^{-1/2})\). The smaller-radius term from (18) is negligible as well.

Finally apply the limiting form of (4) with \(\sum G_i=1\), \(\mathbb E s_N=1+O(1/L)\), and the normalization transfer of §2. The finite integral for the PD side is precisely equivalent by (4) to \(c_\alpha\), which [S] established finite even at \(\alpha_0\); the estimates also independently verify integrability from the macroscopic PD bound. This proves (1),(2). If \(X\) is real, apply the results to \(\lfloor X\rfloor\); the denominator, logarithms and the corresponding two-sided and error estimates change by negligible factors. No issue arises at \(n=1\) by its stated convention.

## 7. Complete distributional phase and the quenched critical gap energy

There is a separate distinction between the finite arithmetic mean threshold \(\alpha_0\) just proved and the distributional threshold \(\log2\) of the underlying random gap energy. We give the missing critical distributional endpoint, and then the full weak limit for the remaining fractional powers.

**Theorem 3.** For the PD subsum set of intensity \(0<\theta<a_*=1/\log2\), with ranked complementary gap lengths \(G_i^{(\theta)}\), one has
\[
 \sum_i(G_i^{(\theta)})^\alpha<\infty\text{ a.s.}
 \quad\Longleftrightarrow\quad
 \alpha>\theta\log2,\qquad \alpha>0. \tag{22}
\]
In particular the equality case diverges almost surely. At \(\theta=a_*\) the critical power is 1, and its sum is exactly one; thus the equality assertion in (22) intentionally excludes that intensity.

For arithmetic intensity \(\theta=1\), if \(N\) is uniform on the positive integers up to \(X\), then
\[
 \begin{cases}
 F_\alpha(N)\ \Longrightarrow\ \sum_i G_i^\alpha,&\alpha>\log2,\\
 F_\alpha(N)\ \longrightarrow+\infty\text{ in probability},&0<\alpha\le\log2 .
 \end{cases} \tag{23}
\]
Consequently in the nonempty range \(\log2<\alpha<\alpha_0\) the arithmetic statistic converges weakly to a finite random variable with infinite expectation, even though the arithmetic means diverge with the exact orders above. The normal-order and tightness assertions of [MFT] are imported with full credit, not newly claimed.

**Proof of (22).** The strict cases are already established by the exact PSS dimension/covering argument in [E, §5], with gap-energy identity (4) applied pathwise. We address \(\alpha=\theta b\in(0,1)\), \(b=\log2\). The uniform fractional collision estimate of [S, §5] applies under the original rate \(\theta<a_*\): if \(R_m\) is the GEM residual, \(U_m=R_m/R_{m-1}\), and \(C_m=2^{-m}\) times the number of labelled first-\(m\) subsum pairs within distance \(2R_m\), there exist \(s\in(0,1)\) and \(B_\theta<\infty\) such that \(\sup_m\mathbb E_\theta C_m^s\le B_\theta\). Recall the exact radial-annulus lower estimate, which uses only finite-prefix Cauchy–Schwarz and monotonicity:
\[
 \int_{R_m}^{R_{m-1}} r^{\alpha-2}V_\theta(r)\,dr
 \ge \frac{2}{1-\alpha}\,R_m^\alpha2^m
                \frac{1-U_m^{1-\alpha}}{C_m}. \tag{24}
\]
Here \(V_\theta(r)=|(K_\theta)_r|\).

Choose a fixed \(p>1\) also satisfying \(ps>1\). Markov and summability give \(\sum_m\mathbb P_\theta(C_m>m^p)<\infty\), so \(C_m\le m^p\) eventually almost surely by the first Borel–Cantelli lemma. The density \(\theta u^{\theta-1}\) of \(U_m\) is bounded near 1, hence likewise \(\sum_m\mathbb P_\theta(1-U_m<m^{-p})<\infty\), so \(1-U_m\ge m^{-p}\) eventually almost surely. The concavity tangent inequality \(1-u^{1-\alpha}\ge(1-\alpha)(1-u)\) for \(0\le u\le1\) then gives an eventual lower bound \((1-\alpha)m^{-p}\) for that numerator. Neither application requires independent collision counts.

On the other hand,
\[
 \log(R_m^\alpha2^m)=m b-\alpha\sum_{i=1}^m E_i
 \quad(E_i\text{ iid exponential of rate }\theta).
\]
At \(\alpha=\theta b\) this is a centered iid-increment random walk of finite strictly positive variance \(b^2\) per step. The classical Hartman–Wintner law of the iterated logarithm gives limsup of its normalized value by \(\sqrt{2b^2m\log\log m}\) equal to 1 almost surely. In particular it exceeds a positive constant times \(\sqrt m\) for infinitely many \(m\). The lower bound in (24) thus exceeds \(2m^{-2p}\exp(c\sqrt m)\) along an almost surely infinite subsequence and tends to infinity there. Since the intervals \([R_m,R_{m-1}]\) are disjoint except at endpoints and contained in \((0,1]\), their nonnegative integral contributions force \(\int_0^1 r^{\alpha-2}V_\theta(r)dr=\infty\). The exterior term \(2r\) and radii \([1/2,1]\) have always finite integral. The exact gap energy identity (4), with the sum of internal lengths equal to one by PSS nullity, now gives divergence of the critical gap energy. This proves (22).

**Proof of (23).** The ranked gap law [R] states convergence in \(\ell^1\) of the distribution of the decreasing normalized logarithmic divisor-gap vector \(g^{(N)}\) (now divided by the actual \(\log N\) for \(N>1\), with a harmless convention at \(1\)) to \(G=(G_i)\).

First take \(\alpha>\log2\). Choose \(\alpha'\) satisfying \(\log2<\alpha'<\min(\alpha,1)\). The exact proof of [MFT, Theorem 3, printed p.216, equation (6.2)] states that for every \(\varepsilon>0\) and every fixed \(\alpha'>\log2\), a set of integers of lower natural density exceeding \(1-\varepsilon\) has \(F_{\alpha'}(n)\le C_{\varepsilon,\alpha'}\). This is precisely the tightness in probability of \(F_{\alpha'}(N)\) as \(X\to\infty\); finitely many small \(X\) may be absorbed into the bound. It is stronger than an arbitrary slowly growing density-one bound, and we use this actual assertion, not merely the density-one conclusion (3.7). Tightness of the PD limiting \(F_{\alpha'}\) follows also from (22).

To see continuity with controlled tails, for \(0<\delta<1\) define \(p_{\alpha,\delta}(u)=u^\alpha\min(1,u/\delta)\) on \(0\le u\le1\). This function is Lipschitz (on \(0\le u\le\delta\) it is \(u^{\alpha+1}/\delta\), on the rest \(u^\alpha\)) and vanishes at 0. Hence the map \(g\mapsto\sum_i p_{\alpha,\delta}(g_i)\) on nonnegative \(\ell^1\) vectors of coordinates at most one is Lipschitz in \(\ell^1\), by termwise comparison. It converges in distribution for \(g^{(N)}\) by [R]. The discarded tail is bounded deterministically by
\[
 0\le\sum_i g_i^\alpha-\sum_i p_{\alpha,\delta}(g_i)
 \le\sum_{g_i\le\delta}g_i^\alpha
 \le \delta^{\alpha-\alpha'}\sum_i g_i^{\alpha'} .
\]
By the two tightness statements just established this error tends to zero uniformly in probability as \(\delta\downarrow0\) for the arithmetic vectors and for the PD vector. The standard converging-together argument for weak convergence (or bounded Lipschitz tests followed by letting \(\delta\downarrow0\)) proves the first line of (23).

For \(0<\alpha\le\log2\) the PD power sum is infinite almost surely by (22) at \(\theta=1\). For each fixed \(k\) the partial sum of the first \(k\) ranked coordinates' \(\alpha\)-powers is continuous in \(\ell^1\). Therefore for each finite \(M>0\), Portmanteau on the open event exceeding \(M\) gives
\[
 \liminf_{X\to\infty}\mathbb P\{F_\alpha(N)>M\}
 \ge \mathbb P\left\{\sum_{i=1}^kG_i^\alpha>M\right\}.
\]
Letting \(k\to\infty\) makes the right side tend to 1, proving divergence in probability, including the critical value \(\alpha=\log2\). This completes (23). Neither convergence in distribution nor divergence in probability is a claim of pointwise almost-every-integer divergence.

## 8. Sources and exact distinctness

[MFT] M. Mendès France and G. Tenenbaum, *Systèmes de points, diviseurs et structure fractale*, Bull. Soc. Math. France 121 (1993), 197–225, DOI 10.24033/bsmf.2207, https://www.numdam.org/item/BSMF_1993__121_2_197_0.pdf . Actual (3.6),(6.1) define the exact normalized statistic; the normal-order dimension is \(\log2\). Their printed p.224 final Remark following (6.25) explicitly states that the arithmetic mean bound fails for \(\log2<\alpha<1-D\), and is established for \(1-D<\alpha<1\), using then-existing Tenenbaum estimates. We credit these strict-threshold results, not first strict divergence or boundedness, and supply the equality case, limiting mean and sharp divergent scale orders.

[F] K. Ford, *The distribution of integers with a divisor in a given interval*, Annals of Mathematics 168 (2008), 367–433, actual Theorem 1(v) printed p.371 and definitions (1.2),(1.3) printed p.369, https://www.ford126.web.illinois.edu/wwwpapers/hxyz.pdf . We use his exact sharp uniform formula in its valid range \(y\ge100,\ y\le\sqrt X,\ z-y\ge1,\ z\le X\), including the short-interval factor \(\beta/\max(1,-\xi)\), and deal separately with the integer seam. No new divisor-in-interval estimate or first multiplication-table exponent is asserted.

[HK] T. Haddad and D. Koukoulopoulos, *On Arratia's coupling and the Dirichlet law for the factors of a random integer*, J. Éc. polytech. Math. 12 (2025), 1565–1604, DOI 10.5802/jep.317, arXiv:2406.09360v4, Theorem 1. Exact optimal \(\ell^1\) prime coupling credited.

[R] *Quantitative ranked \(\ell^1\) Poisson–Dirichlet law for logarithmic divisor-gap partitions*, January 2, 2027, immutable 52ad5959d2eb67935d6d6858612e15cedf180c55. The exact compact-gap and ranked law with power statistics \(\alpha>1\) is credited.

[E] *Exact annealed fractal moment exponents for Poisson–Dirichlet subset-sum sets*, immutable a3edfac7402f72d7a552cb5c1a8e6b83cf1b478b, Probability/ArratiaPeresSimonSolomyak-Ford-PoissonDirichletSubsumSets-ExactAnnealedFractalMomentExponents-RankedGapSummabilityPhase-20270102/proof.md.

[S] *Exact logarithmic saturation of the Poisson–Dirichlet neighborhood spectrum and critical gap energy*, immutable 78438ca5fdf4b2370c32d6e7c5b08c27d85b33f0, Probability/ArratiaPeresSimonSolomyak-Ford-AddarioBerryReed-PoissonDirichletSubsumSets-LogarithmicBallotRefinement-CriticalGapEnergy-20270102/proof.md. This provides the exact finite critical PD energy and strict saturated radius bound.

H. Matsunami, *An Explicit Computer-Assisted Upper Bound for the Quadratic Logarithmic Divisor-Gap Constant*, Hexagon 2611.01270v1, actual §1.2 credits the MFT statistic and Corollary 1.2 supplies the exact quadratic arithmetic mean. No first quadratic mean claim. The present work addresses fractional \(\alpha<1\) and the exact integrability transition.

Direct current searches for normalized fractional log divisor-gap arithmetic mean, critical gap energy and PD gap moments surfaced the MFT and Matsunami sources above; their actual statements checked. Broad source and independent mathematical audits pending. No claim of a new Ford analytic count or a leading asymptotic constant in the divergent regime. The additional quenched endpoint uses the classical Hartman–Wintner law of the iterated logarithm and the exact finite-prefix fractional collision moment from [S]; arithmetic weak convergence imports the stronger actual near-full-density tightness of [MFT, p.216, (6.2)].

Final independent Director and Combinatorics cold HARD on the full integrated 33,081-byte mathematical manuscript: exact Ford Theorem 1(v) domain and short prefactor, normalized lower-half symmetry and integrated integer seams, all three saddle windows and precise exponents, critical finite mean transfer and quantitative Hausdorff error, and complete distributional endpoint (§7). Director personally reopened the author Ford PDF printed p. 371 and MFT printed pp. 216, 221 confirming the exact tightness statement (6.2); we directly read MFT p.224 final Remark giving strict arithmetic threshold antecedent. Director checked complete canonical repo tree at db9a767e94bb1936303f80a5097bbef6eb8e72bf; its related ranked logarithmic gap parent is credited. The other matching prior was `Number-Theory/TaoLarsen-Erdos884-DivisorGapEnergy-QuantitativeSinglePrimeWindow-ChebyshevMomentIsolation-20270101/paper.md`, whose immutable actual abstract and introduction were read: reciprocal absolute pair/consecutive divisor energies on specially constructed prime windows, not fractional normalized logarithmic arithmetic means. Fresh direct WRS 14,045/AIRR 5,368 at 08:47 UTC, both HTTP200, broad title searches for consecutive divisors, divisor gaps/fractal structure, PD/subsum returned only the unrelated gcd-of-consecutive-divisors WRS paper and previously noted unrelated subsum records. No exact arithmetic phase or critical finite mean overlap identified. No mathematical changes after these cold audits.
