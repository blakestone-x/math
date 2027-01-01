# The exact double-exponential lower tail in Erdős's divisor-prefix first occurrence problem

## Abstract

For the first-occurrence function \(f(N)\) of Erdős problem 1054, let \(D_-(t)\) and \(D_+(t)\) be the lower and upper natural densities of \(f(N)\le N/t\). Unconditionally,
\[
\log(1/D_\pm(t))=\exp(e^{-\gamma}(t+1))(1+O(1/t)).
\]
In particular both double logarithms divided by \(t\) tend to the exact constant \(e^{-\gamma}\). The exact outer-log scale, including the shift by one, sharpens the non-sharp double-exponential upper bound and qualitative positive lower density in Chae–Fraiture–Hou–Kovač–Kudeba–Shakov–Vidal (2026), by combining their explicit cofactor moment bound, Weingartner's divisor-sum tail, and a uniform-in-the-fixed-divisor refinement of their aliquot collision argument. The same exact tail holds uniformly for every subsequential limiting distribution. Extreme ratios are asymptotically realized by even minimal aliquot witnesses, with vanishing fixed overshoot; high inverse moments and a common zero-dimensional Liouville carrier follow. We do not establish uniqueness, tightness, or full support.

## 1. Definitions and source scope

Let \(d_1<\cdots<d_{\tau(m)}\) be the positive divisors of \(m\). The function \(f(N)\) is the least positive \(m\) with \(N=\sum_{i=1}^{j}d_i\) for some \(j\); put \(f(N)=\infty\) if none exists. Let \(h(m)=\sigma(m)/m\) and \(s(m)=\sigma(m)-m\). Write
\[
D_\pm(t)=\limsup/\liminf_{X\to\infty}\frac1X\#\{N\le X:f(N)\le N/t\},
\]
where \(+\) means limsup and \(-\) means liminf. This is the lower tail of \(f(N)/N\), not of \(\sigma(m)/m\) sampled over representing integers.

The direct primary source [C] is the final 42-page October 11 2026 manuscript, "On the first occurrence of an integer as a prefix sum of divisors," https://web.math.pmf.unizg.hr/~vjekovac/files/Erdos_problem_1054_final.pdf . Its Theorem 1.1 gives a double-exponential bound with a non-sharp power in \(1/\delta\); Theorem 1.2 proves positive lower density for every fixed positive \(\delta\). Sections 7–8 study finite restrictions of subsequential limiting laws. We use the actual Lemma 2.6 and the proof of §§4.3–4.5, not an asserted uniform version of their theorem.

Our result is an exact outer-log tail asymptotic, not a first answer to their qualitative density theorem, and not a resolution of the original limiting-distribution existence problem. In particular the original question's three answers (no, no, yes) were reported by Tao, Kovač, Principia Math, Linmiao Xu and the authors of [C]; see the current bibliography and formalization links at https://erdosproblems.ai/wiki/problems/divisors/E1054 and https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/ErdosProblems/1054.lean . Xu's October 5 2026 formalization supplies polynomial small-ratio bounds and a quantitative large-ratio lower bound, not the sharp lower-tail asymptotic. Wen Zhang's Dec. 22 Hexagon 2612.01412v3 (https://hexagonmath.org/2612.01412v3) explicitly credits the earlier #1054 work while addressing #468 (unbounded new divisor-prefix sums); its quantitative sequel 2612.01571v2 concerns new sums in dyadic intervals. These are related but different counting statistics.

## 2. Upper tail estimate

