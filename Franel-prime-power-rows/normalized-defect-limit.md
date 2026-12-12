# A limit for the normalized cubic Franel increments

Let \(p\ge5\) be prime, \(1\le a<p\), and \(0\le e<p-1\). Let \(r\in\mathbb Z_p\) be the coordinate of the exponent branch \(r=e+(p-1)t\). For a \(p\)-unit \(b\) write
\[
 \psi_e(b;r)=\omega(b)^e\exp_p\!\bigl(r\log_p\langle b\rangle\bigr),\qquad
 \langle b\rangle=b/\omega(b).
\]
Thus the input is the usual integer power on integers \(r\equiv e\bmod p-1\), and for a principal unit \(b\) it does not depend on \(e\). Put \(N=ap^q\) and
\[
 b_{N,k}=(-1)^{k-1}\binom{N-1}{k-1},\quad w_{N,k}=\psi_e(b_{N,k};r)
 \quad(1\le k\le N),\qquad
 D_N(r)=(1/N-r)\sum_{k=1}^Nw_{N,k}.
\]
All the binomial entries are \(p\)-units by Lucas, since \(a<p\). For even \(e\), the normalized corrected **ordinary** Franel branch is \(L_q=aD_{ap^q}\). For \(a=1\), all signed entries are principal units and there is a single signed \(D_N\) for every \(r\in\mathbb Z_p\). We assume that \(a\) is odd or \(e\) is even, to ensure reflection of the row weights. If \(a\) is even and \(e\) is odd, the signed sums vanish identically by antisymmetry, and the increments are zero.

