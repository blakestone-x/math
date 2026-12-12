# The second Franel defect digit and the two classical Wolstenholme primes

For \(p\ge7\) prime and \(N=p^q\), define the single-digit **signed** interpolation
\[
 u_{N,k}=(-1)^{k-1}\binom{N-1}{k-1},\qquad
 w_{N,k}=u_{N,k}^{\,r}=\exp_p(r\log_p u_{N,k})\quad(1\le k\le N),
\]
\[
 D_N(r)=(1/N-r)\sum_{k=1}^N w_{N,k},\qquad
 E_{p,q}(r)=\frac{D_{p^q}(r)-D_{p^{q-1}}(r)}{p^{3q}},
 \qquad P(r)=-r(r-1)(r+1)(2-3r)/24 .
\]
The bases are principal units by Lucas; \(D_1(r)=1-r\). The [cubic transfer](https://github.com/blakestone-x/math/blob/4a4aa1a548d769ce248d79aa3d353400f0c481d7/Franel-prime-power-rows/cubic-tower.md) gives integral restricted series \(E_{p,q}\in R=\mathbb Z_p\langle r\rangle\). All series congruences here are coefficientwise, not merely congruences of integer arguments.

**Theorem.** For every prime \(p\ge7\) and every \(q\ge1\),
\[
                            E_{p,q}(r)\equiv \eta_p^* P(r)\pmod{p^2}, \tag{1}
\]
where \(\eta_p^*=\lim_s p^{-s} \sum_{1\le i<p^s,\ p\nmid i} i^{-2}\). In the usual Kubota–Leopoldt convention this scalar is
\[
                           \eta_p^*=2 L_p(3,\omega^{-2}). \tag{2}
\]
Moreover, for every \(s\ge1\) and positive integer \(u\) prime to \(p\),
\[
 \frac{H_2(p^s u)}{p^s u}\equiv\eta_p^*\pmod{p^{2s}},\qquad
 H_j(K)=\sum_{\substack{1\le i<K\\p\nmid i}}i^{-j}\quad (p\mid K). \tag{3}
\]

**Unconditional Wolstenholme cases.** At the two primes \(p=16843\) and \(p=2124679\) named by [McIntosh–Roettger](https://scixplorer.org/abs/2007MaCom..76.2087M/abstract), exact arithmetic gives
\[
 \eta_{16843}^*/16843\equiv13520\bmod16843,\qquad
 \eta_{2124679}^*/2124679\equiv500305\bmod2124679.
\]
Thus both scalars have exact order 1. For each of these two primes and **every** \(q\ge1\), \(E_{p,q}\) has exactly four zeros in \(\mathbb Z_p\), all simple: \(-1,0,1\) and a unique \(\rho_{p,q}\equiv2/3\bmod p\). For all \(r\in\mathbb Z_p\),
\[
 v_p(D_{p^q}(r)-D_{p^{q-1}}(r))
 =3q+1+v_p(r+1)+v_p(r)+v_p(r-1)+v_p(r-\rho_{p,q}). \tag{4}
\]
Here \(v_p(0)=+\infty\). This is the corrected signed increment at these primes, not the valuation of an individual ordinary Franel sum. No list of all Wolstenholme primes or unconditional nonvanishing of \(\eta_p^*\) at other irregular primes is asserted.

## 1. The deeper harmonic approximation and the zeta normalization

Complete unit blocks give \(H_j(K)\equiv0\bmod p^s\) when \(p^s\mid K\) and either \(j\) is odd or \(j=2,4\). For odd \(j\), use the permutation \(x\mapsto-x\) modulo \(p^s\); for \(j=2,4\), some unit \(c\) satisfies \(c^j\ne1\bmod p\) since \(p-1>j\), and multiplication by \(c\) is a permutation. Reflecting \(i\mapsto K-i\) and expanding the inverse cube yields \(2H_3(K)\equiv-3K H_4(K)\bmod p^{2s}\), so \(H_3(K)\in p^{2s}\mathbb Z_p\). In the same way,
\[
 \frac{2H_1(K)}{K^2}
 =-\frac{H_2(K)}{K}-H_3(K)-\sum_{j\ge4} K^{j-3} H_j(K)
 \equiv-\frac{H_2(K)}{K}\pmod{p^{2s}}\qquad(v_p(K)=s). \tag{5}
\]
Use \(H_4(K)\in p^s\) for the \(j=4\) term; all \(j\ge5\) already carry \(K^2\).

For \(K=p^s u\), split into translated blocks and use
\[
 H_2(p^s u)
 =\sum_{j\ge0}(-1)^j(j+1)p^{js}H_{j+2}(p^s)\sum_{b=0}^{u-1} b^j .
\]
Terms \(j=1,2\) have order at least \(3s\) by the strengthened inverse-cube and inverse-fourth-power bounds. Terms \(j\ge3\) also have order at least \(3s\). Thus \(H_2(p^s u)\equiv uH_2(p^s)\bmod p^{3s}\). In the comparison \(u=p\), the terms \(j=1,2\) gain one power from \(\sum_{b=0}^{p-1} b\) and \(\sum_{b=0}^{p-1} b^2\), respectively. The term \(j=3\) has order at least \(4s\) by the inverse-fifth-power bound; all \(j\ge4\) do also. This gives \(H_2(p^{s+1})\equiv pH_2(p^s)\bmod p^{3s+1}\). Dividing gives successive agreement modulo \(p^{2s}\), and comparison with general unit \(u\) proves (3).

For clarity about names, we use the \(L_p(s,\chi)\) convention in [Knospe–Washington, Proposition 2.1](https://link.springer.com/article/10.1007/s12188-021-00244-0), deriving from [Washington's explicit construction](https://www.sciencedirect.com/science/article/pii/0022314X76901062). At a fixed \(s\ne1\) in its disc and even character of conductor dividing \(F\), with \(p\mid F\), that proposition approaches \(L_p(s,\chi)\) by
\[
             \frac1{F(s-1)}\sum_{\substack{1\le b\le F\\p\nmid b}}\chi(b)\langle b\rangle^{1-s}.
\]
The error tends to zero as \(F=p^n\to0\) \(p\)-adically. At \(s=3,\ \chi=\omega^{-2}\), the summand is \(\omega(b)^{-2}(b/\omega(b))^{-2}=b^{-2}\), which proves (2). In the notation distinguishing branches, this is \(2\zeta_{p,3}(3)\), not an identification with the untwisted \(2L_p(3,1)\). Washington's [later expansion of harmonic power sums](https://www.sciencedirect.com/science/article/pii/S0022314X97921958) gives broader context for such values. The elementary proof of (3) is included so the arithmetic application has explicit error bounds independently of that expansion.

## 2. The normalized Abel terms

Set \(c_2=-r(r-1)(r+1)/12\), \(c_3=r(r-1)(r-2)(r+1)/24\), and for \(y\in p\mathbb Z_p\) put
\[
 f(y)=\frac{1-(1-y)^r}{y},\qquad
 g(y)=\bigl(1+(r-1)y/2\bigr)f(y)-r,\qquad G(y)=g(y)/y^2,
\]
with the continuous values at zero. Thus \(f(y)=r-r(r-1)y/2+\cdots\) and \(g(y)=c_2y^2+c_3y^3+\cdots\). The \(y^\nu\) coefficient of \(g\) has denominator dividing \(2(\nu+1)!\), so its denominator order at \(p\ge7\) is at most \(\lfloor\nu/6\rfloor\). We use the same binomial estimate for \(f\). For \(y\in p\mathbb Z_p\), \(f(y)\equiv r-r(r-1)y/2\) and \(G(y)\equiv c_2+c_3y\bmod p^2\).

Write \(y_k=N/k\) for \(1\le k<N\), \(B_k=\sum_{1\le i\le k,\ p\nmid i}i^{-2}\), \(w_k=w_{N,k}\). The cubic-transfer reflected Abel formula is \(D_N=1-r+\sum_{k<N}w_k g(y_k)\). At \(p\mid k\) delete the unit factors
\[
 R_k=\prod_{1\le i<k,\ p\nmid i}(1-N/i),\qquad
 u_{N,k}=R_k u_{N/p,k/p}.
\]
Subtracting the coarse row and dividing by \(N^3\), the retained term is \(w_k(1-R_k^{-r})G(y_k)/(Nk^2)\). For omitted terms, applying Abel to the inverse-square sum uses \(w_k-w_{k+1}=w_k y_k f(y_k)\) and \(w_N=1\); it gives
\[
 \frac1N\sum_{\substack{k<N\\p\nmid k}}\frac{w_k}{k^2}
       =\frac{H_2(N)}N+\sum_{k<N} w_k\frac{B_k}{k} f(y_k).
\]
At \(q\ge2\), terms of \(g(y_k)\) beyond its cubic can be discarded at omitted indices after division by \(N^3\) modulo \(p^2\), since \((\nu-3)q-\lfloor\nu/6\rfloor\ge2\) for \(\nu\ge4\). At \(q=1\) one may discard degrees \(\nu\ge5\), since \(\nu-3-\lfloor\nu/6\rfloor\ge2\). The quartic then contributes \(p c_4\sum_{k=1}^{p-1}w_k/k^4\equiv0\bmod p^2\) by \(w_k\equiv1\bmod p\) and \(H_4(p)\equiv0\bmod p\); here \(c_4\in R\) is the fourth coefficient of \(g\). Thus at every \(q\),
\[
\begin{split}
 E_{p,q}\equiv {}&c_2H_2(N)/N
 +\sum_{\substack{k<N\\p\nmid k}}w_k\bigl[c_2(B_k/k)f(y_k)+c_3/k^3\bigr]\\
 &+\sum_{\substack{k<N\\p\mid k}}w_k\left[c_2\frac{H_2(k)}k f(y_k)+
                   \frac{1-R_k^{-r}}{Nk^2}G(y_k)\right]\pmod{p^2}. \tag{6}
\end{split}
\]

## 3. The bottom step, and elimination of the weight-four residue

In this section all strict multiple harmonic sums are over \(1\le i_1<\cdots<i_m<p\) and are written \({\cal H}(d_1,\ldots,d_m)=\sum i_1^{-d_1}\cdots i_m^{-d_m}\). Reflection gives \({\cal H}(3,1)\equiv{\cal H}(1,3)\bmod p\); their sum is \(H_1(p)H_3(p)-H_4(p)\equiv0\bmod p\), so both vanish. Also \({\cal H}(2,2)=(H_2(p)^2-H_4(p))/2\equiv0\bmod p\). Denote
\[
 U={\cal H}(1,1,2),\qquad T=\sum_{k=1}^{p-1}B_k/k,\qquad
 C=\sum_{k=1}^{p-1}\frac{B_k}k\sum_{i<k}i^{-1}.
\]
Then
\[
 T\equiv-\tfrac32\eta_p^*-pU\pmod{p^2},\qquad C\equiv-U\pmod p. \tag{7}
\]
For the first assertion compare the \(X^2\) coefficients of the partial fraction identity
\[
 \prod_{j=1}^{p-1}(1-X/j)^{-1}
 =-\sum_{k=1}^{p-1}u_{p,k+1}(1-X/k)^{-1}.
\]
The right side has coefficient \(-\sum_k u_{p,k+1}/k^2\), while the left has \((H_1(p)^2+H_2(p))/2\). Expanding \(u_{p,k+1}=\prod_{i\le k}(1-p/i)\) modulo \(p^3\), using \(H_1(p)^2\equiv0\bmod p^3\) from (5), and dividing by \(p\) gives
\[
 \sum_{k=1}^{p-1}k^{-2}\sum_{i\le k}i^{-1}
 \equiv (3/2)H_2(p)/p +p\bigl({\cal H}(1,1,2)+{\cal H}(1,3)\bigr)\pmod{p^2}.
\]
Adding \(T\) gives the full product \(H_1(p)H_2(p)\) with the diagonal counted twice, hence \(H_1(p)H_2(p)+H_3(p)\equiv0\bmod p^2\). Use (3) and the vanishing of \({\cal H}(1,3)\bmod p\). For the second assertion in (7), expanding the prefixes gives \(C\equiv{\cal H}(1,2,1)+{\cal H}(2,1,1)\bmod p\) since the remaining terms are \({\cal H}(3,1)\) and \({\cal H}(1,3)\). Reflection gives \({\cal H}(2,1,1)\equiv U\). The ordinary product \({\cal H}(1){\cal H}(1,2)\) reduces to \(2U+{\cal H}(1,2,1)\) modulo \(p\) since the merged terms \({\cal H}(2,2)\) and \({\cal H}(1,3)\) vanish. The product is zero modulo \(p\); therefore \(C\equiv-U\).

At \(q=1\), \(N=p\), the retained sum in (6) is empty. Use \(w_k\equiv1-rp\sum_{i<k}i^{-1}\bmod p^2\), and \(f(p/k)\equiv r-r(r-1)p/(2k)\bmod p^2\). The correction from \(f\) is multiplied by \(\sum B_k/k^2\equiv0\bmod p\), since this is \({\cal H}(2,2)+H_4(p)\). The entire \(c_3\) contribution is zero modulo \(p^2\): its unweighted term uses \(H_3(p)\in p^2\mathbb Z_p\), and the weight correction uses \({\cal H}(1,3)\equiv0\bmod p\). Hence (6) and (7) yield
\[
 E_{p,1}\equiv c_2\eta_p^*+c_2 rT-pc_2 r^2C
       \equiv c_2(1-3r/2)\eta_p^*+p c_2 r(r-1)U\pmod{p^2}. \tag{8}
\]

The last residue in (8) vanishes by a single exact classical specialization, without invoking a general finite multiple-zeta identity. At \(r=2\), Vandermonde gives \(D_p(2)=-\binom{2p-1}{p-1}\) and \(D_1(2)=-1\). Write the binomial as \(\prod_{k=1}^{p-1}(1+p/k)\). Its logarithm modulo \(p^5\) is \(pH_1(p)-p^2H_2(p)/2\), because the cubic and quartic terms use \(H_3(p)\in p^2\) and \(H_4(p)\in p\). From (5), \(H_1(p)\equiv-pH_2(p)/2\bmod p^4\); the logarithm is therefore \(-p^2H_2(p)\bmod p^5\), and exponentiating changes nothing beyond the linear term at this precision. Consequently \(E_{p,1}(2)\equiv H_2(p)/p\equiv\eta_p^*\bmod p^2\). But \(c_2(2)=-1/2\), so the extra term in (8) at 2 is \(-pU\), proving \(U\equiv0\bmod p\). In particular \(T\equiv-3\eta_p^*/2\bmod p^2\). Then (8) is exactly (1) for \(q=1\).

## 4. Higher steps

Suppose \(q\ge2\). At a retained index \(k=p^s u<N\), \(1\le s<q\), the logarithm of the deleted product gives
\[
 \frac{\log R_k}{Nk^2}\equiv -\frac{H_1(k)}{k^2}-\frac{y_k}{2}\frac{H_2(k)}k
 \equiv\tfrac12(1-y_k)\eta_p^*\pmod{p^2}.
\]
For the first congruence the \(\nu=3\) term of the logarithm after division has order at least \(2(q-s)+2s\ge2\); terms \(\nu\ge4\) have order at least \((\nu-3)s+(\nu-1)(q-s)-v_p(\nu)\ge2\). The second congruence uses (3) and (5). The logarithm has order at least \(q+2s\); replacing \((1-R_k^{-r})/(Nk^2)\) by \(r\log R_k/(Nk^2)\) thus incurs no error modulo \(p^2\). Expanding \(f,G\) as above, the retained bracket of (6) is
\[
 \eta_p^*\left[\tfrac32r c_2 + M(r)y_k\right]\pmod{p^2}
\]
with a fixed polynomial \(M\in R\) independent of \(k,q\). Only \(k=p^{q-1}j,\ 1\le j<p\), can contribute to the linear term, since all other \(y_k\) vanish modulo \(p^2\). At those indices \(w_k\equiv1\bmod p\), so the linear term sums to zero by \(\sum p/j\equiv0\bmod p^2\). Put \(A=\sum_{t=1}^{p^{q-1}}w_{pt}\). The retained contribution is therefore \((3/2)r c_2\eta_p^*(A-1)\), since the last weight \(w_N=1\).

For omitted indices \(k=pt+j\), \(1\le j<p\), define \(C_j^{(3)}=\sum_{i\le j}i^{-3}\). Translation, (3), and the unit expansion give
\[
 \frac{B_k}{k}\equiv \frac{B_j}{j}
       +pt\left(\frac{\eta_p^*}{j}-2\frac{C_j^{(3)}}{j}-\frac{B_j}{j^2}\right)\pmod{p^2}.
\]
Indeed \(H_2(pt)\equiv pt\,\eta_p^*\bmod p^2\) including \(t=0\) if interpreted as the empty sum, and \((pt+i)^{-2}\equiv i^{-2}-2pt\,i^{-3}\bmod p^2\) inside the last partial block. Each coefficient of \(pt\) sums to zero modulo \(p\): \(H_1(p)\equiv0\), \(\sum C_j^{(3)}/j={\cal H}(3,1)+H_4(p)\equiv0\), and \(\sum B_j/j^2\equiv0\) as before. The sum of \((pt+j)^{-3}\) is \(H_3(p)-3pt H_4(p)\equiv0\bmod p^2\). The weights in the packet \(pt<k\le p(t+1)\) are constant modulo \(p^2\), since all its internal jumps have \(y_k\in p^q\mathbb Z_p\). In the omitted bracket of (6), \(f(y_k)\equiv r\bmod p^2\). Consequently the full omitted contribution is \(c_2r T A\equiv-(3/2)c_2 r\eta_p^* A\bmod p^2\). This cancels the \(A\)-part of the retained contribution. The endpoint term in (6) is \(c_2\eta_p^*\bmod p^2\), proving (1).

## 5. Exact exceptional-prime arithmetic and limiting shape

By (3) at \(s=1\), the following exact interval sums are sufficient, with no row of length \(p^2\) needed:
\[
\begin{array}{r|r|r|r}
 p & H_2(p)\bmod p^3 & H_1(p)\bmod p^4 & \eta_p^*/p\bmod p\\ \hline
 16843   & 3835443494480    & 48177927432085881         & 13520\\
 2124679 & 2258507276080677505 & 7789974034231319599150893 & 500305
\end{array}
\]
These are reproduced by the exact standard-library checker, including an independent reflected first-harmonic check via \(-2H_1(p)/p^2\equiv H_2(p)/p\bmod p^2\) from (5). In particular \(E_{p,q}/p\) is an integral series with reduction \((\eta_p^*/p)P(r)\) at each named prime. This quartic has four distinct roots \(-1,0,1,2/3\bmod p\). Hensel yields one simple root in each disc. The first three roots are exact by the fixed signed identities \(D_N(-1)=2,\ D_N(0)=1,\ D_N(1)=0\) for odd \(N\), so the fourth is \(\rho_{p,q}\). Divide \(E_{p,q}/p\) in \(R\) by the four corresponding linear factors: the remaining series reduces to the nonzero constant leading coefficient, so it is a unit everywhere. This proves (4), including the bottom step.

Here is also a consequence independent of whether \(\eta_p^*\) vanishes. Use \(V_p=V_{p,1,e}\) from the [normalized-limit theorem](https://github.com/blakestone-x/math/blob/c55716570a7e043bd81d3849de4f5f22af315013/Franel-prime-power-rows/normalized-defect-limit.md), so that \(E_{p,q}\) tends to \(\eta_p^*V_p\). Then
\[
                              V_p(r)\equiv P(r)\pmod{p^3}\qquad(p\ge7). \tag{9}
\]
To see this, in the companion formula put \({\cal K}(y)=c_2(f(y)-r)+(r/2)((1-y)G(y)-c_2)\). For \(y\in p\mathbb Z_p\), \({\cal K}(y)\equiv k_1(r)y+k_2(r)y^2\bmod p^3\) with integral coefficients. For the \(G\) tail use \((\nu-2)-\lfloor\nu/6\rfloor\ge3\) when \(\nu\ge5\); the other terms are controlled by the same binomial bounds. At \(h=3\) the companion expression uses row \(p^2\). Its unit indices have \(y=p^2/j\), so only the linear term could survive, and it sums to zero modulo \(p^3\) since the weights are \(1\bmod p\) and complete unit blocks have inverse-first sum zero modulo \(p\). Its retained weights \(w_{p^2,pj}\) may be replaced by \(w_{p,j}\bmod p^2\) using the deleted-unit factors, since \({\cal K}(p/j)\in pR\). Thus only a single row-\(p\) kernel sum remains. With \(w_{p,j}\equiv1-rp\sum_{i<j}1/i\bmod p^2\), it reduces to
\[
 k_1 pH_1(p)+k_2p^2 H_2(p)-r k_1p^2{\cal H}(1,1)\equiv0\pmod{p^3}
\]
by (5), the inverse-square bound, and \({\cal H}(1,1)=(H_1(p)^2-H_2(p))/2\equiv0\bmod p\). This proves (9).

The three fixed arguments are exact zeros of \(V_p\) by the companion formula, so divide by \(r(r-1)(r+1)\) while preserving (9). Its remaining simple root \(\rho_{p,\infty}^{V}\) satisfies \(\rho_{p,\infty}^{V}\equiv2/3\bmod p^3\) for every \(p\ge7\), without any hypothesis on \(\eta_p^*\). If the scalar is zero, this is a root of the desingularized shape \(V_p\), **not** a distinguished root of the identically zero defect limit. For the two primes in the table it is the actual limit of the exceptional roots by the normalized-limit theorem. That theorem guarantees \(\rho_{p,q}\equiv\rho_{p,\infty}^{V}\bmod p^h\) for \(q\ge2(h+1)\) at these primes.

Run `python3 -B verify_wolstenholme_defect.py` for bounded exact harmonic, row, and coefficient checks. No Lean verification, historical priority, or external refereeing is claimed.
