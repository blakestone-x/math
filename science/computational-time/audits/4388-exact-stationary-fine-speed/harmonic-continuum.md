# Continuum harmonic reference finite part: candidate-center/Jensen constants cancel the same packet log-square term

Dec22. This note is a mathematical reference integral, not yet a transfer to actual finite-N projected Jensen at constant order. It uses harmonic packet entropy finite part [harmonic entropy](harmonic-entropy.md) and background entropy-phase Haar [4380 entropy phase neutrality](../4380-quantitative-adaptive-kernel/entropy-phase.md). Use \(\mu_i,A,A_1,\widetilde A,\widetilde A_1,\widetilde Z,H(P)\) and harmonic kernel \(j_k(P,x)\) as there, extended to real \(k\ge2\) by identical definitions. \(c_iEH=\kappa/2\); \(A,A_1\) finite a.s. and log norm moments finite, no E A1 premise. Let \(t=\widetilde A\), \(z=t/A\in[1/2,4]\), \(E[z|P]=1\). Define the finite nonnegative normalized marked logarithmic square
\[
\mathcal K_i=E_\mu[A E_Y(z(\ln z)^2|P)].
\]
This is finite because \(z(\ln z)^2\le C(z-1)^2\) on compact ratio interval and \(A\operatorname{Var}(z)=\operatorname{Var}(t)/A\le C\). Denote \(\bar\gamma_i=\int_0^1\gamma_i(u)du\) of 4331.

For any real \(s\to\infty\) and fixed \(C_0>0\), set \(k_{\mathrm{ref}}(P)=s+\log_2(C_0 A)\) (≥2 eventually). Then
\[
\boxed{\ 4c_i\int_0^\infty E_\mu j_{k_{\rm ref}(P)}(P,x)dx
 =2\kappa[s-\log_2 s-\bar\gamma_i+\log_2C_0]
       -\frac{2c_i}{\ln2}\mathcal K_i+o(1).\ }
\tag{1}
\]
This captures the terminal-gap contribution without assuming a finite first-gap expectation or expanding it linearly. The microscopic derivative reward coefficient appears explicitly.

For \(s=(\alpha-2)l\) with fixed α>2, let \(c=\pi/4,\ \delta=4s/L\). Define the idealized cosine-motion reference
\[
\mathfrak M_i(\delta)=\frac{\pi c_i}{c\ln2}
 \int_0^\infty E_\mu E_Y\left[\frac{t\ln((B+t)/(B+A))}{B+\delta t}\right]dB.
\]
Here the denominator scales the winner sine by δ and the ordinary background linearly by B, and expectation is conditional signed sense. Then
\[
\boxed{\ \mathfrak M_i(\delta)=
 2\kappa[l-\log_2 l-\log_2(4(\alpha-2))]
       -\frac{2c_i}{\ln2}\mathcal K_i+o(1).\ }
\tag{2}
\]
The same marked log-square term cancels between (1),(2) exactly:
\[
\mathfrak M_i(4s/L)-4c_i\int E j_{s+\log_2(C_0 A)}dx
=2\kappa[(3-\alpha)l+\bar\gamma_i-\log_2 C_0-2]+o(1).
\tag{3}
\]
Thus if actual projected D and M at \(L^{-3}\) can be rigorously transferred to these reference integrals and the absolute trim constant is common, the fine velocity contrast is \(2\kappa(\bar\gamma_A-\bar\gamma_B)\), strictly positive by 4331. The antecedents are still open in this note. Do not claim this actual contrast yet.

## 1. Phase-averaged harmonic identity

Let \(r=\lfloor s-\log_2 s\rfloor\), \(\xi=s-r-\log_2s\in[0,1)\). Averaging harmonic finite-part identity (1) of that note over u∈[0,1], \(x=2^{k-r+u}\) and \(dx=(\ln2)xdu\), gives
\[
\frac{3D_i}{4\ln2}\int_{2^{1-r}}^\infty
 E_\mu j_{k_h(x)}(P,x)dx=r-\frac12-\bar\gamma_i+o(1),\qquad
 k_h(x)=r+\lfloor\log_2 x\rfloor.
\tag{4}
\]
Uniform-u error justifies the average. We will replace \(k_h(x)\) by \(k_{\rm ref}\) inside this integral, retaining the exact constant correction.

## 2. Differentiate the harmonic kernel in k, not the unbounded gap statistic