Write \(R=\mathbb Z_p\langle r\rangle\) throughout and use coefficientwise congruences in \(R\). Set
\[
 A_{p,a,e,q}(r)=\frac{D_{ap^q}(r)-D_{ap^{q-1}}(r)}{p^{3q}}\qquad(q\ge1).
\]
The [cubic transfer](https://github.com/blakestone-x/math/blob/4a4aa1a548d769ce248d79aa3d353400f0c481d7/Franel-prime-power-rows/cubic-tower.md) gives \(A_{p,a,e,q}\in R\). Here we show that these **normalized increments themselves**, not just the unnormalized corrected tower, converge.

## 1. Statement and finite-precision expression

For a positive multiple \(K\) of \(p\), put \(H_j(K)=\sum_{1\le i<K,\,p\nmid i}i^{-j}\). The harmonic limit
\[
                 \eta_p^*=\lim_{s\to\infty}\frac{H_2(p^s)}{p^s}\in\mathbb Z_p
\]
exists, with \(H_2(p^s)/p^s\equiv\eta_p^*\bmod p^s\); in particular \(\eta_p^*\bmod p\) is the leading harmonic digit \(H_2(p)/p\bmod p\).

For \(y\ne0\), \(v_p(y)\ge0\), \(1-y\in\mathbb Z_p^\times\), define the analytic series (in \(r\))
\[
 f_e(y)=\frac{1-\psi_e(1-y;r)}{y},\qquad
 g_e(y)=\bigl(1+(r-1)y/2\bigr)f_e(y)-r,\qquad
 G_e(y)=g_e(y)/y^2 .
\]
For \(y\in p\mathbb Z_p\setminus\{0\}\) the series are independent of \(e\) and extend at zero with \(f_e(0)=r,\ G_e(0)=c_2\), where
\[
 c_2=-r(r-1)(r+1)/12,\qquad
 c_3=r(r-1)(r-2)(r+1)/24 .
\]
These are the coefficients of \(y^2\) and \(y^3\) in \(g_e(y)\) on \(p\mathbb Z_p\). Define
\[
 {\cal K}_e(y)=c_2(f_e(y)-r)+\frac r2\bigl((1-y)G_e(y)-c_2\bigr).
\]
For \(h\ge1\), set \(J=a p^{h-1}\) and use the signed weights from the **row of length \(J\)** to form
\[
 V_h(r)=c_2(1-3r/2)+\sum_{j=1}^{J-1}w_{J,j}(r)\,{\cal K}_e(J/j). \tag{1}
\]
This expression is well-defined in \(R\): if \(v_p(j)<h-1\) then \(J/j\in p\mathbb Z_p\); otherwise \(J/j=a/u\) with \(1\le u<a\), and both \(J/j\) and \(1-J/j\) are units.

**Theorem.** For every \(h\ge1\) and \(q\ge2h\),
\[
 A_{p,a,e,q}\equiv a^3\eta_p^* V_h\pmod{p^h}. \tag{2}
\]
Moreover \(V_{h+1}\equiv V_h\bmod p^h\). Hence \(V_h\) converges to \(V_{p,a,e}\in R\) and \(A_{p,a,e,q}\) converges to \(a^3\eta_p^* V_{p,a,e}\), with agreement modulo \(p^h\) already for \(q\ge2h\). For the ordinary normalization \(L_q=aD_{ap^q}\), the limit of \((L_q-L_{q-1})/p^{3q}\) is \(a^4\eta_p^* V_{p,a,e}\). To compute its first \(h\) digits in (2), the harmonic factor needs only \(H_2(p^h)/p^h\bmod p^h\), and (1) only needs the single row of length \(a p^{h-1}\).

For \(a=1\), \(V_{p,1,e}\bmod p=-r(r-1)(r+1)(2-3r)/24\). If \(\eta_p^*\not\equiv0\bmod p\), the previously identified exceptional roots \(\rho_{p,q}\) of the signed normalized increments converge to a single \(p\)-adic root \(\rho_{p,\infty}\), with \(\rho_{p,q}\equiv\rho_{p,\infty}\bmod p^h\) for \(q\ge2h\). At five this includes \(\rho_{5,\infty}\equiv9\bmod25\). An additional conditional consequence when \(\eta_p^*\) has positive finite order is given in Section 6.

## 2. Harmonic periodicity with the denominators retained

A complete block of unit residues modulo \(p^s\) has inverse-\(j\) sum divisible by \(p^{s-1}\) for every \(j\ge1\). Indeed, induction on \(s\), grouping the \(p\) lifts of each unit residue modulo \(p^{s-1}\), gives \(H_j(p^s)\equiv pH_j(p^{s-1})\bmod p^{s-1}\) for \(s\ge2\); \(s=1\) is automatic. For odd \(j\), multiplication by \(-1\) improves divisibility to \(p^s\). For \(j=2\), multiplication by 2 does the same because \(p\ge5\). These bounds hold for the sum over any complete block of length \(p^s\) by reduction modulo \(p^s\). They also hold for \(H_j(K)\) whenever \(p^s\mid K\), by summing such blocks.

If \(K=p^s u\), \(p\nmid u\), translating blocks by \(t p^s\) and expanding the inverse square gives
\[
 H_2(p^s u)\equiv u H_2(p^s)\pmod{p^{2s}}. \tag{3}
\]
The linear term is divisible by \(p^{2s}\) since \(p^s\mid H_3(p^s)\), and each higher term contains \(p^{2s}\). For \(u=p\), the same argument improves the modulus to \(p^{2s+1}\): the linear term has the extra factor \(\sum_{t=0}^{p-1}t\in p\mathbb Z_p\); the quadratic term has order at least \(2s+(s-1)+1=3s\) by the bound on \(H_4(p^s)\) and \(\sum t^2\in p\mathbb Z_p\); all higher terms have order at least \(3s\). Divide by \(p^{s+1}\) to obtain successive agreement modulo \(p^s\) for \(H_2(p^s)/p^s\). This proves the limit and, by (3),
\[
                       H_2(K)/K\equiv\eta_p^*\pmod{p^s}. \tag{4}
\]
Reflecting \(i\mapsto K-i\) gives the convergent identity
\[
 \frac{2H_1(K)}{K^2}
  =-\frac{H_2(K)}K-H_3(K)-\sum_{j\ge4}K^{j-3}H_j(K). \tag{5}
\]
In particular \(H_1(K)\in p^{2s}\mathbb Z_p\) and \(H_1(K)/K^2\equiv-\eta_p^*/2\bmod p^s\): the \(H_3\) term is divisible by \(p^s\), and for \(j\ge4\) the factor \(K^{j-3}\) alone contributes at least \(p^s\).

We will need the full periodicity statements
\[
 \frac{H_2(K+p^h)}{K+p^h}\equiv\frac{H_2(K)}K,\qquad
 \frac{H_1(K+p^h)}{(K+p^h)^2}\equiv\frac{H_1(K)}{K^2}\pmod{p^h},
 \quad p\mid K,\ h\ge1. \tag{6}
\]
For the first congruence, if \(s=v_p(K)\ge h\) use (4) at both arguments. Otherwise, \(1\le s<h\), and put \(P_0=p^h\). Expanding \((K+i)^{-2}\) in the added block gives
\[
 H_2(K+P_0)-H_2(K)
 =\sum_{j\ge0}(-1)^j(j+1)K^j H_{j+2}(P_0)
 \equiv H_2(P_0)\pmod{p^{h+s}} .
\]
Here \(j=1\) uses \(H_3(P_0)\in p^h\mathbb Z_p\), and \(j\ge2\) uses order at least \(h-1+js\ge h+s\). The remaining term is \(\eta_p^*P_0\bmod p^{h+s}\), which is also \(P_0 H_2(K)/K\bmod p^{h+s}\) by (4). Dividing the difference of the two fractions by \(K+P_0\) (after subtracting this latter term from the harmonic increment) proves agreement modulo \(p^h\). For the second congruence use (5): \(H_3\) changes by a multiple of \(p^h\); for \(j\ge4\) the change in \(H_j\) has order at least \(h-1\) and the factor \(K^{j-3}\) has order at least one, while \(K^{j-3}\) itself changes by zero modulo \(p^h\).

## 3. Reflected Abel identity and reduction to two kernels

Put \(N=ap^q\) with \(q\ge2h\), and \(y_k=N/k\) for \(1\le k<N\). We have \(v_p(k)\le q\) and \(1-y_k\) is a unit. The [reflected Abel identity](https://github.com/blakestone-x/math/blob/4a4aa1a548d769ce248d79aa3d353400f0c481d7/Franel-prime-power-rows/cubic-tower.md) gives
\[
 D_N=1-r+\sum_{k=1}^{N-1}w_{N,k}g_e(y_k),\qquad
 w_{N,k+1}=w_{N,k}\psi_e(1-y_k;r).
\]
Indeed the symmetric term is \(\tfrac12[(2/y_k-1)(w_{N,k}-w_{N,k+1})-r(w_{N,k}+w_{N,k+1})]\), and \(w_{N,N}=1\). This formula applies even when \(y_k\) is a unit; it does not expand a nonprincipal unit by a binomial series.

For \(p\mid k\) let
\[
 R_k=\prod_{1\le i<k,\ p\nmid i}(1-N/i),\qquad
 b_{N,k}=R_k b_{N/p,k/p}.
\]
This follows by deleting factors at multiples of \(p\) from the product formula for the signed binomial. Since \(R_k\) is principal, the difference of the fine and coarse Abel terms at this index is \(w_{N,k}(1-R_k^{-r})g_e(y_k)\). The omitted terms at \(p\nmid k\) have \(v_p(y_k)=q\), and after division by \(N^3\) it suffices to retain \(c_2 y_k^2+c_3 y_k^3\) modulo \(p^h\). For this bound, the coefficient of \(y^\nu\) in \(g_e\) on \(p\mathbb Z_p\) has denominator dividing \(2(\nu+1)!\), with \(v_p((\nu+1)!)\le\lfloor\nu/4\rfloor\). For \(\nu\ge4\), \((\nu-3)q-\lfloor\nu/4\rfloor\ge q-1\ge h\). The same binomial bounds imply, for \(d=v_p(y)\ge1\),
\[
 f_e(y)\equiv r,\quad G_e(y)\equiv c_2,\quad {\cal K}_e(y)\equiv0\pmod{p^d}. \tag{7}
\]
For instance the first omitted coefficient in \(G_e\) is \(c_3y\); for \(\nu\ge4\) use \((\nu-2)d-\lfloor\nu/4\rfloor\ge d\).

For \(B_k=\sum_{1\le i\le k,\ p\nmid i} i^{-2}\), Abel summation and the jump \(w_{N,k}-w_{N,k+1}=w_{N,k}y_k f_e(y_k)\) give
\[
 \frac1N\sum_{p\nmid k,\ k<N}\frac{w_{N,k}}{k^2}
 =\frac{H_2(N)}N+\sum_{k=1}^{N-1}w_{N,k}\frac{B_k}{k}f_e(y_k).
\]
The ratios \(B_k/k\) are integral: when \(p\mid k\) use \(B_k=H_2(k)\). Consequently
\[
 \frac{D_N-D_{N/p}}{N^3}
 \equiv c_2\frac{H_2(N)}N+\sum_{k=1}^{N-1}w_{N,k}U_q(k)\pmod{p^h}, \tag{8}
\]
where the normalized summands after Abel are
\[
 U_q(k)=
 \begin{cases}
 c_2 (B_k/k) f_e(y_k)+c_3/k^3,&p\nmid k,\\[1mm]
 c_2(H_2(k)/k) f_e(y_k)+
  \dfrac{1-R_k^{-r}}{N k^2}G_e(y_k),&p\mid k.
 \end{cases} \tag{9}
\]
The denominator \(N k^2\) in the retained term is exact, since \(g_e(y_k)/N^3=G_e(y_k)/(N k^2)\).

For \(p\mid k\), write \(s=v_p(k)\), \(d=q-s\ge0\). The integral logarithm quotient satisfies
\[
 \frac{\log_p R_k}{N k^2}
 \equiv -\frac{H_1(k)}{k^2}-\frac{y_k}{2}\frac{H_2(k)}k
 \pmod{p^{s+2d}}. \tag{10}
\]
In the expansion \(-\sum_{\nu\ge1}N^\nu H_\nu(k)/\nu\), after division by \(N k^2\) the term \(\nu=3\) has valuation at least \(s+2d\) by the inverse-cube bound. For \(\nu=4\) the denominator is a unit; for all \(\nu\ge4\) the valuation is at least \((\nu-3)s+(\nu-1)d-v_p(\nu)\ge s+2d\), since \(v_p(\nu)\le\nu-4\) for \(p\ge5\). This works even at \(d=0\). The first two terms in (10) are integral by Section 2. Thus \(\log_p R_k\in p^{q+2s}\mathbb Z_p\). Expanding \(1-\exp_p(-r\log_p R_k)\) gives
\[
            \frac{1-R_k^{-r}}{N k^2}\equiv r\frac{\log_p R_k}{N k^2}\pmod{p^h}. \tag{11}
\]
For terms of degree \(\nu\ge2\) in \(r\), the quotient has valuation at least \((\nu-1)(q+2s)-v_p(\nu!)\ge q+2s\ge h\), since the degree-two denominator is a unit and \(v_p(\nu!)\le(\nu-1)/4\) for higher degrees.

We can now separate (9) as follows.
* If \(d=q-v_p(k)\ge h\), then \(U_q(k)\equiv F(k)\bmod p^h\), for the level-independent function
\[
 F(k)=
 \begin{cases}
 c_2r B_k/k+c_3/k^3,&p\nmid k,\\
 c_2r\bigl(H_2(k)/k-H_1(k)/k^2\bigr),&p\mid k .
 \end{cases} \tag{12}
\]
Use (7) to freeze the leading \(y_k\) terms; use (10) with \(s+2d\ge h\) and the term \(y_k H_2(k)/k\) then vanishing.
* If \(d<h\), then \(s=q-d\ge h+1\). By (4), (5), (10) and (11), formula (9) becomes
\[
 U_q(k)\equiv \eta_p^*\left[c_2 f_e(y_k)+\frac r2(1-y_k)G_e(y_k)\right]\pmod{p^h}. \tag{13}
\]
This includes \(s=q\), where \(y_k=a/u\) is a unit: the exact allowed Teichmüller evaluation is used there, and \(f_e,G_e\) are still integral.

## 4. Packet sum and its shrinking row

The function \(F(k)\) in (12) is periodic modulo \(p^h\) with period \(p^h\) for every \(h\ge1\). For \(p\mid k\) this is (6); for \(p\nmid k\), \(B_k\) changes by a complete block of inverse squares, which sums to zero modulo \(p^h\), and the unit denominators are periodic. Put \(C_h=\sum_{k=1}^{p^h}F(k)\). The same periodicity gives \(C_h\equiv p C_{h-1}\bmod p^{h-1}\) for \(h\ge2\), so
\[
                            C_h\in p^{h-1}R. \tag{14}
\]
The base \(h=1\) follows from integrality. This elementary bound avoids any division by a period sum.

At the final precision \(h\) let \(B=p^{q-h+1}\), so that \(N=JB\), \(J=ap^{h-1}\) as in (1). The high indices \(d<h\) in (13) are exactly \(k=jB\), \(1\le j<J\). Within every packet \((j-1)B<k\le jB\), the weights \(w_{N,k}\) are all congruent to \(w_{N,jB}\bmod p^h\): any step before the endpoint uses \(y_k\in p^h\mathbb Z_p\). The full period sum over a packet is
\[
             \sum_{k=(j-1)B+1}^{jB}F(k)\equiv (B/p^h)C_h\equiv0\pmod{p^h}
\]
by (14), since \(q\ge2h\) makes \(B/p^h\) divisible by \(p\). At the endpoint \(k=jB\) we have \(F(k)\equiv(3/2)r c_2\eta_p^*\bmod p^h\) by (4)–(5). Therefore the total contribution of low indices is
\[
         -\tfrac32 r c_2\eta_p^*\sum_{j=1}^{J}w_{N,jB}\pmod{p^h}.
\]
This includes the last packet: it excludes the endpoint \(k=N\), as required in (8), and \(w_{N,N}=1\).

The endpoint weights can all be replaced by \(w_{J,j}\bmod p^h\). Scale from \(J\) to \(N\) one level at a time; each deleted-unit product on fine rows \(a p^i\) for \(i\ge h\) is \(1\bmod p^h\) since every factor is \(1\bmod p^i\). This also shows congruence of analytically interpolated weights. At high index \(jB\) the argument of (13) is \(y_k=J/j\), independent of \(q\). Finally \(H_2(N)/N\equiv\eta_p^*\bmod p^h\). Insert these observations into (8), separate \(j=J\), and combine \((3/2)r c_2\) with the bracket of (13). The result is
\[
                  (D_N-D_{N/p})/N^3\equiv \eta_p^* V_h\pmod{p^h}.
\]
Since \(N^3=a^3p^{3q}\), this is (2).

## 5. Compatibility of the limiting series

In (1) at \(h+1\) the row length is \(pJ\). Its retained indices \(pj\) have the same kernel argument \((pJ)/(pj)=J/j\), and their weights agree modulo \(p^h\) with \(w_{J,j}\) by the same deleted-unit product. At omitted indices \(p\nmid k\), \((pJ)/k\in p^h\mathbb Z_p\), so (7) kills their kernels modulo \(p^h\). Thus \(V_{h+1}\equiv V_h\bmod p^h\) whether or not \(\eta_p^*\) vanishes. Completeness of \(R\) and (2) give the asserted limiting factorization.

## 6. Consequences for the single-digit signed roots

When \(a=1\), the sum in (1) at \(h=1\) is empty. Its reduction is \(c_2(1-3r/2)\). The series \(V_{p,1,e}\) also has the exact fixed zeros \(r=-1,0,1\): in this case all kernel arguments are principal, and direct substitution shows \(g_e(y)=0,\ c_2=0\) at those arguments. The normalized increments \(A_{p,1,e,q}\) vanish there by the fixed signed identities. Division by \(r(r-1)(r+1)\) takes place in \(R\) for all these series. It preserves a congruence modulo \(p^h\): divide the difference by \(p^h\), which still vanishes at the three arguments, and then by the three linear factors in \(R\).

If \(\eta_p^*\) is a unit, the divided series of the finite increments for \(q\ge2\) and of the limit reduce to the same nonconstant linear polynomial with residue \(2/3\). Each therefore has exactly one simple quotient zero in that disc, by Hensel; at five this is the disc of \(-1\). For \(q\ge2h\), (2) gives congruence of the two quotients modulo \(p^h\), and the divided difference of either quotient at two points of the residue disc is a unit. Consequently their roots agree modulo \(p^h\). At five, the limit computation gives a further explicit digit:
\[
 \rho_{5,2}\equiv109\pmod{125},\qquad
 \rho_{5,q}\equiv\rho_{5,\infty}\equiv84\pmod{125}\quad(q\ge3). \tag{15}
\]
Indeed, at \(r=84\), use (1) with \(h=4,\ J=125\). Modulo \(625\), \(c_2=615\), the term \(c_2(1-3r/2)\) is 0, and the three subsums for \(v_5(j)=0,1,2\) are \(0,0,0\), respectively, by exact modular calculation. Thus \(V_{5,1,e}(84)\equiv0\bmod625\). Since \(v_5(84(84-1)(84+1))=1\), the divided series vanishes at 84 modulo \(125\); its simple root is therefore 84 modulo \(125\). Coefficientwise transfer at \(h=3\) gives (15) for \(q\ge6\). At \(q=3,4,5\) direct modular row computations give \(A_{5,1,e,q}(84)\equiv0\bmod625\), settling these three remaining levels. At \(q=2\), the same computation gives \(A_{5,1,e,2}(109)\equiv0\bmod625\) and \(A_{5,1,e,2}(84)\equiv375\bmod625\). The accompanying checker certifies all these finite evaluations. In particular the limiting root is still \(9\bmod25\) and separates from \(-1\) by exactly one 5-adic digit.

If \(s=v_p(\eta_p^*)\) is instead positive and finite, \(p\ne5\) because \(\eta_5^*\equiv4\bmod5\). For all \(q\ge2(s+1)\), \(A_{p,1,e,q}/p^s\) is integral and reduces to a nonzero scalar times \(r(r-1)(r+1)(2-3r)\). The same quotient argument gives four simple roots of the increment, three fixed and one in \(2/3+p\mathbb Z_p\); the fourth root agrees with the corresponding root of \(V_{p,1,e}\) modulo \(p^h\) when \(q\ge2(s+h)\). After removal of all four roots the reduction of the remaining factor is a nonzero constant, so the full increment valuation at \(r\in\mathbb Z_p\) is \(3q+s\) plus the four distance valuations. This statement is conditional on \(\eta_p^*\ne0\) when its first digit is zero; no general nonvanishing theorem for this harmonic limit is asserted.

The accompanying exact finite replay is `python3 -B verify_defect_limit.py`. It checks the harmonic and packet bounds and compares the explicit smaller-row formula against literal or recurrence-generated large rows on bounded instances. The all-level assertion and coefficientwise scope follow from the proof, not numerical sampling. No historical priority or external refereeing is claimed.