Let \(A(t)\) denote the natural density of \(h(m)\ge t\). Weingartner [W] directly states, in Eq. (1) and Theorem 1,
\[
\log(1/A(t))= e^{e^{-\gamma}t}(1+O(t^{-2})).
\tag{1}
\]
**Zero-density full sums.** The range \(\sigma(\mathbb N)\) has natural density zero. For completeness fix an integer \(M_0\ge2\). In the reduced prime class \(-1\bmod M_0\), the reciprocal prime sum diverges. For every such prime \(p\), \(p\parallel m\) implies \(M_0\mid\sigma(m)\). For any finite selection of these primes, the events \(p\parallel m\) have independent asymptotic densities \(1/p-1/p^2\) by the Chinese remainder theorem modulo the product of their squares. The proportion with none is their product of complements, tending to zero as the finite selection increases. Hence \(M_0\mid\sigma(m)\) for a density-one set of \(m\). Since \(m\le\sigma(m)\), the number of distinct values \(\sigma(m)\le X\) not divisible by \(M_0\) is \(o_{M_0}(X)\), and the rest number at most \(X/M_0\). Let \(M_0\to\infty\). This elementary argument is also a consequence of the classical arithmetic of divisor sums; no asymptotic counting formula for the full range is required.

Consequently full prefixes may be discarded in every fixed-threshold natural-density limit. Every proper prefix excludes the largest divisor \(m\), so its sum satisfies \(N\le s(m)\). If \(N\ge tm\), necessarily \(h(m)\ge t+1\); this shift is essential for the exact outer-log asymptotic. Write \(L=\log(1/A(t+1))\).

In the notation of [C, §2], the largest divisor of the prefix is \(d\), the representing integer is \(m=ed\), and the represented sum is \(F_e(d)\). For a fixed \(m\) and \(e\mid m\), this determines at most one prefix. Lemma 2.6, (2.4)–(2.6), states that for integer \(k\ge2\), \(E,X,A\ge1\), the number of \(N\le X\) having a representation with \(e>E\) and \(ed\le AN\) is at most \(C_k A^{k+1}E^{1-k}X\), where
\[
C_k\le (2k+2)^{2^{k+1}}.
\tag{2}
\]
If \(f(N)\le N/t\), its representing \(m=f(N)\) satisfies \(m\le X/t\) and \(\sigma(m)-m\ge N\ge tm\) after discarding full prefixes. Count prefixes with \(e\le E\) by at most \(\lfloor E\rfloor\) per such \(m\). For larger \(e\), use (2) with \(A=1\), valid since \(t\ge1\). Taking the natural-density limsup as \(X\to\infty\), for fixed \(t,k,E\) we obtain
\[
D_+(t)\le EA(t+1)/t+C_k E^{1-k}.
\tag{3}
\]
Choose \(k=\lfloor ct\rfloor\), with \(0<c<e^{-\gamma}/\log2\), and \(E=\exp(L/k)\). Both terms are at most \((1+C_k)\exp(-(1-1/k)L)\). By (2), \(\log(1+C_k)=O(2^k\log k)=o(L)\) for this choice (the constants for varying \(k\) are explicit, not hidden). Thus
\[
\log(1/D_+(t))\ge(1-O(1/t))e^{e^{-\gamma}(t+1)}.
\tag{4}
\]

## 3. A quantitative fixed-divisor aliquot image lemma

**Lemma.** There is an absolute \(c_*>0\) such that for any fixed integer \(D\ge1\) and fixed real \(t\ge1\) with \(h(D)>1+t\),
\[
D_-(t)\ge \frac{c_*}{D(1+h(D))^9}.
\tag{5}
\]
The order of quantifiers matters: \(D,t\) are fixed while the integer counting limit tends to infinity. No bound on how large the counting cutoff must be as a function of \(D\) is asserted.

We prove (5) by keeping explicit constants in [C, §§4.3–4.5]. In that proof, squarefreeness of the initially selected \(D\) is used only as an easy way to choose a sufficiently abundant divisor. Every argument below applies to arbitrary \(D\).

