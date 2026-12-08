# A245212 at \(v_2=35\): fixed high-first-prime arithmetic preflight

This is a bounds-only certificate. It covers exactly the fixed negative-mixed support triples in the established \(v_2=35\) symbolic partition with \(p\in\{83,89,97,101,103\}\), namely 126 triples. The script runs no candidate prime-power equality tests and does not visit any other first-prime band. Twelve triples have no surviving first-exponent slice by the inequalities below alone; the rest have a bounded verification plan, not a claimed exclusion.

Use the previously proved [nominal prime support lemma](nominal-prime-upper-support.md) for this partition. With \(A=36,\ t=2^{36},\ G=35t+1,\ J=t-1\), the literal selector uses primes \(p<q<r\), \(B_0=A(p-1),\delta=p-A\), the conditions \(\delta q<2(B_0+1)\), \(B_0(2q-1)\ge\delta q^2\), and \(D=\delta q-B_0>0\). It retains \(q<r\le\lfloor(B_0(q-1)-1)/D\rfloor<5000\). The q conditions have an initial interval as their intersection: the quadratic ratio \((2q-1)/q^2\) decreases for \(q>1\). All prime lists use an exact sieve through 4,999. Positive mixed, negative-near, prescribed and smaller fixed first-prime rows are outside this checker.

## Normalized local identity and axis floors

For \(v\) odd prime and \(e\ge1\), with \(B=e+1,\ w=v-1,\ L_v=v/w,\ \eta=v^{-B}\), write
\[
U_v=Bv^e,\quad S_v=\frac{v^{e+1}-1}{w},\quad H_v=\frac{vU_v-S_v}{w},\qquad
s_v=\frac{L_v(1-\eta)}B,\quad h_v=L_v\left(1-\frac{1-\eta}{wB}\right).
\]
Here \(s_v=S_v/U_v\) and \(h_v=H_v/U_v\). The normalized target is \(F=A\) for \(F=(G/t)\prod h_v+(J/t)\prod s_v\). The factor \(s_v\) decreases with the exponent (it is a running mean of \(1,v^{-1},\dots,v^{-e}\)); \(h_v=L_v-s_v/w\) increases. We also use \(H_v/S_v>B-1/w\ge e\), since \(S_v<v^{e+1}/w\).

For all \(v\ge83\), the all-one vertex \(e_i=1\) and each one-infinite/two-one vertex of the box \(0\le s_i\le s_i(1)\) are strictly below \(A\). Indeed their two respective rational upper bounds, using \(G/t<351/10\), \(J/t<1\), and replacing each base by 83, are
\[
 (351/10)(167/166)^3+(84/166)^3<36,
 \qquad (351/10)(83/82)(167/166)^2<36.
\]
Each factor used for these upper bounds decreases with \(v\). Fix any one exponent. The bottom corner of the remaining two-face is still strictly below \(A\) by affine interpolation between the two preceding kinds of vertices. Its two other corners having a zero \(s\) have no sigma term and are at most the both-infinite H-only corner. The finite point has positive interpolation weight on the strict bottom corner. Therefore a necessary condition is that the both-infinite H-only corner be **strictly** above \(A\).

Put \((N,D)=(G\prod_i v_i,t\prod_i w_i)\), so \(C=N/D\). The necessary one-axis test is \(C(1-(1-v^{-B})/(wB))>A\). The test is monotone in \(B\). For \(m=\lfloor N/(w(N-AD))\rfloor\), all \(B\ge m+1\) pass and all \(2\le B\le m-1\) fail: for the latter, \(N/(w(N-AD))\ge B+1\) and \(v^B>B+1\). Only \(B=m\ge2\) needs comparing by means of the local \(H_v,U_v\) formula. This yields the asserted exact one-axis floors.

## Elementary fixed-top cutoff

For a support \(v_1<v_2<v_3\), put \(p=v_1,\ r=v_3,\ w=p-1,\ W=\prod_i w_i\), and
\[
D_1=tW(r-1),\qquad D_2=tW(r-1)^2,\qquad D_3=tW^2,\qquad
K_1=\lceil160D_1/w\rceil,\quad K_2=\lceil80D_2K_1/w\rceil.
\]
All limiting coefficients of the normalized H product are below 40, and the coefficient of the normalized sigma product before the exponent factors \(1/B_i\) is below 2. Indeed \( (351/10)(83/82)^3<40\) and \((83/82)^3<2\). The same bounds apply after an exact local factor is frozen, factoring \(L_v\) only out of the remaining factors, since \(h_v\le L_v\) and \(s_v<1\).

