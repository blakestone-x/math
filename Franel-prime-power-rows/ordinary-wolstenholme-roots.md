# Short-anchor roots and exact travel in the ordinary Wolstenholme Franel branches

Fix \(p\ge5,\ 1\le a<p\), and an even exponent class \(0\le e<p-1\). Use the exponent coordinate \(r=e+(p-1)t\) of the ordinary branch and write
\[
 L_q(r)=(1-a p^q r)\,F_{a p^q-1}(r)/p^q,\qquad
 S_a(r)=\sum_{i=0}^{a-1} W_i(r),\quad
 W_i(r)=\psi_e\!\left((-1)^i\binom{a-1}{i};r\right).
\]
Here \(F_n(r)=\sum_{k=0}^n\binom nk^r\) at nonnegative integer exponents in the class and denotes its analytic branch elsewhere. The character convention is \(\psi_e(b;r)=\omega(b)^e\exp_p(r\log_p\langle b\rangle)\); the signs in \(W_i\) do not affect the even branch. Put \(L_0=(1-ar)S_a\), \(x_i=i-(a-1)/2\), \(M_a(r)=\sum_i x_i^2 W_i(r)\). Throughout, congruences of series are coefficientwise in \(R=\mathbb Z_p\langle r\rangle\).

Use \(V_{p,a,e}\) for the desingularized shape in the [normalized-limit theorem](https://github.com/blakestone-x/math/blob/c55716570a7e043bd81d3849de4f5f22af315013/Franel-prime-power-rows/normalized-defect-limit.md), with its harmonic scalar \(\eta_p^*\); the limit of \((L_q-L_{q-1})/p^{3q}\) is \(a^4\eta_p^* V_{p,a,e}\), **not** \(V_{p,a,e}\) itself.

## 1. Statements

**Anchor theorem (unconditional).** Define the polynomial-weighted analytic anchor
\[
 {\cal V}_{a,e}(r)=\frac{1}{a^3}\left[
 \frac r2(3-ar) M_a(r) +
 \left(\frac r8(1-a^2)(1-ar)+c_2 a^2(1-3ar/2)\right) S_a(r)
 \right],\qquad c_2=-r(r-1)(r+1)/12 . \tag{1}
\]
Then \(V_{p,a,e}\equiv{\cal V}_{a,e}\bmod p^3\) for \(p\ge7\), and \(V_{5,a,e}\equiv{\cal V}_{a,e}\bmod25\). If \(p\ge7\), the actual ordinary increments further satisfy
\[
       \frac{L_q-L_{q-1}}{p^{3q}}\equiv a^4\eta_p^*{\cal V}_{a,e}\pmod{p^2}\qquad(q\ge2). \tag{2}
\]
No harmonic nonvanishing is assumed in either congruence.

**Uniform family for the shape.** For \(a=p-1,\ e=p-3\) and every \(p\ge5\), \(V_{p,a,e}\) has exactly two zeros in \(\mathbb Z_p\), both simple. One is \(0\), the other \(\sigma_\infty^V\equiv-3\bmod p\), with
\[
               \sigma_\infty^V\equiv \frac3{p-1}
                 +\frac{56}{3}\,p B_{p-3}\pmod{p^2}, \tag{3}
\]
where \(B_j\) are the ordinary Bernoulli numbers. This is a statement about \(V\), not about a distinguished root of the zero limit if \(\eta_p^*=0\).

**Actual ordinary branches at all regular primes in this family.** If \(B_{p-3}\not\equiv0\bmod p\), then \(L_q/p\) has the usual two simple roots \(0,\rho_q\equiv-1\bmod p\). The new exact compatibility is
\[
      v_p(\rho_{q+1}-\rho_q)=v_p(\rho_\infty-\rho_q)=3q+2,\qquad
      \frac{\rho_{q+1}-\rho_q}{p^{3q+2}}\equiv
      \frac{\rho_\infty-\rho_q}{p^{3q+2}}\equiv\frac12\bmod p
      \quad(q\ge0),
\]
where \(\rho_0=1/(p-1)\). In particular \(\rho_\infty\equiv1/(p-1)+p^2/2\bmod p^3\).

**Actual ordinary branches at the two named Wolstenholme primes.** For \(p=16843\) or \(2124679\), still \(a=p-1,\ e=p-3\), the normalized series \(L_q/p^2\) has exactly three simple zeros at every \(q\ge1\), namely \(0,\ \rho_q\equiv-1\), and \(\sigma_q\equiv s\), with \(s=11749\) or \(957964\) respectively, reading all residues modulo the corresponding prime. Thus for all positive ordinary exponents in this branch,
\[
 v_p(F_{(p-1)p^q-1}(r))
    =q+2+v_p(r)+v_p(r-\rho_q)+v_p(r-\sigma_q). \tag{4}
\]
The two nonzero roots converge to the roots in the same discs of \(L_\infty/p^2\). Both travel distances are **exact** at every step:
\[
 v_p(\xi_{q+1}-\xi_q)=v_p(\xi_\infty-\xi_q)=3q+2
 \qquad(q\ge1,\ \xi=\rho,\sigma). \tag{5}
\]
Their first travel digits are explicit:
\[
\begin{array}{r|r|r}
p &(\rho_{q+1}-\rho_q)/p^{3q+2}\bmod p &
    (\sigma_{q+1}-\sigma_q)/p^{3q+2}\bmod p\\\hline
16843&8632&9484\\
2124679&226500&596348
\end{array}
\]
The same digits hold when \(\xi_{q+1}\) is replaced by \(\xi_\infty\). These three ordinary zeros are unrelated to the four rational/irrational classifications for the corrected **signed** single-digit increment.

## 2. The short anchor modulo \(p^3\)

Use \(V_h\) and \({\cal K}_e(y)=c_2(f_e(y)-r)+(r/2)((1-y)G_e(y)-c_2)\) as in review 75, with \(J=a p^{h-1}\):
\[
                    V_h=c_2(1-3r/2)+\sum_{j=1}^{J-1}w_{J,j}{\cal K}_e(J/j), \tag{6}
\]
where \(w_{J,j}=\psi_e((-1)^{j-1}\binom{J-1}{j-1};r)\). Thus \(w_{a,j}=W_{j-1}\). At \(J=a\), put
\[
 Q_j=\tfrac12\left[(2j/a-1)(W_{j-1}-W_j)-r(W_{j-1}+W_j)\right]
 \quad(1\le j<a).
\]
Using the exact adjacent ratio \(1-a/j\) of the signed bases in the anchor gives
\[
 w_{a,j} f_e(a/j)=\tfrac ja(W_{j-1}-W_j),\qquad
 w_{a,j} G_e(a/j)=j^2 Q_j/a^2 .
\]
Inserting these into (6), telescope \(\sum_{j=1}^{a-1}j(W_{j-1}-W_j)=S_a-a\), since \(W_{a-1}=1\). This gives
\[
             a^3 V_1= c_2a^2(1-3ar/2)S_a+\tfrac{ra}{2}\sum_{j=1}^{a-1}j(j-a) Q_j .
\]
The coefficient of \(W_i\) in the last term is
\[
 \frac{ra}{4}\Big[(i+1)(i+1-a)(2(i+1)/a-1-r)
                    -i(i-a)(2i/a-1+r)\Big]
 =\frac r2(3-ar)x_i^2+\frac r8(1-a^2)(1-ar).
\]
The same formula holds at \(i=0,a-1\) because the missing endpoint terms have factors \(i\) or \(i+1-a\). Thus \(V_1={\cal V}_{a,e}\) exactly, not just modulo \(p\).

For \(p\ge7\), the power series in \(y\) of \({\cal K}_e(y)\) on \(p\mathbb Z_p\) is independent of \(e\), and equals \(k_1y+k_2 y^2\bmod p^3\) with \(k_1,k_2\in R\). This follows by binomial expansion exactly as in the [second-digit proof](wolstenholme-defect.md), since the \(\nu\)-th term of \(g_e\) has denominator order at most \(\lfloor\nu/6\rfloor\), and \((\nu-2)-\lfloor\nu/6\rfloor\ge3\) for \(\nu\ge5\).

First compare \(V_3\), of row length \(a p^2\), with \(V_2\) modulo \(p^3\). At an omitted unit index the kernel is \(k_1a p^2/j\bmod p^3\); the weights reduce to \(W_t\bmod p\) on each length \(p^2\) macroblock by Lucas, so complete unit blocks of inverse first powers make that sum zero. At retained indices \(k=pj\), arguments \((a p^2)/k=(a p)/j\) coincide. Replacing weights is valid modulo \(p^3\) even at unit kernel arguments: the deleted-unit product
\[
 R_k=\prod_{\substack{1\le i<k\\p\nmid i}}(1-a p^2/i)
\]
has linear term divisible by \(p^4\) because \(p^2\mid H_1(k)\), and all higher terms divisible by \(p^4\). Thus \(V_3\equiv V_2\pmod{p^3}\).

Now compare \(V_2\), of row length \(a p\), with \(V_1\) modulo \(p^3\). Macro-boundary weights \(k=pj\) may again be replaced after deleting unit factors: the linear term is in \(p^3\) by \(H_1(pj)\in p^2\), the quadratic by \(H_2(pj)\in p\), all subsequent terms trivially. For \(k=pt+j\) with \(1\le j<p\), freeze the packet start weight before nonprincipal jumps. Modulo \(p^2\),
\[
 w_{a p,pt+j}\equiv w_{a p,pt+1}\left(1-r a p\sum_{i=1}^{j-1}(pt+i)^{-1}\right).
\]
Expanding \({\cal K}_e(a p/k)\) through degree two, the packet sum is zero modulo \(p^3\): the linear kernel uses \(\sum_{j=1}^{p-1}(pt+j)^{-1}\equiv H_1(p)-pt H_2(p)\equiv0\bmod p^2\); the quadratic uses the zero inverse-square residue modulo \(p\); the linear correction from the weight uses the strict double inverse-first sum \((H_1(p)^2-H_2(p))/2\equiv0\bmod p\). Thus \(V_2\equiv V_1\bmod p^3\), and \(V\equiv V_3\bmod p^3\) by review 75.

At \(p=5\), only \(V_2\equiv V_1\bmod25\) is needed. The same boundary replacement works. On \(5\mathbb Z_5\), \({\cal K}_e(y)\equiv k_1y+k_2y^2\bmod25\) with \(k_1\in R\), \(5k_2\in R\): the possible denominator 5 occurs in the \(y^2\) coefficient from \(g_e/y^2\), and higher powers \(y^j\), \(j\ge3\), have order at least \(j-\lfloor(j+2)/4\rfloor\ge2\). Both retained powers are divisible by 5. Each omitted packet therefore reduces to its constant weight modulo 5 times the sum of the two kernels, which is zero modulo 25 from the inverse-first and inverse-square unit sum residues modulo 5. This proves the claimed weaker congruence at five.

## 3. The extra increment digit at every higher step

Take \(p\ge7,\ q\ge2,\ N=a p^q\). The reflected Abel normalization is the same as in Section 2 of [the signed-digit proof](wolstenholme-defect.md), with \(f_e,g_e,G_e\) at unit macro-boundary arguments. After division by \(N^3\), it gives the endpoint \(c_2 H_2(N)/N\), omitted unit brackets \(c_2(B_k/k)f_e(y_k)+c_3/k^3\), and retained brackets
\[
                c_2\frac{H_2(k)}k f_e(y_k)+\frac{1-R_k^{-r}}{N k^2}G_e(y_k),
               \qquad y_k=N/k .
\]
All terms are weighted by \(w_{N,k}\). These expansions apply coefficientwise modulo \(p^2\); omitted \(y_k\) have order \(q\), so the higher discarded terms satisfy exactly the same estimates as for \(a=1\). The consecutive weight ratio at macro-boundaries is the exact \(\psi_e(1-y_k;r)\); one does not apply a principal-unit binomial expansion there.

As proved in the signed note, for \(p\mid k\) we have \(H_2(k)/k\equiv\eta_p^*\), \(H_1(k)/k^2\equiv-\eta_p^*/2\bmod p^2\). Also \((1-R_k^{-r})/(N k^2)\equiv (r/2)(1-y_k)\eta_p^*\bmod p^2\). The latter bound remains true at \(v_p(k)=q\), where \(y_k=a/j\) is a unit: write \(s=v_p(k)\), \(d=q-s\ge0\); the third logarithm term after division has order at least \(2d+2s\ge4\), and for \(\nu\ge4\) the order is at least \((\nu-3)s+(\nu-1)d-v_p(\nu)\ge2\) since \(s+d=q\ge2\). Exponentiation preserves the stated precision. Thus every retained bracket becomes \(\eta_p^*[c_2 f_e(y_k)+(r/2)(1-y_k)G_e(y_k)]\).

At retained indices with \(d\ge1\) this bracket is a constant \((3/2)r c_2\eta_p^*\) plus a fixed linear multiple of \(y_k\) modulo \(p^2\). Only \(d=1\) can contribute to the latter; write \(k=p^{q-1}j\), \(1\le j<a p,\ p\nmid j\). Its weights are constant modulo \(p\) in each block of \(p\) successive \(j\)'s by Lucas. Hence summing \(y_k=a p/j\) kills the linear part modulo \(p^2\). At all omitted indices use the unit-packet calculation of the signed note (the translation identity for \(B_k/k\) uses only \(p,t,j\)): each packet contributes \(c_2r T w_{N,p(t+1)}\), where \(T\equiv-3\eta_p^*/2\bmod p^2\). The internal weights are constant modulo \(p^2\) as before. Combining with the constant parts at nonboundary retained indices therefore leaves \(-(3/2)r c_2\eta_p^*\) times the sum of the macro-boundary weights **and the final endpoint 1**. Adding the endpoint \(c_2\eta_p^*\), the entire normalized increment is
\[
        \frac{D_N-D_{N/p}}{N^3}
         \equiv \eta_p^*\left[c_2(1-3r/2)+\sum_{j=1}^{a-1}
                    w_{N,jp^q}{\cal K}_e(a/j)\right]\pmod{p^2}.
\]
The macro weights agree modulo \(p^2\) with the anchor weights by repeated retained scaling: the deleted-unit product is \(1\bmod p^2\) at every intermediate level, including level one by \(H_1(pj)\in p^2\). Thus the bracket is \(V_1\), and converting from \(N^3=a^3p^{3q}\) and \(L=aD\) proves (2). We do not claim (2) on arbitrary larger anchors at the bottom step \(q=1\).

## 4. The uniform two-root shape formula

Take \(a=p-1,\ e=p-3\). Lucas gives \(W_i\bmod p=(i+1)^{p-3}\), so \(S_a\equiv0\) and \(M_a\equiv-1\bmod p\) because \(x_i\equiv i+1\bmod p\). Hence (1) gives \(\overline V=\tfrac12 r(r+3)\). Also \(V(0)=0\) exactly from (6), since \(c_2=0\) and every term of \({\cal K}_e\) contains \(c_2\) or \(r\). This gives exactly two simple zeros in \(\mathbb Z_p\) by Hensel.

The Teichmüller sum at \(r=0\) is exactly zero in this branch, so \(S_a(r)/p\equiv r\lambda\bmod p\) with \(\lambda=S_a'(0)/p\bmod p\); higher terms of the principal exponentials have order at least \(p^2\). The [Bernoulli anchor calculation](https://github.com/blakestone-x/math/blob/4b559540d3ab39c286a81c670f90f2ac847af621/Franel-prime-power-rows/bernoulli-and-double-residues.md) gives \(\lambda=-B_e^{\mathrm{anchor}}=-(e-1)B_e/e\) in exponent \(r\), because the change from \(t\) multiplies its derivative by \((p-1)^{-1}\equiv-1\). In particular \(\lambda=-(4/3)B_{p-3}\). At \(r_0=3/a\), the \(M_a\) factor in (1) vanishes and direct substitution yields
\[
                 {\cal V}_{a,e}(r_0)=\frac{57-a^2}{8a^4} S_a(r_0).
\]
Modulo \(p\), the scalar is \(7\), \(r_0\equiv-3\), so \(V(r_0)/p\equiv -21\lambda=28 B_{p-3}\). The derivative of \(V\) on that disc reduces to \(-3/2\) at its root. One Hensel digit gives (3), including the small primes where the Bernoulli multiplier may vanish.

## 5. Exact travel at every regular prime of the family

If \(B=B_{p-3}\not\equiv0\bmod p\), the above Bernoulli slope gives \(L_q/p\bmod p=P_1(r)=-(4/3)B\, r(1+r)\) by cubic transfer. This gives the two standard simple roots and \(P_1'(-1)=(4/3)B\). Glaisher's inverse-square congruence gives \(\eta_p^*\equiv(2/3)B\bmod p\). Indeed \(i^{-2}\equiv 2i^{p-3}-i^{2p-4}\bmod p^2\) for \(p\nmid i\), since \(2i^{p-1}-i^{2(p-1)}=1-(i^{p-1}-1)^2\). Faulhaber gives \(\sum_{i=1}^{p-1}i^m\equiv p B_m\bmod p^2\) for both even \(m=p-3,2p-4\): \(m+1\) is a unit, \(B_{m-1}=0\) unless \(m=2\) (then its term still has order at least 2), and later terms have order at least 2 by von Staudt–Clausen. The classical [Kummer congruence for \(B_m/m\)](https://arxiv.org/abs/math/0409223) gives \(B_{2p-4}\equiv(4/3)B_{p-3}\bmod p\), since the indices are congruent modulo \(p-1\) and neither is \(0\bmod p-1\). Divide by \(p\), then use the first-digit harmonic limit in review 75. For every step \(q+1\ge1\) the normalized ordinary increment reduces to \(a^4\eta_p^*\overline V\) by the [first cubic defect digit](https://github.com/blakestone-x/math/blob/4a4aa1a548d769ce248d79aa3d353400f0c481d7/Franel-prime-power-rows/cubic-defect-digit.md) with \(a^3\overline V=\Phi(a,r)\) from (1); the exceptional polynomial at \((p,q+1)=(5,1)\) is multiplied by \(\overline S_a=0\) and vanishes. At \(\rho_q\equiv-1\), this digit is \(-\eta_p^*\), because \(a^4=1\bmod p\) and \(\overline V(-1)=-1\). Thus \((L_{q+1}/p)(\rho_q)/p^{3q+2}\equiv-\eta_p^*\bmod p\). The divided difference to its simple same-disc root has reduction \(P_1'(-1)\), so the root travels by a multiple of \(p^{3q+2}\) with first digit \(\eta_p^*/P_1'(-1)=1/2\bmod p\). All subsequent steps have strictly greater orders, proving the same assertion for the limiting distance. The level-zero root is exactly \(1/a\) by \(L_0=(1-ar)S_a\) and the simple-root reduction.

## 6. Exact ordinary root travel at the two named primes

For the same family \(a=p-1,\ e=p-3\), at the two stated primes put
\[
 \lambda_2=S_a'(0)/p^2,\qquad \mu_2=S_a''(0)/(2p^2).
\]
Exact arithmetic of the single length-\((p-1)\) anchor certifies that both are integral and gives these residues:
\[
\begin{array}{r|r|r|r|r|r}
 p&S_a'(0)\bmod p^3&S_a''(0)/2\bmod p^3&
    \overline{\lambda_2}&\overline{\mu_2}&s=-\overline{\lambda_2}/\overline{\mu_2}\\ \hline
 16843&3582678690221&3237715725037&12629&11413&11749\\
 2124679&6384027070022904831&654843193602980501&1414191&145061&957964
\end{array}
\]
The checker gives two exact routes to these digits. It sums the Taylor coefficients using \(\log(1+\delta)\equiv\delta-\delta^2/2\bmod p^3\), and recovers the same coefficients from the exact anchor values at \(r=1,2\) using \(S_a(0)=0\). For reproducibility, the signed basis at the \(k\)-th anchor index \(1\le k<p\) reduces to \(k\bmod p\), so its Teichmüller part modulo \(p^3\) is \(k^{p^2}\). This permits straightforward modular evaluation independent of large Franel rows.

The higher coefficients of \(S_a\) belong to \(p^3R\), since the principal logs are in \(p\mathbb Z_p\) and \(j-v_p(j!)\ge3\) for \(j\ge3,\ p\ge7\). Thus \(S_a/p^2\bmod p=r(\overline{\lambda_2}+\overline{\mu_2}r)\). The cubic transfer shows \(L_q/p^2\bmod p=(1+r)r(\overline{\lambda_2}+\overline{\mu_2}r)\) for every \(q\ge1\), and for the limit. The three root residues are distinct. The two nonzero roots are simple by Hensel; \(0\) is exact on all levels by Lucas and the exact short Teichmüller cancellation. After division by their three linear factors the reduction is a nonzero constant, proving (4) as the correcting factor \(1-a r p^q\) is a unit at positive levels.

Let \(z\in\{-1,s\}\) be the residue of either root \(\xi_q\). The previous signed-digit check and the short harmonic approximation give the exact unit \(u=\eta_p^*/p\bmod p\) at both named primes. By (2) applied at \(q+1\ge2\),
\[
 \frac{(L_{q+1}/p^2)(\xi_q)}{p^{3q+2}}
       \equiv a^4 u\,\overline V(z)= \frac{u\,z(z+3)}2 \pmod p .
\]
Both \(z\)'s are nonzero and not \(-3\), hence this residue is nonzero. The divided difference of \(L_{q+1}/p^2\) between \(\xi_q\) and its same-disc zero \(\xi_{q+1}\) is a unit, reducing to the derivative of \(P_0(X)=(1+X)X(\overline{\lambda_2}+\overline{\mu_2}X)\) at \(z\). It follows that
\[
          \frac{\xi_{q+1}-\xi_q}{p^{3q+2}}\equiv
                            -\frac{u\,z(z+3)}{2P_0'(z)}\pmod p .
\]
For \(z=-1\) this is \(u/(\overline{\mu_2}-\overline{\lambda_2})\); for \(z=s\) it is \(-u(s+3)/(2\overline{\mu_2}(s+1))\). This proves the exact first digits and the step assertion in (5). Subsequent travel increments have strictly larger orders, so the limiting distance has the same order and first digit.

Run `python3 -B verify_ordinary_wolstenholme.py` for the finite anchor and increment checks. The infinite assertions use the proven cubic transfer and binomial/packet arguments above, not experiments over the levels. No general classification of all ordinary branches and no assertion that \(\eta_p^*\) is nonzero at every prime are made.