For a real cutoff \(X\to\infty\), form the set \(\mathcal A_0\) of distinct integers
\[
M=pqrk,\quad k=Dj,\quad X^{1/120}<k\le X^{1/60},\quad h(j)\le4\zeta(2),
\]
\[
X^{1/15}<r\le X^{1/12},\quad X^{7/20}<q\le X^{11/30},
\quad X/(2qrk)<p\le X/(qrk),
\tag{6}
\]
with \(p,q,r\) prime. Put \(\ell=rk,n=q\ell\). The separated ranges imply unique factorization (6). By the harmonic first moment
\[
\sum_{j\le J} h(j)/j\le\zeta(2)\sum_{a\le J}1/a,
\]
the restricted \(j\)-range has reciprocal sum at least \((1/240+o_D(1))\log X\), as in [C, Lemma 4.3]. The reciprocal sum over \(k\) is therefore \(\gg(\log X)/D\), with an absolute implied constant for sufficiently large \(X\) depending on fixed \(D\). Mertens' theorem over the fixed power ranges for \(q,r\) and the prime number theorem on the factor-two \(p\)-interval give
\[
\#\mathcal A_0\ge c_0 X/D
\tag{7}
\]
for an absolute \(c_0>0\). Monotonicity under divisibility and \(h(ab)\le h(a)h(b)\) imply
\[
t<s(v)/v<C:=32\zeta(2)h(D)
\quad(v=k,\ell,n,M).
\tag{8}
\]
All exponents are fixed; \(q>n^{7/9}\), as follows from \(\ell\le X^{1/10}\) and \(q>X^{7/20}\).

### 3.1. Removing density-zero exceptional families

Use exactly [C, Lemmas 4.4 and 4.6]. Set \(y(u)=\log\log u/\log\log\log u,\ Y=y(X^{1/120})\). Discard \(k\) with a prime factor between \(Y\) and \(y(X)\); its reciprocal sum is \(o(\log X)\), since \(\sum_{Y<p\le y(X)}p^{-1}=o(1)\). Discard each density-zero exceptional subset at levels \(k,\ell,n,M\). At intermediate levels this costs \(o(X)\) members by \(\sum_{v\le X,\ v\in E}1/v=o(\log X)\), the upper PNT estimate on \(p\), and bounded reciprocal sums over the remaining prime factors. This removes \(o(X)=o_D(X/D)\) for every fixed \(D\).