Suppose all exponents are at least \(a_0\ge1\); let \(n\le m\le l\) be their three \(B_i\)'s (may tie, with any ordering). Set the reciprocals \(\eta_i\) to zero when forming rational approximations. In an H-only limit with only the first \(j\) exponents fixed (\(j=1,2\)), the frozen approximation with \(\eta_i=0\) has denominator \(tW\prod_{i\text{ fixed}}w_iB_i\). After subtracting \(A\), its numerator is odd: \(G\prod v_i\prod_{i\text{ fixed}}(w_iB_i-1)\) is odd and the subtracted term contains \(t\). Thus its nonzero gap is at least \(1/(D_1 n)\), respectively \(1/(D_2 nm)\). At all three fixed exponents, include the sigma term. With denominator \(D_3 nml\) the numerator of the all-frozen value minus \(A\) is also odd: its H term is odd, its sigma term contains \(W\), and its target term contains \(t\).

The absolute error of each of these approximations is at most \(8p^{-n}/n\). To see this, change one \(\eta_i\) at a time. H-products change by at most \(40\sum_i p^{-n}/(w_iB_i)\) and sigma-products by at most \(2\sum_i p^{-n}/\prod B_i\), with at most three terms of each kind. Since \(w_i\ge82\), \(3(40/82+2)<8\). The partial H-only approximations omit sigma and satisfy the same bound.

Choose \(a_0\) with
\[
 G a_0^2>J(r-1),\qquad
 p^{a_0+1}>16 D_3 K_1 K_2 (a_0+1)^3 .
\]
Both strict tests persist for \(n\ge a_0+1\) (for the second use monotonicity of \(p^n/n^3\)). The code asserts \(D_3K_1K_2\ge\max(D_1,D_2K_1)\). The first one-axis exact H-only limit exceeds \(A\) by the preceding axis lemma; its gap is at least \(1/(2D_1 n)\) after restoring the small reciprocal. The exact full value is bounded below by that limit times \(1-1/(w_j B_j)-1/(w_k B_k)\), because the omitted sigma term is positive. Thus equality implies \(m\le K_1 n\).

The exact H-only limit after fixing the two smallest \(B\)'s is also strictly above \(A\): as a function of the last \(s_v\), the slope of \(F\) is strictly negative because \(G H_iH_j>J S_iS_j(v-1)\), by \(H_i/S_i>e_i\ge a_0\). Hence its gap is at least \(1/(2D_2 nm)\) once the reciprocal error is included. Its lower bound on the full value gives \(l\le K_2 n^2\). Finally \(1/(D_3nml)\ge1/(D_3K_1K_2n^4)\), which exceeds the reciprocal error by the strict power test. This contradicts equality. The argument is self-contained and does not use a legacy LCM cutoff.

An alternative triple cut is a weighted harmonic bound: if \(E_i\ge1\) satisfy \(\sum_i1/(w_i(E_i+1))\le1-A/C\), all exponents \(\ge E_i\) give H-only value \(\ge A\). The code tries weights \((i,j,12-i-j)/12\) for all positive entries and selects either this cut or the uniform \(a_0\), minimizing summed first-window widths. It partitions by the *first* axis whose exponent is below its chosen cap. Earlier axes have their floors raised to their chosen caps, so the three first windows are disjoint. Before doing any pair bounds, a slice is discarded if the H-only value at its two remaining floors is already \(\ge A\).

## Elementary fixed-pair cutoff after one local exponent is exact

