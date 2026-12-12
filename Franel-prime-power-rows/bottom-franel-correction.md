# Bottom Franel correction by two short-anchor moments

Let \(p\ge11,\ 1\le a<p\), and let \(0\le e<p-1\) be even. For the ordinary analytic exponent branch \(r=e+(p-1)t\), use the [neighboring-Bernoulli note](https://github.com/blakestone-x/math/blob/e3793d5ee15ec15a09f83181665f79e1b7c5d6c7/Franel-prime-power-rows/bernoulli-neighbor-roots.md) notation
\[
 L_q(r)=\frac{1-a p^q r}{p^q}F_{a p^q-1}(r),\qquad
 A_q(r)=\frac{L_q(r)-L_{q-1}(r)}{p^{3q}} .
\]
The exponent interpolation is \(\psi_e(b;r)=\omega(b)^e\exp_p(r\log_p\langle b\rangle)\), and \(F_n(r)=\sum_k\binom nk^r\) at ordinary nonnegative integer exponents in the branch. Write \(R=\mathbb Z_p\langle r\rangle\), \(\eta=\lim_s H_2(p^s)/p^s\), \(\eta_4=H_4(p)/p\bmod p\), where \(H_j(K)=\sum_{1\le i<K,p\nmid i}i^{-j}\) for \(p\mid K\). Let \({\cal V}\) be the [ordinary short-anchor formula](https://github.com/blakestone-x/math/blob/18a79645222f2e0ae6de2b51bb6c9e2e9bf3ba3a/Franel-prime-power-rows/ordinary-wolstenholme-roots.md), and set \(W_i=\psi_e((-1)^i\binom{a-1}i;r)\) for \(0\le i<a\). Congruences are coefficientwise in \(R\).

**Theorem.** At the **bottom** step \(q=1\) the full third-digit error is
\[
 A_1-a^4\eta{\cal V}\equiv
 p^2a^4\sum_{i=0}^{a-1}\overline{W_i}\,[\,\eta_4 P_4(i)+P_2(i)\,]\pmod{p^3}. \tag{1}
\]
Here \(P_4(X)\) is the explicit degree-at-most-four polynomial in (3), and \(P_2(X)\) has degree at most two over \(\mathbb F_p[r]\), given by the three-packet recipe (5). In particular, for \(a=p-1\),
\[
\begin{array}{ll}
 2\le e\le p-7,\ e\text{ even}:&
 A_1\equiv a^4\eta{\cal V}\pmod{p^3},\\[2mm]
 e=p-5:&
 A_1\equiv a^4\eta{\cal V}
       +p^2\eta_4\,r(5+r)/4\pmod{p^3}. \tag{2}
\end{array}
\]
These are **bottom-step formulas**. At higher steps the previously proved congruence is \(A_q\equiv a^4\eta{\cal V}\bmod p^3\) for \(q\ge2\), including \(e=p-5\); the extra term of (2) is not used there. Neither (1) nor (2) presumes \(\eta\ne0\). No claim about the corresponding third digit at \(p=5\) or \(p=7\) is made.

**Actual ordinary roots.** At both named Wolstenholme primes \(p=16843,2124679\), in the **fixed** \(a=p-1,e=2\) branch, the drift law of the neighboring-Bernoulli note now holds starting at \(q=0\). Namely the nonzero root \(\rho_q\equiv-1\bmod p\) of \(L_q/p\), with \(\rho_0=1/(p-1)\), satisfies
\[
 v_p(\rho_{q+1}-\rho_q)=v_p(\rho_\infty-\rho_q)=3q+4,\qquad
 \frac{\rho_{q+1}-\rho_q}{p^{3q+4}}\equiv\frac{\rho_\infty-\rho_q}{p^{3q+4}}
 \equiv\begin{cases}6760& p=16843,\\1312492 &p=2124679\end{cases}\pmod p .
\]
In the distinct \(e=p-5\) branch at the same primes, the nonzero root of \(L_q/p\) has \(\rho_1-\rho_0\equiv \rho_\infty-\rho_0\equiv(2/3)p^4\bmod p^5\), and all later root displacements have order at least \(3q+5\) for \(q\ge1\). The latter statement holds more generally at any \(p\ge11\) with \(B_{p-3}\equiv0\bmod p,\ B_{p-5}\not\equiv0\bmod p\), without assuming that \(\eta\) is nonzero.

## 1. Explicit formulas

Put \(N=ap\) and \(D_N=L_1/a\). For \(k<N\) set \(y_k=N/k\), and put
\[
 f_e(y)=\frac{1-\psi_e(1-y;r)}{y},\quad
 g_e(y)=(1+(r-1)y/2)f_e(y)-r,\quad G_e(y)=g_e(y)/y^2.
\]
Use the branch exactly at unit \(y_k\); when \(y\in p\mathbb Z_p\) all these are independent of \(e\) and the binomial expansion applies. Write \(c_\nu=[y^\nu]g_e(y)\) there, in particular \(c_2=-r(r-1)(r+1)/12\). Let \(C_a(X)=X(X-a)(X^2-aX+a^2)\). The polynomial in (1) is
\[
\begin{split}
 P_4(X)={}&\frac{c_2}{a}\bigl((X+1)^3-X^3\bigr)\\
 &+\frac r{8a^2}\left[
 C_a(X+1)\left(\frac{2(X+1)}a-1-r\right)
 -C_a(X)\left(\frac{2X}a-1+r\right)
 \right]\pmod p. \tag{3}
\end{split}
\]
It has leading degree-four coefficient \(r(5-ar)/(4a^3)\); indeed the difference of the leading fifth powers contributes \(10/a\) before multiplication by \(r/(8a^2)\), and the remaining fourth powers contribute \(-2r\).

For the quadratic, define \(B_k=\sum_{1\le i\le k,\ p\nmid i}i^{-2}\), and for \(j\ge0,\ 1\le v<p\), let
\[
 \gamma_{j,v}=\prod_{i=1}^{v-1}(1-N/(jp+i))^r,\qquad k=jp+v,
\]
\[
 J(j)=\sum_{v=1}^{p-1}\gamma_{j,v}
       \left[
       c_2\frac{B_k}{k} f_e(N/k)+\frac{c_3}{k^3}
         +\frac{N c_4}{k^4}+\frac{N^2 c_5}{k^5}
       \right]. \tag{4}
\]
Each argument \(N/k\) is principal here; there is no restriction \(j<a\) for calculating \(J(j)\) in (4). In particular evaluate it at \(j=0,1,2\) even when \(a<3\). Then the three values
\[
                P_2(j)=\overline{\frac{J(j)+(3/2)r c_2\eta}{p^2}}
                \qquad(j=0,1,2) \tag{5}
\]
are well-defined and determine the unique degree-at-most-two polynomial. To compute modulo \(p^3\), it suffices to use \(\eta\equiv H_2(p^2)/p^2\bmod p^3\) from the signed harmonic approximation. The formula requires only short anchor entries, three packets of length \(p\), and the scalar harmonic residues, not the full row of length \(ap\).

## 2. Retained and endpoint correction

Let \(\Psi_1=(D_N-D_a)/N^3=A_1/a^4\). Reflected Abel summation as in the preceding proofs contributes the endpoint \(c_2 H_2(N)/N\), the omitted packets (4) with their coarse weights, and at a retained \(k=jp\), \(1\le j<a\), the bracket
\[
 w_{N,k}\left[c_2\frac{H_2(k)}k f_e(y_k)+
               \frac{1-R_k^{-r}}{N k^2}G_e(y_k)\right],\qquad
 R_k=\prod_{i<k,\ p\nmid i}(1-N/i).
\]
Here \(w_{N,k}\equiv W_{j-1}\bmod p^3\) by the deleted-unit product, and the bracket without its weight is integral. Likewise for \(k=jp+v\) with \(1\le v<p\), the actual fine weight equals \(W_j\gamma_{j,v}\bmod p^3\); the products of complete discarded unit packets are \(1\bmod p^3\). This is the same prefix bound as in the cubic transfer: a prefix ending at a multiple of \(p\) has \(H_1\in p^2\) and \(H_2\in p\), so its linear and quadratic powers of \(N\) gain the necessary orders. Formula (4) includes all required omitted terms: for \(\nu\ge6\) the \(y^\nu\) coefficient of \(g_e\) has denominator of \(p\)-order at most \(\lfloor\nu/10\rfloor\), and \(\nu-3-\lfloor\nu/10\rfloor\ge3\). Thus the discarded terms vanish after division by \(N^3\).

For each retained \(k=jp\), \(j<a<p\) is a unit. The [higher-step harmonic identities](https://github.com/blakestone-x/math/blob/e3793d5ee15ec15a09f83181665f79e1b7c5d6c7/Franel-prime-power-rows/bernoulli-neighbor-roots.md) give, modulo \(p^3\) in their normalized forms, \(H_2(k)/k\equiv\eta+\eta_4 k^2\), \(-H_1(k)/k^2\equiv\eta/2+\eta_4 k^2/4\), \(H_3(k)\equiv-3\eta_4 k^2/2\), and \(k H_4(k)\equiv\eta_4 k^2\). The logarithm quotient at \(q=1\) still satisfies
\[
 \frac{1-R_k^{-r}}{N k^2}\equiv
 r\left[\frac\eta2(1-y_k)+\frac{\eta_4 k^2}{4}(1-2y_k+2y_k^2-y_k^3)\right]\pmod{p^3}. \tag{6}
\]
To check the new boundary precision, expand \(\log R_k\) through \(j'=4\). The term \(j'=5\) after division by \(Nk^2\) is a unit times \(k^2H_5(k)\in p^3\). For \(j'\ge6\) the crude order \(j'-3-v_p(j')\) is at least 3 for \(p\ge11\). Exponential terms of degree \(\ge2\) are in \(p^6\) before dividing by \(Nk^2\), since \(\log R_k\in p^3\). This proves (6), even though \(y_k=a/j\) is a unit.

Separating the \(\eta\) terms in the retained brackets, the endpoint correction is \(p^2\eta_4 a^2 c_2\); the retained correction is
\[
 p^2\eta_4\sum_{j=1}^{a-1} j^2 W_{j-1}
 \left[c_2 f_e(a/j)+\frac r4(1-2a/j+2(a/j)^2-(a/j)^3)G_e(a/j)\right].
\]
These expressions are considered modulo \(p^3\). At each boundary the exact adjacent ratio gives
\[
 W_{j-1} f_e(a/j)=\frac ja(W_{j-1}-W_j),\qquad
 W_{j-1}G_e(a/j)=\frac{j^2}{2a^2}
 \big[(2j/a-1)(W_{j-1}-W_j)-r(W_{j-1}+W_j)\big].
\]
For the first term, summing \(j^3(W_{j-1}-W_j)\) yields the differences of cubes in (3) and the endpoint \(-a^3W_{a-1}\); since \(W_{a-1}=1\), the endpoint cancels the separate \(p^2\eta_4 a^2c_2\). For the second, the boundary polynomial \(C_a(j)\) already vanishes at \(j=0,a\), so shifting the indices gives the remainder of (3), without endpoint terms. Thus the total correction from the retained and endpoint terms is \(p^2\eta_4\sum_i W_iP_4(i)\).

## 3. Omitted packet correction

We give enough of the packet expansion to justify that the interpolation in (5) works coefficientwise, not just at integer exponents. At \(k=jp+v,\ 1\le v<p\), expand in \(jp/v\) to order \(p^2\). The only nonlocal term in \(B_k\) is \(H_2(jp)\equiv jp\,\eta\bmod p^3\); take this as zero for \(j=0\). If \(B_v,C_v,D_v\) are the inverse-square, inverse-cube and inverse-fourth partial sums to \(v\), then
\[
 \frac{B_k}{k}\equiv \frac{B_v}{v}
 +pj\left(\frac\eta v-\frac{2C_v}{v}-\frac{B_v}{v^2}\right)
 +p^2j^2\left(-\frac\eta{v^2}+\frac{3D_v}{v}
                       +\frac{2C_v}{v^2}+\frac{B_v}{v^3}\right)\pmod{p^3}.
\]
Also \(f_e(N/k)\equiv r+f_1 ap/v+p^2(-f_1 a j/v^2+f_2 a^2/v^2)\) with \(f_1=[y]f_e,\ f_2=[y^2]f_e\) on principal arguments. The local weight expansion is
\[
 \gamma_{j,v}\equiv1-r a p\,h_1
    +p^2\left(r a j h_2+\frac{r^2a^2h_1^2-r a^2h_2}{2}\right)\pmod{p^3},
 \qquad h_b=\sum_{i=1}^{v-1}i^{-b}.
\]
Each inverse power of \(k\) expands through quadratic order in \(pj\). Thus \(J(j)\) modulo \(p^3\) is a polynomial in \(j\) of degree at most two, whose linear coefficient is a multiple of \(p\) and whose quadratic coefficient is a multiple of \(p^2\). The potential linear coefficient divided by \(p\) modulo \(p\) comes only from translating the unweighted \(c_2r B_k/k\) and \(c_3/k^3\). Its sums are zero by the inverse-first/fourth-power bounds and \( {\cal H}(3,1)={\cal H}(2,2)=0\bmod p\), with the strict harmonic notation of the signed proof. Explicitly the first translation uses \(\sum_v (\eta/v-2 C_v/v-B_v/v^2)\equiv0\bmod p\), the second \(H_4(p)\equiv0\bmod p\). The linear coefficient is therefore also a multiple of \(p^2\).

Finally \(J(0)\equiv -(3/2)r c_2\eta\bmod p^2\) exactly as in the bottom second-digit argument: the leading inverse-square Abel sum uses \(T=\sum B_v/v\equiv-3\eta/2\bmod p^2\); the linear weight correction uses \(C=\sum B_v h_1/v\equiv0\bmod p\); the linear \(f_e\) correction uses \(\sum B_v/v^2\equiv0\); the cubic term uses \(H_3(p)\in p^2\) and its weight correction \({\cal H}(1,3)\equiv0\); the quartic term uses \(H_4(p)\equiv0\bmod p\). All of these were proved in the [signed second-digit note](https://github.com/blakestone-x/math/blob/feb5608b3129623c476e3d008062830c0355c02b/Franel-prime-power-rows/wolstenholme-defect.md). This proves the quadratic prescription (5) and its contribution \(p^2\sum_i W_iP_2(i)\). The leading packet term \(-(3/2)r c_2\eta\sum_i W_i\) combines with the endpoint and retained \(\eta\) terms to give \(\eta{\cal V}\), by the explicit short-anchor identity. Multiplication by \(a^4\) proves (1).

## 4. Moment cancellation and root consequences

For \(a=p-1\), Lucas gives \(\overline{W_i}=(i+1)^e\). In the range \(2\le e\le p-7\), every monomial after weighting \(P_2(i)\) and \(P_4(i)\) has degree between \(e\) and \(e+4<p-1\) when written in \(n=i+1\). All such powers sum to zero over \(1\le n<p\) modulo \(p\). At \(e=p-5\) the quadratic still vanishes, and the only surviving degree is \(p-1\) in the quartic contribution. Its sum is minus the leading coefficient in (3); inserting \(a\equiv-1\) gives precisely \(p^2\eta_4 r(5+r)/4\) after multiplying by \(a^4\). This proves (2).

For the named primes and \(e=2\), the first line of (2) supplies the missing bottom instance of the third-digit calculation in review 93. In that branch \(a^4{\cal V}(\rho_0)/p\equiv-1/24\bmod p\) (take \(B_4=-1/30\) in the neighboring-Bernoulli formula), \((L_q/p)'(\rho_q)\equiv1/12\bmod p\), and \(\eta/p\bmod p\) is a verified unit. Thus \(A_1(\rho_0)/p^2\equiv-(\eta/p)/24\bmod p\), and the simple-root difference after normalization by \(p^4\) is \((\eta/p)/2\bmod p\). The already proven higher-step order and digit give the asserted all-level and limiting laws. Likewise the three predecessor examples \((p,e)=(37,30),(59,42),(67,56)\) of review 93 lie in \(e\le p-7\) and their existing \(3q+4\) motion with digits \(33,22,46\) now also includes \(q=0\).

For \(e=p-5\) under \(B_{p-3}\equiv0,\ B_{p-5}\not\equiv0\bmod p\), let \(r_0=1/a\). This is the level-zero root of \(L_0/p\) in the \(-1\) disc. The neighboring-Bernoulli theorem gives \(\rho_q\equiv r_0\bmod p^3\) and \(a^4{\cal V}(\rho_q)\equiv0\bmod p^2\) because \(B_{e+2}=0\bmod p\). Since \(\eta\equiv0\bmod p\), the \(\eta{\cal V}\) term in the bottom increment vanishes modulo \(p^3\) there. The second line of (2) at \(r_0\equiv-1\) gives \(A_1(r_0)/p^2\equiv-\eta_4\bmod p\). By the inverse-fourth-power Glaisher congruence,
\[
 \eta_4\equiv(4/5)B_{p-5}\pmod p .
\]
For example use \(i^{-4}\equiv2i^{p-5}-i^{2p-6}\bmod p^2\), then Faulhaber and Kummer as in the inverse-square case; the ratio of the two even indices modulo \(p\) is \(6/5\). The simple-root derivative of \(L_1/p\) at \(-1\bmod p\) is \((6/5)B_{p-5}\bmod p\). Thus the bottom displacement modulo \(p^5\) is \(p^4(\eta_4/((6/5)B_{p-5}))\equiv(2/3)p^4\). Subsequent steps \(q\to q+1,\ q\ge1\) have \(A_{q+1}(\rho_q)\equiv0\bmod p^3\) by the higher-step congruence, giving displacement order at least \(3q+5\). They cannot change the bottom displacement digit in the limit.

At the named primes the exact fourth-harmonic digits are \(\eta_4\equiv4962\bmod16843\) and \(\eta_4\equiv2337\bmod2124679\), by the bounded checker; both give the required unit \(B_{p-5}\). The corresponding \(B_{p-5}\) residues are \(14624\) and \(534091\), respectively. These statements concern the actual ordinary shifted \(e=2\) and \(e=p-5\) branches, not roots of signed increments. No claim is made about global harmonic nonvanishing or about exact higher \(e=p-5\) motion beyond the stated lower bound.

Run `python3 -B verify_bottom_franel_correction.py` for bounded explicit packets, literal bottom rows and whole coefficient diagnostics, and named-prime harmonic arithmetic. The infinite statements above are consequences of the coefficientwise proof.
