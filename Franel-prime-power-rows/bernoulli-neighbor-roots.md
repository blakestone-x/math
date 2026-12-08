# Neighboring Bernoulli numbers and the drift of ordinary Franel roots

Fix \(p\ge7\), \(1\le a<p\), and an even class \(0\le e<p-1\). Use the exponent coordinate \(r=e+(p-1)t\) and the ordinary corrected tower
\[
 L_q(r)=\frac{1-a p^q r}{p^q}F_{a p^q-1}(r),\qquad
 A_q(r)=\frac{L_q(r)-L_{q-1}(r)}{p^{3q}} .
\]
Here \(F_n(r)=\sum_k\binom nk^r\) for ordinary nonnegative integer exponents in the class, and elsewhere use the analytic branch. We use \(\psi_e(b;r)=\omega(b)^e\exp_p(r\log_p\langle b\rangle)\). Set
\[
 W_i(r)=\psi_e\!\left((-1)^i\binom{a-1}i;r\right),\quad
 S_a(r)=\sum_{i=0}^{a-1}W_i(r),\quad M_a(r)=\sum_{i=0}^{a-1}(i-(a-1)/2)^2W_i(r).
\]
Write \(R=\mathbb Z_p\langle r\rangle\); all function congruences are coefficientwise in \(R\). The [ordinary short-anchor theorem](https://github.com/blakestone-x/math/blob/18a79645222f2e0ae6de2b51bb6c9e2e9bf3ba3a/Franel-prime-power-rows/ordinary-wolstenholme-roots.md) gives the explicit anchor \({\cal V}\):
\[
 a^3{\cal V}(r)=\frac r2(3-ar)M_a(r)+
     \left[\frac r8(1-a^2)(1-ar)+c_2 a^2(1-3ar/2)\right]S_a(r),
 \qquad c_2=-r(r-1)(r+1)/12. \tag{1}
\]
Let \(\eta=\lim_n H_2(p^n)/p^n=2L_p(3,\omega^{-2})\) in the convention of the [signed-digit theorem](https://github.com/blakestone-x/math/blob/feb5608b3129623c476e3d008062830c0355c02b/Franel-prime-power-rows/wolstenholme-defect.md), where \(H_j(K)=\sum_{1\le i<K,\ p\nmid i}i^{-j}\) for \(p\mid K\). The [normalized-limit theorem](https://github.com/blakestone-x/math/blob/c55716570a7e043bd81d3849de4f5f22af315013/Franel-prime-power-rows/normalized-defect-limit.md) gives \(A_q\to a^4\eta V\), and the ordinary anchor theorem gives \(V\equiv{\cal V}\bmod p^3\). None of these facts assumes \(\eta\ne0\).

## 1. New bounds and root laws

**Shifted defect digits.** For every even class and \(1\le a<p\),
\[
 A_1\equiv a^4\eta{\cal V}\pmod{p^2},\qquad
 A_q\equiv a^4\eta{\cal V}\pmod{p^3}\quad(q\ge2). \tag{2}
\]
The bottom step in (2) is **only modulo \(p^2\)**; the modulo-\(p^3\) congruence is false there in general, even for \(a=1\). Accordingly, laws using the third digit below start with step \(q\to q+1\) at \(q\ge1\), not \(q=0\).

For the remaining statements take \(a=p-1\), even \(2\le e\le p-5\), and put \(m=e+2\). Write \(B_j\) for the ordinary Bernoulli numbers and \(\lambda=-(e-1)B_e/e\bmod p\), the prior [Bernoulli anchor slope](https://github.com/blakestone-x/math/blob/4b559540d3ab39c286a81c670f90f2ac847af621/Franel-prime-power-rows/bernoulli-and-double-residues.md). If \(B_e\) is a unit then \(L_q/p\) has the two simple roots \(0,\rho_q\), where \(\rho_0=1/(p-1)\) and \(\rho_q\equiv-1\bmod p\); use \(\rho_\infty\) for the corresponding limit root. The following conclusions are new.

* If \(B_e,\ B_{e+2}\), and \(B_{p-3}\) are all \(p\)-units, then for **every \(q\ge0\)** the orders of \(\rho_{q+1}-\rho_q\) and \(\rho_\infty-\rho_q\) are both exactly \(3q+3\), with common first digit
\[
 -\frac{2 e(e+3)}{3(e-1)(e+2)}
             \frac{B_{p-3}B_{e+2}}{B_e}\pmod p. \tag{3}
\]
In particular the fixed branch \(e=2\) satisfies this at every \(p\ge7\) with \(B_{p-3}\) a unit, with digit \(B_{p-3}/3\).
* For the same fixed \(e=2\) branch at \(p=16843,2124679\), both displacements instead have exact order \(3q+4\) for **every \(q\ge1\)**, with common first digits \(6760,1312492\) respectively. The verified input is \(\eta/p\bmod p=13520,500305\) in the signed-digit theorem. This is a new actual ordinary family, different from \(e=p-3\).
* If \(B_e,B_{p-3}\) are units but \(B_{e+2}\equiv0\bmod p\), the next motion is determined by the single anchor value \(M_a(1/a)\bmod p^3\). For example, the branches \((p,e)=(37,30),(59,42),(67,56)\) have exact order \(3q+4\) at every \(q\ge1\), including to the limit, with first digits \(33,22,46\).

The formula also identifies unconditional residues for the separate shape \(V/p\) at irregular \(e\), and gives exact motion in simple three-root ordinary cases; see Section 5. If \(\eta=0\), the limit of the normalized increments is zero, and we do not infer motion from a root of a desingularized shape.

## 2. Third digit at higher steps

We extend the proof of the ordinary second digit from the cited paper. At level \(N=a p^q\), use \(\Psi_q=(D_N-D_{N/p})/N^3\) so \(A_q=a^4\Psi_q\), and write \(y_k=N/k\), \(w_k=\psi_e((-1)^{k-1}\binom{N-1}{k-1};r)\), \(B_k=\sum_{i\le k,p\nmid i}i^{-2}\). At unit \(y_k\) use the exact character power as in the companion. Put
\[
 f_e(y)=\frac{1-\psi_e(1-y;r)}{y},\quad
 g_e(y)=(1+(r-1)y/2)f_e(y)-r,\quad G_e(y)=g_e(y)/y^2 .
\]
In principal arguments the coefficients of \(y^2,y^3\) in \(g_e\) are \(c_2,c_3\) with \(c_3=r(r-1)(r-2)(r+1)/24\). The companion's normalized Abel identity gives endpoint \(c_2 H_2(N)/N\), omitted brackets \(c_2(B_k/k)f_e(y_k)+c_3/k^3\), and retained brackets
\[
 c_2\frac{H_2(k)}k f_e(y_k)+
        \frac{1-R_k^{-r}}{N k^2}G_e(y_k),\qquad
 R_k=\prod_{i<k,\ p\nmid i}(1-N/i). \tag{4}
\]
Brackets are weighted by \(w_k\). For \(q\ge2\) this remains valid after aggregation modulo \(p^3\): omitted terms of degree \(\nu\ge5\) in \(g_e\) have order at least \((\nu-3)q-\lfloor\nu/6\rfloor\ge3\) after normalization, and the only possible quartic contribution at \(q=2\) is \(c_4N\sum_{p\nmid k}w_k/k^4\), which vanishes modulo \(p^3\) by Lucas and the complete inverse-fourth-power unit sums modulo \(p\).

### Retained brackets

Set \(\eta_4=H_4(p)/p\bmod p\). For every positive multiple \(K\) of \(p\) we have
\[
 \frac{H_4(K)}K\equiv\eta_4\pmod p,\qquad
 H_3(K)\equiv-\tfrac32\eta_4K^2,\quad
 \frac{H_2(K)}K\equiv\eta+\eta_4K^2,\quad
 -\frac{H_1(K)}{K^2}\equiv\tfrac12\eta+\tfrac14\eta_4 K^2
 \pmod{p^3} \tag{5}
\]
where the first congruence has only the stated modulus \(p\). For the first assertion translate blocks of length \(p^s\): \((i+b p^s)^{-4}=i^{-4}-4bp^s i^{-5}+O(p^{2s})\), and \(H_5(p^s)\in p^s\). The comparison \(u=p\) gains one more power at the linear and quadratic terms from \(\sum b\) and \(\sum b^2\), while higher terms already have order \(3s\ge2s+1\). Thus \(H_4(K)/K\) has the asserted leading digit. Reflection gives \(H_3(K)\equiv-3 K H_4(K)/2\bmod p^3\): the next term uses \(K^2H_5(K)\in p^3\). For the inverse-square average use [Washington's formula](https://link.springer.com/article/10.1007/s12188-021-00244-0), equation (1) there, for conductor \(p\), \(s=3\), \(\chi=\omega^{-2}\), and \(F=K\):
\[
 \eta=\sum_{j\ge0}(-1)^j(j+1) B_j K^{j-1}H_{j+2}(K)
       \equiv H_2(K)/K+H_3(K)+K H_4(K)/2\pmod{p^3}.
\]
The \(j=3\) term is zero, the \(j=4\) term has order at least 3, and the Bernoulli denominator bound \(v_p(B_j)\ge-1\) suffices thereafter. The last assertion of (5) follows from the reflected inverse-first identity \(2H_1/K^2=-H_2/K-H_3-KH_4-\cdots\).

For a retained index put \(s=v_p(k)\ge1,\ d=q-s\ge0\). Expand the logarithm of \(R_k\) through its fourth term and use (5):
\[
 \frac{1-R_k^{-r}}{N k^2}\equiv
 r\left[\frac\eta2(1-y_k)+\frac{\eta_4 k^2}{4}(1-2y_k+2y_k^2-y_k^3)\right]\pmod{p^3}. \tag{6}
\]
Indeed the \(j\)-th logarithm term after division has order at least \((j-3)s+(j-1)d-v_p(j)\ge3\) for \(j\ge5,\ q\ge2\). The first four are exactly the terms from (5). The logarithm has order at least \(q+2s\) before division, and exponential terms of degree \(\ge2\) then make no change modulo \(p^3\) after division. This includes \(d=0\).

From (5) and (6), the correction in the weighted retained sum beyond the \(\eta\)-bracket
\[
 \eta\,[c_2 f_e(y_k)+(r/2)(1-y_k)G_e(y_k)] \tag{7}
\]
can survive only at \(s=1\). There \(d\ge1\), so the correction reduces to \((5/4)r c_2\eta_4 k^2\). Write \(k=p u\) with \(p\nmid u\); Lucas makes \(w_k\bmod p\) constant in each length \(p^{q-1}\) macroblock in \(u\), and the complete unit sums of \(u^2\) modulo \(p\) vanish. Thus these corrections sum to zero modulo \(p^3\).

At nonboundary retained indices (\(d\ge1\)), the bracket (7) may be expanded through \(y_k^2\) modulo \(p^3\) by the usual factorial bound; its constant is \((3/2)r c_2\eta\). The linear term at \(d=2\) sums to zero using Lucas and complete unit inverse sums. At \(d=1\), write \(k=p^{q-1}j\), \(p\nmid j\). The weights are those of row \(ap\) modulo \(p^2\) by retained scaling. Within each unit packet of that row their linear expansion is the fixed start weight times \(1-r ap\sum_{i<j'}(pt+i)^{-1}\) for \(j=p t+j'\). The sum of inverse first powers of a packet is zero modulo \(p^2\) by \(H_1(p)\in p^2,\ H_2(p)\in p\); the correction involving the weight uses the strict double inverse-first sum zero modulo \(p\). Thus the linear term vanishes also at \(d=1\). The quadratic term is relevant only there and sums to zero modulo \(p^3\) by the inverse-square complete residue sum. Consequently the nonboundary retained indices contribute just their constant bracket. At macro-boundaries \(k=j p^q\), keep (7) with unit argument \(a/j\); their weights can be replaced by the length-\(a\) anchor weights modulo \(p^3\), since each deleted product including at level one is \(1\bmod p^3\).

### Omitted brackets

For the packet \(pt<k<p(t+1)\), write \(k=pt+j,\ 1\le j<p\), and put \(W=w_{p(t+1)}\). At \(q\ge3\) the packet weights are equal to \(W\bmod p^3\) termwise. At \(q=2\), their first correction from the fixed starting weight is \(-r N \sum_{i<j}(pt+i)^{-1}\); the starting and ending weights agree modulo \(p^3\) since the full inverse-first unit sum is zero modulo \(p\). In the \(c_2\) omitted bracket the first correction vanishes on summing the packet: its coefficient modulo \(p\) is the harmonic cross sum \(C\equiv0\) from the signed-digit proof. In the \(c_3\) bracket the correction uses \({\cal H}(1,3)=0\bmod p\). Also \(f_e(y_k)-r\) can contribute only at \(q=2\), where its linear coefficient is multiplied by \(\sum B_j/j^2=0\bmod p\). Thus the weights may be frozen at \(W\) in the sums of both brackets.

For \(1\le j<p\), write \(B_j=\sum_{1\le i\le j}i^{-2}\), \(C_j=\sum_{1\le i\le j}i^{-3}\), and \(D_j=\sum_{1\le i\le j}i^{-4}\). Expanding in \(pt\), using \(H_2(pt)\equiv pt\,\eta\bmod p^3\) from (5), gives
\[
 \sum_{j=1}^{p-1}\frac{B_{pt+j}}{pt+j}
 \equiv T + pt\, T_1+p^2 t^2\, T_2\pmod{p^3},
\]
where \(T=\sum B_j/j\), \(T_1=\sum_j(\eta/j-2 C_j/j-B_j/j^2)\in p\mathbb Z_p\), and \(T_2\in\mathbb Z_p\) is independent of \(t\). The bound on \(T_1\) is the same as in the ordinary second-digit proof: the three terms use \(H_1(p)\), \({\cal H}(3,1)+H_4(p)\), and \({\cal H}(2,2)+H_4(p)\). The two \(t\) corrections vanish in the aggregate modulo \(p^3\), since \(W\bmod p\) is constant on each length \(p^{q-1}\) macroblock in \(t\), and complete residue sums of \(t,t^2\) vanish modulo \(p\). Likewise \(\sum_j(pt+j)^{-3}\equiv H_3(p)-3ptH_4(p)\bmod p^3\); both coefficients (including the explicit \(p\) in the second) have order \(\ge2\), and the total vanishes by the complete sums of 1 and \(t\) modulo \(p\).

Put \(B=\sum_{t=1}^{a p^{q-1}}w_{pt}\). The omitted contribution is \(c_2 r T B\). Combine this with the constant retained term \((3/2)r c_2\eta\) at nonboundary retained indices and use \(T+3\eta/2\equiv0\bmod p^2\) from the signed theorem. The difference multiplied by \(B\) is zero modulo \(p^3\), because \(B\equiv0\bmod p\) by Lucas and complete blocks. At the finish the endpoint contributes \(c_2\eta\), the constant terms remove \((3/2)r c_2\eta\) times the sum of the macro-boundary weights and the last endpoint 1, and the remaining macro-boundary kernels are exactly the anchor expression (1) as proved in the ordinary short-anchor theorem. This proves the second congruence of (2).

## 3. Second digit at the bottom step

At \(q=1\) the normalized Abel formula (4) is valid modulo \(p^2\) after summing. At omitted indices degrees \(\ge5\) can be discarded; the possible quartic term is a multiple of \(p\) times the complete inverse-fourth-power sum on each unit packet modulo \(p\), where weights are constant by Lucas. At retained indices \(k=jp\), the length-\(a\) macro-boundary arguments are units. The logarithm quotient \(\log R_k/(Nk^2)\) is congruent to \((1-y_k)\eta/2\bmod p^2\): its first two terms use (5) modulo \(p^2\), the cubic term uses \(H_3(k)\in p^2\), and the fourth term has one power from \(k\) and another from \(H_4(k)\). Subsequent logarithm terms and exponential remainders vanish at the precision. Macro-boundary weights agree with the anchor weights modulo \(p^2\).

In each unit packet the variable weight mod \(p^2\) contributes the same cross sum \(C\equiv0\bmod p\) in the inverse-square Abel bracket and \({\cal H}(1,3)=0\bmod p\) in the cubic bracket, as in Section 2. The linear \(f_e\) correction uses \(\sum B_j/j^2\equiv0\bmod p\) and the same packet translation. Packet start and end weights agree modulo \(p^2\). After freezing the weights, the inverse-square packet expression is \(T\bmod p^2\) by translation and \(T_1\in p\), while the cubic packet vanishes modulo \(p^2\). Now \(B=\sum_{t=1}^{a}w_{pt}\) need not be zero modulo \(p\), but \(T+3\eta/2\) already vanishes modulo \(p^2\). Combining with the macro weights and endpoint as before gives \(\Psi_1\equiv\eta{\cal V}\bmod p^2\), as claimed. The proof does not assert the third digit here.

## 4. Neighboring Bernoulli digits and the two-root ordinary family

Set \(a=p-1\). At anchor index \(n=i+1\) the signed binomial is \(b_n=n\prod_{j=2}^n(1-p/j)\) and \(x_i=n-p/2\). Let \(Q_n=(n^{p-1}-1)/p\). Modulo \(p^2\), \(\omega(b_n)=\omega(n)\equiv n(1+p Q_n)\), and
\(W_i(r)\equiv n^e[1+p((e-r)Q_n-r(H_n-1))]\), where \(H_n=\sum_{j=1}^n1/j\). For even \(m=e+2\le p-3\), Faulhaber gives \(\sum n^m\equiv p B_m\bmod p^2\), and the previous [anchor computation](https://github.com/blakestone-x/math/blob/4b559540d3ab39c286a81c670f90f2ac847af621/Franel-prime-power-rows/bernoulli-and-double-residues.md) gives \(\sum n^m(H_n-1)\equiv B_m\bmod p\). Also
\[
 \sum n^m Q_n\equiv B_{m+p-1}-B_m\equiv -B_m/m \pmod p
\]
by the same Faulhaber precision and Kummer for \(B_m/m\). The cross term \(-p\sum n^{e+1}\) of \(x_i^2\) vanishes modulo \(p^2\). It follows that
\[
 S_a/p\equiv\lambda r,\qquad
 M_a/p\equiv \frac{B_m}{m}\bigl(2-(m-1)r\bigr)\pmod p. \tag{8}
\]
The first identity also uses exact \(S_a(0)=0\) and the anchor slope. Thus \(\overline V=0\), and reducing (1) after division by \(p\) gives
\[
 \frac{V}{p}\equiv-\frac{B_m}{2m} r(r+3)(2-(e+1)r)
               +\frac{\lambda}{12}r^2(r^2-1)(1+3r/2)\pmod p . \tag{9}
\]

If \(B_e\) is a unit, then \(L_q/p\bmod p=(1+r)r\lambda\), with derivative \(-\lambda=(e-1)B_e/e\) at \(-1\). The simple root \(\rho_q\) is always \(1/a\bmod p^3\), because \(\overline{\cal V}=0\) implies all the increments start at order \(3q+1\) before division by \(p\), and the root of \(L_0/p\) in this disc is \(1/a\). At the center \(r_0=1/a\), (1) yields
\[
 a^4{\cal V}(r_0)=M_a(r_0)-\tfrac12 a^3 c_2(r_0)S_a(r_0).
\]
Since \(c_2(r_0)\in pR\) as a value, (8) gives \(a^4{\cal V}(\rho_q)/p\equiv (m+1) B_m/m\bmod p\). If \(B_{p-3}\) is a unit then \(\eta\equiv(2/3)B_{p-3}\bmod p\). Apply (2) at \(q+1\). The displacement of the simple root is determined by the quotient value at \(\rho_q\), with a minus sign divided by the derivative. This gives exact order \(3(q+1)-1+1\) and digit (3) if \(B_m\) is a unit. The same value and order hold for the limiting displacement since all subsequent steps have greater order.

At the two specified Wolstenholme primes use \(e=2\), so \(-\lambda=1/12,\ (m+1)B_m/m=-1/24\). Now \(\eta\) has exact order 1, and (2) gives \(A_{q+1}\) at order two with unit digit \((\eta/p)(-1/24)\) for \(q\ge1\). Thus the root displacement has order \(3(q+1)-1+2=3q+4\) and digit \((\eta/p)/2\). At \(p=2124679\), \(500305/2\bmod p=1312492\). No third-digit assertion at the bottom step is needed.

When \(B_m\equiv0\bmod p\) but \(B_e\) is a unit, \(M_a(r_0)\in p^2\mathbb Z_p\). Here \(c_2(r_0)/p\equiv1/6\), \(S_a(r_0)/p\equiv-\lambda\), \(a^3\equiv-1\), hence
\[
       \frac{a^4{\cal V}(\rho_q)}{p^2}\equiv M_a(1/a)/p^2-\lambda/12\bmod p . \tag{10}
\]
The congruence \(\rho_q\equiv r_0\bmod p^3\) suffices to replace it by the center at this order. For the three named predecessor branches the quantities in (10) are \(28,57,6\), and \(-\eta\) times these divided by \(-\lambda\) gives \(33,22,46\), respectively; the exact anchor replay is in the checker. Their \(\eta\)'s and \(\lambda\)'s are units, so (2) at \(q+1\ge2\) gives exact order \(3q+4\).

## 5. Irregular shapes and actual three-root motion

If \(B_e\equiv0\bmod p,\ B_m\not\equiv0\bmod p\), equation (9) reduces to
\[
 \overline{V/p}(r)=-\frac{B_m}{2m}r(r+3)(2-(e+1)r).
\]
This is independent of the harmonic scalar. If \(3e+5\not\equiv0\bmod p\), its roots \(0,-3,2/(e+1)\) are distinct, so \(V/p\) has exactly one simple lift in each disc. The first is exactly zero as \(V(0)=0\); this does not identify distinguished roots of a zero raw defect limit.

Suppose additionally that the actual short anchor has \(S_a/p^2\bmod p=r(\ell+\mu r)\) with \(\ell,\mu\ne0\bmod p\) and \(z_*=-\ell/\mu\ne-1\); this is a finite condition on the first two Taylor coefficients. Then \(L_q/p^2\bmod p=P_0(r)=(1+r)r(\ell+\mu r)\) at every level including zero, so the actual ordinary branch has three simple roots at \(0,-1,z_*\) in residue. For any \(z\in\{-1,z_*\}\) with \(\overline{V/p}(z)\ne0\), if \(B_{p-3}\) is a unit, both the next-step and limiting root displacement have exact order \(3q+2\), for every \(q\ge0\), with digit \(-\eta\,\overline{V/p}(z)/P_0'(z)\). This is (2) modulo \(p^2\), evaluated in the simple disc after dividing the actual branch by \(p^2\). At \(z=-1\) the shape value is nonzero whenever \(B_m\) is a unit; for \(z_*\) the only additional exclusions are \(-3,2/(e+1)\). As an example, the previously documented three-root branch \(p=37,e=32\) has \((\ell,\mu,z_*)=(21,17,14)\) and \(B_m\equiv2,\ \eta\equiv26\bmod37\), giving the respective first displacement digits \(21,15\). In each such branch the exact ordinary valuations come from the three simple zero distances with offset \(q+2\); the new conclusion here is their exact motion, not the already known existence of the three roots.

Run `python3 -B verify_bernoulli_neighbor_roots.py` for exact bounded arithmetic checks. The statements across all levels use the coefficientwise proofs, not extrapolation. Nothing in this note asserts global harmonic nonvanishing or the third increment digit at the bottom step.