The normalized remaining pair is \((H h_q h_r+S s_q s_r)/D_*\), where \(H=G H_{\rm fixed}\), \(S=J S_{\rm fixed}\), \(D_*=tU_{\rm fixed}\), and where \(q<r\) denote the two remaining bases, irrespective of their original positions. Put \(W'=(q-1)(r-1)\), \(N=Hqr\), \(D=D_* W'\), \(g=N-AD>0\), \(M_1=D(r-1)\), \(M_2=D W'\), and \(K=\lceil80M_1/(q-1)\rceil\). Put \(b_0\) at least
\[
 1+\lfloor2S(r-1)/H\rfloor
\]
and at least each positive integer \(N/(g(v-1))\) when that division is exact, for \(v=q,r\). Enlarge \(b_0\) until \(q^{b_0+1}>16M_2K(b_0+1)\). The code asserts \(M_2K\ge M_1\). The divisibility check here concerns only the **pole of a rational asymptote**, not the original equation at any candidate exponent pair.

Suppose both pair exponents are at least \(b_0\) and their shifted exponents are \(n\le m\). For the smaller one, the rational one-axis leading gap against \(A\) is nonzero by the pole avoidance and has denominator at most \(M_1n\). The exact H-only limit with the other exponent infinite is strictly above \(A\) at a solution, since the remaining slope in its sigma variable is strictly negative: \(H H_i/S_i>H b_0>S(r-1)\). The same reciprocal error bound (now with at most two terms, and smallest base \(q\)) and power inequality give gap at least \(1/(2M_1n)\); then the H-product lower bound gives \(m\le Kn\).

The all-frozen pair gap either has magnitude at least \(1/(M_2nm)\) or is zero. The first option contradicts equality by the reciprocal error bound. In the second option, the exact value strictly exceeds the all-frozen value: throughout \(0\le\eta_q,\eta_r\le1\), the derivative in \(\eta_i\), after dividing by \(L_qL_r/(D_* B_i)\), is at least
\[
  H\bigl(1-1/(w_jB_j)\bigr)/w_i-S/B_j>0.
\]
Here \(1-1/(w_jB_j)>1/2\) and \(B_j>2S(r-1)/H\). Therefore neither case permits equality with both exponents \(\ge b_0\).

As a second option, use the two-dimensional weighted harmonic cap, with the same proof as above applied to \(C=N/D\), trying shares \(i/16,(16-i)/16\) and each anchoring where one cap equals its raised floor. Choose the least summed widths versus \((b_0,b_0)\). When later executing the plan, assign each second window to the first axis of the remaining pair below its cap, again raising the earlier axis's floor to its cap for the second window. That partition is valid without any equality assumption beyond the cutoff. The preflight only sums window widths; it does not enter these loops.

## Terminal workload bound and replay

For a later replay of one retained second-exponent slot, the one-prime tail with base \(v\) and exact \(H',S',D'\) has \(Z=(v-1)S'-H'\), \(T'=AD'(v-1)-vH'\), and exact identity
\[
  (vY-1)Z=(v-1)B Y T',\qquad Y=v^{B-1}.
\]
The two coefficients cannot both vanish: \(T'=0\) gives \(v\mid AD'\), and here \(D'=t (B_1p_1^{e_1})(B_2p_2^{e_2})\), with \(v>A\) distinct from the other bases. Then one \(B_i\ge v\), forcing \(H'/S' > (G/J)(B_i-1)>v-1\), so \(Z\ne0\). If exactly one coefficient vanishes, or their signs differ, there is no solution. Otherwise every candidate \(B\ge2\) satisfies
\[
  B=\left\lfloor\frac{vZ}{(v-1)T'}\right\rfloor,
\]
because the ratio minus \(B\) is \(B/(v^B-1)\in(0,1)\). Also \(v^{B-1}\mid Z\), which implies \(B-1<\operatorname{bitlength}|Z|\) before materializing the power. Therefore the conservative number of terminal candidates is at most the number of second-exponent slots. No ray is instantiated by this preflight.

| Selector \(p\) | Fixed supports | Zero first windows (supports) | First-exponent slots | H-only cuts (first slots) | Nonempty second windows | Second-exponent slots | Max second cap (exclusive) | Max terminal \(\operatorname{bitlength}|Z|\) bound |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 83 | 76 | 6 | 3,022 | 36 | 5,627 | 157,017 | 131 | 1,306 |
| 89 | 33 | 3 | 1,199 | 21 | 2,226 | 60,564 | 119 | 1,246 |
| 97 | 11 | 1 | 519 | 9 | 976 | 25,596 | 110 | 1,121 |
| 101 | 5 | 1 | 263 | 1 | 511 | 19,100 | 108 | 1,105 |
| 103 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| Total | 126 | 12 | 5,003 | 67 | 9,340 | 262,277 | 131 | 1,306 |

The terminal size bound uses \(S_v<2v^e,\ H_v\le(e+1)S_v\), and the exclusive maximum of the applicable second window; it never constructs a second tuple. Max base is 211, so the last prime power has under 10,448 bits once \(B-1<\operatorname{bitlength}|Z|\). The preflight makes exact BigInt comparisons, with any exponent converted to Number bounded by 20,000 and small support values by the 4,999 sieve. Maximum floor is 19,007 and maximum selected first cap is 57. Integer counters are well inside the exact Number range.

Run the preflight using `timeout 20 node --max-old-space-size=96 verify_v2_thirtyfive_fixed_high_preflight.js`, optionally followed by exactly one first-prime selector from the table. The mode always checks asserted workload rows; it never executes actual exponent equalities. A single all-selector replay took 0.277 s and 48,384 KiB peak Node RSS. Canonical source SHA-256 (with final newline): `40ddac512932468bf37868bb67af67f2fe385f69014615baabf5a4f3cca71cd3`. For any **separately authorized** pilot, use one worker under 20 s, 96 MiB Node heap and 150 MiB measured peak RSS, and stop at the exact selected row's counters and bit bounds. Selector 101 is the smallest positive-work pilot (five fixed supports, no more than 19,100 slots); selector 103 has no terminal work. The remaining 30,874 fixed supports are outside these selectors.