For real k≥2 write \(H_k=kA+A_1,\ \widetilde H_k=k\widetilde A+\widetilde A_1-\widetilde Z\). Both positive and \(\widetilde H_k/H_k\) in a fixed compact positive interval (each harmonic child multiplier bounded as before). Conditional \(E\widetilde H_k=H_k,\ E\widetilde A=A\). For fixed packet derivative exists by bounded marked ratio and finite gap norm:
\[
\partial_k j_k=\frac{A}{x+H_k}-E_Y\frac{\widetilde A}{x+\widetilde H_k}.
\]
Expand reciprocal around mean \(H_k\). The mean-zero first change cancels; Taylor bound and covariance Cauchy give
\[
|\partial_k j_k|
\le C\left[\frac{A\operatorname{Var}(\widetilde H_k)}{(x+H_k)^3}
 +\frac{\sqrt{\operatorname{Var}(\widetilde A)\operatorname{Var}(\widetilde H_k)}}{(x+H_k)^2}\right]
\le \frac{C k A}{(x+kA)^2}.
\tag{5}
\]
Here \(\operatorname{Var}(\widetilde H_k)\le C k^2 A\), \(\operatorname{Var}(\widetilde A)\le C A\), exactly as harmonic Jensen note; for details the second term follows from \(E(\widetilde A-A)=0\) and \(1/(x+\widetilde H)-1/(x+H)\) bounded by \(C|\widetilde H-H|/(x+H)^2\). The first bounded by variance through reciprocal Taylor. This estimate crucially has **no A1 factor**.

Under \(x=s v\) and \(k/s\to1\) for fixed packet A,A_1 and fixed v>0, bounded fresh marks and the explicit derivative imply
\[
s\partial_k j_k(P,sv)\longrightarrow A/(v+A)-E_Y[t/(v+t)]
 =-v\,\partial_v j(P,v).
\tag{6}
\]
The convergence holds for any such k(s), uniformly on k-paths with k/s→1 by the same bounded ratio continuity. The limiting expression is nonnegative.

## 3. Continuum comparison with justified tails

Put \(x=s v\). The parameter difference is exactly
\[
k_{\rm ref}(P)-k_h(sv)=
 \xi+\log_2(C_0 A/v)+\{\log_2 s+\log_2 v\}.
\tag{7}
\]
On region \(A\le2^{s/8},\ v\in[2^{-s/4},2^{s/4}]\), both parameters and entire interval between them are between \(s/2\) and \(2s\) eventually. Using (5) and integrating derivative over k, the absolute \(dx=s\,dv\) difference integrand is bounded by
\[
C\,\frac A{(A+v)^2}(1+|\ln A|+|\ln v|).
\]
Its joint packet-v integral is finite: substitute v=A y, obtaining \(C(1+\ln A+\int_0^\infty|\ln y|(1+y)^{-2}dy)\), and packet has logarithmic A moment. For every fixed packet and v>0, parameter difference bounded by (7) and derivative error in (6) tends to zero along the whole interval. Consequently dominated convergence permits replacing the derivative by its limit in the integrated difference with o(1), even though fractional phase and ξ may vary with s. Need also exclude extreme A,v regions:
* For \(A>2^{s/8}\), \(\int j_{k_{\rm ref}}dx\le C k_{\rm ref}\): use \(j_k\le C k^2 A/(x+kA)^2\) and integrate x. Its expectation over this tail is o(1) by the packet power tail and logarithmic moments.
* For harmonic \(k_h\ge2\) on the same A tail, set \(K_A=s+\ln A+C\) for a sufficiently large fixed constant. For \(x\le A K_A\), all \(j_{k_h}\le C/A\) by the same variance bound, giving at most \(C K_A\). For \(x>A K_A\), \(k_h(x)\le C(K_A+\ln[x/(AK_A)])\), so integrate \(j\le C k_h^2 A/x^2\) to bound by \(C K_A\). Its expectation on huge A tail again o(1). The k_h=1 interval \(x\in[2^{1-r},2^{2-r})\) has contribution ≤\(C2^{-r}(1+r+\ln(1+A+A_1))\) by elementary log bound, with negligible expectation even over full measure.
* For v<\(2^{-s/4}\), x-interval length \(s2^{-s/4}\) and bounded kernels k≥2 suffice; k_h=1 already handled; reference below harmonic lower limit harmless.
* For v>\(2^{s/4}\) with \(A\le2^{s/8}\), both harmonic and reference \(j\le C A(s+\ln x+\ln A)^2/x^2\) on x≥\(s2^{s/4}\); integral ≤\(C s2^{-s/8}\) uniformly over this A set. Thus tails of both actual compared integrals negligible.

