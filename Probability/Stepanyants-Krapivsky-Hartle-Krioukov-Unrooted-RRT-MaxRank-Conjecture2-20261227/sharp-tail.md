# Sharp unrooted rank-tail equivalent for uniform recursive trees

**Candidate, author calculation only; needs independent review and direct priority check.** Same SKHK source/program as maximum rank; no separate named conjecture/count. Theorem 3 previously gives the first two large logarithmic terms. We identify the exact polynomial factor and finite positive constant.

Source: Stepanyants, Krapivsky, Hartle, Krioukov, *The rank and layer distributions in random recursive trees*, arXiv:2608.04303v2, https://arxiv.org/pdf/2608.04303v2. Theorem 1 printed p.3 states
\[
\bar r_k=\int_{0<\alpha_1<\cdots<\alpha_k<1}\alpha_1f_k(1-\alpha_k)
 \prod_{i=1}^{k-1}(1+f_i(1-\alpha_i))\,d\boldsymbol\alpha,
\]
where \(f_0=(1-x)^{-1}\), \(f_{i+1}=\exp(\int_0^x f_i)-1\); \(r_k=\bar r_k-\bar r_{k+1}\). This is the limiting unrooted nearest-degree-one-leaf rank, not descendant protection. Theorem 3 Eq. (5), printed p.4, already proves
\(\log r_k=-2k\log k+2(1-\log2)k+O(\log k)\).
We sharpen that prior theorem to an exact equivalent.

Write \(\rho=1/e\) and \(B_i=f_i(1)\) for \(i\ge4\). Let
\[
C_3=\exp\left(\rho\int_0^1\frac{e^u-1}{u}du-1\right),\qquad
C_*=\rho C_3\Gamma(2-\rho)\prod_{i=4}^{\infty}(1+B_i).
\]
Then the candidate result is
\[
\boxed{\bar r_k\sim r_k\sim C_*\frac{(2k)^{2+\rho}}{(2k+1)!}.}
\]
The constant is strictly positive and finite and is defined through the source's elementary recursion. In particular
\[
\log r_k=-2k\log k+2(1-\log2)k+
(\tfrac12+\rho)\log(2k)+\log(C_*/\sqrt{2\pi})+o(1).
\]
No finite-size extreme-value law follows from this fixed-size-order limit without additional uniformity; the separate maximum rank theorem handles a different issue.

## 1. Normalization and bounds for source recursion