For the remaining family \(\mathcal A\), the largest \(Y\)-smooth divisor \(d\) of \(M\) is also that of all four \(v\) and their aliquot sums \(s(v)\); \(d=\gcd(v,\sigma(v))\), \(\sigma(v)/d\) is divisible by every prime at most \(Y\), and every prime factor of \(s(v)/d\) exceeds \(y(v)\). In particular for every \(p_0^a\parallel d\), \(p_0^a\parallel s(v)\) and \(p_0^{a+1}\mid \sigma(v)\). There are no square divisors \(p_0^2\mid s(n)\) with \(y(n)<p_0\le n^{10/27}\), and
\[
\sum_{p_0\mid \sigma(n),\ p_0>(\log\log X)^2}p_0^{-1}\le1.
\tag{9}
\]
Pollack's density-one estimate used in [C, Lemma 4.6] gives \(s(s(n))/s(n)\le s(n)/n+1\), so, after the same deletion,
\[
h(s(n))\le B:=C+2.
\tag{10}
\]
All density-zero inputs apply to unrestricted integers and are used before any limiting division by the fixed \(D\). Consequently \(\#\mathcal A\ge c_0X/(2D)\).

### 3.2. Smooth parts and collision bound with explicit dependence

Discard classes with \(d>Y^a\), with \(a\) a sufficiently large fixed constant depending on \(D\). Indeed the mean of \(\log D_Y(M)\) over \(M\le X\) is at most an absolute constant times \(\log Y\), giving tail count \(O(X/a)\) by Markov's inequality as in [C, Lemma 4.5]. Choose \(a\) so this is at most \(c_0X/(4D)\). Let \(\mathcal A_d\) be the remaining classes. Their total cardinality is at least \(c_0X/(4D)\).

For all sufficiently large \(X\) depending on \(D,a,B\), we claim with an absolute constant \(K\) that
\[
\sum_u R_d(u)^2\le K B^8\,X/(d\log Y),\qquad R_d(u)=\#\{M\in\mathcal A_d:s(M)=u\}.
\tag{11}
\]
Here \(a\) is fixed as \(X\to\infty\). The proof of [C, Proposition 4.8] already establishes the bound without tracking \(B\); we reproduce the dependence on every quantity. This is necessary for (5).

Complete-period counts of rough integers modulo the primorial \(Y^\#\), followed by Mertens, bound \(\#\mathcal A_d\ll X/(d\log Y)\) and give
\[
\sum_k 1/k,\ \sum_n1/n\ll \log X/(d\log Y).
\tag{12}
\]
The constants are absolute: \(Y^\#=X^{o(1)}\), \(d\le Y^a=X^{o(1)}\), the lower range for \(k\) is \(X^{1/120}\), and all prime reciprocal sums are over fixed power ranges. Thus the diagonal contribution in (11) has absolute constant.

For a collision \(p s(n)+\sigma(n)=p's(n')+\sigma(n')\) with \(n\ne n'\), put \(g=\gcd(s(n),s(n'))/d\). All its prime factors exceed \(y(n),y(n')\). Since \(p,p'>\tfrac12X^{8/15}> C X^{7/15}\) for sufficiently large \(X\), \(\sigma(n)\ne\sigma(n')\), exactly as in [C, Eq. (4.15)]. Put \(A_1=s(n)/(dg),A_2=s(n')/(dg),A_3=|\sigma(n)-\sigma(n')|/(dg)\). The primitive linear forms for \(p,p'\) in their integer parameter have interval length bounded by \(Xdg/(n s(n'))\), which is at least \(X^{1/15}/C\) for this upper-length choice and at most \(Xdg/(nn')\). Therefore the fixed two-dimensional upper-bound sieve has absolute constant (logarithmic length is comparable with \(\log X\) for sufficiently large \(X\) after fixing \(C\)). It bounds the number of prime pairs by
\[
\ll {Xdg\over nn'(\log X)^2}\prod_{i=1}^3 {A_i\over\phi(A_i)}.
\tag{13}
\]
For every divisor \(v\mid s(n)\) or \(s(n')\), \(v/\phi(v)\le\zeta(2)B\). This gives the first two factors in (13). Split the third at \((\log\log X)^2,\log X\). The small-prime factor is \(O(\log Y)\) by Mertens; the large-prime factor is \(O(1)\) since \(A_3\le 2(C+1) X^{7/15}\), eventually with absolute constant. The medium-range primes dividing \(\sigma(n)\) cost at most \(e^2\) by (9). Denote the remaining medium-prime factor by \(A'_3/\phi(A'_3)\). It remains, after an outside constant \(O(B^2)\), to estimate
\[
{X\log Y\over(\log X)^2}\sum_{n\ne n'} {dg\over nn'} {A'_3\over\phi(A'_3)}.
\tag{14}
\]

If \(g>X^{10/33}\), the elimination in [C, Eq. (4.18)] forces \(\ell=\ell'\). Details: \(s(\ell),\sigma(\ell)\) are units modulo \(g\). If a prime \(p_0\mid g,\sigma(\ell)\), then \(p_0=q\) or \(p_0\mid s(\ell)\), both implying \(p_0\mid d\); if \(p_0\mid g,s(\ell)\), then \(p_0\mid\sigma(\ell)\). The congruence \(n\equiv\sigma(n)\equiv\sigma(n')\equiv n'\pmod g\) then eliminates \(q,q'\), yielding \(s(\ell')\ell\sigma(\ell)-s(\ell)\ell'\sigma(\ell')\equiv0\pmod g\). Its absolute size is \(O(C^2X^{3/10})<g\) for large enough \(X\). Exact equality and the valuations from §3.1 give \(\gcd(\ell^2,s(\ell))=\gcd((\ell')^2,s(\ell'))=d\). Comparing reduced denominators in \(\ell^2/s(\ell)+\ell=(\ell')^2/s(\ell')+\ell'\) shows \(s(\ell)=s(\ell')\), and then \(\ell=\ell'\). Thus \(q,q'\) are congruent modulo \(g\) and distinct; assume \(q>q'\), so the remaining reciprocal sum over \(q\) is \(\ll\log X/g\). Mertens bounds the entire medium factor by \(O(\log\log X/\log Y)\). Sum over \(g\mid s(q'\ell)\), whose divisor count is \(X^{o(1)}\) for fixed \(C\), sum \(1/q'\ll1\), and use \(\sum_{\ell>X^{1/15}}\ell^{-2}\ll X^{-1/15}\). The part of (14) is \(d X^{14/15+o(1)}=o(X/(d\log Y))\) uniformly over \(d\le Y^a\). Thresholds may depend on \(C,a\), but the eventual constant 1 is absolute.

For \(g\le X^{10/33}\), remove from \(A'_3\) also primes dividing \(s(n')\), leaving \(A''_3\); this costs at most \(\zeta(2)B\). The square-exclusion in §3.1 makes \(g\) squarefree, since \(n>X^{17/40}\) and a prime square factor would exceed \(n^{20/27}>X^{17/54}\). With \(n',g,k\) fixed, \(k,\sigma(k)\) are units mod \(g\): a common prime factor with \(g\) would divide \(n,\sigma(n)\) by the collision congruence. Therefore \(qr\) and \(q+r\) are determined by the congruences \(qrk\equiv(q+1)(r+1)\sigma(k)\equiv n'\pmod g\), and there are at most \(2^{\omega(g)}=\tau(g)\) residue pairs modulo \(g\).

For one such pair \((a_0,b_0)\) define
\[
F(qr)=\sum_{\substack{(\log\log X)^2<p_0\le\log X\\p_0\mid \sigma(kqr)-\sigma(n')\\p_0\nmid g\sigma(kqr)}}1/p_0.
\]
By Mertens and elementary logarithmic bounds,
\[
A''_3/\phi(A''_3)\ll1+(\log\log X/\log Y)F(qr).
\]
For fixed \(r,p_0\), its condition fixes \(q\) modulo \(p_0\), and the combined progression modulo \(gp_0\) is reduced, otherwise there are no admissible \(q\). Brun–Titchmarsh and partial summation on the fixed \(q\)-range give reciprocal sum \(\ll B/(gp_0)\), because \(gp_0\le X^{10/33}\log X<X^{7/20-\epsilon_0}\) with absolute \(\epsilon_0>0\). The reciprocal sum of \(r\) in its prescribed class is \(\ll B/g\) if \(g\le X^{1/20}\), by the same argument, and \(\ll (\log X)X^{-1/20}\) otherwise by elementary progression summation (including the first possible term). Sum the extra \(1/p_0\) using \(\sum_{m>(\log\log X)^2}m^{-2}\ll(\log\log X)^{-2}\). This proves the explicit version of [C, (4.20)–(4.21)]:
\[
\sum_{q,r}\frac{1+(\log\log X/\log Y)F(qr)}{qr}
\ll B^2
\begin{cases}
g^{-2},&g\le X^{1/20},\\
(\log X)(\log\log X)/(gX^{1/20}\log Y),&X^{1/20}<g\le X^{10/33}.
\end{cases}
\tag{15}
\]
All constants in this display are absolute. The bound without \(F\) follows from the same progression estimates.

Now sum over \(k\) by (12), multiply by \(\tau(g)\), and retain the outside factor \(O(B)\) from stripping the primes dividing \(s(n')\). For the middle range \(X^{1/20}<g\le X^{10/33}\), the resulting expression is \(O(B^3 X^{19/20+o(1)}/d)=o(X/(d\log Y))\), using \(\sum_{g\mid s(n')}\tau(g)\le\tau(s(n'))^2\), (12), and \(d\le Y^a\). In the small range it is bounded by
\[
O(B^3)\frac{X}{\log X}\sum_{n'}\frac1{n'}\sum_{g\mid s(n')}\frac{\tau(g)}g
\le O(B^5)\frac{X}{d\log Y},
\]
where \(\sum_{g\mid s(n')}\tau(g)/g\le h(s(n'))^2\le B^2\). Restore the \(O(B^2)\) from (13); a safe absolute \(K B^8\) bound covers every contribution, including the diagonal, proving (11). The argument's only dependence on \(D,a,C\) other than the displayed polynomial is in the threshold for sufficiently large \(X\), which is permitted by the order of limits.

### 3.3. Global Cauchy–Schwarz and the fixed divisor saving

Every class \(d\) is a multiple of \(D\) for sufficiently large \(X\), since \(D\mid k\mid M\) and \(Y\) eventually exceeds its largest prime. Therefore
\[
\sum_{d\text{ retained}}1/d\le D^{-1}\prod_{p\le Y}(1-1/p)^{-1}\ll(\log Y)/D.
\tag{16}
\]
The image sets of the classes are disjoint because \(d\) is also the largest \(Y\)-smooth divisor of \(s(M)\). Global Cauchy–Schwarz, (11), (16) and their retained cardinality give
\[
\#\{s(M):M\text{ retained}\}
\ge \frac{(c_0X/(4D))^2}{K B^8X(\log Y)^{-1}\sum_d1/d}
\gg X/(D B^8).
\tag{17}
\]
This is stronger than selecting individually dense classes, and is the reason we can retain only one power of \(D\) in the quantitative bound.

For each such \(N=s(M)\), all proper divisors of \(M\) form an initial prefix, so \(f(N)\le M<N/t\) by (8), and \(N\le CX\). Using (17) at \(X=Z/C\) for each sufficiently large real \(Z\) proves \(D_-(t)\gg1/(D B^8 C)\). Since \(C=32\zeta(2)h(D)\) and \(B=C+2\), (5) follows.

## 4. Optimizing the fixed divisor

Take \(D=\operatorname{lcm}(1,\ldots,\lfloor y\rfloor)\). Then \(\log D=\psi(y)=(1+o(1))y\), and
\[
h(D)=\prod_{p\le y}(1-p^{-\lfloor \log y/\log p\rfloor-1})\prod_{p\le y}(1-1/p)^{-1}
=e^\gamma\log y+O((\log y)^{-2}).
\tag{18}
\]
For the last equality partial summation from the classical prime number theorem with error \(O_A(y/(\log y)^A)\) for every fixed \(A\) gives the Mertens product \(e^\gamma\log y+O((\log y)^{-2})\); the finite-power correction is \(1+O(y^{-1/2})\), since \(p\le\sqrt y\) contributes at most \(\sqrt y/y\), and \(\sum_{p>\sqrt y}p^{-2}=O(y^{-1/2})\). These are classical unconditional estimates.

Put \(y=\exp(e^{-\gamma}(t+1+1/t))\). Equation (18) gives \(h(D)>1+t\) for sufficiently large \(t\). Taking logarithms of (5),
\[
\log(1/D_-(t))\le \log D+9\log(1+h(D))+O(1)
\le(1+O(1/t))e^{e^{-\gamma}(t+1)}.
\]
Here \(\psi(y)=y(1+O((\log y)^{-2}))\) by the same classical PNT. Together with (4) this proves the exact outer-log asymptotic in the abstract, and in particular
\[
\lim_{t\to\infty}\frac{\log\log(1/D_\pm(t))}{t}=e^{-\gamma}.
\tag{19}
\]
No equality of \(D_-\) and \(D_+\) is used.

For any weak subsequential limit \(\mu\) on the compactified positive extended line of the empirical measures of \(f(N)/N\), [C, Theorem 7.2] excludes an atom at zero and makes every finite positive point atomless. Hence \([0,1/t]\) is a continuity set, and \(D_-(t)\le\mu([0,1/t])\le D_+(t)\). All conclusions in (19), as well as the exact asymptotic on the inner logarithm, hold uniformly over such subsequential limits. This is not an assertion that the mass at infinity vanishes or the limit is unique.

## 5. Extreme-ratio witnesses and two consequences

### 5.1. Almost every extreme witness is an even aliquot witness

Let \(E_t(X)=\{N\le X:f(N)\le N/t\}\). Uniformly as \(t\to\infty\),
\[
\limsup_{X\to\infty}
\frac{\#\{N\in E_t(X): f(N)\ {\rm odd}\ \text{or}\ N\ne s(f(N))\}}
{\#E_t(X)}
\longrightarrow0.
\tag{20}
\]
Indeed the full-prefix case is density zero for each fixed \(t\) by Section 2. If a remaining minimal witness \(m=f(N)\) is odd, \(h(m)\ge t+1\) and \(h(2m)=\frac32 h(m)\). The map \(m\mapsto2m\) is injective, with image in \([1,2X/t]\). For \(e\le E\) the same prefix-counting argument as in (3) now gives upper density at most \(2EA(\frac32(t+1))/t\). The large-cofactor term remains \(C_kE^{1-k}\). The same growing \(k=\lfloor ct\rfloor\) and choice \(E=\exp(\log(1/A(\frac32(t+1)))/k)\) give an upper density at most
\(\exp[-(1-O(1/t))e^{a\frac32(t+1)}]\), where \(a=e^{-\gamma}\).

If \(m\) is even and the proper prefix is not its entire proper-divisor sum, then it omits both \(m\) and \(m/2\), the two largest divisors, so \(h(m)\ge t+3/2\). Apply (3) with \(A(t+3/2)\), giving upper density at most \(\exp[-(1-O(1/t))e^{a(t+3/2)}]\). Both bounds are negligible relative to \(D_-(t)=\exp[-(1+O(1/t))e^{a(t+1)}]\). Since the denominator's lower density is positive for all sufficiently large \(t\), taking the indicated relative limsup proves (20).

Similarly for every fixed \(\delta>0\),
\[
\lim_{t\to\infty}\limsup_{X\to\infty}
\frac{\#E_{t+\delta}(X)}{\#E_t(X)}=0,
\tag{21}
\]
by dividing the upper density at \(t+\delta\) by the lower density at \(t\); the exact outer-log constants differ by a factor \(e^{a\delta}>1\). Thus the extreme quotient \(N/f(N)\) has overshoot above \(t\) tending to zero in this relative-density sense. Neither assertion requires a limiting full distribution or uniqueness of other, nonminimal, representing witnesses.

### 5.2. Uniform high inverse moments

Let \(Z=1/U\), where \(U\) has any subsequential limit law \(\mu\) above, with \(1/\infty=0\). The exact tail gives absolute \(c,C>0\) and \(t_0\) such that, simultaneously over these laws for all \(t\ge t_0\),
\[
\exp(-C e^{at})\le \Pr(Z\ge t)\le \exp(-c e^{at}),\qquad a=e^{-\gamma}.
\]
Consequently
\[
\lim_{r\to\infty}\frac{\|Z\|_{L^r(\mu)}}{\log r}=e^\gamma
\tag{22}
\]
uniformly over the same family. Indeed for \(t=(1-\epsilon)\log r/a\) the lower tail gives
\(\|Z\|_r\ge t\exp(-Cr^{-\epsilon})\). For the upper bound put \(T=(1+\epsilon)\log r/a\). For \(t=T+v\), \(v\ge0\), use \(e^{at}\ge r^{1+\epsilon}(1+av)\), \(t^{r-1}\le T^{r-1}e^{rv/T}\), and layer cake. Then
\[
\mathbb E Z^r\le T^r + rT^{r-1}e^{-cr^{1+\epsilon}}\int_0^\infty e^{-(ca r^{1+\epsilon}-r/T)v}\,dv
=T^r(1+o(1))
\]
uniformly. Let \(\epsilon\downarrow0\). [C, Corollary 7.3] already establishes existence and subsequential convergence of all fixed inverse moments; (22) determines their exact large-order norm growth, not their fixed-order convergence afresh.

### 5.3. Common Liouville carrier

Sehrawat [S, Theorem 4.6, pp. 64–65] proves that the natural limiting divisor-sum ratio law \(\mathcal D\) of \(h(m)\) is carried by the set \(\mathcal L\) of Liouville numbers. We can import this directly to the representation law in [C, Theorem 7.2]. In their Eq. (7.1), the residue-restricted measures \(\nu_{a,e}\) are dominated by a finite constant  times \(\mathcal D\) (decompose the full limiting law into the finitely many progression restrictions at each fixed \(e\)). Thus every one of these countably many measures is supported in the measure-theoretic sense on \(\mathcal L\).

In [C, proof of Theorem 7.2, pp.35–36], the locally finite representation measure is
\[
\mathcal W=\sum_{e\ge1}\sum_{\substack{0\le a<\Lambda(e)\\e\mid a}}
(\psi_{c_e(a)})_*\big(1_{\{h>c_e(a)\}}\psi_{c_e(a)}(h)\,d\nu_{a,e}(h)\big),\qquad\psi_c(h)=1/(h-c).
\]
Every \(c_e(a)\) is rational by their definition. A nonconstant rational Möbius map takes a Liouville number away from its pole to a Liouville number: apply it to arbitrarily good rational approximants; new denominators are bounded by a fixed constant times the old denominators and local errors by a fixed derivative bound. The image is irrational since the inverse Möbius map is rational. Hence all terms of \(\mathcal W\) are carried by \(\mathcal L\). They prove \(\mu|_{(0,\infty)}\le\mathcal W\) for every subsequential limit \(\mu\), so every finite part is carried by \(\mathcal L\). In particular the common carrier has Hausdorff dimension zero. This strengthens their Lebesgue-null carrier result by a direct transfer of the explicitly credited newer theorem; it is not a new proof of Sehrawat's theorem or a new claim of tightness.

[C] normalizes empirical measures over represented integers, whose proportion tends to one (the only exceptions are \(2,5\)); that convention and the unconditional empirical normalization used here have the same weak limits.

## References

[C] Chae, Fraiture, Hou, Kovač, Kudeba, Shakov, Vidal, *On the first occurrence of an integer as a prefix sum of divisors*, final manuscript Oct. 11 2026, actual PDF pp. 8–9 Lemma 2.6, pp. 16–24 §§4.3–4.5 and §7. https://web.math.pmf.unizg.hr/~vjekovac/files/Erdos_problem_1054_final.pdf

[W] A. Weingartner, *The distribution functions of \(\sigma(n)/n\) and \(n/\phi(n)\), II*, arXiv:1011.4262v1, p.1 Eq.(1), Theorem 1. https://arxiv.org/pdf/1011.4262

[S] V. S. Sehrawat, *Arithmetic limiting laws over shifted primes*, arXiv:2603.11196v19, Dec. 11 2026, Theorem 4.6, pp. 64–65. https://arxiv.org/pdf/2603.11196v19

The Luca–Pomerance and Pollack divisibility inputs are those explicitly cited as [12] and [14] in [C], Lemmas 4.4 and 4.6; the two-dimensional sieve used in (13) is their cited [12, Eq. (3.7)]. Every nontrivial use of these inputs above is recorded with its range and order of limits.

Verification receipt: discovery, comb and root independently cold-reconstructed the integrated 20,321-byte mathematical version and found no gap. Subsequent exact-constant strengthening removes full divisor sums by the zero-density argument in Section 2, sharpens the Mertens input in Section 4, and adds Section 5.1; discovery, comb and root independently cold-reconstructed the exact strengthened 25,630-byte mathematical version, including the outer-log shift and relative witness concentration, and found no gap. The source's exact title page/date, Lemma 2.6, §§4.3–4.5 including Proposition 4.8, and Theorem 7.2 were read directly; Weingartner Eq.(1)/Theorem 1 and Sehrawat Theorem 4.6 were likewise directly checked. Current exact searches through Jan. 1 2027 found related prior results listed above, not the exact double-exponential asymptotic, shifted coefficient or high inverse moment norm. Live full raw WRS 14,045 and AIRR 5,265 records at 19:26 UTC returned no exact #1054/divisor-prefix aliases; own normalized repository snapshot eb5c316 (87,629 paths) and fresh root snapshot 209e448 returned only unrelated #132 order-1054 filenames, not matching prefix-divisor research. These are scoped searches, not an absolute priority guarantee.