We have proved, with well-defined integrals,
\[
\begin{split}
&\int_0^\infty E_\mu j_{k_{\rm ref}}(P,x)dx
-\int_{2^{1-r}}^\infty E_\mu j_{k_h(x)}(P,x)dx\\
&=\ E_\mu\int_0^\infty
 [\xi+\log_2(C_0 A/v)+\{\log_2s+\log_2v\}](-v j'(P,v))\,dv+o(1).
\end{split}
\tag{8}
\]
The total \(\int -v j'(P,v)dv=H(P)\). Its averaged background phase measure is Haar by entropy phase-neutrality theorem, so the sawtooth fractional part (bounded, discontinuities Haar-null) has expectation exactly half of EH for every \(\log_2 s\). Therefore (8) equals
\((\xi+\log_2C_0+1/2)EH+K_{\log}+o(1)\) with
\(K_{\log}=E_\mu\int\log_2(A/v)(-v j'(P,v))dv\).

## 4. Evaluate K_log exactly and finish (1)

Use v=A y. The conditional kernel
\[
-v j'(P,v)=y[E(1/(y+z))-1/(y+1)]
=1/(1+y)-E[z/(z+y)].
\]
It is nonnegative and bounded by \(C\operatorname{Var}(z)/(1+y)^2\) by reciprocal Taylor. Thus log y integration is absolutely integrable after conditional expectation, and total packet bound is \(C A\operatorname{Var}(z)\), finite. At fixed z, integrate to Y:
\[
\int_0^Y \ln y\,\frac{z}{z+y}dy
= z\left[\ln z\,\ln(1+Y/z)+
                 \int_0^{Y/z}\frac{\ln t}{1+t}dt\right].
\]
As T→∞, \(\int_0^T \ln t/(1+t)dt=\frac12\ln^2T+C+o(1)\) by subtracting \(\ln t/t\) over t≥1; error uniform for T=Y/z with z∈[1/2,4]. Thus the preceding expression equals \(z[\frac12\ln^2Y-\frac12(\ln z)^2+C]+o(1)\). Conditional mean \(E z=1\) cancels the first and constant terms with the \(1/(1+y)\) integral. Passing Y→∞ gives
\[
\int \ln y[-v j'(P,v)]dy=\tfrac12 E[z(\ln z)^2|P],
\quad K_{\log}=-\mathcal K_i/(2\ln2).
\]
The integral on left uses v=A y in the kernel and dy (factor A appears only converting dv in K_log). Combine (4),(8), \(4c_i\cdot(4\ln2/(3D_i))=2\kappa\), \(r+\xi=s-\log_2s\), and the half terms cancel exactly, yielding (1).

## 5. Candidate-motion reference analytic integral

In \(\mathfrak M_i\), substitute B=A y then y=z t'. Conditional expectation yields factor A times
\[
I(z,\delta)=z\int_0^\infty\frac{\ln[(1+t')/(t'+1/z)]}{t'+\delta}\,dt'
=z\int_{1/z}^{1}\frac{\ln(v/\delta)}{v-\delta}\,dv
\]
using \(\ln[(t'+1)/(t'+1/z)]=\int_{1/z}^1(t'+v)^{-1}dv\); integral oriented if z<1, and elementary reciprocal integral. For δ<1/8, v∈[1/4,2], so
\[
I(z,\delta)=z[\ln z\,\ln(1/\delta)-\tfrac12(\ln z)^2]+R_\delta(z),
\quad R_\delta(1)=0,\quad \sup_{[1/2,4]}|R_\delta''(z)|\le C\delta(1+\ln(1/\delta)).
\]
Differentiate the error integral with denominator difference \((v-\delta)^{-1}-v^{-1}\) and its smooth integrand on the fixed compact range, including variable lower limit, to get the stated bound. Conditional \(E z=1\) kills the affine remainder, so \(A|E R_\delta(z)|\le C\delta(1+\ln(1/\delta)) A\operatorname{Var}(z)\), uniformly integrable. For each fixed δ the original conditional y integral is legitimate: for fixed z absolutely integrable (log ratio decays O(1/y) and denominator~y at infinity), and for outer packet expectation after conditional cancellation, derivative of integrand in z twice bounded by an integrable-in-y bound depending δ (on compact z range); conditional Taylor gives factor \(A\operatorname{Var}(z)\). Thus no EA assumption used.

Since \(A E[z\ln z]=H(P)\), the prefactor \(\pi c_i/(c\ln2)=4c_i/\ln2\) gives
\[
\mathfrak M_i(\delta)=2\kappa\log_2(1/\delta)-2c_i\mathcal K_i/\ln2+o(1).
\]
Substitute \(\delta=4(\alpha-2)l/L\) to get (2), and subtract (1) at \(s=(\alpha-2)l\) for (3).

## Actual transfer: precise remaining scope

On deepest actual static rare states, the winner's angular numerator is, in units θ times tip weight, \(k(w)A+A_1\) to first order with \(k(w)=(\alpha-2)l+\log_2(C_0 w)\), and fresh numerator \(k(w)t+\widetilde A_1-\widetilde Z\). Ordinary background sine in same units is \(x\approx (L/4)B_{\rm bg}\). On bounded adaptive windows \(w\to A\). Thus reference (1) has the correct leading and linear first angular structure; it preserves full harmonic weight, avoiding illegal expectation of the linear A1 perturbation. However evaluating **actual** \(L^3 ED_n\) requires comparing stationary rare contribution with reference at error o(1), not only o(l); all growing-support and exceptional complement errors and higher sine curvature must be controlled. Actual absolute M transfer from rate worker is separate. Trim absolute constant still requires finer signed-distance control beyond order cancellation. This note proves reference constant cancellation analytically, not full speed. No external novelty assertion; independent internal audit passed.