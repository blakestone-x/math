# Random completion: m=7 exact all p, m=5 for p≥1−(15/16)^4
Dec22 14:37. Simple extension of 1435 exact spectral proof, all odd paths m≥7 now; m5 high/mid completion p≥.2275 (exact threshold 1−(15/16)^4), remaining lower p. m3 separately 1407; even lengths primary. Independent audit requested. Checker random-completion-odd-path-seven-and-five-upper-p-checker-1437.js.

Use 1409 energy and 1435 refined spectral support exactly as there: if e≥a=(m q²)^{1/(m−1)}, optimum and equality regular (strict exp if V>0); otherwise y=negative spectral magnitude ≤min(1/2,b_m r), r=q^(1/(m−1)), b_m=m^{1/(2(m−1))}/√2. For m7 b≤27/32 (equiv 7·(512)^6≤729^6), for m5 b≤7/8 (equiv 5·32^4≤49^4), direct integer checks. Thus y0=min(1/2,B r/D) with (B,D)=(27,32) for m7 or (7,8) for m5.

Improve 1436/1435 Hölder bound by preserving EXACT ALL j=1 words. Each such word contributes T1=e=E X=E Y−2 E_-Y instead of Hölder E Y; count m, coefficient p^(m−1)q. Thus negative spectral pointwise integrand improves from g(y) to
 g1(y)=(p+qy)^m+(1−2q^m)y^m−2m p^(m−1)q y.
The positive spectral part remains h_m(Y)≤Λ. Convexity holds on [0,y0]:
 g1''/[m(m−1)]=q²(p+qy)^(m−2)+(1−2q^m)y^(m−2) ≥(1−q^m)y^(m−2)≥0.
So maximum occurs endpoints. g1(0)=p^m<Λ because 0<q<1. Need compare g1(y0)<Λ.

Polynomial exact certificate:
For y0=B r/D, multiply Λ−g1(y0) by D^m(1−r^m)^{m−1}. Let p=1−r^{m−1}, q=r^{m−1}. Integer polynomial
 P_s=D^m p^m−(1−r^m)^{m−1}[(D p+B q r)^m+(1−2q^m)(B r)^m−2m D^{m−1} B r p^{m−1}q].
For y0=1/2:
 P_l=2^m p^m−(1−r^m)^{m−1}[(2p+q)^m+1−2q^m−m2^m p^{m−1}q].
Exact intervals: m7 small r∈[0,16/27], large [16/27,1]; m5 small [0,4/7], large [4/7,15/16]. Transform P(r) to polynomial F(x)=den^d P((a+b x)/den) on x∈[0,1], d=degree, with (a,b,den)=(0,16,27),(27,−11,27),(0,4,7),(64,41,112) respectively. Strip zero coefficients at x=0 (factor x^k, positive interior; only endpoints r=0 or1 excluded if stripped; m5 large check no strip). Then H(t)=(1+t)^{degF}F(t/(1+t)). Exact binomial coefficients and BigInt polynomial operations show all coefficients strictly positive in each branch, degrees respectively84,77,40,40. Same Möbius positivity proof as 1435; endpoints included where relevant by leading coefficient. Therefore g1(y0)<Λ throughout claimed intervals. No numerical step.

For e<a, expectation bound then strict on any negative spectral mass; equality iff spectral law Dirac at rho, regular degrees. For e≥a as above. Graphon→finite limit by primary and 1409. Combined 1435+1436 gives all odd m≥7. Scope m5 only p≥1−(15/16)^4; smaller p not addressed.

Exact stripped exponents from four branches (m7 small, m7 large, m5 small, m5 large) are 7,7,5,0 respectively; checker now explicitly asserts these. Thus all interior interval endpoints have strict positivity, and only excluded p=0 or1 endpoints have stripped factors.