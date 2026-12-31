# Gaussian Newtonian lifetime quantiles conditioned on eventual explosion are relative halting reals

Blake Stone — December 31, 2026. Addendum to the unconditional computable-level lifetime quantile theorem for OpenAI family 391.

## 1. Statement and distinction

The preceding note proves that each finite unconditional survival quantile at a computable level is an ordinary universal halting real after positive affine normalization. However the total finite-lifetime probability is itself a universal halting probability relative to the first halting problem in the reported source. Conditioning on finite lifetime changes the degree of the quantile.

Use exactly the setting of that note: full laboratory independent standard Gaussian launches for \(N\ge6\) Newtonian masses, physical dimension two or three, positive computable masses, and let
\[
 s(t)=\Pr(T_+>t),\quad F=\Pr(T_+<\infty),\quad s_\infty=1-F .
\]
Assume the reported OpenAI volume and computation results. In particular Paper IV, Theorem 1.3(ii), asserts \(F=\Omega_U^{0'}\) for a universal prefix-free machine \(U\) with the first halting oracle. The [immutable source PDF](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Universal-computation-and-algorithmic-randomness-in-Newtonian-gravity-December-29-2026/paper.pdf) explicitly supplies this relative total mass, not the inverse conditional quantiles obtained below.

**Theorem.** For every computable \(c\in(0,1)\), there is a unique finite positive \(\eta_c\) with
\[
 \Pr(T_+\le \eta_c\mid T_+<\infty)=c .
\]
It is left-c.e. relative to \(0'\) and Martin-Löf random relative to \(0'\) (two-random). Every positive computable affine normalization \(A\eta_c+B\in(0,1)\) is the exact halting probability of a universal prefix-free machine relative to \(0'\). Consequently
\[
 \deg_T(\eta_c)\ \text{is incomparable with}\ 0',
 \qquad
 0'\oplus\eta_c\equiv_T0''.
\]
In particular it is neither computable by the first halting oracle nor does it itself compute the first halting oracle. All finite unconditional computable-level quantiles from the preceding theorem have ordinary degree \(0'\), whereas every conditional quantile here has relative completeness at the next jump but an incomparable standalone degree. No claim is made that its standalone degree equals \(0''\).

## 2. Effective monotone inverse of the Gaussian survival law

For completeness the needed analytic facts require no new geometric construction. Under Newtonian similarity the survival curve has exact representation
\[
 s(t)=(2\pi)^{-D}t^{D/3}\int_{\{T_+>1\}}
 e^{-t^{4/3}|x|^2/2-t^{-2/3}|v|^2/2}\,dx\,dv,\qquad D=dN .
\]
The Gaussian integral gives continuity on positive compact intervals and the derivative bound \(|d s(t)/d\log t|\le4D/3\) by direct differentiation and integration over all phase space. The positive mass of finite regular lifetimes and radial similarity disintegration imply strict decrease: each positive finite base lifetime supplies an open interval of spatial scales mapping it into any prescribed finite positive lifetime interval, of strictly positive Gaussian measure. Also \(s(0+)=1\), \(s(+\infty)=1-F\). These were proved explicitly in the parent unconditional note. They imply that \(1-cF\in(1-F,1)\) is attained uniquely by \(s\), giving existence and uniqueness of \(\eta_c\).

The whole survival function is \(0'\)-computable. For a rational positive \(t\), the event \(\{T_+>t\}\) is effectively open by finite validated ODE existence enclosures away from the collision planes; its Gaussian mass is left-c.e. uniformly. The first halting oracle computes these masses by deciding whether an increasing rational enumeration ever exceeds a specified threshold. The effective Lipschitz bound on positive compact intervals extends computation uniformly to all real inputs given their Cauchy names. A strictly decreasing continuous function this computable has an inverse computable relative to the same oracle and the target real, **on its attained open range**, without an oracle for the endpoints. Indeed for each requested precision, dovetail over rational \(a,b>0\) with \(0<b-a<\epsilon\), searching for strict comparisons \(s(a)>p>s(b)\). Both comparisons are semidecidable with the available oracle and at least one pair exists for the promised target \(p\) by strict monotonicity and continuity. The pair encloses the inverse. This also handles exact coincidences at individual trial rational points.

## 3. A relative Solovay approximation

Let \(F_j\) be a nondecreasing sequence of finite halting masses of the source's universal oracle machine \(U^{0'}\), computed with oracle \(0'\), tending to \(F\). Discard an initial finite segment so \(F_j>0\). Since \(F_j\le F\) and \(c<1\), every level \(p_j=1-cF_j\) lies strictly between \(1-F\) and \(1\). Let \(\eta_j\) solve \(s(\eta_j)=p_j\), computable relative to \(0'\) by section 2. Since \(p_j\) decreases to \(1-cF\), \(\eta_j\) increases to \(\eta_c\). Each \(\eta_j\) is positive and the sequence stays in the compact interval \([\eta_1,\eta_c]\). There the derivative bound gives a finite constant \(C_s\) with
\[
 c(F-F_j)=s(\eta_j)-s(\eta_c)
 \le C_s(\eta_c-\eta_j). \tag{A1}
\]
Thus the remaining halting mass relative to \(0'\) is dominated by the remaining quantile displacement, using only an upper Lipschitz bound. In contrast to the unconditional-level quantile theorem, we do not need delayed program regions at adaptive times: the probability level itself varies through a relative universal halting approximation.

For \(A>0,B\) computable with \(\alpha=A\eta_c+B\in(0,1)\), choose rational \(r_j\le A\eta_j+B\) within \(2^{-j}\), computably in \(0'\). They converge to \(\alpha\), with \(\alpha-r_j\ge A(\eta_c-\eta_j)\). Their running maxima prove left-c.e. in \(0'\). Taking \(A=1,B=0\) for the approximation alone proves this assertion also for \(\eta_c\) even if its value exceeds one.

To obtain the exact halting representation, select a fixed dyadic \(h=2^{-\ell}>0\) small enough that \(h C_s/c<A,\ h<\alpha,\ h<1-\alpha\). By (A1), for every \(j\),
\[
 r_j-hF_j\le\alpha-hF=:\beta .
\]
The left-hand rational sequence is \(0'\)-computable and converges to \(\beta>0\), proving that \(\beta\) is left-c.e. in \(0'\). Reserve one prefix of length \(\ell\) for simulation of \(U^{0'}\), and use relative Kraft–Chaitin allocation for all other requests of total weight \(\beta\). The requested capacity is \(h+\beta=\alpha+h(1-F)<1\), so such an allocation exists. The resulting relative universal machine has actual halting weight \(hF+\beta=\alpha\). This is the source's classical reserved-prefix method (Lemma 4.2), now applied to the conditioned inverse quantile.

## 4. Exact oracle hierarchy

The classical relative halting-probability principle (source Lemma 3.3) now gives for a rational affine normalization of \(\eta_c\) its Martin-Löf randomness relative to \(0'\), and its join with \(0'\) has degree \(0''\). Rational normalization preserves the relevant degree. A \(0'\)-random real is not \(0'\)-computable and cannot compute \(0'\): the latter is the standard null-cone argument, included self-contained in section 6 of the parent note. Specifically for each fixed oracle functional, the agreement-open sets for a finite string of \(0'\) have measures computable in \(0'\) once that finite string is provided; the full cone has measure zero by the majority-cylinder argument for a noncomputable target. The oracle therefore produces a relative Martin-Löf test covering the cone. A \(0'\)-random real avoids every such cone test. Thus the standalone conditional quantile degree is incomparable with \(0'\), whereas the join is exactly \(0''\).

This distinction is not a claim of a new general computability theorem. The reported total lifetime mass and classical relative halting principles are the explicit antecedents. It is a consequence for the ordinary conditioned finite Newtonian lifetime quantiles in the reported Gaussian model, with no independent validation of the source's foundational existence assertions and no practical computation of a noncomputable lifetime statistic.