Direct integration gives
\[
1+f_1(1-a)=1/a,\qquad
1+f_2(1-a)=e^{-1+a}/a .
\]
Consequently
\[
1+f_3(1-a)
=\exp\left(\rho\int_a^1 e^u/u\,du-1+a\right)
\sim C_3 a^{-\rho}\quad(a\downarrow0).
\]
The normalized expression \(a^\rho(1+f_3(1-a))\) extends to a bounded strictly positive continuous function at zero. Because \(\rho<1\), \(f_3\) is integrable on \((0,1)\), whence \(B_4<\infty\). All coefficients of \(f_i\) are nonnegative by induction, and they start at degree \(i\), with coefficient \(1/i!\). They also decrease pointwise with \(i\) (the source's probabilities of nested protected events, or \(f_1=x/(1-x)\le f_0\) and monotone recursion). Hence for \(i\ge4\)
\(f_i(x)\le B_i x^i\) and
\[
B_{i+1}\le \exp(B_i/(i+1))-1\le C B_i/(i+1)
\]
with fixed \(C=e^{B_4}\). It follows that \(\sum_{i\ge4}B_i<\infty\); the infinite product converges.

Here is a self-contained proof of the uniform leading normalization needed below, also used in the companion descendant-rank theorem. Put \(Lh(x)=\int_0^x h(u)du\). For \(i\ge4\), \(A_i=\sup_{0<x\le1}i! f_i(x)/x^i\) is finite. Since \(Lf_i\le B_i/(i+1)\) and \(e^t-1\le t e^t\), \(A_{i+1}\le A_i e^{B_i/(i+1)}\), so these \(A_i\) are uniformly bounded. Let \(g_i=f_{i+1}-Lf_i\). Taylor's inequality on the bounded argument \(Lf_i\) gives
\[
0\le g_i(x)\le C'x^{2i+2}/((i+1)!)^2.
\]
For \(k\ge5\), exact unrolling yields
\(f_k=L^{k-4}f_4+\sum_{i=4}^{k-1}L^{k-1-i}g_i\).
The nonnegative series of \(f_4\) with bounded sum and leading coefficient \(1/4!\) gives \(f_4=x^4/4!+O(x^5)\) uniformly on \([0,1]\); hence \(L^{k-4}f_4=x^k/k!+O(x^{k+1}/(k+1)!)\). Each nonlinear term satisfies
\[
L^{k-1-i}g_i(x)\le C'4^{i+1}x^{k+i+1}/(k+i+1)!.
\]
After dividing by \(x^k/k!\), the sum is bounded by \(C'\sum_{i\ge4}(4/(k+1))^{i+1}=O(k^{-5})\). This proves
\[
Q_k(x)=k! f_k(x)/x^k=1+O(k^{-1})
\]
uniformly for \(0<x\le1\), extending continuously to \(x=0\). No convergence of a conjectural traveling wave is used.

## 2. Exact tilted simplex law

Without the product, and replacing \(f_k(1-t)\) by \((1-t)^k/k!\), the source integral is exactly \(1/(2k+1)!\). Indeed at fixed \(t=\alpha_k\) the integral of \(\alpha_1\) over ordered \(k-1\) coordinates below \(t\) is \(t^k/k!\); the beta integral completes the computation. Thus define the probability density on the source simplex by
\[
(2k+1)!\,\alpha_1(1-\alpha_k)^k/k!.
\]
For this law \(T=\alpha_k\sim{\rm Beta}(k+1,k+1)\), independent of the ratios \(Y_i=\alpha_i/T\), \(i<k\). Their spacings \((Y_1,Y_2-Y_1,\ldots,Y_{k-1}-Y_{k-2},1-Y_{k-1})\) have Dirichlet parameters \((2,1,\ldots,1)\) (total \(k+1\)), since the tilt is proportional to the first spacing.

Represent the spacings by independent gamma variables of corresponding shapes divided by their sum. Then \(T\to1/2\) in probability and for every fixed \(i\)
\(kY_i\Rightarrow S_i\) jointly, where \(S_1\sim{\rm Gamma}(2,1)\), and \(S_i-S_{i-1}\sim{\rm Exp}(1)\) are independent. This follows from the law of large numbers for the gamma sum. In particular \(2k\alpha_i\Rightarrow S_i\), and every fixed \(\alpha_i\to0\).

Define
\[
W_k=(2k\alpha_1)^{-1}(2k\alpha_2)^{-1}(2k\alpha_3)^{-\rho}.
\]
We claim uniform \(L^{1+\epsilon}\) boundedness for some \(\epsilon>0\). For \(p>1\) sufficiently close to one, \(p<2,\ 2p<3,\ (2+\rho)p<4\). By the independent beta stick ratios for Dirichlet spacings,
\(V_1=Y_1/Y_2\sim{\rm Beta}(2,1)\),
\(V_2=Y_2/Y_3\sim{\rm Beta}(3,1)\),
and \(V_3=Y_3\sim{\rm Beta}(4,k-3)\) are independent for \(k>3\). Then
\(Y_1^{-p}Y_2^{-p}Y_3^{-\rho p}=V_1^{-p}V_2^{-2p}V_3^{-(2+\rho)p}\).
The first two expectations are finite constants, while by the beta moment formula the last is \(O(k^{(2+\rho)p})\), exactly canceled by normalization. Independent \(T^{-(2+\rho)p}\) has uniformly bounded expectation for sufficiently large \(k\), again by the beta moment formula
\({\mathbb E}T^{-b}=\Gamma(k+1-b)\Gamma(2k+2)/[\Gamma(k+1)\Gamma(2k+2-b)]=O(1)\).
This establishes uniform integrability as asserted.

## 3. Limit of normalized product

At fixed \(i\ge4\), \(f_i(1-\alpha_i)\to B_i\) in probability by continuity at 1. Since
\[
0\le\sum_{i>J}^{k-1}\log(1+f_i(1-\alpha_i))\le\sum_{i>J}B_i\to0
\]
uniformly in \(k\), the remaining product converges in probability to \(\prod_{i\ge4}(1+B_i)\), and is uniformly bounded. By the exact first three factors in §1,
\[
(2k)^{-(2+\rho)}\prod_{i=1}^{k-1}(1+f_i(1-\alpha_i))
=W_k\,e^{-1+\alpha_2}\,[\alpha_3^\rho(1+f_3(1-\alpha_3))]
\prod_{i=4}^{k-1}(1+f_i(1-\alpha_i)).
\]
All factors other than \(W_k\) are uniformly bounded and converge in probability to constants. The same holds for \(Q_k(1-T)\to1\) by §1. Therefore joint weak convergence and the uniform integrability proof allow passage to expectation in the source integral.

The remaining limiting gamma inverse moment is exactly
\[
{\mathbb E}(S_1^{-1}S_2^{-1}S_3^{-\rho})=\Gamma(2-\rho).
\]
Indeed \(S_1/S_2\sim {\rm Beta}(2,1)\), \(S_2/S_3\sim {\rm Beta}(3,1)\), and \(S_3\sim {\rm Gamma}(4,1)\) are mutually independent. Their inverse powers in this product are respectively \(1,2,2+\rho\), giving \(2\cdot3\cdot\Gamma(2-\rho)/\Gamma(4)=\Gamma(2-\rho)\).

Thus the normalized expectation tends to \(C_*\), proving the cumulative equivalent. Its consecutive ratio is asymptotically \(1/[(2k+2)(2k+3)]\), so \(r_k=\bar r_k-\bar r_{k+1}\sim\bar r_k\). Stirling's formula gives
\((2k+1)!\sim\sqrt{2\pi}(2k)^{2k+3/2}e^{-2k}\), hence the precise logarithmic expression stated above.

## Prior and scope

The exact rank integral, recursion, interpretation, and first two logarithmic terms are SKHK Theorems 1 and 3. Their Section IV.E itself contains basic bounds on \(f_i\); the normalization lemma above is a refinement of those estimates and proof-independent of our separate maximum-rank theorem. The new proposed refinement is the explicit equivalent and constant from the boundary-layer integral with Dirichlet tilt, not the factorial decay or its first two logarithmic terms. Earlier Bóna/Mező and protected-node literature concerns descendant leaves and should not be conflated. The current direct source is v2 dated August 17, 2026; exact new equivalent still needs independent current priority screening. No first-priority, acceptance, or public action claimed.
